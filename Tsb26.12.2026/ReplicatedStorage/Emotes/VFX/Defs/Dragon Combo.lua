-- ModuleScript: Dragon Combo
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Dragon Combo

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local mainfunc = p1.mainfunc;

    return {
        CanRotate = true,
        ManualVfxMarkers = {
            kick = function(p2) -- Line: 8
                -- upvalues: mainfunc (copy), script (copy)
                local Char = p2.Char;
                mainfunc({
                    TempWc = true,
                    Part = script.RealAssets["Dragon Combo"].FirstKick,
                    CFrame = p2.Char.PrimaryPart.CFrame * CFrame.new(-0.194038391, 0.110570431, -2.67600632, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                    cleanup = p2.cleanup,
                    Char = Char,
                    WeldData = {
                        DeletionTime = 0.125,
                        Part0 = p2.PrimaryPart
                    }
                });
            end,

            knee = function(p3) -- Line: 24
                -- upvalues: mainfunc (copy), script (copy)
                local Char = p3.Char;
                mainfunc({
                    TempWc = true,
                    Part = script.RealAssets["Dragon Combo"].SecondKick,
                    CFrame = p3.Char.PrimaryPart.CFrame * CFrame.new(
                        0.419416428,
                        0.213001251,
                        -2.73835373,
                        1,
                        0,
                        0,
                        0,
                        0.987193644,
                        -0.159526601,
                        0,
                        0.159526601,
                        0.987193644
                    ),
                    cleanup = p3.cleanup,
                    Char = Char,
                    WeldData = {
                        DeletionTime = 0.125,
                        Part0 = p3.PrimaryPart
                    }
                });
            end,

            elbow = function(p4) -- Line: 41
                -- upvalues: mainfunc (copy), script (copy)
                local Char = p4.Char;
                mainfunc({
                    TempWc = true,
                    Part = script.RealAssets["Dragon Combo"].Punch,
                    CFrame = p4.Char.PrimaryPart.CFrame * CFrame.new(
                        -0.108257294,
                        1.001791,
                        -2.73835373,
                        1,
                        0,
                        0,
                        0,
                        0.987193644,
                        -0.159526601,
                        0,
                        0.159526601,
                        0.987193644
                    ),
                    cleanup = p4.cleanup,
                    Char = Char,
                    WeldData = {
                        DeletionTime = 0.125,
                        Part0 = p4.PrimaryPart
                    }
                });
            end,

            before = function(p5) -- Line: 57
                -- upvalues: script (copy)
                local Char = p5.Char;
                local v6 = script.RealAssets["Dragon Combo"].Spin:Clone();
                v6:SetAttribute("CleanupVfx", true);
                game.Debris:AddItem(v6, 4);
                table.insert(p5.cleanup, v6);
                v6.Parent = workspace.Thrown;
                v6.CFrame = p5.Char.PrimaryPart.CFrame * CFrame.new(
                    -0.0667285919,
                    0.276163578,
                    -0.00317764282,
                    0.938543797,
                    -0.260623813,
                    0.226298034,
                    0.241059393,
                    0.964180171,
                    0.110667206,
                    -0.247034445,
                    -0.049314931,
                    0.967751026
                );
                v6.Anchored = false;
                local WeldConstraint = Instance.new("WeldConstraint");
                WeldConstraint.Part0 = Char.PrimaryPart;
                WeldConstraint.Part1 = v6;
                WeldConstraint.Parent = v6;
                game.Debris:AddItem(WeldConstraint, 1);
            end,

            connect = function(p7) -- Line: 77
                -- upvalues: script (copy)
                local _ = p7.Char;
                local cleanup = p7.cleanup;
                local v9 = (function(p8) -- Line: 81
                    -- upvalues: cleanup (copy)
                    for _, v in pairs(cleanup) do
                        if tostring(v) ~= "Connection" and (typeof(v) ~= "thread" and (v:IsA("Part") and (tostring(v) == p8 and v:GetAttribute("CleanupVfx")))) then
                            return v;
                        end;
                    end;
                end)("Spin");

                for _, descendant in pairs(v9:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                local u10 = script.RealAssets["Dragon Combo"].Last:Clone();
                u10:SetAttribute("CleanupVfx", true);
                game.Debris:AddItem(u10, 4);
                table.insert(p7.cleanup, u10);
                u10.Parent = workspace.Thrown;
                u10.Anchored = true;
                u10.CFrame = p7.Char.PrimaryPart.CFrame * CFrame.new(
                    1.15736961,
                    2.35800409,
                    -2.05744553,
                    0.946060956,
                    0.0924426466,
                    0.310521185,
                    0.0847944021,
                    0.854376137,
                    -0.512690306,
                    -0.312696338,
                    0.511366844,
                    0.800453186
                );

                for _, descendant in pairs(u10:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                        shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                    end;
                end;

                local task_delay_ret = task.delay(0.1, function() -- Line: 115
                    -- upvalues: u10 (copy)
                    if not (u10 and u10.Parent) then
                        return;
                    end;

                    for _, descendant in pairs(u10:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") and descendant.Name == "Lines" then
                            descendant.TimeScale = 0.05;
                            game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                TimeScale = 1
                            }):Play();
                            task.delay(0.8, function() -- Line: 122
                                -- upvalues: descendant (copy)
                                descendant.Enabled = false;
                            end);
                        end;
                    end;
                end);
                table.insert(p7.cleanup, task_delay_ret);
            end,

            here = function(p11) -- Line: 131
                -- upvalues: mainfunc (copy), script (copy)
                local Char = p11.Char;
                mainfunc({
                    TempWc = true,
                    Part = script.RealAssets["Dragon Combo"].Last,
                    CFrame = p11.Char.PrimaryPart.CFrame * CFrame.new(
                        -2.39925194,
                        0.451612711,
                        -1.62694168,
                        0.224234238,
                        -0.946514726,
                        0.232010737,
                        0.843607068,
                        0.0693361685,
                        -0.532465816,
                        0.487900436,
                        0.31512326,
                        0.814033866
                    ),
                    cleanup = p11.cleanup,
                    Char = Char,
                    WeldData = {
                        DeletionTime = 0.125,
                        Part0 = p11.PrimaryPart
                    }
                });
            end,

            finished = function(p12) -- Line: 147
                -- upvalues: mainfunc (copy), script (copy)
                local Char = p12.Char;
                mainfunc({
                    TempWc = true,
                    Part = script.RealAssets["Dragon Combo"].LastImpact,
                    CFrame = p12.Char.PrimaryPart.CFrame * CFrame.new(-2, -2.90000057, -2.22402573, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                    cleanup = p12.cleanup,
                    Char = Char,
                    WeldData = {
                        DeletionTime = 0.125,
                        Part0 = p12.PrimaryPart
                    }
                });
            end
        }
    };
end;