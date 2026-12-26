-- ModuleScript: Road Trip
-- Path: ReplicatedStorage/Emotes/Defs/Road Trip

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Idle = 17863104140,
        Animation = 17861887753,
        Stun = "Slowed",
        StunAttribute = 1,
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://17837049421",
                Volume = 1,
                Looped = false
            } },
        IdleSound = {
            SoundId = "rbxassetid://17862032072",
            Volume = 0.35,
            Looped = true
        },

        Startup = function(p8, p9, p10) -- Line: 19, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Car:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Car";
            Handle.Part0 = u2.HumanoidRootPart;
            Handle.Part1 = v11;
            v11.Parent = u2;
        end
    };
end;