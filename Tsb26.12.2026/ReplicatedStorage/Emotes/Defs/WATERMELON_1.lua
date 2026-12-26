-- ModuleScript: WATERMELON
-- Path: ReplicatedStorage/Emotes/Defs/WATERMELON

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 17137575195,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://9045473815",
                Volume = 0.4,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Watermelon2:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Watermelon";
            Handle.Part0 = u2.HumanoidRootPart;
            Handle.Part1 = v11;
            Handle.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
        end
    };
end;