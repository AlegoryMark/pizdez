-- ModuleScript: Watermelon
-- Path: ReplicatedStorage/Emotes/Defs/Watermelon

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17105983229,
        Looped = true,
        Stun = "Slowed",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://17105975829",
                Volume = 0.065,
                Looped = true
            },
            [0.01] = {
                SoundId = "rbxassetid://1841061037",
                Volume = 0.3,
                Looped = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 19, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Watermelon:Clone();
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