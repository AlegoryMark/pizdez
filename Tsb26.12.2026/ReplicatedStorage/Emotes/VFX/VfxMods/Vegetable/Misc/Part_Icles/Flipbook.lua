-- ModuleScript: Flipbook
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Vegetable/Misc/Part_Icles/Flipbook

-- Decompiled with Potassium's decompiler.

local Range = require(script.Parent.Range);
local u1 = {};

local function alive(p2) -- Line: 4
    if p2 then
        p2 = p2.Parent ~= nil;
    end;

    return p2;
end;

local function getSortedTextures(p3) -- Line: 8
    local v4;

    if p3 then
        v4 = p3.Parent ~= nil;
    else
        v4 = p3;
    end;

    if not v4 then
        return nil;
    end;

    local v5 = {};

    for _, child in pairs(p3:GetChildren()) do
        if child.Texture then
            table.insert(v5, child);
        end;
    end;

    if #v5 == 0 then
        return nil;
    end;

    table.sort(v5, function(p6, p7) -- Line: 21
        return tonumber(p6.Name) < tonumber(p7.Name);
    end);
    local v8 = {};

    for _, v in ipairs(v5) do
        table.insert(v8, v.Texture);
    end;

    return v8;
end;

function u1.Loop(p9, p10, u11, u12) -- Line: 31
    -- upvalues: getSortedTextures (copy), Range (copy)
    local u13 = getSortedTextures(p10);

    if u13 and #u13 ~= 0 then
        local v14;

        if u11 then
            v14 = u11.Parent ~= nil;
        else
            v14 = u11;
        end;

        if v14 then
            local u15 = 1 / Range.RandomValueFromRange(p9.FlipbookFramerate);
            local u16 = p9.FlipbookStartRandom and (math.random(1, #u13) or 1) or 1;
            local u17 = tick();
            task.spawn(function() -- Line: 40
                -- upvalues: u11 (copy), u17 (copy), u12 (copy), u13 (copy), u16 (ref), u15 (copy)
                while true do
                    local v18 = u11;

                    if v18 then
                        v18 = v18.Parent ~= nil;
                    end;

                    if not v18 or tick() - u17 >= u12 then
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
    end;
end;

function u1.OneShot(p19, p20, u21, p22) -- Line: 52
    -- upvalues: getSortedTextures (copy)
    local u23 = getSortedTextures(p20);

    if u23 and #u23 ~= 0 then
        local v24;

        if u21 then
            v24 = u21.Parent ~= nil;
        else
            v24 = u21;
        end;

        if v24 then
            local u25 = p22 / #u23;
            local u26 = p19.FlipbookStartRandom and (math.random(1, #u23) or 1) or 1;
            task.spawn(function() -- Line: 59
                -- upvalues: u23 (copy), u21 (copy), u26 (ref), u25 (copy)
                for i = 1, #u23 do
                    local v27 = u21;

                    if v27 then
                        v27 = v27.Parent ~= nil;
                    end;

                    if not v27 or u26 > #u23 then
                        break;
                    end;

                    u21.Texture = u23[u26];
                    u26 = u26 + 1;
                    task.wait(u25);
                    local _ = i;
                end;
            end);
        end;
    end;
end;

function u1.Flip(p28, p29, p30, p31) -- Line: 69
    -- upvalues: u1 (copy)
    local FlipbookMode = p28.FlipbookMode;

    if FlipbookMode == Enum.ParticleFlipbookMode.Loop then
        u1.Loop(p28, p29, p30, p31);

        return;
    end;

    if FlipbookMode == Enum.ParticleFlipbookMode.OneShot then
        u1.OneShot(p28, p29, p30, p31);
    end;
end;

return u1;