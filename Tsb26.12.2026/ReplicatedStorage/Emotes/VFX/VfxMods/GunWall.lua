-- ModuleScript: GunWall
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/GunWall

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
local RaiseZIndex = libraryNew.RaiseZIndex;
local Able = libraryNew.Able;
local LifeScale = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local QuickWeld = libraryNew.QuickWeld;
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
local ZLib = require(game.ReplicatedStorage.Resources.CosmicUtils.ZLib);
local Crater = require(game.ReplicatedStorage.Resources.CosmicUtils.ZLib.Crater);

function v1.FirstEvent(p3) -- Line: 43
    -- upvalues: u2 (copy), Maid (copy), ZLib (copy), Crater (copy), Random_new_ret (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), PlayMesh (copy), TweenService (copy), EFP (copy), LifeScale (copy), RaiseZIndex (copy)
    local Data = p3.Data;
    local part = Data.part;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 58
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 65
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 71, Name: FirstEvent
        -- upvalues: ZLib (ref), HumanoidRootPart (copy), Crater (ref), Random_new_ret (ref), QuickFX (ref), script_vfx (ref), u4 (copy), PlayAttachment (ref), PlayMesh (ref), Victim (copy), TweenService (ref), part (copy), Char (copy), EFP (ref), LifeScale (ref), RaiseZIndex (ref)
        ZLib.Crater.GroundRocks({
            amount = 4,
            radius = 6,
            size = Vector3.new(3, 0.75, 1.5),
            origin = HumanoidRootPart.Position,
            direction = HumanoidRootPart.CFrame.LookVector * 5,
            config = {
                lingerTime = NumberRange.new(1, 1.6)
            }
        });
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map };
        local v6 = game.Workspace:Raycast(HumanoidRootPart.CFrame.Position, HumanoidRootPart.CFrame.LookVector * 5, RaycastParams_new_ret);

        if v6 then
            local v7, v8, v9 = HumanoidRootPart.CFrame:ToOrientation();
            Crater.FlyingRocks({
                Direction = "Back",
                MinSize = Vector3.new(0.35, 0.35, 0.35),
                MaxSize = Vector3.new(0.8, 0.8, 0.8),
                SpeedMin = 44,
                SpeedMax = 89,
                SpreadAngle = 83,
                Lifetime = 2,
                Drag = 0.2,
                Bounciness = 0.5,
                Friction = 0.4,
                MaxBounces = 4,
                MinSpeed = 5,
                FadeTime = 0.5,
                LandSide = "up",
                Origin = CFrame.new(v6.Position) * CFrame.Angles(v7, v8, v9),
                Amount = Random_new_ret:NextNumber(2, 3) * 4,
                Gravity = workspace.Gravity,
                Parent = workspace:FindFirstChild("Thrown"),

                done = function(p10) -- Line: 109, Name: done
                    -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), PlayAttachment (ref)
                    PlayAttachment((QuickFX({
                        FX = script_vfx.SmokeBoom,
                        Maid = u4._maid,
                        Anchor = p10
                    })));
                end
            });
        end;

        local v11 = script_vfx.Ring:Clone();
        v11:ScaleTo(0.4);
        PlayMesh({
            T = 0,
            EndT = 1,
            Model = v11,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -3) * CFrame.Angles(1.5707963267948966, 0, 0),
            Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
        });
        local v12 = u4._maid:give(Instance.new("Highlight"));
        v12.FillTransparency = 0;
        v12.OutlineTransparency = 1;
        v12.DepthMode = Enum.HighlightDepthMode.Occluded;
        v12.FillColor = Color3.fromRGB(255, 255, 255);
        v12.Parent = Victim;
        TweenService:Create(v12, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            FillTransparency = 1
        }):Play();
        game.Debris:AddItem(v12, 0.05);
        local v13 = QuickFX({
            FX = script_vfx.WallSlam,
            Maid = u4._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -3)
        });
        v13:ScaleTo(1);

        for _, descendant in pairs(v13:GetDescendants()) do
            if descendant.Name == "Burst" or descendant.Name == "Burstfall" then
                descendant.Color = ColorSequence.new(part.Color);
            end;
        end;

        PlayAttachment(v13);
        task.wait(0.4);

        local function shoot() -- Line: 147
            -- upvalues: Random_new_ret (ref), script_vfx (ref), Char (ref), EFP (ref), LifeScale (ref), PlayAttachment (ref), RaiseZIndex (ref), QuickFX (ref), u4 (ref), HumanoidRootPart (ref), part (ref), Crater (ref), Victim (ref), TweenService (ref)
            local v14 = Random_new_ret:NextNumber(0.8, 1.2) * 0.8;
            local v15 = script_vfx.Shoot:Clone();
            v15:PivotTo(Char:GetPivot() * CFrame.new(0, 0, -1) * CFrame.Angles(0, 3.141592653589793, 0));
            v15.Parent = EFP;
            game.Debris:AddItem(v15, 3);
            LifeScale({
                Scale = 0.7,
                FX = v15
            });
            PlayAttachment(v15);
            PlayAttachment(v15);
            v15:ScaleTo(v14);
            RaiseZIndex({
                Count = 1,
                FX = v15
            });
            local v16 = QuickFX({
                FX = script_vfx.Shootslam,
                Maid = u4._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -3)
            });
            v16:ScaleTo(1.5);

            for _, descendant in pairs(v16:GetDescendants()) do
                if descendant.Name == "Burst" or descendant.Name == "Burstfall" then
                    descendant.Color = ColorSequence.new(part.Color);
                end;
            end;

            PlayAttachment(v16);
            LifeScale({
                Scale = 0.1,
                FX = v16
            });
            local RaycastParams_new_ret2 = RaycastParams.new();
            RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret2.FilterDescendantsInstances = { game.Workspace.Map };
            local v17 = game.Workspace:Raycast(HumanoidRootPart.CFrame.Position, HumanoidRootPart.CFrame.LookVector * 5, RaycastParams_new_ret2);

            if v17 then
                local v18, v19, v20 = HumanoidRootPart.CFrame:ToOrientation();
                Crater.FlyingRocks({
                    Direction = "Back",
                    MinSize = Vector3.new(0.35, 0.35, 0.35),
                    MaxSize = Vector3.new(0.8, 0.8, 0.8),
                    SpeedMin = 33,
                    SpeedMax = 66.75,
                    SpreadAngle = 83,
                    Lifetime = 2,
                    Drag = 0.2,
                    Bounciness = 0.5,
                    Friction = 0.4,
                    MaxBounces = 4,
                    MinSpeed = 5,
                    FadeTime = 0.5,
                    LandSide = "up",
                    Origin = CFrame.new(v17.Position) * CFrame.Angles(v18, v19, v20),
                    Amount = Random_new_ret:NextNumber(2, 3),
                    Gravity = workspace.Gravity,
                    Parent = workspace:FindFirstChild("Thrown"),

                    done = function(p21) -- Line: 198, Name: done
                        -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), PlayAttachment (ref)
                        PlayAttachment((QuickFX({
                            FX = script_vfx.SmokeBoom,
                            Maid = u4._maid,
                            Anchor = p21
                        })));
                    end
                });
            end;

            local PointLight = Instance.new("PointLight");
            PointLight.Brightness = 5 * v14;
            PointLight.Color = Color3.new(1, 0.623529, 0.0980392);
            PointLight.Range = 10 * v14;
            PointLight.Parent = v15.PrimaryPart;
            game.Debris:AddItem(PointLight, 0.05);
            task.delay(0.025, function() -- Line: 213
                -- upvalues: Victim (ref), TweenService (ref)
                local Highlight = Instance.new("Highlight");
                Highlight.FillTransparency = 0;
                Highlight.OutlineTransparency = 1;
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.FillColor = Color3.new(1, 0, 0);
                Highlight.Parent = Victim;
                TweenService:Create(Highlight, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                    FillTransparency = 1
                }):Play();
                game.Debris:AddItem(Highlight, 0.05);
            end);
        end;

        for i = 1, 4 do
            shoot();
            task.wait(0.15);
            local _ = i;
        end;
    end);
    wait(10);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

function v1.HitEvent(p22) -- Line: 241
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), PlayMesh (copy)
    local Data = p22.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim;
    local u23 = setmetatable({}, u2);
    u23._maid = Maid.new();
    local u24 = false;

    local function _() -- Line: 256
        -- upvalues: u24 (ref), u23 (copy)
        if not u24 then
            u24 = true;
            u23._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 263
        -- upvalues: u24 (ref), u23 (copy)
        if not u24 then
            u24 = true;
            u23._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 269, Name: HitEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u23 (copy), HumanoidRootPart (copy), PlayAttachment (ref), PlayMesh (ref)
        local v25 = QuickFX({
            FX = script_vfx.Hit2,
            Maid = u23._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0.5, -1, -1) * CFrame.Angles(0.4363323129985824, 0, 3.9269908169872414) * CFrame.new(0, -1, 0)
        });
        v25:ScaleTo(1.3);
        PlayAttachment(v25);
        PlayAttachment((QuickFX({
            FX = script_vfx.Hit3,
            Maid = u23._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, 0)
        })));
        local v26 = script_vfx.Ring:Clone();
        v26:ScaleTo(0.35);
        PlayMesh({
            T = 0.9,
            EndT = 1,
            Model = v26,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 2, 1) * CFrame.Angles(0, 0, -2.356194490192345),
            Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
        });
    end);
    wait(10);

    if not u24 then
        u24 = true;
        u23._maid:doCleaning();
    end;
end;

function v1.SpinEvent(p27) -- Line: 293
    -- upvalues: u2 (copy), Maid (copy), QuickWeld (copy), script_vfx (copy), PlayTween (copy), Able (copy)
    local Data = p27.Data;
    local Char = Data.Char;
    local _ = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim;
    local u28 = setmetatable({}, u2);
    u28._maid = Maid.new();
    local u29 = false;

    local function _() -- Line: 307
        -- upvalues: u29 (ref), u28 (copy)
        if not u29 then
            u29 = true;
            u28._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 314
        -- upvalues: u29 (ref), u28 (copy)
        if not u29 then
            u29 = true;
            u28._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 318, Name: SpinEvent
        -- upvalues: QuickWeld (ref), script_vfx (ref), u28 (copy), Char (copy), PlayTween (ref), Able (ref)
        local v30 = QuickWeld({
            FX = script_vfx.DatSpin,
            Maid = u28._maid,
            P = Char.Torso
        });
        v30:ScaleTo(1.2);

        for _, descendant in pairs(v30:GetDescendants()) do
            if descendant:IsA("Beam") then
                local Transparency = descendant.Transparency;
                descendant.Transparency = NumberSequence.new(1);
                PlayTween(descendant, {
                    Time = 0.1,
                    EasingStyle = "Sine",
                    Goal = {
                        Transparency = Transparency
                    }
                });
            end;
        end;

        task.wait(0.4);

        for _, descendant in pairs(v30:GetDescendants()) do
            if descendant:IsA("Beam") then
                PlayTween(descendant, {
                    Time = 0.2,
                    EasingStyle = "Sine",
                    Goal = {
                        Transparency = NumberSequence.new(1)
                    }
                });
            end;
        end;

        Able({
            On = false,
            FX = v30
        });
    end);
    wait(10);

    if not u29 then
        u29 = true;
        u28._maid:doCleaning();
    end;
end;

function v1.ChargeEvent(p31) -- Line: 347
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), RaiseZIndex (copy), Able (copy), TweenService (copy), Random_new_ret (copy), EFP (copy), LifeScale (copy), PlayAttachment (copy), QuickFX (copy), PlayMesh (copy)
    local Data = p31.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Victim = Data.Victim;
    local u32 = setmetatable({}, u2);
    u32._maid = Maid.new();
    local u33 = false;

    local function _() -- Line: 362
        -- upvalues: u33 (ref), u32 (copy)
        if not u33 then
            u33 = true;
            u32._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 369
        -- upvalues: u33 (ref), u32 (copy)
        if not u33 then
            u33 = true;
            u32._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 375, Name: ChargeEvent
        -- upvalues: u32 (copy), script_vfx (ref), Char (copy), RaiseZIndex (ref), Able (ref), TweenService (ref), Random_new_ret (ref), EFP (ref), LifeScale (ref), PlayAttachment (ref), Victim (copy), QuickFX (ref), HumanoidRootPart (copy), PlayMesh (ref)
        local v34 = u32._maid:give(script_vfx.Enabled:Clone());
        v34.Parent = Char.Deagle.Weapon;
        RaiseZIndex({
            Count = 3,
            FX = v34
        });
        Able({
            On = true,
            FX = v34
        });
        local PointLight = Instance.new("PointLight");
        PointLight.Brightness = 0;
        PointLight.Color = Color3.new(1, 0.623529, 0.0980392);
        PointLight.Range = 6;
        PointLight.Parent = Char.Deagle.Weapon;
        game.Debris:AddItem(PointLight, 1.05);
        TweenService:Create(PointLight, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
            Brightness = 1
        }):Play();
        task.wait(0.25);
        PointLight:Destroy();
        Able({
            On = false,
            FX = v34
        });
        v34:Destroy();
        local v35 = Random_new_ret:NextNumber(0.8, 1.2) * 1.1;
        local v36 = script_vfx.Shoot:Clone();
        v36:PivotTo(Char:GetPivot() * CFrame.new(0, 1, -1) * CFrame.Angles(0, -1.5707963267948966, 0) * CFrame.Angles(-0.2617993877991494, 0, 0));
        v36.Parent = EFP;
        game.Debris:AddItem(v36, 3);
        LifeScale({
            Scale = 1,
            FX = v36
        });
        PlayAttachment(v36);
        PlayAttachment(v36);
        v36:ScaleTo(v35);
        RaiseZIndex({
            Count = 1,
            FX = v36
        });
        local PointLight2 = Instance.new("PointLight");
        PointLight2.Brightness = 5 * v35;
        PointLight2.Color = Color3.new(1, 0.623529, 0.0980392);
        PointLight2.Range = 10 * v35;
        PointLight2.Parent = v36.PrimaryPart;
        game.Debris:AddItem(PointLight2, 0.05);
        task.delay(0.025, function() -- Line: 414
            -- upvalues: Victim (ref), TweenService (ref)
            local Highlight = Instance.new("Highlight");
            Highlight.FillTransparency = 0;
            Highlight.OutlineTransparency = 1;
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillColor = Color3.new(1, 0, 0);
            Highlight.Parent = Victim;
            TweenService:Create(Highlight, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                FillTransparency = 1
            }):Play();
            game.Debris:AddItem(Highlight, 0.05);
        end);
        local v37 = QuickFX({
            FX = script_vfx.ShootFloor,
            Maid = u32._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(2, -HumanoidRootPart.Size.Y * 1.4, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
        });
        v37:ScaleTo(1);
        PlayAttachment(v37);
        local v38 = script_vfx.Ring2:Clone();
        v38:ScaleTo(0.25);
        PlayMesh({
            T = 0.5,
            EndT = 1,
            Model = v38,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 2, 0) * CFrame.Angles(0, 0, 0.7853981633974483),
            Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
        });
    end);
    wait(10);

    if not u33 then
        u33 = true;
        u32._maid:doCleaning();
    end;
end;

return v1;