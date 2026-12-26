-- ModuleScript: Puzzled
-- Path: ReplicatedStorage/Emotes/Defs/Puzzled

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17862419034,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://17824312884",
                Volume = 1.5,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.LeftEyebrow:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local LeftEyebrow = v11.LeftEyebrow;
            LeftEyebrow:SetAttribute("EmoteProperty", true);
            table.insert(p8, LeftEyebrow);
            p10.md = LeftEyebrow;
            LeftEyebrow.Part0 = u2.Head;
            LeftEyebrow.Part1 = v11;
            LeftEyebrow.Parent = u2.Head;
            v11.Parent = u2.Head;
            local v12 = props.RightEyebrow:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local RightEyebrow = v12.RightEyebrow;
            RightEyebrow:SetAttribute("EmoteProperty", true);
            table.insert(p8, RightEyebrow);
            p10.md = RightEyebrow;
            RightEyebrow.Part0 = u2.Head;
            RightEyebrow.Part1 = v12;
            RightEyebrow.Parent = u2.Head;
            v12.Parent = u2.Head;
            local v13 = props.shades:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            p10.Handle = v13;
            local shades = v13.shades;
            shades:SetAttribute("EmoteProperty", true);
            table.insert(p8, shades);
            p10.md = shades;
            shades.Part0 = u2.Head;
            shades.Part1 = v13;
            shades.Parent = u2.Head;
            v13.Parent = u2;
            local v14 = props.mic:Clone();
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p8, v14);
            p10.Handle = v14;
            local mic = v14.mic;
            mic:SetAttribute("EmoteProperty", true);
            table.insert(p8, mic);
            p10.md = mic;
            mic.Part0 = u2["Left Arm"];
            mic.Part1 = v14;
            mic.Parent = u2["Left Arm"];
            v14.Parent = u2;
        end
    };
end;