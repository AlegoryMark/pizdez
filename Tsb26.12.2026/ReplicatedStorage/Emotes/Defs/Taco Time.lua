-- ModuleScript: Taco Time
-- Path: ReplicatedStorage/Emotes/Defs/Taco Time

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Looped = true,
        HideWeapon = true,
        Animation = 17107076756,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://1846971107",
                Volume = 0.4,
                Looped = true,
                TimePosition = 0.1,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.TACO1:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local TACO1 = v11.TACO1;
            TACO1:SetAttribute("EmoteProperty", true);
            table.insert(p8, TACO1);
            p10.md = TACO1;
            TACO1.Part0 = u2["Right Arm"];
            TACO1.Part1 = v11;
            TACO1.Parent = u2["Right Arm"];
            v11.Parent = u2;
            local v12 = props.TACO2:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local TACO2 = v12.TACO2;
            TACO2:SetAttribute("EmoteProperty", true);
            table.insert(p8, TACO2);
            p10.md = TACO2;
            TACO2.Part0 = u2["Left Arm"];
            TACO2.Part1 = v12;
            TACO2.Parent = u2["Left Arm"];
            v12.Parent = u2;
        end
    };
end;