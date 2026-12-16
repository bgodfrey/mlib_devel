/* Build a diagram from a script (used by scripts/casper_flow.py make).

   casper_add_block(scs_m, type, name, params_json, x, y)
       instantiate the block 'type', name it, and set parameters through the block's own
       'set' (with the headless mask: PYTHON_GUI must point at utils/headless_python), so its
       ports are the ones the parameters give.
   casper_add_link(scs_m, srcname, srcport, dstname, dstport)
       link an output port of one block to an input port of another, by block name and port
       label (the labels shown on the block, e.g. 'dout', 'user_data_in'). An output may feed
       several inputs: split blocks are inserted as Xcos does. */

function [scs_m] = casper_add_block(scs_m, typ, nm, pjson, x, y)
    execstr('blk = ' + typ + '(''define'');');
    blk.graphics.exprs(1) = nm;
    if pjson <> '' then
        setenv('CASPER_MASK_SET', pjson);
        execstr('blk = ' + typ + '(''set'', blk);');
    end
    blk.graphics.orig = [x, y];
    scs_m.objs($ + 1) = blk;
endfunction

function [i] = casper_find_block(scs_m, nm)
    i = 0;
    for k = 1:length(scs_m.objs)
        o = scs_m.objs(k);
        if typeof(o) == 'Block' then
            if o.gui <> 'SPLIT_f' & o.gui <> 'TEXT_f' then
                if o.graphics.exprs(1) == nm then
                    i = k;
                    return;
                end
            end
        end
    end
    error('no block named ' + nm + ' in the diagram');
endfunction

function [p] = casper_find_port(labels, port, blkname, kind)
    p = find(labels == port);
    if isempty(p) then
        error('block ' + blkname + ' has no ' + kind + ' port ' + port + '; it has: ' + strcat(labels, ', '));
    end
    p = p(1);
endfunction

/* A free output to link from: the given port if it is unused, otherwise a free output of the
   split block that fans it out (a split is inserted the first time; a split has three
   outputs, and a full one is continued with another split on its last output). */
function [scs_m, i, p] = casper_free_output(scs_m, i, p)
    bi = scs_m.objs(i);
    k0 = bi.graphics.pout(p);
    if k0 == 0 then
        return;
    end
    l0 = scs_m.objs(k0);
    t = l0.to(1);
    tb = scs_m.objs(t);
    if tb.gui == 'SPLIT_f' then
        free = find(tb.graphics.pout == 0);
        if isempty(free) then
            [scs_m, i, p] = casper_free_output(scs_m, t, 3);
        else
            i = t;
            p = free(1);
        end
        return;
    end
    // first fan-out from this port: put a split between it and its destination
    oldq = l0.to(2);
    sp = SPLIT_f('define');
    s = length(scs_m.objs) + 1;
    k1 = s + 1;
    sp.graphics.orig = tb.graphics.orig;
    sp.graphics.pin = k0;
    sp.graphics.pout = [k1; 0; 0];
    scs_m.objs(s) = sp;
    l0.to = [s, 1, 1];
    scs_m.objs(k0) = l0;
    scs_m.objs(k1) = scicos_link(xx = [0; 0], yy = [0; 0], ct = [1, 1], from = [s, 1, 0], to = [t, oldq, 1]);
    tb.graphics.pin(oldq) = k1;
    scs_m.objs(t) = tb;
    i = s;
    p = 2;
endfunction

function [scs_m] = casper_add_link(scs_m, srcname, srcport, dstname, dstport)
    i = casper_find_block(scs_m, srcname);
    j = casper_find_block(scs_m, dstname);
    bi = scs_m.objs(i);
    bj = scs_m.objs(j);
    p = casper_find_port(bi.graphics.out_label, srcport, srcname, 'output');
    q = casper_find_port(bj.graphics.in_label, dstport, dstname, 'input');
    if bj.graphics.pin(q) <> 0 then
        error('input ' + dstport + ' of ' + dstname + ' is already connected');
    end
    [scs_m, i, p] = casper_free_output(scs_m, i, p);
    bi = scs_m.objs(i);
    bj = scs_m.objs(j);
    k = length(scs_m.objs) + 1;
    scs_m.objs(k) = scicos_link(xx = [0; 0], yy = [0; 0], ct = [1, 1], from = [i, p, 0], to = [j, q, 1]);
    bi.graphics.pout(p) = k;
    bj.graphics.pin(q) = k;
    scs_m.objs(i) = bi;
    scs_m.objs(j) = bj;
endfunction

/* Lay the diagram out by signal flow: a block goes one column to the right of the furthest
   right of the blocks that feed it, and blocks with no inputs (sources) sit in the column
   just before the first block they feed. Columns are as wide as their widest block; within a
   column blocks are stacked top to bottom using each block's real size, ordered by where their
   sources are (sources: by the order of what they feed) to keep links short. A column taller
   than max_h wraps into further columns. Link end points are recomputed.
   Positions are in pixels but graphics.sz is in units of 20 pixels (a 6 x 6 block is drawn
   120 x 120), hence the scale below. */
function [scs_m] = casper_layout(scs_m)
    scale = 20;
    gap_x = 140;
    gap_y = 50;
    max_h = 1500;
    n = length(scs_m.objs);
    blocks = [];
    issplit = zeros(1, n);
    for k = 1:n
        o = scs_m.objs(k);
        if typeof(o) == 'Block' then
            if o.gui == 'SPLIT_f' then
                issplit(k) = 1;
            else
                blocks = [blocks, k];
            end
        end
    end
    // edges between real blocks; a split is passed through to the block that feeds it
    src = [];
    dst = [];
    for k = 1:n
        o = scs_m.objs(k);
        if typeof(o) == 'Link' then
            f = o.from(1);
            if issplit(o.to(1)) == 1 then continue; end
            while issplit(f) == 1
                f = scs_m.objs(scs_m.objs(f).graphics.pin(1)).from(1);
            end
            src = [src, f];
            dst = [dst, o.to(1)];
        end
    end
    depth = zeros(1, n);
    for it = 1:length(blocks)
        changed = %f;
        for e = 1:length(src)
            if depth(dst(e)) < depth(src(e)) + 1 then
                depth(dst(e)) = depth(src(e)) + 1;
                changed = %t;
            end
        end
        if ~changed then break; end
    end
    // sources move next to what they feed
    hasin = zeros(1, n);
    for e = 1:length(dst)
        hasin(dst(e)) = 1;
    end
    firstdst = zeros(1, n);
    for k = blocks
        if hasin(k) == 0 then
            d = dst(src == k);
            if ~isempty(d) then
                depth(k) = min(depth(d)) - 1;
                firstdst(k) = min(d);
            end
        end
    end
    depth(blocks) = depth(blocks) - min(depth(blocks));
    ytop = zeros(1, n);
    x = 0;
    for c = 0:max(depth(blocks))
        members = blocks(depth(blocks) == c);
        if isempty(members) then continue; end
        key = zeros(1, length(members));
        for m = 1:length(members)
            s = src(dst == members(m));
            if ~isempty(s) then
                key(m) = mean(ytop(s));
            else
                key(m) = firstdst(members(m));
            end
        end
        [tmp, order] = gsort(key, 'g', 'i');
        members = members(order);
        wmax = 0;
        y = 0;
        for m = 1:length(members)
            b = scs_m.objs(members(m));
            h = scale * b.graphics.sz(2);
            if y > 0 & y + h > max_h then
                x = x + wmax + gap_x;
                wmax = 0;
                y = 0;
            end
            b.graphics.orig = [x, -y];
            scs_m.objs(members(m)) = b;
            ytop(members(m)) = y;
            y = y + h + gap_y;
            wmax = max(wmax, scale * b.graphics.sz(1));
        end
        x = x + wmax + gap_x;
    end
    // splits sit just right of the block (or split) that feeds them
    for k = 1:n
        if issplit(k) == 1 then
            sp = scs_m.objs(k);
            l = scs_m.objs(sp.graphics.pin(1));
            f = scs_m.objs(l.from(1));
            sp.graphics.orig = [f.graphics.orig(1) + scale * f.graphics.sz(1) + 30, f.graphics.orig(2) - 30 * l.from(2)];
            scs_m.objs(k) = sp;
        end
    end
    // link end points from the final positions (Xcos re-attaches them to the ports anyway)
    for k = 1:n
        o = scs_m.objs(k);
        if typeof(o) == 'Link' then
            bi = scs_m.objs(o.from(1));
            bj = scs_m.objs(o.to(1));
            if bi.gui == 'SPLIT_f' then
                x1 = bi.graphics.orig(1); y1 = bi.graphics.orig(2);
            else
                x1 = bi.graphics.orig(1) + scale * bi.graphics.sz(1); y1 = bi.graphics.orig(2) - 30 * o.from(2);
            end
            if bj.gui == 'SPLIT_f' then
                x2 = bj.graphics.orig(1); y2 = bj.graphics.orig(2);
            else
                x2 = bj.graphics.orig(1); y2 = bj.graphics.orig(2) - 30 * o.to(2);
            end
            o.xx = [x1; x2];
            o.yy = [y1; y2];
            scs_m.objs(k) = o;
        end
    end
endfunction
