-- ModuleScript: Keyboard Warrior
-- Path: ReplicatedStorage/Emotes/Defs/Keyboard Warrior

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 14357783332,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://14357786890",
                Volume = 1.25,
                Looped = true
            } },

        Startup = function(p8) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v9 = props.Keyboard.Handle:Clone();
            v9:SetAttribute("EmoteProperty", true);
            table.insert(p8, v9);
            local v10 = props.Keyboard.M6D:Clone();
            v10:SetAttribute("EmoteProperty", true);
            table.insert(p8, v10);
            v10.Name = "Handle";
            v10.Part0 = u2.HumanoidRootPart;
            v10.Part1 = v9;
            v10.Parent = u2.HumanoidRootPart;
            v9.Parent = u2;
        end
    };
end;