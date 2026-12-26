-- ModuleScript: Shatter
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Shatter

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("RunService");
local MowingBladeFX = game.ReplicatedStorage.Resources.OldPirate.MowingBladeFX;
local Thrown = game.Workspace.Thrown;

return {
    start = function(u1, p2) -- Line: 9
        -- upvalues: MowingBladeFX (copy), Thrown (copy)
        if u1.Character:FindFirstChild("Welds") then
            local Bisento = u1.Character.Welds:FindFirstChild("Bisento", true);
            u1.Utilities = require(script.Parent.Utilities);
            local u3, _ = u1.Utilities.AlignGroup(MowingBladeFX.bistentofx:Clone(), Bisento.PrimaryPart.CFrame);
            u3.Parent = Thrown;
            task.spawn(function() -- Line: 17
                -- upvalues: u3 (copy), Bisento (copy)
                while u3.Parent do
                    u3:PivotTo(Bisento.PrimaryPart.CFrame);
                    task.wait();
                end;
            end);
            u1.Utilities.Debris(u3, 10);
            task.spawn(function() -- Line: 25
                -- upvalues: u1 (copy), MowingBladeFX (ref), Bisento (copy), u3 (copy)
                local v4 = u1.Utilities.AttachVFX(MowingBladeFX.fx.start.Part:GetChildren(), Bisento:FindFirstChild("Top", true));
                u1.Utilities.VFXHandle(v4, {
                    Emit = true,
                    Debris = 3
                });
                task.delay(0.25, function() -- Line: 29
                    -- upvalues: u1 (ref), MowingBladeFX (ref), Bisento (ref)
                    local v5 = u1.Utilities.AttachVFX(MowingBladeFX.fx.idle.Part:GetChildren(), Bisento:FindFirstChild("Top", true));
                    u1.Utilities.VFXHandle(v5, {
                        Toggle = "On",
                        Debris = 0.65
                    });
                end);
                u1.Utilities.TweenFlipbook(u3.PrimaryPart, { "rbxassetid://18808458718", "rbxassetid://18808458614", "rbxassetid://18808458527", "rbxassetid://18808458417", "rbxassetid://18808458276", "rbxassetid://18808457993", "rbxassetid://18808457805", "rbxassetid://18808457681", "rbxassetid://18808457556", "rbxassetid://18808457407", "rbxassetid://18808457280", "rbxassetid://18808457079" }, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 1, false), function() -- Line: 49
                    -- upvalues: u3 (ref)
                    u3:Destroy();
                end);
            end);
        end;
    end,

    freeze = function(u6, p7) -- Line: 59
        -- upvalues: MowingBladeFX (copy), Thrown (copy), TweenService (copy)
        u6.Utilities = require(script.Parent.Utilities);
        local u8, _ = u6.Utilities.AlignGroup(MowingBladeFX.freeze:Clone(), u6.Character.PrimaryPart.CFrame);
        u8.Parent = Thrown;
        u6.Utilities.VFXHandle(u8, {
            Emit = true,
            Debris = 3
        });
        local cut = u8.cut;
        cut.Parent = nil;
        task.delay(0.075, function() -- Line: 68
            -- upvalues: u8 (copy)
            for _, child in u8.fx.FX:GetChildren() do
                if child:IsA("ParticleEmitter") then
                    child.TimeScale = 0.05;
                end;
            end;

            task.delay(0.175, function() -- Line: 75
                -- upvalues: u8 (ref)
                u8.fx.FX.Parent = nil;
            end);
        end);
        task.delay(0.15, function() -- Line: 82
            -- upvalues: u8 (copy), TweenService (ref), u6 (copy), cut (copy)
            for _, child in u8.ground.Attachment:GetChildren() do
                local v9 = child:FindFirstChildWhichIsA("Beam");
                local Attachment0 = v9.Attachment0;
                local Attachment1 = v9.Attachment1;
                local v10 = TweenService:Create(Attachment0, TweenInfo.new(0.1, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                    Position = CFrame.new(0, 0, 0).Position
                });
                v10:Play();
                TweenService:Create(v9, TweenInfo.new(0.1, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                    CurveSize0 = 0,
                    CurveSize1 = 0
                }):Play();
                v10.Completed:Once(function() -- Line: 90
                    -- upvalues: TweenService (ref), Attachment0 (copy), Attachment1 (copy)
                    TweenService:Create(Attachment0, TweenInfo.new(0.05, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                        Position = Attachment1.CFrame.Position
                    }):Play();
                end);
            end;

            for _, descendant in u8.fx.Beams:GetDescendants() do
                if descendant:IsA("Beam") then
                    local Attachment0 = descendant.Attachment0;
                    local Attachment1 = descendant.Attachment1;

                    if descendant.Name == "Beam" then
                        TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                            TextureSpeed = -2
                        }):Play();
                        TweenService:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Width0 = 0,
                            Width1 = 15
                        }):Play();
                        task.delay(0.25, function() -- Line: 106
                            -- upvalues: TweenService (ref), descendant (copy), Attachment1 (copy), Attachment0 (copy), u6 (ref)
                            TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Width0 = 0,
                                Width1 = 0
                            }):Play();
                            TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                CurveSize0 = -4,
                                CurveSize1 = 0
                            }):Play();
                            TweenService:Create(Attachment1, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Position = Attachment1.CFrame:Lerp(Attachment0.CFrame, 0.5).Position
                            }):Play();
                            u6.Utilities.TweenNumberSequence(descendant.Transparency, NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) }), 50, 0.5, descendant, "Transparency", Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                        end);
                    else
                        TweenService:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Width0 = 0,
                            Width1 = 0
                        }):Play();
                    end;
                end;
            end;

            task.wait(0.2);
            cut.Parent = u8;

            for _, child in cut.Attachment:GetChildren() do
                local v11 = child:FindFirstChildWhichIsA("Beam");
                local Attachment0 = v11.Attachment0;
                local Attachment1 = v11.Attachment1;
                local v12 = TweenService:Create(Attachment0, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                    Position = CFrame.new(0, 0, 0).Position
                });
                v12:Play();
                TweenService:Create(v11, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                    CurveSize0 = 0,
                    CurveSize1 = 0
                }):Play();
                v12.Completed:Once(function() -- Line: 133
                    -- upvalues: TweenService (ref), Attachment0 (copy), Attachment1 (copy)
                    TweenService:Create(Attachment0, TweenInfo.new(0.05, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                        Position = Attachment1.CFrame.Position
                    }):Play();
                end);
            end;
        end);
    end,

    crack = function(u13, p14) -- Line: 144
        -- upvalues: MowingBladeFX (copy), Thrown (copy), TweenService (copy)
        if u13.Character:FindFirstChild("Welds") then
            u13.Utilities = require(script.Parent.Utilities);
            local _, v15, _ = u13.Utilities.CreateOrgin(u13.Character.PrimaryPart.CFrame, nil);
            u13.Character.Welds:FindFirstChild("Bisento", true):FindFirstChild("Top", true):ClearAllChildren();
            local u16 = v15 + v15.LookVector * 10;
            local u17, _ = u13.Utilities.AlignGroup(MowingBladeFX.smash.crack:Clone(), u16);
            u17.Parent = Thrown;
            u13.Utilities.Debris(u17, 10);
            local u20 = {
                mesh1 = task.spawn(function() -- Line: 164
                    -- upvalues: u17 (copy), TweenService (ref)
                    local mesh = u17.Mesh.mesh;
                    task.spawn(function() -- Line: 168
                        -- upvalues: mesh (copy)
                        for i = 1, 40000 do
                            if not mesh.Parent then
                                break;
                            end;

                            local v18 = mesh;
                            v18.CFrame = v18.CFrame * CFrame.Angles(0, 0.2617993877991494, 0);
                            task.wait(0.01);
                            local _ = i;
                        end;
                    end);
                    TweenService:Create(mesh, TweenInfo.new(0.45, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                        Position = (mesh.CFrame * CFrame.new(0, 20, 0)).Position
                    }):Play();
                    TweenService:Create(mesh.Mesh, TweenInfo.new(0.45, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                        Scale = Vector3.new(25, 2.5, 25)
                    }):Play();
                    TweenService:Create(mesh.decal, TweenInfo.new(0.3375, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                        Transparency = 1
                    }):Play();
                end),
                mesh2 = task.spawn(function() -- Line: 184
                    -- upvalues: u17 (copy), TweenService (ref)
                    local mesh2 = u17.Mesh.mesh2;
                    TweenService:Create(mesh2, TweenInfo.new(0.25, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                        Position = (mesh2.CFrame * CFrame.new(0, -20, 0)).Position
                    }):Play();
                    TweenService:Create(mesh2.Mesh, TweenInfo.new(0.25, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                        Scale = Vector3.new(17.5, 10, 17.5)
                    }):Play();
                    TweenService:Create(mesh2.decal, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                end),
                growglass = task.spawn(function() -- Line: 197
                    -- upvalues: u17 (copy), u13 (copy), TweenService (ref), MowingBladeFX (ref), u16 (copy), Thrown (ref)
                    local Quake = u17.Flipbook.Quake;
                    local CFrame2 = Quake.CFrame;
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(0, 360);
                    Quake.CFrame = CFrame2 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                    u13.Utilities.TweenFlipbook(Quake, { "rbxassetid://18840126037", "rbxassetid://18840125833", "rbxassetid://18840125602", "rbxassetid://18840125602", "rbxassetid://18840125602", "rbxassetid://18840125602", "rbxassetid://18840125449", "rbxassetid://18840125332", "rbxassetid://18840125174", "rbxassetid://18840125022", "rbxassetid://18840124888", "rbxassetid://18840124504", "rbxassetid://18840124339", "rbxassetid://18840124089" }, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.In), nil);
                    TweenService:Create(Quake.Decal, TweenInfo.new(0.1725, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                        Transparency = 0.875
                    }):Play();
                    TweenService:Create(Quake.Mesh, TweenInfo.new(0.1725, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                        Scale = Quake.Mesh.Scale * 0.5
                    }):Play();
                    task.delay(0.32249999999999995, function() -- Line: 231
                        -- upvalues: TweenService (ref), Quake (copy)
                        TweenService:Create(Quake.Decal, TweenInfo.new(0.375, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            Transparency = 0.95
                        }):Play();
                    end);
                    local v19, _ = u13.Utilities.AlignGroup(MowingBladeFX.smash.white:Clone(), u16);
                    v19.Parent = Thrown;
                    u13.Utilities.VFXHandle(v19, {
                        Emit = true,
                        Debris = 2
                    });
                end)
            };
            task.delay(0.0975, function() -- Line: 244
                -- upvalues: u13 (copy), u17 (copy), u20 (copy), TweenService (ref), MowingBladeFX (ref), u16 (copy), Thrown (ref)
                u13.Utilities.VFXHandle(u17, {
                    Emit = true
                });
                u20.bluegrowglass = task.spawn(function() -- Line: 249
                    -- upvalues: u17 (ref), u13 (ref), TweenService (ref), MowingBladeFX (ref), u16 (ref), Thrown (ref)
                    local Quake2 = u17.Flipbook.Quake2;
                    local CFrame2 = Quake2.CFrame;
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(0, 360);
                    Quake2.CFrame = CFrame2 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                    u13.Utilities.TweenFlipbook(Quake2, { "rbxassetid://18841684798", "rbxassetid://18841684701", "rbxassetid://18841684605", "rbxassetid://18841684408", "rbxassetid://18841684235", "rbxassetid://18841684134", "rbxassetid://18841683940", "rbxassetid://18841683790", "rbxassetid://18841683499", "rbxassetid://18841683231", "rbxassetid://18841683007", "rbxassetid://18841682830" }, TweenInfo.new(0.25, Enum.EasingStyle.Linear, Enum.EasingDirection.In), function() -- Line: 269
                        -- upvalues: u13 (ref), Quake2 (copy), u17 (ref), TweenService (ref), MowingBladeFX (ref), u16 (ref), Thrown (ref)
                        task.delay(0.5, function() -- Line: 270
                            -- upvalues: u13 (ref), Quake2 (ref), u17 (ref), TweenService (ref), MowingBladeFX (ref), u16 (ref), Thrown (ref)
                            u13.Utilities.TweenFlipbook(Quake2, { "rbxassetid://18841682830", "rbxassetid://18841683007", "rbxassetid://18841683231", "rbxassetid://18841683499", "rbxassetid://18841683790", "rbxassetid://18841683940", "rbxassetid://18841684134", "rbxassetid://18841684235", "rbxassetid://18841684408", "rbxassetid://18841684605", "rbxassetid://18841684701", "rbxassetid://18841684798" }, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), function() -- Line: 286
                                -- upvalues: u17 (ref)
                                u17:Destroy();
                            end);
                            task.delay(0.1, function() -- Line: 290
                                -- upvalues: TweenService (ref), u17 (ref), u13 (ref)
                                TweenService:Create(u17.Flipbook.Quake.Decal, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
                                    Transparency = 0
                                }):Play();
                                u13.Utilities.TweenFlipbook(u17.Flipbook.Quake, { "rbxassetid://18840124089", "rbxassetid://18840124339", "rbxassetid://18840124504", "rbxassetid://18840124888", "rbxassetid://18840125022", "rbxassetid://18840125174", "rbxassetid://18840125332", "rbxassetid://18840125449", "rbxassetid://18840125602", "rbxassetid://18840125602", "rbxassetid://18840125833", "rbxassetid://18840126037" }, TweenInfo.new(0.25, Enum.EasingStyle.Linear, Enum.EasingDirection.In), function() -- Line: 306
                                    -- upvalues: u17 (ref)
                                    if u17 and (u17.Flipbook and u17.Flipbook.Quake) then
                                        u17.Flipbook.Quake:Destroy();
                                    end;
                                end);
                            end);
                            task.delay(0.325, function() -- Line: 314
                                -- upvalues: u13 (ref), MowingBladeFX (ref), u16 (ref), Thrown (ref)
                                local v21, _ = u13.Utilities.AlignGroup(MowingBladeFX.smash.blue:Clone(), u16);
                                v21.Parent = Thrown;
                                u13.Utilities.VFXHandle(v21, {
                                    Emit = true,
                                    Debris = 5
                                });
                            end);
                        end);
                    end);
                    TweenService:Create(Quake2.Mesh, TweenInfo.new(0.2875, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
                        Scale = Quake2.Mesh.Scale * 1.25
                    }):Play();
                end);
            end);
            u17.Destroying:Connect(function() -- Line: 332
                -- upvalues: u20 (copy)
                for _, v in u20 do
                    task.cancel(v);
                end;
            end);
        end;
    end,

    swing = function(p22, p23) -- Line: 341
        -- upvalues: MowingBladeFX (copy), Thrown (copy), TweenService (copy)
        p22.Utilities = require(script.Parent.Utilities);
        local _, v24, _ = p22.Utilities.CreateOrgin(p22.Character.PrimaryPart.CFrame, nil);
        local u25 = {};
        local u26, _ = p22.Utilities.AlignGroup(MowingBladeFX.jump.dash:Clone(), v24);
        u26.Parent = Thrown;
        p22.Utilities.VFXHandle(u26, {
            Emit = true,
            Debris = 5
        });
        u25.basebeam = task.spawn(function() -- Line: 351
            -- upvalues: u26 (copy), TweenService (ref)
            local fx = u26.fx;
            task.spawn(function() -- Line: 353
                -- upvalues: fx (copy)
                local v27 = 10;

                for i = 1, 40000 do
                    if v27 <= 0 then
                        break;
                    end;

                    local v28 = fx;
                    v28.CFrame = v28.CFrame * CFrame.Angles(0, 0, (math.rad(-v27)));
                    v27 = v27 - 0.35;
                    task.wait(0.015);
                    local _ = i;
                end;
            end);

            for _, descendant in fx:GetDescendants() do
                if descendant:IsA("Beam") then
                    local Attachment0 = descendant.Attachment0;
                    local Attachment1 = descendant.Attachment1;
                    local v29 = TweenService:Create(Attachment0, TweenInfo.new(0.12, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                        Position = CFrame.new(0, 0, 0).Position
                    });
                    v29:Play();
                    TweenService:Create(descendant, TweenInfo.new(0.12, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                        CurveSize0 = 0,
                        CurveSize1 = 0
                    }):Play();
                    v29.Completed:Once(function() -- Line: 374
                        -- upvalues: TweenService (ref), Attachment0 (copy), Attachment1 (copy)
                        TweenService:Create(Attachment0, TweenInfo.new(0.05, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                            Position = Attachment1.CFrame.Position
                        }):Play();
                    end);
                end;
            end;
        end);
        u26.Destroying:Connect(function() -- Line: 385
            -- upvalues: u25 (copy)
            for _, v in u25 do
                task.cancel(v);
            end;
        end);
    end,

    projectile = function(u30, p31) -- Line: 392
        -- upvalues: MowingBladeFX (copy), Thrown (copy), TweenService (copy)
        u30.Utilities = require(script.Parent.Utilities);
        local Anchor = u30.Data.Anchor;
        local u32, _ = u30.Utilities.AlignGroup(MowingBladeFX.Projectile.slash:Clone(), Anchor);
        u32.Parent = Thrown;
        u30.Utilities.VFXHandle(u32, {
            Emit = true,
            Debris = 8
        });
        local u33 = {};
        local mesh = u32.mesh;
        task.spawn(function() -- Line: 403
            -- upvalues: u33 (copy), mesh (copy), TweenService (ref)
            u33.mesh = task.spawn(function() -- Line: 405
                -- upvalues: mesh (ref), TweenService (ref)
                local Wind = mesh.Wind;
                TweenService:Create(Wind, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Size = Vector3.new(50, 75, 50),
                    CFrame = Wind.CFrame * CFrame.Angles(0, -2.0943951023931953, 0) * CFrame.new(0, -5, 0)
                }):Play();
                TweenService:Create(Wind, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                    Transparency = 1
                }):Play();
            end);
            u33.mesh1 = task.spawn(function() -- Line: 414
                -- upvalues: mesh (ref), TweenService (ref)
                local ring = mesh.ring;
                TweenService:Create(ring, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                    Size = Vector3.new(45, 25, 45),
                    Position = (ring.CFrame * CFrame.new(0, -5, 0)).Position
                }):Play();
                TweenService:Create(ring, TweenInfo.new(0.35000000000000003, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                    Transparency = 1
                }):Play();
            end);
        end);
        local wind = u32.PrimaryPart.wind;
        task.spawn(function() -- Line: 426
            -- upvalues: u33 (copy), TweenService (ref), wind (copy), u32 (copy), u30 (copy)
            u33.spin = task.spawn(function() -- Line: 428
                -- upvalues: TweenService (ref), wind (ref)
                TweenService:Create(wind, TweenInfo.new(0.05, Enum.EasingStyle.Linear), {
                    CFrame = wind.CFrame * CFrame.Angles(0, -0, -2.0943951023931953)
                }):Play();
                task.wait(0.05);
                TweenService:Create(wind, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                    CFrame = wind.CFrame * CFrame.Angles(0, -0, -2.0943951023931953)
                }):Play();
                task.wait(0.15);
                TweenService:Create(wind, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                    CFrame = wind.CFrame * CFrame.Angles(0, 0, -2.0943951023931953)
                }):Play();
            end);
            u33.handle = task.spawn(function() -- Line: 438
                -- upvalues: wind (ref), TweenService (ref)
                for _, descendant in wind:GetDescendants() do
                    if descendant:IsA("Beam") then
                        local Attachment0 = descendant.Attachment0;
                        local Attachment1 = descendant.Attachment1;
                        TweenService:Create(descendant, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            Width0 = 0,
                            Width1 = 0
                        }):Play();
                        TweenService:Create(descendant, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            CurveSize0 = 0,
                            CurveSize1 = 0
                        }):Play();
                        TweenService:Create(Attachment1, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            CFrame = Attachment1.CFrame * CFrame.new(-25, 0, 15)
                        }):Play();
                        TweenService:Create(Attachment0, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            CFrame = Attachment0.CFrame * CFrame.new(0, -5, -15)
                        }):Play();
                        task.wait(0.15);
                    end;
                end;
            end);
            u33.circles = task.spawn(function() -- Line: 455
                -- upvalues: u32 (ref), TweenService (ref), u30 (ref)
                for _, descendant in u32.beams:GetDescendants() do
                    if descendant:IsA("Beam") then
                        local Attachment0 = descendant.Attachment0;
                        local Attachment1 = descendant.Attachment1;
                        TweenService:Create(Attachment1, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            CFrame = Attachment1.CFrame * CFrame.new(0, 0, -15)
                        }):Play();
                        TweenService:Create(Attachment0, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            CFrame = Attachment0.CFrame * CFrame.new(0, 0, -15)
                        }):Play();
                        task.spawn(function() -- Line: 466
                            -- upvalues: u30 (ref), descendant (copy)
                            u30.Utilities.TweenNumberSequence(descendant.Transparency, NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) }), 50, 0.15, descendant, "Transparency", Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                        end);
                        task.wait(0.075);
                    end;
                end;
            end);
        end);
        local u34 = u30.Utilities.AlignGroup(MowingBladeFX.Projectile.Projectile:Clone(), Anchor * CFrame.new(0, -3, -25));
        u34.Parent = Thrown;
        local Bind = u30.Data.Bind;
        local v35 = script["wb 2nd move projectile"]:Clone();
        v35.Parent = u34.Icosphere;
        v35:Play();
        task.spawn(function() -- Line: 487
            -- upvalues: u33 (copy), u32 (copy), u34 (copy), Bind (copy), TweenService (ref)
            u33.tweenmodel = task.spawn(function() -- Line: 488
                -- upvalues: u32 (ref), u34 (ref), Bind (ref)
                while u32.Parent do
                    u34:PivotTo(Bind:GetAttribute("CFrame"));
                    task.wait();
                end;
            end);
            u33.spinfx = task.spawn(function() -- Line: 496
                -- upvalues: u32 (ref), u34 (ref)
                local u36 = nil;
                u36 = shared.loop(function() -- Line: 498
                    -- upvalues: u32 (ref), u34 (ref), u36 (ref)
                    if not (u32 and (u32.Parent and (u34 and u34:FindFirstChild("Beams")))) then
                        return u36();
                    end;

                    local Beams = u34.Beams.Beams;
                    Beams.CFrame = Beams.CFrame * CFrame.Angles(0, 0, -0.1832595714594046);
                end);
                task.delay(3, function() -- Line: 506
                    -- upvalues: u36 (ref)
                    if u36 then
                        return u36();
                    end;
                end);
            end);
            u33.ground = task.spawn(function() -- Line: 512
                -- upvalues: u34 (ref), TweenService (ref)
                for _, descendant in u34.Beams.BeamsCheck:GetDescendants() do
                    if descendant:IsA("Beam") then
                        local _ = descendant.Attachment0;
                        local Attachment1 = descendant.Attachment1;
                        TweenService:Create(Attachment1, TweenInfo.new(0.85, Enum.EasingStyle.Back, Enum.EasingDirection.InOut), {
                            CFrame = Attachment1.CFrame * CFrame.new(0, 0, -45)
                        }):Play();
                    end;
                end;
            end);

            for _, descendant in pairs(u34:GetDescendants()) do
                if descendant:IsA("Beam") then
                    TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        TextureSpeed = -0.1
                    }):Play();
                end;
            end;

            task.delay(0.825, function() -- Line: 535
                -- upvalues: u34 (ref), TweenService (ref), u33 (ref)
                for _, descendant in pairs(u34:GetDescendants()) do
                    if descendant:IsA("Decal") or descendant:IsA("BasePart") then
                        TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                            Transparency = 1
                        }):Play();
                    elseif descendant:IsA("Beam") then
                        TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            Width0 = 0,
                            Width1 = 0
                        }):Play();
                    elseif descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                game.Debris:AddItem(u34, 1);
                task.delay(0.3, function() -- Line: 556
                    -- upvalues: u33 (ref)
                    task.cancel(u33.tweenmodel);
                    task.cancel(u33.spinfx);
                    u33.spinfx = nil;
                    u33.tweenmodel = nil;
                end);
            end);
        end);
        u32.Destroying:Connect(function() -- Line: 569
            -- upvalues: u33 (copy)
            for _, v in u33 do
                task.cancel(v);
            end;
        end);
    end,

    destroy = function(p37, p38) -- Line: 576
        p37:Destroy();
    end
};