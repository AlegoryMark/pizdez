-- ModuleScript: Fall
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Fall

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local PlayTween = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local _ = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local PlayMesh = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local Able = libraryNew.Able;
local LifeScale = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local lightingmanager = require(script.Parent.lightingmanager);
local Trail = require(script.Parent.Trail);

function v1.FirstEvent(p3) -- Line: 43
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), script_vfx (copy), Able (copy), TweenService (copy), PlayTween (copy)
    local Char = p3.Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 56
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 63
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 69, Name: FirstEvent
        -- upvalues: u4 (copy), EFP (ref), script_vfx (ref), Able (ref), HumanoidRootPart (copy), Char (copy), TweenService (ref), PlayTween (ref)
        local u6 = u4._maid:give(Instance.new("Part"));
        u6.Anchored = true;
        u6.Transparency = 1;
        u6.CanCollide = false;
        u6.Parent = EFP;
        local u7 = u4._maid:give(script_vfx.Spin:Clone());
        u7.Name = "SpinNew";
        u7.Parent = u6;
        task.delay(0.1, function() -- Line: 79
            -- upvalues: Able (ref), u7 (copy)
            Able({
                On = true,
                FX = u7
            });
        end);
        task.spawn(function() -- Line: 83
            -- upvalues: HumanoidRootPart (ref), u6 (copy), Char (ref)
            local v8 = tick();

            while tick() - v8 < 1 do
                local v9, v10, v11 = HumanoidRootPart.CFrame:ToOrientation();
                u6:PivotTo(CFrame.new(Char.Torso.Position) * CFrame.Angles(v9, v10, v11));
                game:GetService("RunService").RenderStepped:Wait();
            end;
        end);
        local v12 = u4._maid:give(Instance.new("Highlight"));
        v12.FillColor = Color3.new(1, 1, 1);
        v12.FillTransparency = 0;
        v12.OutlineTransparency = 1;
        v12.Parent = Char;
        TweenService:Create(v12, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            FillTransparency = 1
        }):Play();
        game.Debris:AddItem(v12, 1.1);

        for _, v in pairs({ Char["Left Arm"], Char["Right Leg"] }) do
            local u13 = u4._maid:give(script_vfx.TrailArm:Clone());
            local Weld = Instance.new("Weld");
            Weld.Part0 = u13;
            Weld.Part1 = v;
            Weld.Parent = u13;
            u13.Parent = EFP;
            task.delay(2, function() -- Line: 111
                -- upvalues: u13 (copy), PlayTween (ref)
                for _, descendant in pairs(u13:GetDescendants()) do
                    if descendant:IsA("Trail") then
                        PlayTween(descendant, {
                            Time = 0.5,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                            }
                        });
                        game.Debris:AddItem(descendant, 0.5);
                    end;
                end;
            end);
        end;

        for _, descendant in pairs(u7:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.RotSpeed = NumberRange.new(descendant.RotSpeed.Min * 3, descendant.RotSpeed.Max * 3);
            end;
        end;

        task.delay(0.35, function() -- Line: 130
            -- upvalues: u7 (copy), Able (ref)
            for _, descendant in pairs(u7:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.RotSpeed = NumberRange.new(descendant.RotSpeed.Min * 0.3, descendant.RotSpeed.Max * 0.3);
                elseif descendant:IsA("ObjectValue") then
                    descendant:SetAttribute("TimeScale", 0.9);
                end;
            end;

            task.wait(0.05);
            Able({
                On = false,
                FX = u7
            });
        end);
    end);
    wait(10);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

function v1.DashEvent(p14) -- Line: 160
    -- upvalues: u2 (copy), Maid (copy), TweenService (copy), lightingmanager (copy), QuickFX (copy), script_vfx (copy), LifeScale (copy), PlayAttachment (copy), Able (copy), EFP (copy), PlayMesh (copy), Random_new_ret (copy)
    local Data = p14.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local hit = Data.hit;
    local u15 = setmetatable({}, u2);
    u15._maid = Maid.new();
    local u16 = false;

    local function _() -- Line: 173
        -- upvalues: u16 (ref), u15 (copy)
        if not u16 then
            u16 = true;
            u15._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 180
        -- upvalues: u16 (ref), u15 (copy)
        if not u16 then
            u16 = true;
            u15._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 186, Name: DashEvent
        -- upvalues: u15 (copy), Char (copy), TweenService (ref), hit (copy), lightingmanager (ref), HumanoidRootPart (copy), Data (ref), QuickFX (ref), script_vfx (ref), LifeScale (ref), PlayAttachment (ref), Able (ref), EFP (ref), PlayMesh (ref), Random_new_ret (ref)
        local v17 = u15._maid:give(Instance.new("Highlight"));
        v17.FillColor = Color3.new(1, 1, 1);
        v17.FillTransparency = 0;
        v17.OutlineTransparency = 1;
        v17.Parent = Char;
        TweenService:Create(v17, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
            FillTransparency = 1
        }):Play();
        game.Debris:AddItem(v17, 0.3);

        if game.Players.LocalPlayer.Character == Char and true or game.Players.LocalPlayer.Character == hit then
            lightingmanager.Trigger({
                FadeInTime = 0,
                SustainTime = 0,
                FadeOutTime = 0.2,
                MaxDistance = 100,
                RequiresLineOfSight = true,
                LookSensitivity = 0.6,
                Source = HumanoidRootPart,
                Instances = { {
                        Class = "BloomEffect",
                        Properties = {
                            Intensity = 2,
                            Size = 35,
                            Threshold = 0.8
                        }
                    }, {
                        Class = "ColorCorrectionEffect",
                        Properties = {
                            Contrast = 1.5,
                            Saturation = -0.5
                        }
                    } }
            });
        end;

        local Bind = Data.Bind;
        local v18, _, _ = CFrame.new(Data.startpentago.Position, Data.targetCFrame.Position):ToOrientation();
        local u19 = v18 + 1.5707963267948966;
        local v20 = QuickFX({
            FX = script_vfx.Dash,
            Maid = u15._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(0, 130, 0)
        });
        LifeScale({
            Scale = 0.5,
            FX = v20
        });
        PlayAttachment(v20);

        local function Rest() -- Line: 263
            -- upvalues: QuickFX (ref), script_vfx (ref), u15 (ref), HumanoidRootPart (ref), Able (ref), EFP (ref), TweenService (ref), Bind (copy), PlayMesh (ref), u19 (ref), Random_new_ret (ref)
            local u21 = QuickFX({
                FX = script_vfx.NewFall,
                Maid = u15._maid,
                Anchor = HumanoidRootPart.CFrame
            });
            tick();
            task.delay(0.95, function() -- Line: 268
                -- upvalues: Able (ref), u21 (copy)
                Able({
                    On = false,
                    FX = u21
                });
            end);
            local v22 = u15._maid:give(script_vfx.Reda3:Clone());
            local Scale = v22.Mesh.Scale;
            v22.Parent = EFP;
            local v23 = u15._maid:give(script_vfx.Wind2:Clone());
            v23.Parent = EFP;
            local v24 = u15._maid:give(Instance.new("NumberValue"));
            v24.Value = 0;
            TweenService:Create(v24, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                Value = 0.7
            }):Play();
            local u25 = u15._maid:give(Instance.new("NumberValue"));
            u25.Value = 1;
            task.delay(1, function() -- Line: 290
                -- upvalues: u25 (copy)
                u25.Value = 2;
            end);
            local v26 = 0;

            while Bind.Parent do
                local v27, v28, _ = HumanoidRootPart.CFrame:ToOrientation();

                if v26 % 5 == 0 then
                    local v29 = script_vfx.Shockwave2:Clone();
                    v29:ScaleTo(3 * u25.Value);
                    local v30 = {
                        T = 0.5,
                        EndT = 1,
                        Model = v29
                    };
                    local v31 = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v28, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local v32 = Random_new_ret:NextNumber(-360, 360);
                    v30.Anchor = v31 * CFrame_Angles(u19, math.rad(v32), 0) * CFrame.new(0, -33, 0);
                    v30.Info = TweenInfo.new(0.3, Enum.EasingStyle.Exponential);
                    PlayMesh(v30);
                end;

                if v26 % 7 == 0 then
                    local v33 = script_vfx.New:Clone();
                    v33:ScaleTo(1 * u25.Value);
                    local v34 = {
                        T = 0.5,
                        EndT = 1,
                        Model = v33
                    };
                    local v35 = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v28, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local v36 = Random_new_ret:NextNumber(-360, 360);
                    v34.Anchor = v35 * CFrame_Angles(u19 + 3.141592653589793, math.rad(v36), 0) * CFrame.new(0, 33, 0);
                    v34.Info = TweenInfo.new(0.1, Enum.EasingStyle.Exponential);
                    PlayMesh(v34);
                end;

                if v26 % 9 == 0 then
                    local v37 = script_vfx.Wind:Clone();
                    v37:ScaleTo(5 * u25.Value);
                    local v38 = {
                        T = 1,
                        EndT = 1,
                        Model = v37
                    };
                    local v39 = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v28, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local v40 = Random_new_ret:NextNumber(-360, 360);
                    v38.Anchor = v39 * CFrame_Angles(u19, math.rad(v40), 0) * CFrame.new(0, -33, 0);
                    v38.Info = TweenInfo.new(0.4, Enum.EasingStyle.Sine);
                    PlayMesh(v38);

                    for _, descendant in pairs(v37.Start:GetDescendants()) do
                        if descendant:IsA("Decal") then
                            descendant.Transparency = 0.9;
                            TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;
                end;

                v22.Mesh.Scale = Scale * Random_new_ret:NextNumber(1.5, 2.2) * v24.Value * u25.Value;
                local v41 = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v28, 0);
                local CFrame_Angles = CFrame.Angles;
                local v42 = Random_new_ret:NextNumber(-360, 360);
                v22:PivotTo(v41 * CFrame_Angles(u19, math.rad(v42), 1.5707963267948966) * CFrame.new(0, 0, 0));
                local v43 = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v28, 0);
                local CFrame_Angles2 = CFrame.Angles;
                local v44 = Random_new_ret:NextNumber(-360, 360);
                v23:PivotTo(v43 * CFrame_Angles2(u19, math.rad(v44), 1.5707963267948966) * CFrame.new(33, 0, 0));
                v23.Mesh.Scale = Scale * Random_new_ret:NextNumber(1.5, 2.2) + Vector3.new(1.9499999, 0, 0) * u25.Value;
                u21:PivotTo(CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v28, 0) * CFrame.Angles(math.rad(v27), 0, 0));
                v26 = v26 + 1;
                task.wait(0.01);
            end;

            v22:Destroy();
            v23:Destroy();
        end;

        task.wait(0.1);
        Rest();
    end);
    wait(10);

    if not u16 then
        u16 = true;
        u15._maid:doCleaning();
    end;
end;

function v1.LandEvent(p45) -- Line: 357
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), PlayMesh (copy), Random_new_ret (copy), lightingmanager (copy), Trail (copy)
    local Data = p45.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local hit = Data.hit;
    local u46 = setmetatable({}, u2);
    u46._maid = Maid.new();
    local u47 = false;

    local function _() -- Line: 372
        -- upvalues: u47 (ref), u46 (copy)
        if not u47 then
            u47 = true;
            u46._maid:doCleaning();
        end;
    end;

    task.delay(25, function() -- Line: 379
        -- upvalues: u47 (ref), u46 (copy)
        if not u47 then
            u47 = true;
            u46._maid:doCleaning();
        end;
    end);
    local u48 = game.Players.LocalPlayer.Character == Char and true or game.Players.LocalPlayer.Character == hit;
    task.spawn(function() -- Line: 386, Name: LandEvent
        -- upvalues: HumanoidRootPart (copy), Data (ref), QuickFX (ref), script_vfx (ref), u46 (copy), PlayAttachment (ref), PlayMesh (ref), Random_new_ret (ref), u48 (copy), lightingmanager (ref), Trail (ref)
        local _, v49, _ = HumanoidRootPart.CFrame:ToOrientation();
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map };
        local v50 = game.Workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -100, 0), RaycastParams_new_ret);

        if not v50 then
            return;
        end;

        local u51 = QuickFX({
            FX = script_vfx.Blowup,
            Maid = u46._maid,
            Anchor = CFrame.new(Data.targetCFrame.Position) * CFrame.new(0, -2.5, 0) * CFrame.Angles(0, v49, 0)
        });
        u51:ScaleTo(1.2);
        PlayAttachment(u51);
        local v52 = script_vfx.WindDecal2:Clone();
        v52:ScaleTo(8);
        PlayMesh({
            EndT = 1,
            Model = v52,
            Anchor = u51:GetPivot() * CFrame.new(0, -1, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
            Info = TweenInfo.new(6, Enum.EasingStyle.Sine)
        });
        local v53 = script_vfx.WindDecal2:Clone();
        v53.Start.Decal.Color3 = Color3.new(v50.Instance.Color.R * 3, v50.Instance.Color.G * 3, v50.Instance.Color.B * 3);
        v53:ScaleTo(12);
        local v54 = {
            EndT = 1,
            Model = v53
        };
        local v55 = u51:GetPivot() * CFrame.new(0, 22, 0);
        local CFrame_Angles = CFrame.Angles;
        local v56 = Random_new_ret:NextNumber(-360, 360);
        v54.Anchor = v55 * CFrame_Angles(0, math.rad(v56), 1.5707963267948966);
        v54.Info = TweenInfo.new(2, Enum.EasingStyle.Sine);
        PlayMesh(v54);
        local v57 = script_vfx.LingerMesh:Clone();
        v57.Start.Decal.Color3 = Color3.new(v50.Instance.Color.R * 3, v50.Instance.Color.G * 3, v50.Instance.Color.B * 3);
        v57:ScaleTo(12);
        local v58 = {
            EndT = 1,
            Model = v57
        };
        local v59 = u51:GetPivot() * CFrame.new(0, 12, 0);
        local CFrame_Angles2 = CFrame.Angles;
        local v60 = Random_new_ret:NextNumber(-360, 360);
        v58.Anchor = v59 * CFrame_Angles2(0, math.rad(v60), 0);
        v58.Info = TweenInfo.new(4, Enum.EasingStyle.Quad);
        PlayMesh(v58);
        local v61 = script_vfx.Big:Clone();
        v61.Start.Decal.Color3 = Color3.new(v50.Instance.Color.R * 3, v50.Instance.Color.G * 3, v50.Instance.Color.B * 3);
        v61:ScaleTo(1);
        local v62 = {
            EndT = 1,
            Model = v61
        };
        local v63 = u51:GetPivot() * CFrame.new(0, -80, 0);
        local CFrame_Angles3 = CFrame.Angles;
        local v64 = Random_new_ret:NextNumber(-360, 360);
        v62.Anchor = v63 * CFrame_Angles3(0, math.rad(v64), 0);
        v62.Info = TweenInfo.new(1, Enum.EasingStyle.Quad);
        PlayMesh(v62);

        if u48 then
            lightingmanager.Trigger({
                FadeInTime = 0,
                SustainTime = 0.3,
                FadeOutTime = 1.5,
                MaxDistance = 450,
                RequiresLineOfSight = true,
                LookSensitivity = 0.6,
                Source = u51:GetPivot(),
                Instances = { {
                        Class = "BloomEffect",
                        Properties = {
                            Intensity = 2,
                            Size = 35,
                            Threshold = 0.8
                        }
                    }, {
                        Class = "ColorCorrectionEffect",
                        Properties = {
                            Contrast = 1.5,
                            Saturation = -0.5
                        }
                    } }
            });
        end;

        local function YEA() -- Line: 494
            -- upvalues: u51 (copy), Random_new_ret (ref), Trail (ref), script_vfx (ref)
            local Position = u51:GetPivot().Position;
            local v65 = Random_new_ret:NextNumber(-40, -20);
            local v66 = Position - Vector3.new(0, v65, 0);

            for i = 1, 30 do
                local v67 = Random_new_ret:NextNumber(-1, 1);
                local v68 = Random_new_ret:NextNumber(0.1, 1);
                local Vector3_new_ret = Vector3.new(v67, v68, Random_new_ret:NextNumber(-1, 1));
                local v69 = {
                    Drag = 1,
                    Spread = 75,
                    Gravity = Vector3.new(0, -5, 0),
                    TurbulenceStrength = 350,
                    Speed = Random_new_ret:NextNumber(120, 150),
                    LifeTime = Random_new_ret:NextNumber(1, 2.5)
                };
                Trail.Create(v66, Vector3_new_ret, script_vfx.NewTrail, v69);
                task.wait(0.01);
                local _ = i;
            end;
        end;

        task.wait(0.25);
        YEA();
    end);
    wait(20);

    if not u47 then
        u47 = true;
        u46._maid:doCleaning();
    end;
end;

return v1;