-- ModuleScript: Flipbook
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Atomic/Misc/Part_Icles/Flipbook

-- Decompiled with Potassium's decompiler.

local Range = require(script.Parent.Range);
local u22 = {
    Loop = function(p1, p2, u3, u4) -- Line: 5, Name: Loop
        -- upvalues: Range (copy)
        local v5 = {};

        for _, child in pairs(p2:GetChildren()) do
            if child.Texture then
                table.insert(v5, child);
            end;
        end;

        if #v5 == 0 then
            return;
        end;

        table.sort(v5, function(p6, p7) -- Line: 16
            return tonumber(p6.Name) < tonumber(p7.Name);
        end);
        local u8 = {};

        for _, v in ipairs(v5) do
            table.insert(u8, v.Texture);
        end;

        local u9 = 1 / Range.RandomValueFromRange(p1.FlipbookFramerate);
        local u10 = p1.FlipbookStartRandom and (math.random(1, #u8) or 1) or 1;
        local u11 = tick();
        task.spawn(function() -- Line: 32
            -- upvalues: u11 (copy), u4 (copy), u3 (copy), u8 (copy), u10 (ref), u9 (copy)
            while tick() - u11 < u4 do
                u3.Texture = u8[u10];
                u10 = u10 + 1;

                if u10 > #u8 then
                    u10 = 1;
                end;

                task.wait(u9);
            end;
        end);
    end,

    OneShot = function(p12, p13, u14, p15) -- Line: 46, Name: OneShot
        local v16 = {};

        for _, child in pairs(p13:GetChildren()) do
            if child.Texture then
                table.insert(v16, child);
            end;
        end;

        if #v16 == 0 then
            return;
        end;

        table.sort(v16, function(p17, p18) -- Line: 58
            return tonumber(p17.Name) < tonumber(p18.Name);
        end);
        local u19 = {};

        for _, v in ipairs(v16) do
            table.insert(u19, v.Texture);
        end;

        if #u19 == 0 then
            return;
        end;

        local u20 = p15 / #u19;
        local u21 = p12.FlipbookStartRandom and (math.random(1, #u19) or 1) or 1;
        task.spawn(function() -- Line: 75
            -- upvalues: u19 (copy), u21 (ref), u14 (copy), u20 (copy)
            for i = 1, #u19 do
                if u21 > #u19 then
                    break;
                end;

                u14.Texture = u19[u21];
                u21 = u21 + 1;
                task.wait(u20);
                local _ = i;
            end;
        end);
    end
};

function u22.Flip(p23, p24, p25, p26) -- Line: 87
    -- upvalues: u22 (copy)
    local FlipbookMode = p23.FlipbookMode;

    if FlipbookMode == Enum.ParticleFlipbookMode.Loop then
        u22.Loop(p23, p24, p25, p26);

        return;
    end;

    if FlipbookMode ~= Enum.ParticleFlipbookMode.OneShot then
        return;
    end;

    u22.OneShot(p23, p24, p25, p26);
end;

return u22;