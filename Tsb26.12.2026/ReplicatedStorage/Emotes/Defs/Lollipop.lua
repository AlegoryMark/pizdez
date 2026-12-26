-- ModuleScript: Lollipop
-- Path: ReplicatedStorage/Emotes/Defs/Lollipop

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 18897505064,
        Idle = 18897508344,
        Stun = "Slowed",
        StunAttribute = 1.5,
        Keyframes = {},
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.LeftHandlecand:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            v11.Name = "LeftHandle";
            local LeftHandle = v11.LeftHandle;
            LeftHandle:SetAttribute("EmoteProperty", true);
            table.insert(p8, LeftHandle);
            p10.md = LeftHandle;
            LeftHandle.Part0 = u2["Left Arm"];
            LeftHandle.Part1 = v11;
            LeftHandle.Parent = u2["Left Arm"];
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://18844183460",
                Volume = 1,
                Parent = v11
            }):Play();
        end
    };
end;