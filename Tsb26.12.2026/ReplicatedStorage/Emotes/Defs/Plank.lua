-- ModuleScript: Plank
-- Path: ReplicatedStorage/Emotes/Defs/Plank

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Idle = 17107199838,
        HideWeapon = true,
        Animation = 17107197570,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.Plank:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            v11.Name = "Handle";
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Handle";
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Right Arm"];
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://17107178506",
                Volume = 1,
                Parent = v11
            }):Play();
        end,

        IdleSound = {
            SoundId = "rbxassetid://17107178615",
            Volume = 1,
            Looped = true
        }
    };
end;