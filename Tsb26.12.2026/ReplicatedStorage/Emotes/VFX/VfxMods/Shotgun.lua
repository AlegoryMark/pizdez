-- ModuleScript: Shotgun
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Shotgun

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local _ = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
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
local _ = libraryNew.EditableMeshShader;
local _ = libraryNew.Shake;
local Libraryyyy2 = require(game.ReplicatedStorage.Resources.Libraryyyy2);
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local ShotgunAdditions = require(script.Parent.ShotgunAdditions);

function v1.FirstEvent(p3) -- Line: 43
    -- upvalues: u2 (copy), Maid (copy), ShotgunAdditions (copy)
    local Data = p3.Data;
    local Char = Data.Char;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;
    task.delay(3, function() -- Line: 50, Name: Clean
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 60
        -- upvalues: ShotgunAdditions (ref), Char (copy), Data (copy)
        ShotgunAdditions(Char, Data.quickfire);
    end);
    wait(3);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

function v1.ChargeEvent(p6) -- Line: 68
    -- upvalues: u2 (copy), Maid (copy), Able (copy)
    local Data = p6.Data;
    local Char = Data.Char;
    local u7 = setmetatable({}, u2);
    u7._maid = Maid.new();
    local u8 = false;
    task.delay(5, function() -- Line: 76, Name: Clean
        -- upvalues: u8 (ref), u7 (copy)
        if not u8 then
            u8 = true;
            u7._maid:doCleaning();
        end;
    end);
    local u9 = nil;

    if not Data.quickfire then
        local PlayingAnimationTracks = Char.Humanoid:GetPlayingAnimationTracks();

        for i = 1, #PlayingAnimationTracks do
            if PlayingAnimationTracks[i].Animation.AnimationId == "rbxassetid://113371045983638" then
                u9 = PlayingAnimationTracks[i];
                break;
            end;

            local _ = i;
        end;

        local u10 = false;

        local function check() -- Line: 96
            -- upvalues: u10 (ref), u9 (ref)
            if not u10 and (u9 and (not u9 or u9.IsPlaying)) then
                return false;
            end;

            u10 = true;

            return true;
        end;

        local v11;

        if u10 or not (u9 and (not u9 or u9.IsPlaying)) then
            u10 = true;
            v11 = true;
        else
            v11 = false;
        end;

        if v11 then
            return;
        end;
    end;

    task.spawn(function() -- Line: 107
        -- upvalues: u7 (copy), Char (copy), Able (ref), Data (copy), u9 (ref)
        local u12 = u7._maid:give(script.Enabled:Clone());
        u12.Parent = Char.Shotgun.Handle;
        Able({
            On = true,
            FX = u12
        });

        if not Data.quickfire and u9 then
            u9.Stopped:Once(function() -- Line: 113
                -- upvalues: Able (ref), u12 (copy)
                Able({
                    On = false,
                    FX = u12
                });
            end);
        end;

        task.wait(0.3);
        Able({
            On = false,
            FX = u12
        });
    end);
    wait(3);

    if not u8 then
        u8 = true;
        u7._maid:doCleaning();
    end;
end;

function v1.ShootEvent(p13) -- Line: 126
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), Random_new_ret (copy), LifeScale (copy), Libraryyyy2 (copy), EFP (copy), TweenService (copy), dtwait (copy)
    local Char = p13.Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local u14 = setmetatable({}, u2);
    u14._maid = Maid.new();
    local u15 = false;
    task.delay(5, function() -- Line: 135, Name: Clean
        -- upvalues: u15 (ref), u14 (copy)
        if not u15 then
            u15 = true;
            u14._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 144
        -- upvalues: HumanoidRootPart (copy), QuickFX (ref), script_vfx (ref), u14 (copy), PlayAttachment (ref), Char (copy), Random_new_ret (ref), LifeScale (ref), Libraryyyy2 (ref), EFP (ref), TweenService (ref), dtwait (ref)
        local TweenService2 = game:GetService("TweenService");
        local CFrame2 = HumanoidRootPart.CFrame;
        local Position = (CFrame2 * CFrame.new(0, 0.5, 0)).Position;
        local LookVector = CFrame2.LookVector;
        local v16 = QuickFX({
            FX = script_vfx.Shoot,
            Maid = u14._maid,
            Anchor = CFrame2 * CFrame.new(0, 0, -4)
        });
        PlayAttachment(v16);
        game.Debris:AddItem(v16, 5);
        local v17 = { workspace.Map };

        for _, child in ipairs(workspace.Live:GetChildren()) do
            if child ~= Char then
                v17[#v17 + 1] = child;
            end;
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.IgnoreWater = true;
        RaycastParams_new_ret.FilterDescendantsInstances = v17;
        local shared_OnScreen_ret = shared.OnScreen(HumanoidRootPart.Position);
        (function(p18, p19, p20, p21) -- Line: 170, Name: FireShotgun
            -- upvalues: shared_OnScreen_ret (copy), Random_new_ret (ref), RaycastParams_new_ret (copy), u14 (ref), script_vfx (ref), LifeScale (ref), Libraryyyy2 (ref), EFP (ref), HumanoidRootPart (ref), TweenService (ref), TweenService2 (copy), dtwait (ref)
            if not shared_OnScreen_ret then
                return;
            end;

            local v22 = Random_new_ret:NextNumber(20, 30);
            local Unit = p19.Unit;
            local math_rad_ret = math.rad(p21);
            local v23 = math_rad_ret / 2;
            local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), Unit);
            local v24 = 4;

            for i = 1, p20 do
                local v25 = math.random() * math_rad_ret - v23;
                local v26 = math.random() * math_rad_ret - v23;
                local LookVector2 = (CFrame_lookAt_ret * CFrame.Angles(v26, v25, 0)).LookVector;
                local v27 = workspace:Raycast(p18, LookVector2 * v22, RaycastParams_new_ret);
                local v28 = p18 + LookVector2 * v22;

                if v27 then
                    v28 = v27.Position or v28;
                end;

                local Magnitude = (v28 - p18).Magnitude;
                local v29;

                if Magnitude < 0.05 or not shared_OnScreen_ret then
                    v29 = i;
                else
                    local Part = Instance.new("Part");
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.CastShadow = false;
                    Part.Material = Enum.Material.Neon;
                    Part.Color = Color3.fromRGB(255, 220, 150);
                    Part.Size = Vector3.new(0.9, 0.9, Magnitude);
                    Part.Parent = workspace.Thrown;
                    game.Debris:AddItem(Part, 1);
                    local v30 = p18:Lerp(v28, 0.5);
                    Part.CFrame = CFrame.lookAt(v30, v28);

                    if v27 and v24 > 0 then
                        local Instance2 = v27.Instance;

                        if not Instance2:IsDescendantOf(workspace.Live) then
                            local Normal = v27.Normal;

                            if math.abs(Normal.Y) < 0.1 then
                                v24 = v24 - 1;
                                local Position2 = v27.Position;
                                local v31 = u14._maid:give(script_vfx.BulletHitFX:Clone());
                                v31.Parent = workspace.Thrown;
                                v31:PivotTo(CFrame.new(Position2, Position2 + Normal));
                                LifeScale({
                                    FX = v31,
                                    Scale = Random_new_ret:NextNumber(0.3, 3)
                                });
                                game.Debris:AddItem(v31, 5);
                                Libraryyyy2.MeshEmit:GroupEmit(script.Meshes.BulletHit, v31.CFrame);
                                Libraryyyy2.Particles:Emit(v31);
                                local v32 = u14._maid:give(Instance.new("Part"));
                                v32.Size = Vector3.new(0.1, 0.1, 0.1);
                                v32.Anchored = true;
                                v32.CanCollide = false;
                                v32.Transparency = 1;
                                v32.CastShadow = false;
                                v32.CFrame = CFrame.new(Position2 + Normal, Normal) * CFrame.new(0, -1, 0);
                                v32.Parent = workspace.Thrown;
                                shared.repfire({
                                    Effect = "Ground Crater",
                                    Seed = math.random(1, 2000000000),
                                    start = v32.Position,
                                    ["end"] = v32.CFrame.lookVector * -10,
                                    amount = 2,
                                    nosound = true,
                                    nodebris = true,
                                    nosmoke = true,
                                    size = Random_new_ret:NextNumber(0.03, 0.05),
                                    sizemult = 0.15
                                });
                                local u33 = u14._maid:give(Instance.new("Part"));
                                local v34 = Random_new_ret:NextNumber(0.3, 0.6);
                                u33.Size = Vector3.new(v34, v34, v34);
                                u33.CFrame = CFrame.new(v32.Position) * CFrame.Angles(Random_new_ret:NextNumber(-4, 4), Random_new_ret:NextNumber(-4, 4), Random_new_ret:NextNumber(-4, 4));
                                u33.Material = Instance2.Material;
                                u33.Color = Instance2.Color;
                                u33.CastShadow = false;
                                u33.Parent = EFP;
                                local v35 = (HumanoidRootPart.Position - v32.Position).Unit * Random_new_ret:NextNumber(20, 40) * u33:GetMass();
                                local v36 = Random_new_ret:NextNumber(3, 9);
                                u33:ApplyImpulse(v35 + Vector3.new(0, v36, 0));
                                game.Debris:AddItem(u33, 3);
                                task.delay(Random_new_ret:NextNumber(1, 1.5), function() -- Line: 271
                                    -- upvalues: u33 (copy), TweenService (ref), Random_new_ret (ref)
                                    if u33 and u33.Parent then
                                        TweenService:Create(u33, TweenInfo.new(Random_new_ret:NextNumber(1, 2), Enum.EasingStyle.Sine), {
                                            Size = Vector3.new(0, 0, 0)
                                        }):Play();
                                        game.Debris:AddItem(u33, 2);
                                    end;
                                end);
                            end;
                        end;
                    end;

                    local v37 = TweenService2:Create(Part, TweenInfo.new(Random_new_ret:NextNumber(0.15, 0.3), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = Vector3.new(0.05, 0.05, 1),
                        Transparency = 1,
                        CFrame = CFrame.lookAt(v28 - LookVector2 * 0.5, v28)
                    });
                    v37:Play();
                    v37.Completed:Once(function() -- Line: 295
                        -- upvalues: Part (copy)
                        if Part then
                            Part:Destroy();
                        end;
                    end);

                    if i % 2 == 0 then
                        dtwait(0.01);
                        v29 = i;
                    else
                        v29 = i;
                    end;
                end;
            end;
        end)(Position, LookVector, 15, 25);
    end);
    wait(3);

    if not u15 then
        u15 = true;
        u14._maid:doCleaning();
    end;
end;

return v1;