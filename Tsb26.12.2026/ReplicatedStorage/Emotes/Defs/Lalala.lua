-- ModuleScript: Lalala
-- Path: ReplicatedStorage/Emotes/Defs/Lalala

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Tag = "lalala",
        Animation = 18897655615,
        Looped = true,
        Stun = "Freeze",

        Startup = function() -- Line: 5, Name: Startup
        end,

        Sounds = { {
                SoundId = "rbxassetid://17097669113",
                Volume = 1
            } },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 17
                p10:AdjustSpeed(0);
            end
        },
        Dual = {
            DoBoth = false,
            Dist = 3.8,
            Freeze = false,
            Attach = true,
            NoRotate = (1 / 0),
            RotateCheck = true,

            Callback = function(u11, u12, p13, p14) -- Line: 29, Name: Callback
                -- upvalues: ogsfx (copy)
                local u15, _ = ogsfx({
                    SoundId = "rbxassetid://18828726970",
                    Looped = true,
                    Volume = 1
                });
                u15.Parent = u11.PrimaryPart;
                u15:Play();
                local v16, _ = ogsfx({
                    SoundId = "rbxassetid://9038380332",
                    Looped = true,
                    Volume = 0.2
                });
                v16.Parent = u11.PrimaryPart;
                v16:Play();
                local AnimationPlayer = require(u11.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function v18(p17) -- Line: 54
                    -- upvalues: AnimationPlayer (copy), u11 (copy)
                    return AnimationPlayer.playAnimation(u11:FindFirstChild("Humanoid"), p17);
                end;

                local AnimationPlayer2 = require(u12.CharacterHandler:WaitForChild("AnimationPlayer"));
                local u20 = (function(p19) -- Line: 62
                    -- upvalues: AnimationPlayer2 (copy), u12 (copy)
                    return AnimationPlayer2.playAnimation(u12:FindFirstChild("Humanoid"), p19);
                end)(18897652035);
                u20.Priority = Enum.AnimationPriority.Action4;
                u20.Looped = true;
                u20:AdjustWeight(1);
                u20:Play();
                table.insert(p13, u20);
                local u21 = v18(18897657904);
                u21.Priority = Enum.AnimationPriority.Action4;
                u21.Looped = true;
                u21:AdjustWeight(1);
                u21:Play();
                table.insert(p13, u21);
                task.spawn(function() -- Line: 81
                    -- upvalues: u15 (copy), u21 (copy), u20 (copy)
                    local v22 = 1;

                    repeat
                        task.wait(0.5);
                        v22 = v22 + 0.0071428571428571435;
                        u15.PlaybackSpeed = v22;
                        u21:AdjustSpeed(v22);
                        u20:AdjustSpeed(v22);
                    until not (u21.IsPlaying and u20.IsPlaying);
                end);
            end
        },
        AnimationFixes = { 18897652035, 18897657904 }
    };
end;