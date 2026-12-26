-- ModuleScript: Surrender
-- Path: ReplicatedStorage/Emotes/Defs/Surrender

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17107015056,
        Idle = 17107016598,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://17106985996",
                Volume = 0.85
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.surrender_Flag:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v11.Pole;
            Handle.Name = "Pole";
            Handle.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end,

        IdleSound = {
            SoundId = "rbxassetid://17106985885",
            Volume = 0.35,
            Looped = true
        }
    };
end;