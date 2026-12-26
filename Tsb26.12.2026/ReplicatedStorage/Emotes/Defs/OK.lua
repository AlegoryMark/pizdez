-- ModuleScript: OK
-- Path: ReplicatedStorage/Emotes/Defs/OK

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 0,
        Sounds = { {
                SoundId = "rbxassetid://13722809593",
                Volume = 1
            } },

        Startup = function() -- Line: 12, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local u8 = props.BillboardGui:Clone();
            u8.Enabled = true;
            u8.Parent = u2.Head;
            task.delay(2, function() -- Line: 16
                -- upvalues: u8 (copy)
                game:service("TweenService"):Create(u8.ImageLabel, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    ImageTransparency = 1
                }):Play();
            end);
            game:GetService("Debris"):AddItem(u8, 3);
        end
    };
end;