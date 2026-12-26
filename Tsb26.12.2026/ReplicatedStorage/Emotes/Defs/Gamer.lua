-- ModuleScript: Gamer
-- Path: ReplicatedStorage/Emotes/Defs/Gamer

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 135067453512312,
        Stun = "Slowed",
        Looped = true,
        Sounds = { {
                SoundId = "rbxassetid://84400761601453",
                Volume = 1.5,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.gameboi:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local gameboi = v11.gameboi;
            gameboi:SetAttribute("EmoteProperty", true);
            table.insert(p8, gameboi);
            p10.md = gameboi;
            gameboi.Part0 = u2["Left Arm"];
            gameboi.Part1 = v11;
            gameboi.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end
    };
end;