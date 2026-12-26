-- ModuleScript: Watermelon Spin
-- Path: ReplicatedStorage/Emotes/Defs/Watermelon Spin

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 17863063827,
        Stun = "Slowed",
        Looped = true,
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://17863074688",
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.WatermelonSpin:Clone();
            v11.Name = "WaterMelon";
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Watermelon";
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end
    };
end;