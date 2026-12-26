-- ModuleScript: Thinking
-- Path: ReplicatedStorage/Emotes/Defs/Thinking

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;
    local props = p1.props;

    return {
        Animation = 17862470017,
        Looped = true,
        Stun = "Slowed",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://17862530320",
                Volume = 0.98,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: createHand (copy), u2 (copy), props (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);

            for i = 1, 3 do
                local v11 = props.HmmDot:Clone();
                v11.Name = i;
                v11.Parent = u2;
                local Motor6D = Instance.new("Motor6D");
                Motor6D.C0 = CFrame.new(-1.493, 1.17, -0.086) * CFrame.Angles(0, 3.141592653589793, 0);
                Motor6D.Name = i;
                Motor6D.Part0 = u2.Torso;
                Motor6D.Part1 = v11;
                Motor6D.Parent = u2.Torso;
                v11:SetAttribute("EmoteProperty", true);
                Motor6D:SetAttribute("EmoteProperty", true);
                table.insert(p8, v11);
                table.insert(p8, Motor6D);
                local _ = i;
            end;
        end
    };
end;