-- ModuleScript: Sweep
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Sweep

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("RunService");
local WhilwindFX = game.ReplicatedStorage.Resources.OldPirate.WhilwindFX;
local Thrown = game.Workspace.Thrown;

return {
    spin = function(u1, p2) -- Line: 9
        -- upvalues: WhilwindFX (copy), Thrown (copy), TweenService (copy)
        u1.Utilities = require(script.Parent.Utilities);
        local u3 = {};
        local u4 = u1.Utilities.AlignGroup(WhilwindFX.Spin:Clone(), u1.Character.PrimaryPart.CFrame);
        u4.Parent = Thrown;
        u1.Utilities.Debris(u4, 5);
        local u5 = {};
        table.insert(u3, u4);
        task.spawn(function() -- Line: 19
            -- upvalues: u4 (copy), u3 (copy), u1 (copy)
            local v6 = tick();

            while tick() - v6 < 3 and u4.Parent do
                for _, v in pairs(u3) do
                    v:PivotTo(u1.Character.PrimaryPart.CFrame);
                end;

                game:GetService("RunService").RenderStepped:Wait();
            end;
        end);
        u5.beamthread = task.spawn(function() -- Line: 29
            -- upvalues: u5 (copy), u4 (copy), TweenService (ref), u1 (copy)
            u5.white = task.spawn(function() -- Line: 30
                -- upvalues: u4 (ref), TweenService (ref), u1 (ref)
                local v7 = {};

                for _, child in u4.beam:GetChildren() do
                    if not child:IsA("Folder") then
                        local u8 = child;

                        for _, descendant in child:GetDescendants() do
                            if descendant:IsA("Beam") then
                                local _ = descendant.Attachment0;
                                local _ = descendant.Attachment1;
                                descendant:SetAttribute("wd0", descendant.Width0);
                                descendant:SetAttribute("wd1", descendant.Width1);
                                descendant.Width0 = 0;
                                descendant.Width1 = 0;
                                table.insert(v7, descendant);
                            end;
                        end;

                        task.spawn(function() -- Line: 48
                            -- upvalues: u4 (ref), u8 (copy), TweenService (ref), u1 (ref)
                            while u4.Parent do
                                local v9, v10, v11 = u8.CFrame:ToOrientation();
                                local v12 = TweenService:Create(u8, TweenInfo.new(0.15, Enum.EasingStyle.Linear), {
                                    CFrame = CFrame.new(u1.Character.PrimaryPart.Position.X, u8.Position.Y, u1.Character.PrimaryPart.Position.Z) * CFrame.Angles(v9, v10, v11) * CFrame.Angles(0, -2.0943951023931953, 0)
                                });
                                v12:Play();
                                v12.Completed:Wait();
                            end;
                        end);
                    end;
                end;

                for _, v in v7 do
                    task.wait(0.05);
                    TweenService:Create(v, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                        Width0 = v:GetAttribute("wd0"),
                        Width1 = v:GetAttribute("wd1")
                    }):Play();
                    task.delay(0.85, function() -- Line: 62
                        -- upvalues: TweenService (ref), v (copy)
                        TweenService:Create(v, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            Width0 = 0,
                            Width1 = 0
                        }):Play();
                    end);
                end;
            end);
            u5.blue = task.spawn(function() -- Line: 69
                -- upvalues: u4 (ref), TweenService (ref)
                for _, child in u4.beam:GetChildren() do
                    if child:IsA("Folder") then
                        for _, descendant in child:GetDescendants() do
                            if descendant:IsA("BasePart") then
                                task.spawn(function() -- Line: 74
                                    -- upvalues: u4 (ref), TweenService (ref), descendant (copy)
                                    while u4.Parent do
                                        local v13 = TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                                            CFrame = descendant.CFrame * CFrame.Angles(0, -2.0943951023931953, 0)
                                        });
                                        v13:Play();
                                        v13.Completed:Wait();
                                    end;
                                end);
                            end;

                            if descendant:IsA("Beam") then
                                local Attachment0 = descendant.Attachment0;
                                local Attachment1 = descendant.Attachment1;
                                local Width0 = descendant.Width0;
                                local Width1 = descendant.Width1;
                                descendant.Width0 = 0;
                                descendant.Width1 = 0;
                                TweenService:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                    Width0 = Width0,
                                    Width1 = Width1
                                }):Play();
                                task.delay(0.25, function() -- Line: 91
                                    -- upvalues: TweenService (ref), Attachment1 (copy), descendant (copy)
                                    TweenService:Create(Attachment1, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                                        Position = Attachment1.Position * 1.15
                                    }):Play();
                                    TweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                        CurveSize0 = descendant.CurveSize0 * 1.15,
                                        CurveSize1 = descendant.CurveSize1 * 1.15
                                    }):Play();
                                end);
                                task.delay(0.85, function() -- Line: 96
                                    -- upvalues: TweenService (ref), Attachment1 (copy), Attachment0 (copy), descendant (copy)
                                    TweenService:Create(Attachment1, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                                        Position = Attachment1.CFrame:Lerp(Attachment0.CFrame, 0.5).Position + Vector3.new(0, -25, 0)
                                    }):Play();
                                    TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                                        CurveSize0 = -25,
                                        CurveSize1 = 0
                                    }):Play();
                                    TweenService:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                        Width0 = 0,
                                        Width1 = 0
                                    }):Play();
                                    task.delay(0.1, function() -- Line: 101
                                        -- upvalues: TweenService (ref), Attachment1 (ref), descendant (ref)
                                        TweenService:Create(Attachment1, TweenInfo.new(0.15, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                                            CFrame = Attachment1.CFrame * CFrame.new(5, 0, -30)
                                        }):Play();
                                        TweenService:Create(descendant, TweenInfo.new(0.15, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                                            CurveSize0 = 0,
                                            CurveSize1 = 0
                                        }):Play();
                                    end);
                                end);
                            end;
                        end;
                    end;
                end;
            end);
        end);
        u5.meshhread = task.spawn(function() -- Line: 113
            -- upvalues: u4 (copy), TweenService (ref), u1 (copy)
            for _, child in u4.mesh:GetChildren() do
                task.spawn(function() -- Line: 115
                    -- upvalues: TweenService (ref), child (copy), u1 (ref)
                    task.delay(0.75, function() -- Line: 116
                        -- upvalues: TweenService (ref), child (ref)
                        TweenService:Create(child.Decal, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            Transparency = 1
                        }):Play();
                    end);

                    for i = 1, 25 do
                        local v14, v15, v16 = child.CFrame:ToOrientation();
                        local v17 = TweenService:Create(child, TweenInfo.new(0.15, Enum.EasingStyle.Linear), {
                            CFrame = CFrame.new(u1.Character.PrimaryPart.Position.X, child.Position.Y, u1.Character.PrimaryPart.Position.Z) * CFrame.Angles(v14, v15, v16) * CFrame.Angles(0, -2.0943951023931953, 0)
                        });
                        v17:Play();
                        v17.Completed:Wait();
                        local _ = i;
                    end;
                end);
            end;
        end);
        u5.fxhread = task.spawn(function() -- Line: 132
            -- upvalues: u1 (copy), u4 (copy)
            task.delay(0.86, function() -- Line: 133
                -- upvalues: u1 (ref), u4 (ref)
                u1.Utilities.VFXHandle(u4.Spin, {
                    Toggle = "Off"
                });
                task.wait(0.015);
                u1.Utilities.VFXHandle(u4.Ground, {
                    Toggle = "Off"
                });
            end);
        end);
        u5.emithread = task.spawn(function() -- Line: 141
            -- upvalues: u1 (copy), WhilwindFX (ref), Thrown (ref), u5 (copy), TweenService (ref)
            for i = 1, 8 do
                local AlignGroup = u1.Utilities.AlignGroup;
                local v18 = WhilwindFX.Emit:Clone();
                local CFrame2 = u1.Character.PrimaryPart.CFrame;
                local CFrame_Angles = CFrame.Angles;
                local math_random_ret = math.random(0, 360);
                local u19 = AlignGroup(v18, CFrame2 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                u19.Parent = Thrown;
                u1.Utilities.VFXHandle(u19, {
                    Debris = 3,
                    Emit = true
                });
                u5.wind = task.spawn(function() -- Line: 148
                    -- upvalues: u19 (copy), TweenService (ref)
                    local Wind = u19.mesh.Wind;
                    TweenService:Create(Wind, TweenInfo.new(0.15, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                        Size = Vector3.new(60, 15, 60),
                        CFrame = Wind.CFrame * CFrame.new(0, 5, 0)
                    }):Play();
                    TweenService:Create(Wind, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();

                    for i2 = 1, 9 do
                        local v20 = TweenService:Create(Wind, TweenInfo.new(0.075, Enum.EasingStyle.Linear), {
                            CFrame = Wind.CFrame * CFrame.Angles(0, -2.0943951023931953, 0) * CFrame.new(0, 5, 0)
                        });
                        v20:Play();
                        v20.Completed:Wait();
                        local _ = i2;
                    end;
                end);
                u5.mesh = task.spawn(function() -- Line: 161
                    -- upvalues: u19 (copy), TweenService (ref)
                    local mesh = u19.mesh.mesh;
                    TweenService:Create(mesh.Mesh, TweenInfo.new(0.35, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                        Offset = Vector3.new(0, -10, 0),
                        Scale = Vector3.new(25, 35, 25) * Random.new():NextInteger(1.15, 1.65)
                    }):Play();
                    TweenService:Create(mesh.decal, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();

                    for i2 = 1, 9 do
                        local v21 = TweenService:Create(mesh, TweenInfo.new(0.175, Enum.EasingStyle.Linear), {
                            CFrame = mesh.CFrame * CFrame.Angles(0, -2.0943951023931953, 0) * CFrame.new(0, 5, 0)
                        });
                        v21:Play();
                        v21.Completed:Wait();
                        local _ = i2;
                    end;
                end);
                task.wait(0.15);
                local _ = i;
            end;
        end);
        u4.Destroying:Once(function() -- Line: 179
            -- upvalues: u5 (copy)
            for _, v in u5 do
                task.cancel(v);
            end;
        end);
    end,

    slash = function(u22, p23) -- Line: 186
        -- upvalues: WhilwindFX (copy), Thrown (copy), TweenService (copy)
        u22.Utilities = require(script.Parent.Utilities);

        if u22.Character:FindFirstChild("Welds") then
            local Bisento = u22.Character.Welds:FindFirstChild("Bisento", true);
            local v24 = u22.Utilities.AttachVFX(WhilwindFX.fx.start.Part:GetChildren(), Bisento:FindFirstChild("Top", true));
            u22.Utilities.VFXHandle(v24, {
                Emit = true,
                Debris = 3
            });
            task.delay(0.25, function() -- Line: 195
                -- upvalues: u22 (copy), WhilwindFX (ref), Bisento (copy)
                local v25 = u22.Utilities.AttachVFX(WhilwindFX.fx.idle.Part:GetChildren(), Bisento:FindFirstChild("Top", true));
                u22.Utilities.VFXHandle(v25, {
                    Toggle = "On",
                    Debris = 0.65
                });
            end);
            local u26, _ = u22.Utilities.AlignGroup(WhilwindFX.bistentofx:Clone(), Bisento.PrimaryPart.CFrame);
            u26.Parent = Thrown;
            task.spawn(function() -- Line: 202
                -- upvalues: u26 (copy), Bisento (copy)
                while u26.Parent do
                    u26:PivotTo(Bisento.PrimaryPart.CFrame);
                    task.wait();
                end;
            end);
            task.spawn(function() -- Line: 209
                -- upvalues: u22 (copy), u26 (copy)
                u22.Utilities.TweenFlipbook(u26.PrimaryPart, { "rbxassetid://18808458718", "rbxassetid://18808458614", "rbxassetid://18808458527", "rbxassetid://18808458417", "rbxassetid://18808458276", "rbxassetid://18808457993", "rbxassetid://18808457805", "rbxassetid://18808457681", "rbxassetid://18808457556", "rbxassetid://18808457407", "rbxassetid://18808457280", "rbxassetid://18808457079" }, TweenInfo.new(0.25, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 1, false), function() -- Line: 225
                    -- upvalues: u26 (ref)
                    u26:Destroy();
                end);
            end);
            task.wait(0.25);
            local v27, _ = u22.Utilities.AlignGroup(WhilwindFX.charage:Clone(), u22.Character.PrimaryPart.CFrame);
            v27.Parent = Thrown;
            u22.Utilities.VFXHandle(v27, {
                Emit = true,
                Debris = 8
            });
            local ring = v27.ring;
            TweenService:Create(ring, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                Size = Vector3.new(25, 7.5, 25),
                CFrame = ring.CFrame * CFrame.new(0, -10, 0)
            }):Play();
            TweenService:Create(ring, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();
        end;
    end,

    int = function(u28, p29) -- Line: 244
        -- upvalues: WhilwindFX (copy), Thrown (copy), TweenService (copy)
        u28.Utilities = require(script.Parent.Utilities);
        task.delay(0.1, function() -- Line: 248
            -- upvalues: u28 (copy), WhilwindFX (ref), Thrown (ref)
            local v30, _ = u28.Utilities.AlignGroup(WhilwindFX.smash.white:Clone(), u28.Character.PrimaryPart.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966));
            v30.Parent = Thrown;
            u28.Utilities.VFXHandle(v30, {
                Emit = true,
                Debris = 2
            });
        end);
        task.wait(0.15);
        local v31, _ = u28.Utilities.AlignGroup(WhilwindFX.wind:Clone(), u28.Character.PrimaryPart.CFrame);
        v31.Parent = Thrown;
        u28.Utilities.VFXHandle(v31, {
            Emit = true,
            Debris = 2
        });

        for _, child in v31.cut.Attachment:GetChildren() do
            local v32 = child:FindFirstChildWhichIsA("Beam");
            local _ = v32.Attachment0;
            local _ = v32.Attachment1;
            TweenService:Create(v32, TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                Width0 = 0,
                Width1 = 0
            }):Play();
        end;
    end,

    smash = function(u33, p34) -- Line: 271
        -- upvalues: WhilwindFX (copy), Thrown (copy), TweenService (copy)
        u33.Utilities = require(script.Parent.Utilities);
        local Anchor = u33.Data.Anchor;
        local u35 = u33.Utilities.AlignGroup(WhilwindFX.Smash:Clone(), Anchor * CFrame.new(0, 0, -10));
        u35.Parent = Thrown;
        u33.Utilities.VFXHandle(u35, {
            Emit = true,
            Debris = 10
        });
        local u37 = {
            growglass = task.spawn(function() -- Line: 284
                -- upvalues: u35 (copy), u33 (copy), TweenService (ref)
                local Quake = u35.flipbook.Quake;
                local CFrame2 = Quake.CFrame;
                local CFrame_Angles = CFrame.Angles;
                local math_random_ret = math.random(0, 360);
                Quake.CFrame = CFrame2 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                u33.Utilities.TweenFlipbook(Quake, { "rbxassetid://18840126037", "rbxassetid://18840125833", "rbxassetid://18840125602", "rbxassetid://18840125602", "rbxassetid://18840125602", "rbxassetid://18840125602", "rbxassetid://18840125449", "rbxassetid://18840125332", "rbxassetid://18840125174", "rbxassetid://18840125022", "rbxassetid://18840124888", "rbxassetid://18840124504", "rbxassetid://18840124339", "rbxassetid://18840124089" }, TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.In), function() -- Line: 308
                    -- upvalues: TweenService (ref), Quake (copy), u33 (ref), u35 (ref)
                    TweenService:Create(Quake.Decal, TweenInfo.new(0.125, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                        Transparency = 0.875
                    }):Play();
                    TweenService:Create(Quake.Mesh, TweenInfo.new(0.125, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                        Scale = Quake.Mesh.Scale * 0.5
                    }):Play();
                    u33.Utilities.TweenFlipbook(u35.flipbook.Quake, { "rbxassetid://18840124089", "rbxassetid://18840124339", "rbxassetid://18840124504", "rbxassetid://18840124888", "rbxassetid://18840125022", "rbxassetid://18840125174", "rbxassetid://18840125332", "rbxassetid://18840125449", "rbxassetid://18840125602", "rbxassetid://18840125602", "rbxassetid://18840125833", "rbxassetid://18840126037" }, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), function() -- Line: 326
                        -- upvalues: u35 (ref)
                        u35.flipbook.Quake:Destroy();
                    end);
                end);
            end),
            bluegrowglass = task.spawn(function() -- Line: 332
                -- upvalues: u35 (copy), u33 (copy), WhilwindFX (ref), Thrown (ref), TweenService (ref)
                task.wait(0.144);
                local Quake2 = u35.flipbook.Quake2;
                local CFrame2 = Quake2.CFrame;
                local CFrame_Angles = CFrame.Angles;
                local math_random_ret = math.random(0, 360);
                Quake2.CFrame = CFrame2 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                u33.Utilities.TweenFlipbook(Quake2, { "rbxassetid://18841684798", "rbxassetid://18841684701", "rbxassetid://18841684605", "rbxassetid://18841684408", "rbxassetid://18841684235", "rbxassetid://18841684134", "rbxassetid://18841683940", "rbxassetid://18841683790", "rbxassetid://18841683499", "rbxassetid://18841683231", "rbxassetid://18841683007", "rbxassetid://18841682830" }, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), function() -- Line: 354
                    -- upvalues: u33 (ref), Quake2 (copy), WhilwindFX (ref), Thrown (ref)
                    task.delay(0.5, function() -- Line: 355
                        -- upvalues: u33 (ref), Quake2 (ref), WhilwindFX (ref), Thrown (ref)
                        u33.Utilities.TweenFlipbook(Quake2, { "rbxassetid://18841682830", "rbxassetid://18841683007", "rbxassetid://18841683231", "rbxassetid://18841683499", "rbxassetid://18841683790", "rbxassetid://18841683940", "rbxassetid://18841684134", "rbxassetid://18841684235", "rbxassetid://18841684408", "rbxassetid://18841684605", "rbxassetid://18841684701", "rbxassetid://18841684798" }, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), function() -- Line: 371
                        end);
                        task.delay(0.325, function() -- Line: 375
                            -- upvalues: u33 (ref), WhilwindFX (ref), Quake2 (ref), Thrown (ref)
                            local v36, _ = u33.Utilities.AlignGroup(WhilwindFX.smash.blue:Clone(), Quake2.CFrame * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966));
                            v36.Parent = Thrown;
                            u33.Utilities.VFXHandle(v36, {
                                Emit = true,
                                Debris = 5
                            });
                        end);
                    end);
                end);
                TweenService:Create(Quake2.Mesh, TweenInfo.new(0.1725, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                    Scale = Quake2.Mesh.Scale * 1.95
                }):Play();
            end),
            meshthread = task.spawn(function() -- Line: 388
                -- upvalues: u35 (copy), u33 (copy)
                u33.Utilities.GetTween(u35.mesh.wind).play();
                u33.Utilities.GetTween(u35.mesh.mesh1).play();
                u33.Utilities.GetTween(u35.mesh.mesh).play();
                local mesh2 = u35.mesh.mesh2;
                local Highlight = Instance.new("Highlight", mesh2);
                Highlight.OutlineTransparency = 1;
                Highlight.FillTransparency = 1;
                u33.Utilities.GetTween(mesh2).play();
            end)
        };
        u35.Destroying:Connect(function() -- Line: 408
            -- upvalues: u37 (copy)
            for _, v in u37 do
                task.cancel(v);
            end;
        end);
    end,

    projectile = function(p38, p39) -- Line: 415
        -- upvalues: WhilwindFX (copy), Thrown (copy)
        p38.Utilities = require(script.Parent.Utilities);
        local u40 = p38.Utilities.AlignGroup(WhilwindFX.Projectile:Clone(), p38.Character.PrimaryPart.CFrame * CFrame.new(0, -3, -25));
        u40.Parent = Thrown;
        local u41 = {};
        p38.Utilities.Debris(u40, 5);
        u41.projectilethread = task.spawn(function() -- Line: 423
            -- upvalues: u41 (copy), u40 (copy)
            u41.tweenmodel = task.spawn(function() -- Line: 424
                -- upvalues: u40 (ref)
                while u40.Parent do
                    u40:PivotTo(u40:GetPivot() * CFrame.new(0, 0, -0.75));
                    task.wait();
                end;
            end);
            u41.spinfx = task.spawn(function() -- Line: 431
                -- upvalues: u40 (ref)
                while u40.Parent and u40 do
                    local Beams = u40.Beams.Beams;
                    Beams.CFrame = Beams.CFrame * CFrame.Angles(0, 0, -0.04363323129985824);
                    task.wait();
                end;
            end);
            task.delay(0.75, function() -- Line: 438
                -- upvalues: u41 (ref), u40 (ref)
                task.cancel(u41.tweenmodel);
                task.cancel(u41.spinfx);
                u41.spinfx = nil;
                u41.tweenmodel = nil;
                u40:Destroy();
            end);
        end);
        u40.Destroying:Connect(function() -- Line: 448
            -- upvalues: u41 (copy)
            for _, v in u41 do
                task.cancel(v);
            end;
        end);
    end,

    destroy = function(p42, p43) -- Line: 456
        p42:Destroy();
    end
};