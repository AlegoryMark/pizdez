-- ModuleScript: Action
-- Path: ReplicatedStorage/Emotes/Defs/Action

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17268549637,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.Clapboard:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            Handle.Part0 = u2["Left Arm"];
            Handle.Part1 = v11.Bottom;
            Handle.Name = "Bottom";
            Handle.Parent = u2["Left Arm"];
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://17268545081",
                Volume = 1,
                Parent = v11.Bottom
            }):Play();
        end
    };
end;