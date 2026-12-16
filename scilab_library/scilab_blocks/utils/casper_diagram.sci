/* Build a diagram from a script (used by scripts/casper_flow.py make).

   casper_add_block(scs_m, type, name, params_json, x, y)
       instantiate the block 'type', name it, and set parameters through the block's own
       'set' (with the headless mask: PYTHON_GUI must point at utils/headless_python), so its
       ports are the ones the parameters give.
   casper_add_link(scs_m, srcname, srcport, dstname, dstport)
       link an output port of one block to an input port of another, by block name and port
       label (the labels shown on the block, e.g. 'dout', 'user_data_in'). */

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

function [scs_m] = casper_add_link(scs_m, srcname, srcport, dstname, dstport)
    i = casper_find_block(scs_m, srcname);
    j = casper_find_block(scs_m, dstname);
    bi = scs_m.objs(i);
    bj = scs_m.objs(j);
    p = casper_find_port(bi.graphics.out_label, srcport, srcname, 'output');
    q = casper_find_port(bj.graphics.in_label, dstport, dstname, 'input');
    x1 = bi.graphics.orig(1) + bi.graphics.sz(1);
    y1 = bi.graphics.orig(2) + bi.graphics.sz(2) / 2;
    x2 = bj.graphics.orig(1);
    y2 = bj.graphics.orig(2) + bj.graphics.sz(2) / 2;
    k = length(scs_m.objs) + 1;
    scs_m.objs(k) = scicos_link(xx = [x1; x2], yy = [y1; y2], ct = [1, 1], from = [i, p, 0], to = [j, q, 1]);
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
    src = [];
    dst = [];
    for k = 1:n
        o = scs_m.objs(k);
        if typeof(o) == 'Block' then
            blocks = [blocks, k];
        elseif typeof(o) == 'Link' then
            src = [src, o.from(1)];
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
    // link end points from the final positions (Xcos re-attaches them to the ports anyway)
    for k = 1:n
        o = scs_m.objs(k);
        if typeof(o) == 'Link' then
            bi = scs_m.objs(o.from(1));
            bj = scs_m.objs(o.to(1));
            o.xx = [bi.graphics.orig(1) + scale * bi.graphics.sz(1); bj.graphics.orig(1)];
            o.yy = [bi.graphics.orig(2) - 30 * o.from(2); bj.graphics.orig(2) - 30 * o.to(2)];
            scs_m.objs(k) = o;
        end
    end
endfunction
