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
