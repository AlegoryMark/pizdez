-- ModuleScript: Rainy
-- Path: ReplicatedStorage/Emotes/Defs/Rainy

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        Looped = true,
        HideWeapon = true,
        Animation = 17121695329,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 10, Name: Startup
            -- upvalues: script (copy), u2 (copy), ogsfx (copy)
            local v11 = script.Cloud:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Weld = Instance.new("Weld");
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = v11;
            Weld.C0 = CFrame.new(0, 6.6855607, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            Weld.Parent = v11;
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://17121715447",
                Volume = 1,
                Looped = true,
                Parent = v11
            }):Play();
        end
    };
end;