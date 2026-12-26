-- ModuleScript: Recut
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/Recut

-- Decompiled with Potassium's decompiler.

local Sites = require(script.Parent.Sites);
local Pieces = require(script.Parent.Pieces);
local v1 = {};

local function partFrame(p2) -- Line: 56
    return p2.rest * p2.box:Inverse();
end;

local function stands(p3, p4) -- Line: 60
    local v5 = p3.pieces[p4];
    local v6;

    if p3.state[p4] == 0 and p3.pendingPush[p4] == nil then
        v6 = not v5.retired and not v5.fixed;
    else
        v6 = false;
    end;

    return v6;
end;

local function nearest(p7, p8) -- Line: 66
    local v9 = (1 / 0);
    local v10 = nil;

    for i, v in ipairs(p7) do
        local Magnitude = (v - p8).Magnitude;

        if Magnitude < v9 then
            v10 = i;
            v9 = Magnitude;
        end;
    end;

    return v10;
end;

local function ownerOf(p11, p12, p13) -- Line: 81
    local pieceOf = p12.pieceOf;
    local v14 = (1 / 0);
    local v15 = nil;

    for i, v in ipairs(p12.sites) do
        local Magnitude = (v - p13).Magnitude;

        if Magnitude < v14 then
            v15 = i;
            v14 = Magnitude;
        end;
    end;

    local v16 = pieceOf[v15];

    while v16 do
        local v17 = p11.pieces[v16];

        if not v17.retired then
            return v16;
        end;

        local children = v17.children;
        local v18 = (1 / 0);
        local v19 = nil;

        for i, v in ipairs(v17.cutPoints) do
            local Magnitude = (v - p13).Magnitude;

            if Magnitude < v18 then
                v19 = i;
                v18 = Magnitude;
            end;
        end;

        v16 = children[v19];
    end;

    return nil;
end;

local function grounds(p20) -- Line: 96
    local v21 = {};
    local v22 = {};
    local v23 = 0;

    for i, v in ipairs(p20.pieces) do
        if not v.retired then
            v23 = v23 + 1;
        end;

        if v.box and (v.siteIndex and not v.fixed) then
            local v24 = v.cut or v.part;
            local v25 = v21[v24];

            if not v25 then
                local Size = v.part.Size;

                if v.cut then
                    Size = v.cut.size;
                end;

                v25 = {
                    size = Size
                };
                v25.face = v.cut and v.cut.face;
                v25.frame = v.rest * v.box:Inverse();
                v25.pieceOf = {};
                v25.strikes = {};
                v25.pieces = {};
                v21[v24] = v25;
                table.insert(v22, v25);
            end;

            table.insert(v25.pieces, i);

            if v.sites then
                v25.sites = v.sites;
                v25.pieceOf[v.siteIndex] = i;
            end;

            if v.strike and not table.find(v25.strikes, v.strike) then
                table.insert(v25.strikes, v.strike);
            end;
        end;
    end;

    return v22, v23;
end;

local function planGround(p26, p27, p28, p29, p30, p31, p32) -- Line: 131
    -- upvalues: Sites (copy), ownerOf (copy)
    if not p27.sites or #p27.strikes == 0 then
        return 0;
    end;

    local frame = p27.frame;
    local size = p27.size;
    local v33 = frame:PointToObjectSpace(p28);
    local v34 = Sites.count(size, p30);

    if v34 < 2 or (v33 - Sites.hitIn(size, v33)).Magnitude > p29 * Sites.RUN_ON then
        return 0;
    end;

    local v35, v36 = Sites.cracks(size, v34, v33, p29, p31, p27.face);
    local v37 = p27.strikes[1];
    local v38 = frame:VectorToObjectSpace(v37.normal);

    if v36.normal:Dot(v38) < 0.99 then
        return 0;
    end;

    local v39 = frame:PointToWorldSpace(v36.origin);
    local v40 = {
        origin = v39,
        normal = v37.normal,
        reach = v36.reach,
        crust = v37.crust
    };
    local v41 = v38 * ((v36.crust - v37.crust) / 2);
    local v42 = {};

    for _, v in ipairs(v35) do
        local v43 = v + v41;
        local v44 = ownerOf(p26, p27, v43);

        if v44 then
            local v45 = p26.pieces[v44];
            local v46;

            if p26.state[v44] == 0 and p26.pendingPush[v44] == nil then
                v46 = not v45.retired and not v45.fixed;
            else
                v46 = false;
            end;

            if v46 then
                local v47 = v42[v44];

                if not v47 then
                    v47 = {};
                    v42[v44] = v47;
                end;

                table.insert(v47, v43);
            end;
        end;
    end;

    local v48 = 0;

    for _, v in ipairs(p27.pieces) do
        local v49 = p26.pieces[v];
        local v50;

        if p26.state[v] == 0 and p26.pendingPush[v] == nil then
            v50 = not v49.retired and not v49.fixed;
        else
            v50 = false;
        end;

        if v50 then
            local v51 = p26.pieces[v];
            local v52 = v51.rest.Position - v39;
            local v53 = (v52 - v37.normal * v52:Dot(v37.normal)).Magnitude <= v40.reach;
            local v54 = v42[v];

            if v54 and (#v54 >= 2 and v51.reach >= 1.5) then
                table.insert(p32.jobs, {
                    index = v,
                    template = v51.shard,
                    points = v54,
                    strike = v40,
                    within = v53
                });
                v48 = v48 + (#v54 - 1);
            elseif v53 then
                table.insert(p32.joins, {
                    index = v,
                    strike = v40
                });
            end;
        end;
    end;

    return v48;
end;

local function fit(p55, p56) -- Line: 188
    local v57 = {};

    for _, v in ipairs(p55.jobs) do
        local points = v.points;
        local v58 = v;

        for i = #points, math.max(p56 + 2, 1), -1 do
            points[i] = nil;
            local _ = i;
        end;

        if #points >= 2 then
            p56 = p56 - (#points - 1);
            table.insert(v57, v58);
        elseif v58.within then
            table.insert(p55.joins, {
                index = v58.index,
                strike = v58.strike
            });
        end;
    end;

    p55.jobs = v57;
end;

function v1.plan(p59, p60, p61, p62, p63) -- Line: 205
    -- upvalues: grounds (copy), planGround (copy), Sites (copy), fit (copy)
    local v64, v65 = grounds(p59);
    local v66 = {
        jobs = {},
        joins = {}
    };

    for i, v in ipairs(v64) do
        planGround(p59, v, p60, p61, p62, Sites.sequence(p63 + i * 7919), v66);
    end;

    if #v66.jobs == 0 and #v66.joins == 0 then
        return nil;
    end;

    fit(v66, p59.settings.MaxPieces - v65);

    return v66;
end;

local function replace(p67, p68, p69, p70, p71, p72) -- Line: 222
    -- upvalues: Pieces (copy)
    local v73 = p67.pieces[p68.index];
    local siblings = v73.siblings;
    local table_find_ret = table.find(siblings, p68.index);

    if table_find_ret then
        table.remove(siblings, table_find_ret);
    end;

    local v74 = p67.crackFrame[p68.index];
    local v75 = {};
    local v76 = nil;

    for _, v in ipairs(p69) do
        local v77 = v73.rest * v73.box:ToObjectSpace(v.box);
        local v78 = Pieces.ofShard(v73.part, v77, v);
        v78.siblings = siblings;
        v78.strike = p68.strike;
        v78.cut = v73.cut;

        if v73.cut and Pieces.touchesSide(v.box, v78.halfExt, v73.cut) then
            v78.atEdge = true;
        end;

        table.insert(p67.pieces, v78);
        local v79 = #p67.pieces;
        p67.state[v79] = 0;
        table.insert(siblings, v79);
        table.insert(p70, v79);

        if v.siteIndex then
            v75[v.siteIndex] = v79;
        end;

        v76 = v76 or v79;

        if v74 then
            local v80 = v74 * v73.rest:ToObjectSpace(v77);
            p67.crackFrame[v79] = v80;
            table.insert(p71, v79);
            table.insert(p72, v80);
        end;
    end;

    v73.retired = true;
    v73.children = v75;
    v73.cutPoints = p68.points;
    p67.state[p68.index] = 3;
    p67.cracked[p68.index] = nil;
    p67.crackFrame[p68.index] = nil;
    p67.display.drop(p68.index);

    if not v74 then
        p67.hidden = p67.hidden + 1;
    end;

    p67.display.wake(v76);
end;

function v1.apply(u81, p82, p83) -- Line: 272
    -- upvalues: replace (copy)
    local u84 = {};

    local function join(p85, p86) -- Line: 276
        -- upvalues: u81 (copy), u84 (copy)
        local v87 = u81;
        local v88 = v87.pieces[p85];
        local v89;

        if v87.state[p85] == 0 and v87.pendingPush[p85] == nil then
            v89 = not v88.retired and not v88.fixed;
        else
            v89 = false;
        end;

        if not v89 then
            return;
        end;

        u81.pieces[p85].strike = p86;
        u81.cracked[p85] = nil;
        table.insert(u84, p85);
    end;

    local v90 = {};
    local v91 = {};

    for i, v in ipairs(p82.jobs) do
        local v92 = p83[i];
        local v93, v94, v95, v96;

        if v92 and #v92 >= 2 then
            local index = v.index;
            local v97 = u81.pieces[index];
            local v98;

            if u81.state[index] == 0 and u81.pendingPush[index] == nil then
                v98 = not v97.retired and not v97.fixed;
            else
                v98 = false;
            end;

            if v98 then
                replace(u81, v, v92, u84, v90, v91);
            elseif v.within then
                v93 = v.index;
                v94 = v.strike;
                v95 = u81.pieces[v93];

                if u81.state[v93] == 0 and u81.pendingPush[v93] == nil then
                    v96 = not v95.retired and not v95.fixed;
                else
                    v96 = false;
                end;

                if v96 then
                    u81.pieces[v93].strike = v94;
                    u81.cracked[v93] = nil;
                    table.insert(u84, v93);
                end;
            end;
        elseif v.within then
            v93 = v.index;
            v94 = v.strike;
            v95 = u81.pieces[v93];

            if u81.state[v93] == 0 and u81.pendingPush[v93] == nil then
                v96 = not v95.retired and not v95.fixed;
            else
                v96 = false;
            end;

            if v96 then
                u81.pieces[v93].strike = v94;
                u81.cracked[v93] = nil;
                table.insert(u84, v93);
            end;
        end;
    end;

    for _, v in ipairs(p82.joins) do
        local index = v.index;
        local strike = v.strike;
        local v99 = u81.pieces[index];
        local v100;

        if u81.state[index] == 0 and u81.pendingPush[index] == nil then
            v100 = not v99.retired and not v99.fixed;
        else
            v100 = false;
        end;

        if v100 then
            u81.pieces[index].strike = strike;
            u81.cracked[index] = nil;
            table.insert(u84, index);
        end;
    end;

    if #v90 > 0 then
        u81.display.move(v90, v91, #v90);
    end;

    u81.support = nil;

    return u84;
end;

return v1;