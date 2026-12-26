-- ModuleScript: Rock Paper Scissor
-- Path: ReplicatedStorage/Emotes/Defs/Rock Paper Scissor

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;
    local ts = p1.ts;

    return {
        Tag = "rps",
        Animation = 14519894954,
        Looped = false,
        Stun = "Freeze",
        Keyframes = {
            show = function(p8, p9) -- Line: 6
                -- upvalues: props (copy), u2 (copy), ts (copy)
                local u10 = props.RPS:Clone();
                u10:SetAttribute("EmoteProperty", true);
                table.insert(p9, u10);
                u10.ImageLabel.Image = ({ "rbxassetid://14519869178", "rbxassetid://14519869488", "rbxassetid://14519869787" })[math.random(1, 3)];
                u10.Parent = u2["Left Arm"];
                u10.Enabled = true;
                task.delay(1, function() -- Line: 18
                    -- upvalues: ts (ref), u10 (copy)
                    ts:Create(u10.ImageLabel, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Size = UDim2.new(0, 0, 0, 0)
                    }):Play();
                end);
            end
        },

        Startup = function() -- Line: 26, Name: Startup
        end,

        Dual = {
            DoBoth = false,
            Dist = 7.2,

            Callback = function(p11, p12, p13, p14) -- Line: 33, Name: Callback
                -- upvalues: ogsfx (copy)
                local u15, v16 = ogsfx({
                    SoundId = "rbxassetid://14519690317",
                    Volume = 1.5,
                    CFrame = CFrame.new()
                });
                task.delay(0.15, function() -- Line: 40
                    -- upvalues: u15 (copy)
                    if u15.Parent then
                        u15:Play();
                    end;
                end);
                v16.Parent = p11.PrimaryPart;
                v16.WorldPosition = (p11.PrimaryPart.CFrame * CFrame.new(0, 0, -p14 / 2)).Position;
            end
        }
    };
end;