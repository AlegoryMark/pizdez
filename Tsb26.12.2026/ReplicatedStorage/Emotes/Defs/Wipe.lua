-- ModuleScript: Wipe
-- Path: ReplicatedStorage/Emotes/Defs/Wipe

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;

    return {
        Animation = 101859186770986,
        HideWeapon = true,
        Stun = "Freeze",
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://120656055302454",
                Volume = 2
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: script (copy), u2 (copy), cs (copy), u4 (copy), u3 (copy)
            local Wipe = script.Wipe;
            local v11 = Wipe.Glasses:Clone();
            v11.Parent = u2.Head;
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            v12.Part0 = u2.Head;
            v12.Part1 = v11;
            v12.Parent = u2.Head;
            local v13 = Wipe["forget device"]:Clone();
            v13.Parent = u2;
            local Mm = v13.Mm;
            Mm.Part0 = u2["Right Arm"];
            Mm.Part1 = v13["memory stick"];
            Mm.Parent = u2["Right Arm"];
            Mm.Name = "memory stick";

            for _, v in pairs({
                v11,
                v12,
                Mm,
                v13
            }) do
                v:SetAttribute("EmoteProperty", true);
                table.insert(p8, v);
                cs:AddTag(v, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            end;
        end
    };
end;