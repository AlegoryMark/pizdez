-- ModuleScript: Bouncy
-- Path: ReplicatedStorage/Emotes/Defs/Bouncy

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Fix = true,
        Animation = 14659143045,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://14659137741",
                Volume = 0.9,
                TimePosition = 0,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Bounce.Sphere:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            v11.BrickColor = BrickColor.Random();
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.md = v12;
            v12.Name = "Sphere";
            v12.Part0 = u2.PrimaryPart;
            v12.Part1 = v11;
            v12.Parent = u2.PrimaryPart;
            v11.Parent = u2;
        end
    };
end;