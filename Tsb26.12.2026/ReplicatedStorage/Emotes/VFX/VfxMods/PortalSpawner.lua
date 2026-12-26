-- ModuleScript: PortalSpawner
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/PortalSpawner

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local Thrown = game.Workspace.Thrown;
local LightningModule = require(game.ReplicatedStorage:WaitForChild("Resources"):WaitForChild("LightningModule"));

local function u7(p1, u2: userdata?) -- Line: 9
    if p1 then
        if typeof(p1) == "Vector3" then
            p1 = CFrame.new(p1);
        elseif typeof(p1) ~= "CFrame" then
            p1 = nil;
        end;
    end;

    if not u2 then
        u2 = workspace:FindFirstChild("MeshCache");

        if not u2 then
            u2 = Instance.new("Folder");
            u2.Name = "MeshCache";
            u2.Parent = workspace;
        end;
    end;

    local u3 = p1 or CFrame.new(0, 0, 0);
    local v4 = {
        Sidering1 = script.StartMesh.Sidering1,
        fastglass = script.StartMesh.fastglass,
        glassIN = script.StartMesh.glassIN
    };
    local v5 = {
        [v4.Sidering1] = {
            General = {
                Tween_Duration = 0.5,
                Transparency = 0,
                Offset = CFrame.new(0, 0, 0, 0.999999464, 0, 0, 0, 1, 0, 0, 0, 0.999999464)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(20, 0.001, 20),
                    Transparency = 0,
                    CFrame = u3 * CFrame.new(0, 0, 0, 0.999999464, 0, 0, 0, 1, 0, 0, 0, 0.999999464),
                    Color = Color3.new(0.666667, 0.333333, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Circular
                }
            }
        },
        [v4.fastglass] = {
            General = {
                Tween_Duration = 0.2,
                Transparency = 4,
                Offset = CFrame.new(0, 0, 0, 0.470561028, 0, -0.882366598, 0, 1, 0, 0.882366598, 0, 0.470561028)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(20, 0.001, 20),
                    Transparency = 8,
                    CFrame = u3 * CFrame.new(
                        0.0000152362973,
                        0,
                        8.28109876e-7,
                        0.054270979,
                        0,
                        0.998525441,
                        0,
                        1,
                        0,
                        -0.998525441,
                        0,
                        0.054270979
                    ),
                    Color = Color3.new(0.666667, 0.333333, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Quad
                }
            }
        },
        [v4.glassIN] = {
            General = {
                Tween_Duration = 0.15,
                Transparency = 4,
                Offset = CFrame.new(0, 0, 0, 0.999999464, 0, 0, 0, 1, 0, 0, 0, 0.999999464)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(15, 0.001, 15),
                    Transparency = 8,
                    CFrame = u3 * CFrame.new(0, 0, 0, 0.999999464, 0, 0, 0, 1, 0, 0, 0, 0.999999464),
                    Color = Color3.new(0.666667, 0.333333, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Circular
                }
            }
        }
    };

    for i, v in pairs(v5) do
        if i and (i:IsDescendantOf(game) and i:FindFirstChild("Start")) then
            task.spawn(function() -- Line: 115, Name: Emit
                -- upvalues: i (copy), v (copy), u3 (copy), u2 (ref)
                local v6 = i.Start:Clone();
                v6.Name = i.Name;
                v6.Transparency = v.General.Transparency;

                if v6:FindFirstChildOfClass("Decal") then
                    v6:FindFirstChildOfClass("Decal").Transparency = v.General.Transparency;
                    v6.Transparency = 1;
                end;

                v6.Anchored = true;
                v6.CanCollide = false;
                v6.CanQuery = false;
                v6.CanTouch = false;
                v6.Locked = true;
                v6.CFrame = u3 * v.General.Offset;
                v6.Parent = u2;
                game:GetService("TweenService"):Create(v6, TweenInfo.new(v.General.Tween_Duration, v.BasePart.Tween.Easing_Style, v.BasePart.Tween.Easing_Direction), v.BasePart.Property):Play();
                task.delay(v.General.Tween_Duration, v6.Destroy, v6);
            end);
        end;
    end;
end;

local function u17(p8: any, u9: userdata?) -- Line: 143
    -- upvalues: TweenService (copy), RunService (copy)
    local u10;

    if typeof(p8) == "Instance" and p8:IsA("BasePart") then
        u10 = p8;
        p8 = p8.CFrame;
    else
        u10 = nil;
    end;

    if p8 then
        if typeof(p8) == "Vector3" then
            p8 = CFrame.new(p8);
        elseif typeof(p8) ~= "CFrame" then
            p8 = nil;
        end;
    end;

    if not u9 then
        u9 = workspace:FindFirstChild("MeshCache");

        if not u9 then
            u9 = Instance.new("Folder");
            u9.Name = "MeshCache";
            u9.Parent = workspace;
        end;
    end;

    local u11 = p8 or CFrame.new(0, 0, 0);
    local v12 = {
        neonIN = script.EndMesh.neonIN,
        glassIN = script.EndMesh.glassIN
    };
    local v13 = {
        [v12.glassIN] = {
            General = {
                Tween_Duration = 0.15,
                Transparency = 4,
                Offset = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(0.002, 0.002, 0.002),
                    Transparency = 8,
                    CFrame = u11 * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                    Color = Color3.new(0.666667, 0.333333, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Circular
                }
            }
        },
        [v12.neonIN] = {
            General = {
                Tween_Duration = 0.2,
                Transparency = 0,
                Offset = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(0.002, 0.002, 0.002),
                    Transparency = 0,
                    CFrame = u11 * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                    Color = Color3.new(0.666667, 0.333333, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Circular
                }
            }
        }
    };

    for i, v in pairs(v13) do
        if i and (i:IsDescendantOf(game) and i:FindFirstChild("Start")) then
            task.spawn(function() -- Line: 235, Name: Emit
                -- upvalues: i (copy), v (copy), u10 (ref), u11 (copy), u9 (ref), TweenService (ref), RunService (ref)
                local u14 = i.Start:Clone();
                u14.Name = i.Name;
                u14.Transparency = v.General.Transparency;

                if u14:FindFirstChildOfClass("Decal") then
                    u14:FindFirstChildOfClass("Decal").Transparency = v.General.Transparency;
                    u14.Transparency = 1;
                end;

                u14.Anchored = true;
                u14.CanCollide = false;
                u14.CanQuery = false;
                u14.CanTouch = false;
                u14.Locked = true;
                u14.CFrame = (u10 and u10.CFrame or u11) * v.General.Offset;
                u14.Parent = u9;
                local v15;

                if u10 then
                    local Property = v.BasePart.Property;
                    v15 = {
                        Size = Property.Size,
                        Color = Property.Color,
                        Transparency = Property.Transparency
                    };
                else
                    v15 = v.BasePart.Property;
                end;

                TweenService:Create(u14, TweenInfo.new(v.General.Tween_Duration, v.BasePart.Tween.Easing_Style, v.BasePart.Tween.Easing_Direction), v15):Play();

                if u10 then
                    local Offset = v.General.Offset;
                    local u16 = nil;
                    u16 = RunService.RenderStepped:Connect(function() -- Line: 274
                        -- upvalues: u14 (copy), u10 (ref), u16 (ref), Offset (copy)
                        if u14.Parent and u10.Parent then
                            u14.CFrame = u10.CFrame * Offset;

                            return;
                        end;

                        u16:Disconnect();
                    end);
                    u14.Destroying:Once(function() -- Line: 281
                        -- upvalues: u16 (ref)
                        if u16.Connected then
                            u16:Disconnect();
                        end;
                    end);
                end;

                task.delay(v.General.Tween_Duration, u14.Destroy, u14);
            end);
        end;
    end;
end;

local u18 = {};
local Random_new_ret = Random.new();

function u18.EmitAttributes(p19) -- Line: 302
    for _, descendant in pairs(p19:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitCount") then
            local Attribute = descendant:GetAttribute("EmitDelay");
            local Attribute2 = descendant:GetAttribute("EmitCount");
            local Attribute3 = descendant:GetAttribute("EmitDuration");

            if Attribute3 and Attribute3 > 0 then
                if Attribute and Attribute > 0 then
                    task.delay(Attribute, function() -- Line: 311
                        -- upvalues: descendant (copy), Attribute3 (copy)
                        descendant.Enabled = true;
                        task.delay(Attribute3, function() -- Line: 313
                            -- upvalues: descendant (ref)
                            descendant.Enabled = false;
                        end);
                    end);
                else
                    descendant.Enabled = true;
                    task.delay(Attribute3, function() -- Line: 319
                        -- upvalues: descendant (copy)
                        descendant.Enabled = false;
                    end);
                end;
            elseif Attribute and Attribute > 0 then
                task.delay(Attribute, function() -- Line: 326
                    -- upvalues: descendant (copy), Attribute2 (copy)
                    descendant:Emit(Attribute2);
                end);
            else
                descendant:Emit(Attribute2);
            end;
        end;
    end;
end;

function u18.ScaleTween(u20: userdata, p21: any, p22: any, p23: any, p24: any) -- Line: 339
    u20:GetScale();
    tick();
    local NumberValue = Instance.new("NumberValue");
    local u25 = nil;
    task.delay(p22, function() -- Line: 349
        -- upvalues: NumberValue (copy), u25 (ref)
        NumberValue:Destroy();
        u25:Disconnect();
    end);
    NumberValue.Value = u20:GetScale();
    u25 = NumberValue.Changed:Connect(function() -- Line: 355
        -- upvalues: u20 (copy), NumberValue (copy)
        u20:ScaleTo(NumberValue.Value);
    end);
    local TweenInfo_new_ret = TweenInfo.new(p22, p23, p24);
    game:GetService("TweenService"):Create(NumberValue, TweenInfo_new_ret, {
        Value = p21
    }):Play();

    return controller;
end;

function u18.Spawnportal(u26) -- Line: 395
    -- upvalues: Thrown (copy), u18 (copy), u7 (copy), Debris (copy), Random_new_ret (copy), LightningModule (copy)
    local Anchor = u26.Anchor;
    local v27 = u26.TimeScale or 1;
    local v28 = u26.Scale or 1;
    local _ = u26.Bind;
    local u29 = script.PortalModel:Clone();
    u29:PivotTo(Anchor);
    u29:ScaleTo(0.01);
    u29.Parent = Thrown;
    u18.ScaleTween(u29, 1 * v28, 0.3 * v27, Enum.EasingStyle.Circular, Enum.EasingDirection.Out);
    local v30 = script.StartEmit:Clone();
    v30.CFrame = Anchor;
    u7(v30.CFrame, Thrown);
    v30.Parent = Thrown;
    u18.EmitAttributes(v30);
    Debris:AddItem(v30, 2);
    local Color3_new_ret = Color3.new(0.764706, 0.560784, 1);
    task.spawn(function() -- Line: 420
        -- upvalues: Random_new_ret (ref), LightningModule (ref), u29 (copy), Color3_new_ret (copy)
        Random_new_ret:NextNumber(4, 7);

        for i = 1, 5 do
            LightningModule.Cast(u29:GetPivot() * CFrame.new(Random_new_ret:NextNumber(-5, 5), 0, Random_new_ret:NextNumber(-5, 5)).Position, u29:GetPivot() * CFrame.new(Random_new_ret:NextNumber(-5, 5), Random_new_ret:NextNumber(5, 10), Random_new_ret:NextNumber(-5, 5)).Position, {
                Duration = 0.05,
                Thickness = Random_new_ret:NextNumber(1, 2.05) * 0.25,
                Color = Color3.new(Color3_new_ret.R * 1, Color3_new_ret.G * 1, Color3_new_ret.B * 1)
            });
            task.wait(0.03);
            local _ = i;
        end;
    end);

    if u26.Lightning then
        task.spawn(function() -- Line: 429
            -- upvalues: u29 (copy), Random_new_ret (ref), u26 (copy), LightningModule (ref), Color3_new_ret (copy), Anchor (copy), u7 (ref), Thrown (ref), u18 (ref), Debris (ref)
            local Pivot = u29:GetPivot();
            Random_new_ret:NextNumber(4, 7);

            if u26.Bind then
                local v31 = 0;

                while u26.Bind.Parent do
                    for i = 1, 5 do
                        LightningModule.Cast(Pivot * CFrame.new(Random_new_ret:NextNumber(-5, 5), 0, Random_new_ret:NextNumber(-5, 5)).Position, Pivot * CFrame.new(Random_new_ret:NextNumber(-5, 5), Random_new_ret:NextNumber(5, 10), Random_new_ret:NextNumber(-5, 5)).Position, {
                            Duration = 0.05,
                            Thickness = Random_new_ret:NextNumber(1, 2.05) * 0.25,
                            Color = Color3.new(Color3_new_ret.R * 1, Color3_new_ret.G * 1, Color3_new_ret.B * 1)
                        });
                        task.wait(0.03);
                        local _ = i;
                    end;

                    v31 = v31 + 1;

                    if v31 > 1 then
                        local v32 = script.StartEmit:Clone();
                        v32.CFrame = Anchor;
                        u7(v32.CFrame, Thrown);
                        v32.Parent = Thrown;
                        u18.EmitAttributes(v32);
                        Debris:AddItem(v32, 2);
                    end;
                end;
            else
                for i = 1, 2 do
                    local _ = i;

                    for i2 = 1, 5 do
                        LightningModule.Cast(Pivot * CFrame.new(Random_new_ret:NextNumber(-5, 5), 0, Random_new_ret:NextNumber(-5, 5)).Position, Pivot * CFrame.new(Random_new_ret:NextNumber(-5, 5), Random_new_ret:NextNumber(5, 10), Random_new_ret:NextNumber(-5, 5)).Position, {
                            Duration = 0.05,
                            Thickness = Random_new_ret:NextNumber(1, 2.05) * 0.25,
                            Color = Color3.new(Color3_new_ret.R * 1, Color3_new_ret.G * 1, Color3_new_ret.B * 1)
                        });
                        task.wait(0.03);
                        local _ = i2;
                    end;
                end;
            end;
        end);
    end;

    return u29;
end;

function u18.ClosePortal(u33: userdata, p34: any) -- Line: 470
    -- upvalues: u18 (copy), Debris (copy), Thrown (copy), u17 (copy)
    local u35 = p34 or 1;
    u18.ScaleTween(u33, 0.001, 0.4 * u35, Enum.EasingStyle.Circular, Enum.EasingDirection.In);
    Debris:AddItem(u33, 0.5 * u35);
    task.spawn(function() -- Line: 475
        -- upvalues: u33 (copy), Thrown (ref), u18 (ref), u35 (ref), u17 (ref), Debris (ref)
        local u36 = script.EndEmit:Clone();
        u36.CFrame = u33:GetPivot();
        u36.Parent = Thrown;
        u18.EmitAttributes(u36.absorb);
        task.spawn(function() -- Line: 481
            -- upvalues: u33 (ref), u36 (copy)
            local v37 = tick();

            while tick() - v37 < 3 and (u33 and (u33.Parent and u33.PrimaryPart)) do
                u36:PivotTo(u33:GetPivot());
                game:GetService("RunService").RenderStepped:Wait();
            end;
        end);
        task.wait(0.33 * u35);
        u17(u36, Thrown);
        u18.EmitAttributes(u36.INfast);
        Debris:AddItem(u36, 2.5);
    end);
end;

return u18;