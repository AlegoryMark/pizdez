-- ModuleScript: E34_E37
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Effects/E34_E37

-- Decompiled with Potassium's decompiler.

local v1 = {};

for _, v in ipairs({
    (function(...) -- Line: 3
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local ts = Shared.ts;
        local players = Shared.players;
        local debris = Shared.debris;
        local uis__1063 = Shared.uis__1063;
        local mechCache = Shared.mechCache;
        local MechCache = Shared.MechCache;

        return {
            MechHit = function(u2, p3, p4, p5) -- Line: 20, Name: MechHit
                -- upvalues: ts (copy), Lib (copy), Shared (copy), MechCache (copy), CONTINUE (copy)
                local _ = u2.Char;
                local vfx = game.ReplicatedStorage.Resources.FirstUltimateMoveMech.vfx;
                local library = require(game.ReplicatedStorage.library);
                local workspace_Thrown = workspace.Thrown;
                local u6 = ts;
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local _ = library.PlayTween;
                local _ = library.CamShake;
                local _ = library.PlayFlipBook;
                local dtwait = library.dtwait;
                local _ = library.EFP;
                local _ = library.PlayMesh;
                local _ = library.Impact;
                local _ = library.GlassLight;
                local _ = library.RaiseZIndex;
                local Able = library.Able;
                local _ = library.LifeScale;
                local _ = library.QuickFX;
                local QuickWeld = library.QuickWeld;
                local _ = library.Yield;
                local _ = library.ProcessPart;
                local _ = library.WeldObject;
                local _ = library.Bezier;
                require(game.ReplicatedStorage.MeshFlipbooks);
                require(game.ReplicatedStorage.Emotes.VFX.VfxMods.meshemit);
                local u7 = setmetatable({}, Skill);
                u7._maid = Maid.new();
                local u8 = false;

                local function Clean() -- Line: 65
                    -- upvalues: u8 (ref), u7 (copy)
                    if not u8 then
                        u8 = true;
                        u7._maid:doCleaning();
                    end;
                end;

                local function del(u9) -- Line: 72
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u9 (copy)
                        if u9 and u9.Parent then
                            u9:Destroy("");
                        end;
                    end);
                end;

                task.delay(9, function() -- Line: 80
                    -- upvalues: u8 (ref), u7 (copy)
                    if not u8 then
                        u8 = true;
                        u7._maid:doCleaning();
                    end;
                end);
                local thingable = Lib.thingable;
                local Destruction = require(game.ReplicatedStorage.Destruction);

                local function rideTween(p10, p11, p12) -- Line: 87
                    -- upvalues: Destruction (copy), Shared (ref), u6 (copy)
                    if p12.CFrame and Destruction.RidePart(p10.Position) then
                        return Shared.RideTween(p10, p11, p12);
                    end;

                    local v13 = u6:Create(p10, p11, p12);
                    v13:Play();

                    return v13;
                end;

                local function tween(u14, u15, u16, u17) -- Line: 95
                    -- upvalues: Destruction (copy), dtwait (copy), Shared (ref), u6 (copy)
                    local v18;

                    if typeof(u14) == "Instance" then
                        if u14:IsA("Model") then
                            v18 = u14.PrimaryPart or u14;
                        else
                            v18 = u14;
                        end;
                    else
                        v18 = false;
                    end;

                    local u19, u20;

                    if v18 and (v18:IsA("BasePart") and (type(u16) == "table" and u16.cframe)) then
                        u19, u20 = Destruction.RidePart(v18.Position);
                    else
                        u19 = nil;
                        u20 = nil;
                    end;

                    task.spawn(function() -- Line: 101
                        -- upvalues: u17 (copy), dtwait (ref), u16 (copy), u19 (ref), Destruction (ref), u20 (ref), u14 (copy), u15 (copy), Shared (ref), u6 (ref)
                        if u17 then
                            dtwait(u17);
                        end;

                        local cframe = u16.cframe;
                        local v21 = u19 and Destruction.RideFrame(u19);

                        if v21 then
                            cframe = v21 * u20:ToObjectSpace(cframe);
                        end;

                        if u14:FindFirstChildWhichIsA("SpecialMesh") then
                            local v22 = u14;
                            local v23 = u15;
                            local v24 = {
                                CFrame = cframe
                            };

                            if v24.CFrame and Destruction.RidePart(v22.Position) then
                                Shared.RideTween(v22, v23, v24);
                            else
                                u6:Create(v22, v23, v24):Play();
                            end;

                            u6:Create(u14:FindFirstChildWhichIsA("SpecialMesh"), u15, {
                                Scale = u16.scale
                            }):Play();
                        elseif u14:IsA("Model") then
                            local PrimaryPart = u14.PrimaryPart;
                            local v25 = u15;
                            local v26 = {
                                CFrame = cframe,
                                Size = u16.size,
                                Transparency = u16.transparency1
                            };

                            if v26.CFrame and Destruction.RidePart(PrimaryPart.Position) then
                                Shared.RideTween(PrimaryPart, v25, v26);
                            else
                                u6:Create(PrimaryPart, v25, v26):Play();
                            end;
                        else
                            local v27 = u14;
                            local v28 = u15;
                            local v29 = {
                                CFrame = cframe,
                                Size = u16.size,
                                Transparency = u16.transparency1
                            };

                            if v29.CFrame and Destruction.RidePart(v27.Position) then
                                Shared.RideTween(v27, v28, v29);
                            else
                                u6:Create(v27, v28, v29):Play();
                            end;
                        end;

                        for _, child in pairs(u14:GetChildren()) do
                            if child:IsA("Decal") then
                                u6:Create(child, u15, {
                                    Transparency = u16.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                end;

                local function tweensequence(p30) -- Line: 130
                    -- upvalues: workspace_Thrown (copy), u7 (copy), u6 (copy)
                    local twtype = p30.twtype;
                    local childtype = p30.childtype;
                    local newvalues = p30.newvalues;
                    local name = p30.name;
                    local v31 = p30.duration or p30.amount * 0.015;

                    for _, descendant in ipairs(p30.particle:GetDescendants()) do
                        if descendant:IsA(childtype) and (not name or descendant.Name == name) then
                            if twtype == "Color" then
                                local Value = descendant.Color.Keypoints[1].Value;
                                local v32 = newvalues[2];
                                local Part = Instance.new("Part");
                                Part.Transparency = 1;
                                Part.Anchored = true;
                                Part.CanCollide = false;
                                Part.Color = Value;
                                Part.Parent = workspace_Thrown;
                                u7._maid:give(Part);
                                local v33 = u6:Create(Part, TweenInfo.new(v31), {
                                    Color = v32
                                });
                                v33:Play();
                                local u34 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 151
                                    -- upvalues: descendant (copy), Part (copy)
                                    descendant.Color = ColorSequence.new(Part.Color);
                                end);
                                v33.Completed:Connect(function() -- Line: 154
                                    -- upvalues: u34 (ref), Part (copy)
                                    u34:Disconnect();
                                    Part:Destroy();
                                end);
                            else
                                local Keypoints = descendant[twtype].Keypoints;
                                local u35 = #Keypoints;
                                local table_create_ret = table.create(u35);
                                local u36 = descendant;

                                for i = 1, u35 do
                                    local v37 = Keypoints[i];
                                    table_create_ret[i] = {
                                        time = v37.Time + newvalues[1],
                                        val = v37.Value + newvalues[2],
                                        env = v37.Envelope + newvalues[3]
                                    };
                                    local _ = i;
                                end;

                                local NumberValue = Instance.new("NumberValue");
                                NumberValue.Value = 0;
                                local v38 = u6:Create(NumberValue, TweenInfo.new(v31), {
                                    Value = 1
                                });
                                local u42 = NumberValue.Changed:Connect(function(p39) -- Line: 176
                                    -- upvalues: u35 (copy), Keypoints (copy), table_create_ret (copy), u36 (copy), twtype (copy)
                                    local table_create_ret2 = table.create(u35);

                                    for i = 1, u35 do
                                        local v40 = Keypoints[i];
                                        local v41 = table_create_ret[i];
                                        table_create_ret2[i] = NumberSequenceKeypoint.new(v40.Time + (v41.time - v40.Time) * p39, v40.Value + (v41.val - v40.Value) * p39, v40.Envelope + (v41.env - v40.Envelope) * p39);
                                        local _ = i;
                                    end;

                                    u36[twtype] = NumberSequence.new(table_create_ret2);
                                end);
                                v38:Play();
                                v38.Completed:Connect(function() -- Line: 190
                                    -- upvalues: u42 (ref), NumberValue (copy)
                                    u42:Disconnect();
                                    NumberValue:Destroy();
                                end);
                            end;
                        end;
                    end;
                end;

                local function spintrail(p43) -- Line: 199
                    -- upvalues: tween (copy)
                    local trail = p43.trail;
                    local tweeninfo = p43.tweeninfo;
                    local cframe = p43.cframe;

                    for i = 1, p43.amount do
                        tween(trail, tweeninfo, {
                            cframe = cframe
                        });
                        local _ = i;
                    end;
                end;

                local function makemesh(p44) -- Line: 210
                    -- upvalues: workspace_Thrown (copy), u7 (copy)
                    local u45 = p44.mesh:Clone();
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u45 (copy)
                        if u45 and u45.Parent then
                            u45:Destroy("");
                        end;
                    end);
                    u45.Parent = workspace_Thrown;
                    u7._maid:give(u45);

                    if u45:IsA("BasePart") then
                        u45.CFrame = p44.cframe;
                    elseif u45:IsA("Model") then
                        if u45.PrimaryPart then
                            u45:SetPrimaryPartCFrame(p44.cframe);
                        else
                            local Part = Instance.new("Part", u45);
                            Part.CFrame = u45:GetPivot();
                            Part.Transparency = 1;
                            Part.Anchored = true;
                            Part.CanCollide = false;
                            u45.PrimaryPart = Part;
                            u45:SetPrimaryPartCFrame(p44.cframe);
                        end;
                    end;

                    if u45:FindFirstChildWhichIsA("SpecialMesh") and p44.scale then
                        u45:FindFirstChildWhichIsA("SpecialMesh").Scale = p44.scale;
                    elseif p44.size and not u45:IsA("Model") then
                        u45.Size = p44.size;
                    end;

                    local v46 = nil;

                    for _, child in pairs(u45:GetChildren()) do
                        if child:IsA("Decal") then
                            child.Transparency = p44.transparency;
                            v46 = true;
                        end;
                    end;

                    if not (v46 or u45:IsA("Model")) then
                        u45.Transparency = p44.transparency;
                    end;

                    return u45;
                end;

                local MechSlice = MechCache.Get(u2.char).MechSlice;

                local function quickparent(u47, p48, p49) -- Line: 263
                    -- upvalues: MechSlice (copy)
                    local u50 = MechSlice[p49];
                    task.spawn(function() -- Line: 265
                        -- upvalues: u47 (copy), u50 (copy)
                        for _, child in pairs(u47:GetChildren()) do
                            task.delay(10, function() -- Line: 73
                                -- upvalues: child (copy)
                                if child and child.Parent then
                                    child:Destroy("");
                                end;
                            end);
                            child.Parent = u50;
                        end;
                    end);

                    return u50;
                end;

                local charstuff = game.ReplicatedStorage.Resources.FirstUltimateMoveMech.charstuff;
                dtwait(1.5);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                u2.bind.Destroying:Once(function() -- Line: 285
                    -- upvalues: Clean (copy)
                    task.delay(3, Clean);
                end);
                local char = u2.char;
                local u51 = makemesh({
                    transparency = 1,
                    mesh = vfx.Smoke2Fx,
                    cframe = char.PrimaryPart.CFrame * CFrame.new(-0.026, -11.838, -0.034),
                    size = vfx.Smoke2Fx.Size
                });
                Able({
                    On = true,
                    FX = u51
                });
                task.delay(10, function() -- Line: 73
                    -- upvalues: u51 (copy)
                    if u51 and u51.Parent then
                        u51:Destroy("");
                    end;
                end);
                local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                task.delay(10, function() -- Line: 73
                    -- upvalues: ColorCorrectionEffect (copy)
                    if ColorCorrectionEffect and ColorCorrectionEffect.Parent then
                        ColorCorrectionEffect:Destroy("");
                    end;
                end);

                if u2.Char == game.Players.LocalPlayer.Character or u2.Victim == game.Players.LocalPlayer.Character then
                    ColorCorrectionEffect.Parent = game.Lighting;
                end;

                u6:Create(ColorCorrectionEffect, TweenInfo.new(0.083), {
                    Brightness = -0.15
                }):Play();
                task.delay(10, function() -- Line: 73
                    -- upvalues: ColorCorrectionEffect (copy)
                    if ColorCorrectionEffect and ColorCorrectionEffect.Parent then
                        ColorCorrectionEffect:Destroy("");
                    end;
                end);
                task.delay(0.066, function() -- Line: 303
                    -- upvalues: u2 (copy), makemesh (copy), vfx (copy), char (copy), tween (copy), workspace_Thrown (copy), dtwait (copy)
                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    local u52 = makemesh({
                        transparency = 1,
                        size = Vector3.new(213.631, 0.757, 106.81),
                        mesh = vfx.Mesh.Wind1,
                        cframe = char.PrimaryPart.CFrame * CFrame.new(-0.704, 0.205, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                    });
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u52 (copy)
                        if u52 and u52.Parent then
                            u52:Destroy("");
                        end;
                    end);

                    for i = 1, 2 do
                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        tween(u52, TweenInfo.new(0.045), {
                            transparency2 = 0
                        });
                        tween(u52, TweenInfo.new(0.234, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            scale = Vector3.new(-0.218, -0.037, -0.218),
                            cframe = workspace_Thrown:FindFirstChild(u52.Name).CFrame * CFrame.new(0, -12, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                        });
                        tween(u52, TweenInfo.new(0.159), {
                            transparency1 = 1
                        }, 0.046);
                        dtwait(0.234);

                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        u52.Mesh.Scale = Vector3.new(-0.075, -0.225, -0.075);
                        u52.CFrame = char.PrimaryPart.CFrame * CFrame.new(-0.704, 0.205, 0) * CFrame.Angles(0, 3.141592653589793, 0);
                        local _ = i;
                    end;

                    u52.Mesh.Scale = Vector3.new(-0.075, -0.225, -0.075);
                    u52.CFrame = char.PrimaryPart.CFrame * CFrame.new(-0.704, 0.205, 0) * CFrame.Angles(0, 3.141592653589793, 0);
                    tween(u52, TweenInfo.new(0.866, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        scale = Vector3.new(-0.448, -0.076, -0.448),
                        cframe = workspace_Thrown:FindFirstChild(u52.Name).CFrame * CFrame.new(0, -10, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                    });
                    tween(u52, TweenInfo.new(0.066), {
                        transparency2 = 0
                    });
                    tween(u52, TweenInfo.new(0.066), {
                        transparency2 = 0.75
                    }, 0.067);
                    tween(u52, TweenInfo.new(0.533), {
                        transparency2 = 1
                    }, 0.11);
                end);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                local u53 = makemesh({
                    transparency = 1,
                    mesh = vfx.Beams["0"],
                    cframe = char.PrimaryPart.CFrame * CFrame.new(0, -11.665, 0) * CFrame.Angles(0, 1.5707963267948966, 0),
                    size = vfx.Beams["0"].Size
                });
                thingable(u53, true, "Beam");
                task.delay(10, function() -- Line: 73
                    -- upvalues: u53 (copy)
                    if u53 and u53.Parent then
                        u53:Destroy("");
                    end;
                end);

                local function tweenthatbeambro(p54) -- Line: 352
                    -- upvalues: u6 (copy), dtwait (copy)
                    for _, descendant in ipairs(p54:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            task.spawn(function() -- Line: 355
                                -- upvalues: descendant (copy), u6 (ref), dtwait (ref)
                                local Keypoints = descendant.Transparency.Keypoints;
                                local NumberValue = Instance.new("NumberValue");
                                NumberValue.Value = 0;
                                local v56 = NumberValue.Changed:Connect(function(p55) -- Line: 359
                                    -- upvalues: Keypoints (copy), descendant (ref)
                                    local table_create_ret = table.create(#Keypoints);

                                    for i, v in ipairs(Keypoints) do
                                        table_create_ret[i] = NumberSequenceKeypoint.new(v.Time, v.Value + p55, v.Envelope);
                                    end;

                                    if descendant.Parent then
                                        descendant.Transparency = NumberSequence.new(table_create_ret);
                                    end;
                                end);
                                local v57 = u6:Create(NumberValue, TweenInfo.new(0.075, Enum.EasingStyle.Linear), {
                                    Value = -0.5
                                });
                                v57:Play();
                                v57.Completed:Wait();
                                v57:Destroy();
                                dtwait(0.358);
                                local v58 = u6:Create(NumberValue, TweenInfo.new(0.195, Enum.EasingStyle.Linear), {
                                    Value = 0
                                });
                                v58:Play();
                                v58.Completed:Wait();
                                v58:Destroy();
                                v56:Disconnect();
                                NumberValue:Destroy();

                                if descendant.Parent then
                                    descendant.Enabled = false;
                                end;
                            end);
                        end;
                    end;
                end;

                task.spawn(function() -- Line: 388
                    -- upvalues: tweenthatbeambro (copy), u53 (copy), u2 (copy), tween (copy), workspace_Thrown (copy), dtwait (copy), makemesh (copy), vfx (copy), char (copy), thingable (copy), u6 (copy), ColorCorrectionEffect (copy)
                    tweenthatbeambro(u53);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    tween(u53, TweenInfo.new(0.12), {
                        cframe = u53.CFrame * CFrame.Angles(0, -1.8675022996339325, 0)
                    });
                    tween(u53, TweenInfo.new(0.12), {
                        cframe = workspace_Thrown:FindFirstChild(u53.Name).CFrame * CFrame.Angles(0, -1.8849555921538759, 0)
                    }, 0.121);
                    tween(u53, TweenInfo.new(0.15), {
                        cframe = workspace_Thrown:FindFirstChild(u53.Name).CFrame * CFrame.Angles(0, -3.141592653589793, 0)
                    }, 0.241);
                    tween(u53, TweenInfo.new(0.945), {
                        cframe = workspace_Thrown:FindFirstChild(u53.Name).CFrame * CFrame.Angles(0, -1.8675022996339325, 0)
                    }, 0.391);
                    dtwait(0.045);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    local u59 = makemesh({
                        transparency = 1,
                        mesh = vfx.Beams["1"],
                        cframe = char.PrimaryPart.CFrame * CFrame.new(0, -11.665, 0),
                        size = vfx.Beams["1"].Size
                    });
                    thingable(u59, true, "Beam");
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u59 (copy)
                        if u59 and u59.Parent then
                            u59:Destroy("");
                        end;
                    end);
                    tweenthatbeambro(u59);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    tween(u59, TweenInfo.new(0.135), {
                        cframe = u59.CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
                    });
                    tween(u59, TweenInfo.new(0.15), {
                        cframe = workspace_Thrown:FindFirstChild(u59.Name).CFrame * CFrame.Angles(0, 1.5707963267948966, 0)
                    }, 0.136);
                    tween(u59, TweenInfo.new(0.15), {
                        cframe = workspace_Thrown:FindFirstChild(u59.Name).CFrame * CFrame.Angles(0, 3.141592653589793, 0)
                    }, 0.286);
                    tween(u59, TweenInfo.new(0.75), {
                        cframe = workspace_Thrown:FindFirstChild(u59.Name).CFrame * CFrame.Angles(0, 3.141592653589793, 0)
                    }, 0.436);
                    dtwait(0.06);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    local u60 = makemesh({
                        transparency = 1,
                        mesh = vfx.Beams["2"],
                        cframe = char.PrimaryPart.CFrame * CFrame.new(0, -10.628, 0) * CFrame.Angles(0, 1.5707963267948966, 0),
                        size = vfx.Beams["2"].Size
                    });
                    thingable(u60, true, "Beam");
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u60 (copy)
                        if u60 and u60.Parent then
                            u60:Destroy("");
                        end;
                    end);
                    tweenthatbeambro(u60);
                    tween(u60, TweenInfo.new(0.15), {
                        cframe = u60.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                    });
                    tween(u60, TweenInfo.new(0.15), {
                        cframe = workspace_Thrown:FindFirstChild(u60.Name).CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                    }, 0.151);
                    tween(u60, TweenInfo.new(0.195), {
                        cframe = workspace_Thrown:FindFirstChild(u60.Name).CFrame * CFrame.Angles(0, -3.141592653589793, 0)
                    }, 0.301);
                    tween(u60, TweenInfo.new(0.48), {
                        cframe = workspace_Thrown:FindFirstChild(u60.Name).CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                    }, 0.496);
                    dtwait(0.06);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    local u61 = makemesh({
                        transparency = 1,
                        mesh = vfx.Beams["3"],
                        cframe = char.PrimaryPart.CFrame * CFrame.new(0, -8.421, 0) * CFrame.Angles(0, 3.141592653589793, 0),
                        size = vfx.Beams["3"].Size
                    });
                    thingable(u61, true, "Beam");
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u61 (copy)
                        if u61 and u61.Parent then
                            u61:Destroy("");
                        end;
                    end);
                    tweenthatbeambro(u61);
                    tween(u61, TweenInfo.new(0.105), {
                        cframe = u61.CFrame * CFrame.Angles(0, -3.141592653589793, 0)
                    });
                    tween(u61, TweenInfo.new(0.15), {
                        cframe = workspace_Thrown:FindFirstChild(u61.Name).CFrame * CFrame.Angles(0, -3.141592653589793, 0)
                    }, 0.106);
                    tween(u61, TweenInfo.new(0.36), {
                        cframe = workspace_Thrown:FindFirstChild(u61.Name).CFrame * CFrame.Angles(0, -3.141592653589793, 0)
                    }, 0.256);
                    dtwait(0.308);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    u6:Create(ColorCorrectionEffect, TweenInfo.new(0.034), {
                        Brightness = 0.15,
                        TintColor = Color3.fromRGB(204, 228, 255)
                    }):Play();
                    dtwait(0.035);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    u6:Create(ColorCorrectionEffect, TweenInfo.new(0.1), {
                        Brightness = 0,
                        TintColor = Color3.fromRGB(255, 255, 255)
                    }):Play();
                    dtwait(0.101);
                    ColorCorrectionEffect:Destroy();
                end);
                dtwait(0.15);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                local u62 = QuickWeld({
                    FX = vfx.Kanji2Fx,
                    Maid = u7._maid,
                    P = char.PrimaryPart,
                    C0 = CFrame.new(2.689, -5.091, -1.035)
                });
                PlayAttachment(u62);
                task.delay(10, function() -- Line: 73
                    -- upvalues: u62 (copy)
                    if u62 and u62.Parent then
                        u62:Destroy("");
                    end;
                end);
                local u63 = makemesh({
                    transparency = 1,
                    mesh = vfx.RocketFx,
                    cframe = char.PrimaryPart.CFrame * CFrame.new(2.38, -11.937, -0.487),
                    size = vfx.RocketFx.Size
                });
                Able({
                    On = true,
                    FX = u63
                });
                task.delay(10, function() -- Line: 73
                    -- upvalues: u63 (copy)
                    if u63 and u63.Parent then
                        u63:Destroy("");
                    end;
                end);
                local u64 = makemesh({
                    transparency = 1,
                    mesh = vfx.TrailPart2,
                    cframe = char.PrimaryPart.CFrame * CFrame.new(0, -4.248, 0) * CFrame.Angles(1.5707963267948966, 0, 0),
                    size = vfx.TrailPart2.Size
                });
                thingable(u64, true, "Trail");
                task.delay(10, function() -- Line: 73
                    -- upvalues: u64 (copy)
                    if u64 and u64.Parent then
                        u64:Destroy("");
                    end;
                end);
                task.spawn(function() -- Line: 479
                    -- upvalues: u2 (copy), makemesh (copy), vfx (copy), char (copy), u6 (copy), dtwait (copy)
                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    local u65 = makemesh({
                        transparency = 1,
                        mesh = vfx.PointLight.P1,
                        cframe = char.PrimaryPart.CFrame * CFrame.new(-0.482, -9.233, 0.964),
                        size = vfx.PointLight.P1.Size
                    });
                    local PointLight = u65.PointLight;
                    u6:Create(PointLight, TweenInfo.new(0.084), {
                        Brightness = 5
                    }):Play();
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u65 (copy)
                        if u65 and u65.Parent then
                            u65:Destroy("");
                        end;
                    end);
                    dtwait(0.085);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    u6:Create(PointLight, TweenInfo.new(0.133), {
                        Brightness = 1
                    }):Play();
                    dtwait(0.2);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    u6:Create(PointLight, TweenInfo.new(0.333), {
                        Brightness = 0
                    }):Play();
                end);
                task.delay(0.34, function() -- Line: 503
                    -- upvalues: makemesh (copy), vfx (copy), char (copy), tween (copy), thingable (copy), dtwait (copy), u2 (copy), u64 (copy), workspace_Thrown (copy), Destruction (copy), Shared (ref), u6 (copy)
                    local u66 = makemesh({
                        transparency = 1,
                        mesh = vfx.Mesh.Wind,
                        cframe = char.PrimaryPart.CFrame * CFrame.new(-0, -12.472, 0),
                        size = vfx.Mesh.Wind.Size
                    });
                    tween(u66, TweenInfo.new(0.117, Enum.EasingStyle.Linear), {
                        transparency2 = 0
                    });
                    tween(u66, TweenInfo.new(0.7, Enum.EasingStyle.Linear), {
                        transparency2 = 0.5
                    }, 0.118);
                    tween(u66, TweenInfo.new(0.283, Enum.EasingStyle.Linear), {
                        transparency2 = 1
                    }, 0.818);
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u66 (copy)
                        if u66 and u66.Parent then
                            u66:Destroy("");
                        end;
                    end);
                    tween(u66, TweenInfo.new(1.183, Enum.EasingStyle.Linear), {
                        scale = Vector3.new(-0.238, -0.084, -0.238),
                        cframe = u66.CFrame * CFrame.new(0, 1, 0) * CFrame.Angles(-3.141592653589793, 1.2217304763960306, -3.141592653589793)
                    });
                    local u67 = makemesh({
                        transparency = 1,
                        mesh = vfx.TrailSmall2,
                        cframe = char.PrimaryPart.CFrame * CFrame.new(0, 3, 0),
                        size = vfx.TrailSmall2.Size
                    });
                    thingable(u67, true, "Trail");
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u67 (copy)
                        if u67 and u67.Parent then
                            u67:Destroy("");
                        end;
                    end);
                    tween(u67, TweenInfo.new(0.384, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        cframe = u67.CFrame * CFrame.new(0, 5, -1.6) * CFrame.Angles(2.897246558310587, 0, 0)
                    });
                    dtwait(0.015);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    local u68 = makemesh({
                        transparency = 1,
                        mesh = vfx.TrailSmall3,
                        cframe = char.PrimaryPart.CFrame * CFrame.new(0, 3, 0),
                        size = vfx.TrailSmall3.Size
                    });
                    thingable(u68, true, "Trail");
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u68 (copy)
                        if u68 and u68.Parent then
                            u68:Destroy("");
                        end;
                    end);
                    tween(u68, TweenInfo.new(0.6, Enum.EasingStyle.Linear), {
                        cframe = u68.CFrame * CFrame.new(0, 10, -4) * CFrame.Angles(3.12413936106985, 0, 3.12413936106985)
                    });
                    dtwait(0.028);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    local u69 = makemesh({
                        transparency = 1,
                        mesh = vfx.Mesh.WindMesh,
                        cframe = char.PrimaryPart.CFrame * CFrame.new(0, -10.5, 0) * CFrame.Angles(0, 0, -3.141592653589793),
                        size = vfx.Mesh.WindMesh.Size
                    });
                    tween(u69, TweenInfo.new(0.867), {
                        cframe = u69.CFrame * CFrame.new(0, -32, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                    });
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u69 (copy)
                        if u69 and u69.Parent then
                            u69:Destroy("");
                        end;
                    end);
                    tween(u69, TweenInfo.new(0.217), {
                        size = Vector3.new(41.219, 19.355, 41.219)
                    });
                    tween(u69, TweenInfo.new(0.533), {
                        size = Vector3.new(41.219, 48.049, 41.219)
                    }, 0.218);
                    tween(u69, TweenInfo.new(0.067), {
                        transparency1 = 0.6
                    });
                    tween(u69, TweenInfo.new(0.15), {
                        transparency1 = 0.85
                    }, 0.068);
                    tween(u69, TweenInfo.new(0.416), {
                        transparency1 = 1
                    }, 0.218);
                    task.spawn(function() -- Line: 544
                        -- upvalues: u2 (ref), u64 (ref), workspace_Thrown (ref), Destruction (ref), Shared (ref), u6 (ref), dtwait (ref), thingable (ref)
                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        local v70 = u64;
                        local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                        local v71 = {
                            CFrame = workspace_Thrown:FindFirstChild(u64.Name).CFrame * CFrame.new(0, 0, -9) * CFrame.Angles(0, 0, -3.12413936106985)
                        };

                        if v71.CFrame and Destruction.RidePart(v70.Position) then
                            Shared.RideTween(v70, TweenInfo_new_ret, v71);
                        else
                            u6:Create(v70, TweenInfo_new_ret, v71):Play();
                        end;

                        dtwait(0.151);

                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        local v72 = u64;
                        local TweenInfo_new_ret2 = TweenInfo.new(0.133);
                        local v73 = {
                            CFrame = workspace_Thrown:FindFirstChild(u64.Name).CFrame * CFrame.new(0, 0, -8) * CFrame.Angles(0, 0, -1.7453292519943295)
                        };

                        if v73.CFrame and Destruction.RidePart(v72.Position) then
                            Shared.RideTween(v72, TweenInfo_new_ret2, v73);
                        else
                            u6:Create(v72, TweenInfo_new_ret2, v73):Play();
                        end;

                        dtwait(0.134);

                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        local v74 = u64;
                        local TweenInfo_new_ret3 = TweenInfo.new(0.15);
                        local v75 = {
                            CFrame = workspace_Thrown:FindFirstChild(u64.Name).CFrame * CFrame.new(0, 0, -8) * CFrame.Angles(0, 0, -1.5707963267948966)
                        };

                        if v75.CFrame and Destruction.RidePart(v74.Position) then
                            Shared.RideTween(v74, TweenInfo_new_ret3, v75);
                        else
                            u6:Create(v74, TweenInfo_new_ret3, v75):Play();
                        end;

                        dtwait(0.151);

                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        local v76 = u64;
                        local TweenInfo_new_ret4 = TweenInfo.new(0.634, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                        local v77 = {
                            CFrame = workspace_Thrown:FindFirstChild(u64.Name).CFrame * CFrame.new(0, 0, -7) * CFrame.Angles(0, 0, -1.7453292519943295)
                        };

                        if v77.CFrame and Destruction.RidePart(v76.Position) then
                            Shared.RideTween(v76, TweenInfo_new_ret4, v77);
                        else
                            u6:Create(v76, TweenInfo_new_ret4, v77):Play();
                        end;

                        dtwait(0.6);

                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        thingable(u64, false, "Trail");
                    end);
                    dtwait(0.055);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    local u78 = makemesh({
                        transparency = 1,
                        mesh = vfx.TrailSmall,
                        cframe = char.PrimaryPart.CFrame * CFrame.new(0, 13, 0),
                        size = vfx.TrailSmall.Size
                    });
                    thingable(u78, true, "Trail");
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u78 (copy)
                        if u78 and u78.Parent then
                            u78:Destroy("");
                        end;
                    end);
                    tween(u78, TweenInfo.new(0.434, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        cframe = u78.CFrame * CFrame.Angles(-0.2617993877991494, 0, -3.07177948351002)
                    });
                    dtwait(0.2);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    local u79 = makemesh({
                        transparency = 1,
                        mesh = vfx.TrailSmall1,
                        cframe = char.PrimaryPart.CFrame * CFrame.new(0, 13, 0),
                        size = vfx.TrailSmall1.Size
                    });
                    thingable(u79, true, "Trail");
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u79 (copy)
                        if u79 and u79.Parent then
                            u79:Destroy("");
                        end;
                    end);
                    tween(u79, TweenInfo.new(0.424, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        cframe = u79.CFrame * CFrame.Angles(-0.4014257279586958, 0, 3.0892327760299634)
                    });
                end);
                task.spawn(function() -- Line: 604
                    -- upvalues: charstuff (copy), char (copy), MechSlice (copy), u2 (copy), Able (copy), dtwait (copy)
                    local u80 = charstuff.Part["LowerLeg.Back.Propulsor.Left.R"]:Clone();
                    local u81 = MechSlice[u80.Name];
                    task.spawn(function() -- Line: 265
                        -- upvalues: u80 (copy), u81 (copy)
                        for _, child in pairs(u80:GetChildren()) do
                            task.delay(10, function() -- Line: 73
                                -- upvalues: child (copy)
                                if child and child.Parent then
                                    child:Destroy("");
                                end;
                            end);
                            child.Parent = u81;
                        end;
                    end);
                    local u82 = charstuff.Part["LowerLeg.Back.Propulsor.Right.R"]:Clone();
                    local u83 = MechSlice[u82.Name];
                    task.spawn(function() -- Line: 265
                        -- upvalues: u82 (copy), u83 (copy)
                        for _, child in pairs(u82:GetChildren()) do
                            task.delay(10, function() -- Line: 73
                                -- upvalues: child (copy)
                                if child and child.Parent then
                                    child:Destroy("");
                                end;
                            end);
                            child.Parent = u83;
                        end;
                    end);
                    local u84 = charstuff.Part["LowerLeg.Back.Propulsor.Left.L"]:Clone();
                    local u85 = MechSlice[u84.Name];
                    task.spawn(function() -- Line: 265
                        -- upvalues: u84 (copy), u85 (copy)
                        for _, child in pairs(u84:GetChildren()) do
                            task.delay(10, function() -- Line: 73
                                -- upvalues: child (copy)
                                if child and child.Parent then
                                    child:Destroy("");
                                end;
                            end);
                            child.Parent = u85;
                        end;
                    end);
                    local u86 = charstuff.Part["LowerLeg.Back.Propulsor.Right.L"]:Clone();
                    local u87 = MechSlice[u86.Name];
                    task.spawn(function() -- Line: 265
                        -- upvalues: u86 (copy), u87 (copy)
                        for _, child in pairs(u86:GetChildren()) do
                            task.delay(10, function() -- Line: 73
                                -- upvalues: child (copy)
                                if child and child.Parent then
                                    child:Destroy("");
                                end;
                            end);
                            child.Parent = u87;
                        end;
                    end);

                    for _, v in pairs({
                        u80,
                        u82,
                        u84,
                        u86
                    }) do
                        task.delay(10, function() -- Line: 73
                            -- upvalues: v (copy)
                            if v and v.Parent then
                                v:Destroy("");
                            end;
                        end);
                    end;

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    Able({
                        On = true,
                        FX = u87
                    });
                    Able({
                        On = true,
                        FX = u81
                    });
                    Able({
                        On = true,
                        FX = u83
                    });
                    Able({
                        On = true,
                        FX = u85
                    });
                    dtwait(0.367);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    local u88 = charstuff.Part["Jetpack.Propulsive.L"]:Clone();
                    local u89 = MechSlice[u88.Name];
                    task.spawn(function() -- Line: 265
                        -- upvalues: u88 (copy), u89 (copy)
                        for _, child in pairs(u88:GetChildren()) do
                            task.delay(10, function() -- Line: 73
                                -- upvalues: child (copy)
                                if child and child.Parent then
                                    child:Destroy("");
                                end;
                            end);
                            child.Parent = u89;
                        end;
                    end);
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u88 (copy)
                        if u88 and u88.Parent then
                            u88:Destroy("");
                        end;
                    end);
                    local u90 = charstuff.Part["Jetpack.Propulsive.R"]:Clone();
                    local u91 = MechSlice[u90.Name];
                    task.spawn(function() -- Line: 265
                        -- upvalues: u90 (copy), u91 (copy)
                        for _, child in pairs(u90:GetChildren()) do
                            task.delay(10, function() -- Line: 73
                                -- upvalues: child (copy)
                                if child and child.Parent then
                                    child:Destroy("");
                                end;
                            end);
                            child.Parent = u91;
                        end;
                    end);
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u90 (copy)
                        if u90 and u90.Parent then
                            u90:Destroy("");
                        end;
                    end);
                    Able({
                        On = true,
                        FX = u91
                    });
                    Able({
                        On = true,
                        FX = u89
                    });
                    dtwait(1.067);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    Able({
                        On = false,
                        FX = u91
                    });
                    Able({
                        On = false,
                        FX = u89
                    });
                    Able({
                        On = false,
                        FX = u87
                    });
                    Able({
                        On = false,
                        FX = u85
                    });
                    Able({
                        On = false,
                        FX = u81
                    });
                    Able({
                        On = false,
                        FX = u83
                    });
                    dtwait(0.8);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    Able({
                        On = true,
                        FX = u87
                    });
                    Able({
                        On = true,
                        FX = u81
                    });
                    Able({
                        On = true,
                        FX = u81
                    });
                    Able({
                        On = true,
                        FX = u83
                    });
                    dtwait(1.133);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    Able({
                        On = false,
                        FX = u87
                    });
                    Able({
                        On = false,
                        FX = u81
                    });
                    Able({
                        On = false,
                        FX = u81
                    });
                    Able({
                        On = false,
                        FX = u83
                    });
                end);
                dtwait(0.416);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                local u92 = QuickWeld({
                    FX = vfx.JumpFx,
                    Maid = u7._maid,
                    P = char.PrimaryPart,
                    C0 = CFrame.new(0, 11.918, 0)
                });
                PlayAttachment(u92);
                task.delay(10, function() -- Line: 73
                    -- upvalues: u92 (copy)
                    if u92 and u92.Parent then
                        u92:Destroy("");
                    end;
                end);
                local u93 = makemesh({
                    transparency = 1,
                    mesh = vfx.LinesFx,
                    cframe = char.PrimaryPart.CFrame * CFrame.new(0, 2.073, 0),
                    size = vfx.LinesFx.Size
                });
                Able({
                    On = true,
                    FX = u93
                });
                task.delay(10, function() -- Line: 73
                    -- upvalues: u93 (copy)
                    if u93 and u93.Parent then
                        u93:Destroy("");
                    end;
                end);
                tween(u93, TweenInfo.new(0.533, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    cframe = u93.CFrame * CFrame.new(0, 29, 0)
                });
                local u94 = makemesh({
                    transparency = 1,
                    mesh = vfx.Beams.WindBeams,
                    cframe = char.PrimaryPart.CFrame * CFrame.new(-1.184, 11.692, 7.576) * CFrame.Angles(-1.1729485238027892, 3.141592653589793, 0),
                    size = vfx.TrailPart2.Size
                });
                thingable(u94, true, "Beam");
                task.delay(10, function() -- Line: 73
                    -- upvalues: u94 (copy)
                    if u94 and u94.Parent then
                        u94:Destroy("");
                    end;
                end);
                tween(u94, TweenInfo.new(1.033), {
                    cframe = u94.CFrame * CFrame.new(0, -14, 6) * CFrame.Angles(0.19198621771937624, 0, 0)
                });
                local u95 = makemesh({
                    transparency = 1,
                    mesh = vfx.Mesh.Wave,
                    cframe = char.PrimaryPart.CFrame * CFrame.new(-1.716, 15.174, -1.799) * CFrame.Angles(0, 3.141592653589793, 1.5707963267948966),
                    size = vfx.Mesh.Wave.Size
                });
                task.delay(10, function() -- Line: 73
                    -- upvalues: u95 (copy)
                    if u95 and u95.Parent then
                        u95:Destroy("");
                    end;
                end);
                task.spawn(function() -- Line: 708
                    -- upvalues: u2 (copy), tween (copy), u95 (copy), workspace_Thrown (copy), dtwait (copy)
                    for i = 1, 3 do
                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        tween(u95, TweenInfo.new(0.033), {
                            transparency2 = 0
                        });
                        tween(u95, TweenInfo.new(0.1), {
                            scale = Vector3.new(-0.601, -0.403, -0.403)
                        });
                        tween(u95, TweenInfo.new(0.133), {
                            cframe = workspace_Thrown:FindFirstChild(u95.Name).CFrame * CFrame.new(6, 0, 0) * CFrame.Angles(-1.0471975511965976, 0, 0)
                        });
                        tween(u95, TweenInfo.new(0.033), {
                            transparency2 = 1
                        }, 0.034);
                        dtwait(0.148);

                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        u95.Mesh.Scale = Vector3.new(-0.112, -0.2, -0.2);
                        u95.Decal.Transparency = 1;
                        local _ = i;
                    end;
                end);
                task.spawn(function() -- Line: 731
                    -- upvalues: u2 (copy), tweensequence (copy), u94 (copy), dtwait (copy), u6 (copy)
                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    tweensequence({
                        childtype = "Beam",
                        twtype = "Color",
                        amount = 10,
                        particle = u94,
                        newvalues = { 0, Color3.fromRGB(7.985, 7.985, 7.985), 0 }
                    });

                    for _, descendant in pairs(u94:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            task.spawn(function() -- Line: 740
                                -- upvalues: dtwait (ref), u6 (ref), descendant (copy)
                                dtwait(0.25);
                                u6:Create(descendant, TweenInfo.new(0.584), {
                                    TextureSpeed = 0
                                }):Play();
                            end);
                        end;
                    end;

                    dtwait(0.55);
                    u94:Destroy("");
                end);

                for _, v in pairs({
                    charstuff["UpperWing.Top.L"],
                    charstuff["UpperWing.Top.R"],
                    charstuff["UpperWing.Middle.Top.L"],
                    charstuff["UpperWing.Middle.Top.R"]
                }) do
                    task.spawn(function() -- Line: 755
                        -- upvalues: u2 (copy), v (copy), char (copy), MechSlice (copy), thingable (copy), dtwait (copy)
                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        local u96 = v:Clone();
                        task.delay(10, function() -- Line: 73
                            -- upvalues: u96 (copy)
                            if u96 and u96.Parent then
                                u96:Destroy("");
                            end;
                        end);
                        u96.A.Trail.Attachment0 = u96.A;
                        u96.A.Trail.Attachment1 = u96.B;
                        local u97 = MechSlice[u96.Name];
                        task.spawn(function() -- Line: 265
                            -- upvalues: u96 (copy), u97 (copy)
                            for _, child in pairs(u96:GetChildren()) do
                                task.delay(10, function() -- Line: 73
                                    -- upvalues: child (copy)
                                    if child and child.Parent then
                                        child:Destroy("");
                                    end;
                                end);
                                child.Parent = u97;
                            end;
                        end);
                        thingable(u97, true, "Trail");
                        dtwait(1.95);

                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        thingable(u97, false, "Trail");
                    end);
                end;

                dtwait(0.067);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                local u98 = vfx.SpecsWannaFlyFx:Clone();
                task.delay(10, function() -- Line: 73
                    -- upvalues: u98 (copy)
                    if u98 and u98.Parent then
                        u98:Destroy("");
                    end;
                end);
                u98.Parent = workspace_Thrown;
                u7._maid:give(u98);
                u98:SetPrimaryPartCFrame(char.PrimaryPart.CFrame * CFrame.new(-0.954, 5.694, 0.233));
                PlayAttachment(u98.R1);
                PlayAttachment(u98.R4);
                dtwait(0.167);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                PlayAttachment(u98.R2);
                PlayAttachment(u98.R5);
                Able({
                    On = false,
                    FX = u51
                });
                Able({
                    On = false,
                    FX = u63
                });
                dtwait(0.166);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                PlayAttachment(u98.R3);
                PlayAttachment(u98.R6);
                dtwait(0.867);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                Able({
                    On = false,
                    FX = u93
                });
                dtwait(0.29);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                local u99 = QuickWeld({
                    FX = vfx.Kanji3Fx,
                    Maid = u7._maid,
                    P = char.PrimaryPart,
                    C0 = CFrame.new(-2.224, -5.735, 5.141)
                });
                task.delay(10, function() -- Line: 73
                    -- upvalues: u99 (copy)
                    if u99 and u99.Parent then
                        u99:Destroy("");
                    end;
                end);
                PlayAttachment(u99);
                local u100 = QuickWeld({
                    FX = vfx.CrackFx,
                    Maid = u7._maid,
                    P = char.PrimaryPart,
                    C0 = CFrame.new(0, 11.886, -1.837)
                });
                PlayAttachment(u100);
                task.delay(10, function() -- Line: 73
                    -- upvalues: u100 (copy)
                    if u100 and u100.Parent then
                        u100:Destroy("");
                    end;
                end);
                local u101 = makemesh({
                    transparency = 0,
                    size = Vector3.new(1301.933, 0.253, 650.932),
                    mesh = vfx.Mesh.Wind2,
                    cframe = char.PrimaryPart.CFrame * CFrame.new(1.436, 6.378, -11.19) * CFrame.Angles(0.2763379804682622, 3.141592653589793, 0)
                });
                tween(u101, TweenInfo.new(0.367), {
                    transparency2 = 1,
                    scale = Vector3.new(-0.456, -0.075, -0.456),
                    cframe = u101.CFrame * CFrame.new(0, -12, 0) * CFrame.Angles(0.2617993877991494, 0, 0)
                });
                task.delay(10, function() -- Line: 73
                    -- upvalues: u101 (copy)
                    if u101 and u101.Parent then
                        u101:Destroy("");
                    end;
                end);
                local u102 = QuickWeld({
                    FX = vfx.FloorSwordFx,
                    Maid = u7._maid,
                    P = char.PrimaryPart,
                    C0 = CFrame.new(0.496, 12, 4.731)
                });
                PlayAttachment(u102);
                task.delay(10, function() -- Line: 73
                    -- upvalues: u102 (copy)
                    if u102 and u102.Parent then
                        u102:Destroy("");
                    end;
                end);
                dtwait(0.067);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                local u103 = QuickWeld({
                    FX = vfx.ImpactFx,
                    Maid = u7._maid,
                    P = char.PrimaryPart,
                    C0 = CFrame.new(0.496, 12, -15.395)
                });
                local u104 = u103:FindFirstChildWhichIsA("PointLight", true);
                task.delay(10, function() -- Line: 73
                    -- upvalues: u103 (copy)
                    if u103 and u103.Parent then
                        u103:Destroy("");
                    end;
                end);
                task.spawn(function() -- Line: 849
                    -- upvalues: u2 (copy), u6 (copy), u104 (copy), dtwait (copy)
                    task.spawn(function() -- Line: 850
                        -- upvalues: u2 (ref), u6 (ref), u104 (ref), dtwait (ref)
                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        u6:Create(u104, TweenInfo.new(0.084), {
                            Brightness = 3
                        }):Play();
                        dtwait(1.034);

                        if not (u2.bind and u2.bind.Parent) then
                            return;
                        end;

                        u6:Create(u104, TweenInfo.new(0.633), {
                            Brightness = 0
                        }):Play();
                    end);
                    dtwait(0.067);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    for i = 1, 2 do
                        local _ = i;

                        for i2 = 1, 2 do
                            if not (u2.bind and u2.bind.Parent) then
                                return;
                            end;

                            u104.Color = Color3.fromRGB(78, 158, 255);
                            dtwait(0.05);

                            if not (u2.bind and u2.bind.Parent) then
                                return;
                            end;

                            u104.Color = Color3.fromRGB(255, 178, 115);
                            dtwait(0.05);

                            if not (u2.bind and u2.bind.Parent) then
                                return;
                            end;

                            u104.Color = Color3.fromRGB(78, 158, 255);
                            dtwait(0.05);

                            if not (u2.bind and u2.bind.Parent) then
                                return;
                            end;

                            u104.Color = Color3.fromRGB(255, 178, 115);
                            dtwait(0.05);
                            local _ = i2;
                        end;

                        for i2 = 1, 2 do
                            u104.Color = Color3.fromRGB(78, 158, 255);

                            if not (u2.bind and u2.bind.Parent) then
                                return;
                            end;

                            dtwait(0.033);

                            if not (u2.bind and u2.bind.Parent) then
                                return;
                            end;

                            u104.Color = Color3.fromRGB(255, 178, 115);
                            dtwait(0.033);
                            local _ = i2;
                        end;
                    end;
                end);
                dtwait(0.033);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                Able({
                    On = true,
                    FX = u103
                });

                if u2.C == game.Players.LocalPlayer.Character or u2.T == game.Players.LocalPlayer.Character then
                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    local u105 = makemesh({
                        transparency = 1,
                        size = Vector3.new(0.001, 0.001, 0.001),
                        mesh = vfx.Mesh.glass,
                        cframe = char.PrimaryPart.CFrame * CFrame.new(1.448, -3.025, 20.15)
                    });
                    task.delay(10, function() -- Line: 73
                        -- upvalues: u105 (copy)
                        if u105 and u105.Parent then
                            u105:Destroy("");
                        end;
                    end);
                    task.spawn(function() -- Line: 937
                        -- upvalues: u2 (copy), tween (copy), u105 (copy), dtwait (copy)
                        for i = 1, 2 do
                            if not (u2.bind and u2.bind.Parent) then
                                return;
                            end;

                            tween(u105, TweenInfo.new(0.4), {
                                size = Vector3.new(65, 65, 65),
                                cframe = u105.CFrame * CFrame.new(0, 0, -42.3)
                            });
                            tween(u105, TweenInfo.new(0.2), {
                                transparency1 = 15
                            });
                            tween(u105, TweenInfo.new(0.2), {
                                transparency1 = 1
                            }, 0.201);
                            dtwait(0.401);

                            if not (u2.bind and u2.bind.Parent) then
                                return;
                            end;

                            u105.Size = Vector3.new(0.001, 0.001, 0.001);
                            local v106;

                            if i == 3 then
                                tween(u105, TweenInfo.new(0.45), {
                                    size = Vector3.new(0, 0, 0)
                                });
                                v106 = i;
                            else
                                v106 = i;
                            end;
                        end;
                    end);
                end;

                dtwait(1.44);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                Able({
                    On = false,
                    FX = u103
                });
                dtwait(0.383);

                if not (u2.bind and u2.bind.Parent) then
                    return;
                end;

                local u107 = QuickWeld({
                    FX = vfx.PullSwordFx,
                    Maid = u7._maid,
                    P = char.PrimaryPart,
                    C0 = CFrame.new(-0, 11.5, -18.395)
                });
                local u108 = u107:FindFirstChildWhichIsA("PointLight", true);
                task.delay(10, function() -- Line: 73
                    -- upvalues: u107 (copy)
                    if u107 and u107.Parent then
                        u107:Destroy("");
                    end;
                end);
                task.spawn(function() -- Line: 978
                    -- upvalues: u6 (copy), u108 (copy), dtwait (copy), u2 (copy)
                    u6:Create(u108, TweenInfo.new(0.066), {
                        Brightness = 15
                    }):Play();
                    dtwait(0.067);

                    if not (u2.bind and u2.bind.Parent) then
                        return;
                    end;

                    u6:Create(u108, TweenInfo.new(0.067), {
                        Brightness = 2
                    }):Play();
                    dtwait(0.068);
                    u6:Create(u108, TweenInfo.new(0.4), {
                        Brightness = 0
                    }):Play();
                end);
                dtwait(0.047);

                if u2.bind and u2.bind.Parent then
                    PlayAttachment(u107);

                    return CONTINUE;
                end;
            end,

            MechSlice = function(u109, p110, p111, p112) -- Line: 1007, Name: MechSlice
                -- upvalues: ts (copy), Lib (copy), Shared (copy), mechCache (copy), CONTINUE (copy)
                local _ = u109.Char;
                local vfx = game.ReplicatedStorage.Resources.FirstUltimateMoveMech.vfx;
                local library = require(game.ReplicatedStorage.library);
                local workspace_Thrown = workspace.Thrown;
                local u113 = ts;
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local _ = library.PlayTween;
                local _ = library.CamShake;
                local _ = library.PlayFlipBook;
                local dtwait = library.dtwait;
                local _ = library.EFP;
                local _ = library.PlayMesh;
                local _ = library.Impact;
                local _ = library.GlassLight;
                local _ = library.RaiseZIndex;
                local Able = library.Able;
                local _ = library.LifeScale;
                local _ = library.QuickFX;
                local QuickWeld = library.QuickWeld;
                local _ = library.Yield;
                local _ = library.ProcessPart;
                local _ = library.WeldObject;
                local _ = library.Bezier;
                require(game.ReplicatedStorage.MeshFlipbooks);
                require(game.ReplicatedStorage.Emotes.VFX.VfxMods.meshemit);
                local u114 = setmetatable({}, Skill);
                u114._maid = Maid.new();
                local u115 = false;

                local function u116() -- Line: 1045
                    -- upvalues: u115 (ref), u114 (copy)
                    if not u115 then
                        u115 = true;
                        u114._maid:doCleaning();
                    end;
                end;

                local function _(u117, p118) -- Line: 1053
                    task.delay(p118, function() -- Line: 1054
                        -- upvalues: u117 (copy)
                        if u117 and u117.Parent then
                            u117:Destroy();
                        end;
                    end);
                end;

                task.delay(9, function() -- Line: 1056
                    -- upvalues: u115 (ref), u114 (copy)
                    if not u115 then
                        u115 = true;
                        u114._maid:doCleaning();
                    end;
                end);
                local thingable = Lib.thingable;
                local Destruction = require(game.ReplicatedStorage.Destruction);

                local function _(p119, p120, p121) -- Line: 1063
                    -- upvalues: Destruction (copy), Shared (ref), u113 (copy)
                    if p121.CFrame and Destruction.RidePart(p119.Position) then
                        return Shared.RideTween(p119, p120, p121);
                    end;

                    local v122 = u113:Create(p119, p120, p121);
                    v122:Play();

                    return v122;
                end;

                local function u139(u123, u124, u125, u126) -- Line: 1071
                    -- upvalues: Destruction (copy), dtwait (copy), Shared (ref), u113 (copy)
                    local v127;

                    if typeof(u123) == "Instance" then
                        if u123:IsA("Model") then
                            v127 = u123.PrimaryPart or u123;
                        else
                            v127 = u123;
                        end;
                    else
                        v127 = false;
                    end;

                    local u128, u129;

                    if v127 and (v127:IsA("BasePart") and (type(u125) == "table" and u125.cframe)) then
                        u128, u129 = Destruction.RidePart(v127.Position);
                    else
                        u128 = nil;
                        u129 = nil;
                    end;

                    task.spawn(function() -- Line: 1077
                        -- upvalues: u126 (copy), dtwait (ref), u125 (copy), u128 (ref), Destruction (ref), u129 (ref), u123 (copy), u124 (copy), Shared (ref), u113 (ref)
                        if u126 then
                            dtwait(u126);
                        end;

                        local cframe = u125.cframe;
                        local v130 = u128 and Destruction.RideFrame(u128);

                        if v130 then
                            cframe = v130 * u129:ToObjectSpace(cframe);
                        end;

                        if u123:FindFirstChildWhichIsA("SpecialMesh") then
                            local v131 = u123;
                            local v132 = u124;
                            local v133 = {
                                CFrame = cframe
                            };

                            if v133.CFrame and Destruction.RidePart(v131.Position) then
                                Shared.RideTween(v131, v132, v133);
                            else
                                u113:Create(v131, v132, v133):Play();
                            end;

                            u113:Create(u123:FindFirstChildWhichIsA("SpecialMesh"), u124, {
                                Scale = u125.scale
                            }):Play();
                        elseif u123:IsA("Model") then
                            local PrimaryPart = u123.PrimaryPart;
                            local v134 = u124;
                            local v135 = {
                                CFrame = cframe,
                                Size = u125.size,
                                Transparency = u125.transparency1
                            };

                            if v135.CFrame and Destruction.RidePart(PrimaryPart.Position) then
                                Shared.RideTween(PrimaryPart, v134, v135);
                            else
                                u113:Create(PrimaryPart, v134, v135):Play();
                            end;
                        else
                            local v136 = u123;
                            local v137 = u124;
                            local v138 = {
                                CFrame = cframe,
                                Size = u125.size,
                                Transparency = u125.transparency1
                            };

                            if v138.CFrame and Destruction.RidePart(v136.Position) then
                                Shared.RideTween(v136, v137, v138);
                            else
                                u113:Create(v136, v137, v138):Play();
                            end;
                        end;

                        for _, child in pairs(u123:GetChildren()) do
                            if child:IsA("Decal") then
                                u113:Create(child, u124, {
                                    Transparency = u125.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                end;

                local function _(p140) -- Line: 1106
                    -- upvalues: dtwait (copy), workspace_Thrown (copy), u114 (copy), u113 (copy)
                    local twtype = p140.twtype;
                    local childtype = p140.childtype;
                    local newvalues = p140.newvalues;
                    local amount = p140.amount;
                    local particle = p140.particle;
                    local name = p140.name;
                    task.spawn(function() -- Line: 1117
                        -- upvalues: particle (copy), name (copy), childtype (copy), twtype (copy), amount (copy), newvalues (copy), dtwait (ref), workspace_Thrown (ref), u114 (ref), u113 (ref)
                        for _, descendant in pairs(particle:GetDescendants()) do
                            if name then
                                if descendant:IsA(childtype) and descendant.Name == name then
                                    local u141 = {};
                                    local u142 = {};
                                    task.spawn(function() -- Line: 1124
                                        -- upvalues: twtype (ref), amount (ref), descendant (copy), u141 (copy), newvalues (ref), u142 (copy), dtwait (ref), workspace_Thrown (ref), u114 (ref), u113 (ref)
                                        if twtype ~= "Color" then
                                            for i = 1, amount do
                                                local _ = i;

                                                for _, v in pairs(descendant[twtype].Keypoints) do
                                                    table.insert(u141, v);
                                                end;

                                                for _, v in pairs(u141) do
                                                    local NumberSequenceKeypoint_new_ret = NumberSequenceKeypoint.new(v.Time + newvalues[1], v.Value + newvalues[2], v.Envelope + newvalues[3]);
                                                    table.insert(u142, NumberSequenceKeypoint_new_ret);
                                                end;

                                                descendant[twtype] = NumberSequence.new(u142);
                                                table.clear(u142);
                                                table.clear(u141);
                                                dtwait(0.015);
                                            end;

                                            return;
                                        end;

                                        local Value = descendant.Color.Keypoints[1].Value;
                                        local v143 = newvalues[2];
                                        local Part = Instance.new("Part", workspace_Thrown);
                                        task.delay(10, function() -- Line: 1054
                                            -- upvalues: Part (copy)
                                            if Part and Part.Parent then
                                                Part:Destroy();
                                            end;
                                        end);
                                        Part.Transparency = 1;
                                        Part.Anchored = true;
                                        Part.CanCollide = false;
                                        Part.Color = Value;
                                        u114._maid:give(Part);
                                        local v144 = u113:Create(Part, TweenInfo.new(amount * 0.015), {
                                            Color = v143
                                        });
                                        v144:Play();
                                        local u145 = nil;
                                        local u146 = nil;
                                        u145 = v144.Completed:Connect(function() -- Line: 1162
                                            -- upvalues: u146 (ref), u145 (ref)
                                            u146:Disconnect();
                                            u146 = nil;
                                            u145:Disconnect();
                                            u145 = nil;
                                        end);
                                        u146 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 1170
                                            -- upvalues: descendant (ref), Part (copy)
                                            local v147 = tick() * 60;

                                            if math.floor(v147) % 3 == 0 then
                                                descendant.Color = ColorSequence.new(Part.Color);
                                            end;
                                        end);
                                    end);
                                end;
                            elseif descendant:IsA(childtype) then
                                local u148 = {};
                                local u149 = {};
                                task.spawn(function() -- Line: 1184
                                    -- upvalues: twtype (ref), amount (ref), descendant (copy), u148 (copy), newvalues (ref), u149 (copy), dtwait (ref), workspace_Thrown (ref), u114 (ref), u113 (ref)
                                    if twtype ~= "Color" then
                                        for i = 1, amount do
                                            local _ = i;

                                            for _, v in pairs(descendant[twtype].Keypoints) do
                                                table.insert(u148, v);
                                            end;

                                            for _, v in pairs(u148) do
                                                local NumberSequenceKeypoint_new_ret = NumberSequenceKeypoint.new(v.Time + newvalues[1], v.Value + newvalues[2], v.Envelope + newvalues[3]);
                                                table.insert(u149, NumberSequenceKeypoint_new_ret);
                                            end;

                                            descendant[twtype] = NumberSequence.new(u149);
                                            table.clear(u149);
                                            table.clear(u148);
                                            dtwait(0.015);
                                        end;

                                        return;
                                    end;

                                    local Value = descendant.Color.Keypoints[1].Value;
                                    local v150 = newvalues[2];
                                    local Part = Instance.new("Part", workspace_Thrown);
                                    Part.Transparency = 1;
                                    Part.Anchored = true;
                                    Part.CanCollide = false;
                                    task.delay(10, function() -- Line: 1054
                                        -- upvalues: Part (copy)
                                        if Part and Part.Parent then
                                            Part:Destroy();
                                        end;
                                    end);
                                    Part.Color = Value;
                                    u114._maid:give(Part);
                                    local v151 = u113:Create(Part, TweenInfo.new(amount * 0.015), {
                                        Color = v150
                                    });
                                    v151:Play();
                                    local u152 = nil;
                                    local u153 = nil;
                                    u152 = v151.Completed:Connect(function() -- Line: 1222
                                        -- upvalues: u153 (ref), u152 (ref)
                                        u153:Disconnect();
                                        u153 = nil;
                                        u152:Disconnect();
                                        u152 = nil;
                                    end);
                                    u153 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 1230
                                        -- upvalues: descendant (ref), Part (copy)
                                        local v154 = tick() * 60;

                                        if math.floor(v154) % 3 == 0 then
                                            descendant.Color = ColorSequence.new(Part.Color);
                                        end;
                                    end);
                                end);
                            end;
                        end;
                    end);
                end;

                local function v156(p155) -- Line: 1246
                    -- upvalues: u139 (copy)
                    local trail = p155.trail;
                    local tweeninfo = p155.tweeninfo;
                    local cframe = p155.cframe;

                    for i = 1, p155.amount do
                        u139(trail, tweeninfo, {
                            cframe = cframe
                        });
                        local _ = i;
                    end;
                end;

                local function u160(p157) -- Line: 1257
                    -- upvalues: workspace_Thrown (copy), u114 (copy)
                    local u158 = p157.mesh:Clone();
                    task.delay(13, function() -- Line: 1054
                        -- upvalues: u158 (copy)
                        if u158 and u158.Parent then
                            u158:Destroy();
                        end;
                    end);
                    u158.Parent = workspace_Thrown;
                    u114._maid:give(u158);

                    if u158:IsA("BasePart") then
                        u158.CFrame = p157.cframe;
                    elseif u158:IsA("Model") then
                        if u158.PrimaryPart then
                            u158:SetPrimaryPartCFrame(p157.cframe);
                        else
                            local Part = Instance.new("Part", u158);
                            task.delay(10, function() -- Line: 1054
                                -- upvalues: Part (copy)
                                if Part and Part.Parent then
                                    Part:Destroy();
                                end;
                            end);
                            Part.CFrame = u158:GetPivot();
                            Part.Transparency = 1;
                            Part.Anchored = true;
                            Part.CanCollide = false;
                            u158.PrimaryPart = Part;
                            u158:SetPrimaryPartCFrame(p157.cframe);
                        end;
                    end;

                    if u158:FindFirstChildWhichIsA("SpecialMesh") and p157.scale then
                        u158:FindFirstChildWhichIsA("SpecialMesh").Scale = p157.scale;
                    elseif p157.size and not u158:IsA("Model") then
                        u158.Size = p157.size;
                    end;

                    local v159 = nil;

                    for _, child in pairs(u158:GetChildren()) do
                        if child:IsA("Decal") then
                            child.Transparency = p157.transparency;
                            v159 = true;
                        end;
                    end;

                    if not (v159 or u158:IsA("Model")) then
                        u158.Transparency = p157.transparency;
                    end;

                    return u158;
                end;

                local u161 = nil;
                local u162 = {};

                local function _(u163, p164, p165) -- Line: 1311
                    -- upvalues: u161 (ref), u162 (copy)
                    local u166 = u161[p165];
                    task.spawn(function() -- Line: 1314
                        -- upvalues: u163 (copy), u166 (copy), u162 (ref)
                        for _, child in pairs(u163:GetChildren()) do
                            task.delay(14, function() -- Line: 1054
                                -- upvalues: child (copy)
                                if child and child.Parent then
                                    child:Destroy();
                                end;
                            end);
                            child.Parent = u166;
                            table.insert(u162, child);
                        end;
                    end);

                    return u166;
                end;

                local u167 = false;

                local function da() -- Line: 1328
                    -- upvalues: u167 (ref), u162 (copy), u116 (copy)
                    if u167 then
                        return;
                    end;

                    u167 = true;

                    for _, v in pairs(u162) do
                        v:Destroy();
                    end;

                    task.delay(2, u116);
                end;

                local charstuff = game.ReplicatedStorage.Resources.FirstUltimateMoveMech.charstuff;
                dtwait(0.267);

                if not (u109.bind and (u109.bind.Parent and (u109.Mech and (u109.Mech.Parent and u109.Mech.PrimaryPart)))) then
                    return da();
                end;

                local v168 = mechCache.Get(u109.Char);

                if not v168 or v168.RootPart ~= u109.Mech.PrimaryPart then
                    return da();
                end;

                u161 = v168.MechSlice;

                if not (u109.bind and u109.bind.Parent) then
                    return da();
                end;

                local Mech = u109.Mech;
                local u169 = Mech:FindFirstChild("Sword.root", true);
                local u170 = u114._maid:give(charstuff.Part.Bone:Clone());
                table.insert(u162, u170);
                task.delay(14, function() -- Line: 1054
                    -- upvalues: u170 (copy)
                    if u170 and u170.Parent then
                        u170:Destroy();
                    end;
                end);
                local u171 = u161[u170.Name];
                task.spawn(function() -- Line: 1314
                    -- upvalues: u170 (copy), u171 (copy), u162 (copy)
                    for _, child in pairs(u170:GetChildren()) do
                        task.delay(14, function() -- Line: 1054
                            -- upvalues: child (copy)
                            if child and child.Parent then
                                child:Destroy();
                            end;
                        end);
                        child.Parent = u171;
                        table.insert(u162, child);
                    end;
                end);
                local u172 = u114._maid:give(charstuff.Part["Bone.007"]:Clone());
                task.delay(14, function() -- Line: 1054
                    -- upvalues: u172 (copy)
                    if u172 and u172.Parent then
                        u172:Destroy();
                    end;
                end);
                local u173 = u161[u172.Name];
                task.spawn(function() -- Line: 1314
                    -- upvalues: u172 (copy), u173 (copy), u162 (copy)
                    for _, child in pairs(u172:GetChildren()) do
                        task.delay(14, function() -- Line: 1054
                            -- upvalues: child (copy)
                            if child and child.Parent then
                                child:Destroy();
                            end;
                        end);
                        child.Parent = u173;
                        table.insert(u162, child);
                    end;
                end);
                table.insert(u162, u172);
                local u174 = u171:FindFirstChildWhichIsA("PointLight", true);
                task.delay(0.133, function() -- Line: 1375
                    -- upvalues: u109 (copy), da (copy), u114 (copy), charstuff (copy), u162 (copy), Mech (copy), u161 (ref), PlayAttachment (copy), dtwait (copy), u113 (copy), u174 (copy), Able (copy), u171 (copy), u173 (copy)
                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    local u175 = u114._maid:give(charstuff.Part["Bone.034"]:Clone());
                    table.insert(u162, u175);
                    local u176 = u161[u175.Name];
                    task.spawn(function() -- Line: 1314
                        -- upvalues: u175 (copy), u176 (copy), u162 (ref)
                        for _, child in pairs(u175:GetChildren()) do
                            task.delay(14, function() -- Line: 1054
                                -- upvalues: child (copy)
                                if child and child.Parent then
                                    child:Destroy();
                                end;
                            end);
                            child.Parent = u176;
                            table.insert(u162, child);
                        end;
                    end);
                    task.delay(14, function() -- Line: 1054
                        -- upvalues: u175 (copy)
                        if u175 and u175.Parent then
                            u175:Destroy();
                        end;
                    end);
                    PlayAttachment(u176);
                    dtwait(0.067);

                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    u113:Create(u174, TweenInfo.new(0.116), {
                        Brightness = 12
                    }):Play();
                    dtwait(0.117);

                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    u113:Create(u174, TweenInfo.new(0.184), {
                        Brightness = 2
                    }):Play();
                    dtwait(0.016);

                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    Able({
                        On = true,
                        FX = u171
                    });
                    Able({
                        On = true,
                        FX = u173
                    });
                    task.delay(1.65, function() -- Line: 1405
                        -- upvalues: u109 (ref), da (ref), Able (ref), u171 (ref), u173 (ref), u113 (ref), u174 (ref)
                        if not (u109.bind and u109.bind.Parent) then
                            return da();
                        end;

                        Able({
                            On = false,
                            FX = u171
                        });
                        Able({
                            On = false,
                            FX = u173
                        });
                        u113:Create(u174, TweenInfo.new(0.184), {
                            Brightness = 0
                        }):Play();
                    end);
                end);
                task.delay(0.6, function() -- Line: 1415
                    -- upvalues: u109 (copy), da (copy), u160 (copy), vfx (copy), Mech (copy), u139 (copy)
                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    local u177 = u160({
                        transparency = 0,
                        size = Vector3.new(0.639, 1.244, 0.639),
                        mesh = vfx.Mesh.Shockwave1,
                        cframe = Mech.PrimaryPart.CFrame * CFrame.new(-1.198, -9.764, -4.609) * CFrame.Angles(0, -1.5707963267948966, 0)
                    });
                    task.delay(10, function() -- Line: 1054
                        -- upvalues: u177 (copy)
                        if u177 and u177.Parent then
                            u177:Destroy();
                        end;
                    end);
                    u139(u177, TweenInfo.new(0.317), {
                        transparency2 = 1
                    });
                    u139(u177, TweenInfo.new(0.383, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        scale = Vector3.new(3.761, 4.341, 3.761),
                        cframe = u177.CFrame * CFrame.new(0, -3, 0) * CFrame.Angles(0, 1.7453292519943295, 0)
                    });
                end);
                dtwait(0.65);

                if not (u109.bind and u109.bind.Parent) then
                    return da();
                end;

                local u178 = QuickWeld({
                    FX = vfx.StompFx,
                    Maid = u114._maid,
                    P = Mech.PrimaryPart,
                    C0 = CFrame.new(-0.896, 11.3, -0.806)
                });
                PlayAttachment(u178);
                task.delay(10, function() -- Line: 1054
                    -- upvalues: u178 (copy)
                    if u178 and u178.Parent then
                        u178:Destroy();
                    end;
                end);
                local u179 = u114._maid:give(charstuff.Part["Foot.Sole.L.001"]:Clone());
                table.insert(u162, u179);
                task.delay(10, function() -- Line: 1054
                    -- upvalues: u179 (copy)
                    if u179 and u179.Parent then
                        u179:Destroy();
                    end;
                end);
                local u180 = u161[u179.Name];
                task.spawn(function() -- Line: 1314
                    -- upvalues: u179 (copy), u180 (copy), u162 (copy)
                    for _, child in pairs(u179:GetChildren()) do
                        task.delay(14, function() -- Line: 1054
                            -- upvalues: child (copy)
                            if child and child.Parent then
                                child:Destroy();
                            end;
                        end);
                        child.Parent = u180;
                        table.insert(u162, child);
                    end;
                end);
                task.delay(0.383, function() -- Line: 1438
                    -- upvalues: u109 (copy), da (copy), Able (copy), u180 (copy), dtwait (copy), u169 (copy), thingable (copy), u161 (ref)
                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    Able({
                        On = true,
                        FX = u180
                    });
                    task.spawn(function() -- Line: 1444
                        -- upvalues: u180 (ref), u109 (ref), da (ref), dtwait (ref)
                        local v181 = u180:FindFirstChildWhichIsA("PointLight");

                        if v181 then
                            for i = 1, 6 do
                                if not (u109.bind and u109.bind.Parent) then
                                    return da();
                                end;

                                v181.Brightness = 0;
                                v181.Range = 0;
                                dtwait(0.015);
                                v181.Brightness = 5;
                                v181.Range = 15;
                                dtwait(0.015);
                                v181.Brightness = 0;
                                v181.Range = 0;
                                dtwait(0.015);
                                v181.Brightness = 2;
                                v181.Range = 15;
                                dtwait(0.015);
                                v181.Brightness = 0;
                                v181.Range = 0;
                                dtwait(0.015);
                                v181.Brightness = 1;
                                v181.Range = 25;
                                dtwait(0.015);
                                local _ = i;
                            end;

                            v181.Brightness = 0;
                        end;
                    end);
                    dtwait(0.167);

                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    Able({
                        On = true,
                        FX = u169
                    });
                    thingable(u169, true, "Trail");
                    Able({
                        On = false,
                        FX = u161["Bone.034"]
                    });
                    Able({
                        On = true,
                        FX = u161.Bone
                    });
                    dtwait(0.533);

                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    Able({
                        On = false,
                        FX = u161["Sword.root"]
                    });
                    Able({
                        On = true,
                        FX = u161.Bone
                    });
                    dtwait(0.633);

                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    thingable(u161["Sword.root"], false, "Trail");
                end);
                dtwait(0.9);

                if not (u109.bind and u109.bind.Parent) then
                    return da();
                end;

                local function ez(u182, p183) -- Line: 1518
                    task.delay(10, function() -- Line: 1054
                        -- upvalues: u182 (copy)
                        if u182 and u182.Parent then
                            u182:Destroy();
                        end;
                    end);
                end;

                local u184 = u160({
                    transparency = 1,
                    mesh = vfx.TrailPart1,
                    cframe = Mech.PrimaryPart.CFrame * CFrame.new(-0, -2.528, 0) * CFrame.Angles(0.06658431096358366, -3.0718318433875798, 0.6076887389593856),
                    size = vfx.TrailPart1.Size
                });
                thingable(u184, true, "Trail");
                task.delay(10, function() -- Line: 1054
                    -- upvalues: u184 (copy)
                    if u184 and u184.Parent then
                        u184:Destroy();
                    end;
                end);

                if not (u109.bind and u109.bind.Parent) then
                    return da();
                end;

                local u185 = QuickWeld({
                    FX = vfx.FloorDFx,
                    Maid = u114._maid,
                    P = Mech.PrimaryPart,
                    C0 = CFrame.new(-11.683, 12.001, 0.907)
                });
                task.delay(10, function() -- Line: 1054
                    -- upvalues: u185 (copy)
                    if u185 and u185.Parent then
                        u185:Destroy();
                    end;
                end);
                task.spawn(function() -- Line: 1530
                    -- upvalues: u160 (copy), vfx (copy), Mech (copy), u109 (copy), da (copy), u113 (copy), dtwait (copy), u185 (copy)
                    local u186 = u160({
                        transparency = 1,
                        mesh = vfx.PointLight.P0,
                        cframe = Mech.PrimaryPart.CFrame * CFrame.new(-0.482, -2.956, 0.964),
                        size = vfx.PointLight.P0.Size
                    });
                    local PointLight = u186.PointLight;
                    task.delay(10, function() -- Line: 1054
                        -- upvalues: u186 (copy)
                        if u186 and u186.Parent then
                            u186:Destroy();
                        end;
                    end);

                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    u113:Create(PointLight, TweenInfo.new(0.05), {
                        Brightness = 5
                    }):Play();
                    u113:Create(PointLight, TweenInfo.new(0.15), {
                        Range = 35
                    }):Play();
                    dtwait(0.06);

                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    local SpotLight = u185.P.SpotLight;
                    task.spawn(function() -- Line: 1546
                        -- upvalues: u113 (ref), SpotLight (copy), dtwait (ref), u109 (ref), da (ref)
                        u113:Create(SpotLight, TweenInfo.new(0.1), {
                            Brightness = 15
                        }):Play();
                        u113:Create(SpotLight, TweenInfo.new(0.1), {
                            Range = 25
                        }):Play();
                        dtwait(0.101);

                        if not (u109.bind and u109.bind.Parent) then
                            return da();
                        end;

                        u113:Create(SpotLight, TweenInfo.new(0.233), {
                            Brightness = 5
                        }):Play();
                        u113:Create(SpotLight, TweenInfo.new(0.15), {
                            Range = 35
                        }):Play();
                        dtwait(0.234);

                        if not (u109.bind and u109.bind.Parent) then
                            return da();
                        end;

                        u113:Create(SpotLight, TweenInfo.new(0.333), {
                            Brightness = 1
                        }):Play();
                        dtwait(0.334);

                        if not (u109.bind and u109.bind.Parent) then
                            return da();
                        end;

                        u113:Create(SpotLight, TweenInfo.new(0.333), {
                            Brightness = 0
                        }):Play();
                    end);
                    u113:Create(PointLight, TweenInfo.new(0.183), {
                        Brightness = 1.3
                    }):Play();
                    dtwait(0.09);

                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    u113:Create(PointLight, TweenInfo.new(0.15), {
                        Range = 55
                    }):Play();
                    dtwait(0.094);

                    if not (u109.bind and u109.bind.Parent) then
                        return da();
                    end;

                    u113:Create(PointLight, TweenInfo.new(0.467), {
                        Brightness = 0
                    }):Play();
                end);

                if not (u109.bind and u109.bind.Parent) then
                    return da();
                end;

                v156({
                    amount = 1,
                    trail = u184,
                    tweeninfo = TweenInfo.new(0.334, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                    cframe = u184.CFrame * CFrame.Angles(0, -3.141592653589793, 0)
                });
                local u187 = u160({
                    transparency = 1,
                    mesh = vfx.Beams.SlashBeam,
                    cframe = Mech.PrimaryPart.CFrame * CFrame.new(-0.177, 2.044, 3.288) * CFrame.Angles(-0.0686088928958971, -2.566681197982861, -2.4240703448024044),
                    size = vfx.Beams.SlashBeam.Size
                });
                thingable(u187, true, "Beam");
                task.delay(10, function() -- Line: 1054
                    -- upvalues: u187 (copy)
                    if u187 and u187.Parent then
                        u187:Destroy();
                    end;
                end);

                for _, child in pairs(u187:GetChildren()) do
                    if child:IsA("Beam") then
                        task.spawn(function() -- Line: 1594
                            -- upvalues: u139 (copy), u187 (copy), u109 (copy), da (copy), u113 (copy), child (copy), dtwait (copy)
                            u139(u187, TweenInfo.new(0.5), {
                                cframe = u187.CFrame * CFrame.Angles(0, 3.141592653589793, 0)
                            });

                            if not (u109.bind and u109.bind.Parent) then
                                return da();
                            end;

                            u113:Create(child, TweenInfo.new(0.067), {
                                Width0 = 8.8,
                                Width1 = 8.8
                            }):Play();
                            dtwait(0.068);
                            u113:Create(child, TweenInfo.new(0.15), {
                                Width0 = 0,
                                Width1 = 0
                            }):Play();
                        end);
                    end;
                end;

                dtwait(0.033);

                if not (u109.bind and u109.bind.Parent) then
                    return da();
                end;

                local u188 = QuickWeld({
                    FX = vfx.Stomp1Fx,
                    Maid = u114._maid,
                    P = Mech.PrimaryPart,
                    C0 = CFrame.new(-0.896, 11.886, -0.806)
                });
                PlayAttachment(u188);
                task.delay(10, function() -- Line: 1054
                    -- upvalues: u188 (copy)
                    if u188 and u188.Parent then
                        u188:Destroy();
                    end;
                end);
                local u189 = QuickWeld({
                    FX = vfx.SlashFx,
                    Maid = u114._maid,
                    P = Mech.PrimaryPart,
                    C0 = CFrame.new(0.272, 3.405, -0.592)
                });
                PlayAttachment(u189);
                task.delay(10, function() -- Line: 1054
                    -- upvalues: u189 (copy)
                    if u189 and u189.Parent then
                        u189:Destroy();
                    end;
                end);
                Able({
                    On = false,
                    FX = u180
                });
                PlayAttachment(u185);

                if not (u109.bind and u109.bind.Parent) then
                    return da();
                end;

                dtwait(0.317);

                if not (u109.bind and u109.bind.Parent) then
                    return da();
                end;

                thingable(u184, false, "Trail");

                return CONTINUE;
            end,

            MechMovement = function(p190, p191, u192, p193) -- Line: 1637, Name: MechMovement
                -- upvalues: players (copy), uis__1063 (copy), ts (copy), debris (copy), CONTINUE (copy)
                local Mech = u192.Mech;
                local AnimationController = Mech.AnimationController;
                local Folder = Instance.new("Folder");
                Folder.Name = "cachedmech";
                Folder.Parent = Mech;

                local function playAnimation(p194) -- Line: 1645
                    -- upvalues: Mech (copy), Folder (copy), AnimationController (copy)
                    local v195 = Mech:FindFirstChild("_MA_" .. p194);

                    if not v195 then
                        v195 = Instance.new("Animation");
                        v195.Name = "_MA_" .. p194;
                        v195.AnimationId = "rbxassetid://" .. p194;
                        v195.Parent = Folder;
                    end;

                    local v196 = AnimationController;
                    local v197 = v196:FindFirstChildOfClass("Animator");

                    if not v197 then
                        v197 = Instance.new("Animator");
                        v197.Parent = v196;
                    end;

                    local v198 = v197:LoadAnimation(v195);
                    v198.Priority = Enum.AnimationPriority.Action2;

                    return v198;
                end;

                for _, v in pairs(AnimationController:GetPlayingAnimationTracks()) do
                    v:Stop(0);
                end;

                if _G.old then
                    _G.old:Disconnect();
                    _G.old = nil;
                end;

                local PrimaryPart = u192.PrimaryPart;
                local Humanoid = u192.Humanoid;
                local u199 = {
                    Idle = playAnimation(71649469592375),
                    Forward = playAnimation(101049718336727),
                    Backward = playAnimation(92738099511208),
                    Right = playAnimation(129946368279582),
                    Left = playAnimation(101128418323572),
                    ["Forward-Right"] = playAnimation(117423017250163),
                    ["Forward-Left"] = playAnimation(120081548998107),
                    ["Backward-Left"] = playAnimation(114538727640172),
                    ["Backward-Right"] = playAnimation(104079079068446),
                    ForwardRunning = playAnimation(98797032032434),
                    ["Forward-LeftRunning"] = playAnimation(93193460680729),
                    ["Forward-RightRunning"] = playAnimation(76983862520518)
                };
                local u200 = { "rbxassetid://89647976513291", "rbxassetid://122322931161132", "rbxassetid://134302341793701", "rbxassetid://104522772098091", "rbxassetid://112976714444607", "rbxassetid://135914287904843", "rbxassetid://93736323385816", "rbxassetid://115950961603422", "rbxassetid://111619942036504", "rbxassetid://96453007655784" };
                local u201 = {};
                local u202 = { "rbxassetid://73536157885878", "rbxassetid://107470574646661", "rbxassetid://128263166320457" };

                for _, v in pairs(AnimationController:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://71649469592375" then
                        v:Stop(0);
                    end;
                end;

                u199.Idle:Play(0);
                shared.mechidle = u199.Idle;
                local Idle = u199.Idle;
                local u203 = 0;
                local u204 = nil;

                local function recheckFreezes() -- Line: 1717
                    -- upvalues: u203 (ref), u204 (ref), u192 (copy)
                    u203 = 0;
                    u204 = nil;

                    for _, child in pairs(u192:GetChildren()) do
                        if child.Name == "Freeze" and (child:GetAttribute("Forced") or child:GetAttribute("MechStun")) then
                            u203 = u203 + 1;

                            if child:GetAttribute("MechStun") then
                                u204 = child;
                            end;
                        end;
                    end;
                end;

                recheckFreezes();
                local u205 = {};
                local right = Mech.Mech.right;
                local left = Mech.Mech.left;
                table.insert(u205, u192.ChildAdded:Connect(function(p206) -- Line: 1738
                    -- upvalues: recheckFreezes (copy)
                    if p206.Name == "Freeze" then
                        recheckFreezes();
                        p206:GetAttributeChangedSignal("Forced"):Connect(recheckFreezes);
                        p206:GetAttributeChangedSignal("MechStun"):Connect(recheckFreezes);
                    end;
                end));
                table.insert(u205, u192.ChildRemoved:Connect(function(p207) -- Line: 1745
                    -- upvalues: recheckFreezes (copy)
                    if p207.Name == "Freeze" then
                        recheckFreezes();
                    end;
                end));
                local u208 = nil;
                local u209 = nil;

                for _, child in pairs(u192:GetChildren()) do
                    if child.Name == "Freeze" then
                        local AttributeChangedSignal = child:GetAttributeChangedSignal("Forced");
                        table.insert(u205, AttributeChangedSignal:Connect(recheckFreezes));
                        local AttributeChangedSignal2 = child:GetAttributeChangedSignal("MechStun");
                        table.insert(u205, AttributeChangedSignal2:Connect(recheckFreezes));
                    end;
                end;

                local u210 = #players:GetPlayers();
                table.insert(u205, players.PlayerAdded:Connect(function() -- Line: 1756
                    -- upvalues: u210 (ref), players (ref)
                    u210 = #players:GetPlayers();
                end));
                table.insert(u205, players.PlayerRemoving:Connect(function() -- Line: 1759
                    -- upvalues: u210 (ref), players (ref)
                    u210 = #players:GetPlayers() - 1;
                end));

                for _, v in pairs(u199) do
                    local function step(p211) -- Line: 1765
                        -- upvalues: u192 (copy), u200 (copy), u208 (ref), left (ref), right (ref), u201 (copy), u209 (ref), u210 (ref)
                        if not (u192:FindFirstChild("Freeze") or u192:FindFirstChild("M1ing")) then
                            local math_random_ret = math.random(#u200);

                            if math_random_ret == u208 then
                                math_random_ret = math.random(#u200);
                            end;

                            u208 = math_random_ret;
                            local v212;

                            if p211 == 2 then
                                v212 = left;
                            else
                                v212 = right;
                            end;

                            local v213 = Random.new():NextNumber(0.9, 1.1);
                            local v214 = u200[math_random_ret];

                            if v212:IsA("Sound") then
                                v212.SoundId = v214;
                                v212.PlaybackSpeed = v213;
                                v212:Play();
                            else
                                local Sound = Instance.new("Sound");
                                Sound.Parent = v212;
                                Sound.SoundId = v214;
                                Sound.PlaybackSpeed = v213;
                                Sound.Volume = 3;
                                Sound:Play();

                                if p211 == 2 then
                                    left = Sound;
                                else
                                    right = Sound;
                                end;

                                table.insert(u201, Sound);
                                v212 = Sound;
                            end;

                            u209 = v212;

                            if u210 >= 2 then
                                local v215 = p211 == 1 and "Right" or "Left";
                                local Communicate = u192:FindFirstChild("Communicate");

                                if Communicate then
                                    Communicate:FireServer({
                                        Goal = "ReplicateFootstepSfx",
                                        Dir = v215
                                    });
                                end;
                            end;
                        end;
                    end;

                    local v216 = v:GetMarkerReachedSignal("walk1"):Connect(function() -- Line: 1824
                        -- upvalues: step (copy)
                        step(1);
                    end);
                    local v217 = v:GetMarkerReachedSignal("walk2"):Connect(function() -- Line: 1825
                        -- upvalues: step (copy)
                        step(2);
                    end);
                    table.insert(u205, v216);
                    table.insert(u205, v217);
                end;

                local TouchEnabled = uis__1063.TouchEnabled;
                local Attribute = u192:GetAttribute("Running");
                local Attribute2 = workspace:GetAttribute("FoundWinner");
                local AttributeChangedSignal = workspace:GetAttributeChangedSignal("FoundWinner");
                table.insert(u205, AttributeChangedSignal:Connect(function() -- Line: 1835
                    -- upvalues: Attribute2 (ref)
                    Attribute2 = workspace:GetAttribute("FoundWinner");
                end));

                local function determineDirection() -- Line: 1839
                    -- upvalues: PrimaryPart (copy), TouchEnabled (copy), Attribute (ref)
                    local Velocity = PrimaryPart.Velocity;
                    local LookVector = PrimaryPart.CFrame.LookVector;

                    if Velocity.Magnitude < 0.1 then
                        return "Idle";
                    end;

                    local Unit = Vector3.new(Velocity.X, 0, Velocity.Z).Unit;
                    local Vector3_new_ret = Vector3.new(LookVector.Z, 0, -LookVector.X);
                    local v218 = Unit:Dot(LookVector);
                    local v219 = Unit:Dot(Vector3_new_ret);
                    local math_atan2_ret = math.atan2(v219, v218);
                    local math_deg_ret = math.deg(math_atan2_ret);

                    if math_deg_ret < 0 then
                        math_deg_ret = math_deg_ret + 360;
                    end;

                    return (math_deg_ret >= 337.5 or math_deg_ret < 22.5) and (Attribute and "ForwardRunning" or "Forward") or (math_deg_ret >= 22.5 and math_deg_ret < 67.5 and (Attribute and "Forward-LeftRunning" or "Forward-Left") or (math_deg_ret >= 67.5 and math_deg_ret < 112.5 and (TouchEnabled and Attribute and "Forward-LeftRunning" or "Left") or (math_deg_ret >= 112.5 and math_deg_ret < 157.5 and "Backward-Left" or (math_deg_ret >= 157.5 and math_deg_ret < 202.5 and "Backward" or (math_deg_ret >= 202.5 and math_deg_ret < 247.5 and "Backward-Right" or (math_deg_ret >= 247.5 and math_deg_ret < 292.5 and (TouchEnabled and Attribute and "Forward-RightRunning" or "Right") or ((TouchEnabled and 264 or 292.5) <= math_deg_ret and math_deg_ret < 337.5 and (Attribute and "Forward-RightRunning" or "Forward-Right") or "Idle")))))));
                end;

                local u220 = false;
                local u221 = playAnimation(125982350439320);
                u221.Priority = Enum.AnimationPriority.Action3;
                local v228 = Mech.ChildAdded:Connect(function(p222) -- Line: 1893
                    -- upvalues: u220 (ref), AnimationController (copy), u199 (copy), u205 (copy), u201 (copy), ts (ref), debris (ref), u221 (copy), u192 (copy)
                    local Name = p222.Name;

                    if Name == "Freeze" and (p222:GetAttribute("Forced") and (p222:GetAttribute("StopAnims") and not u220)) then
                        u220 = true;
                        task.delay(4, function() -- Line: 1897
                            -- upvalues: u220 (ref)
                            u220 = false;
                        end);

                        for _, v in pairs(AnimationController:GetPlayingAnimationTracks()) do
                            v:Stop();
                        end;

                        if not u199.Idle.IsPlaying then
                            u199.Idle:Play();
                        end;
                    end;

                    if Name == "PlayMechIdle" then
                        u199.Idle:Play();
                    end;

                    if Name == "StopAnims" or (Name == "M1ing" or Name == "MechComplete") then
                        if Name == "MechComplete" then
                            for _, v in pairs(u205) do
                                v:Disconnect();
                            end;

                            for _, v in pairs(u201) do
                                if v and v.Parent then
                                    ts:Create(v, TweenInfo.new(0.5), {
                                        Volume = 0
                                    }):Play();
                                    debris:AddItem(v, 3);
                                end;
                            end;

                            if u221 then
                                u221:Stop();
                            end;
                        end;

                        if Name == "StopAnims" and p222:GetAttribute("usefreezeanim") then
                            local v223 = nil;

                            for _, child in pairs(u192:GetChildren()) do
                                if child.Name == "Freeze" or child.Name == "MechGrabMove" then
                                    local v224 = child:GetAttribute("whitelist") or child:GetAttribute("Exception");

                                    if v224 then
                                        v223 = "rbxassetid://" .. tostring(v224);
                                        break;
                                    end;
                                end;
                            end;

                            if v223 then
                                for _, v in pairs(AnimationController:GetPlayingAnimationTracks()) do
                                    if v.Animation.AnimationId == v223 then
                                        v:Stop(0);
                                    end;
                                end;
                            end;

                            return;
                        end;

                        local v225 = {};

                        if p222:GetAttribute("exception") then
                            local v226 = "rbxassetid://" .. tostring(p222:GetAttribute("exception"));
                            table.insert(v225, v226);
                        end;

                        for _, child in pairs(u192:GetChildren()) do
                            if tostring(child) == "StopAnims" and (child ~= p222 and child:GetAttribute("exception")) then
                                local v227 = "rbxassetid://" .. tostring(child:GetAttribute("exception"));
                                table.insert(v225, v227);
                            end;
                        end;

                        for _, v in pairs(AnimationController:GetPlayingAnimationTracks()) do
                            if not table.find(v225, v.Animation.AnimationId) then
                                v:Stop();
                            end;
                        end;

                        for _, v in pairs(u199) do
                            v:Stop();
                        end;
                    end;
                end);
                table.insert(u205, v228);
                local u229 = {
                    ["rbxassetid://123296069589003"] = true,
                    ["rbxassetid://134784174843500"] = true,
                    ["rbxassetid://109396157070251"] = true,
                    ["rbxassetid://102363056607622"] = true
                };
                local u230 = 100;
                local u231 = false;
                local RunService = game:GetService("RunService");
                local u232 = nil;

                local function getAP() -- Line: 1981
                    -- upvalues: u232 (ref), u192 (copy)
                    if u232 then
                        return u232;
                    end;

                    local CharacterHandler = u192:FindFirstChild("CharacterHandler");

                    if CharacterHandler then
                        CharacterHandler = CharacterHandler:FindFirstChild("AnimationPlayer");
                    end;

                    if CharacterHandler then
                        u232 = require(CharacterHandler);
                    end;

                    return u232;
                end;

                local u233 = setmetatable({}, {
                    __mode = "k"
                });
                u192:GetAttributeChangedSignal("InMech"):Once(function() -- Line: 1990
                    if _G.old then
                        _G.old:Disconnect();
                    end;
                end);
                Mech.Destroying:Once(function() -- Line: 1995
                    if _G.old then
                        _G.old:Disconnect();
                    end;
                end);
                local u234 = 2;
                local u235 = false;
                local u236 = 0;
                task.delay(4, function() -- Line: 2004
                    -- upvalues: u235 (ref)
                    u235 = true;
                end);
                _G.old = RunService.Heartbeat:Connect(function() -- Line: 2005
                    -- upvalues: u235 (ref), u192 (copy), u236 (ref), u234 (ref), u203 (ref), u204 (ref), AnimationController (copy), Mech (copy), u233 (copy), u232 (ref), Humanoid (copy), u221 (copy), u202 (copy), Attribute (ref), Idle (ref), u231 (ref), u230 (ref), u229 (copy), Attribute2 (ref), determineDirection (copy), u199 (copy)
                    if u235 and not u192:GetAttribute("InMech") then
                        return;
                    end;

                    u236 = u236 + 1;

                    if u236 % u234 ~= 0 then
                        return;
                    end;

                    local Freeze = u192:FindFirstChild("Freeze");
                    local MechGrabMove = u192:FindFirstChild("MechGrabMove");
                    local M1ing = u192:FindFirstChild("M1ing");
                    local MechDash = u192:FindFirstChild("MechDash");
                    local BeingGrabbed = u192:FindFirstChild("BeingGrabbed");
                    local RootAnchorz = u192:FindFirstChild("RootAnchorz");
                    local MechStagger = u192:FindFirstChild("MechStagger");
                    local v237;

                    if u204 == nil then
                        v237 = false;
                    else
                        v237 = u204 or u192:FindFirstChild("RootAnchor");
                    end;

                    local PlayingAnimationTracks = AnimationController:GetPlayingAnimationTracks();
                    local u238 = Freeze or MechGrabMove;

                    if u238 and (u238:GetAttribute("MechStun") and (u238:GetAttribute("whitelist") or u238:GetAttribute("Exception"))) and not u238:GetAttribute("completedmech") then
                        if not u238:GetAttribute("validated") then
                            u238:SetAttribute("validated", true);
                            u234 = 10;
                            u238.Destroying:Once(function() -- Line: 2032
                                -- upvalues: u234 (ref)
                                u234 = 2;
                            end);
                            local ServerTimeNow = workspace:GetServerTimeNow();
                            local u239 = u238:GetAttribute("whitelist") or u238:GetAttribute("Exception");
                            local v240 = "rbxassetid://" .. tostring(u239);
                            local u241 = nil;

                            for _, v in pairs(PlayingAnimationTracks) do
                                if v.Animation.AnimationId == v240 then
                                    u241 = v;
                                else
                                    v:Stop(0);
                                end;
                            end;

                            local function syncTimePos(p242) -- Line: 2046
                                -- upvalues: u238 (copy), u192 (ref), Mech (ref), ServerTimeNow (copy)
                                if not (p242 and p242.Length) then
                                    return;
                                end;

                                local v243 = os.clock() + 2;

                                while p242.Length <= 0 and os.clock() < v243 do
                                    if not (u238.Parent and (u192.Parent and (u192:FindFirstChild("Mech") == Mech and u192:GetAttribute("InMech")))) then
                                        return;
                                    end;

                                    task.wait();
                                end;

                                if p242.Length <= 0 or not (u238.Parent and (u192.Parent and (u192:FindFirstChild("Mech") == Mech and u192:GetAttribute("InMech")))) then
                                    return;
                                end;

                                local v244 = workspace:GetServerTimeNow() - ServerTimeNow;

                                if v244 > 0 and v244 < p242.Length then
                                    p242:Play(0);
                                    p242.TimePosition = v244;
                                end;
                            end;

                            if u241 and not u233[u241] then
                                u233[u241] = true;
                                u241.Stopped:Once(function() -- Line: 2072
                                    -- upvalues: u233 (ref), u241 (ref), u238 (copy), ServerTimeNow (copy), u192 (ref), u232 (ref), u239 (copy), syncTimePos (copy)
                                    u233[u241] = nil;

                                    if not u238.Parent then
                                        return;
                                    end;

                                    if u241.Length <= 0 then
                                        return;
                                    end;

                                    if (workspace:GetServerTimeNow() - ServerTimeNow) / u241.Length >= 0.9 then
                                        return;
                                    end;

                                    if u192:FindFirstChild("toolazymechrtshtrs") then
                                        return;
                                    end;

                                    local v245;

                                    if u232 then
                                        v245 = u232;
                                    else
                                        local CharacterHandler = u192:FindFirstChild("CharacterHandler");

                                        if CharacterHandler then
                                            CharacterHandler = CharacterHandler:FindFirstChild("AnimationPlayer");
                                        end;

                                        if CharacterHandler then
                                            u232 = require(CharacterHandler);
                                        end;

                                        v245 = u232;
                                    end;

                                    if not v245 then
                                        return;
                                    end;

                                    local v246 = u192:FindFirstChildOfClass("Humanoid");

                                    if not v246 then
                                        return;
                                    end;

                                    local v247 = v245.playAnimation(v246, u239);

                                    if not u238.Parent then
                                        return;
                                    end;

                                    syncTimePos(v247);
                                end);
                            end;
                        end;

                        return;
                    end;

                    if v237 then
                        if MechDash then
                            return MechDash:Destroy("");
                        end;

                        Humanoid.WalkSpeed = 0;
                        Humanoid.JumpPower = 0;
                    end;

                    if (BeingGrabbed or Freeze and (Freeze:GetAttribute("DontNeedAnchor") or u192:FindFirstChild("RootAnchor")) and (Freeze:GetAttribute("MechStun") and not (Freeze:GetAttribute("whitelist") or Freeze:GetAttribute("Exception"))) or (MechStagger or RootAnchorz)) and not MechGrabMove then
                        if not u221.IsPlaying then
                            for _, v in pairs(PlayingAnimationTracks) do
                                if not table.find(u202, v.Animation.AnimationId) then
                                    v:Stop();
                                end;
                            end;

                            u221:Play(0.2);
                        end;

                        return;
                    end;

                    if u221 and u221.IsPlaying then
                        u221:Stop(0.2);
                    end;

                    Attribute = u192:GetAttribute("Running");

                    if not (u203 > 0 or (Mech:GetAttribute("Complete") or u192:FindFirstChild("MechAnimationSync"))) then
                        if not (Mech and (Mech.Parent and Mech:FindFirstChildOfClass("AnimationController"))) then
                            _G.old:Disconnect();
                            _G.old = nil;

                            return;
                        end;

                        local v248 = M1ing or MechDash;
                        local v249 = Attribute and 35 or 17.25;

                        if v248 then
                            v249 = 0;

                            if Idle then
                                Idle:Stop();
                            end;

                            if not u231 then
                                u231 = true;
                            end;
                        else
                            if u231 then
                                u231 = not u231;
                                u230 = tick();
                            end;

                            if Humanoid.MoveDirection.Magnitude > 0.01 then
                                for i = 1, #PlayingAnimationTracks do
                                    local v250 = PlayingAnimationTracks[i];
                                    local v251;

                                    if u229[v250.Animation.AnimationId] and v250.Speed ~= 2 then
                                        v250:AdjustSpeed(2.35);
                                        v251 = i;
                                    else
                                        v251 = i;
                                    end;
                                end;
                            end;
                        end;

                        Humanoid.WalkSpeed = Attribute2 and 0 or v249;
                        Humanoid.JumpPower = 0;
                        local v252 = determineDirection();
                        local v253 = u199[v252];

                        if not Idle then
                            Idle = u199.Idle;
                        end;

                        if Idle ~= v253 or Idle == v253 and not (Idle.IsPlaying or M1ing) then
                            local v254 = tick() - u230;

                            if v254 > 0.2 and not v248 then
                                for i = 1, #PlayingAnimationTracks do
                                    local v255 = PlayingAnimationTracks[i];
                                    local v256;

                                    if v255 == Idle then
                                        v256 = i;
                                    else
                                        v255:Stop();
                                        v256 = i;
                                    end;
                                end;
                            end;

                            local v257;

                            if Idle then
                                v257 = Idle.TimePosition;
                                Idle:Stop(0.3);
                            else
                                v257 = nil;
                            end;

                            if v253 and not v248 then
                                local v258 = u192:FindFirstChild("SmoothAnimsMech") and 0.25 or 0.2;
                                v253:Play(v254 <= 0.25 and 0.6 or v258, v252 == "Idle" and 1.1 or 1);

                                if v257 then
                                    v253.TimePosition = v257;
                                end;

                                if v252 == "Idle" then
                                    v253.Priority = Enum.AnimationPriority.Idle;
                                end;

                                if v252:find("Running") then
                                    v253:AdjustSpeed(1.05);
                                else
                                    v253:AdjustSpeed(0.975);
                                end;
                            end;

                            Idle = v253;
                        end;
                    end;
                end);

                return CONTINUE;
            end,

            Cosmicaura = function(u259, p260, p261, p262) -- Line: 2218, Name: Cosmicaura
                -- upvalues: CONTINUE (copy)
                local CosmicAura = require(game.ReplicatedStorage.Resources.CosmicMods.CosmicAura);
                local bind = u259.bind;
                CosmicAura.On({
                    Char = u259.char
                });
                bind.Destroying:Once(function() -- Line: 2224
                    -- upvalues: CosmicAura (copy), u259 (copy)
                    CosmicAura.Off({
                        Char = u259.char
                    });
                end);

                return CONTINUE;
            end,

            Reposition = function(p263, p264, p265, p266) -- Line: 2232, Name: Reposition
                -- upvalues: CONTINUE (copy)
                local v267, v268 = require(game.ReplicatedStorage.Destruction).RideOf(p263.CFrame);
                local v269 = v267 and v267.Parent and v267.Parent:GetAttribute("CarS");

                for _, v in pairs(p263.Model) do
                    v:PivotTo(p263.CFrame.CFrame * v:GetAttribute("Offset"):Inverse());
                    local PrimaryPart = v.PrimaryPart;

                    if v269 and (v268 and (PrimaryPart and PrimaryPart:GetAttribute("RideServer"))) then
                        PrimaryPart:SetAttribute("RideCarS", v269);
                        PrimaryPart:SetAttribute("RideLocal", v268:ToObjectSpace(PrimaryPart.CFrame));
                    end;
                end;

                return CONTINUE;
            end
        };
    end)(),
    (function(...) -- Line: 2252
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local ray = Shared.ray;

        return {
            BusterTakeoff = function(p270, p271, p272, p273) -- Line: 2267, Name: BusterTakeoff
                -- upvalues: smartEmit (copy), CONTINUE (copy)
                local char = p270.char;
                local am = p270.am;
                local meshemit = require(game.ReplicatedStorage.Resources.LegacyReplication.meshemit);

                local function parent(p274, p275, p276) -- Line: 2276
                    -- upvalues: char (copy)
                    local u277 = char;
                    local PrimaryPart = u277.PrimaryPart;
                    local v278 = p275:Clone();
                    game.Debris:AddItem(v278, 4);
                    v278.Parent = workspace.Thrown;

                    local function set(p279) -- Line: 2290
                        -- upvalues: PrimaryPart (copy), u277 (ref)
                        local CFrame2 = PrimaryPart.CFrame;

                        if u277:GetAttribute("ForcedCFrame") and typeof(u277:GetAttribute("ForcedCFrame")) == "CFrame" then
                            CFrame2 = u277:GetAttribute("ForcedCFrame");
                        end;

                        p279.CFrame = CFrame2 * p279:GetAttribute("Offset");
                    end;

                    if (p276 or {}).all then
                        for _, descendant in pairs(v278:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                set(descendant);
                            end;
                        end;
                    else
                        set(v278);
                    end;

                    return v278;
                end;

                local BusterTakeoff = game.ReplicatedStorage.Resources.BusterTakeoff;

                local function a() -- Line: 2315
                    -- upvalues: parent (copy), char (copy), BusterTakeoff (copy), meshemit (copy), smartEmit (ref)
                    for _, child in parent(char, BusterTakeoff.meshes.jump, {
                        all = true
                    }):GetChildren() do
                        meshemit(child.Start);
                    end;

                    for _, descendant in parent(char, BusterTakeoff.Jump):GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;
                end;

                ({
                    function() -- Line: 2337
                        -- upvalues: parent (copy), char (copy), BusterTakeoff (copy), meshemit (copy), smartEmit (ref)
                        local v280 = parent(char, BusterTakeoff.meshes.run, {
                            all = true
                        });

                        for _, child in pairs(v280:GetChildren()) do
                            meshemit(child.Start);
                        end;

                        for _, descendant in parent(char, BusterTakeoff.Run):GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                if descendant:GetAttribute("EmitCount") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;

                                if descendant:GetAttribute("EmitDuration") then
                                    descendant.Enabled = true;
                                    task.delay(descendant:GetAttribute("EmitDuration"), function() -- Line: 2353
                                        -- upvalues: descendant (copy)
                                        descendant.Enabled = false;
                                    end);
                                end;

                                descendant.Enabled = true;
                                task.delay(0.6, function() -- Line: 2359
                                    -- upvalues: descendant (copy)
                                    if descendant then
                                        descendant.Enabled = false;
                                    end;
                                end);
                            end;
                        end;
                    end,

                    a,
                    a,

                    function() -- Line: 2369
                        -- upvalues: parent (copy), char (copy), BusterTakeoff (copy), char (copy), smartEmit (ref)
                        local v281 = parent(char, BusterTakeoff.Slide);
                        local WeldConstraint = Instance.new("WeldConstraint");
                        WeldConstraint.Part0 = char.PrimaryPart;
                        WeldConstraint.Part1 = v281;
                        WeldConstraint.Parent = v281;

                        for _, descendant in v281:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                if descendant:GetAttribute("EmitDuration") then
                                    descendant.Enabled = true;
                                    task.delay(descendant:GetAttribute("EmitDuration") + 0.5, function() -- Line: 2380
                                        -- upvalues: descendant (copy)
                                        descendant.Enabled = false;
                                    end);
                                end;

                                if descendant:GetAttribute("EmitCount") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount") * 1.15);
                                end;
                            end;
                        end;
                    end
                })[am]();

                return CONTINUE;
            end,

            HideHumanoidProperties = function(p282, p283, p284, p285) -- Line: 2399, Name: HideHumanoidProperties
                -- upvalues: CONTINUE (copy)
                local Humanoid = p282.Humanoid;
                Humanoid.NameDisplayDistance = 0;
                Humanoid.HealthDisplayDistance = 0;

                return CONTINUE;
            end,

            CanSkip = function(p286, p287, p288, p289) -- Line: 2409, Name: CanSkip
                -- upvalues: plr (copy), ts (copy), CONTINUE (copy)
                if not plr:GetAttribute("S_AutoSkipEmote") then
                    local SkipButton = game.Players.LocalPlayer.PlayerGui.ShiftLock.SkipButton;
                    SkipButton.BackgroundTransparency = 1;
                    SkipButton.Visible = true;
                    ts:Create(SkipButton, TweenInfo.new(0.15), {
                        BackgroundTransparency = 0.5
                    }):Play();

                    for _, descendant in pairs(SkipButton:GetDescendants()) do
                        if descendant:IsA("TextLabel") then
                            descendant.Visible = true;
                            descendant.TextTransparency = 1;
                            ts:Create(descendant, TweenInfo.new(0.15), {
                                TextTransparency = 0
                            }):Play();
                        end;
                    end;

                    return CONTINUE;
                end;

                local v290 = plr.Character and plr.Character:FindFirstChild("Communicate");

                if v290 then
                    v290:FireServer({
                        Goal = "SkipEmote"
                    });
                end;
            end,

            DestroyEmoteData = function(p291, p292, p293, p294) -- Line: 2438, Name: DestroyEmoteData
                -- upvalues: CONTINUE (copy)
                local Char = p291.Char;

                if Char == p293 then
                    return;
                end;

                local DelayRespawn = p293:WaitForChild("DelayRespawn", 0.1);

                if not DelayRespawn or DelayRespawn:GetAttribute("Owner") ~= tostring(Char) then
                    for _, v in pairs(p291.Table) do
                        v:Destroy("");
                    end;

                    return CONTINUE;
                end;
            end,

            MechSpawn = function(p295, p296, p297, p298) -- Line: 2457, Name: MechSpawn
                -- upvalues: plr (copy), ts (copy), ray (copy), CONTINUE (copy)
                local u299 = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
                local Char = p295.Char;
                local PrimaryPart = Char.PrimaryPart;
                local Mech = p295.Mech;
                local TakeOffFX = game.ReplicatedStorage.Resources.TakeOffFX;
                local library = require(game.ReplicatedStorage.library);
                local _ = workspace.Thrown;
                local u300 = ts;
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local _ = library.PlayTween;
                local _ = library.CamShake;
                local _ = library.PlayFlipBook;
                local dtwait = library.dtwait;
                local EFP = library.EFP;
                local PlayMesh = library.PlayMesh;
                local _ = library.Impact;
                local _ = library.GlassLight;
                local RaiseZIndex = library.RaiseZIndex;
                local Able = library.Able;
                local LifeScale = library.LifeScale;
                local QuickFX = library.QuickFX;
                local QuickWeld = library.QuickWeld;
                local _ = library.Yield;
                local _ = library.ProcessPart;
                local _ = library.WeldObject;
                local _ = library.Bezier;
                require(game.ReplicatedStorage.MeshFlipbooks);
                local u301 = setmetatable({}, Skill);
                u301._maid = Maid.new();

                local function _(u302) -- Line: 2497
                    task.delay(15, function() -- Line: 2498
                        -- upvalues: u302 (copy)
                        if u302 and u302.Parent then
                            u302:Destroy("");
                        end;
                    end);
                end;

                spawn(function() -- Line: 2505
                    -- upvalues: Char (copy), TakeOffFX (copy), PrimaryPart (copy), dtwait (copy), u301 (copy), u300 (copy), EFP (copy), PlayMesh (copy), u299 (copy), QuickFX (copy), LifeScale (copy), RaiseZIndex (copy), PlayAttachment (copy), ray (ref), plr (ref)
                    local TakeOffFX2 = game.ReplicatedStorage.Resources.TakeOffFX;
                    local u303 = { "rbxassetid://93482503682576", "rbxassetid://107891752468649", "rbxassetid://124372432599143", "rbxassetid://130629084498607", "rbxassetid://117538568996361", "rbxassetid://110953782985768", "rbxassetid://93697076418499", "rbxassetid://76064345637362", "rbxassetid://88673217861263", "rbxassetid://109790466644687", "rbxassetid://83465739491796", "rbxassetid://106736205940365", "rbxassetid://109992735177579", "rbxassetid://126726888865519", "rbxassetid://106362794913145", "rbxassetid://139684728823978", "rbxassetid://18799643112" };
                    local u304 = { "rbxassetid://118732307151738", "rbxassetid://114035057746894", "rbxassetid://106717354409278", "rbxassetid://81199216780261", "rbxassetid://104476442544598", "rbxassetid://70544940294292", "rbxassetid://112556412201115", "rbxassetid://115568724978659", "rbxassetid://119869359296731", "rbxassetid://82027411543852", "rbxassetid://138272338101918", "rbxassetid://113931752975960", "rbxassetid://139049414760924", "rbxassetid://109409212174645", "rbxassetid://137361232696165", "rbxassetid://140082944371169", "rbxassetid://130476731732678", "rbxassetid://104357469293344", "rbxassetid://110185360006550", "rbxassetid://73588216196745", "rbxassetid://132932505422870", "rbxassetid://99145391194660", "rbxassetid://89332408324061", "rbxassetid://115680339578677", "rbxassetid://96195681741140" };
                    local u305 = { "rbxassetid://119827538140482", "rbxassetid://94766371110676", "rbxassetid://123208912741587", "rbxassetid://134867710844761", "rbxassetid://83366600435524", "rbxassetid://128353111761737", "rbxassetid://136296600784735", "rbxassetid://104535960303264", "rbxassetid://96504567036241", "rbxassetid://126248396869379", "rbxassetid://81245934474468", "rbxassetid://112557701311012", "rbxassetid://136395168077016", "rbxassetid://140506293591590", "rbxassetid://133281062308678", "rbxassetid://81505048695528", "rbxassetid://18799643112" };
                    spawn(function() -- Line: 2577
                        -- upvalues: u304 (copy), u303 (copy), u305 (copy), Char (ref)
                        if not workspace:GetAttribute("ezmech") then
                            workspace:SetAttribute("ezmech", true);
                            local v306 = {};

                            for _, v in pairs(u304) do
                                table.insert(v306, v);
                            end;

                            for _, v in pairs(u303) do
                                table.insert(v306, v);
                            end;

                            for _, v in pairs(u305) do
                                table.insert(v306, v);
                            end;

                            local Part = Instance.new("Part");
                            task.delay(15, function() -- Line: 2498
                                -- upvalues: Part (copy)
                                if Part and Part.Parent then
                                    Part:Destroy("");
                                end;
                            end);
                            Part.Name = "DecalPart";
                            Part.Anchored = true;
                            Part.Transparency = 1;
                            Part.CanCollide = false;
                            Part.CanQuery = false;
                            Part.CanTouch = false;
                            Part.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, -10, 0);
                            Part.Parent = workspace.Thrown;
                            game.Debris:AddItem(Part, 7);

                            for _, v in pairs(v306) do
                                local Decal = Instance.new("Decal");
                                task.delay(15, function() -- Line: 2498
                                    -- upvalues: Decal (copy)
                                    if Decal and Decal.Parent then
                                        Decal:Destroy("");
                                    end;
                                end);
                                Decal.Parent = Part;
                                Decal.Texture = v;
                                task.wait(0.1);
                            end;
                        end;
                    end);

                    local function FirstEvent() -- Line: 2618
                        -- upvalues: TakeOffFX (ref), PrimaryPart (ref), Char (ref), dtwait (ref), u301 (ref), u300 (ref), u304 (copy), u305 (copy), EFP (ref), TakeOffFX2 (copy), PlayMesh (ref), u299 (ref), QuickFX (ref), LifeScale (ref), RaiseZIndex (ref), PlayAttachment (ref), ray (ref), plr (ref)
                        local VfxUtils = game.ReplicatedStorage.VfxUtils;
                        local Tweening = require(VfxUtils.Tweening);
                        local Bezier = require(VfxUtils.Bezier);
                        local ObjectService = require(VfxUtils.ObjectService);
                        local Utility = require(VfxUtils.Utility);

                        local function playtextures(u307, u308, u309) -- Line: 2639
                            task.spawn(function() -- Line: 2640
                                -- upvalues: u307 (copy), u308 (copy), u309 (copy)
                                for i = 1, #u307 - 1 do
                                    u308.Texture = u307[i];
                                    task.wait(u309);
                                    local _ = i;
                                end;
                            end);
                        end;

                        local function playtextures2(u310, u311, p312) -- Line: 2648
                            -- upvalues: Tweening (copy)
                            local NumberValue = Instance.new("NumberValue");
                            task.delay(15, function() -- Line: 2498
                                -- upvalues: NumberValue (copy)
                                if NumberValue and NumberValue.Parent then
                                    NumberValue:Destroy("");
                                end;
                            end);
                            NumberValue.Value = 1;
                            local v313 = Tweening.TweenProperty(NumberValue, p312, "Exponential", "Out", {
                                Value = #u310
                            });
                            v313:Play();
                            local u315 = NumberValue.Changed:Connect(function(p314) -- Line: 2656
                                -- upvalues: u311 (copy), u310 (copy), NumberValue (copy)
                                u311.Texture = u310[math.round(NumberValue.Value)];
                            end);
                            v313.Completed:Connect(function(p316) -- Line: 2660
                                -- upvalues: u315 (ref)
                                u315:Disconnect();
                            end);
                        end;

                        local function playtextures3(u317, u318, p319) -- Line: 2665
                            -- upvalues: Tweening (copy)
                            local NumberValue = Instance.new("NumberValue");
                            task.delay(15, function() -- Line: 2498
                                -- upvalues: NumberValue (copy)
                                if NumberValue and NumberValue.Parent then
                                    NumberValue:Destroy("");
                                end;
                            end);
                            NumberValue.Value = 1;
                            local v320 = Tweening.TweenProperty(NumberValue, p319, "Exponential", "Out", {
                                Value = #u317
                            });
                            v320:Play();
                            local u322 = NumberValue.Changed:Connect(function(p321) -- Line: 2673
                                -- upvalues: u318 (copy), u317 (copy), NumberValue (copy)
                                u318.Texture = u317[math.round(NumberValue.Value)];
                            end);
                            v320.Completed:Connect(function(p323) -- Line: 2677
                                -- upvalues: u322 (ref)
                                u322:Disconnect();
                            end);
                        end;

                        local u324 = TakeOffFX;

                        local function SmokeTrails(u325) -- Line: 2684
                            -- upvalues: ObjectService (copy), u324 (copy), Bezier (copy)
                            local v326 = 360 / math.random(3, 4);
                            local u327 = 0;

                            for i = 1, math.random(3, 5) do
                                u327 = u327 + v326;
                                local u328 = math.random(75, 200) * 0.01;
                                task.spawn(function() -- Line: 2693
                                    -- upvalues: ObjectService (ref), u324 (ref), u325 (copy), u327 (ref), Bezier (ref), u328 (copy)
                                    local u329 = ObjectService.CreateEffect("ParticlePart", u324.SmokeTrail, u325:GetPivot() * CFrame.new(0, -50, 0) * CFrame.Angles(0, math.rad(u327), 0), workspace.Thrown);
                                    u329:Enable();
                                    local Position = u329.Object.Position;
                                    local Position2 = (u329.Object.CFrame * CFrame.new(0, math.random(50, 150), -math.random(100, 150))).Position;
                                    local math_random_ret = math.random(40, 90);
                                    local v330 = { Position, (Position + Position2) / 2 + Vector3.new(0, math_random_ret, 0), Position2 };
                                    Bezier.CreateBezier(u329.Object, u328, v330, function() -- Line: 2701, Name: callback
                                        -- upvalues: u329 (copy)
                                        u329:Disable();
                                        u329:Destroy(4);
                                    end);
                                end);
                                local _ = i;
                            end;
                        end;

                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };
                        local u331 = game.Workspace:Raycast(PrimaryPart.Position, Vector3.new(0, -1000, 0), RaycastParams_new_ret);

                        if u331 then
                            local u332 = CFrame.new(u331.Position) * CFrame.new(0, 50, 0);

                            local function Version1() -- Line: 2722
                                -- upvalues: u331 (copy), Char (ref), u324 (copy), ObjectService (copy), Tweening (copy), dtwait (ref), u301 (ref), u300 (ref), u304 (ref), playtextures2 (copy), u305 (ref)
                                local v333 = CFrame.new(u331.Position) * CFrame.new(0, 40, 0);

                                if not shared.OnScreen(Char.PrimaryPart.Position) then
                                    return;
                                end;

                                local v334 = u324.ExplosionVFX:Clone();
                                game.Debris:AddItem(v334, 5);
                                v334:ScaleTo(0.8);
                                local u335 = ObjectService.CreateEffect("Model", v334, v333, workspace.Thrown);
                                task.delay(15, function() -- Line: 2498
                                    -- upvalues: u335 (copy)
                                    if u335 and u335.Parent then
                                        u335:Destroy("");
                                    end;
                                end);
                                u335:EnableBeams(u335.Object, 0.25);
                                Tweening.TweenProperty(u335.Object.Main.BeamWind, 2.75, "Cubic", "Out", {
                                    Orientation = Vector3.new(0, -270, 0)
                                }):Play();
                                task.delay(0.25, function() -- Line: 2739
                                    -- upvalues: u335 (copy), Tweening (ref), dtwait (ref)
                                    u335:DisableBeams(2.5, "Quad", "Out");

                                    for _, descendant in pairs(u335.Object:GetDescendants()) do
                                        if descendant:IsA("Beam") then
                                            Tweening.TweenProperty(descendant, 2.5, "Quad", "Out", {
                                                TextureSpeed = 0.2
                                            }):Play();
                                        end;
                                    end;

                                    dtwait(10);
                                    u335:Destroy();
                                end);
                                local u336 = u324.MeshGroup:Clone();
                                game.Debris:AddItem(u336, 5);
                                u336:ScaleTo(0.8);
                                local u337 = u301._maid:give(Instance.new("NumberValue"));
                                u337.Value = 0.1;
                                task.delay(15, function() -- Line: 2498
                                    -- upvalues: u337 (copy)
                                    if u337 and u337.Parent then
                                        u337:Destroy("");
                                    end;
                                end);
                                u301._maid:giveTask(u337.Changed:Connect(function() -- Line: 2758
                                    -- upvalues: u336 (copy), u337 (copy)
                                    u336:ScaleTo(u337.Value);
                                end));
                                u300:Create(u337, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                    Value = 0.8
                                }):Play();
                                local Object = ObjectService.CreateEffect("Model", u336, u335.Object:GetPivot(), workspace.Thrown).Object;
                                game.Debris:AddItem(Object, 10);
                                local v338 = Object["3"];
                                Tweening.TweenProperty(v338, 0.75, "Quad", "Out", {
                                    Size = v338.Size * 1.5
                                }):Play();
                                Tweening.TweenProperty(v338, 0.75, "Sine", "Out", {
                                    Transparency = 1
                                }):Play();
                                Tweening.TweenProperty(v338, 1, "Cubic", "Out", {
                                    CFrame = v338.CFrame * CFrame.Angles(0, 3.141592653589793, 0)
                                }):Play();
                                local Circle2 = Object.Circle2;
                                Tweening.TweenProperty(Circle2, 1.5, "Sine", "Out", {
                                    Transparency = 1
                                }):Play();
                                Tweening.TweenProperty(Circle2, 0.6666666666666666, "Quad", "Out", {
                                    Size = Circle2.Size + Vector3.new(40, 0, 40)
                                }):Play();
                                Tweening.TweenProperty(Circle2, 2, "Quad", "Out", {
                                    Position = Circle2.Position + Vector3.new(0, 80, 0)
                                }):Play();
                                task.delay(0.5, function() -- Line: 2778
                                    -- upvalues: Tweening (ref), Circle2 (copy)
                                    Tweening.TweenProperty(Circle2, 1.3333333333333333, "Quad", "In", {
                                        Size = Vector3.new(0, Circle2.Size.Y, 0)
                                    }):Play();
                                end);
                                local TJSphere3 = Object.TJSphere3;
                                Tweening.TweenProperty(TJSphere3.Mesh, 1.35, "Quad", "Out", {
                                    Scale = Vector3.new(-4.1677203, -3.77676, -4.1677203)
                                }):Play();
                                Tweening.TweenProperty(TJSphere3, 1.35, "Quad", "Out", {
                                    CFrame = Object:GetPivot() * CFrame.Angles(0, 3.141592653589793, 0)
                                }):Play();
                                local u339 = u304;
                                local Decal = TJSphere3.Decal;
                                local u340 = 0.06666666666666667;
                                task.spawn(function() -- Line: 2640
                                    -- upvalues: u339 (copy), Decal (copy), u340 (copy)
                                    for i = 1, #u339 - 1 do
                                        Decal.Texture = u339[i];
                                        task.wait(u340);
                                        local _ = i;
                                    end;
                                end);
                                local WindFlip1 = Object.WindFlip1;
                                Tweening.TweenProperty(WindFlip1.Mesh, 1.35, "Quad", "Out", {
                                    Scale = WindFlip1.Mesh.Scale * 1.5
                                }):Play();
                                Tweening.TweenProperty(WindFlip1, 1, "Cubic", "Out", {
                                    CFrame = WindFlip1.CFrame * CFrame.Angles(0, 3.141592653589793, 0)
                                }):Play();
                                local u341 = u304;
                                local Decal2 = WindFlip1.Decal;
                                local u342 = 0.045454545454545456;
                                task.spawn(function() -- Line: 2640
                                    -- upvalues: u341 (copy), Decal2 (copy), u342 (copy)
                                    for i = 1, #u341 - 1 do
                                        Decal2.Texture = u341[i];
                                        task.wait(u342);
                                        local _ = i;
                                    end;
                                end);
                                local mesh = Object.mesh;
                                mesh.Size = mesh.Size * 0.5;
                                Tweening.TweenProperty(mesh, 3.25, "Cubic", "Out", {
                                    Size = Vector3.new(mesh.Size.X * 1.25 * 2.5, 11.984, mesh.Size.Z * 1.25 * 2.5),
                                    Position = mesh.Position + Vector3.new(0, 36, 0)
                                }):Play();
                                Tweening.TweenProperty(mesh, 3.25, "Sine", "Out", {
                                    Transparency = 1
                                }):Play();
                                local mesh2 = Object.mesh2;
                                mesh2.Size = mesh2.Size * 0.5;
                                Tweening.TweenProperty(mesh2, 3.25, "Cubic", "Out", {
                                    Size = Vector3.new(mesh2.Size.X * 1.25 * 2.5, 17.383, mesh2.Size.Z * 1.25 * 2.5),
                                    Position = mesh2.Position + Vector3.new(0, 36, 0)
                                }):Play();
                                Tweening.TweenProperty(mesh2, 3.25, "Sine", "Out", {
                                    Transparency = 1
                                }):Play();
                                playtextures2(u305, Object.WindShockwave.Decal, 1);
                            end;

                            local function Version3() -- Line: 2813
                                -- upvalues: u332 (ref), u301 (ref), TakeOffFX (ref), EFP (ref), Utility (copy)
                                u332 = u332 * CFrame.new(0, -45, 0) * CFrame.Angles(0, 0, 0);
                                local u343 = u301._maid:give(TakeOffFX.v3:Clone());
                                task.delay(15, function() -- Line: 2498
                                    -- upvalues: u343 (copy)
                                    if u343 and u343.Parent then
                                        u343:Destroy("");
                                    end;
                                end);
                                u343:ScaleTo(3);
                                u343.Parent = EFP;
                                u343:PivotTo(u332);
                                local DustFX = u343.DustFX;
                                DustFX.Parent = EFP;
                                Utility.Debris(DustFX, 5);
                                local Ring = u343.Ring;
                                Ring.Parent = EFP;
                                Utility.Debris(Ring, 0.25);
                                Utility.vfxTween(Ring, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
                                local Ring2 = u343.Ring2;
                                Ring2.Parent = EFP;
                                Utility.Debris(Ring2, 0.25);
                                Utility.vfxTween(Ring2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                                local Sphere = u343.Sphere;
                                Sphere.Parent = EFP;
                                Utility.Debris(Sphere, 1.4);
                                Utility.Tween(Sphere, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    Size = Vector3.new(35, 35, 35),
                                    Transparency = 1
                                });
                                local ExplosionFX = u343.ExplosionFX;
                                ExplosionFX.Parent = EFP;
                                Utility.Debris(ExplosionFX, 3);
                                Utility.vfxTween(ExplosionFX.Wind1, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                                Utility.vfxTween(ExplosionFX.Wind2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                                Utility.vfxTween(ExplosionFX.Shockwave1, TweenInfo.new(1.4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out));
                                Utility.vfxTween(ExplosionFX.Shockwave2, TweenInfo.new(1.7, Enum.EasingStyle.Quart, Enum.EasingDirection.Out));
                                Utility.vfxTween(ExplosionFX.Shockwave3, TweenInfo.new(1.8, Enum.EasingStyle.Quart, Enum.EasingDirection.Out));
                            end;

                            local u344 = TakeOffFX2.Cool:Clone();
                            task.delay(15, function() -- Line: 2498
                                -- upvalues: u344 (copy)
                                if u344 and u344.Parent then
                                    u344:Destroy("");
                                end;
                            end);
                            u344:ScaleTo(0.5);
                            PlayMesh({
                                EndT = 1,
                                Model = u344,
                                Anchor = PrimaryPart.CFrame * CFrame.new(4, 42.5, -25) * CFrame.Angles(0, 1.5707963267948966, 0),
                                Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                            });

                            if not u299 then
                                Version3();
                            end;

                            local u345 = QuickFX({
                                FX = TakeOffFX.Test,
                                Maid = u301._maid,
                                Anchor = u332
                            });
                            task.delay(15, function() -- Line: 2498
                                -- upvalues: u345 (copy)
                                if u345 and u345.Parent then
                                    u345:Destroy("");
                                end;
                            end);
                            LifeScale({
                                Scale = 0.75,
                                FX = u345
                            });
                            RaiseZIndex({
                                Count = 15,
                                FX = u345
                            });
                            PlayAttachment(u345);
                            Version1();
                            local v346, v347 = ray({
                                dir = Vector3.new(0, -300, 0),
                                orig = u332.Position
                            });

                            if v346 then
                                if Char == game.Players.LocalPlayer.Character then
                                    shared.repfire({
                                        Effect = "Camshake",
                                        Intensity = 7.5,
                                        Last = 2
                                    });
                                end;

                                for i = 1, 5 do
                                    shared.repfire({
                                        Effect = "Ground Crater",
                                        Seed = math.random(1, 2000000000),
                                        start = v347 + Vector3.new(0, 0.3, 0),
                                        ["end"] = Vector3.new(0, -14, 0),
                                        size = i * 2.5,
                                        dontcollide = plr,
                                        sizemult = i / 4 + 0.75,
                                        amount = 9,
                                        nosound = true,
                                        nosmoke = true
                                    });
                                    local _ = i;
                                end;
                            end;
                        end;
                    end;

                    task.delay(7.15, function() -- Line: 2901
                        -- upvalues: FirstEvent (copy)
                        task.spawn(FirstEvent);
                    end);
                end);
                task.delay(1.33, function() -- Line: 2906
                    -- upvalues: TakeOffFX (copy), QuickFX (copy), u301 (copy), PrimaryPart (copy), PlayAttachment (copy), PlayMesh (copy), u300 (copy), Able (copy), dtwait (copy)
                    (function() -- Line: 2907, Name: FirstEvent
                        -- upvalues: TakeOffFX (ref), QuickFX (ref), u301 (ref), PrimaryPart (ref), PlayAttachment (ref), PlayMesh (ref), u300 (ref), Able (ref), dtwait (ref)
                        local Jump = TakeOffFX.Jump;
                        local u348 = QuickFX({
                            FX = Jump,
                            Maid = u301._maid,
                            Anchor = PrimaryPart.CFrame * Jump:GetAttribute("Offset")
                        });
                        PlayAttachment(u348);
                        task.delay(15, function() -- Line: 2498
                            -- upvalues: u348 (copy)
                            if u348 and u348.Parent then
                                u348:Destroy("");
                            end;
                        end);
                        local u349 = TakeOffFX.UpMesh:Clone();
                        task.delay(15, function() -- Line: 2498
                            -- upvalues: u349 (copy)
                            if u349 and u349.Parent then
                                u349:Destroy("");
                            end;
                        end);
                        PlayMesh({
                            EndT = 1,
                            Model = u349,
                            Anchor = PrimaryPart.CFrame * CFrame.Angles(0, 0, 1.5707963267948966)
                        });
                        local u350 = TakeOffFX.UpMesh:Clone();
                        task.delay(15, function() -- Line: 2498
                            -- upvalues: u350 (copy)
                            if u350 and u350.Parent then
                                u350:Destroy("");
                            end;
                        end);
                        PlayMesh({
                            EndT = 1,
                            Model = u350,
                            Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine),
                            Anchor = PrimaryPart.CFrame * CFrame.Angles(0, 0, -1.5707963267948966)
                        });
                        local u351 = TakeOffFX.UpMesh:Clone();
                        PlayMesh({
                            EndT = 1,
                            Model = u351,
                            Info = TweenInfo.new(0.6, Enum.EasingStyle.Sine),
                            Anchor = PrimaryPart.CFrame * CFrame.Angles(0, 0, -1.5707963267948966)
                        });
                        task.delay(15, function() -- Line: 2498
                            -- upvalues: u351 (copy)
                            if u351 and u351.Parent then
                                u351:Destroy("");
                            end;
                        end);
                        local u352 = QuickFX({
                            FX = TakeOffFX.Line,
                            Maid = u301._maid,
                            Anchor = PrimaryPart.CFrame
                        });
                        task.delay(15, function() -- Line: 2498
                            -- upvalues: u352 (copy)
                            if u352 and u352.Parent then
                                u352:Destroy("");
                            end;
                        end);
                        u300:Create(u352, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                            CFrame = u352.CFrame * CFrame.new(0, 61, 0)
                        }):Play();
                        Able({
                            On = true,
                            FX = u352
                        });
                        dtwait(0.7);
                        Able({
                            On = false,
                            FX = u352
                        });
                    end)();
                end);
                task.delay(3.5094978333, function() -- Line: 2936
                    -- upvalues: PrimaryPart (copy), TakeOffFX (copy), PlayMesh (copy), Char (copy), dtwait (copy), QuickWeld (copy), u301 (copy), Able (copy)
                    task.spawn(function() -- Line: 2937, Name: FlyingEvent
                        -- upvalues: PrimaryPart (ref), TakeOffFX (ref), PlayMesh (ref), Char (ref), dtwait (ref), QuickWeld (ref), u301 (ref), Able (ref)
                        local v353, v354, v355 = PrimaryPart.CFrame:ToOrientation();
                        local u356 = TakeOffFX.Wind1:Clone();
                        u356:ScaleTo(2);
                        PlayMesh({
                            EndT = 1,
                            Model = u356,
                            Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine),
                            Anchor = CFrame.new(Char.Torso.Position) * CFrame.Angles(v353, v354, v355) * CFrame.new(0, 0, -5) * CFrame.Angles(1.5707963267948966, 0, 0)
                        });
                        task.delay(15, function() -- Line: 2498
                            -- upvalues: u356 (copy)
                            if u356 and u356.Parent then
                                u356:Destroy("");
                            end;
                        end);
                        local u357 = TakeOffFX.Ring2:Clone();
                        u357:ScaleTo(2);
                        PlayMesh({
                            EndT = 1,
                            Model = u357,
                            Info = TweenInfo.new(0.4, Enum.EasingStyle.Sine),
                            Anchor = CFrame.new(Char.Torso.Position) * CFrame.Angles(v353, v354, v355) * CFrame.new(0, 0, -5) * CFrame.Angles(1.5707963267948966, 0, 0)
                        });
                        task.delay(15, function() -- Line: 2498
                            -- upvalues: u357 (copy)
                            if u357 and u357.Parent then
                                u357:Destroy("");
                            end;
                        end);
                        local u358 = TakeOffFX.Flying1:Clone();
                        task.delay(15, function() -- Line: 2498
                            -- upvalues: u358 (copy)
                            if u358 and u358.Parent then
                                u358:Destroy("");
                            end;
                        end);
                        u358:ScaleTo(5);
                        PlayMesh({
                            EndT = 1,
                            Model = u358,
                            Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine),
                            Anchor = CFrame.new(Char.Torso.Position) * CFrame.Angles(v353, v354, v355) * CFrame.new(0, 0, -5) * CFrame.Angles(0, -1.5707963267948966, 0)
                        });
                        task.spawn(function() -- Line: 2954
                            -- upvalues: TakeOffFX (ref), PlayMesh (ref), Char (ref), dtwait (ref)
                            local v359 = tick();

                            while tick() - v359 < 2 do
                                local v360 = TakeOffFX.Flying1:Clone();
                                game.Debris:AddItem(v360, 0.75);
                                local v361 = {
                                    EndT = 1,
                                    Model = v360,
                                    Info = TweenInfo.new(0.6, Enum.EasingStyle.Sine)
                                };
                                local v362 = Char.Torso.CFrame * CFrame.Angles(0, 0, -1.5707963267948966);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                v361.Anchor = v362 * CFrame_Angles(math.rad(math_random_ret), 0, 0);
                                PlayMesh(v361);
                                local v363 = TakeOffFX.Flying2:Clone();
                                game.Debris:AddItem(v363, 0.25);
                                local v364 = {
                                    EndT = 1,
                                    Model = v363,
                                    Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                                };
                                local v365 = Char.Torso.CFrame * CFrame.Angles(0, 0, 0);
                                local CFrame_Angles2 = CFrame.Angles;
                                local math_random_ret2 = math.random(0, 360);
                                v364.Anchor = v365 * CFrame_Angles2(0, math.rad(math_random_ret2), 0);
                                PlayMesh(v364);
                                local v366 = TakeOffFX.Flying3:Clone();
                                local v367 = {
                                    EndT = 1,
                                    Model = v366,
                                    Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                                };
                                local v368 = Char.Torso.CFrame * CFrame.Angles(0, 0, 3.141592653589793);
                                local CFrame_Angles3 = CFrame.Angles;
                                local math_random_ret3 = math.random(0, 360);
                                v367.Anchor = v368 * CFrame_Angles3(0, math.rad(math_random_ret3), 0);
                                PlayMesh(v367);
                                game.Debris:AddItem(v366, 0.25);
                                dtwait(0.1);
                            end;
                        end);
                        local v369 = QuickWeld({
                            FX = TakeOffFX.Air,
                            Maid = u301._maid,
                            P = Char.Torso,
                            C0 = CFrame.Angles(1.5707963267948966, 0, 0)
                        });
                        Able({
                            On = true,
                            FX = v369
                        });
                        game.Debris:AddItem(v369, 5);
                        dtwait(2);
                        Able({
                            On = false,
                            FX = v369
                        });
                    end);
                end);

                local function BlastEvent() -- Line: 2993
                    -- upvalues: ray (ref), PrimaryPart (copy), QuickFX (copy), TakeOffFX (copy), u301 (copy), PlayAttachment (copy), dtwait (copy), PlayMesh (copy)
                    local _, v370 = ray({
                        dir = Vector3.new(0, -100, 0),
                        orig = PrimaryPart.Position
                    });

                    if not v370 then
                        return;
                    end;

                    local CFrame_new_ret = CFrame.new(v370 + Vector3.new(0, 0.03, 0));
                    local u371 = QuickFX({
                        FX = TakeOffFX.Blast,
                        Maid = u301._maid,
                        Anchor = CFrame_new_ret
                    });
                    PlayAttachment(u371);
                    task.delay(15, function() -- Line: 2498
                        -- upvalues: u371 (copy)
                        if u371 and u371.Parent then
                            u371:Destroy("");
                        end;
                    end);
                    shared.sfx({
                        SoundId = "rbxassetid://99719026501629",
                        Volume = 2,
                        CFrame = CFrame_new_ret
                    }):Play();
                    dtwait(0.1);
                    local u372 = TakeOffFX.Uhm:Clone();
                    task.delay(15, function() -- Line: 2498
                        -- upvalues: u372 (copy)
                        if u372 and u372.Parent then
                            u372:Destroy("");
                        end;
                    end);
                    u372:ScaleTo(1.5);
                    PlayMesh({
                        EndT = 1,
                        T = 1,
                        Model = u372,
                        Info = TweenInfo.new(3, Enum.EasingStyle.Exponential),
                        Anchor = CFrame_new_ret * CFrame.new(0, 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0)
                    });
                    local u373 = TakeOffFX.Last3:Clone();
                    task.delay(15, function() -- Line: 2498
                        -- upvalues: u373 (copy)
                        if u373 and u373.Parent then
                            u373:Destroy("");
                        end;
                    end);
                    u373:ScaleTo(1.5);
                    PlayMesh({
                        EndT = 1,
                        T = 0.6,
                        Model = u373,
                        Info = TweenInfo.new(0.4, Enum.EasingStyle.Sine),
                        Anchor = CFrame_new_ret * CFrame.new(0, 0, 0) * CFrame.Angles(3.141592653589793, -1.5707963267948966, 0)
                    });
                    local u374 = TakeOffFX.Pulse:Clone();
                    task.delay(15, function() -- Line: 2498
                        -- upvalues: u374 (copy)
                        if u374 and u374.Parent then
                            u374:Destroy("");
                        end;
                    end);
                    u374:ScaleTo(0.5);
                    PlayMesh({
                        EndT = 1,
                        Model = u374,
                        Info = TweenInfo.new(0.4, Enum.EasingStyle.Sine),
                        Anchor = CFrame_new_ret * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -1.5707963267948966)
                    });
                end;

                local function FlyingEvent() -- Line: 3025
                    -- upvalues: Char (copy), u301 (copy), TakeOffFX (copy), EFP (copy), Mech (ref), Able (copy)
                    local RootPart = Char:WaitForChild("Mech"):WaitForChild("RootPart", 1);

                    if not RootPart then
                        return;
                    end;

                    local u375 = {};

                    for _, v in pairs({
                        ["LowerArm.R"] = RootPart.MasterBone.Root.UpperTorso["UpperArm.R"]["LowerArm.R"],
                        ["LowerArm.L"] = RootPart.MasterBone.Root.UpperTorso["UpperArm.L"]["LowerArm.L"],
                        Waist = RootPart.MasterBone.Root.Waist,
                        ["LowerLeg.R"] = RootPart.MasterBone.Root.Waist["UpperLeg.R"]["LowerLeg.R"],
                        ["LowerLeg.L"] = RootPart.MasterBone.Root.Waist["UpperLeg.L"]["LowerLeg.L"],
                        ["Jetpack.Propulsive.Holder.Bottom"] = RootPart.MasterBone.Root.UpperTorso["Jetpack.Main"]["Jetpack.Propulsive.Holder.Bottom"],
                        ["Back.Waist"] = RootPart.MasterBone.Root.Waist["Back.Waist"]
                    }) do
                        local v376 = u301._maid:give(TakeOffFX.Booster:Clone());
                        game.Debris:AddItem(v376, 10);
                        v376.Parent = EFP;
                        u375[v376] = v;
                    end;

                    Mech = Char:WaitForChild("Mech", 2);

                    if not Mech then
                        return;
                    end;

                    task.spawn(function() -- Line: 3055
                        -- upvalues: u375 (copy), Mech (ref), RootPart (copy), Able (ref)
                        local v377 = tick();

                        while tick() - v377 < 9 do
                            for i, v in pairs(u375) do
                                i.CFrame = CFrame.new(v.WorldCFrame.Position, Mech.RootPart.Position) * CFrame.Angles(-1.5707963267948966, 0, 0);

                                if (i.Position - RootPart.Position).Magnitude <= 70 then
                                    u375[i] = nil;
                                    Able({
                                        On = false,
                                        FX = i
                                    });
                                end;
                            end;

                            game:GetService("RunService").RenderStepped:Wait();
                        end;

                        for i, _ in pairs(u375) do
                            Able({
                                On = false,
                                FX = i
                            });
                        end;
                    end);
                end;

                task.delay(0.45, function() -- Line: 3078
                    -- upvalues: FlyingEvent (copy)
                    task.spawn(FlyingEvent);
                end);
                task.delay(1.5, function() -- Line: 3082
                    -- upvalues: BlastEvent (copy)
                    task.spawn(BlastEvent);
                end);

                return CONTINUE;
            end,

            DCNew = function(p378, p379, p380, p381) -- Line: 3090, Name: DCNew
                -- upvalues: ts (copy), Lib (copy), smartEmit (copy), CONTINUE (copy)
                local Char = p378.Char;
                local Hit = p378.Hit;
                local Character = game.Players.LocalPlayer.Character;
                local PrimaryPart = Char.PrimaryPart;
                local v382 = Char == Character and true or Hit == Character;

                if v382 then
                    shared.CutsceneEvent({
                        Char = Char,
                        From = PrimaryPart,
                        SpecificRig = game.ReplicatedStorage.Emotes.VFX.Cutscenes.DC
                    });
                end;

                local u383 = {};

                local function _(p384, p385) -- Line: 3111
                    -- upvalues: u383 (copy), Char (copy), ts (ref)
                    if p385 == 1 then
                        for _, descendant in pairs(Char:GetDescendants()) do
                            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                if not u383[descendant] then
                                    u383[descendant] = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                end;

                                ts:Create(descendant, TweenInfo.new(p384, Enum.EasingStyle.Linear), {
                                    Transparency = p385
                                }):Play();
                            end;
                        end;

                        return;
                    end;

                    for i, v in pairs(u383) do
                        i.Transparency = v;
                    end;
                end;

                local NewDC = game.ReplicatedStorage.Resources.NewDC;
                local vfx = NewDC.vfx;
                local meshes = NewDC.meshes;
                local library = require(game.ReplicatedStorage.library);
                local workspace_Thrown = workspace.Thrown;
                local u386 = ts;
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local _ = library.PlayTween;
                local _ = library.CamShake;
                local _ = library.PlayFlipBook;
                local dtwait = library.dtwait;
                local _ = library.EFP;
                local _ = library.PlayMesh;
                local _ = library.Impact;
                local _ = library.GlassLight;
                local _ = library.RaiseZIndex;
                local Able = library.Able;
                local _ = library.LifeScale;
                local _ = library.QuickFX;
                local _ = library.QuickWeld;
                local _ = library.Yield;
                local _ = library.ProcessPart;
                local _ = library.WeldObject;
                local _ = library.Bezier;
                require(game.ReplicatedStorage.MeshFlipbooks);
                local u387 = setmetatable({}, Skill);
                u387._maid = Maid.new();
                local v388 = {};
                local v389 = {};
                local v390 = {};
                local u391 = {};
                local v392 = {};
                local v393 = {};
                local u394 = {};

                if v382 then
                    spawn(function() -- Line: 3188
                        -- upvalues: NewDC (copy), Char (copy)
                        if not workspace:GetAttribute("ezdc") then
                            workspace:SetAttribute("ezdc", true);
                            local v395 = {};

                            for _, descendant in pairs(NewDC.meshes:GetDescendants()) do
                                if descendant:IsA("Decal") then
                                    table.insert(v395, descendant.Texture);
                                end;
                            end;

                            local Part = Instance.new("Part");
                            Part.Name = "DecalPart";
                            Part.Anchored = true;
                            Part.Transparency = 0.5;
                            Part.CanCollide = false;
                            Part.CanQuery = false;
                            Part.CanTouch = false;
                            Part.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, -10, 0);
                            Part.Parent = Char;
                            game.Debris:AddItem(Part, 15);

                            for _, v in pairs(v395) do
                                local Decal = Instance.new("Decal");
                                Decal.Parent = Part;
                                Decal.Texture = v;
                                task.wait(0.0065);
                            end;
                        end;
                    end);
                end;

                for _, descendant in pairs(Char:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or (descendant:IsA("PointLight") or descendant:IsA("Beam"))) then
                        v393[descendant] = descendant.Enabled;
                    end;
                end;

                for _, child in pairs(NewDC.ParentMeVictim:GetChildren()) do
                    local v396 = Char[tostring(child)];

                    for _, child2 in pairs(child:GetChildren()) do
                        local v397 = child2:Clone();
                        v397.Parent = v396;
                        table.insert(u394, v397);

                        if not child2.Name:find("eye") then
                            table.insert(v392, v397);

                            if #v397:GetChildren() > 0 then
                                for _, child3 in pairs(v397:GetChildren()) do
                                    v390[child3] = {
                                        Attachment0 = tostring(child3.Attachment0),
                                        Attachment1 = tostring(child3.Attachment1)
                                    };
                                end;
                            end;
                        end;
                    end;
                end;

                for _, child in pairs(NewDC.ParentMe:GetChildren()) do
                    local v398 = Char[tostring(child)];

                    for _, child2 in pairs(child:GetChildren()) do
                        local v399 = child2:Clone();
                        v399.Parent = v398;

                        if v399:IsA("Attachment") and v399.Name:find("hand trail") then
                            table.insert(v388, v399);

                            if #v399:GetChildren() > 0 then
                                for _, child3 in pairs(v399:GetChildren()) do
                                    v389[child3] = {
                                        Attachment0 = tostring(child3.Attachment0),
                                        Attachment1 = tostring(child3.Attachment1)
                                    };
                                end;
                            end;
                        end;
                    end;
                end;

                for i, v in pairs(v390) do
                    i.Attachment0 = v392[v.Attachment0];
                    i.Attachment1 = v392[v.Attachment1];
                end;

                for i, v in pairs(v389) do
                    i.Attachment0 = v388[v.Attachment0];
                    i.Attachment1 = v388[v.Attachment1];
                end;

                for _, descendant in pairs(Char:GetDescendants()) do
                    if (descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or (descendant:IsA("PointLight") or descendant:IsA("Beam")))) and v393[descendant] == nil then
                        table.insert(u391, descendant);
                    end;
                end;

                local thingable = Lib.thingable;

                local function _(u400, u401, u402) -- Line: 3296
                    -- upvalues: u386 (copy)
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u400 (copy), u386 (ref), u401 (copy), u402 (copy)
                        if u400:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u400, u401, {
                                CFrame = u402.cframe
                            }):Play();
                            u386:Create(u400:FindFirstChildWhichIsA("SpecialMesh"), u401, {
                                Scale = u402.scale
                            }):Play();
                        else
                            u386:Create(u400, u401, {
                                CFrame = u402.cframe,
                                Size = u402.size,
                                Transparency = u402.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u400:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, u401, {
                                    Transparency = u402.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                end;

                local function _(p403) -- Line: 3314
                    local twtype = p403.twtype;
                    local childtype = p403.childtype;
                    local newvalues = p403.newvalues;
                    local amount = p403.amount;
                    local particle = p403.particle;
                    local name = p403.name;
                    task.spawn(function() -- Line: 3325
                        -- upvalues: particle (copy), name (copy), childtype (copy), amount (copy), twtype (copy), newvalues (copy)
                        for _, child in pairs(particle:GetChildren()) do
                            if name then
                                if child:IsA(childtype) and child.name == name then
                                    local u404 = {};
                                    local u405 = {};
                                    task.spawn(function() -- Line: 3332
                                        -- upvalues: amount (ref), child (copy), twtype (ref), u404 (copy), newvalues (ref), u405 (copy)
                                        for i = 1, amount do
                                            local _ = i;

                                            for _, v in pairs(child[twtype].Keypoints) do
                                                table.insert(u404, v);
                                            end;

                                            for _, v in pairs(u404) do
                                                local NumberSequenceKeypoint_new_ret = NumberSequenceKeypoint.new(v.Time + newvalues[1], v.Value + newvalues[2], v.Envelope + newvalues[3]);
                                                table.insert(u405, NumberSequenceKeypoint_new_ret);
                                            end;

                                            child[twtype] = NumberSequence.new(u405);
                                            table.clear(u405);
                                            table.clear(u404);
                                            task.wait();
                                        end;
                                    end);
                                end;
                            elseif child:IsA(childtype) then
                                local u406 = {};
                                local u407 = {};
                                task.spawn(function() -- Line: 3356
                                    -- upvalues: amount (ref), child (copy), twtype (ref), u406 (copy), newvalues (ref), u407 (copy)
                                    for i = 1, amount do
                                        local _ = i;

                                        for _, v in pairs(child[twtype].Keypoints) do
                                            table.insert(u406, v);
                                        end;

                                        for _, v in pairs(u406) do
                                            local NumberSequenceKeypoint_new_ret = NumberSequenceKeypoint.new(v.Time + newvalues[1], v.Value + newvalues[2], v.Envelope + newvalues[3]);
                                            table.insert(u407, NumberSequenceKeypoint_new_ret);
                                        end;

                                        child[twtype] = NumberSequence.new(u407);
                                        table.clear(u407);
                                        table.clear(u406);
                                        task.wait();
                                    end;
                                end);
                            end;
                        end;
                    end);
                end;

                local function u411(p408) -- Line: 3383
                    -- upvalues: workspace_Thrown (copy), u387 (copy)
                    local v409 = p408.mesh:Clone();
                    v409.Parent = workspace_Thrown;
                    u387._maid:give(v409);
                    v409.CFrame = p408.cframe;

                    if v409:FindFirstChildWhichIsA("SpecialMesh") and p408.scale then
                        v409:FindFirstChildWhichIsA("SpecialMesh").Scale = p408.scale;
                    elseif p408.size then
                        v409.Size = p408.size;
                    end;

                    local v410 = nil;

                    for _, child in pairs(v409:GetChildren()) do
                        if child:IsA("Decal") then
                            child.Transparency = p408.transparency;
                            v410 = true;
                        end;
                    end;

                    if not v410 then
                        v409.Transparency = p408.transparency;
                    end;

                    return v409;
                end;

                task.spawn(function() -- Line: 3412, Name: FirstEvent
                    -- upvalues: Char (copy), u411 (copy), meshes (copy), u386 (copy), dtwait (copy), vfx (copy), workspace_Thrown (copy), u387 (copy), thingable (copy), Hit (copy), u391 (copy), Able (copy), u394 (copy), smartEmit (ref), PlayAttachment (copy), NewDC (copy)
                    task.spawn(function() -- Line: 3413
                        -- upvalues: Char (ref), u411 (ref), meshes (ref), u386 (ref)
                        Char["Right Arm"]["arm smoke 1"]["arm smoke"].Enabled = true;
                        Char.Head.eye.ParticleEmitter.Enabled = true;
                        Char.Head.eye1.ParticleEmitter.Enabled = true;
                        local u412 = u411({
                            transparency = 1,
                            size = Vector3.new(14.05, 12.56, 0),
                            mesh = meshes["first wind mesh"],
                            cframe = Char.PrimaryPart.CFrame * CFrame.new(-9, 0, -3) * CFrame.Angles(0, -2.059488517353309, 0)
                        });
                        local TweenInfo_new_ret = TweenInfo.new(0.7, Enum.EasingStyle.Sine);
                        local u413 = {
                            transparency1 = 0.9,
                            size = Vector3.new(14.05, 12.56, 21.701),
                            cframe = Char.PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -2.792526803190927)
                        };
                        task.spawn(function() -- Line: 3297
                            -- upvalues: u412 (copy), u386 (ref), TweenInfo_new_ret (copy), u413 (copy)
                            if u412:FindFirstChildWhichIsA("SpecialMesh") then
                                u386:Create(u412, TweenInfo_new_ret, {
                                    CFrame = u413.cframe
                                }):Play();
                                u386:Create(u412:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                                    Scale = u413.scale
                                }):Play();
                            else
                                u386:Create(u412, TweenInfo_new_ret, {
                                    CFrame = u413.cframe,
                                    Size = u413.size,
                                    Transparency = u413.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u412:GetChildren()) do
                                if child:IsA("Decal") then
                                    u386:Create(child, TweenInfo_new_ret, {
                                        Transparency = u413.transparency2
                                    }):Play();
                                end;
                            end;
                        end);
                        task.delay(0.4, function() -- Line: 3420
                            -- upvalues: u412 (copy), Char (ref), u386 (ref)
                            local u414 = u412;
                            local TweenInfo_new_ret2 = TweenInfo.new(0.2, Enum.EasingStyle.Sine);
                            local u415 = {
                                transparency1 = 1,
                                size = Vector3.new(14.05, 12.56, 21.701),
                                cframe = Char.PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -2.792526803190927)
                            };
                            task.spawn(function() -- Line: 3297
                                -- upvalues: u414 (copy), u386 (ref), TweenInfo_new_ret2 (copy), u415 (copy)
                                if u414:FindFirstChildWhichIsA("SpecialMesh") then
                                    u386:Create(u414, TweenInfo_new_ret2, {
                                        CFrame = u415.cframe
                                    }):Play();
                                    u386:Create(u414:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                                        Scale = u415.scale
                                    }):Play();
                                else
                                    u386:Create(u414, TweenInfo_new_ret2, {
                                        CFrame = u415.cframe,
                                        Size = u415.size,
                                        Transparency = u415.transparency1
                                    }):Play();
                                end;

                                for _, child in pairs(u414:GetChildren()) do
                                    if child:IsA("Decal") then
                                        u386:Create(child, TweenInfo_new_ret2, {
                                            Transparency = u415.transparency2
                                        }):Play();
                                    end;
                                end;
                            end);
                        end);
                    end);
                    dtwait(0.83);
                    local u416 = vfx["wind beams air"]:Clone();
                    u416.Parent = workspace_Thrown;
                    u416.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, 4, -7.7) * CFrame.Angles(0.6118251692866122, 0, 0);
                    u387._maid:give(u416);
                    thingable(u416, true, "Beam");
                    u386:Create(u416, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                        CFrame = u416.CFrame * CFrame.new(4, -1.5, -49) * CFrame.Angles(0.24434609527920614, 0, 3.141592653589793)
                    }):Play();
                    task.delay(0.26, function() -- Line: 3435
                        -- upvalues: u386 (ref), u416 (copy)
                        u386:Create(u416, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            CFrame = u416.CFrame * CFrame.new(8, 0, -50) * CFrame.Angles(0.24434609527920614, 0, 3.141592653589793)
                        }):Play();
                    end);
                    local u417 = 255;
                    task.spawn(function() -- Line: 3441
                        -- upvalues: u417 (ref), u416 (copy), thingable (ref), dtwait (ref)
                        for i = 1, 75 do
                            u417 = u417 - 2.8;

                            for _, descendant in pairs(u416:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(u417, u417, u417)), ColorSequenceKeypoint.new(1, Color3.fromRGB(u417, u417, u417)) });
                                end;
                            end;

                            if i == 75 then
                                thingable(u416, false, "Beam");
                            end;

                            dtwait(0.01);
                        end;
                    end);
                    local u418 = u411({
                        transparency = 0,
                        size = Vector3.new(40, 0.001, 40),
                        mesh = meshes["first punch impact"],
                        cframe = Char.PrimaryPart.CFrame * CFrame.new(0, 2, -10) * CFrame.Angles(-0.767944870877505, -0.10471975511965978, 0.15707963267948966)
                    });
                    local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Sine);
                    local u419 = {
                        transparency1 = 1,
                        size = Vector3.new(0, 50, 0),
                        cframe = u418.CFrame * CFrame.new(0, 25, 0)
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u418 (copy), u386 (ref), TweenInfo_new_ret (copy), u419 (copy)
                        if u418:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u418, TweenInfo_new_ret, {
                                CFrame = u419.cframe
                            }):Play();
                            u386:Create(u418:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret, {
                                Scale = u419.scale
                            }):Play();
                        else
                            u386:Create(u418, TweenInfo_new_ret, {
                                CFrame = u419.cframe,
                                Size = u419.size,
                                Transparency = u419.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u418:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret, {
                                    Transparency = u419.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    local u420 = u411({
                        transparency = 1,
                        size = Vector3.new(64.091, 47.558, 0),
                        mesh = meshes["first punch mesh 1"],
                        cframe = Hit.Torso.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0.12217304763960307, 0.0859400123682008, -3.071011538639142)
                    });
                    local TweenInfo_new_ret2 = TweenInfo.new(1, Enum.EasingStyle.Linear);
                    local u421 = {
                        size = Vector3.new(55.074, 44.886, 155.732)
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u420 (copy), u386 (ref), TweenInfo_new_ret2 (copy), u421 (copy)
                        if u420:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u420, TweenInfo_new_ret2, {
                                CFrame = u421.cframe
                            }):Play();
                            u386:Create(u420:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret2, {
                                Scale = u421.scale
                            }):Play();
                        else
                            u386:Create(u420, TweenInfo_new_ret2, {
                                CFrame = u421.cframe,
                                Size = u421.size,
                                Transparency = u421.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u420:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret2, {
                                    Transparency = u421.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    local TweenInfo_new_ret3 = TweenInfo.new(0.2, Enum.EasingStyle.Linear);
                    local u422 = {
                        transparency1 = 0.95
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u420 (copy), u386 (ref), TweenInfo_new_ret3 (copy), u422 (copy)
                        if u420:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u420, TweenInfo_new_ret3, {
                                CFrame = u422.cframe
                            }):Play();
                            u386:Create(u420:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret3, {
                                Scale = u422.scale
                            }):Play();
                        else
                            u386:Create(u420, TweenInfo_new_ret3, {
                                CFrame = u422.cframe,
                                Size = u422.size,
                                Transparency = u422.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u420:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret3, {
                                    Transparency = u422.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    task.delay(0.1, function() -- Line: 3470
                        -- upvalues: u420 (copy), u386 (ref), dtwait (ref)
                        local u423 = u420;
                        local TweenInfo_new_ret4 = TweenInfo.new(0.2, Enum.EasingStyle.Linear);
                        local u424 = {
                            cframe = u420.CFrame * CFrame.new(5, 0, -45) * CFrame.Angles(0, 0, 3.141592653589793)
                        };
                        task.spawn(function() -- Line: 3297
                            -- upvalues: u423 (copy), u386 (ref), TweenInfo_new_ret4 (copy), u424 (copy)
                            if u423:FindFirstChildWhichIsA("SpecialMesh") then
                                u386:Create(u423, TweenInfo_new_ret4, {
                                    CFrame = u424.cframe
                                }):Play();
                                u386:Create(u423:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                                    Scale = u424.scale
                                }):Play();
                            else
                                u386:Create(u423, TweenInfo_new_ret4, {
                                    CFrame = u424.cframe,
                                    Size = u424.size,
                                    Transparency = u424.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u423:GetChildren()) do
                                if child:IsA("Decal") then
                                    u386:Create(child, TweenInfo_new_ret4, {
                                        Transparency = u424.transparency2
                                    }):Play();
                                end;
                            end;
                        end);
                        dtwait(0.2);
                        local u425 = u420;
                        local TweenInfo_new_ret5 = TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                        local u426 = {
                            cframe = u420.CFrame * CFrame.new(5, 0, -15) * CFrame.Angles(0, 0, 3.141592653589793)
                        };
                        task.spawn(function() -- Line: 3297
                            -- upvalues: u425 (copy), u386 (ref), TweenInfo_new_ret5 (copy), u426 (copy)
                            if u425:FindFirstChildWhichIsA("SpecialMesh") then
                                u386:Create(u425, TweenInfo_new_ret5, {
                                    CFrame = u426.cframe
                                }):Play();
                                u386:Create(u425:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret5, {
                                    Scale = u426.scale
                                }):Play();
                            else
                                u386:Create(u425, TweenInfo_new_ret5, {
                                    CFrame = u426.cframe,
                                    Size = u426.size,
                                    Transparency = u426.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u425:GetChildren()) do
                                if child:IsA("Decal") then
                                    u386:Create(child, TweenInfo_new_ret5, {
                                        Transparency = u426.transparency2
                                    }):Play();
                                end;
                            end;
                        end);
                        local u427 = u420;
                        local TweenInfo_new_ret6 = TweenInfo.new(0.45, Enum.EasingStyle.Sine);
                        local u428 = {
                            transparency1 = 1,
                            size = Vector3.new(64.091, 47.558, 211.734)
                        };
                        task.spawn(function() -- Line: 3297
                            -- upvalues: u427 (copy), u386 (ref), TweenInfo_new_ret6 (copy), u428 (copy)
                            if u427:FindFirstChildWhichIsA("SpecialMesh") then
                                u386:Create(u427, TweenInfo_new_ret6, {
                                    CFrame = u428.cframe
                                }):Play();
                                u386:Create(u427:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret6, {
                                    Scale = u428.scale
                                }):Play();
                            else
                                u386:Create(u427, TweenInfo_new_ret6, {
                                    CFrame = u428.cframe,
                                    Size = u428.size,
                                    Transparency = u428.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u427:GetChildren()) do
                                if child:IsA("Decal") then
                                    u386:Create(child, TweenInfo_new_ret6, {
                                        Transparency = u428.transparency2
                                    }):Play();
                                end;
                            end;
                        end);
                    end);
                    local u429 = u411({
                        transparency = 1,
                        size = Vector3.new(50, 0.001, 50),
                        mesh = meshes["first punch mesh 2"],
                        cframe = Hit.Torso.CFrame * CFrame.new(0, 0, 7) * CFrame.Angles(-1.3337631610815466, 0.0859400123682008, -3.175731293758802)
                    });
                    local TweenInfo_new_ret4 = TweenInfo.new(1, Enum.EasingStyle.Linear);
                    local u430 = {
                        size = Vector3.new(50.49, 150, 50.26)
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u429 (copy), u386 (ref), TweenInfo_new_ret4 (copy), u430 (copy)
                        if u429:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u429, TweenInfo_new_ret4, {
                                CFrame = u430.cframe
                            }):Play();
                            u386:Create(u429:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret4, {
                                Scale = u430.scale
                            }):Play();
                        else
                            u386:Create(u429, TweenInfo_new_ret4, {
                                CFrame = u430.cframe,
                                Size = u430.size,
                                Transparency = u430.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u429:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret4, {
                                    Transparency = u430.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    local TweenInfo_new_ret5 = TweenInfo.new(0.2, Enum.EasingStyle.Linear);
                    local u431 = {
                        transparency1 = 0.5
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u429 (copy), u386 (ref), TweenInfo_new_ret5 (copy), u431 (copy)
                        if u429:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u429, TweenInfo_new_ret5, {
                                CFrame = u431.cframe
                            }):Play();
                            u386:Create(u429:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret5, {
                                Scale = u431.scale
                            }):Play();
                        else
                            u386:Create(u429, TweenInfo_new_ret5, {
                                CFrame = u431.cframe,
                                Size = u431.size,
                                Transparency = u431.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u429:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret5, {
                                    Transparency = u431.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    task.delay(0.1, function() -- Line: 3483
                        -- upvalues: u429 (copy), u386 (ref), dtwait (ref)
                        local u432 = u429;
                        local TweenInfo_new_ret6 = TweenInfo.new(0.2, Enum.EasingStyle.Linear);
                        local u433 = {
                            cframe = u429.CFrame * CFrame.new(3, -30, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                        };
                        task.spawn(function() -- Line: 3297
                            -- upvalues: u432 (copy), u386 (ref), TweenInfo_new_ret6 (copy), u433 (copy)
                            if u432:FindFirstChildWhichIsA("SpecialMesh") then
                                u386:Create(u432, TweenInfo_new_ret6, {
                                    CFrame = u433.cframe
                                }):Play();
                                u386:Create(u432:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret6, {
                                    Scale = u433.scale
                                }):Play();
                            else
                                u386:Create(u432, TweenInfo_new_ret6, {
                                    CFrame = u433.cframe,
                                    Size = u433.size,
                                    Transparency = u433.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u432:GetChildren()) do
                                if child:IsA("Decal") then
                                    u386:Create(child, TweenInfo_new_ret6, {
                                        Transparency = u433.transparency2
                                    }):Play();
                                end;
                            end;
                        end);
                        dtwait(0.2);
                        local u434 = u429;
                        local TweenInfo_new_ret7 = TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                        local u435 = {
                            cframe = u429.CFrame * CFrame.new(3, -10, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                        };
                        task.spawn(function() -- Line: 3297
                            -- upvalues: u434 (copy), u386 (ref), TweenInfo_new_ret7 (copy), u435 (copy)
                            if u434:FindFirstChildWhichIsA("SpecialMesh") then
                                u386:Create(u434, TweenInfo_new_ret7, {
                                    CFrame = u435.cframe
                                }):Play();
                                u386:Create(u434:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret7, {
                                    Scale = u435.scale
                                }):Play();
                            else
                                u386:Create(u434, TweenInfo_new_ret7, {
                                    CFrame = u435.cframe,
                                    Size = u435.size,
                                    Transparency = u435.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u434:GetChildren()) do
                                if child:IsA("Decal") then
                                    u386:Create(child, TweenInfo_new_ret7, {
                                        Transparency = u435.transparency2
                                    }):Play();
                                end;
                            end;
                        end);
                        local u436 = u429;
                        local TweenInfo_new_ret8 = TweenInfo.new(0.55, Enum.EasingStyle.Sine);
                        local u437 = {
                            size = Vector3.new(50.49, 150, 50.26),
                            transparency1 = 1
                        };
                        task.spawn(function() -- Line: 3297
                            -- upvalues: u436 (copy), u386 (ref), TweenInfo_new_ret8 (copy), u437 (copy)
                            if u436:FindFirstChildWhichIsA("SpecialMesh") then
                                u386:Create(u436, TweenInfo_new_ret8, {
                                    CFrame = u437.cframe
                                }):Play();
                                u386:Create(u436:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret8, {
                                    Scale = u437.scale
                                }):Play();
                            else
                                u386:Create(u436, TweenInfo_new_ret8, {
                                    CFrame = u437.cframe,
                                    Size = u437.size,
                                    Transparency = u437.transparency1
                                }):Play();
                            end;

                            for _, child in pairs(u436:GetChildren()) do
                                if child:IsA("Decal") then
                                    u386:Create(child, TweenInfo_new_ret8, {
                                        Transparency = u437.transparency2
                                    }):Play();
                                end;
                            end;
                        end);
                    end);
                    dtwait(0.4);
                    local u438 = u411({
                        transparency = 0,
                        size = Vector3.new(0, 20, 0),
                        mesh = meshes["first punch fall mesh"],
                        cframe = Char.PrimaryPart.CFrame * CFrame.new(0.13, 3.3, -4.9) * CFrame.Angles(0, 0, 0)
                    });
                    local TweenInfo_new_ret6 = TweenInfo.new(0.11, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                    local u439 = {
                        size = Vector3.new(25, 1, 25),
                        transparency1 = 1,
                        CFrame = u438.CFrame * CFrame.new(0, 8, 0)
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u438 (copy), u386 (ref), TweenInfo_new_ret6 (copy), u439 (copy)
                        if u438:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u438, TweenInfo_new_ret6, {
                                CFrame = u439.cframe
                            }):Play();
                            u386:Create(u438:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret6, {
                                Scale = u439.scale
                            }):Play();
                        else
                            u386:Create(u438, TweenInfo_new_ret6, {
                                CFrame = u439.cframe,
                                Size = u439.size,
                                Transparency = u439.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u438:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret6, {
                                    Transparency = u439.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    dtwait(0.55);

                    for _, v in pairs(u391) do
                        v.Enabled = true;
                    end;

                    task.delay(0.5, function() -- Line: 3502
                        -- upvalues: u391 (ref)
                        for _, v in pairs(u391) do
                            v.Enabled = false;
                        end;
                    end);
                    dtwait(0.05);
                    local v440 = vfx.lines1:Clone();
                    v440.Parent = workspace_Thrown;
                    v440.CFrame = workspace.CurrentCamera.CFrame;
                    v440.CFrame = v440.CFrame * CFrame.new(20, 43, -150) * CFrame.Angles(1.9896753472735358, 0, 0.12217304763960307);
                    u387._maid:give(v440);
                    Able({
                        On = true,
                        FX = v440
                    });
                    dtwait(0.83);

                    for _, v in pairs(u394) do
                        for _, descendant in pairs(v:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;
                    end;

                    dtwait(0.5);
                    task.delay(0.1, function() -- Line: 3532
                        -- upvalues: vfx (ref), workspace_Thrown (ref), Char (ref), u387 (ref), PlayAttachment (ref)
                        local v441 = vfx["jump circles"]:Clone();
                        v441.Parent = workspace_Thrown;
                        v441.CFrame = Char.PrimaryPart.CFrame * CFrame.new(2, 0, -7) * CFrame.Angles(0, 0, 0);
                        u387._maid:give(v441);
                        PlayAttachment(v441);
                    end);
                    local u442 = u411({
                        transparency = 0.95,
                        size = Vector3.new(36.52, 37.601, 0),
                        mesh = meshes["jump mesh"],
                        cframe = Char.PrimaryPart.CFrame * CFrame.new(-9, 0, 0) * CFrame.Angles(0.6412863270602766, 0, 0.10124654990819106)
                    });
                    local TweenInfo_new_ret7 = TweenInfo.new(0.9, Enum.EasingStyle.Linear);
                    local u443 = {
                        size = Vector3.new(36.52, 37.601, 135.837),
                        transparency1 = 1,
                        cframe = u442.CFrame * CFrame.new(0, 0, -38) * CFrame.Angles(0, 0, 3.141592653589793)
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u442 (copy), u386 (ref), TweenInfo_new_ret7 (copy), u443 (copy)
                        if u442:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u442, TweenInfo_new_ret7, {
                                CFrame = u443.cframe
                            }):Play();
                            u386:Create(u442:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret7, {
                                Scale = u443.scale
                            }):Play();
                        else
                            u386:Create(u442, TweenInfo_new_ret7, {
                                CFrame = u443.cframe,
                                Size = u443.size,
                                Transparency = u443.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u442:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret7, {
                                    Transparency = u443.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    local v444 = vfx.lines1:Clone();
                    v440.Parent = workspace_Thrown;
                    v440.CFrame = Char.PrimaryPart.CFrame * CFrame.new(8.7, -2.75, 4) * CFrame.Angles(0, 0, 0);
                    u387._maid:give(v440);
                    PlayAttachment(v444);
                    local u445 = u411({
                        transparency = 0,
                        mesh = meshes["jump mesh 1"],
                        cframe = Char.PrimaryPart.CFrame * CFrame.new(0, 0, -6.2) * CFrame.Angles(0, -1.5707963267948966, -0.5578595888149476)
                    });
                    local TweenInfo_new_ret8 = TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                    local u446 = {
                        cframe = u445.CFrame * CFrame.new(-89.7, 14.4, 1.3) * CFrame.Angles(3.141592653589793, 0, 0.17453292519943295)
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u445 (copy), u386 (ref), TweenInfo_new_ret8 (copy), u446 (copy)
                        if u445:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u445, TweenInfo_new_ret8, {
                                CFrame = u446.cframe
                            }):Play();
                            u386:Create(u445:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret8, {
                                Scale = u446.scale
                            }):Play();
                        else
                            u386:Create(u445, TweenInfo_new_ret8, {
                                CFrame = u446.cframe,
                                Size = u446.size,
                                Transparency = u446.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u445:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret8, {
                                    Transparency = u446.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    local TweenInfo_new_ret9 = TweenInfo.new(0.8, Enum.EasingStyle.Linear);
                    local u447 = {
                        transparency2 = 1
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u445 (copy), u386 (ref), TweenInfo_new_ret9 (copy), u447 (copy)
                        if u445:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u445, TweenInfo_new_ret9, {
                                CFrame = u447.cframe
                            }):Play();
                            u386:Create(u445:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret9, {
                                Scale = u447.scale
                            }):Play();
                        else
                            u386:Create(u445, TweenInfo_new_ret9, {
                                CFrame = u447.cframe,
                                Size = u447.size,
                                Transparency = u447.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u445:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret9, {
                                    Transparency = u447.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    local v448 = NewDC.ScreenGui:Clone();
                    local v449 = {};
                    local v450 = {};

                    for _, descendant in pairs(v448:GetDescendants()) do
                        if descendant:IsA("ImageLabel") then
                            v449[descendant] = descendant.Size;
                            v450[descendant] = descendant.Position;
                            descendant.Size = UDim2.new(0, 0, 0, 1);
                            descendant.Position = UDim2.new(0, 0, 0, 0);
                        end;
                    end;

                    v448.Parent = game.Players.LocalPlayer.PlayerGui;
                    dtwait(0.8);
                    v440:Destroy();

                    for i, v in pairs(v449) do
                        i.Size = v;
                    end;

                    for i, v in pairs(v450) do
                        i.Position = v;
                    end;

                    for _, descendant in pairs(v448:GetDescendants()) do
                        if descendant:IsA("ImageLabel") then
                            u386:Create(descendant, TweenInfo.new(0.6), {
                                ImageTransparency = 0
                            }):Play();
                        end;
                    end;

                    u387._maid:give(v448);
                    local u451 = vfx["fake punch wind"]:Clone();
                    u451.Parent = workspace_Thrown;
                    u451.CFrame = Hit.Torso.CFrame * CFrame.new(0, 0, 0);
                    u451.CFrame = u451.CFrame * CFrame.new(0, 0, -3) * CFrame.Angles(-0.03490658503988659, 3.141592653589793, 0);
                    u387._maid:give(u451);
                    thingable(u451, true, "Beam");
                    local u452 = 0;
                    task.spawn(function() -- Line: 3601
                        -- upvalues: u452 (ref), u451 (copy), dtwait (ref), thingable (ref)
                        for i = 1, 30 do
                            u452 = u452 + 8;

                            for _, descendant in pairs(u451:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(u452, u452, u452)), ColorSequenceKeypoint.new(1, Color3.fromRGB(u452, u452, u452)) });
                                end;
                            end;

                            dtwait(0.01);

                            if i == 30 then
                                dtwait(0.1);
                                task.spawn(function() -- Line: 3617
                                    -- upvalues: u452 (ref), u451 (ref), dtwait (ref), thingable (ref)
                                    for i2 = 1, 30 do
                                        u452 = u452 - 8;

                                        for _, descendant in pairs(u451:GetDescendants()) do
                                            if descendant:IsA("Beam") then
                                                descendant.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(u452, u452, u452)), ColorSequenceKeypoint.new(1, Color3.fromRGB(u452, u452, u452)) });
                                            end;
                                        end;

                                        dtwait(0.01);

                                        if i2 == 30 then
                                            thingable(u451, false, "Beam");
                                        end;
                                    end;
                                end);
                            end;
                        end;
                    end);
                    task.delay(0.3, function() -- Line: 3640
                        -- upvalues: vfx (ref), workspace_Thrown (ref), Hit (ref), u387 (ref), PlayAttachment (ref)
                        local v453 = vfx["particles air"]:Clone();
                        v453.Parent = workspace_Thrown;
                        v453.CFrame = Hit.Torso.CFrame;
                        v453.CFrame = v453.CFrame * CFrame.new(0, 1.3, 0) * CFrame.Angles(0.3665191429188092, 3.141592653589793, 0);
                        u387._maid:give(v453);
                        PlayAttachment(v453);
                    end);
                    dtwait(1.3);

                    for _, descendant in pairs(v448:GetDescendants()) do
                        if descendant:IsA("ImageLabel") then
                            u386:Create(descendant, TweenInfo.new(0.6), {
                                ImageTransparency = 1
                            }):Play();
                        end;
                    end;

                    dtwait(0.6);
                    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                    ColorCorrectionEffect.Parent = game.Lighting;
                    ColorCorrectionEffect.Brightness = -0.6;
                    u387._maid:give(ColorCorrectionEffect);
                    dtwait(0.1);
                    ColorCorrectionEffect:Destroy();
                    local u454 = vfx["screen effect last punch"]:Clone();
                    u454.Parent = workspace_Thrown;
                    u454.CFrame = Hit.Torso.CFrame * CFrame.new(-7, 10, 4.5) * CFrame.Angles(0.3141592653589793, 0, 0.2792526803190927);
                    u387._maid:give(u454);
                    task.delay(0.3, function() -- Line: 3674
                        -- upvalues: PlayAttachment (ref), u454 (copy)
                        PlayAttachment(u454.letters);
                        PlayAttachment(u454);
                    end);
                    dtwait(3.63);
                    u454:Destroy();
                    local v455 = vfx["big punch beams and mesh"]:Clone();
                    v455.Parent = workspace_Thrown;
                    v455.CFrame = Char.PrimaryPart.CFrame * CFrame.new(-11, 170, -97);
                    v455.Orientation = Vector3.new(90, -151.871, 0);
                    u387._maid:give(v455);
                    thingable(v455, true, "Beam");
                    local u456 = NewDC.DeathPunch:Clone();
                    u456.CFrame = Hit.Torso.CFrame * CFrame.new(25, 100, 25) * CFrame.Angles(0, 0, 0);
                    u456.CFrame = u456.CFrame * CFrame.new(10, 40, 12) * CFrame.Angles(-1.3962634015954636, 0.24434609527920614, 0.3665191429188092);
                    u456.Parent = workspace_Thrown;
                    u387._maid:give(u456);
                    task.delay(0.1, function() -- Line: 3698
                        -- upvalues: u386 (ref), u456 (copy), Hit (ref)
                        u386:Create(u456, TweenInfo.new(0.65, Enum.EasingStyle.Circular), {
                            CFrame = Hit.Torso.CFrame * CFrame.new(29, 47, 25) * CFrame.Angles(-1.1344640137963142, 0.47123889803846897, 0.4014257279586958)
                        }):Play();
                    end);
                    dtwait(1.25);
                    task.spawn(function() -- Line: 3704
                        -- upvalues: dtwait (ref)
                        local ColorCorrectionEffect2 = Instance.new("ColorCorrectionEffect");
                        ColorCorrectionEffect2.Parent = game.Lighting;
                        ColorCorrectionEffect2.Brightness = -1;
                        ColorCorrectionEffect2.Contrast = -10;
                        ColorCorrectionEffect2.Saturation = -1;
                        dtwait(0.05);
                        ColorCorrectionEffect2.Brightness = 1;
                        ColorCorrectionEffect2.Contrast = 5;
                        ColorCorrectionEffect2.Saturation = -1;
                        dtwait(0.05);
                        ColorCorrectionEffect2:Destroy();
                    end);
                    dtwait(0.05);
                    v455:Destroy();
                    u456:Destroy();
                    local u457 = u411({
                        transparency = 0,
                        cframe = Char.PrimaryPart.CFrame * CFrame.new(-7, 63, -80),
                        mesh = meshes["last punch mesh 2"]
                    });
                    u457.Orientation = Vector3.new(0, -135, 0);
                    local u458 = u411({
                        transparency = 0,
                        cframe = Char.PrimaryPart.CFrame * CFrame.new(-18, -1, -84),
                        mesh = meshes["last punch mesh 3"]
                    });
                    u458.Orientation = Vector3.new(0, -45, 0);
                    local u459 = u411({
                        transparency = 0,
                        scale = Vector3.new(5, 3, 3),
                        cframe = Char.PrimaryPart.CFrame * CFrame.new(0, 68, -79),
                        mesh = meshes["last punch mesh"]
                    });
                    u459.Orientation = Vector3.new(-0.706, -45.995, 89.294);
                    local u460 = u411({
                        transparency = 0,
                        scale = Vector3.new(0, 95, 0),
                        cframe = Char.PrimaryPart.CFrame * CFrame.new(0, 68, -79),
                        mesh = meshes["last punch mesh 1"]
                    });
                    u459.Orientation = Vector3.new(0, 0, 0);
                    local v461 = vfx["last punch fx"]:Clone();
                    v461.Parent = workspace_Thrown;
                    v461.CFrame = Char.PrimaryPart.CFrame * CFrame.new(1, -1, -78);
                    u387._maid:give(v461);
                    thingable(v461, true, "Beam");
                    local TweenInfo_new_ret10 = TweenInfo.new(1.11, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                    local u462 = {
                        transparency2 = 1,
                        scale = Vector3.new(150, 300, 150),
                        cframe = u460.CFrame * CFrame.new(0, -30, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u460 (copy), u386 (ref), TweenInfo_new_ret10 (copy), u462 (copy)
                        if u460:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u460, TweenInfo_new_ret10, {
                                CFrame = u462.cframe
                            }):Play();
                            u386:Create(u460:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret10, {
                                Scale = u462.scale
                            }):Play();
                        else
                            u386:Create(u460, TweenInfo_new_ret10, {
                                CFrame = u462.cframe,
                                Size = u462.size,
                                Transparency = u462.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u460:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret10, {
                                    Transparency = u462.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    local TweenInfo_new_ret11 = TweenInfo.new(0.11, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                    local u463 = {
                        transparency2 = 1,
                        scale = Vector3.new(1.5, 0, 0),
                        cframe = u459.CFrame * CFrame.new(-70, 0, 0)
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u459 (copy), u386 (ref), TweenInfo_new_ret11 (copy), u463 (copy)
                        if u459:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u459, TweenInfo_new_ret11, {
                                CFrame = u463.cframe
                            }):Play();
                            u386:Create(u459:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret11, {
                                Scale = u463.scale
                            }):Play();
                        else
                            u386:Create(u459, TweenInfo_new_ret11, {
                                CFrame = u463.cframe,
                                Size = u463.size,
                                Transparency = u463.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u459:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret11, {
                                    Transparency = u463.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    local TweenInfo_new_ret12 = TweenInfo.new(0.11, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                    local u464 = {
                        transparency1 = 1,
                        size = Vector3.new(0.001, 100, 0.001),
                        cframe = u457.CFrame * CFrame.new(-4, -49, -6)
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u457 (copy), u386 (ref), TweenInfo_new_ret12 (copy), u464 (copy)
                        if u457:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u457, TweenInfo_new_ret12, {
                                CFrame = u464.cframe
                            }):Play();
                            u386:Create(u457:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret12, {
                                Scale = u464.scale
                            }):Play();
                        else
                            u386:Create(u457, TweenInfo_new_ret12, {
                                CFrame = u464.cframe,
                                Size = u464.size,
                                Transparency = u464.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u457:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret12, {
                                    Transparency = u464.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                    local TweenInfo_new_ret13 = TweenInfo.new(0.11, Enum.EasingStyle.Linear);
                    local u465 = {
                        transparency1 = 1,
                        size = Vector3.new(0.001, 250, 0.001),
                        cframe = u458.CFrame * CFrame.new(24, 80, -8)
                    };
                    task.spawn(function() -- Line: 3297
                        -- upvalues: u458 (copy), u386 (ref), TweenInfo_new_ret13 (copy), u465 (copy)
                        if u458:FindFirstChildWhichIsA("SpecialMesh") then
                            u386:Create(u458, TweenInfo_new_ret13, {
                                CFrame = u465.cframe
                            }):Play();
                            u386:Create(u458:FindFirstChildWhichIsA("SpecialMesh"), TweenInfo_new_ret13, {
                                Scale = u465.scale
                            }):Play();
                        else
                            u386:Create(u458, TweenInfo_new_ret13, {
                                CFrame = u465.cframe,
                                Size = u465.size,
                                Transparency = u465.transparency1
                            }):Play();
                        end;

                        for _, child in pairs(u458:GetChildren()) do
                            if child:IsA("Decal") then
                                u386:Create(child, TweenInfo_new_ret13, {
                                    Transparency = u465.transparency2
                                }):Play();
                            end;
                        end;
                    end);
                end);

                return CONTINUE;
            end,

            FlashStrikeFinisher = function(p466, p467, u468, u469) -- Line: 3754, Name: FlashStrikeFinisher
                -- upvalues: ts (copy), Shared (copy), CONTINUE (copy)
                local Char = p466.Char;
                local Target = p466.Target;
                ts:Create(Char.PrimaryPart, TweenInfo.new(0.01, Enum.EasingStyle.Quint), {
                    CFrame = p466.Required
                }):Play();
                local u470 = {};

                local function u472(u471) -- Line: 3764
                    -- upvalues: u470 (copy)
                    if string.lower((tostring(u471))):find("wing") then
                        table.insert(u470, u471);
                    end;

                    task.delay(8, function() -- Line: 3769
                        -- upvalues: u471 (copy)
                        if u471 and u471.Parent then
                            u471:Destroy("");
                        end;
                    end);
                end;

                local u473 = {};
                local u474 = {};
                local v475 = { 132863221726292, 113625631322260, 103860090253149, 89182028873490 };
                local v476 = Target.PrimaryPart.CFrame * CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0);
                local u477 = game.Players.LocalPlayer.Character == p466.Char and true or game.Players.LocalPlayer.Character == p466.Target;
                local u478 = {};
                task.delay(0.1, function() -- Line: 3792
                    -- upvalues: u468 (copy), Char (copy), Target (copy), u477 (copy), u478 (copy)
                    local v479 = {
                        SoundId = "rbxassetid://130993928333281",
                        RollOffMaxDistance = 125,
                        Volume = u468 == Char and 8 or 4,
                        CFrame = Target.PrimaryPart.CFrame
                    };
                    local v480 = {
                        SoundId = "rbxassetid://132917365906528",
                        RollOffMaxDistance = 115,
                        Volume = u477 and 8 or 4,
                        CFrame = Target.PrimaryPart.CFrame
                    };
                    local v481 = {
                        SoundId = "rbxassetid://92253148119809",
                        RollOffMaxDistance = 115,
                        Volume = u477 and 8 or 4,
                        CFrame = Target.PrimaryPart.CFrame
                    };
                    local v482 = {
                        SoundId = "rbxassetid://91198888702659",
                        RollOffMaxDistance = 110,
                        Volume = u477 and 8 or 4,
                        CFrame = Target.PrimaryPart.CFrame
                    };
                    local PlayerGui = game.Players.LocalPlayer.PlayerGui;

                    for _, v in pairs({
                        v479,
                        v480,
                        v481,
                        v482
                    }) do
                        if u477 then
                            v.Volume = 5;
                            v.CFrame = nil;
                            v.Parent = PlayerGui;
                        end;

                        if v == v481 then
                            task.delay(2.35, function() -- Line: 3829
                                -- upvalues: v (copy), u478 (ref)
                                shared.sfx(v):Play();
                                wait(0.5);

                                for _, v2 in pairs(u478) do
                                    game.Debris:AddItem(v2, 0);
                                end;
                            end);
                        else
                            shared.sfx(v):Play();
                        end;
                    end;
                end);
                task.delay(3, function() -- Line: 3845
                    -- upvalues: Char (copy), u473 (copy)
                    if Char:WaitForChild("SheathedStrike", 5) then
                        local function hide(p483) -- Line: 3850
                            for _, descendant in pairs(p483:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            game.Debris:AddItem(p483, 0.35);
                        end;

                        for _, v in pairs(u473) do
                            hide(v);
                        end;
                    end;
                end);

                if shared.cull.work(v476.Position, 40) then
                    for i = 1, 4 do
                        local u484 = game.ReplicatedStorage.Resources.CloneRig:Clone();
                        game.Debris:AddItem(u484, 6.5);

                        if not u484 then
                            return;
                        end;

                        u484:SetPrimaryPartCFrame(v476);
                        u484.Parent = workspace.Thrown;
                        u484.PrimaryPart.Anchored = true;
                        u484.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                        u484.Humanoid:ApplyDescription(Char.Humanoid:GetAppliedDescription());
                        table.insert(u473, u484);
                        u474[i] = u484;
                        local v485 = i;

                        for _, descendant in pairs(u484:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CollisionGroup = "untouchable";
                                descendant.Massless = true;
                                descendant.CanCollide = false;
                                descendant.CanTouch = false;
                                descendant.CanQuery = false;
                                descendant.Anchored = false;
                            end;
                        end;

                        u484.PrimaryPart.Anchored = true;
                        u484:SetPrimaryPartCFrame(v476);
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://" .. v475[v485];
                        game.Debris:AddItem(Animation, 10);
                        local u486 = u484:FindFirstChildOfClass("Humanoid"):LoadAnimation(Animation);
                        u486:Play();
                        task.delay(0.5, function() -- Line: 3908
                            -- upvalues: u486 (copy)
                            u486:AdjustSpeed(0.93);
                            wait(0.3);
                            u486:AdjustSpeed(1);
                        end);
                        shared.sfx({
                            Volume = 6,
                            SoundId = ({ "rbxassetid://121731743707133", "rbxassetid://84012742085615", "rbxassetid://85804374810092", "rbxassetid://94295673856958" })[v485],
                            Parent = u484.Torso
                        }):Play();

                        if u477 then
                            spawn(function() -- Line: 3929
                                -- upvalues: u484 (copy), u469 (copy), Target (copy), Shared (ref)
                                wait(0.15);
                                tick();
                                local u487 = true;

                                while u484 and (u484.Parent and tick() - u469 <= 2.75) do
                                    if u487 and (u484.Torso.Position - Target.Torso.Position).Magnitude <= 8 then
                                        local v488 = Random.new():NextNumber(3, 3.65);
                                        Shared.repfire({
                                            Effect = "Camshake",
                                            Intensity = v488
                                        });
                                        u487 = false;
                                        task.delay(0.2, function() -- Line: 3948
                                            -- upvalues: u487 (ref)
                                            u487 = true;
                                        end);
                                    end;

                                    task.wait();
                                end;
                            end);
                        end;
                    end;
                end;

                for i = 1, 3 do
                    local _ = u474[i];
                    local v489 = {
                        Volume = 4,
                        SoundId = ({ "rbxassetid://91940752003890", "rbxassetid://83803369618586", "rbxassetid://105765950491860" })[i],
                        Parent = Char.PrimaryPart
                    };

                    if u468 == Char then
                        v489.Volume = 6.5;
                    end;

                    shared.sfx(v489):Play();
                    local _ = i;
                end;

                local library = require(game.ReplicatedStorage.library);
                local FlashFinisher = game.ReplicatedStorage.Resources.FlashFinisher;
                local workspace_Thrown = workspace.Thrown;
                local u490 = ts;
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local _ = library.PlayTween;
                local _ = library.CamShake;
                local _ = library.PlayFlipBook;
                local dtwait = library.dtwait;
                local _ = library.EFP;
                local _ = library.PlayMesh;
                local _ = library.Impact;
                local _ = library.GlassLight;
                local _ = library.RaiseZIndex;
                local Able = library.Able;
                local _ = library.LifeScale;
                local _ = library.QuickFX;
                local QuickWeld = library.QuickWeld;
                local _ = library.Yield;
                local _ = library.ProcessPart;
                local _ = library.WeldObject;
                local _ = library.Bezier;
                require(game.ReplicatedStorage.MeshFlipbooks);
                local u491 = setmetatable({}, Skill);
                u491._maid = Maid.new();
                task.spawn(function() -- Line: 4011, Name: FirstEvent
                    -- upvalues: Target (copy), Char (copy), u474 (copy), FlashFinisher (copy), u472 (copy), workspace_Thrown (copy), u491 (copy), PlayAttachment (copy), dtwait (copy), QuickWeld (copy), u478 (copy), Able (copy), u490 (copy), u470 (copy)
                    local u492 = {
                        victim = Target,
                        char = Char,
                        c1 = u474[1],
                        c2 = u474[2],
                        c3 = u474[3],
                        c4 = u474[4]
                    };

                    for _, v in pairs(u492) do
                        for _, descendant in pairs(v:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") and (descendant.Parent:IsA("BasePart") and descendant.Name == "ParticleEmitter") then
                                descendant.Enabled = true;
                            end;
                        end;
                    end;

                    task.spawn(function() -- Line: 4033, Name: charvfx
                        -- upvalues: FlashFinisher (ref), u472 (ref), workspace_Thrown (ref), u492 (copy), u491 (ref), PlayAttachment (ref), dtwait (ref), QuickWeld (ref), u478 (ref), Able (ref)
                        task.spawn(function() -- Line: 4037
                            -- upvalues: FlashFinisher (ref), u472 (ref), workspace_Thrown (ref), u492 (ref), u491 (ref), PlayAttachment (ref), dtwait (ref)
                            for i = 1, 3 do
                                local v493 = FlashFinisher.Spawn:Clone();
                                u472(v493);
                                game.Debris:AddItem(v493, 10);
                                v493.Parent = workspace_Thrown;
                                v493.CFrame = u492.char.Torso.CFrame;
                                v493.Orientation = Vector3.new(0, 0, 0);
                                u491._maid:give(v493);
                                PlayAttachment(v493);
                                dtwait(0.3);
                                local _ = i;
                            end;
                        end);
                        local v494 = FlashFinisher.Pre:Clone();
                        u472(v494);
                        game.Debris:AddItem(v494, 10);
                        v494.CFrame = u492.char.Torso.CFrame * CFrame.new(0, -0.5, -3);
                        v494.Orientation = Vector3.new(0, 0, 0);
                        v494.Parent = workspace.Thrown;
                        u491._maid:give(v494);
                        PlayAttachment(v494);
                        dtwait(0.05);
                        dtwait(0.061);
                        PlayAttachment(v494);
                        dtwait(0.15);
                        local Blade = u492.char["#NinjaKATANA"].Blade;
                        local v495 = QuickWeld({
                            FX = FlashFinisher.Bladewing,
                            Maid = u491._maid,
                            P = Blade,
                            C0 = CFrame.new(0, 0, 0)
                        });
                        u472(v495);
                        game.Debris:AddItem(v495, 5);
                        table.insert(u478, v495);
                        Able({
                            On = true,
                            FX = v495
                        });
                        dtwait(0.24);
                        local v496 = QuickWeld({
                            FX = FlashFinisher.Pre2,
                            Maid = u491._maid,
                            P = u492.char.Torso,
                            C0 = CFrame.new(0, -0.5, -2)
                        });
                        PlayAttachment(v496);
                        game.Debris:AddItem(v496, 7);
                        u472(v496);
                        dtwait(0.12);
                        PlayAttachment(v496);
                        dtwait(0.07);
                        Able({
                            On = false,
                            FX = v495
                        });
                        dtwait(0.08);
                        local v497 = QuickWeld({
                            FX = FlashFinisher.PRE3,
                            Maid = u491._maid,
                            P = Blade,
                            C0 = CFrame.new(0, 0, 0)
                        });
                        PlayAttachment(v497);
                        u472(v497);
                        game.Debris:AddItem(v497, 7);
                        dtwait(0.09);
                        PlayAttachment(v497);
                        dtwait(0.07);
                        PlayAttachment(v494);
                        dtwait(0.05);
                        PlayAttachment(v494);
                        dtwait(0.15);
                        PlayAttachment(v496);
                        dtwait(0.15);
                        local v498 = QuickWeld({
                            FX = FlashFinisher.Bladewing3,
                            Maid = u491._maid,
                            P = Blade,
                            C0 = CFrame.new(0, 0, 0)
                        });
                        PlayAttachment(v498);
                        table.insert(u478, v498);
                        u472(v498);
                        game.Debris:AddItem(v498, 7);
                        dtwait(0.08);
                        Able({
                            On = true,
                            FX = v495
                        });
                        dtwait(0.07);
                        PlayAttachment(v498);
                        dtwait(0.15);
                        local v499 = QuickWeld({
                            FX = FlashFinisher.PRE4,
                            Maid = u491._maid,
                            P = Blade,
                            C0 = CFrame.new(0, 0, 0)
                        });
                        PlayAttachment(v499);
                        game.Debris:AddItem(v499, 7);
                        u472(v499);
                        dtwait(0.2);
                        PlayAttachment(v499);
                        dtwait(0.13);
                        local v500 = QuickWeld({
                            FX = FlashFinisher.PRE5,
                            Maid = u491._maid,
                            P = Blade,
                            C0 = CFrame.new(0, 0, 0)
                        });
                        game.Debris:AddItem(v500, 7);
                        u472(v500);
                        Able({
                            On = false,
                            FX = v495
                        });
                        local v501 = QuickWeld({
                            FX = FlashFinisher.Bladewing2,
                            Maid = u491._maid,
                            P = Blade,
                            C0 = CFrame.new(0, 0, 0)
                        });
                        Able({
                            On = true,
                            FX = v501
                        });
                        table.insert(u478, v501);
                        game.Debris:AddItem(v501, 7);
                        u472(v501);
                        dtwait(1);
                        Able({
                            On = false,
                            FX = v501
                        });
                        dtwait(0.3);
                        local v502 = QuickWeld({
                            FX = FlashFinisher.Flash,
                            Maid = u491._maid,
                            P = u492.char.Torso,
                            C0 = CFrame.new(0, 0, 0)
                        });
                        Able({
                            On = true,
                            FX = v502
                        });
                        game.Debris:AddItem(v502, 7);
                        u472(v502);
                        dtwait(0.38);
                        Able({
                            On = false,
                            FX = v502
                        });
                    end);
                    dtwait(0.62);
                    local v503 = QuickWeld({
                        FX = FlashFinisher.hit,
                        Maid = u491._maid,
                        P = u492.victim.Torso,
                        C0 = CFrame.new(0, 0, 0)
                    });
                    PlayAttachment(v503);
                    game.Debris:AddItem(v503, 5);
                    u472(v503);
                    dtwait(0.34);
                    local v504 = FlashFinisher.Slide:Clone();
                    u472(v504);
                    v504.Parent = workspace_Thrown;
                    v504.CFrame = u492.victim.PrimaryPart.CFrame * CFrame.new(0, 0, 4) * CFrame.Angles(0, -1.5707963267948966, 0);
                    u491._maid:give(v504);
                    game.Debris:AddItem(v504, 5);
                    PlayAttachment(v503);
                    PlayAttachment(v504);
                    dtwait(0.08);
                    v504.CFrame = u492.victim.PrimaryPart.CFrame * CFrame.new(0, 0, 4) * CFrame.Angles(0, -0.8726646259971648, 0);
                    PlayAttachment(v504);
                    PlayAttachment(v503);
                    dtwait(0.2);
                    v504.CFrame = u492.victim.PrimaryPart.CFrame * CFrame.new(0, 0, 4) * CFrame.Angles(0, 0.6981317007977318, 0);
                    PlayAttachment(v504);
                    PlayAttachment(v503);
                    dtwait(0.1);
                    v504.CFrame = u492.victim.PrimaryPart.CFrame * CFrame.new(0, 0, 4) * CFrame.Angles(0, 1.0471975511965976, 0);
                    PlayAttachment(v504);
                    PlayAttachment(v503);
                    dtwait(0.55);
                    local v505 = FlashFinisher.Slide:Clone();
                    game.Debris:AddItem(v505, 5);
                    v505.Parent = workspace_Thrown;
                    v505.CFrame = u492.victim.PrimaryPart.CFrame * CFrame.new(0, 0, 4) * CFrame.Angles(0, -0.8726646259971648, 0);
                    u491._maid:give(v505);
                    u472(v505);
                    v504.CFrame = u492.victim.PrimaryPart.CFrame * CFrame.new(0, 0, 4) * CFrame.Angles(0, 0.6981317007977318, 0);
                    PlayAttachment(v504);
                    PlayAttachment(v505);
                    PlayAttachment(v503);
                    dtwait(0.4);
                    v504.CFrame = u492.victim.PrimaryPart.CFrame * CFrame.new(0, 0, 4) * CFrame.Angles(0, 2.0943951023931953, 0);
                    PlayAttachment(v504);
                    PlayAttachment(v503);
                    dtwait(1.2);
                    local v506 = QuickWeld({
                        FX = FlashFinisher.final,
                        Maid = u491._maid,
                        P = u492.victim.PrimaryPart,
                        C0 = CFrame.new(0, 0, -4)
                    });
                    PlayAttachment(v506);
                    game.Debris:AddItem(v506, 5);
                    u472(v506);
                    local v507 = FlashFinisher.End:Clone();
                    u472(v507);
                    game.Debris:AddItem(v507, 5);
                    v507.Parent = workspace_Thrown;
                    v507.CFrame = u492.victim.PrimaryPart.CFrame * CFrame.new(0, 0, 4) * CFrame.Angles(0, 1.5707963267948966, 0);
                    u491._maid:give(v507);
                    u490:Create(v507, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                        Size = Vector3.new(50.891, 0.001, 0.001),
                        CFrame = v507.CFrame * CFrame.new(-18, -2, 0)
                    }):Play();

                    for _, v in pairs(u478) do
                        game.Debris:AddItem(v, 0);
                    end;

                    for _, v in pairs(u470) do
                        v:Destroy("");
                    end;
                end);

                return CONTINUE;
            end,

            MonsterSmash = function(u508, p509, p510, p511) -- Line: 4279, Name: MonsterSmash
                -- upvalues: CONTINUE (copy)
                local MonsterSmash = game.ReplicatedStorage.Resources.MonsterSmash;
                local Char = u508.Char;
                local Victim = u508.Victim;
                local _ = Char.Torso;
                local Utility = require(game.ReplicatedStorage.Utility);
                local _ = Char.PrimaryPart;
                local RootFX = MonsterSmash.RootFX;
                local _ = workspace.Thrown;

                if shared.OnScreen(u508.Position) then
                    ({ function() -- Line: 4300
                            -- upvalues: MonsterSmash (copy), u508 (copy), Utility (copy), RootFX (copy), Victim (copy)
                            local v512 = MonsterSmash.PowerfulSlam:Clone();
                            v512.CFrame = CFrame.new(u508.Position) * CFrame.new(0, 1, 0);
                            v512.Parent = workspace.Thrown;
                            Utility.Debris(v512, 3);
                            Utility.Emit(v512);
                            local v513 = MonsterSmash.SlamFX:Clone();
                            v513:SetPrimaryPartCFrame(CFrame.new(u508.Position) * CFrame.new(0, 1, 0) * CFrame.Angles(-1.5707963267948966, 0, 0));
                            v513.Parent = workspace.Thrown;
                            Utility.Debris(v513, 3);
                            Utility.vfxTween(v513.Wind1, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                            Utility.vfxTween(v513.Wind2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                            Utility.vfxTween(v513.Shockwave, TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out));
                            local u514 = RootFX.Trails:Clone();
                            u514.Parent = Victim["Right Arm"];
                            task.delay(1.634, function() -- Line: 4322
                                -- upvalues: Utility (ref), u514 (copy)
                                Utility.ToggleVFX(u514, false);
                            end);
                            Utility.Debris(u514, 2.134);
                            local u515 = RootFX.Trails:Clone();
                            u515.Parent = Victim["Left Arm"];
                            task.delay(1.634, function() -- Line: 4329
                                -- upvalues: Utility (ref), u515 (copy)
                                Utility.ToggleVFX(u515, false);
                            end);
                            Utility.Debris(u515, 2.134);
                            local u516 = RootFX.Trails:Clone();
                            u516.Parent = Victim["Right Leg"];
                            task.delay(1.634, function() -- Line: 4336
                                -- upvalues: Utility (ref), u516 (copy)
                                Utility.ToggleVFX(u516, false);
                            end);
                            Utility.Debris(u516, 2.134);
                            local u517 = RootFX.Trails:Clone();
                            u517.Parent = Victim["Left Leg"];
                            task.delay(1.634, function() -- Line: 4343
                                -- upvalues: Utility (ref), u517 (copy)
                                Utility.ToggleVFX(u517, false);
                            end);
                            Utility.Debris(u517, 2.134);
                        end, function() -- Line: 4349
                            -- upvalues: MonsterSmash (copy), u508 (copy), Utility (copy)
                            local v518 = MonsterSmash.Slam:Clone();
                            v518.Parent = workspace.Thrown;
                            v518.CFrame = CFrame.new(u508.Position) * CFrame.new(0, 0.5, 0);
                            Utility.Debris(v518, 3);
                            Utility.Emit(v518);
                            local v519 = MonsterSmash.SlamFX2:Clone();
                            v519.Parent = workspace.Thrown;
                            Utility.Debris(v519, 1);
                            v519:SetPrimaryPartCFrame(CFrame.new(u508.Position) * CFrame.new(0, 2, 0) * CFrame.Angles(-1.5707963267948966, 0, 0));
                            Utility.vfxTween(v519.Wind1, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                            Utility.vfxTween(v519.Wind2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                            Utility.vfxTween(v519.Shockwave, TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out));
                        end, function() -- Line: 4367
                            -- upvalues: MonsterSmash (copy), u508 (copy), Utility (copy)
                            local v520 = MonsterSmash.FinalSlam:Clone();
                            v520.CFrame = CFrame.new(u508.Position) * CFrame.new(0, 0.5, 0);
                            v520.Parent = workspace.Thrown;
                            Utility.Debris(v520, 4);
                            Utility.Emit(v520);
                            local v521 = MonsterSmash.FinalSlamFX:Clone();
                            v521.Parent = workspace.Thrown;
                            Utility.Debris(v521, 4);
                            v521:SetPrimaryPartCFrame(CFrame.new(u508.Position) * CFrame.new(0, 14, 0) * CFrame.Angles(-1.5707963267948966, 0, 0));
                            Utility.vfxTween(v521.Wind1, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                            Utility.vfxTween(v521.Wind2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                            Utility.vfxTween(v521.WindDecal, TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out));
                            Utility.vfxTween(v521.Shockwave, TweenInfo.new(0.45, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out));
                            Utility.vfxTween(v521.Shockwave2, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
                            Utility.vfxTween(v521.Ring1, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
                            Utility.vfxTween(v521.Ring2, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out));
                        end })[u508.Counter]();

                    return CONTINUE;
                end;
            end
        };
    end)(),
    (function(...) -- Line: 4401
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local cs = Shared.cs;
        local smartEmit = Shared.smartEmit;

        return {
            AirVariantAnim = function(p522, p523, p524, p525) -- Line: 4413, Name: AirVariantAnim
                -- upvalues: CONTINUE (copy)
                local SpinMoveVfx = game.ReplicatedStorage.Resources.SpinMoveVfx;
                local Char = p522.Char;
                local _ = Char.Torso;
                local Utility = require(game.ReplicatedStorage.Utility);
                local PrimaryPart = Char.PrimaryPart;
                local RootFX = SpinMoveVfx.RootFX;
                local workspace_Thrown = workspace.Thrown;

                if p522.Throw then
                    local v526 = SpinMoveVfx.ThrowStuff:Clone();

                    for _, v in pairs({ v526.Distortion.Start }) do
                        local v527 = tostring(v.Parent) ~= "Distortion";
                        local Highlight = Instance.new("Highlight");
                        Highlight.FillColor = Color3.fromRGB(255, 0, 0);
                        Highlight.FillTransparency = 1;
                        Highlight.OutlineTransparency = 1;
                        Highlight.OutlineColor = Color3.fromRGB(0, 0, 0);
                        Highlight.DepthMode = v527 and Enum.HighlightDepthMode.Occluded or Enum.HighlightDepthMode.AlwaysOnTop;
                    end;

                    local _ = PrimaryPart.Position;
                    local _ = PrimaryPart.CFrame.LookVector;
                    v526:SetPrimaryPartCFrame(CFrame.new(PrimaryPart.Position + PrimaryPart.CFrame.LookVector * -7.27847672 + Vector3.new(0.6833496, -6.0117283, 0), PrimaryPart.Position + PrimaryPart.CFrame.LookVector * -7.27847672 + Vector3.new(0.6833496, -6.0117283, 0) + PrimaryPart.CFrame.LookVector) * CFrame.new(0, 4, -15) * CFrame.Angles(-1.3962634015954636, 0, 0));
                    v526.Parent = workspace.Thrown;
                    Utility.Debris(v526, 2);
                    Utility.Emit(v526);
                    Utility.vfxTween(v526.Rings1, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out));
                    Utility.vfxTween(v526.Rings2, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out));
                    Utility.vfxTween(v526.Distortion, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
                    Utility.vfxTween(v526.Shockwave, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out));
                    Utility.vfxTween(v526.Main, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                    Utility.vfxTween(v526.Wind1, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out));
                    Utility.vfxTween(v526.Wind2, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
                    Utility.vfxTween(v526.WindDecal2, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                end;

                if p522.HitOne then
                    local PrimaryPart2 = p522.Target.PrimaryPart;
                    local v528 = RootFX.Hit:Clone();
                    v528.Parent = PrimaryPart2;
                    Utility.Debris(v528, 3);
                    Utility.Emit(v528);
                elseif p522.HitSec then
                    local Torso = p522.Target.Torso;
                    local u529 = RootFX.Trails:Clone();
                    u529.Parent = Torso;
                    task.delay(1.5, function() -- Line: 4478
                        -- upvalues: Utility (copy), u529 (copy)
                        Utility.ToggleVFX(u529, false);
                    end);
                    Utility.Debris(u529, 2);
                    local v530 = SpinMoveVfx.HitFX:Clone();
                    v530.Parent = workspace_Thrown;

                    for _, descendant in pairs(v530:GetDescendants()) do
                        if descendant:IsA("Part") then
                            descendant.CFrame = PrimaryPart.CFrame * descendant:GetAttribute("Offset");
                        end;
                    end;

                    Utility.Debris(v530, 2);
                    Utility.Emit(v530);
                    Utility.vfxTween(v530.WindDecal, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                    local v531 = RootFX.Spin:Clone();
                    v531.Parent = PrimaryPart;
                    Utility.Debris(v531, 2.35);
                    Utility.Emit(v531);
                    task.delay(0.267, function() -- Line: 4502
                        -- upvalues: RootFX (copy), PrimaryPart (ref), Utility (copy)
                        local v532 = RootFX.Grab:Clone();
                        v532.Parent = PrimaryPart;
                        Utility.Debris(v532, 2);
                        Utility.Emit(v532);
                    end);
                    task.delay(0.45, function() -- Line: 4509
                        -- upvalues: SpinMoveVfx (copy), PrimaryPart (ref), Utility (copy)
                        for i = 0, 4 do
                            task.delay(i * 0.2, function() -- Line: 4511
                                -- upvalues: SpinMoveVfx (ref), PrimaryPart (ref), Utility (ref)
                                local v533 = SpinMoveVfx.WindSpin:Clone();
                                v533.Parent = workspace.Thrown;
                                local v534, v535, v536 = v533:GetPivot():ToOrientation();
                                v533:PivotTo(PrimaryPart.CFrame * CFrame.Angles(v534, v535, v536));
                                v533:PivotTo(v533:GetPivot() * CFrame.Angles(0, math.random(-3.141592653589793, 3.141592653589793), 0));
                                Utility.Debris(v533, 0.25);
                                Utility.vfxTween(v533, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                                local v537 = SpinMoveVfx.WindSpin2:Clone();
                                v537.Parent = workspace.Thrown;
                                v537:PivotTo(PrimaryPart.CFrame * CFrame.Angles(v534, v535, v536));
                                v537:PivotTo(v537:GetPivot() * CFrame.Angles(0, math.random(-3.141592653589793, 3.141592653589793), 0));
                                Utility.Debris(v537, 0.25);
                                Utility.vfxTween(v537, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                            end);
                            local _ = i;
                        end;
                    end);
                    task.delay(1.033, function() -- Line: 4533
                        -- upvalues: RootFX (copy), PrimaryPart (ref), Utility (copy), SpinMoveVfx (copy), Char (copy)
                        local v538 = RootFX.Start:Clone();
                        v538.Parent = PrimaryPart;
                        Utility.Debris(v538, 2);
                        Utility.Emit(v538);

                        local function SpinPart(u539: userdata, u540: number, u541: number) -- Line: 4539
                            task.spawn(function() -- Line: 4540
                                -- upvalues: u539 (copy), u541 (copy), u540 (copy)
                                local u542 = nil;
                                u542 = game:GetService("RunService").Heartbeat:Connect(function(p543) -- Line: 4542
                                    -- upvalues: u539 (ref), u542 (ref), u541 (ref)
                                    if not (u539 and (not u539 or u539.Parent)) then
                                        return u542:Disconnect();
                                    end;

                                    local v544 = u539;
                                    v544.CFrame = v544.CFrame * CFrame.Angles(0, math.rad(u541 * p543 * 100), 0);
                                end);
                                task.delay(u540, function() -- Line: 4550
                                    -- upvalues: u542 (ref)
                                    u542:Disconnect();
                                end);
                            end);
                        end;

                        local function BeamPlay(u545: userdata, u546: any, u547: any, u548: any) -- Line: 4556
                            -- upvalues: Utility (ref)
                            task.spawn(function() -- Line: 4557
                                -- upvalues: u545 (copy), u546 (ref), u548 (ref), Utility (ref), u547 (copy)
                                for _, descendant in pairs(u545:GetDescendants()) do
                                    if descendant:IsA("Beam") and descendant:GetAttribute("Play") == true then
                                        local Width0 = descendant.Width0;
                                        local Width1 = descendant.Width1;
                                        descendant.Width0 = 0;
                                        descendant.Width1 = 0;
                                        descendant.Enabled = true;
                                        u546 = u546 * math.random(75, 125) / 100;
                                        u548 = u548 * math.random(75, 125) / 100;
                                        Utility.Tween(descendant, TweenInfo.new(u546, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                            Width0 = Width0,
                                            Width1 = Width1
                                        });
                                        task.delay(u546 + u547, function() -- Line: 4569
                                            -- upvalues: Utility (ref), descendant (copy), u548 (ref)
                                            Utility.Tween(descendant, TweenInfo.new(u548, Enum.EasingStyle.Linear), {
                                                Width0 = 0,
                                                Width1 = 0
                                            });
                                            task.delay(u548, function() -- Line: 4571
                                                -- upvalues: descendant (ref)
                                                descendant.Enabled = false;
                                            end);
                                        end);
                                    end;
                                end;
                            end);
                        end;

                        local u549 = SpinMoveVfx.SpinBeam:Clone();
                        u549.Parent = workspace.Thrown;
                        Utility.Debris(u549, 0.5);
                        local u550 = 20;
                        local u551 = 0.5;
                        task.spawn(function() -- Line: 4540
                            -- upvalues: u549 (copy), u550 (copy), u551 (copy)
                            local u552 = nil;
                            u552 = game:GetService("RunService").Heartbeat:Connect(function(p553) -- Line: 4542
                                -- upvalues: u549 (ref), u552 (ref), u550 (ref)
                                if not (u549 and (not u549 or u549.Parent)) then
                                    return u552:Disconnect();
                                end;

                                local v554 = u549;
                                v554.CFrame = v554.CFrame * CFrame.Angles(0, math.rad(u550 * p553 * 100), 0);
                            end);
                            task.delay(u551, function() -- Line: 4550
                                -- upvalues: u552 (ref)
                                u552:Disconnect();
                            end);
                        end);
                        local u555 = 0.1;
                        local u556 = 0.3;
                        local u557 = 0.1;
                        task.spawn(function() -- Line: 4557
                            -- upvalues: u549 (copy), u555 (ref), u556 (ref), Utility (ref), u557 (copy)
                            for _, descendant in pairs(u549:GetDescendants()) do
                                if descendant:IsA("Beam") and descendant:GetAttribute("Play") == true then
                                    local Width0 = descendant.Width0;
                                    local Width1 = descendant.Width1;
                                    descendant.Width0 = 0;
                                    descendant.Width1 = 0;
                                    descendant.Enabled = true;
                                    u555 = u555 * math.random(75, 125) / 100;
                                    u556 = u556 * math.random(75, 125) / 100;
                                    Utility.Tween(descendant, TweenInfo.new(u555, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                        Width0 = Width0,
                                        Width1 = Width1
                                    });
                                    task.delay(u555 + u557, function() -- Line: 4569
                                        -- upvalues: Utility (ref), descendant (copy), u556 (ref)
                                        Utility.Tween(descendant, TweenInfo.new(u556, Enum.EasingStyle.Linear), {
                                            Width0 = 0,
                                            Width1 = 0
                                        });
                                        task.delay(u556, function() -- Line: 4571
                                            -- upvalues: descendant (ref)
                                            descendant.Enabled = false;
                                        end);
                                    end);
                                end;
                            end;
                        end);
                        local v558 = Utility.Highlight(Char, {
                            OutlineTransparency = 1,
                            FillColor = Color3.fromRGB(255, 25, 25)
                        });
                        Utility.Debris(v558, 0.5);
                        Utility.Tween(v558, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            FillTransparency = 1,
                            FillColor = Color3.fromRGB(0, 0, 0)
                        });
                    end);
                end;

                if p522.Trails then
                    local u559 = RootFX.Trails:Clone();
                    u559.Parent = Char["Right Arm"];
                    task.delay(1.275, function() -- Line: 4600
                        -- upvalues: Utility (copy), u559 (copy)
                        Utility.ToggleVFX(u559, false);
                    end);
                    Utility.Debris(u559, 1.4249999999999998);
                    local u560 = RootFX.Trails:Clone();
                    u560.Parent = Char["Left Arm"];
                    task.delay(1.275, function() -- Line: 4607
                        -- upvalues: Utility (copy), u560 (copy)
                        Utility.ToggleVFX(u560, false);
                    end);
                    Utility.Debris(u560, 1.4249999999999998);
                    local u561 = RootFX.Trails:Clone();
                    u561.Parent = Char["Right Leg"];
                    task.delay(1.275, function() -- Line: 4614
                        -- upvalues: Utility (copy), u561 (copy)
                        Utility.ToggleVFX(u561, false);
                    end);
                    Utility.Debris(u561, 1.4249999999999998);
                    local u562 = RootFX.Trails:Clone();
                    u562.Parent = Char["Left Leg"];
                    task.delay(1.275, function() -- Line: 4621
                        -- upvalues: Utility (copy), u562 (copy)
                        Utility.ToggleVFX(u562, false);
                    end);
                    Utility.Debris(u562, 1.4249999999999998);
                end;

                return CONTINUE;
            end,

            MonsterMove = function(p563, p564, p565, p566) -- Line: 4632, Name: MonsterMove
                -- upvalues: CONTINUE (copy)
                local MonsterMoveTest = game.ReplicatedStorage.Resources.MonsterMoveTest;
                local Char = p563.Char;
                local Torso = Char.Torso;
                local Utility = require(game.ReplicatedStorage.Utility);
                local PrimaryPart = Char.PrimaryPart;
                local workspace_Thrown = workspace.Thrown;
                (function() -- Line: 4644, Name: Skill
                    -- upvalues: MonsterMoveTest (copy), workspace_Thrown (copy), Torso (copy), Utility (copy), PrimaryPart (copy)
                    local RootFX = MonsterMoveTest.RootFX;
                    local u567 = MonsterMoveTest.SwingFX:Clone();
                    u567.Parent = workspace_Thrown;
                    u567.CFrame = Torso.CFrame;
                    Utility.Emit(u567);
                    Utility.Debris(u567, 1);
                    task.delay(0.29, function() -- Line: 4653
                        -- upvalues: u567 (copy), Torso (ref), RootFX (copy), PrimaryPart (ref), Utility (ref), MonsterMoveTest (ref), workspace_Thrown (ref)
                        u567.CFrame = Torso.CFrame;
                        local v568 = RootFX.HitStart:Clone();
                        v568.Parent = PrimaryPart;
                        Utility.Emit(v568);
                        Utility.Debris(v568, 1);
                        local v569 = MonsterMoveTest.HitFX:Clone();
                        v569.Parent = workspace_Thrown;
                        Utility.Emit(v569);
                        Utility.Debris(v569, 1);
                        Utility.vfxTween(v569.Main, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out));
                        Utility.vfxTween(v569.Ring, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out));
                        Utility.vfxTween(v569.Wind1, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                        Utility.vfxTween(v569.Wind2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                        task.delay(0.3, function() -- Line: 4671
                            -- upvalues: u567 (ref), Torso (ref)
                            u567.CFrame = Torso.CFrame;
                        end);
                    end);
                    task.delay(0.6, function() -- Line: 4676
                        -- upvalues: RootFX (copy), Torso (ref), Utility (ref)
                        local v570 = RootFX.Spin:Clone();
                        v570.Parent = Torso;
                        Utility.Emit(v570);
                        Utility.Debris(v570, 1);
                    end);
                    task.delay(0.967, function() -- Line: 4683
                        -- upvalues: MonsterMoveTest (ref), workspace_Thrown (ref), PrimaryPart (ref), Utility (ref)
                        local v571 = MonsterMoveTest.Slams:Clone();
                        v571.Parent = workspace_Thrown;
                        v571.Massless = true;
                        v571.Anchored = false;
                        v571.CFrame = PrimaryPart.CFrame;
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = PrimaryPart;
                        Weld.Part1 = v571;
                        Weld.Parent = v571;
                        Utility.Emit(v571);
                        Utility.Debris(v571, 4);
                        task.delay(1.916, function() -- Line: 4700
                            -- upvalues: MonsterMoveTest (ref), PrimaryPart (ref), workspace_Thrown (ref), Utility (ref)
                            local v572 = MonsterMoveTest.FinalSlamFX:Clone();

                            for _, descendant in pairs(v572:GetDescendants()) do
                                if descendant:IsA("Part") or descendant:IsA("MeshPart") then
                                    local Attribute = descendant:GetAttribute("Offset");

                                    if descendant:IsA("MeshPart") then
                                        Attribute = Attribute * CFrame.new(0, 1, 0);
                                    end;

                                    descendant.CFrame = PrimaryPart.CFrame * Attribute;
                                end;
                            end;

                            v572.Parent = workspace_Thrown;
                            Utility.Debris(v572, 5);
                            Utility.Emit(v572);
                            Utility.vfxTween(v572.Wind1, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                            Utility.vfxTween(v572.Wind2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                            Utility.vfxTween(v572.WindDecal, TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out));
                            Utility.vfxTween(v572.Shockwave, TweenInfo.new(0.45, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out));
                            Utility.vfxTween(v572.Shockwave2, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
                            Utility.vfxTween(v572.Ring1, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
                            Utility.vfxTween(v572.Ring2, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out));
                        end);
                    end);
                end)();

                return CONTINUE;
            end,

            MovePlayer = function(p573, p574, p575, p576) -- Line: 4740, Name: MovePlayer
                -- upvalues: CONTINUE (copy)
                local Char = p573.Char;

                if tostring(Char) ~= tostring(game.Players.LocalPlayer.Character) then
                    Char:SetPrimaryPartCFrame(CFrame.new(100000000, 100000000, 100000000));
                end;

                return CONTINUE;
            end,

            HeavyKick = function(u577, p578, p579, p580) -- Line: 4752, Name: HeavyKick
                -- upvalues: smartEmit (copy), CONTINUE (copy)
                local Char = u577.Char;
                local v581 = nil;

                for _, v in pairs(Char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == u577.Anim then
                        v581 = v;
                        break;
                    end;
                end;

                if v581 then
                    local function giveObject(p582, p583) -- Line: 4771
                        local v584 = p582:Clone();
                        game.Debris:AddItem(v584, 30);

                        if not v584:IsA("Attachment") then
                            v584.Parent = workspace.Thrown;
                        end;

                        local v585 = p583 or {};

                        if v585.cleanup then
                            table.insert(v585.cleanup, v584);
                        end;

                        if v585.cframe then
                            local v586 = v585.char or v585.Char;

                            if v586 then
                                v584.CFrame = v586.PrimaryPart.CFrame * v585.cframe;

                                return v584;
                            end;

                            v584:Destroy("");
                        end;

                        return v584;
                    end;

                    local function emitParticles(p587, p588) -- Line: 4800
                        -- upvalues: smartEmit (ref)
                        local v589 = p588 or {};

                        for _, descendant in pairs(p587:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                local v590 = descendant:GetAttribute("EmitCount") or 1;

                                if v589.NerfFor == game.Players.LocalPlayer.Character then
                                    v590 = v590 / v589.NerfAmount;
                                end;

                                smartEmit(descendant, v590);
                            end;
                        end;
                    end;

                    local function folderInstance(p591) -- Line: 4817
                        -- upvalues: giveObject (copy)
                        local cleanup = p591.cleanup;
                        local v592 = giveObject(p591.folder);
                        game.Debris:AddItem(v592, p591.deletetime or 10);
                        table.insert(cleanup, v592);
                        local v593 = p591.root or game.Players.LocalPlayer.Character.PrimaryPart;

                        if p591.Char then
                            local _ = p591.Char.PrimaryPart;
                            v593 = p591.Char.PrimaryPart;
                        end;

                        if p591.setcframes then
                            local CFrame2 = v593.CFrame;

                            for _, descendant in pairs(v592:GetDescendants()) do
                                if descendant:IsA("Part") or descendant:IsA("MeshPart") then
                                    local Attribute = descendant:GetAttribute("Distance");

                                    if Attribute == nil then
                                        Attribute = descendant:GetAttribute("Dist");
                                    end;

                                    descendant.CFrame = CFrame2 * Attribute;
                                end;

                                if descendant:IsA("ParticleEmitter") or (descendant:IsA("Light") or descendant:IsA("Trail")) then
                                    table.insert(cleanup, descendant);
                                end;
                            end;
                        end;

                        return v592;
                    end;

                    local _ = u577.Bind;
                    local u594 = {};
                    local HeavyKick = game.ReplicatedStorage.Resources.HeavyKick;
                    local u595 = giveObject(HeavyKick.HeavyLegTrail, {
                        cleanup = u594
                    });
                    local meshemit = require(game.ReplicatedStorage.Resources.LegacyReplication.meshemit);
                    game.Debris:AddItem(u595, 2);
                    local v596 = u595:FindFirstChildOfClass("Motor6D");
                    v596.Parent = Char["Right Leg"];
                    v596.Part0 = Char["Right Leg"];
                    v596.Part1 = u595;
                    game.Debris:AddItem(v596, 2);

                    local function setRay(p597, p598) -- Line: 4932
                        local shared_ray_ret = shared.ray({
                            dir = Vector3.new(0, -100, 0),
                            orig = p597.Position
                        });

                        if shared_ray_ret then
                            for _, v in pairs(p598 or p597:GetDescendants()) do
                                if v:IsA("ParticleEmitter") and tostring(v) == "smoke" then
                                    v.Color = ColorSequence.new(shared_ray_ret.Color);
                                end;
                            end;
                        end;
                    end;

                    local function hit() -- Line: 4946
                        -- upvalues: folderInstance (copy), HeavyKick (copy), u594 (copy), Char (copy), meshemit (copy), giveObject (copy), setRay (copy), smartEmit (ref)
                        wait(0.15);

                        for _, child in folderInstance({
                            setcframes = true,
                            deletetime = 3,
                            tempweld = true,
                            folder = HeavyKick.heavy_slide,
                            cleanup = u594,
                            root = Char.PrimaryPart
                        }):GetChildren() do
                            meshemit(child.Start);
                        end;

                        giveObject(HeavyKick.Slide, {
                            smokeray = true,
                            cleanup = u594,
                            char = Char,
                            cframe = HeavyKick.Slide:GetAttribute("Dist")
                        });
                        local v599 = HeavyKick.Slide:Clone();
                        v599.Parent = workspace.Thrown;
                        v599.Anchored = true;
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };
                        local v600 = workspace:Raycast(Char.Torso.Position, Vector3.new(0, -100, 0), RaycastParams_new_ret);

                        if v600 then
                            v599.CFrame = CFrame.new(v600.Position) * CFrame.new(0, 0.35, 0);
                            v599.Transparency = 1;
                        end;

                        local v601 = {};

                        for _, descendant in pairs(v599:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                table.insert(v601, descendant);
                            end;
                        end;

                        setRay(v599, v601);
                        game.Debris:AddItem(v599, 2);

                        for _, v in pairs(v601) do
                            if v:IsA("ParticleEmitter") then
                                smartEmit(v, v:GetAttribute("EmitCount"));

                                if v:GetAttribute("EmitDuration") then
                                    task.spawn(function() -- Line: 5008
                                        -- upvalues: v (copy)
                                        v.Enabled = true;
                                        task.wait(v:GetAttribute("EmitDuration"));
                                        v.Enabled = false;
                                    end);
                                end;
                            end;
                        end;
                    end;

                    for i, v in pairs(u577.kick and {
                        vfxmarker = function() -- Line: 4874
                            -- upvalues: u595 (copy)
                            for _, descendant in pairs(u595:GetDescendants()) do
                                if descendant:IsA("Trail") then
                                    task.spawn(function() -- Line: 4877
                                        -- upvalues: descendant (copy)
                                        descendant.Enabled = true;
                                        task.wait(0.5);
                                        descendant.Enabled = false;
                                    end);
                                end;
                            end;
                        end,

                        hit = function() -- Line: 4886
                            -- upvalues: giveObject (copy), HeavyKick (copy), u594 (copy), Char (copy), emitParticles (copy), folderInstance (copy), meshemit (copy)
                            local v602 = giveObject(HeavyKick.HeavySwing, {
                                cleanup = u594,
                                char = Char,
                                cframe = HeavyKick.HeavySwing:GetAttribute("Dist")
                            });
                            game.Debris:AddItem(v602, 4);
                            emitParticles(v602);
                            local HitHeavy = Char:WaitForChild("HitHeavy", 0.5);

                            if not HitHeavy then
                                return;
                            end;

                            local v603 = folderInstance({
                                setcframes = true,
                                deletetime = 3,
                                folder = HeavyKick.heavy_hit,
                                Char = Char,
                                cleanup = u594
                            });
                            local Magnitude = (Char.PrimaryPart.Position - HitHeavy.Value.PrimaryPart.Position).Magnitude;

                            for _, child in v603:GetChildren() do
                                meshemit(child.Start);
                            end;

                            local v604 = giveObject(HeavyKick.HeavyHit, {
                                cleanup = u594,
                                char = Char,
                                cframe = HeavyKick.HeavyHit:GetAttribute("Dist")
                            });
                            v604.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, 0, -Magnitude);
                            game.Debris:AddItem(v604, 4);
                            emitParticles(v604);
                        end
                    } or {
                        hit = function() -- Line: 5019
                            -- upvalues: hit (copy)
                            hit();
                        end
                    }) do
                        local u605 = nil;
                        u605 = v581:GetMarkerReachedSignal(i):Connect(function() -- Line: 5033
                            -- upvalues: u577 (copy), u605 (ref), v (copy)
                            if u577.kick then
                                u605:Disconnect();
                            end;

                            return v();
                        end);
                        task.delay(5, function() -- Line: 5042
                            -- upvalues: u605 (ref)
                            if u605 then
                                return u605:Disconnect();
                            end;
                        end);
                    end;

                    return CONTINUE;
                end;
            end,

            EmoteFriends = function(u606, p607, p608, p609) -- Line: 5053, Name: EmoteFriends
                -- upvalues: cs (copy), CONTINUE (copy)
                local Bind = u606.Bind;
                local Character = u606.Character;

                for _, v in pairs(cs:GetTagged("bffsclone" .. Character.Name)) do
                    v:Destroy();
                end;

                Bind:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 5061
                    -- upvalues: Bind (copy), cs (ref), Character (copy)
                    if not Bind.Parent then
                        for _, v in pairs(cs:GetTagged("bffsclone" .. Character.Name)) do
                            v:Destroy();
                        end;
                    end;
                end);

                for i, v in pairs(u606.Friends) do
                    local u610 = game.ReplicatedStorage.Resources.Clone_Rig:Clone();

                    if not u610 then
                        return;
                    end;

                    if not Bind.Parent then
                        return;
                    end;

                    local HumanoidDescriptionFromUserId = game.Players:GetHumanoidDescriptionFromUserId(v);
                    u610:SetPrimaryPartCFrame(CFrame.new(2000000000, 2000000000, 2000000000));
                    u610.Parent = workspace.Thrown;
                    u610.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                    u610.Humanoid:ApplyDescription(HumanoidDescriptionFromUserId);
                    u610.Humanoid.PlatformStand = true;
                    Character:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 5085
                        -- upvalues: u610 (copy)
                        if u610 and u610.Parent then
                            u610:Destroy();
                        end;
                    end);

                    local function fix() -- Line: 5088
                        -- upvalues: u610 (copy)
                        for _, descendant in pairs(u610:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CanCollide = false;
                                descendant.CanTouch = false;
                                descendant.CanQuery = false;
                                descendant.CollisionGroup = "untouchable";
                                descendant.Massless = true;
                                descendant.Anchored = false;
                            end;
                        end;
                    end;

                    fix();
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = Character.PrimaryPart;
                    Weld.Part1 = u610.PrimaryPart;
                    Weld.Parent = Character;
                    u610.Destroying:Once(function() -- Line: 5106
                        -- upvalues: Weld (copy)
                        Weld:Destroy();
                    end);
                    cs:AddTag(u610, "bffsclone" .. Character.Name);

                    if not Character.Parent then
                        u610:Destroy();

                        return;
                    end;

                    if u606.WeldOffset then
                        Weld.C0 = u606.WeldOffset[i];
                    end;

                    local function panim(p611) -- Line: 5114
                        -- upvalues: u610 (copy)
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://" .. p611;

                        return u610.Humanoid:LoadAnimation(Animation);
                    end;

                    local u612;

                    if u606.InCharge then
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://" .. (i == 1 and 139077815007756 or (i == 2 and 100402412134349 or false));
                        u612 = u610.Humanoid:LoadAnimation(Animation);
                    else
                        u612 = nil;
                    end;

                    if u606.Animation then
                        local Animation = u606.Animation;
                        local Animation2 = Instance.new("Animation");
                        Animation2.AnimationId = "rbxassetid://" .. Animation;
                        u612 = u610.Humanoid:LoadAnimation(Animation2);
                    end;

                    u612:Play();
                    spawn(function() -- Line: 5132
                        -- upvalues: Character (copy), u606 (copy), u612 (ref)
                        for _, v2 in pairs(Character.Humanoid:GetPlayingAnimationTracks()) do
                            if tostring(v2.Animation.AnimationId) == "rbxassetid://" .. (u606.Animation or u606.AnimSent) then
                                u612.TimePosition = v2.TimePosition;

                                return;
                            end;
                        end;
                    end);

                    if not Bind.Parent then
                        game:GetService("Debris"):AddItem(u610, 0);
                    end;

                    local Emotes = game.ReplicatedStorage.Emotes;

                    if u606.InCharge then
                        if i == 1 then
                            local v613 = Emotes.GunHandle:Clone();
                            v613:SetAttribute("EmoteProperty", true);
                            local Motor6D = v613.Motor6D;
                            Motor6D:SetAttribute("EmoteProperty", true);
                            Motor6D.Part0 = u610["Right Arm"];
                            Motor6D.Part1 = v613;
                            Motor6D.Parent = u610["Right Arm"];
                            Motor6D.Name = "Motor6D";
                            v613.Name = "Handle";
                            v613.Parent = u610["Left Arm"];
                            local v614 = Emotes.GunHandle3:Clone();
                            v614:SetAttribute("EmoteProperty", true);
                            local Motor6D2 = v614.Motor6D;
                            Motor6D2:SetAttribute("EmoteProperty", true);
                            Motor6D2.Part0 = u610["Left Arm"];
                            Motor6D2.Part1 = v614;
                            Motor6D2.Parent = u610["Left Arm"];
                            Motor6D2.Name = "Motor6D";
                            v614.Name = "Mesh";
                            v614.Parent = u610["Left Arm"];
                        else
                            local v615 = Emotes.GunHandle2:Clone();
                            v615:SetAttribute("EmoteProperty", true);
                            local Motor6D = v615.Motor6D;
                            Motor6D.Part0 = u610["Left Arm"];
                            Motor6D.Part1 = v615;
                            Motor6D.Parent = u610["Left Arm"];
                            Motor6D.Name = "Motor6D";
                            v615.Name = "Handle";
                            v615.Parent = u610["Right Arm"];
                        end;

                        fix();
                    end;
                end;

                return CONTINUE;
            end
        };
    end)(),
    (function(...) -- Line: 5203
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;

        return {
            DeadlySliceFinisher = function(p616, p617, p618, p619) -- Line: 5214, Name: DeadlySliceFinisher
                -- upvalues: Lib (copy), CONTINUE (copy)
                local Char = p616.Char;
                local Target = p616.Target;
                local PrimaryPart = Char.PrimaryPart;
                local Character = game.Players.LocalPlayer.Character;
                local u620 = Character == Char and true or Character == Target;
                local u621 = nil;
                local u622 = nil;

                local function _(u623) -- Line: 5230
                    task.delay(10, function() -- Line: 5231
                        -- upvalues: u623 (copy)
                        if u623 and u623.Parent then
                            u623:Destroy("");
                        end;
                    end);
                end;

                local u624;

                if u620 then
                    u624 = Character.Humanoid.Health <= 0 and function() -- Line: 5254
                    end or shared.CutsceneEvent({
                        Anim = 125516476904316,
                        AnimSentBypass = true,
                        ActualPart = "camera",
                        NoLerpAfter = true,
                        TweenFovBack = 0.25,
                        Char = p618,
                        Offset = CFrame.new(
                            1.58818665e-22,
                            -3,
                            0,
                            -1,
                            -5.2939556e-23,
                            -1.50995803e-7,
                            -5.2939556e-23,
                            1,
                            -7.99365048e-30,
                            1.50995803e-7,
                            0,
                            -1
                        ),
                        From = PrimaryPart,
                        SpecificRig = game.ReplicatedStorage.Emotes.VFX.Assets.CamRigWithLetterBoxNewYer
                    });
                    task.delay(2.5, function() -- Line: 5259
                        -- upvalues: u621 (ref), Target (copy)
                        u621 = require(game.ReplicatedStorage.Destruction).RideKeep(Target.Torso.Position);
                    end);
                else
                    u624 = nil;
                end;

                local _ = Target.PrimaryPart;

                for _, v in pairs({ "rbxassetid://73546326433915", "rbxassetid://115791555939536" }) do
                    local v625 = v == "rbxassetid://115791555939536" and Char.Torso or Target.Torso;
                    local u626 = nil;

                    if v625 == Target.Torso then
                        task.delay(5.4, function() -- Line: 5271
                            -- upvalues: Target (copy), u626 (ref)
                            if not (Target and Target.Parent) then
                                return;
                            end;

                            u626.Parent = Target.Torso;
                        end);
                    end;

                    local v627;

                    if u620 then
                        v625 = game.Players.LocalPlayer.PlayerGui;
                        v627 = true;
                    else
                        v627 = false;
                    end;

                    u626 = shared.sfx({
                        RollOffMaxDistance = 140,
                        SoundId = v,
                        Parent = v625,
                        Volume = v627 and 4 or 7
                    });
                    u626:Play();
                end;

                if game.Players.LocalPlayer.Character == Char or game.Players.LocalPlayer.Character == Target then
                    local Random_new_ret = Random.new();
                    local TweenService = game:GetService("TweenService");
                    game:GetService("PhysicsService");
                    local DeadlySliceVfx = game.ReplicatedStorage.Resources.DeadlySliceVfx;
                    local library = require(game.ReplicatedStorage.library);
                    require(game.ReplicatedStorage.Helper);
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local math_random_ret = math.random(1, 10000);

                    for _, v in pairs({ Char, Target }) do
                        v:SetAttribute("DeadlySeed", math_random_ret);
                    end;

                    local function check() -- Line: 5317
                        -- upvalues: Target (copy), math_random_ret (copy)
                        if Target:GetAttribute("DeadlySeed") ~= math_random_ret then
                            return false;
                        end;
                    end;

                    local PlayAttachment = library.PlayAttachment;
                    local Maid = library.Maid;
                    local PlayTween = library.PlayTween;
                    local _ = library.CamShake;
                    local _ = library.PlayFlipBook;
                    local dtwait = library.dtwait;
                    local EFP = library.EFP;
                    local PlayMesh = library.PlayMesh;
                    local _ = library.Impact;
                    local _ = library.GlassLight;
                    local RaiseZIndex = library.RaiseZIndex;
                    local Able = library.Able;
                    local LifeScale = library.LifeScale;
                    local QuickFX = library.QuickFX;
                    local _ = library.QuickWeld;
                    local _ = library.Yield;
                    local _ = library.ProcessPart;
                    local _ = library.WeldObject;
                    local _ = library.Bezier;
                    require(game.ReplicatedStorage.MeshFlipbooks);
                    local u628 = setmetatable({}, Skill);
                    u628._maid = Maid.new();
                    local u629 = -50;
                    task.spawn(function() -- Line: 5350, Name: FirstEvent
                        -- upvalues: u620 (copy), Char (copy), DeadlySliceVfx (copy), Target (copy), u622 (ref), u628 (copy), PrimaryPart (copy), u629 (ref), dtwait (copy), PlayTween (copy), EFP (copy), TweenService (copy), QuickFX (copy), Target (copy), LifeScale (copy), PlayAttachment (copy), Lib (ref), Random_new_ret (copy), workspace_CurrentCamera (copy), PlayMesh (copy), RaiseZIndex (copy), Able (copy), u624 (ref), u621 (ref)
                        local u630 = { "rbxassetid://78829529462860", "rbxassetid://120808892907244", "rbxassetid://86124011359382", "rbxassetid://126054238389431", "rbxassetid://92944029904848", "rbxassetid://125307062520014", "rbxassetid://114871560091714", "rbxassetid://120957235239130", "rbxassetid://75433043398925", "rbxassetid://124726391032695" };
                        local u631 = { "rbxassetid://100164142981532", "rbxassetid://90956005578359", "rbxassetid://123844549162836", "rbxassetid://71840581267612", "rbxassetid://85078201001525", "rbxassetid://117544070915551", "rbxassetid://136631277897580", "rbxassetid://125260566565867", "rbxassetid://133030638087781" };
                        local u632 = { "rbxassetid://105146893269759", "rbxassetid://89320826714948", "rbxassetid://139704101340021", "rbxassetid://121871912979572", "rbxassetid://125196521347501", "rbxassetid://81990429162288", "rbxassetid://78300669619644", "rbxassetid://91477695478825", "rbxassetid://93111076289715", "rbxassetid://131520906261808", "rbxassetid://113262007072771", "rbxassetid://134215054643154", "rbxassetid://73102676317632", "rbxassetid://111386964325209", "rbxassetid://80273970978783", "rbxassetid://80111174000447", "rbxassetid://91277744750919", "rbxassetid://127352795547951", "rbxassetid://119320745592542", "rbxassetid://114124302206220", "rbxassetid://98691128717489", "rbxassetid://135728033737626", "rbxassetid://104159784926131", "rbxassetid://120294615664423", "rbxassetid://71763439965554", "rbxassetid://78306992053009", "rbxassetid://101102662704315", "rbxassetid://127378292440219", "rbxassetid://89108031392899" };
                        local u633 = { "rbxassetid://106876775476779", "rbxassetid://98601178475924", "rbxassetid://130022997660304", "rbxassetid://72445302671135", "rbxassetid://83954382140123", "rbxassetid://74672058410070", "rbxassetid://125430808897024", "rbxassetid://81055624834267", "rbxassetid://111621155311097", "rbxassetid://72600843685265", "rbxassetid://72714334977350", "rbxassetid://139967848503657", "rbxassetid://115556278249622", "rbxassetid://103181575476422", "rbxassetid://112478715887426", "rbxassetid://137110125832401" };
                        spawn(function() -- Line: 5426
                            -- upvalues: u620 (ref), u633 (copy), u632 (copy), u631 (copy), u630 (copy), Char (ref)
                            if not workspace:GetAttribute("ez2") and u620 then
                                workspace:SetAttribute("ez2", true);
                                local v634 = {};

                                for _, v in pairs(u633, u632, u631, u630) do
                                    table.insert(v634, v);
                                end;

                                local Part = Instance.new("Part");
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: Part (copy)
                                    if Part and Part.Parent then
                                        Part:Destroy("");
                                    end;
                                end);
                                Part.Name = "DecalPart";
                                Part.Anchored = true;
                                Part.Transparency = 1;
                                Part.CanCollide = false;
                                Part.CanQuery = false;
                                Part.CanTouch = false;
                                Part.CFrame = Char.Torso.CFrame * CFrame.new(0, -10, 0);
                                Part.Parent = Char;
                                game.Debris:AddItem(Part, 15);

                                for _, v in pairs(v634) do
                                    local Decal = Instance.new("Decal");
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: Decal (copy)
                                        if Decal and Decal.Parent then
                                            Decal:Destroy("");
                                        end;
                                    end);
                                    Decal.Parent = Part;
                                    Decal.Transparency = 0;
                                    Decal.Texture = v;
                                    task.wait(0.0065);
                                end;
                            end;
                        end);
                        local u635 = {};

                        if u620 then
                            for _, v in pairs({ DeadlySliceVfx.Impact, DeadlySliceVfx.ImpactBefore }) do
                                local u636 = v:Clone();
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: u636 (copy)
                                    if u636 and u636.Parent then
                                        u636:Destroy("");
                                    end;
                                end);
                                u636.Enabled = true;
                                u636.Parent = game.Players.LocalPlayer.PlayerGui;

                                for _, descendant in pairs(u636:GetDescendants()) do
                                    if descendant:IsA("ImageLabel") then
                                        descendant.Size = UDim2.new(0, 1, 0, 1);
                                        descendant.Visible = true;
                                        descendant.Position = UDim2.new(0, 0, 0, 0);
                                        descendant.ImageTransparency = 0;
                                    end;
                                end;

                                table.insert(u635, u636);
                            end;
                        end;

                        task.spawn(function() -- Line: 5488
                            -- upvalues: u620 (ref), Target (ref), u622 (ref), u628 (ref), DeadlySliceVfx (ref), PrimaryPart (ref), u629 (ref), dtwait (ref), Char (ref), PlayTween (ref), EFP (ref), TweenService (ref), QuickFX (ref), Target (ref), LifeScale (ref), PlayAttachment (ref), Lib (ref), Random_new_ret (ref), workspace_CurrentCamera (ref), u632 (copy), PlayMesh (ref), u633 (copy), RaiseZIndex (ref), Able (ref)
                            task.delay(2.5, function() -- Line: 5494
                                -- upvalues: u620 (ref), Target (ref), u622 (ref), u628 (ref), DeadlySliceVfx (ref), PrimaryPart (ref), u629 (ref), dtwait (ref)
                                if not u620 then
                                    return;
                                end;

                                local Part = Instance.new("Part");
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: Part (copy)
                                    if Part and Part.Parent then
                                        Part:Destroy("");
                                    end;
                                end);
                                Part.Size = Vector3.new(150, 150, 150);
                                Part.Anchored = true;
                                Part.CanQuery = false;
                                Part.CanTouch = false;
                                Part.CanCollide = false;
                                Part.CFrame = Target.PrimaryPart.CFrame;
                                Part.Parent = workspace.Thrown;
                                Part.Transparency = 1;
                                Part.CastShadow = false;
                                game.Debris:AddItem(Part, 10);
                                local OverlapParams_new_ret = OverlapParams.new();
                                OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                                OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Live };
                                local PartsInPart = workspace:GetPartsInPart(Part, OverlapParams_new_ret);
                                local u637 = {};
                                (function(p638) -- Line: 5523, Name: set
                                    -- upvalues: u637 (copy), PartsInPart (copy)
                                    if p638 == 0 then
                                        for i, v in pairs(u637) do
                                            i.Transparency = v;
                                        end;

                                        return;
                                    end;

                                    for _, v in pairs(PartsInPart) do
                                        if v:IsA("BasePart") then
                                            u637[v] = v:GetAttribute("HiddenTransparency") or v.Transparency;
                                            v.Transparency = p638;
                                        end;
                                    end;
                                end)(1);
                                u622 = u628._maid:give(DeadlySliceVfx.RealBackground:Clone());
                                local u639 = u622;
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: u639 (copy)
                                    if u639 and u639.Parent then
                                        u639:Destroy("");
                                    end;
                                end);
                                u622:PivotTo(PrimaryPart.CFrame * CFrame.new(50, -PrimaryPart.Size.Y * 1.5, -80 - u629, 1, 0, 0, 0, 1, 0, 0, 0, 1));
                                u622.Parent = workspace.Thrown;
                                local Destruction = require(game.ReplicatedStorage.Destruction);
                                local u640, v641 = Destruction.RideOf(PrimaryPart);
                                local u642 = nil;

                                if u640 and v641 then
                                    local u643 = v641:ToObjectSpace(u622:GetPivot());
                                    local u644 = 0;
                                    local OverlapParams_new_ret2 = OverlapParams.new();
                                    OverlapParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
                                    OverlapParams_new_ret2.FilterDescendantsInstances = { workspace.Live, workspace.Thrown, workspace.CurrentCamera };
                                    u642 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 5555
                                        -- upvalues: Destruction (copy), u640 (copy), u622 (ref), u642 (ref), u643 (copy), u644 (ref), Target (ref), Part (copy), OverlapParams_new_ret2 (copy), u637 (copy)
                                        local v645 = Destruction.RideFrame(u640);

                                        if not (v645 and u622.Parent) then
                                            u642:Disconnect();

                                            return;
                                        end;

                                        u622:PivotTo(v645 * u643);

                                        if u644 <= os.clock() and Target.PrimaryPart then
                                            u644 = os.clock() + 0.2;
                                            Part.CFrame = Target.PrimaryPart.CFrame;

                                            for _, v in workspace:GetPartsInPart(Part, OverlapParams_new_ret2) do
                                                if v:IsA("BasePart") and (u637[v] == nil and v.Transparency < 1) then
                                                    u637[v] = v.Transparency;
                                                    v.Transparency = 1;
                                                end;
                                            end;
                                        end;
                                    end);
                                end;

                                dtwait(2.95);

                                if u642 then
                                    u642:Disconnect();
                                end;

                                u622:Destroy();

                                for i, v in pairs(u637) do
                                    i.Transparency = v;
                                end;
                            end);
                            task.delay(0.3, function() -- Line: 5585
                                -- upvalues: Char (ref), u628 (ref), DeadlySliceVfx (ref), dtwait (ref), PlayTween (ref)
                                local v646 = Char["#KATANAWEAPON"]["Cube.001"];
                                local u647 = u628._maid:give(DeadlySliceVfx.BladeStuff:Clone());
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: u647 (copy)
                                    if u647 and u647.Parent then
                                        u647:Destroy("");
                                    end;
                                end);

                                for _, child in pairs(u647:GetChildren()) do
                                    local v648 = u628._maid:give(child);
                                    v648.Parent = v646;
                                    game.Debris:AddItem(v648, 2);
                                end;

                                dtwait(0.6);

                                for _, descendant in pairs(v646:GetDescendants()) do
                                    if descendant:IsA("Trail") then
                                        PlayTween(descendant, {
                                            Time = 0.2,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                            }
                                        });
                                        game.Debris:AddItem(descendant, 0.2);
                                    end;
                                end;

                                dtwait(1.4);
                                local v649 = Char["#KATANAWEAPON"]["Cube.001"];
                                local u650 = u628._maid:give(DeadlySliceVfx.BladeStuff:Clone());
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: u650 (copy)
                                    if u650 and u650.Parent then
                                        u650:Destroy("");
                                    end;
                                end);

                                for _, child in pairs(u650:GetChildren()) do
                                    local v651 = u628._maid:give(child);
                                    v651.Parent = v649;
                                    game.Debris:AddItem(v651, 2);
                                end;

                                dtwait(0.5);

                                for _, descendant in pairs(v649:GetDescendants()) do
                                    if descendant:IsA("Trail") then
                                        PlayTween(descendant, {
                                            Time = 0.2,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                            }
                                        });
                                        game.Debris:AddItem(descendant, 0.2);
                                    end;
                                end;
                            end);
                            task.spawn(function() -- Line: 5626
                                -- upvalues: dtwait (ref), u620 (ref), u628 (ref), DeadlySliceVfx (ref), PrimaryPart (ref), u629 (ref), EFP (ref), TweenService (ref), QuickFX (ref), Target (ref), LifeScale (ref), PlayAttachment (ref), PlayTween (ref), Lib (ref), Char (ref), Random_new_ret (ref), workspace_CurrentCamera (ref), u632 (ref), PlayMesh (ref), u633 (ref), u622 (ref), RaiseZIndex (ref), Able (ref)
                                dtwait(0.65);
                                local u652 = {};
                                local u653;

                                if u620 then
                                    u653 = u628._maid:give(DeadlySliceVfx.BeamSlash:Clone());
                                    local u654 = u653;
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u654 (copy)
                                        if u654 and u654.Parent then
                                            u654:Destroy("");
                                        end;
                                    end);
                                    u653:PivotTo(PrimaryPart.CFrame * CFrame.Angles(0, -0.4363323129985824, 0) * CFrame.new(-5, -1, -60 - u629) * CFrame.Angles(0, 1.5707963267948966, 0));
                                    u653.Parent = EFP;

                                    for _, descendant in pairs(u653:GetDescendants()) do
                                        if descendant:IsA("Beam") then
                                            if descendant.Name == "Beam" then
                                                u652[descendant] = {
                                                    Width0 = descendant.Width0 * 0.4,
                                                    Width1 = descendant.Width1 * 0.1
                                                };
                                                descendant.Width0 = 50;
                                                descendant.Width1 = 50;
                                                TweenService:Create(descendant, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {
                                                    TextureSpeed = descendant.TextureSpeed * 0.1,
                                                    Width0 = u652[descendant].Width0,
                                                    Width1 = u652[descendant].Width1
                                                }):Play();
                                            elseif descendant.Name == "Contrast2" then
                                                u652[descendant] = {
                                                    Width0 = descendant.Width0 * 1,
                                                    Width1 = descendant.Width1 * 1
                                                };
                                                descendant.Width0 = 50;
                                                descendant.Width1 = 50;
                                            else
                                                u652[descendant] = {
                                                    Width0 = descendant.Width0 * 0.4,
                                                    Width1 = descendant.Width1 * 0.1
                                                };
                                                descendant.Width0 = 50;
                                                descendant.Width1 = 50;
                                                TweenService:Create(descendant, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {
                                                    TextureSpeed = descendant.TextureSpeed * 0.01,
                                                    Width0 = u652[descendant].Width0,
                                                    Width1 = u652[descendant].Width1
                                                }):Play();
                                            end;
                                        end;
                                    end;
                                else
                                    u653 = nil;
                                end;

                                local u655 = QuickFX({
                                    FX = DeadlySliceVfx.AHAH,
                                    Maid = u628._maid,
                                    Anchor = Target.Torso.CFrame * CFrame.Angles(0, 0, 1.5707963267948966)
                                });
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: u655 (copy)
                                    if u655 and u655.Parent then
                                        u655:Destroy("");
                                    end;
                                end);
                                LifeScale({
                                    Scale = 0.5,
                                    FX = u655
                                });
                                PlayAttachment(u655);

                                if u620 then
                                    local CFrame2 = u653.beam0["22"].CFrame;
                                    u653.beam0["22"].CFrame = u653.beam0["11"].CFrame;
                                    TweenService:Create(u653.beam0["22"], TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                                        CFrame = CFrame2 * CFrame.new(-35, 0, 0)
                                    }):Play();
                                    TweenService:Create(u653.beam0["11"], TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                                        CFrame = u653.beam0["11"].CFrame * CFrame.new(5, 0, 0)
                                    }):Play();
                                    game.Debris:AddItem(u653, 5);
                                    task.delay(1.8, function() -- Line: 5695
                                        -- upvalues: u653 (ref), PlayTween (ref)
                                        for _, descendant in pairs(u653:GetDescendants()) do
                                            if descendant:IsA("Beam") then
                                                PlayTween(descendant, {
                                                    Time = 0.2,
                                                    EasingStyle = "Sine",
                                                    Goal = {
                                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                                    }
                                                });
                                                game.Debris:AddItem(descendant, 0.2);
                                            end;
                                        end;
                                    end);
                                end;

                                local u656 = {};
                                task.spawn(function() -- Line: 5709
                                    -- upvalues: u656 (copy), dtwait (ref)
                                    local v657 = tick();

                                    while tick() - v657 < 3 do
                                        for _, v in pairs(u656) do
                                            if v:IsA("Model") then
                                                if v.Name == "WindTest" then
                                                    v:PivotTo(v:GetPivot() * CFrame.Angles(0.10471975511965978, 0, 0));
                                                elseif v.Name == "FirstColdTest3" then
                                                    v:PivotTo(v:GetPivot() * CFrame.Angles(0.10471975511965978, 0, 0));
                                                end;
                                            end;
                                        end;

                                        dtwait(0.01);
                                    end;
                                end);
                                local v658 = {
                                    FX = DeadlySliceVfx.WindTest,
                                    Maid = u628._maid
                                };
                                local v659 = Lib.getTorsoCF(Char) * CFrame.new(0, 0, -5) * CFrame.Angles(0, -1.5707963267948966, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret2 = math.random(0, 360);
                                v658.Anchor = v659 * CFrame_Angles(math.rad(math_random_ret2), 0, 0);
                                local u660 = QuickFX(v658);
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: u660 (copy)
                                    if u660 and u660.Parent then
                                        u660:Destroy("");
                                    end;
                                end);
                                u660:ScaleTo(u660:GetScale() * Random_new_ret:NextNumber(0.9, 1.1) * 1);
                                game.Debris:AddItem(u660, 1.5);
                                table.insert(u656, u660);

                                for _, descendant in pairs(u660:GetDescendants()) do
                                    if descendant:IsA("Decal") then
                                        local Transparency = descendant.Transparency;
                                        descendant.Transparency = 1;
                                        TweenService:Create(descendant, TweenInfo.new(0.30000000000000004, Enum.EasingStyle.Sine), {
                                            Transparency = Transparency
                                        }):Play();
                                        task.delay(0.315, function() -- Line: 5737
                                            -- upvalues: TweenService (ref), descendant (copy)
                                            TweenService:Create(descendant, TweenInfo.new(0.44999999999999996, Enum.EasingStyle.Sine), {
                                                Transparency = 1
                                            }):Play();
                                        end);
                                    elseif descendant:IsA("SpecialMesh") then
                                        TweenService:Create(descendant, TweenInfo.new(0.75, Enum.EasingStyle.Sine), {
                                            Scale = descendant.Scale + Vector3.new(5, 0, 15)
                                        }):Play();
                                    end;
                                end;

                                for i = 1, 2 do
                                    local v661 = {
                                        FX = DeadlySliceVfx.FirstColdTest3,
                                        Maid = u628._maid
                                    };
                                    local v662 = Lib.getTorsoCF(Char) * CFrame.new(0, 0, -5) * CFrame.Angles(0, -1.5707963267948966, 0);
                                    local CFrame_Angles2 = CFrame.Angles;
                                    local math_random_ret3 = math.random(0, 360);
                                    v661.Anchor = v662 * CFrame_Angles2(math.rad(math_random_ret3), 0, 0);
                                    local u663 = QuickFX(v661);
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u663 (copy)
                                        if u663 and u663.Parent then
                                            u663:Destroy("");
                                        end;
                                    end);
                                    u663:ScaleTo(u663:GetScale() * Random_new_ret:NextNumber(0.9, 1.1) * 1);
                                    game.Debris:AddItem(u663, 1.5);
                                    table.insert(u656, u663);
                                    local _ = i;

                                    for _, descendant in pairs(u663:GetDescendants()) do
                                        if descendant:IsA("Decal") then
                                            local Transparency = descendant.Transparency;
                                            descendant.Transparency = 1;
                                            TweenService:Create(descendant, TweenInfo.new(0.06, Enum.EasingStyle.Sine), {
                                                Transparency = Transparency
                                            }):Play();
                                            task.delay(0.063, function() -- Line: 5759
                                                -- upvalues: TweenService (ref), descendant (copy)
                                                TweenService:Create(descendant, TweenInfo.new(0.09, Enum.EasingStyle.Sine), {
                                                    Transparency = 1
                                                }):Play();
                                            end);
                                        elseif descendant:IsA("SpecialMesh") then
                                            TweenService:Create(descendant, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                                                Scale = descendant.Scale + Vector3.new(5, 0, -25)
                                            }):Play();
                                        end;
                                    end;

                                    dtwait(0.02);
                                end;

                                if u620 then
                                    local u664 = QuickFX({
                                        FX = DeadlySliceVfx.BlackIn,
                                        Maid = u628._maid,
                                        Anchor = CFrame.new(0, 0, 0)
                                    });
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u664 (copy)
                                        if u664 and u664.Parent then
                                            u664:Destroy("");
                                        end;
                                    end);
                                    LifeScale({
                                        Scale = 0.85,
                                        FX = u664
                                    });
                                    PlayAttachment(u664);
                                    task.spawn(function() -- Line: 5778
                                        -- upvalues: u664 (copy), workspace_CurrentCamera (ref)
                                        local v665 = tick();
                                        u664:PivotTo(workspace_CurrentCamera.CFrame:Lerp(workspace_CurrentCamera.CFrame * CFrame.new(0, 0, -8), 1));

                                        while tick() - v665 < 2.8 do
                                            u664:PivotTo(workspace_CurrentCamera.CFrame:Lerp(workspace_CurrentCamera.CFrame * CFrame.new(0, 0, -4), 0.9));
                                            game:GetService("RunService").RenderStepped:Wait();
                                        end;
                                    end);
                                end;

                                dtwait(0.75);

                                for i = 1, 1 do
                                    local u666 = DeadlySliceVfx.flare:Clone();
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u666 (copy)
                                        if u666 and u666.Parent then
                                            u666:Destroy("");
                                        end;
                                    end);
                                    local Mesh = u666.Mesh;
                                    Mesh.Scale = Mesh.Scale * 4;
                                    local v667 = PrimaryPart.CFrame * CFrame.new(0, -0.1, -56 - u629);
                                    local CFrame_Angles2 = CFrame.Angles;
                                    local math_random_ret3 = math.random(0, 20);
                                    u666:PivotTo(v667 * CFrame_Angles2(0, math.rad(math_random_ret3), 0));
                                    u666.Parent = EFP;
                                    game.Debris:AddItem(u666, 10);
                                    local _ = Random_new_ret:NextInteger(1, 2) == 1;
                                    task.spawn(function() -- Line: 5810
                                        -- upvalues: u632 (ref), u666 (copy), dtwait (ref)
                                        for i2 = 1, #u632, 2 do
                                            local v668 = u632[i2];

                                            if v668 then
                                                u666.Decal.Texture = v668;
                                            end;

                                            dtwait(0.01);
                                            local _ = i2;
                                        end;

                                        u666:Destroy();
                                    end);
                                    dtwait(0.2);
                                    local _ = i;
                                end;

                                local u669 = Char["#KATANAWEAPON"]["Cube.001"];
                                local u670 = u628._maid:give(DeadlySliceVfx.BladeStuff2:Clone());
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: u670 (copy)
                                    if u670 and u670.Parent then
                                        u670:Destroy("");
                                    end;
                                end);

                                for _, child in pairs(u670:GetChildren()) do
                                    local v671 = u628._maid:give(child);
                                    v671.Parent = u669;
                                    game.Debris:AddItem(v671, 2);
                                end;

                                task.delay(0.3, function() -- Line: 5833
                                    -- upvalues: u652 (copy), TweenService (ref), dtwait (ref), u653 (ref), u628 (ref), Target (ref), Char (ref)
                                    for i, _ in pairs(u652) do
                                        if i.Name == "SlashStay" then
                                            task.delay(0.1, function() -- Line: 5841
                                                -- upvalues: TweenService (ref), i (copy), dtwait (ref)
                                                TweenService:Create(i, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                                    ZOffset = 3.1,
                                                    Width0 = 5,
                                                    Width1 = 5
                                                }):Play();
                                                dtwait(0.1);
                                            end);
                                        elseif i.Name == "Contrast" then
                                            TweenService:Create(i, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                                Width0 = 20,
                                                Width1 = 20
                                            }):Play();
                                        elseif i.Name == "Contrast2" then
                                            i.Width0 = 0;
                                            i.Width1 = 0;
                                            TweenService:Create(i, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                                Width0 = 5,
                                                Width1 = 10
                                            }):Play();
                                        else
                                            TweenService:Create(i, TweenInfo.new(1.1, Enum.EasingStyle.Sine), {
                                                Width0 = 1300,
                                                Width1 = 1300
                                            }):Play();
                                        end;
                                    end;

                                    if u653 and u653.Parent then
                                        TweenService:Create(u653.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
                                            CFrame = u653.PrimaryPart.CFrame * CFrame.new(0, 0, -15) * CFrame.Angles(0, 1.1344640137963142, 0)
                                        }):Play();
                                        u653.beam0["11"].Contrast.Enabled = true;
                                        u653.beam0["11"].Contrast2.Enabled = true;
                                        u653.beam0["11"].Enabled.Enabled = false;
                                        TweenService:Create(u653.beam0["11"], TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                                            CFrame = u653.beam0["11"].CFrame * CFrame.new(25, 0, 0)
                                        }):Play();
                                    end;

                                    local u672 = u628._maid:give(Instance.new("Highlight"));
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u672 (copy)
                                        if u672 and u672.Parent then
                                            u672:Destroy("");
                                        end;
                                    end);
                                    u672.FillTransparency = 0;
                                    u672.FillColor = Color3.new(0, 0, 0);
                                    u672.OutlineTransparency = 1;
                                    u672.Parent = Target;
                                    TweenService:Create(u672, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                        FillTransparency = 1
                                    }):Play();
                                    game.Debris:AddItem(u672, 0.2);
                                    dtwait(0.1);
                                    local u673 = u628._maid:give(Instance.new("Highlight"));
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u673 (copy)
                                        if u673 and u673.Parent then
                                            u673:Destroy("");
                                        end;
                                    end);
                                    u673.FillTransparency = 1;
                                    u673.FillColor = Color3.new(0, 0, 0);
                                    u673.OutlineTransparency = 1;
                                    TweenService:Create(u673, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                        FillTransparency = 0
                                    }):Play();
                                    u673.Parent = Char;
                                    game.Debris:AddItem(u673, 0.3);

                                    if u652 then
                                        for i, _ in pairs(u652) do
                                            if i.Name == "SlashStay" then
                                                task.delay(0.1, function() -- Line: 5902
                                                    -- upvalues: TweenService (ref), i (copy), dtwait (ref)
                                                    TweenService:Create(i, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                                        ZOffset = 3.1,
                                                        Width0 = 2,
                                                        Width1 = 2
                                                    }):Play();
                                                    dtwait(0.1);
                                                end);
                                            elseif i.Name == "Contrast" then
                                                TweenService:Create(i, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                                    Width0 = 2,
                                                    Width1 = 2
                                                }):Play();
                                            elseif i.Name ~= "Contrast2" then
                                                TweenService:Create(i, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                                    Width0 = 1,
                                                    Width1 = 1
                                                }):Play();
                                            end;
                                        end;
                                    end;

                                    dtwait(0.2);
                                end);
                                task.spawn(function() -- Line: 5924
                                    -- upvalues: dtwait (ref), u653 (ref), u628 (ref), TweenService (ref), Random_new_ret (ref), DeadlySliceVfx (ref), PlayMesh (ref), PrimaryPart (ref), u629 (ref)
                                    dtwait(0.75);

                                    if u653 then
                                        u653:Destroy();
                                    end;

                                    local u674 = u628._maid:give(Instance.new("NumberValue"));
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u674 (copy)
                                        if u674 and u674.Parent then
                                            u674:Destroy("");
                                        end;
                                    end);
                                    u674.Value = 1;
                                    TweenService:Create(u674, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                                        Value = 0.3
                                    }):Play();

                                    for i = 1, 6 do
                                        local v675 = Random_new_ret:NextNumber(0, 360);
                                        local u676 = DeadlySliceVfx.SLAP:Clone();
                                        task.delay(10, function() -- Line: 5231
                                            -- upvalues: u676 (copy)
                                            if u676 and u676.Parent then
                                                u676:Destroy("");
                                            end;
                                        end);
                                        u676:ScaleTo((i / 10 + 1) * 0.3);
                                        TweenService:Create(u676.Start.Decal, TweenInfo.new(0.25 * u674.Value, Enum.EasingStyle.Quad), {
                                            Color3 = Color3.fromRGB(0, 0, 0)
                                        }):Play();
                                        PlayMesh({
                                            EndT = 0,
                                            Model = u676,
                                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -55 - u629) * CFrame.Angles(0, 0, (math.rad(v675))),
                                            Info = TweenInfo.new(0.05 * u674.Value, Enum.EasingStyle.Quad)
                                        });
                                        dtwait(0.03 * u674.Value);
                                        local _ = i;
                                    end;
                                end);
                                task.spawn(function() -- Line: 5953
                                    -- upvalues: u628 (ref), DeadlySliceVfx (ref), PrimaryPart (ref), u629 (ref), u669 (copy), u633 (ref), dtwait (ref), EFP (ref), PlayTween (ref), TweenService (ref), QuickFX (ref), LifeScale (ref), PlayAttachment (ref), u620 (ref), workspace_CurrentCamera (ref), Char (ref), Target (ref), u622 (ref), RaiseZIndex (ref), Able (ref)
                                    task.delay(0.5, function() -- Line: 5954
                                        -- upvalues: u628 (ref), DeadlySliceVfx (ref), PrimaryPart (ref), u629 (ref), u669 (ref), u633 (ref), dtwait (ref), EFP (ref), PlayTween (ref), TweenService (ref)
                                        local u677 = u628._maid:give(DeadlySliceVfx.BeamSword:Clone());
                                        task.delay(10, function() -- Line: 5231
                                            -- upvalues: u677 (copy)
                                            if u677 and u677.Parent then
                                                u677:Destroy("");
                                            end;
                                        end);
                                        u677:PivotTo(PrimaryPart.CFrame * CFrame.new(0, 1, -50 - u629) * CFrame.Angles(-0.7853981633974483, 0, 0));
                                        u677.PrimaryPart.A1.CFrame = u677.PrimaryPart.A1.CFrame * CFrame.new(0, 0, -2);
                                        u677.PrimaryPart.A1.Parent = u669;
                                        local v678 = {};

                                        for _, descendant in pairs(u677:GetDescendants()) do
                                            if descendant:IsA("Beam") then
                                                v678[descendant] = {
                                                    T = descendant.Transparency,
                                                    W0 = descendant.Width0,
                                                    W1 = descendant.Width1
                                                };
                                                descendant.Width0 = 0;
                                                descendant.Width1 = 0;
                                                descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                                            end;
                                        end;

                                        task.spawn(function() -- Line: 5972
                                            -- upvalues: u633 (ref), dtwait (ref)
                                            for i = 1, #u633, 2 do
                                                local _ = u633[i];
                                                dtwait(0.01);
                                                local _ = i;
                                            end;
                                        end);
                                        u677.Parent = EFP;
                                        game.Debris:AddItem(u677, 1);

                                        for i, v in pairs(v678) do
                                            PlayTween(i, {
                                                Time = 0.1,
                                                EasingStyle = "Quad",
                                                Goal = {
                                                    Width0 = v.W0,
                                                    Width1 = v.W1
                                                }
                                            });
                                            PlayTween(i, {
                                                Time = 0.5,
                                                EasingStyle = "Sine",
                                                Goal = {
                                                    Transparency = v.T
                                                }
                                            });
                                        end;

                                        dtwait(0.2);

                                        for i, v in pairs(v678) do
                                            PlayTween(i, {
                                                Time = 0.1,
                                                EasingStyle = "Quad",
                                                Goal = {
                                                    Width0 = v.W0 * 5,
                                                    Width1 = v.W1 * 5
                                                }
                                            });
                                        end;

                                        dtwait(0.3);

                                        for i, _ in pairs(v678) do
                                            TweenService:Create(i, TweenInfo.new(0.2), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                        end;
                                    end);
                                    dtwait(0.85);
                                    local u679 = QuickFX({
                                        FX = DeadlySliceVfx.MaybeGlow,
                                        Maid = u628._maid,
                                        Anchor = PrimaryPart.CFrame * CFrame.new(11, 0, -68 - u629) * CFrame.Angles(0, 1.5707963267948966, 0)
                                    });
                                    u679:ScaleTo(1);
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u679 (copy)
                                        if u679 and u679.Parent then
                                            u679:Destroy("");
                                        end;
                                    end);
                                    LifeScale({
                                        Scale = 0.5,
                                        FX = u679
                                    });
                                    PlayAttachment(u679);
                                    dtwait(0.05);
                                    u679:Destroy();
                                    local u680;

                                    if u620 then
                                        u680 = QuickFX({
                                            FX = DeadlySliceVfx.AllBlack,
                                            Maid = u628._maid,
                                            Anchor = workspace_CurrentCamera.CFrame * CFrame.new(5, 0, -51 - u629) * CFrame.Angles(-1.5707963267948966, 0, 0)
                                        });
                                        task.delay(10, function() -- Line: 5231
                                            -- upvalues: u680 (copy)
                                            if u680 and u680.Parent then
                                                u680:Destroy("");
                                            end;
                                        end);
                                        LifeScale({
                                            Scale = 0.5,
                                            FX = u680
                                        });
                                        PlayAttachment(u680);
                                    else
                                        u680 = nil;
                                    end;

                                    local u681 = {};
                                    local u682 = {};

                                    for _, descendant in pairs(Char:GetDescendants()) do
                                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                            u681[descendant] = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                            local u683 = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                            task.delay(0.15, function() -- Line: 6038
                                                -- upvalues: descendant (copy), u683 (copy)
                                                descendant.Transparency = u683;
                                            end);
                                            descendant.Transparency = 1;
                                        end;

                                        if descendant:IsA("ParticleEmitter") then
                                            u682[descendant] = descendant.Enabled;
                                            descendant.Enabled = false;
                                        end;
                                    end;

                                    for _, descendant in pairs(Target:GetDescendants()) do
                                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                            u681[descendant] = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                            descendant.Transparency = 1;
                                        end;

                                        if descendant:IsA("ParticleEmitter") then
                                            u682[descendant] = descendant.Enabled;
                                            descendant.Enabled = false;
                                        end;
                                    end;

                                    task.delay(0.15, function() -- Line: 6063
                                        -- upvalues: u681 (copy), u682 (copy)
                                        spawn(function() -- Line: 6064
                                            -- upvalues: u681 (ref)
                                            for i, v in pairs(u681) do
                                                i.Transparency = v;
                                            end;
                                        end);

                                        for i, v in pairs(u682) do
                                            i.Enabled = v;
                                        end;
                                    end);
                                    dtwait(0.15);
                                    local u684 = u628._maid:give(Instance.new("Highlight"));
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u684 (copy)
                                        if u684 and u684.Parent then
                                            u684:Destroy("");
                                        end;
                                    end);
                                    u684.FillTransparency = 0;
                                    u684.FillColor = Color3.new(1, 1, 1);
                                    u684.OutlineTransparency = 1;
                                    u684.Parent = Target;
                                    game.Debris:AddItem(u684, 2.5);
                                    local u685 = u628._maid:give(Instance.new("Highlight"));
                                    u685.FillTransparency = 0;
                                    u685.FillColor = Color3.new(1, 1, 1);
                                    u685.OutlineTransparency = 1;
                                    u685.Parent = Char;
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u685 (copy)
                                        if u685 and u685.Parent then
                                            u685:Destroy("");
                                        end;
                                    end);
                                    game.Debris:AddItem(u685, 2.5);

                                    if u680 then
                                        for _, descendant in pairs(u680:GetDescendants()) do
                                            if descendant:IsA("Beam") then
                                                TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                                    Width0 = 0,
                                                    Width1 = 0
                                                }):Play();
                                            end;
                                        end;
                                    end;

                                    local u686 = QuickFX({
                                        FX = DeadlySliceVfx.Stars,
                                        Maid = u628._maid,
                                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -68 - u629) * CFrame.Angles(0, 0, 0)
                                    });
                                    PlayAttachment(u686);
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u686 (copy)
                                        if u686 and u686.Parent then
                                            u686:Destroy("");
                                        end;
                                    end);
                                    dtwait(0.2);
                                    local u687 = QuickFX({
                                        FX = DeadlySliceVfx.ParticleSequence,
                                        Maid = u628._maid,
                                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -68 - u629) * CFrame.Angles(0, 1.5707963267948966, 0)
                                    });
                                    LifeScale({
                                        Scale = 1.5,
                                        FX = u687.Part.Attachment1
                                    });
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u687 (copy)
                                        if u687 and u687.Parent then
                                            u687:Destroy("");
                                        end;
                                    end);

                                    for _, descendant in pairs(u687:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            local Attribute = descendant:GetAttribute("EmitDelay");

                                            if Attribute then
                                                descendant:SetAttribute("EmitDelay", Attribute * 0.5);
                                            end;
                                        end;
                                    end;

                                    PlayAttachment(u687);
                                    local u688 = { Color3.fromRGB(21, 255, 68), Color3.fromRGB(66, 164, 255), Color3.fromRGB(255, 0, 0) };
                                    local u689 = {};

                                    local function CloneChar(u690) -- Line: 6130
                                        -- upvalues: u628 (ref), TweenService (ref), u688 (copy), u689 (copy), EFP (ref)
                                        local u691 = u628._maid:give(Instance.new("NumberValue"));
                                        u691.Value = 0;
                                        local u692 = {};
                                        local v693 = {};

                                        if not (u690 and (workspace.Live:FindFirstChild((tostring(u690))) and u690:FindFirstChildOfClass("Humanoid"))) then
                                            return;
                                        end;

                                        for _, v in pairs(u690.Humanoid:GetPlayingAnimationTracks()) do
                                            v693[v.Animation.AnimationId] = v.TimePosition;
                                        end;

                                        for i = 1, 3 do
                                            local u694 = u628._maid:give(u690:Clone());
                                            task.delay(10, function() -- Line: 5231
                                                -- upvalues: u694 (copy)
                                                if u694 and u694.Parent then
                                                    u694:Destroy("");
                                                end;
                                            end);
                                            local v695 = i;

                                            for _, descendant in pairs(u694:GetDescendants()) do
                                                if descendant:IsA("Script") or descendant:IsA("LocalScript") then
                                                    descendant:Destroy("");
                                                end;
                                            end;

                                            u694:SetPrimaryPartCFrame(u690:GetPivot());
                                            TweenService:Create(u694.Highlight, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                                FillColor = u688[v695]
                                            }):Play();
                                            u694.Highlight.FillTransparency = v695 * 0.2 * 1 * -5000;
                                            table.insert(u689, u694.Highlight);
                                            table.insert(u692, u694);

                                            for _, child in pairs(u694:GetChildren()) do
                                                if child:IsA("Model") then
                                                    child:Destroy();
                                                end;
                                            end;

                                            u694.Parent = EFP;
                                            game.Debris:AddItem(u694, 0.75);

                                            for i2, v in pairs(v693) do
                                                if i2 ~= "rbxassetid://0" then
                                                    local Animation = Instance.new("Animation");
                                                    Animation.AnimationId = i2;
                                                    game.Debris:AddItem(Animation, 10);
                                                    local v696 = u694.Humanoid:LoadAnimation(Animation);
                                                    v696:Play();
                                                    v696.TimePosition = v;
                                                end;
                                            end;
                                        end;

                                        u628._maid:giveTask(u691.Changed:Connect(function() -- Line: 6191
                                            -- upvalues: u692 (copy), u690 (copy), u691 (copy)
                                            for i, v in pairs(u692) do
                                                if v and (v.Parent and v.PrimaryPart) then
                                                    if u690 and (u690.Parent and (workspace.Live:FindFirstChild((tostring(u690))) and u690.PrimaryPart)) then
                                                        v:PivotTo(v:GetPivot():Lerp(u690.PrimaryPart.CFrame * CFrame.new(0, 0, -u691.Value + i * 2), 0.1));
                                                    end;
                                                else
                                                    u692[i] = nil;
                                                end;
                                            end;
                                        end));
                                        TweenService:Create(u691, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                            Value = 7
                                        }):Play();
                                        task.delay(0.2, function() -- Line: 6205
                                            -- upvalues: u692 (copy)
                                            for _, v in pairs(u692) do
                                                for _, child in pairs(v:GetChildren()) do
                                                    child:IsA("BasePart");
                                                end;
                                            end;
                                        end);
                                    end;

                                    dtwait(0.2);
                                    local u697 = QuickFX({
                                        FX = DeadlySliceVfx.SIDE,
                                        Maid = u628._maid,
                                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -68 - u629) * CFrame.Angles(0, 1.5707963267948966, 0)
                                    });
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u697 (copy)
                                        if u697 and u697.Parent then
                                            u697:Destroy("");
                                        end;
                                    end);

                                    for _, descendant in pairs(u697:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant.TimeScale = 0.1;
                                        end;
                                    end;

                                    local u698 = nil;
                                    task.spawn(function() -- Line: 6233
                                        -- upvalues: CloneChar (copy), Char (ref), Target (ref), workspace_CurrentCamera (ref), PrimaryPart (ref), u620 (ref), u698 (ref), QuickFX (ref), DeadlySliceVfx (ref), u628 (ref), EFP (ref), u697 (copy), TweenService (ref), dtwait (ref)
                                        CloneChar(Char);
                                        CloneChar(Target);
                                        local CFrame2 = workspace_CurrentCamera.CFrame;
                                        local Destruction = require(game.ReplicatedStorage.Destruction);
                                        local u699, u700 = Destruction.RideOf(PrimaryPart);

                                        local function CurNow() -- Line: 6241
                                            -- upvalues: u699 (copy), u700 (copy), Destruction (copy), CFrame2 (copy)
                                            local v701 = u699 and u700 and Destruction.RideFrame(u699);

                                            return v701 and v701 * u700:Inverse() * CFrame2 or CFrame2;
                                        end;

                                        local FieldOfView = workspace_CurrentCamera.FieldOfView;

                                        local function Distort() -- Line: 6246
                                            -- upvalues: u620 (ref), u698 (ref), QuickFX (ref), DeadlySliceVfx (ref), u628 (ref), workspace_CurrentCamera (ref), EFP (ref), Char (ref), u697 (ref), TweenService (ref), FieldOfView (copy), u699 (copy), u700 (copy), Destruction (copy), CFrame2 (copy)
                                            if not u620 then
                                                return;
                                            end;

                                            u698 = QuickFX({
                                                FX = DeadlySliceVfx.Wall,
                                                Maid = u628._maid,
                                                Anchor = workspace_CurrentCamera.CFrame
                                            });
                                            u698.Parent = EFP;
                                            local u702 = u698;
                                            task.delay(10, function() -- Line: 5231
                                                -- upvalues: u702 (copy)
                                                if u702 and u702.Parent then
                                                    u702:Destroy("");
                                                end;
                                            end);
                                            game.Debris:AddItem(u698, 1);
                                            local u703 = u628._maid:give(Instance.new("NumberValue"));
                                            u703.Name = "Distorting";
                                            u703.Parent = Char;
                                            u703.Value = 1;
                                            game.Debris:AddItem(u703, 0.65);
                                            local u704 = u628._maid:give(Instance.new("NumberValue"));
                                            u704.Name = "Distorting";
                                            u704.Parent = Char;
                                            u704.Value = 1;
                                            game.Debris:AddItem(u704, 0.65);
                                            u697:ScaleTo(16);
                                            game:GetService("TweenService"):Create(u703, TweenInfo.new(0.48, Enum.EasingStyle.Quad), {
                                                Value = 0.05
                                            }):Play();
                                            game:GetService("TweenService"):Create(u704, TweenInfo.new(0.48, Enum.EasingStyle.Quad), {
                                                Value = 0.1
                                            }):Play();
                                            TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                                FieldOfView = 17
                                            }):Play();
                                            task.delay(0.5, function() -- Line: 6279
                                                -- upvalues: TweenService (ref), workspace_CurrentCamera (ref), FieldOfView (ref), u703 (copy), u704 (copy), u699 (ref), u700 (ref), Destruction (ref), CFrame2 (ref)
                                                TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.020000000000000004, Enum.EasingStyle.Sine), {
                                                    FieldOfView = FieldOfView
                                                }):Play();
                                                game:GetService("TweenService"):Create(u703, TweenInfo.new(0.04000000000000001, Enum.EasingStyle.Quad), {
                                                    Value = 1
                                                }):Play();
                                                game:GetService("TweenService"):Create(u704, TweenInfo.new(0.04000000000000001, Enum.EasingStyle.Quad), {
                                                    Value = 1
                                                }):Play();
                                                local v705 = u699 and u700 and Destruction.RideFrame(u699);
                                                workspace_CurrentCamera.CFrame = v705 and v705 * u700:Inverse() * CFrame2 or CFrame2;
                                            end);
                                            task.spawn(function() -- Line: 6287
                                                -- upvalues: u703 (copy), workspace_CurrentCamera (ref), u699 (ref), u700 (ref), Destruction (ref), CFrame2 (ref), u704 (copy), u698 (ref)
                                                local v706 = tick();

                                                while tick() - v706 < 1.2000000000000002 do
                                                    if u703.Value > 0.001 then
                                                        local v707 = u699 and u700 and Destruction.RideFrame(u699);
                                                        workspace_CurrentCamera.CoordinateFrame = (v707 and v707 * u700:Inverse() * CFrame2 or CFrame2) * CFrame.new(0, 0, (1 - u703.Value) * -28) * CFrame.new(0, 0, 0, u703.Value, 0, 0, 0, u703.Value * u704.Value, 0, 0, 0, 1);
                                                        u698:PivotTo(workspace_CurrentCamera.CFrame * CFrame.new(0, 35000, -100) * CFrame.Angles(1.5707963267948966, 0, 0));
                                                    end;

                                                    game:GetService("RunService").RenderStepped:Wait();
                                                end;
                                            end);
                                        end;

                                        dtwait(0.15);
                                        Distort();
                                    end);
                                    task.delay(0.2, function() -- Line: 6309
                                        -- upvalues: u697 (copy), TweenService (ref), u687 (copy), PlayTween (ref)
                                        for _, descendant in pairs(u697:GetDescendants()) do
                                            if descendant:IsA("ParticleEmitter") then
                                                TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                                                    TimeScale = 1
                                                }):Play();
                                            end;
                                        end;

                                        for _, descendant in pairs(u687:GetDescendants()) do
                                            if descendant:IsA("ParticleEmitter") then
                                                PlayTween(descendant, {
                                                    Time = 0.3,
                                                    EasingStyle = "Sine",
                                                    Goal = {
                                                        Color = ColorSequence.new(Color3.new(1, 1, 1))
                                                    }
                                                });
                                            end;
                                        end;
                                    end);
                                    task.delay(0.6, function() -- Line: 6327
                                        -- upvalues: u620 (ref), QuickFX (ref), DeadlySliceVfx (ref), u628 (ref), workspace_CurrentCamera (ref), LifeScale (ref), PlayAttachment (ref), TweenService (ref), u689 (copy), u697 (copy), u698 (ref), u622 (ref), u684 (copy), u685 (copy), PrimaryPart (ref), u629 (ref), RaiseZIndex (ref), dtwait (ref)
                                        local u708;

                                        if u620 then
                                            u708 = QuickFX({
                                                FX = DeadlySliceVfx.GlowBig,
                                                Maid = u628._maid,
                                                Anchor = workspace_CurrentCamera.CFrame * CFrame.new(0, 0, -51) * CFrame.Angles(-1.5707963267948966, 0, 0)
                                            });
                                            local u709 = u708;
                                            task.delay(10, function() -- Line: 5231
                                                -- upvalues: u709 (copy)
                                                if u709 and u709.Parent then
                                                    u709:Destroy("");
                                                end;
                                            end);
                                            LifeScale({
                                                Scale = 16.5,
                                                FX = u708
                                            });
                                            u708:ScaleTo(20);
                                            PlayAttachment(u708);
                                        else
                                            u708 = nil;
                                        end;

                                        local u710 = u628._maid:give(Instance.new("ColorCorrectionEffect"));
                                        task.delay(10, function() -- Line: 5231
                                            -- upvalues: u710 (copy)
                                            if u710 and u710.Parent then
                                                u710:Destroy("");
                                            end;
                                        end);

                                        if u620 then
                                            u710.Parent = game.Lighting;
                                        end;

                                        TweenService:Create(u710, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Brightness = 10
                                        }):Play();

                                        for _, v in pairs(u689) do
                                            v:Destroy();
                                        end;

                                        task.delay(0.11, function() -- Line: 6350
                                            -- upvalues: u697 (ref), u710 (copy), u698 (ref), u708 (ref), u622 (ref), u684 (ref), u685 (ref), QuickFX (ref), DeadlySliceVfx (ref), u628 (ref), PrimaryPart (ref), u629 (ref), LifeScale (ref), RaiseZIndex (ref), PlayAttachment (ref), TweenService (ref), dtwait (ref)
                                            u697:Destroy();

                                            if u710 then
                                                u710:Destroy();
                                            end;

                                            if u698 then
                                                u698:Destroy();
                                            end;

                                            if u708 then
                                                u708:Destroy();
                                            end;

                                            if u622 then
                                                u622.PrimaryPart.Color = Color3.new(1, 1, 1);

                                                for _, descendant in pairs(u622:GetDescendants()) do
                                                    if descendant:IsA("ParticleEmitter") then
                                                        descendant:Destroy();
                                                    elseif descendant:IsA("Beam") then
                                                        descendant.Enabled = true;
                                                    end;
                                                end;
                                            end;

                                            u684.FillColor = Color3.new(0, 0, 0);
                                            u685.FillColor = Color3.new(0, 0, 0);
                                            local u711 = QuickFX({
                                                FX = DeadlySliceVfx.BlackDots,
                                                Maid = u628._maid,
                                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -45 - u629) * CFrame.Angles(0, 1.5707963267948966, 0)
                                            });
                                            u711:ScaleTo(2);
                                            task.delay(10, function() -- Line: 5231
                                                -- upvalues: u711 (copy)
                                                if u711 and u711.Parent then
                                                    u711:Destroy("");
                                                end;
                                            end);
                                            LifeScale({
                                                Scale = 0.6,
                                                FX = u711
                                            });
                                            RaiseZIndex({
                                                Count = 6,
                                                FX = u711
                                            });
                                            PlayAttachment(u711);
                                            local u712 = QuickFX({
                                                FX = DeadlySliceVfx.BlackBeams,
                                                Maid = u628._maid,
                                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -65 - u629) * CFrame.Angles(0, 1.5707963267948966, 0)
                                            });
                                            u712:ScaleTo(2);
                                            task.delay(10, function() -- Line: 5231
                                                -- upvalues: u712 (copy)
                                                if u712 and u712.Parent then
                                                    u712:Destroy("");
                                                end;
                                            end);

                                            for _, descendant in pairs(u712:GetDescendants()) do
                                                if descendant:IsA("Beam") then
                                                    TweenService:Create(descendant, TweenInfo.new(0.01, Enum.EasingStyle.Exponential), {
                                                        Width0 = descendant.Width0 * 1.5,
                                                        Width1 = descendant.Width1 * 27
                                                    }):Play();
                                                end;
                                            end;

                                            dtwait(0.06);

                                            for _, descendant in pairs(u712:GetDescendants()) do
                                                if descendant:IsA("Beam") then
                                                    TweenService:Create(descendant, TweenInfo.new(0.45, Enum.EasingStyle.Elastic), {
                                                        Width0 = 0,
                                                        Width1 = 0
                                                    }):Play();
                                                end;
                                            end;

                                            dtwait(0.31);
                                        end);
                                    end);
                                    u697:ScaleTo(3);
                                    Able({
                                        On = true,
                                        FX = u697
                                    });
                                    dtwait(0.7);
                                    Able({
                                        On = false,
                                        FX = u697
                                    });
                                end);
                                dtwait(0.6);

                                for _, descendant in pairs(u669:GetDescendants()) do
                                    if descendant:IsA("Trail") then
                                        PlayTween(descendant, {
                                            Time = 0.2,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                            }
                                        });
                                        game.Debris:AddItem(descendant, 0.2);
                                    end;
                                end;
                            end);
                            dtwait(3.2);
                            local u713 = u628._maid:give(Instance.new("NumberValue"));
                            u713.Value = 2;
                            TweenService:Create(u713, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                                Value = 0.3
                            }):Play();
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u713 (copy)
                                if u713 and u713.Parent then
                                    u713:Destroy("");
                                end;
                            end);
                            task.spawn(function() -- Line: 6451
                                -- upvalues: Random_new_ret (ref), DeadlySliceVfx (ref), PlayMesh (ref), PrimaryPart (ref), u629 (ref), u713 (copy), dtwait (ref)
                                for i = 1, 20 do
                                    task.spawn(function() -- Line: 6454
                                        -- upvalues: Random_new_ret (ref), DeadlySliceVfx (ref), i (copy), PlayMesh (ref), PrimaryPart (ref), u629 (ref), u713 (ref), dtwait (ref)
                                        local u714 = Random_new_ret:NextNumber(0, 360);
                                        local u715 = DeadlySliceVfx.Cold:Clone();
                                        u715:ScaleTo(1);
                                        task.delay(10, function() -- Line: 5231
                                            -- upvalues: u715 (copy)
                                            if u715 and u715.Parent then
                                                u715:Destroy("");
                                            end;
                                        end);

                                        if i < 15 then
                                            PlayMesh({
                                                Model = u715,
                                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -55 - u629) * CFrame.Angles(-1.5707963267948966, math.rad(u714), 0),
                                                Info = TweenInfo.new(0.15 * u713.Value, Enum.EasingStyle.Quad)
                                            });
                                        else
                                            PlayMesh({
                                                EndT = 0,
                                                Model = u715,
                                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -55 - u629) * CFrame.Angles(-1.5707963267948966, math.rad(u714), 0),
                                                Info = TweenInfo.new(0.1 * u713.Value, Enum.EasingStyle.Quad)
                                            });
                                        end;

                                        local u716 = DeadlySliceVfx.Thingy2:Clone();
                                        task.delay(10, function() -- Line: 5231
                                            -- upvalues: u716 (copy)
                                            if u716 and u716.Parent then
                                                u716:Destroy("");
                                            end;
                                        end);
                                        u716:ScaleTo(1);
                                        PlayMesh({
                                            EndT = 0,
                                            Model = u716,
                                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -25 - u629) * CFrame.Angles(0, 0, (math.rad(u714))),
                                            Info = TweenInfo.new(0.1 * u713.Value, Enum.EasingStyle.Quad)
                                        });
                                        dtwait(0.05 * u713.Value);
                                        task.delay(0.13 * u713.Value, function() -- Line: 6477
                                            -- upvalues: DeadlySliceVfx (ref), PlayMesh (ref), PrimaryPart (ref), u629 (ref), u714 (copy), u713 (ref)
                                            local u717 = DeadlySliceVfx.Cold2:Clone();
                                            task.delay(10, function() -- Line: 5231
                                                -- upvalues: u717 (copy)
                                                if u717 and u717.Parent then
                                                    u717:Destroy("");
                                                end;
                                            end);
                                            u717:ScaleTo(1);
                                            PlayMesh({
                                                Model = u717,
                                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -90 - u629) * CFrame.Angles(-1.5707963267948966, math.rad(u714), 0),
                                                Info = TweenInfo.new(0.15 * u713.Value, Enum.EasingStyle.Quad)
                                            });
                                        end);
                                    end);
                                    dtwait(0.05 * u713.Value);
                                    local _ = i;
                                end;
                            end);
                            local u718 = DeadlySliceVfx.Thingy:Clone();
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u718 (copy)
                                if u718 and u718.Parent then
                                    u718:Destroy("");
                                end;
                            end);
                            u718:ScaleTo(1);
                            PlayMesh({
                                EndT = 0,
                                Model = u718,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -55 - u629) * CFrame.Angles(0, 0, 0),
                                Info = TweenInfo.new(0.1 * u713.Value, Enum.EasingStyle.Quad)
                            });
                            local u719 = DeadlySliceVfx.Thingy:Clone();
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u719 (copy)
                                if u719 and u719.Parent then
                                    u719:Destroy("");
                                end;
                            end);
                            u719:ScaleTo(1);
                            PlayMesh({
                                EndT = 1,
                                Model = u719,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -55 - u629) * CFrame.Angles(0, 0, 0),
                                Info = TweenInfo.new(0.14 * u713.Value, Enum.EasingStyle.Quad)
                            });
                        end);
                        task.spawn(function() -- Line: 6506
                            -- upvalues: dtwait (ref), DeadlySliceVfx (ref), TweenService (ref), PlayMesh (ref), PrimaryPart (ref), u629 (ref), QuickFX (ref), u628 (ref), u631 (copy), u630 (copy), Char (ref), Target (ref), Random_new_ret (ref), u622 (ref), u620 (ref), u635 (copy), u624 (ref), u621 (ref), PlayAttachment (ref), LifeScale (ref), Lib (ref)
                            dtwait(4.25);
                            local u720 = DeadlySliceVfx.Black:Clone();
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u720 (copy)
                                if u720 and u720.Parent then
                                    u720:Destroy("");
                                end;
                            end);
                            local Highlight = Instance.new("Highlight");
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: Highlight (copy)
                                if Highlight and Highlight.Parent then
                                    Highlight:Destroy("");
                                end;
                            end);
                            Highlight.FillTransparency = 1;
                            Highlight.OutlineTransparency = 1;
                            Highlight.FillColor = Color3.new(0, 0, 0);
                            TweenService:Create(Highlight, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                FillTransparency = 0.9
                            }):Play();
                            Highlight.Parent = u720.Start;
                            u720:ScaleTo(1);
                            PlayMesh({
                                EndT = 0,
                                T = 0.5,
                                Model = u720,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -50 - u629) * CFrame.Angles(-1.5707963267948966, 0, 0),
                                Info = TweenInfo.new(0.4, Enum.EasingStyle.Sine)
                            });
                            local u721 = QuickFX({
                                FX = DeadlySliceVfx.StickmanFlipbook,
                                Maid = u628._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -60 - u629)
                            });
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u721 (copy)
                                if u721 and u721.Parent then
                                    u721:Destroy("");
                                end;
                            end);
                            local Highlight2 = Instance.new("Highlight");
                            Highlight2.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                            Highlight2.FillTransparency = 1;
                            Highlight2.FillColor = Color3.fromRGB(255, 0, 0);
                            Highlight2.OutlineTransparency = 1;
                            Highlight2.OutlineColor = Color3.fromRGB(255, 255, 255);
                            Highlight2.Parent = u721;
                            local big = u721.big;
                            local small = u721.small;
                            task.delay(0.01, function() -- Line: 6541
                                -- upvalues: u631 (ref), big (copy), dtwait (ref)
                                task.spawn(function() -- Line: 6542
                                    -- upvalues: u631 (ref), big (ref), dtwait (ref)
                                    for i = 1, #u631 do
                                        local v722 = u631[i];

                                        if v722 then
                                            big.Decal.Texture = v722;
                                        end;

                                        dtwait(0.02);
                                        local _ = i;
                                    end;

                                    big:Destroy();
                                end);
                            end);
                            task.spawn(function() -- Line: 6553
                                -- upvalues: u630 (ref), small (copy), dtwait (ref)
                                for i = 1, #u630 do
                                    local v723 = u630[i];

                                    if v723 then
                                        small.Decal.Texture = v723;
                                    end;

                                    dtwait(0.02);
                                    local _ = i;
                                end;

                                small:Destroy();
                            end);
                            dtwait(0.25);
                            local u724 = DeadlySliceVfx.Black2:Clone();
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u724 (copy)
                                if u724 and u724.Parent then
                                    u724:Destroy("");
                                end;
                            end);
                            local Highlight3 = Instance.new("Highlight");
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: Highlight3 (copy)
                                if Highlight3 and Highlight3.Parent then
                                    Highlight3:Destroy("");
                                end;
                            end);
                            Highlight3.FillTransparency = 1;
                            Highlight3.OutlineTransparency = 1;
                            Highlight3.FillColor = Color3.new(0, 0, 0);
                            TweenService:Create(Highlight3, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                FillTransparency = 0.9
                            }):Play();
                            Highlight3.Parent = u724.Start;
                            u724:ScaleTo(1);
                            PlayMesh({
                                EndT = 1,
                                T = 0,
                                Model = u724,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -60 - u629) * CFrame.Angles(-1.5707963267948966, 0, 0),
                                Info = TweenInfo.new(0.5, Enum.EasingStyle.Sine)
                            });
                            local u725 = nil;
                            task.delay(0.25, function() -- Line: 6582
                                -- upvalues: u725 (ref), QuickFX (ref), DeadlySliceVfx (ref), u628 (ref), PrimaryPart (ref), u629 (ref), TweenService (ref), Char (ref), Target (ref)
                                u725 = QuickFX({
                                    FX = DeadlySliceVfx.BlackBeams,
                                    Maid = u628._maid,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -3, -65 - u629) * CFrame.Angles(0.2617993877991494, 1.5707963267948966, 0)
                                });
                                local u726 = u725;
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: u726 (copy)
                                    if u726 and u726.Parent then
                                        u726:Destroy("");
                                    end;
                                end);
                                u725:ScaleTo(2);

                                for _, descendant in pairs(u725:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Elastic), {
                                            Width0 = descendant.Width0 * 1.5,
                                            Width1 = descendant.Width1 * 147
                                        }):Play();
                                    end;
                                end;

                                game.Debris:AddItem(u725, 0.2);
                                Char.Highlight.FillColor = Color3.fromRGB(255, 255, 255);
                                Target.Highlight.FillColor = Color3.fromRGB(255, 255, 255);
                            end);
                            task.spawn(function() -- Line: 6598
                                -- upvalues: u628 (ref), TweenService (ref), Random_new_ret (ref), DeadlySliceVfx (ref), PlayMesh (ref), PrimaryPart (ref), u629 (ref), dtwait (ref)
                                local u727 = u628._maid:give(Instance.new("NumberValue"));
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: u727 (copy)
                                    if u727 and u727.Parent then
                                        u727:Destroy("");
                                    end;
                                end);
                                u727.Value = 1;
                                TweenService:Create(u727, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                                    Value = 0.3
                                }):Play();

                                for i = 1, 5 do
                                    task.spawn(function() -- Line: 6604
                                        -- upvalues: Random_new_ret (ref), DeadlySliceVfx (ref), PlayMesh (ref), PrimaryPart (ref), u629 (ref), u727 (copy)
                                        local v728 = Random_new_ret:NextNumber(0, 360);
                                        local u729 = DeadlySliceVfx.Black2:Clone();
                                        task.delay(10, function() -- Line: 5231
                                            -- upvalues: u729 (copy)
                                            if u729 and u729.Parent then
                                                u729:Destroy("");
                                            end;
                                        end);
                                        u729:ScaleTo(1);
                                        PlayMesh({
                                            Model = u729,
                                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -55 - u629) * CFrame.Angles(-1.5707963267948966, math.rad(v728), 0),
                                            Info = TweenInfo.new(0.25 * u727.Value, Enum.EasingStyle.Quad)
                                        });
                                    end);
                                    dtwait(0.05 * u727.Value);
                                    local _ = i;
                                end;
                            end);
                            dtwait(0.3);
                            u725:Destroy();

                            if u622 and u622.Parent then
                                u622.PrimaryPart.Color = Color3.new(0, 0, 0);

                                for _, descendant in pairs(u622:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant:Destroy();
                                    elseif descendant:IsA("Beam") then
                                        descendant.Color = ColorSequence.new(Color3.new(0, 0, 0));
                                    end;
                                end;
                            end;

                            local u730 = {};
                            local u731 = {};

                            for _, descendant in pairs(Char:GetDescendants()) do
                                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                    u730[descendant] = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                    local u732 = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                    task.delay(0.15, function() -- Line: 6642
                                        -- upvalues: descendant (copy), u732 (copy)
                                        descendant.Transparency = u732;
                                    end);
                                    descendant.Transparency = 1;
                                end;

                                if descendant:IsA("ParticleEmitter") then
                                    u731[descendant] = descendant.Enabled;
                                    descendant.Enabled = false;
                                end;
                            end;

                            for _, descendant in pairs(Target:GetDescendants()) do
                                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                    u730[descendant] = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                    descendant.Transparency = 1;
                                end;

                                if descendant:IsA("ParticleEmitter") then
                                    u731[descendant] = descendant.Enabled;
                                    descendant.Enabled = false;
                                end;
                            end;

                            task.delay(0.15, function() -- Line: 6667
                                -- upvalues: u730 (copy), u731 (copy)
                                spawn(function() -- Line: 6668
                                    -- upvalues: u730 (ref)
                                    for i, v in pairs(u730) do
                                        i.Transparency = v;
                                    end;
                                end);

                                for i, v in pairs(u731) do
                                    i.Enabled = v;
                                end;
                            end);
                            dtwait(0.1);
                            task.spawn(function() -- Line: 6681
                                -- upvalues: dtwait (ref), u628 (ref), TweenService (ref), Random_new_ret (ref), DeadlySliceVfx (ref), PlayMesh (ref), PrimaryPart (ref), u629 (ref)
                                dtwait(0.05);
                                local u733 = u628._maid:give(Instance.new("NumberValue"));
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: u733 (copy)
                                    if u733 and u733.Parent then
                                        u733:Destroy("");
                                    end;
                                end);
                                u733.Value = 2;
                                TweenService:Create(u733, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                                    Value = 0.3
                                }):Play();

                                for i = 1, 5 do
                                    task.spawn(function() -- Line: 6688
                                        -- upvalues: Random_new_ret (ref), DeadlySliceVfx (ref), i (copy), PlayMesh (ref), PrimaryPart (ref), u629 (ref), u733 (copy)
                                        local v734 = Random_new_ret:NextNumber(0, 360);
                                        local u735 = DeadlySliceVfx.FirstCircle:Clone();
                                        task.delay(10, function() -- Line: 5231
                                            -- upvalues: u735 (copy)
                                            if u735 and u735.Parent then
                                                u735:Destroy("");
                                            end;
                                        end);
                                        u735:ScaleTo(i * 0.4);
                                        PlayMesh({
                                            Model = u735,
                                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -70 - u629) * CFrame.Angles(0, math.rad(v734), 0),
                                            Info = TweenInfo.new(0.25 * u733.Value, Enum.EasingStyle.Quad)
                                        });
                                    end);
                                    dtwait(0.05 * u733.Value);
                                    local _ = i;
                                end;
                            end);

                            local function ImpactFrames(p736, p737) -- Line: 6702
                                -- upvalues: u620 (ref), u635 (ref), u628 (ref), u624 (ref), Char (ref), u621 (ref)
                                if not u620 then
                                    return;
                                end;

                                wait(0.1);

                                for _, v in pairs(u635) do
                                    if tostring(p736) == tostring(v) then
                                        u628.Impact = v;
                                        break;
                                    end;
                                end;

                                local Frames = u628.Impact.Frames;

                                if not Frames then
                                    return;
                                end;

                                local u738 = nil;
                                local u739 = 1;
                                tick();
                                local u740 = nil;
                                u740 = shared.loop(function() -- Line: 6730
                                    -- upvalues: Frames (copy), u739 (ref), u624 (ref), Char (ref), u621 (ref), u740 (ref), u738 (ref)
                                    local v741 = Frames:FindFirstChild((tostring(u739)));

                                    if not (v741 and (v741 ~= nil and (v741.Parent and (Frames and Frames.Parent)))) then
                                        for _, child in pairs(Frames:GetChildren()) do
                                            child:Destroy();
                                        end;

                                        task.delay(0.035, function() -- Line: 6737
                                            -- upvalues: u624 (ref), Char (ref), u621 (ref)
                                            u624();

                                            if game.Players.LocalPlayer.Character ~= Char then
                                                return;
                                            end;

                                            local u742 = tick();
                                            local u743 = nil;
                                            u743 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 6746
                                                -- upvalues: u742 (copy), u743 (ref), Char (ref), u621 (ref)
                                                if tick() - u742 > 0.15 then
                                                    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
                                                    game.Players.LocalPlayer.CameraMinZoomDistance = 0.5;
                                                    game.Players.LocalPlayer.CameraMaxZoomDistance = 128;

                                                    return u743:Disconnect();
                                                end;

                                                workspace.CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                                                game.Players.LocalPlayer.CameraMaxZoomDistance = 45;
                                                workspace.CurrentCamera.CFrame = CFrame.new(Char.PrimaryPart.Position, require(game.ReplicatedStorage.Destruction).RideGet(u621)) * CFrame.new(0, 2, 8) * CFrame.Angles(0, -1.5707963267948966, 0);
                                            end);
                                        end);

                                        return u740();
                                    end;

                                    u739 = u739 + 1;
                                    v741.Size = UDim2.new(1, 0, 1, 0);

                                    if u738 then
                                        u738:Destroy();
                                    end;

                                    u738 = v741;
                                end, 30);
                            end;

                            dtwait(0.05);
                            local u744 = QuickFX({
                                FX = DeadlySliceVfx.CircleTime,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -70 - u629),
                                Maid = u628._maid
                            });
                            PlayAttachment(u744);
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u744 (copy)
                                if u744 and u744.Parent then
                                    u744:Destroy("");
                                end;
                            end);
                            local u745 = QuickFX({
                                FX = DeadlySliceVfx.Ball,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, -4, -70 - u629),
                                Maid = u628._maid
                            });
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u745 (copy)
                                if u745 and u745.Parent then
                                    u745:Destroy("");
                                end;
                            end);

                            for _, descendant in pairs(u745:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    local Attribute = descendant:GetAttribute("EmitDelay");

                                    if Attribute then
                                        descendant:SetAttribute("EmitDelay", Attribute * 0.5);
                                    end;
                                end;
                            end;

                            LifeScale({
                                Scale = 0.5,
                                FX = u745
                            });
                            PlayAttachment(u745);
                            ImpactFrames(DeadlySliceVfx.ImpactBefore, 0.02);
                            ImpactFrames(DeadlySliceVfx.Impact, 0.02);
                            u745:Destroy();
                            u744:Destroy();
                            u629 = -90;
                            local u746 = u628._maid:give(Instance.new("NumberValue"));
                            u746.Value = 0.2;
                            TweenService:Create(u746, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
                                Value = 1
                            }):Play();
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u746 (copy)
                                if u746 and u746.Parent then
                                    u746:Destroy("");
                                end;
                            end);
                            task.spawn(function() -- Line: 6813
                                -- upvalues: Random_new_ret (ref), DeadlySliceVfx (ref), PlayMesh (ref), PrimaryPart (ref), u629 (ref), u746 (copy), dtwait (ref)
                                for i = 1, 20 do
                                    task.spawn(function() -- Line: 6816
                                        -- upvalues: Random_new_ret (ref), DeadlySliceVfx (ref), i (copy), PlayMesh (ref), PrimaryPart (ref), u629 (ref), u746 (ref), dtwait (ref)
                                        local u747 = Random_new_ret:NextNumber(0, 360);
                                        local u748 = DeadlySliceVfx.Cold3:Clone();
                                        task.delay(10, function() -- Line: 5231
                                            -- upvalues: u748 (copy)
                                            if u748 and u748.Parent then
                                                u748:Destroy("");
                                            end;
                                        end);
                                        u748.Start.decal.Color3 = Color3.fromRGB(2555, 2555, 2555);
                                        u748:ScaleTo(1);

                                        if i < 15 then
                                            PlayMesh({
                                                Model = u748,
                                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -55 - u629) * CFrame.Angles(-1.5707963267948966, math.rad(u747), 0),
                                                Info = TweenInfo.new(0.15 * u746.Value, Enum.EasingStyle.Quad)
                                            });
                                        else
                                            PlayMesh({
                                                EndT = 1,
                                                Model = u748,
                                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -55 - u629) * CFrame.Angles(-1.5707963267948966, math.rad(u747), 0),
                                                Info = TweenInfo.new(0.1 * u746.Value, Enum.EasingStyle.Quad)
                                            });
                                        end;

                                        local u749 = DeadlySliceVfx.Thingy2:Clone();
                                        task.delay(10, function() -- Line: 5231
                                            -- upvalues: u749 (copy)
                                            if u749 and u749.Parent then
                                                u749:Destroy("");
                                            end;
                                        end);
                                        u749:ScaleTo(1);
                                        PlayMesh({
                                            EndT = 0,
                                            Model = u749,
                                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -25 - u629) * CFrame.Angles(0, 0, (math.rad(u747))),
                                            Info = TweenInfo.new(0.1 * u746.Value, Enum.EasingStyle.Quad)
                                        });
                                        dtwait(0.05 * u746.Value);
                                        task.delay(0.13 * u746.Value, function() -- Line: 6839
                                            -- upvalues: DeadlySliceVfx (ref), PlayMesh (ref), PrimaryPart (ref), u629 (ref), u747 (copy), u746 (ref)
                                            local u750 = DeadlySliceVfx.Cold4:Clone();
                                            task.delay(10, function() -- Line: 5231
                                                -- upvalues: u750 (copy)
                                                if u750 and u750.Parent then
                                                    u750:Destroy("");
                                                end;
                                            end);
                                            u750:ScaleTo(1);
                                            PlayMesh({
                                                Model = u750,
                                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -90 - u629) * CFrame.Angles(-1.5707963267948966, math.rad(u747), 0),
                                                Info = TweenInfo.new(0.15 * u746.Value, Enum.EasingStyle.Quad)
                                            });
                                        end);
                                    end);
                                    dtwait(0.05 * u746.Value);
                                    local _ = i;
                                end;
                            end);
                            local u751 = DeadlySliceVfx.Thingy:Clone();
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u751 (copy)
                                if u751 and u751.Parent then
                                    u751:Destroy("");
                                end;
                            end);
                            u751:ScaleTo(1);
                            PlayMesh({
                                EndT = 0,
                                Model = u751,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -55 - u629) * CFrame.Angles(0, 0, 0),
                                Info = TweenInfo.new(0.1 * u746.Value, Enum.EasingStyle.Quad)
                            });
                            local u752 = DeadlySliceVfx.Thingy:Clone();
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u752 (copy)
                                if u752 and u752.Parent then
                                    u752:Destroy("");
                                end;
                            end);
                            u752:ScaleTo(1);
                            PlayMesh({
                                EndT = 1,
                                Model = u752,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -55 - u629) * CFrame.Angles(0, 0, 0),
                                Info = TweenInfo.new(0.14 * u746.Value, Enum.EasingStyle.Quad)
                            });
                            local u753 = {};
                            task.spawn(function() -- Line: 6867
                                -- upvalues: u753 (copy), dtwait (ref)
                                local v754 = tick();

                                while tick() - v754 < 3 do
                                    for _, v in pairs(u753) do
                                        if v:IsA("Model") then
                                            if v.Name == "WindTest" then
                                                v:PivotTo(v:GetPivot() * CFrame.Angles(0.10471975511965978, 0, 0));
                                            elseif v.Name == "FirstColdTest3" then
                                                v:PivotTo(v:GetPivot() * CFrame.Angles(0.10471975511965978, 0, 0));
                                            else
                                                v:PivotTo(v:GetPivot() * CFrame.Angles(0.20943951023931956, 0, 0));
                                            end;
                                        end;
                                    end;

                                    dtwait(0.01);
                                end;
                            end);
                            local v755 = {
                                FX = DeadlySliceVfx.WindTest,
                                Maid = u628._maid
                            };
                            local v756 = Lib.getTorsoCF(Char) * CFrame.new(0, 0, -5) * CFrame.Angles(0, -1.5707963267948966, 0);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret2 = math.random(0, 360);
                            v755.Anchor = v756 * CFrame_Angles(math.rad(math_random_ret2), 0, 0);
                            local u757 = QuickFX(v755);
                            u757:ScaleTo(u757:GetScale() * Random_new_ret:NextNumber(0.9, 1.1) * 1);
                            game.Debris:AddItem(u757, 1.5);
                            table.insert(u753, u757);
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u757 (copy)
                                if u757 and u757.Parent then
                                    u757:Destroy("");
                                end;
                            end);

                            for _, descendant in pairs(u757:GetDescendants()) do
                                if descendant:IsA("Decal") then
                                    local Transparency = descendant.Transparency;
                                    descendant.Transparency = 1;
                                    TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                        Transparency = Transparency
                                    }):Play();
                                    task.delay(0.525, function() -- Line: 6896
                                        -- upvalues: TweenService (ref), descendant (copy)
                                        TweenService:Create(descendant, TweenInfo.new(0.75, Enum.EasingStyle.Sine), {
                                            Transparency = 1
                                        }):Play();
                                    end);
                                elseif descendant:IsA("SpecialMesh") then
                                    TweenService:Create(descendant, TweenInfo.new(1.25, Enum.EasingStyle.Sine), {
                                        Scale = descendant.Scale + Vector3.new(5, 0, 15)
                                    }):Play();
                                end;
                            end;

                            local u758 = QuickFX({
                                FX = DeadlySliceVfx.BeamThingChromatic,
                                Maid = u628._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -35 - u629) * CFrame.Angles(-1.5707963267948966, 0, 0)
                            });
                            u758:ScaleTo(1);
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u758 (copy)
                                if u758 and u758.Parent then
                                    u758:Destroy("");
                                end;
                            end);

                            for _, descendant in pairs(u758:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(0.01, Enum.EasingStyle.Exponential), {
                                        Width0 = descendant.Width0 * 1.5,
                                        Width1 = descendant.Width1 * 27
                                    }):Play();
                                end;
                            end;

                            local u759 = QuickFX({
                                FX = DeadlySliceVfx.BeamThingChromatic,
                                Maid = u628._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -35 - u629) * CFrame.Angles(-1.5707963267948966, 1.3788101090755203, 0)
                            });
                            u759:ScaleTo(1);
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u759 (copy)
                                if u759 and u759.Parent then
                                    u759:Destroy("");
                                end;
                            end);

                            for _, descendant in pairs(u759:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(0.01, Enum.EasingStyle.Exponential), {
                                        Width0 = descendant.Width0 * 0.6,
                                        Width1 = descendant.Width1 * 0.6
                                    }):Play();
                                end;
                            end;

                            local u760 = QuickFX({
                                FX = DeadlySliceVfx.BeamThingChromatic,
                                Maid = u628._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(8, -40, -65 - u629) * CFrame.Angles(0, 0, 0)
                            });
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u760 (copy)
                                if u760 and u760.Parent then
                                    u760:Destroy("");
                                end;
                            end);
                            u760:ScaleTo(1);

                            for _, descendant in pairs(u760:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(0.01, Enum.EasingStyle.Exponential), {
                                        Width0 = descendant.Width0 * 1,
                                        Width1 = descendant.Width1 * 1
                                    }):Play();
                                    descendant.TextureSpeed = 3;
                                    descendant.LightEmission = 0.3;
                                end;
                            end;

                            TweenService:Create(u760.PrimaryPart, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                CFrame = u760.PrimaryPart.CFrame * CFrame.new(0, 0, -60 - u629)
                            }):Play();
                            local u761 = QuickFX({
                                FX = DeadlySliceVfx.RainbowBeams,
                                Maid = u628._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -55 - u629) * CFrame.Angles(0, 1.5707963267948966, 0)
                            });
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u761 (copy)
                                if u761 and u761.Parent then
                                    u761:Destroy("");
                                end;
                            end);
                            u761:ScaleTo(2);

                            for _, descendant in pairs(u761:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(0.01, Enum.EasingStyle.Exponential), {
                                        Width0 = descendant.Width0 * 1.5,
                                        Width1 = descendant.Width1 * 27
                                    }):Play();
                                end;
                            end;

                            local u762 = QuickFX({
                                FX = DeadlySliceVfx.BIGRAINBOW,
                                Maid = u628._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -35 - u629) * CFrame.Angles(-1.5707963267948966, 0, 0)
                            });
                            u762:ScaleTo(1);
                            task.delay(10, function() -- Line: 5231
                                -- upvalues: u762 (copy)
                                if u762 and u762.Parent then
                                    u762:Destroy("");
                                end;
                            end);

                            for _, descendant in pairs(u762:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(0.01, Enum.EasingStyle.Exponential), {
                                        Width0 = descendant.Width0 * 1,
                                        Width1 = descendant.Width1 * 1
                                    }):Play();
                                end;
                            end;

                            dtwait(0.06);

                            for _, descendant in pairs(u761:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(0.75, Enum.EasingStyle.Elastic), {
                                        Width0 = 0,
                                        Width1 = 0
                                    }):Play();
                                end;
                            end;

                            for _, descendant in pairs(u762:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(1.5, Enum.EasingStyle.Elastic), {
                                        Width0 = 0,
                                        Width1 = 0
                                    }):Play();
                                end;
                            end;

                            for _, descendant in pairs(u758:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(0.35, Enum.EasingStyle.Elastic), {
                                        Width0 = 0,
                                        Width1 = 0
                                    }):Play();
                                end;
                            end;

                            for _, descendant in pairs(u759:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(0.35, Enum.EasingStyle.Bounce), {
                                        Width0 = 0,
                                        Width1 = 0
                                    }):Play();
                                end;
                            end;

                            for _, descendant in pairs(u760:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(1.35, Enum.EasingStyle.Bounce), {
                                        Width0 = 0,
                                        Width1 = 0
                                    }):Play();
                                end;
                            end;

                            for i = 1, 2 do
                                local v763 = {
                                    FX = DeadlySliceVfx.FirstColdTest,
                                    Maid = u628._maid
                                };
                                local v764 = Lib.getTorsoCF(Char) * CFrame.new(0, 0, -5) * CFrame.Angles(0, -1.5707963267948966, 0);
                                local CFrame_Angles2 = CFrame.Angles;
                                local math_random_ret3 = math.random(0, 360);
                                v763.Anchor = v764 * CFrame_Angles2(math.rad(math_random_ret3), 0, 0);
                                local u765 = QuickFX(v763);
                                task.delay(10, function() -- Line: 5231
                                    -- upvalues: u765 (copy)
                                    if u765 and u765.Parent then
                                        u765:Destroy("");
                                    end;
                                end);
                                u765:ScaleTo(u765:GetScale() * Random_new_ret:NextNumber(0.9, 1.1) * 1);
                                game.Debris:AddItem(u765, 1.5);
                                table.insert(u753, u765);
                                local _ = i;

                                for _, descendant in pairs(u765:GetDescendants()) do
                                    if descendant:IsA("Decal") then
                                        local Transparency = descendant.Transparency;
                                        descendant.Transparency = 1;
                                        TweenService:Create(descendant, TweenInfo.new(0.06, Enum.EasingStyle.Sine), {
                                            Transparency = Transparency
                                        }):Play();
                                        task.delay(0.063, function() -- Line: 7015
                                            -- upvalues: TweenService (ref), descendant (copy)
                                            TweenService:Create(descendant, TweenInfo.new(0.09, Enum.EasingStyle.Sine), {
                                                Transparency = 1
                                            }):Play();
                                        end);
                                    elseif descendant:IsA("SpecialMesh") then
                                        TweenService:Create(descendant, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                                            Scale = descendant.Scale + Vector3.new(5, 0, -25)
                                        }):Play();
                                    end;
                                end;

                                dtwait(0.02);
                            end;

                            local function EndMeshes(u766) -- Line: 7028
                                -- upvalues: DeadlySliceVfx (ref), TweenService (ref)
                                if u766 then
                                    task.spawn(function() -- Line: 7030
                                        -- upvalues: DeadlySliceVfx (ref), u766 (copy), TweenService (ref)
                                        local u767 = DeadlySliceVfx.BeamWindBody:Clone();
                                        task.delay(10, function() -- Line: 5231
                                            -- upvalues: u767 (copy)
                                            if u767 and u767.Parent then
                                                u767:Destroy("");
                                            end;
                                        end);
                                        u767:PivotTo(u766 * CFrame.Angles(0, 3.141592653589793, 0));
                                        u767.Parent = workspace.Thrown;
                                        game.Debris:AddItem(u767, 3);
                                        local u768 = DeadlySliceVfx.WindMeshes:Clone();
                                        task.delay(10, function() -- Line: 5231
                                            -- upvalues: u768 (copy)
                                            if u768 and u768.Parent then
                                                u768:Destroy("");
                                            end;
                                        end);
                                        u768:PivotTo(u766);
                                        u768.Parent = workspace.Thrown;
                                        game.Debris:AddItem(u768, 3);
                                        local Wind1 = u768.Wind1;
                                        local Start = Wind1.Start;
                                        local End = Wind1.End;
                                        TweenService:Create(Start.Decal, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Transparency = End.Decal.Transparency
                                        }):Play();
                                        TweenService:Create(Start, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            CFrame = End.CFrame
                                        }):Play();
                                        TweenService:Create(Start.Mesh, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Scale = End.Mesh.Scale
                                        }):Play();
                                        task.delay(0.3, function() -- Line: 7053
                                            -- upvalues: u768 (copy), TweenService (ref)
                                            local Wind2 = u768.Wind2;
                                            local Start2 = Wind2.Start;
                                            local End2 = Wind2.End;
                                            Start2.Decal.Transparency = 0.5;
                                            TweenService:Create(Start2.Decal, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                Transparency = End2.Decal.Transparency
                                            }):Play();
                                            TweenService:Create(Start2, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                CFrame = End2.CFrame
                                            }):Play();
                                            TweenService:Create(Start2.Mesh, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                Scale = End2.Mesh.Scale
                                            }):Play();
                                        end);
                                        task.delay(0.3, function() -- Line: 7066
                                            -- upvalues: u767 (copy), TweenService (ref)
                                            local Beam = u767.Beam1.Beam.Beam;
                                            Beam.TextureSpeed = 2;
                                            Beam.Enabled = true;
                                            TweenService:Create(Beam, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                        end);
                                        task.delay(0.4, function() -- Line: 7076
                                            -- upvalues: u767 (copy), TweenService (ref)
                                            local Beam = u767.Beam2.Beam.Beam;
                                            Beam.TextureSpeed = 2;
                                            Beam.Enabled = true;
                                            TweenService:Create(Beam, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                        end);
                                        task.delay(0.5, function() -- Line: 7085
                                            -- upvalues: u767 (copy), TweenService (ref)
                                            local Beam = u767.Beam3.Beam.Beam;
                                            Beam.TextureSpeed = 1.5;
                                            Beam.Enabled = true;
                                            TweenService:Create(Beam, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                            local Beam2 = u767.Beam3.Beam2.Beam;
                                            Beam2.TextureSpeed = 1.5;
                                            Beam2.Enabled = true;
                                            TweenService:Create(Beam2, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                        end);
                                        task.delay(0.6, function() -- Line: 7100
                                            -- upvalues: u767 (copy), TweenService (ref)
                                            local Beam = u767.Beam4.Beam.Beam;
                                            Beam.TextureSpeed = 3;
                                            Beam.Enabled = true;
                                            TweenService:Create(Beam, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                            local Beam2 = u767.Beam4.Beam2.Beam;
                                            Beam2.TextureSpeed = 1.5;
                                            Beam2.Enabled = true;
                                            TweenService:Create(Beam2, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                        end);
                                        task.delay(0.7, function() -- Line: 7116
                                            -- upvalues: u767 (copy), TweenService (ref)
                                            local Beam = u767.Beam5.Beam.Beam;
                                            Beam.TextureSpeed = 3;
                                            Beam.Enabled = true;
                                            TweenService:Create(Beam, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                            local Beam2 = u767.Beam5.Beam2.Beam;
                                            Beam2.TextureSpeed = 3;
                                            Beam2.Enabled = true;
                                            TweenService:Create(Beam2, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                            local Beam3 = u767.Beam5.Beam3.Beam;
                                            Beam3.TextureSpeed = 3;
                                            Beam3.Enabled = true;
                                            TweenService:Create(Beam3, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                        end);
                                        task.delay(0.85, function() -- Line: 7137
                                            -- upvalues: u767 (copy)
                                            local Beam = u767.Beam6.Beam.Beam;
                                            Beam.TextureSpeed = 4;
                                            Beam.Enabled = true;
                                            task.delay(0.05, function() -- Line: 7142
                                                -- upvalues: Beam (copy)
                                                Beam.Enabled = false;
                                            end);
                                        end);
                                    end);
                                end;
                            end;

                            dtwait(0.1);
                            local u769 = PrimaryPart.CFrame * CFrame.new(0, 0, -40 - u629) * CFrame.Angles(0, 3.141592653589793, 0);

                            if u769 then
                                task.spawn(function() -- Line: 7030
                                    -- upvalues: DeadlySliceVfx (ref), u769 (copy), TweenService (ref)
                                    local u770 = DeadlySliceVfx.BeamWindBody:Clone();
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u770 (copy)
                                        if u770 and u770.Parent then
                                            u770:Destroy("");
                                        end;
                                    end);
                                    u770:PivotTo(u769 * CFrame.Angles(0, 3.141592653589793, 0));
                                    u770.Parent = workspace.Thrown;
                                    game.Debris:AddItem(u770, 3);
                                    local u771 = DeadlySliceVfx.WindMeshes:Clone();
                                    task.delay(10, function() -- Line: 5231
                                        -- upvalues: u771 (copy)
                                        if u771 and u771.Parent then
                                            u771:Destroy("");
                                        end;
                                    end);
                                    u771:PivotTo(u769);
                                    u771.Parent = workspace.Thrown;
                                    game.Debris:AddItem(u771, 3);
                                    local Wind1 = u771.Wind1;
                                    local Start = Wind1.Start;
                                    local End = Wind1.End;
                                    TweenService:Create(Start.Decal, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                        Transparency = End.Decal.Transparency
                                    }):Play();
                                    TweenService:Create(Start, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                        CFrame = End.CFrame
                                    }):Play();
                                    TweenService:Create(Start.Mesh, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                        Scale = End.Mesh.Scale
                                    }):Play();
                                    task.delay(0.3, function() -- Line: 7053
                                        -- upvalues: u771 (copy), TweenService (ref)
                                        local Wind2 = u771.Wind2;
                                        local Start2 = Wind2.Start;
                                        local End2 = Wind2.End;
                                        Start2.Decal.Transparency = 0.5;
                                        TweenService:Create(Start2.Decal, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Transparency = End2.Decal.Transparency
                                        }):Play();
                                        TweenService:Create(Start2, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            CFrame = End2.CFrame
                                        }):Play();
                                        TweenService:Create(Start2.Mesh, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Scale = End2.Mesh.Scale
                                        }):Play();
                                    end);
                                    task.delay(0.3, function() -- Line: 7066
                                        -- upvalues: u770 (copy), TweenService (ref)
                                        local Beam = u770.Beam1.Beam.Beam;
                                        Beam.TextureSpeed = 2;
                                        Beam.Enabled = true;
                                        TweenService:Create(Beam, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Width0 = 0,
                                            Width1 = 0
                                        }):Play();
                                    end);
                                    task.delay(0.4, function() -- Line: 7076
                                        -- upvalues: u770 (copy), TweenService (ref)
                                        local Beam = u770.Beam2.Beam.Beam;
                                        Beam.TextureSpeed = 2;
                                        Beam.Enabled = true;
                                        TweenService:Create(Beam, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Width0 = 0,
                                            Width1 = 0
                                        }):Play();
                                    end);
                                    task.delay(0.5, function() -- Line: 7085
                                        -- upvalues: u770 (copy), TweenService (ref)
                                        local Beam = u770.Beam3.Beam.Beam;
                                        Beam.TextureSpeed = 1.5;
                                        Beam.Enabled = true;
                                        TweenService:Create(Beam, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Width0 = 0,
                                            Width1 = 0
                                        }):Play();
                                        local Beam2 = u770.Beam3.Beam2.Beam;
                                        Beam2.TextureSpeed = 1.5;
                                        Beam2.Enabled = true;
                                        TweenService:Create(Beam2, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Width0 = 0,
                                            Width1 = 0
                                        }):Play();
                                    end);
                                    task.delay(0.6, function() -- Line: 7100
                                        -- upvalues: u770 (copy), TweenService (ref)
                                        local Beam = u770.Beam4.Beam.Beam;
                                        Beam.TextureSpeed = 3;
                                        Beam.Enabled = true;
                                        TweenService:Create(Beam, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Width0 = 0,
                                            Width1 = 0
                                        }):Play();
                                        local Beam2 = u770.Beam4.Beam2.Beam;
                                        Beam2.TextureSpeed = 1.5;
                                        Beam2.Enabled = true;
                                        TweenService:Create(Beam2, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Width0 = 0,
                                            Width1 = 0
                                        }):Play();
                                    end);
                                    task.delay(0.7, function() -- Line: 7116
                                        -- upvalues: u770 (copy), TweenService (ref)
                                        local Beam = u770.Beam5.Beam.Beam;
                                        Beam.TextureSpeed = 3;
                                        Beam.Enabled = true;
                                        TweenService:Create(Beam, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Width0 = 0,
                                            Width1 = 0
                                        }):Play();
                                        local Beam2 = u770.Beam5.Beam2.Beam;
                                        Beam2.TextureSpeed = 3;
                                        Beam2.Enabled = true;
                                        TweenService:Create(Beam2, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Width0 = 0,
                                            Width1 = 0
                                        }):Play();
                                        local Beam3 = u770.Beam5.Beam3.Beam;
                                        Beam3.TextureSpeed = 3;
                                        Beam3.Enabled = true;
                                        TweenService:Create(Beam3, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                            Width0 = 0,
                                            Width1 = 0
                                        }):Play();
                                    end);
                                    task.delay(0.85, function() -- Line: 7137
                                        -- upvalues: u770 (copy)
                                        local Beam = u770.Beam6.Beam.Beam;
                                        Beam.TextureSpeed = 4;
                                        Beam.Enabled = true;
                                        task.delay(0.05, function() -- Line: 7142
                                            -- upvalues: Beam (copy)
                                            Beam.Enabled = false;
                                        end);
                                    end);
                                end);
                            end;
                        end);
                    end);

                    return CONTINUE;
                end;

                require(game.ReplicatedStorage.Emotes.VFX.VfxMods.SliceFinish).FirstEvent(p616);
            end,

            Floorslamtrinitytear = function(u772, p773, p774, p775) -- Line: 7173, Name: Floorslamtrinitytear
                -- upvalues: Shared (copy), CONTINUE (copy)
                local TrinityTearFinisher = game.ReplicatedStorage.Resources.TrinityTearFinisher;
                local library = require(game.ReplicatedStorage.library);
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local _ = library.dtwait;
                local _ = library.EFP;
                local PlayMesh = library.PlayMesh;
                local _ = library.Able;
                local QuickFX = library.QuickFX;
                require(game.ReplicatedStorage.MeshFlipbooks);
                local u776 = setmetatable({}, Skill);
                u776._maid = Maid.new();
                local PrimaryPart = u772.Char.PrimaryPart;
                local _ = p774.Humanoid;
                spawn(function() -- Line: 7198
                    -- upvalues: u772 (copy), PrimaryPart (copy), Shared (ref)
                    (function(p777, p778) -- Line: 7199, Name: shake
                        -- upvalues: u772 (ref), PrimaryPart (ref), Shared (ref)
                        local v779 = p777 * 1.2;

                        if p778 then
                            p778 = p778 * 1.2;
                        end;

                        local Character = game.Players.LocalPlayer.Character;

                        if u772.Char == Character or (Character.PrimaryPart.Position - PrimaryPart.Position).Magnitude <= 30 then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = v779,
                                Last = p778
                            });
                        end;
                    end)(8, 0.2);
                end);
                task.spawn(function() -- Line: 7224, Name: SlamEvent
                    -- upvalues: TrinityTearFinisher (copy), QuickFX (copy), u776 (copy), PrimaryPart (copy), PlayAttachment (copy), PlayMesh (copy)
                    local v780 = QuickFX({
                        FX = TrinityTearFinisher.GoodWind,
                        Maid = u776._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -4) * CFrame.new(0, 0, 0)
                    });
                    v780:ScaleTo(1.35);
                    PlayAttachment(v780);
                    PlayMesh({
                        T = 0,
                        EndT = 0,
                        Model = u776._maid:give(TrinityTearFinisher.Orange:Clone()),
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -4) * CFrame.Angles(0, 0, 1.5707963267948966),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Linear)
                    });
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = u776._maid:give(TrinityTearFinisher.eeeew:Clone()),
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -4) * CFrame.Angles(0, 0, 0),
                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                    });
                    local v781 = u776._maid:give(TrinityTearFinisher.eeeew:Clone());
                    v781:ScaleTo(1.5);
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = v781,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -4) * CFrame.Angles(0, 0, 0),
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                    });
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = u776._maid:give(TrinityTearFinisher.eeeew2:Clone()),
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -4) * CFrame.Angles(0, 0, 0),
                        Info = TweenInfo.new(0.18, Enum.EasingStyle.Sine)
                    });
                end);

                return CONTINUE;
            end
        };
    end)()
}) do
    for i, v2 in pairs(v) do
        v1[i] = v2;
    end;
end;

return v1;