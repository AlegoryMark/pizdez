-- ModuleScript: Knife Trick
-- Path: ReplicatedStorage/Emotes/Defs/Knife Trick

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 17862340094,
        Looped = true,
        Stun = "Slowed",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://17862349589",
                Volume = 0.98,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Knife:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Knife = v11.Knife;
            Knife:SetAttribute("EmoteProperty", true);
            table.insert(p8, Knife);
            p10.md = Knife;
            Knife.Part0 = u2.HumanoidRootPart;
            Knife.Part1 = v11;
            Knife.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
        end
    };
end;