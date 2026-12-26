-- ModuleScript: Brandish
-- Path: ReplicatedStorage/Emotes/Defs/Brandish

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;

    return {
        Animation = 118348576994412,
        HideWeapon = true,
        Stun = "Freeze",
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://106623487113969",
                ParentTorso = true,
                Volume = 1
            } },

        Startup = function(p8, p9, p10) -- Line: 18, Name: Startup
            -- upvalues: script (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = script.Rapier:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Motor6D = Instance.new("Motor6D");
            Motor6D:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor6D);
            Motor6D.Name = "HandleR";
            Motor6D.Part0 = u2["Right Arm"];
            Motor6D.Part1 = v11.HandleR;
            Motor6D.C0 = CFrame.new(0, -1, 0);
            Motor6D.Parent = u2["Right Arm"];
            v11.Parent = u2;
            p10.Rapier = v11;
        end
    };
end;