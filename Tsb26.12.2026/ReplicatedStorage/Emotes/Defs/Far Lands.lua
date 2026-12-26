-- ModuleScript: Far Lands
-- Path: ReplicatedStorage/Emotes/Defs/Far Lands

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 95188093937721,
        Idle = 123472525620412,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://130102260263347",
                Volume = 0.75,
                Looped = false
            },
            [0.01] = {
                SoundId = "rbxassetid://9112871516",
                Volume = 0.1,
                Looped = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 19, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Telescope:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Telescope = v11.Telescope;
            Telescope:SetAttribute("EmoteProperty", true);
            table.insert(p8, Telescope);
            p10.md = Telescope;
            Telescope.Part0 = u2["Left Arm"];
            Telescope.Part1 = v11;
            Telescope.Parent = Telescope.Part0;
            v11.Parent = u2;
            local v12 = props.RockModel:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local Motor6D = Instance.new("Motor6D");
            Motor6D:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor6D);
            p10.md = Motor6D;
            Motor6D.Part0 = u2.PrimaryPart;
            Motor6D.Part1 = v12.Rock;
            Motor6D.C0 = CFrame.new(0.518783569, -2.77656937, -1.6493988, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            Motor6D.Parent = Motor6D.Part0;
            v12.Parent = u2;
        end
    };
end;