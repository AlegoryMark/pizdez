-- ModuleScript: Moves
-- Path: ReplicatedStorage/Emotes/Defs/Moves

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Animation = 13874517117,
        Looped = true,
        Stun = "Freeze",

        Startup = function(p8) -- Line: 5, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy)
            local math_random_ret = math.random(1, 2);
            local v9 = ogsfx({
                Volume = 0.75,
                Looped = true,
                SoundId = math_random_ret == 1 and "rbxassetid://1836736766" or "rbxassetid://9044612350",
                TimePosition = math_random_ret == 1 and 19 or 1,
                Parent = u2.PrimaryPart
            });
            v9:SetAttribute("EmoteProperty", true);
            table.insert(p8, v9);
            v9:Play();
        end
    };
end;