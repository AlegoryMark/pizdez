-- ModuleScript: Flipbook
-- Path: ReplicatedStorage/Resources/CosmicUtils/Part_Icles/Flipbook

-- Decompiled with Potassium's decompiler.

local Range = require(script.Parent.Range);
local u1 = {};

local function alive(p2) -- Line: 4
    local v3 = p2 and p2.Parent and p2:IsDescendantOf(game);

    return v3;
end;

local function get_decals(p4) -- Line: 8
    local v5 = {};

    for _, child in pairs(p4:GetChildren()) do
        if child.Texture then
            table.insert(v5, child);
        end;
    end;

    table.sort(v5, function(p6, p7) -- Line: 15
        return tonumber(p6.Name) < tonumber(p7.Name);
    end);
    local v8 = {};

    for _, v in ipairs(v5) do
        table.insert(v8, v.Texture);
    end;

    return v8;
end;

function u1.Loop(p9, p10, u11, u12) -- Line: 25
    -- upvalues: get_decals (copy), Range (copy)
    local u13 = get_decals(p10);

    if #u13 == 0 then
        return;
    end;

    local v14 = Range.RandomValueFromRange(p9.FlipbookFramerate);
    local u15 = 1 / math.max(v14, 0.001);
    local u16 = p9.FlipbookStartRandom and (math.random(1, #u13) or 1) or 1;
    local u17 = tick();
    task.spawn(function() -- Line: 34
        -- upvalues: u11 (copy), u17 (copy), u12 (copy), u13 (copy), u16 (ref), u15 (copy)
        while true do
            local v18 = u11;
            local v19 = v18 and v18.Parent and v18:IsDescendantOf(game);

            if not v19 or tick() - u17 >= u12 then
                return;
            end;

            u11.Texture = u13[u16];
            u16 = u16 + 1;

            if u16 > #u13 then
                u16 = 1;
            end;

            task.wait(u15);
        end;
    end);
end;

function u1.OneShot(p20, p21, u22, p23) -- Line: 46
    -- upvalues: get_decals (copy)
    local u24 = get_decals(p21);

    if #u24 == 0 then
        return;
    end;

    local u25 = p23 / #u24;
    local u26 = p20.FlipbookStartRandom and (math.random(1, #u24) or 1) or 1;
    task.spawn(function() -- Line: 53
        -- upvalues: u24 (copy), u22 (copy), u26 (ref), u25 (copy)
        for i = 1, #u24 do
            local v27 = u22;
            local v28 = v27 and v27.Parent and v27:IsDescendantOf(game);

            if not v28 or u26 > #u24 then
                break;
            end;

            u22.Texture = u24[u26];
            u26 = u26 + 1;
            task.wait(u25);
            local _ = i;
        end;
    end);
end;

function u1.Flip(p29, p30, p31, p32) -- Line: 65
    -- upvalues: u1 (copy)
    local FlipbookMode = p29.FlipbookMode;

    if FlipbookMode == Enum.ParticleFlipbookMode.Loop then
        u1.Loop(p29, p30, p31, p32);

        return;
    end;

    if FlipbookMode == Enum.ParticleFlipbookMode.OneShot then
        u1.OneShot(p29, p30, p31, p32);
    end;
end;

return u1;