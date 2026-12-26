-- ModuleScript: Heh
-- Path: ReplicatedStorage/Emotes/Defs/Heh

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Animation = 13773978314,
        Looped = false,
        Stun = "Freeze",
        Keyframes = {
            start = function(p8, p9) -- Line: 7
                -- upvalues: props (copy), u2 (copy), ogsfx (copy)
                local v10 = props.Glasses:Clone();
                v10:SetAttribute("EmoteProperty", true);
                v10.Parent = u2;
                table.insert(p9, v10);
                local Motor6D = Instance.new("Motor6D");
                Motor6D:SetAttribute("EmoteProperty", true);
                table.insert(p9, Motor6D);
                Motor6D.Part0 = u2["Left Arm"];
                Motor6D.C0 = CFrame.new(
                    0.00482857227,
                    -0.974339962,
                    -0.0985401124,
                    0.99999547,
                    1.35184547e-27,
                    -3.3606216e-28,
                    1.00842308e-27,
                    -0.0216581449,
                    0.999762356,
                    0,
                    -0.999764025,
                    -0.0216580443
                );
                Motor6D.Part1 = v10.Handle;
                Motor6D.Parent = u2["Left Arm"];
                local u11 = ogsfx({
                    SoundId = "rbxassetid://13773962010",
                    Volume = 1.5,
                    PlaybackSpeed = 1.15,
                    Parent = v10.Handle
                });
                u11:Play();
                task.delay(0.5, function() -- Line: 28
                    -- upvalues: u11 (copy)
                    game:service("TweenService"):Create(u11, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Volume = 0
                    }):Play();
                end);
                p8.glasses = v10;
                ogsfx({
                    SoundId = "rbxassetid://3929467229",
                    PlaybackSpeed = 1.5,
                    Volume = 0.4,
                    Parent = u2.Head
                }):Play();
            end,

            vfx = function(p12, p13) -- Line: 44
                -- upvalues: ogsfx (copy), u2 (copy), script (copy)
                ogsfx({
                    SoundId = "rbxassetid://13773869254",
                    PlaybackSpeed = 1,
                    Volume = 0.9,
                    Parent = u2.Head
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://12332220659",
                    Volume = 0.35,
                    PlaybackSpeed = 1.35,
                    Parent = u2.Head
                }):Play();
                local Attachment = Instance.new("Attachment");
                Attachment:SetAttribute("EmoteProperty", true);
                Attachment.CFrame = CFrame.new(
                    -0.239279747,
                    0.309562922,
                    -0.575252533,
                    -0.0331349373,
                    -0.72963804,
                    -0.683030546,
                    -0.989827991,
                    -0.0706492513,
                    0.123488307,
                    -0.138357326,
                    0.68017441,
                    -0.719875157
                );
                Attachment.Parent = u2.Head;
                table.insert(p13, Attachment);

                for _, child in pairs(script.Shine:GetChildren()) do
                    local v14 = child:Clone();
                    v14.Parent = Attachment;
                    shared.resizeparticle(v14, 1.5);
                    v14:Emit(1);
                end;

                if p12.glasses then
                    local glasses = p12.glasses;

                    for _, v in pairs({ glasses.Glass1, glasses.Glass2 }) do
                        v.Material = Enum.Material.Neon;
                        v.Color = Color3.new(1, 1, 1);
                        v.Transparency = 0;
                        task.delay(0.5, function() -- Line: 77
                            -- upvalues: v (copy)
                            game:service("TweenService"):Create(v, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Transparency = 0.75,
                                Color = Color3.fromRGB(105, 102, 92)
                            }):Play();
                        end);
                    end;
                end;
            end,

            gone = function(p15) -- Line: 87
                if p15.glasses then
                    p15.glasses:Destroy();
                end;
            end,

            away = function() -- Line: 93
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://12981991293",
                    PlaybackSpeed = 1.5,
                    Volume = 0.4,
                    Parent = u2.Head
                }):Play();
            end
        }
    };
end;