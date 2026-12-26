-- ModuleScript: Awakening
-- Path: ReplicatedStorage/Resources/Shinji/Effects/Awakening

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Animations = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Animations"));
local Assets = ClientHooks.Assets;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local WorkspaceCutscenes = ClientHooks.WorkspaceCutscenes;
local RockParams = ClientHooks.RockParams;
local GroundLooks = ClientHooks.GroundLooks;
local PlayerGui = ClientHooks.PlayerGui;
local BarsUI = ClientHooks.BarsUI;
local AwakeningBarFrame = ClientHooks.AwakeningBarFrame;
local SkillsUI = ClientHooks.SkillsUI;
local Debris = ClientHooks.Debris;
local PartCache = ClientHooks.PartCache;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local BeamLightning = ClientHooks.BeamLightning;
local LocalPlayer = Players.LocalPlayer;
local workspace_CurrentCamera = workspace.CurrentCamera;
local u1 = nil;
local u2 = nil;
ClientHooks.OnCharacter(function(p3) -- Line: 29
    -- upvalues: u1 (ref), u2 (ref)
    u1 = p3;
    u2 = p3:WaitForChild("HumanoidRootPart");
end);

return {
    FASSet = function(p4) -- Line: 36, Name: FASSet
        -- upvalues: LocalPlayer (copy)
        local a = p4.a;
        LocalPlayer:SetAttribute("FriendId" .. a, p4.b);
        LocalPlayer:SetAttribute("FriendCount", a);
    end,

    FASSave = function(p5) -- Line: 45, Name: FASSave
        -- upvalues: ClientHooks (copy), VFXService (copy)
        local FriendAvatars = ClientHooks.FriendAvatars;

        if #FriendAvatars:GetChildren() > 7 then
            return;
        end;

        if FriendAvatars:FindFirstChild(p5.m.Name) then
            return;
        end;

        local v6 = p5.m:Clone();
        v6.Parent = FriendAvatars;
        VFXService.HighQualityAccessories.Build(v6);
    end,

    ShinjiAwkWalk = function(p7) -- Line: 57, Name: ShinjiAwkWalk
        -- upvalues: u2 (ref), TweenService (copy), VFXService (copy), u1 (ref)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") then
                child:Destroy();
            end;
        end;

        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.MaxForce = Vector3.new(120000, 0, 120000);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 1;
        BodyVelocity.Parent = u2;
        TweenService:Create(NumberValue, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
            Value = 4.6
        }):Play();
        local u8 = VFXService.CreateBind(u1, "ShinjiAwkWalk", function() -- Line: 72
            -- upvalues: BodyVelocity (copy)
            if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                BodyVelocity:Destroy();
            end;
        end);
        task.spawn(function() -- Line: 78
            -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy), u8 (copy)
            while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                task.wait();
            end;

            if u8 == nil or u8.Parent == nil then
                return;
            end;

            u8:Destroy();
        end);
    end,

    EShinjiAwkWalk = function(p9) -- Line: 94, Name: EShinjiAwkWalk
        -- upvalues: VFXService (copy), u1 (ref)
        local U = p9.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "ShinjiAwkRod", true);

        if U == u1 then
            VFXService.DestroyBind(u1, "ShinjiAwkWalk", true);
        end;
    end,

    ShinjiAwkS = function(p10) -- Line: 105, Name: ShinjiAwkS
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local U = p10.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v11 = Assets.Particles.Shinji.WarriorGrief.Step:Clone();
        v11.CFrame = U.HumanoidRootPart.CFrame;
        v11.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v11);
        Debris.AddItem(v11, 2);
    end,

    ShinjiAwkF = function(p12) -- Line: 117, Name: ShinjiAwkF
        -- upvalues: Assets (copy), RockParams (copy), PartCache (copy), GroundLooks (copy), TweenService (copy), BeamLightning (copy), WorkspaceVFX (copy), Debris (copy), VFXService (copy)
        local U = p12.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local Fall = Assets.Particles.Shinji.WarriorGrief.Fall;
        local CFrame_new_ret = CFrame.new(0, 0, 2);

        local function Function1() -- Line: 128
            -- upvalues: U (copy), CFrame_new_ret (copy), RockParams (ref), PartCache (ref), GroundLooks (ref), TweenService (ref)
            if U == nil or U.Parent == nil then
                return;
            end;

            local v13 = U.HumanoidRootPart.CFrame * CFrame_new_ret;
            local math_random_ret = math.random(-180, 180);
            local math_random_ret2 = math.random(-37.5, -5);
            local v14 = v13 * CFrame.Angles(0, math.rad(math_random_ret), 0) * CFrame.new(0, 0, math_random_ret2).Position + Vector3.new(0, 20, 0);
            local v15 = workspace:Raycast(v14, Vector3.new(0, -300, 0), RockParams);

            if v15 then
                local v16 = math.random(125, 450) * 0.02175;
                local math_random_ret3 = math.random(-360, 360);
                local math_random_ret4 = math.random(-360, 360);
                local math_random_ret5 = math.random(-360, 360);
                local math_random_ret6 = math.random(-360, 360);
                local math_random_ret7 = math.random(-360, 360);
                local math_random_ret8 = math.random(-360, 360);
                local v17 = math.random(10, 25) * 0.1 / 1.75;
                local Part = PartCache:GetPart();
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = true;
                Part.Position = v15.Position + Vector3.new(0, -5, 0);
                Part.Orientation = vector.create(math_random_ret3, math_random_ret4, math_random_ret5);
                Part.Transparency = 0;

                if GroundLooks[v15.Material] then
                    Part.Material = GroundLooks[v15.Material].Material;
                    Part.Color = GroundLooks[v15.Material].Color;
                else
                    Part.Color = v15.Instance.Color;
                    Part.Material = v15.Material;
                end;

                Part.Size = vector.create(v16, v16, v16);
                local TweenInfo_new_ret = TweenInfo.new(v17, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                local v18 = {
                    Size = Vector3.new(0, 0, 0)
                };
                local Position = Part.Position;
                local math_random_ret9 = math.random(15, 35);
                v18.Position = Position + vector.create(0, math_random_ret9, 0);
                v18.Orientation = vector.create(math_random_ret6, math_random_ret7, math_random_ret8);
                local v19 = TweenService:Create(Part, TweenInfo_new_ret, v18);
                v19.Completed:Once(function() -- Line: 158
                    -- upvalues: PartCache (ref), Part (copy)
                    PartCache:ReturnPart(Part);
                end);
                v19:Play();
            end;
        end;

        local CFrame_new_ret2 = CFrame.new(0, 3, 2);
        local CFrame_new_ret3 = CFrame.new(5, 5, 0);

        local function LightningCircle(p20, p21, p22, p23, p24, p25) -- Line: 167
            -- upvalues: U (copy), Fall (copy), CFrame_new_ret2 (copy), BeamLightning (ref), CFrame_new_ret3 (copy)
            if U == nil or U.Parent == nil then
                return;
            end;

            local CFrame2 = U.HumanoidRootPart.CFrame;
            local math_random_ret = math.random(-15, 15);
            local math_random_ret2 = math.random(-15, 15);
            local v26 = p25 or 1;
            local v27 = Fall.LightningPoints:Clone();
            v27:PivotTo(CFrame2 * CFrame_new_ret2 * CFrame.Angles(math.rad(math_random_ret), 0, (math.rad(math_random_ret2))));
            v27:ScaleTo(p24 or math.random(10, 15) * 0.1);
            local v28 = 0.15 / v26;
            local v29 = 0.55 / v26;
            local v30 = 0.5 / v26;
            BeamLightning.new(v27.LP1, v27.LP2, 8, 7, CFrame_new_ret3, p21 or 0.5, p22 or math.random(1, 3), p23 or 0.5, v30, "Cubic", "Out", 0.25, 1.0125, nil, p20):Destroy(v28, v29, "Bounce", "Out");
            BeamLightning.new(v27.LP2, v27.LP3, 8, 7, CFrame_new_ret3, p21 or 0.5, p22 or math.random(1, 3), p23 or 0.5, v30, "Cubic", "Out", 0.25, 1.0125, nil, p20):Destroy(v28, v29, "Bounce", "Out");
            BeamLightning.new(v27.LP3, v27.LP4, 8, 7, CFrame_new_ret3, p21 or 0.5, p22 or math.random(1, 3), p23 or 0.5, v30, "Cubic", "Out", 0.25, 1.0125, nil, p20):Destroy(v28, v29, "Bounce", "Out");
            BeamLightning.new(v27.LP4, v27.LP1, 8, 7, CFrame_new_ret3, p21 or 0.5, p22 or math.random(1, 3), p23 or 0.5, v30, "Cubic", "Out", 0.25, 1.0125, nil, p20):Destroy(v28, v29, "Bounce", "Out");
            v27:Destroy();
        end;

        local function LightningRod(p31) -- Line: 187
            -- upvalues: U (copy), Fall (copy), CFrame_new_ret (copy), BeamLightning (ref)
            if U == nil or U.Parent == nil then
                return;
            end;

            local CFrame2 = U.HumanoidRootPart.CFrame;
            local math_random_ret = math.random(-25, -5);
            local math_random_ret2 = math.random(-180, 180);
            local v32 = p31 or 1;
            local v33 = Fall.LightningStrike:Clone();
            v33:PivotTo(CFrame2 * CFrame_new_ret * CFrame.Angles(0, math.rad(math_random_ret2), 0) * CFrame.new(math_random_ret, -3, 0));
            BeamLightning.new(v33.Top, v33.Bottom, 10, 10, CFrame.new(math.random(-10, 10), 0, 0), 1, math.random(2, 4), math.random(2, 4), 0.5 / v32, "Cubic", "Out", 0.25, 0.75, nil, Fall.Beam2):Destroy(0.25 / v32, 0.55 / v32, "Bounce", "Out");
            v33:Destroy();
        end;

        local function LightningRod2(p34) -- Line: 200
            -- upvalues: U (copy), Fall (copy), CFrame_new_ret (copy), BeamLightning (ref)
            if U == nil or U.Parent == nil then
                return;
            end;

            local CFrame2 = U.HumanoidRootPart.CFrame;
            local math_random_ret = math.random(-25, -5);
            local math_random_ret2 = math.random(-180, 180);
            local math_random_ret3 = math.random(-75, 75);
            local math_random_ret4 = math.random(-75, 75);
            local v35 = Fall.LightningStrike2:Clone();
            v35:PivotTo(CFrame2 * CFrame_new_ret * CFrame.Angles(0, math.rad(math_random_ret2), 0) * CFrame.new(math_random_ret, -3, 0) * CFrame.Angles(math.rad(math_random_ret3), 0, (math.rad(math_random_ret4))));
            BeamLightning.new(v35.Top, v35.Bottom, 7, 10, CFrame.new(math.random(-10, 10), 0, 0), 1, math.random(2, 4), math.random(2, 4), 0.5 / (p34 or 1), "Cubic", "Out", 0.25, 0.75, nil, Fall.Beam2):Destroy(0.15, 0.55, "Bounce", "Out");
            v35:Destroy();
        end;

        local CFrame_new_ret4 = CFrame.new(0, 14, 2);
        local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
        local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
        local TweenInfo_new_ret3 = TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local TweenInfo_new_ret4 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local CFrame_new_ret5 = CFrame.new(-15, 0, 0);
        local u36 = {
            Transparency = 1
        };
        local CFrame_new_ret6 = CFrame.new(0, -5, 0);
        local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 0);

        local function Function3() -- Line: 226
            -- upvalues: U (copy), LightningCircle (copy), Fall (copy), LightningRod (copy), LightningRod2 (copy), CFrame_new_ret4 (copy), CFrame_new_ret (copy), WorkspaceVFX (ref), TweenService (ref), TweenInfo_new_ret (copy), CFrame_new_ret5 (copy), TweenInfo_new_ret2 (copy), u36 (copy), TweenInfo_new_ret3 (copy), CFrame_new_ret6 (copy), CFrame_Angles_ret (copy), Debris (ref)
            if U == nil or U.Parent == nil then
                return;
            end;

            local CFrame2 = U.HumanoidRootPart.CFrame;
            LightningCircle(Fall.Beam2, 0, math.random(25, 100) * 0.01, 0);
            LightningRod();
            LightningRod2();
            local v37 = Fall.GroundSW2:Clone();
            v37.CFrame = CFrame2 * CFrame_new_ret4 * CFrame.Angles(0, math.random(-15, 15), 1.5707963267948966);
            local v38 = Fall.GroundCircle2:Clone();
            v38.CFrame = CFrame2 * CFrame_new_ret * CFrame.Angles(0, math.random(-8, 8), 0);
            v37.Parent = WorkspaceVFX;
            v38.Parent = WorkspaceVFX;
            TweenService:Create(v37, TweenInfo_new_ret, {
                Transparency = 1,
                Size = v37.Size + Vector3.new(-20, 50, 50),
                CFrame = v37.CFrame * CFrame_new_ret5
            }):Play();
            TweenService:Create(v38.Mesh, TweenInfo_new_ret2, {
                Scale = Vector3.new(0.0465, 0.016, 0.0465)
            }):Play();
            TweenService:Create(v38.Decal, TweenInfo_new_ret2, u36):Play();
            TweenService:Create(v38, TweenInfo_new_ret3, {
                CFrame = v38.CFrame * CFrame_new_ret6 * CFrame_Angles_ret
            }):Play();
            Debris.AddItem(v38, 0.5);
            Debris.AddItem(v37, 0.5);
        end;

        local CFrame_new_ret7 = CFrame.new(0, 9, 2);
        local CFrame_Angles_ret2 = CFrame.Angles(0, 0, -1.5707963267948966);
        local CFrame_Angles_ret3 = CFrame.Angles(-1.5707963267948966, 0, 0);

        local function Function4() -- Line: 249
            -- upvalues: U (copy), Fall (copy), CFrame_new_ret7 (copy), CFrame_Angles_ret2 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u36 (copy), CFrame_Angles_ret3 (copy), WorkspaceVFX (ref)
            if U == nil or U.Parent == nil then
                return;
            end;

            local CFrame2 = U.HumanoidRootPart.CFrame;
            local u39 = Fall.SwirlWind:Clone();
            u39.CFrame = CFrame2 * CFrame_new_ret7 * CFrame_Angles_ret2 * CFrame.Angles(math.random(-15, 15), 0, 0);
            local v40 = TweenService:Create(u39.Decal, TweenInfo_new_ret4, u36);
            local v41 = TweenService:Create(u39, TweenInfo_new_ret4, {
                CFrame = u39.CFrame * CFrame_Angles_ret3
            });
            v41.Completed:Once(function() -- Line: 256
                -- upvalues: u39 (copy)
                if u39 ~= nil and u39.Parent ~= nil then
                    u39:Destroy();
                end;
            end);
            u39.Parent = WorkspaceVFX;
            v40:Play();
            v41:Play();
        end;

        local task_spawn_ret = task.spawn(function() -- Line: 265
            -- upvalues: Function1 (copy), LightningCircle (copy), Fall (copy), Function3 (copy), Function4 (copy)
            local v42 = 0;

            while true do
                local v43 = v42 + 1;

                if v43 % 3 == 0 then
                    task.spawn(Function1);
                end;

                if v43 % 4 == 0 then
                    task.spawn(LightningCircle, Fall.Beam2);
                end;

                if v43 % 6 == 0 then
                    task.spawn(Function3);
                end;

                if v43 % 8 == 0 then
                    task.spawn(Function4);
                end;

                v42 = v43 >= 8 and 0 or v43;
                task.wait(0.025);
            end;
        end);
        local u44 = Fall.FallEnable:Clone();
        u44.Attach.Part0 = U.HumanoidRootPart;
        u44.Parent = WorkspaceVFX;
        VFXService.CreateBind(U, "ShinjiAwkFall", function() -- Line: 292
            -- upvalues: task_spawn_ret (ref), u44 (copy), Debris (ref)
            pcall(function() -- Line: 293
                -- upvalues: task_spawn_ret (ref)
                task.cancel(task_spawn_ret);
            end);
            task_spawn_ret = nil;

            if u44 ~= nil and u44.Parent ~= nil then
                u44.Attach:Destroy();
                u44.Anchored = true;

                for _, descendant in u44:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                Debris.AddItem(u44, 1);
            end;
        end);
        local TweenInfo_new_ret5 = TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
        local CFrame2 = U.HumanoidRootPart.CFrame;
        local v45 = Fall.GroundSW1:Clone();
        v45.CFrame = CFrame2 * CFrame.new(0, 3.5, 2) * CFrame.Angles(0, 0, 1.5707963267948966);
        local v46 = Fall.GroundCircle:Clone();
        v46.CFrame = CFrame2 * CFrame.new(0, -3, 2);
        local v47 = Fall.Emit:Clone();
        v47.CFrame = CFrame2;
        local v48 = Fall.FallEmit:Clone();
        v48.Position = U.HumanoidRootPart.Position - Vector3.new(0, 3, 0);
        v47.Parent = WorkspaceVFX;
        v48.Parent = WorkspaceVFX;
        v45.Parent = WorkspaceVFX;
        v46.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v47);
        VFXService.EmitParticlesInInstance(v48);
        VFXService.EmitParticlesInInstance(u44);
        TweenService:Create(v45, TweenInfo_new_ret, {
            Transparency = 1,
            Size = v45.Size + Vector3.new(-10, 12, 12),
            CFrame = v45.CFrame * CFrame.new(-5, 0, 0)
        }):Play();
        TweenService:Create(v46.Mesh, TweenInfo_new_ret5, {
            Scale = Vector3.new(0.015, 0.005, 0.015)
        }):Play();
        TweenService:Create(v46.Decal, TweenInfo_new_ret5, u36):Play();
        TweenService:Create(v46, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            CFrame = v46.CFrame * CFrame.new(0, -1, 0) * CFrame_Angles_ret
        }):Play();
        Debris.AddItem(v47, 5);
        Debris.AddItem(v48, 5);
        Debris.AddItem(v45, 5);
        Debris.AddItem(v46, 5);
    end,

    ShinjiAwkSO = function(p49) -- Line: 335, Name: ShinjiAwkSO
        -- upvalues: VFXService (copy), Assets (copy), GroundLooks (copy), WorkspaceVFX (copy), TweenService (copy), RockParams (copy), PartCache (copy), RunService (copy), Debris (copy), BeamLightning (copy)
        local U = p49.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "ShinjiAwkFall", true);
        local CFrame2 = U.HumanoidRootPart.CFrame;
        local ShakeOff = Assets.Particles.Shinji.WarriorGrief.ShakeOff;
        local v50 = ShakeOff.Emit:Clone();
        v50.CFrame = CFrame2 * CFrame.new(0, -2, 2);
        local v51 = VFXService.FindGroundPosition(CFrame2.Position, 15);

        if v51 then
            local v52;

            if GroundLooks[v51.Material] then
                v52 = GroundLooks[v51.Material].Sequence;
            else
                v52 = ColorSequence.new(v51.Instance.Color);
            end;

            for _, child in v50.S:GetChildren() do
                if child.Name == "Smoke" then
                    child.Color = v52;
                end;
            end;
        else
            for _, child in v50.S:GetChildren() do
                if child.Name == "Smoke" then
                    child:Destroy();
                end;
            end;
        end;

        local CFrame_Angles_ret = CFrame.Angles(0, 0, 3.141592653589793);
        local CFrame_Angles_ret2 = CFrame.Angles(0, 2.0943951023931953, 0);
        local TweenInfo_new_ret = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local TweenInfo_new_ret2 = TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local v53 = {
            Transparency = 1
        };
        local v54 = ShakeOff.SW1:Clone();
        v54.CFrame = CFrame2 * CFrame.new(0, 12, 2) * CFrame_Angles_ret;
        local v55 = ShakeOff.WindMesh2:Clone();
        v55.CFrame = CFrame2 * CFrame.new(0, 3, 2) * CFrame_Angles_ret;
        local v56 = ShakeOff.Spiral2:Clone();
        v56.CFrame = CFrame2 * CFrame.new(0, -3.5, 0) * CFrame_Angles_ret;
        local v57 = ShakeOff.Wind1:Clone();
        v57.CFrame = CFrame2 * CFrame.new(0, -0.6, 0);
        v50.Parent = WorkspaceVFX;
        v54.Parent = WorkspaceVFX;
        v55.Parent = WorkspaceVFX;
        v56.Parent = WorkspaceVFX;
        v57.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v50);
        TweenService:Create(v50, TweenInfo_new_ret, {
            CFrame = v50.CFrame * CFrame.Angles(0, -2.0943951023931953, 0)
        }):Play();
        TweenService:Create(v54, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1,
            CFrame = v54.CFrame * CFrame.new(0, 15, 0) * CFrame_Angles_ret2,
            Size = v54.Size + Vector3.new(25, 0, 25)
        }):Play();
        TweenService:Create(v55, TweenInfo.new(0.15, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
            Transparency = 1,
            CFrame = v55.CFrame * CFrame_Angles_ret2,
            Size = v55.Size + Vector3.new(25, 0, 25)
        }):Play();
        TweenService:Create(v56.Mesh, TweenInfo_new_ret, {
            Scale = Vector3.new(-14.752, -17.373, -14.689)
        }):Play();
        TweenService:Create(v56.Decal, TweenInfo_new_ret, v53):Play();
        TweenService:Create(v56, TweenInfo_new_ret, {
            CFrame = v56.CFrame * CFrame.new(0, 5, 0) * CFrame_Angles_ret2
        }):Play();
        TweenService:Create(v57.Mesh, TweenInfo_new_ret2, {
            Scale = Vector3.new(1, 0.313, 1)
        }):Play();
        TweenService:Create(v57.Decal, TweenInfo_new_ret2, v53):Play();
        TweenService:Create(v57, TweenInfo_new_ret2, {
            CFrame = v57.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
        }):Play();
        local v58 = CFrame2 * CFrame.new(0, 0, 2);
        local u59 = {};

        for i = 1, 10 do
            local math_random_ret = math.random(-90, 90);
            local math_random_ret2 = math.random(-25, -10);
            local Position = (v58 * CFrame.Angles(0, math.rad(math_random_ret), 0) * CFrame.new(0, 0, math_random_ret2)).Position;
            local v60 = workspace:Raycast(Position, Vector3.new(0, -300, 0), RockParams);
            local v61;

            if v60 then
                local math_random_ret3 = math.random(-360, 360);
                local math_random_ret4 = math.random(-360, 360);
                local math_random_ret5 = math.random(-360, 360);
                local v62 = math.random(15, 35) * 0.1 / 1.75;
                local v63 = math.random(125, 450) * 0.02175;
                local math_random_ret6 = math.random(-7, -2);
                local Instance2 = v60.Instance;
                local Part = PartCache:GetPart();
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = true;
                Part.Position = Position + vector.create(0, math_random_ret6, 0);
                Part.Transparency = 0;

                if GroundLooks[Instance2.Material] then
                    Part.Material = GroundLooks[Instance2.Material].Material;
                    Part.Color = GroundLooks[Instance2.Material].Color;
                else
                    Part.Color = Instance2.Color;
                    Part.Material = Instance2.Material;
                end;

                Part.Size = vector.create(v63, v63, v63);
                Part.Orientation = vector.create(math_random_ret3, math_random_ret4, math_random_ret5);
                local NumberValue = Instance.new("NumberValue");
                local NumberValue2 = Instance.new("NumberValue");
                NumberValue.Value = math_random_ret2;
                NumberValue2.Value = math_random_ret;
                local TweenInfo_new_ret3 = TweenInfo.new(v62, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                local v64 = TweenService:Create(Part, TweenInfo_new_ret3, {
                    Size = Vector3.new(0, 0, 0)
                });
                local u65 = {
                    i = 0.1,
                    b = Part,
                    c = v58,
                    h = math_random_ret6,
                    o1 = math.random(-180, 180),
                    o2 = math.random(-180, 180),
                    o3 = math.random(-180, 180),
                    distval = NumberValue,
                    orval = NumberValue2
                };
                v64.Completed:Once(function() -- Line: 433
                    -- upvalues: u59 (copy), u65 (copy), PartCache (ref), Part (copy)
                    local table_find_ret = table.find(u59, u65);

                    if typeof(table_find_ret) == "number" then
                        table.remove(u59, table_find_ret);
                    end;

                    PartCache:ReturnPart(Part);
                end);
                table.insert(u59, u65);
                v64:Play();
                TweenService:Create(NumberValue, TweenInfo.new(v62, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Value = math_random_ret2 - math.random(30, 60)
                }):Play();
                TweenService:Create(NumberValue2, TweenInfo_new_ret3, {
                    Value = math_random_ret - math.random(50, 120)
                }):Play();
                v61 = i;
            else
                v61 = i;
            end;
        end;

        local u66 = "ShinjiAwkSO" .. os.clock();
        RunService:BindToRenderStep(u66, Enum.RenderPriority.First.Value, function(p67) -- Line: 448
            -- upvalues: u59 (copy), RunService (ref), u66 (copy)
            if #u59 <= 0 then
                RunService:UnbindFromRenderStep(u66);

                return;
            end;

            for _, v in u59 do
                v.b.CFrame = v.c * CFrame.Angles(0, math.rad(v.orval.Value), 0) * CFrame.new(0, v.h, v.distval.Value) * CFrame.Angles(math.rad(v.o1), math.rad(v.o2), (math.rad(v.o3)));
                local v68 = 6 * p67;
                v.o1 = v.o1 + math.random(1, 3) * v68;
                v.o2 = v.o2 + math.random(1, 3) * v68;
                v.o3 = v.o3 + math.random(1, 3) * v68;
                v.h = v.h + v.i;
                v.i = v.i - 0.006 * p67;
            end;
        end);
        Debris.AddItem(v50, 4);
        Debris.AddItem(v54, 4);
        Debris.AddItem(v55, 4);
        Debris.AddItem(v56, 4);
        Debris.AddItem(v57, 4);
        local Fall = Assets.Particles.Shinji.WarriorGrief.Fall;
        local CFrame_new_ret = CFrame.new();

        local function LightningRod3() -- Line: 470
            -- upvalues: U (copy), Fall (copy), BeamLightning (ref), CFrame_new_ret (copy)
            if U == nil or U.Parent == nil then
                return;
            end;

            local CFrame3 = U.Torso.CFrame;
            local math_random_ret = math.random(-180, 180);
            local math_rad_ret = math.rad(math_random_ret);
            local math_random_ret2 = math.random(-180, 180);
            local math_rad_ret2 = math.rad(math_random_ret2);
            local math_random_ret3 = math.random(-180, 180);
            local math_rad_ret3 = math.rad(math_random_ret3);
            local v69 = Fall.BodyLightning:Clone();
            v69:PivotTo(CFrame3 * CFrame.new(math.random(-5, 5), math.random(-5, 5), math.random(-5, 5)) * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3));
            BeamLightning.new(v69.Bottom, v69.Top, 5, math.random(1, 2), CFrame_new_ret, 0.5, math.random(1, 2), 0.5, 0.35, "Cubic", "Out", 0.25, 0.25, nil, Fall.Beam2):Destroy(0.15, 0.55, "Bounce", "Out");
            v69:Destroy();
        end;

        local task_spawn_ret = task.spawn(function() -- Line: 482
            -- upvalues: LightningRod3 (copy)
            while true do
                task.spawn(LightningRod3);
                task.wait(0.05);
            end;
        end);
        VFXService.CreateBind(U, "ShinjiAwkRod", function() -- Line: 489
            -- upvalues: task_spawn_ret (ref)
            pcall(function() -- Line: 490
                -- upvalues: task_spawn_ret (ref)
                task.cancel(task_spawn_ret);
            end);
            task_spawn_ret = nil;
        end);
    end,

    ShinjiAwkHG = function(p70) -- Line: 498, Name: ShinjiAwkHG
        -- upvalues: Assets (copy), u1 (ref), BeamLightning (copy), VFXService (copy), GroundLooks (copy), TweenService (copy), WorkspaceVFX (copy), u2 (ref), Debris (copy)
        local U = p70.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local CFrame2 = U.HumanoidRootPart.CFrame;
        local v71 = CFrame2 * CFrame.new(0, -3, 0);
        local Fall = Assets.Particles.Shinji.WarriorGrief.Fall;
        local HeadGrab = Assets.Particles.Shinji.WarriorGrief.HeadGrab;
        local Beam2 = Fall.Beam2;

        if U == u1 then
            local CFrame_new_ret = CFrame.new();

            local function u73() -- Line: 509
                -- upvalues: U (copy), Fall (copy), BeamLightning (ref), CFrame_new_ret (copy), Beam2 (copy)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local CFrame3 = U.Torso.CFrame;
                local math_random_ret = math.random(-180, 180);
                local math_rad_ret = math.rad(math_random_ret);
                local math_random_ret2 = math.random(-180, 180);
                local math_rad_ret2 = math.rad(math_random_ret2);
                local math_random_ret3 = math.random(-180, 180);
                local math_rad_ret3 = math.rad(math_random_ret3);
                local v72 = Fall.BodyLightning:Clone();
                v72:PivotTo(CFrame3 * CFrame.new(math.random(-5, 5), math.random(-5, 5), math.random(-5, 5)) * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3));
                BeamLightning.new(v72.Bottom, v72.Top, 5, math.random(1, 2), CFrame_new_ret, 0.5, math.random(1, 2), 0.5, 0.35, "Cubic", "Out", 0.25, 0.25, nil, Beam2):Destroy(0.15, 0.55, "Bounce", "Out");
                v72:Destroy();
            end;

            local task_spawn_ret = task.spawn(function() -- Line: 520
                -- upvalues: u73 (copy)
                while true do
                    task.spawn(u73);
                    task.wait(0.05);
                end;
            end);
            VFXService.CreateBind(U, "ShinjiAwkRod", function() -- Line: 526
                -- upvalues: task_spawn_ret (ref)
                pcall(function() -- Line: 527
                    -- upvalues: task_spawn_ret (ref)
                    task.cancel(task_spawn_ret);
                end);
                task_spawn_ret = nil;
            end);

            return;
        end;

        local v74 = HeadGrab.DustExplosion:Clone();
        v74.CFrame = v71;
        local v75 = HeadGrab.Thunderbolt:Clone();
        v75.Position = vector.create(U.Torso.Position.X, U.HumanoidRootPart.Position.Y - 3, U.Torso.Position.Z);
        local TweenInfo_new_ret = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local v76 = {
            TimeScale = 0.1
        };
        local v77 = nil;
        local v78 = VFXService.FindGroundPosition(U.Torso.Position + Vector3.new(0, 5, 0), 30);

        if v78 then
            if GroundLooks[v78.Material] then
                v77 = GroundLooks[v78.Material].Sequence;
            else
                v77 = ColorSequence.new(v78.Instance.Color);
            end;

            for _, descendant in v75:GetDescendants() do
                if descendant.Name == "Smoke" then
                    descendant.Color = v77;
                end;
            end;
        else
            for _, descendant in v75:GetDescendants() do
                if descendant.Name == "Smoke" then
                    descendant:Destroy();
                end;
            end;

            for _, child in v74:GetChildren() do
                child:Destroy();
            end;
        end;

        for _, child in v74:GetChildren() do
            if v77 then
                child.Color = v77;
            end;

            TweenService:Create(child, TweenInfo_new_ret, v76):Play();
        end;

        v74.Parent = WorkspaceVFX;
        v75.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v74);
        VFXService.EmitParticlesInInstance(v75);
        local CFrame_new_ret = CFrame.new(0, 0, 2);
        local CFrame_new_ret2 = CFrame.new(0, 3, 2);
        local CFrame_new_ret3 = CFrame.new(5, 5, 0);

        local function u90(p79, p80, p81, p82, p83, p84) -- Line: 568
            -- upvalues: U (copy), Fall (copy), CFrame_new_ret2 (copy), BeamLightning (ref), CFrame_new_ret3 (copy)
            if U == nil or U.Parent == nil then
                return;
            end;

            local CFrame3 = U.HumanoidRootPart.CFrame;
            local math_random_ret = math.random(-15, 15);
            local math_random_ret2 = math.random(-15, 15);
            local v85 = p84 or 1;
            local v86 = Fall.LightningPoints:Clone();
            v86:PivotTo(CFrame3 * CFrame_new_ret2 * CFrame.Angles(math.rad(math_random_ret), 0, (math.rad(math_random_ret2))));
            v86:ScaleTo(p83 or math.random(10, 15) * 0.1);
            local v87 = 0.15 / v85;
            local v88 = 0.55 / v85;
            local v89 = 0.5 / v85;
            BeamLightning.new(v86.LP1, v86.LP2, 8, 7, CFrame_new_ret3, p80 or 0.5, p81 or math.random(1, 3), p82 or 0.5, v89, "Cubic", "Out", 0.25, 1.0125, nil, p79):Destroy(v87, v88, "Bounce", "Out");
            BeamLightning.new(v86.LP2, v86.LP3, 8, 7, CFrame_new_ret3, p80 or 0.5, p81 or math.random(1, 3), p82 or 0.5, v89, "Cubic", "Out", 0.25, 1.0125, nil, p79):Destroy(v87, v88, "Bounce", "Out");
            BeamLightning.new(v86.LP3, v86.LP4, 8, 7, CFrame_new_ret3, p80 or 0.5, p81 or math.random(1, 3), p82 or 0.5, v89, "Cubic", "Out", 0.25, 1.0125, nil, p79):Destroy(v87, v88, "Bounce", "Out");
            BeamLightning.new(v86.LP4, v86.LP1, 8, 7, CFrame_new_ret3, p80 or 0.5, p81 or math.random(1, 3), p82 or 0.5, v89, "Cubic", "Out", 0.25, 1.0125, nil, p79):Destroy(v87, v88, "Bounce", "Out");
            v86:Destroy();
        end;

        local function u94(p91) -- Line: 587
            -- upvalues: U (copy), Fall (copy), CFrame_new_ret (copy), BeamLightning (ref), Beam2 (copy)
            if U == nil or U.Parent == nil then
                return;
            end;

            local CFrame3 = U.HumanoidRootPart.CFrame;
            local math_random_ret = math.random(-25, -5);
            local math_random_ret2 = math.random(-180, 180);
            local v92 = p91 or 1;
            local v93 = Fall.LightningStrike:Clone();
            v93:PivotTo(CFrame3 * CFrame_new_ret * CFrame.Angles(0, math.rad(math_random_ret2), 0) * CFrame.new(math_random_ret, -3, 0));
            BeamLightning.new(v93.Top, v93.Bottom, 10, 10, CFrame.new(math.random(-10, 10), 0, 0), 1, math.random(2, 4), math.random(2, 4), 0.5 / v92, "Cubic", "Out", 0.25, 0.75, nil, Beam2):Destroy(0.25 / v92, 0.55 / v92, "Bounce", "Out");
            v93:Destroy();
        end;

        local function u97(p95) -- Line: 599
            -- upvalues: U (copy), Fall (copy), CFrame_new_ret (copy), BeamLightning (ref), Beam2 (copy)
            if U == nil or U.Parent == nil then
                return;
            end;

            local CFrame3 = U.HumanoidRootPart.CFrame;
            local math_random_ret = math.random(-25, -5);
            local math_random_ret2 = math.random(-180, 180);
            local math_random_ret3 = math.random(-75, 75);
            local math_random_ret4 = math.random(-75, 75);
            local v96 = Fall.LightningStrike2:Clone();
            v96:PivotTo(CFrame3 * CFrame_new_ret * CFrame.Angles(0, math.rad(math_random_ret2), 0) * CFrame.new(math_random_ret, -3, 0) * CFrame.Angles(math.rad(math_random_ret3), 0, (math.rad(math_random_ret4))));
            BeamLightning.new(v96.Top, v96.Bottom, 7, 10, CFrame.new(math.random(-10, 10), 0, 0), 1, math.random(2, 4), math.random(2, 4), 0.5 / (p95 or 1), "Cubic", "Out", 0.25, 0.75, nil, Beam2):Destroy(0.15, 0.55, "Bounce", "Out");
            v96:Destroy();
        end;

        u90(Beam2, nil, nil, nil, 1.75, 0.5);
        u90(Beam2, 0, math.random(25, 100) * 0.01, 0, 1.75, 0.5);
        local TweenInfo_new_ret2 = TweenInfo.new(1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
        local TweenInfo_new_ret3 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
        local v98 = {
            Transparency = 1
        };
        local CFrame_new_ret4 = CFrame.new(0, -5, 0);
        local CFrame_Angles_ret = CFrame.Angles(0, -1.5707963267948966, 0);
        local v99 = HeadGrab.Explosion:Clone();
        v99.CFrame = v71;
        local v100 = HeadGrab.GroundSW2:Clone();
        v100.CFrame = CFrame2 * CFrame.new(0, 24.5, 2) * CFrame.Angles(0, math.random(-15, 15), 1.5707963267948966);
        local v101 = HeadGrab.GroundCircle1:Clone();
        v101.CFrame = CFrame2 * CFrame.new(0, 5.5, 2);
        local v102 = HeadGrab.GroundCircle2:Clone();
        v102.CFrame = CFrame2 * CFrame.new(0, 15, 2);
        local v103 = HeadGrab.LightWind1:Clone();
        v103.CFrame = CFrame2 * CFrame.new(0, 3, 0) * CFrame.Angles(0, math.random(-3, 3), 0);
        local v104 = HeadGrab.MeshPart1:Clone();
        v104.CFrame = CFrame2 * CFrame.new(0, 1.5, 0) * CFrame.Angles(0, math.random(-3, 3), 0);
        local v105 = HeadGrab.Shock3:Clone();
        v105.CFrame = CFrame2 * CFrame.Angles(0, math.random(-3, 3), 0);
        local v106 = HeadGrab.Circle2:Clone();
        v106.CFrame = CFrame2 * CFrame.new(0, -2.3, 0);
        v100.Parent = WorkspaceVFX;
        v101.Parent = WorkspaceVFX;
        v102.Parent = WorkspaceVFX;
        v103.Parent = WorkspaceVFX;
        v104.Parent = WorkspaceVFX;
        v105.Parent = WorkspaceVFX;
        v106.Parent = WorkspaceVFX;
        v99.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v99);
        TweenService:Create(v100, TweenInfo.new(0.25, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
            Transparency = 1,
            Size = Vector3.new(78.003, 130, 130),
            CFrame = v100.CFrame * CFrame.new(-15, 0, 0)
        }):Play();
        TweenService:Create(v101.Mesh, TweenInfo_new_ret2, {
            Scale = Vector3.new(0.0735, 0.028, 0.0735)
        }):Play();
        TweenService:Create(v101.Decal, TweenInfo_new_ret2, v98):Play();
        TweenService:Create(v101, TweenInfo.new(1.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            CFrame = v101.CFrame * CFrame_new_ret4 * CFrame_Angles_ret
        }):Play();
        TweenService:Create(v102.Mesh, TweenInfo_new_ret3, {
            Scale = Vector3.new(0.06, 0.077, 0.06)
        }):Play();
        TweenService:Create(v102.Decal, TweenInfo_new_ret3, v98):Play();
        TweenService:Create(v102, TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            CFrame = v102.CFrame * CFrame_new_ret4 * CFrame_Angles_ret
        }):Play();
        TweenService:Create(v106, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = Vector3.new(89.509995, 2.915, 89.509995),
            Transparency = 1,
            Position = v106.Position + Vector3.new(0, 30, 0)
        }):Play();
        VFXService.Wind1(v103, 0.3, 0.5, "Y", "Y", false, false, true);
        VFXService.Wind1(v104, 0.7, 0.5, "Y", "Y", false, false, true);
        VFXService.Wind9(v105, 0.5, -1.5, "Y", false, false, true, true);

        if (CFrame2.Position - u2.Position).Magnitude <= 43 then
            VFXService.ShakeCamera(0, 0.425, 28, 0.4, 0.4, 0.4);
        end;

        task.spawn(function() -- Line: 658
            -- upvalues: VFXService (ref), U (copy), u90 (copy), Beam2 (copy), u94 (copy), u97 (copy)
            for i = 1, 13 do
                local v107 = math.random(5, 12) * 0.01;
                VFXService.DTWait(v107);

                if U == nil or U.Parent == nil then
                    break;
                end;

                local v108 = math.random(150, 250) * 0.01;
                u90(Beam2, 0, math.random(25, 100) * 0.01, 0, v108, 1.5);

                if i == 2 then
                    u90(Beam2, nil, nil, nil, v108, 0.5);
                end;

                local v109;

                if math.floor(i) % 2 == 0 then
                    u94(2);
                    u97(2);
                    v109 = i;
                else
                    v109 = i;
                end;
            end;
        end);
        Debris.AddItem(v100, 5);
        Debris.AddItem(v101, 5);
        Debris.AddItem(v102, 5);
        Debris.AddItem(v103, 5);
        Debris.AddItem(v104, 5);
        Debris.AddItem(v105, 5);
        Debris.AddItem(v106, 5);
        Debris.AddItem(v74, 11.75);
        Debris.AddItem(v99, 5);
        Debris.AddItem(v75, 5);
    end,

    ShinjiAwkAura = function(p110) -- Line: 688, Name: ShinjiAwkAura
        -- upvalues: VFXService (copy), Assets (copy), TweenService (copy), Debris (copy)
        local U = p110.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "ShinjiAwakeningAura", true);
        local u111 = Assets.Particles.Shinji.ShinjiAura:Clone();
        u111.Attach.Part0 = U.Torso;
        u111.RA.Part0 = U["Right Arm"];
        u111.LA.Part0 = U["Left Arm"];
        u111.RL.Part0 = U["Right Leg"];
        u111.LL.Part0 = U["Left Leg"];
        u111.Parent = U;
        VFXService.CreateBind(U, "ShinjiAwakeningAura", function() -- Line: 704
            -- upvalues: u111 (copy), VFXService (ref), TweenService (ref), Debris (ref)
            if u111 and u111.Parent then
                u111:SetAttribute("ShinjiAura", nil);

                for _, descendant in u111:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    elseif descendant:IsA("Beam") then
                        VFXService.TweenBeamTransparency(descendant, 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                    elseif descendant:IsA("PointLight") then
                        TweenService:Create(descendant, TweenInfo.new(1, 8, 1), {
                            Brightness = 0,
                            Range = 0
                        }):Play();
                    end;
                end;

                Debris.AddItem(u111, 4);
            end;
        end);
    end,

    EShinjiAwkAura = function(p112) -- Line: 722, Name: EShinjiAwkAura
        -- upvalues: VFXService (copy)
        local U = p112.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "ShinjiAwakeningAura", true);
    end,

    ShinjiAwaken = function(p113) -- Line: 732, Name: ShinjiAwaken
        -- upvalues: PlayerGui (copy), TweenService (copy), VFXService (copy), AwakeningBarFrame (copy), SkillsUI (copy), BarsUI (copy), u1 (ref), WorkspaceCutscenes (copy), Animations (copy), WorkspaceVFX (copy), Lighting (copy), Assets (copy), ClientHooks (copy), SFXService (copy), LocalPlayer (copy), Debris (copy), workspace_CurrentCamera (copy), u2 (ref), GroundLooks (copy)
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
        ScreenGui.DisplayOrder = 20000;
        ScreenGui.IgnoreGuiInset = true;
        local Frame = Instance.new("Frame");
        Frame.Size = UDim2.new(1, 0, 1, 0);
        Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
        Frame.BorderSizePixel = 0;
        Frame.Parent = ScreenGui;
        ScreenGui.Parent = PlayerGui;
        local u114 = TweenService:Create(Frame, TweenInfo.new(1.3, Enum.EasingStyle.Linear), {
            BackgroundTransparency = 1
        });
        local u115 = TweenService:Create(Frame, TweenInfo.new(0.175, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0
        });
        local u116 = TweenService:Create(Frame, TweenInfo.new(0.13, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        });
        u116.Completed:Once(function() -- Line: 747
            -- upvalues: ScreenGui (copy)
            if ScreenGui ~= nil and ScreenGui.Parent ~= nil then
                ScreenGui:Destroy();
            end;
        end);
        local UDim2_new_ret = UDim2.new(0.5, 0, 1.3, 0);
        local TweenInfo_new_ret = TweenInfo.new(0, Enum.EasingStyle.Linear);
        VFXService.FadeCooldowns(true);
        TweenService:Create(AwakeningBarFrame, TweenInfo_new_ret, {
            Position = UDim2_new_ret
        }):Play();
        TweenService:Create(SkillsUI:WaitForChild("Container"), TweenInfo_new_ret, {
            Position = UDim2_new_ret
        }):Play();
        BarsUI.Awakening.Position = UDim2_new_ret;
        SkillsUI.Container.Position = UDim2_new_ret;
        local u117 = u1;
        local WarriorGrief = WorkspaceCutscenes.WarriorGrief;
        local u118 = VFXService.InitiateCutscene("WarriorGrief", 360, { Animations.AwakenCam, Animations.AwakanFOV }, WarriorGrief.CameraCFrame, CFrame.Angles(0, 3.141592653589793, 0), {
            Time = 0
        }, {
            Time = 0
        });
        local CFrame2 = WarriorGrief.UserCFrameForest.CFrame;
        local CFrame3 = WarriorGrief.DeadCFrame.CFrame;
        local CharacterClone = VFXService.GetCharacterClone(u117);
        CharacterClone.HumanoidRootPart.Anchored = true;
        CharacterClone:PivotTo(CFrame2);
        CharacterClone.Parent = WorkspaceVFX;
        local u120 = u117.ChildAdded:Connect(function(p119) -- Line: 773
            -- upvalues: u117 (copy), CharacterClone (ref), VFXService (ref)
            if p119.ClassName == "Configuration" and (p119.Name == "NewHumanoidDescriptionApplied" and (u117 ~= nil and (u117.Parent ~= nil and (CharacterClone ~= nil and CharacterClone.Parent ~= nil)))) then
                VFXService.MatchCharacter(u117, CharacterClone);
            end;
        end);
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. Animations.AwakenIn1;
        local u121 = CharacterClone.Humanoid.Animator:LoadAnimation(Animation);
        u121.Priority = Enum.AnimationPriority.Action4;
        u121:Play(0);
        local u122 = {
            Ambient = Lighting.Ambient,
            Brightness = Lighting.Brightness,
            ColorShift_Bottom = Lighting.ColorShift_Bottom,
            ColorShift_Top = Lighting.ColorShift_Top,
            EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
            EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
            GlobalShadows = Lighting.GlobalShadows,
            OutdoorAmbient = Lighting.OutdoorAmbient,
            ClockTime = Lighting.ClockTime,
            GeographicLatitude = Lighting.GeographicLatitude,
            ShadowSoftness = Lighting.ShadowSoftness
        };
        local WarriorGrief2 = Assets.Particles.Shinji.WarriorGrief;
        local Lighting2 = WarriorGrief2.Lighting;
        local LightingVillage = WarriorGrief2.LightingVillage;

        for i, _ in u122 do
            local Attribute = Lighting2:GetAttribute(i);

            if Attribute then
                Lighting[i] = Attribute;
            end;
        end;

        local u123 = {};

        for _, child in Lighting:GetChildren() do
            child.Parent = WarriorGrief;
            table.insert(u123, child);
        end;

        for _, child in Lighting2:GetChildren() do
            child:Clone().Parent = Lighting;
        end;

        local u124 = nil;
        local u125 = nil;
        local u126 = nil;
        local u127 = nil;
        local u128 = nil;
        local u129 = nil;
        local u130 = nil;

        local function getRandomFriends(p131, p132, p133) -- Line: 831
            local v134 = {};
            local v135 = 0;
            local v136 = {};

            while #v134 < p133 and v135 < p132 do
                local math_random_ret = math.random(1, p132);

                if not v136[math_random_ret] then
                    v136[math_random_ret] = true;
                    local Attribute = p131:GetAttribute("FriendId" .. math_random_ret);

                    if Attribute then
                        local v137 = tostring(Attribute);
                        table.insert(v134, v137);
                    end;

                    v135 = v135 + 1;
                end;
            end;

            while #v134 < p133 do
                local v138 = tostring(p131.UserId);
                table.insert(v134, v138);
            end;

            return v134;
        end;

        local u139 = nil;
        local CloneTemplate = Assets.CharacterStorage.Shinji.CloneTemplate;
        local FriendAvatars = ClientHooks.FriendAvatars;
        task.spawn(VFXService.PreloadImages, { "rbxassetid://5340755835", "rbxassetid://90756144677466", "rbxassetid://80807204533767", "rbxassetid://75005885484334", "rbxassetid://124474789876070", "rbxassetid://106703638440619", "rbxassetid://100425037994669", "rbxassetid://113490997923000" }, 16.8, false, true, 0.8);
        local u140 = { 80807204533767, 75005885484334, 124474789876070, 106703638440619, 100425037994669, 113490997923000 };
        local u141 = WarriorGrief2.Blink:Clone();
        local TweenInfo_new_ret2 = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local u142 = TweenService:Create(u141.TopLid, TweenInfo_new_ret2, {
            Position = UDim2.new(0.5, 0, 0, 0)
        });
        local u143 = TweenService:Create(u141.BottomLid, TweenInfo_new_ret2, {
            Position = UDim2.new(0.5, 0, 1, 0)
        });
        local u144 = TweenService:Create(u141.TopLid, TweenInfo_new_ret2, {
            Position = UDim2.new(0.5, 0, -1, 0)
        });
        local u145 = TweenService:Create(u141.BottomLid, TweenInfo_new_ret2, {
            Position = UDim2.new(0.5, 0, 2, 0)
        });
        u141.Parent = PlayerGui;
        local u146 = nil;
        local u147 = SFXService.PlaySound("WarriorGriefMusic");
        local u148 = SFXService.PlaySound("WarriorGrief");
        u148:AddTag("SFXFadeOnRespawn");
        local u149 = TweenService:Create(u147, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Volume = 0
        });
        u149.Completed:Once(function() -- Line: 891
            -- upvalues: u147 (copy)
            if u147 ~= nil and u147.Parent ~= nil then
                u147:Destroy();
            end;
        end);
        local u150 = WarriorGrief2.Vignette:Clone();
        u150.Parent = PlayerGui;
        local u151 = TweenService:Create(u150.Vignette, TweenInfo.new(2.102777777777778, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            ImageTransparency = 0
        });
        local u152 = TweenService:Create(u150.Vignette, TweenInfo_new_ret2, {
            ImageTransparency = 1
        });
        local u153 = TweenService:Create(u150.Vignette, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            ImageTransparency = 0.75
        });
        local u154 = WarriorGrief2.EnvironmentFX:Clone();
        u154.Parent = WorkspaceVFX;
        local u171 = {
            ["15"] = function() -- Line: 910
                -- upvalues: Frame (copy)
                if Frame ~= nil and Frame.Parent ~= nil then
                    Frame.BackgroundColor3 = Color3.fromRGB();
                end;
            end,

            ["195"] = function() -- Line: 916
                -- upvalues: u114 (copy)
                if u114 ~= nil then
                    u114:Play();
                end;
            end,

            ["205"] = function() -- Line: 920
                -- upvalues: u139 (ref), getRandomFriends (copy), LocalPlayer (ref), u124 (ref), CloneTemplate (copy), CFrame3 (copy), Animations (ref), WorkspaceVFX (ref), VFXService (ref), FriendAvatars (copy), u117 (copy)
                u139 = getRandomFriends(LocalPlayer, LocalPlayer:GetAttribute("FriendCount") or 0, 7);
                u124 = CloneTemplate:Clone();
                u124:PivotTo(CFrame3);
                local Animation2 = Instance.new("Animation");
                Animation2.AnimationId = "rbxassetid://" .. Animations.DeadFriend1;
                u124.HumanoidRootPart.Anchored = true;
                u124.Parent = WorkspaceVFX;
                VFXService.MatchCharacter(FriendAvatars:FindFirstChild(u139[1]) or u117, u124);
                local v155 = u124.Humanoid.Animator:LoadAnimation(Animation2);
                v155.Priority = Enum.AnimationPriority.Action4;
                v155:Play(0);
                Animation2:Destroy();
            end,

            ["250"] = function() -- Line: 936
                -- upvalues: u125 (ref), CloneTemplate (copy), CFrame3 (copy), Animations (ref), WorkspaceVFX (ref), VFXService (ref), FriendAvatars (copy), u139 (ref), u117 (copy)
                u125 = CloneTemplate:Clone();
                u125:PivotTo(CFrame3);
                local Animation2 = Instance.new("Animation");
                Animation2.AnimationId = "rbxassetid://" .. Animations.DeadFriend2;
                u125.HumanoidRootPart.Anchored = true;
                u125.Parent = WorkspaceVFX;
                VFXService.MatchCharacter(FriendAvatars:FindFirstChild(u139[2]) or u117, u125);
                local v156 = u125.Humanoid.Animator:LoadAnimation(Animation2);
                v156.Priority = Enum.AnimationPriority.Action4;
                v156:Play(0);
                Animation2:Destroy();
            end,

            ["300"] = function() -- Line: 951
                -- upvalues: u126 (ref), CloneTemplate (copy), CFrame3 (copy), Animations (ref), WorkspaceVFX (ref), VFXService (ref), FriendAvatars (copy), u139 (ref), u117 (copy)
                u126 = CloneTemplate:Clone();
                u126:PivotTo(CFrame3);
                local Animation2 = Instance.new("Animation");
                Animation2.AnimationId = "rbxassetid://" .. Animations.DeadFriend3;
                u126.HumanoidRootPart.Anchored = true;
                u126.Parent = WorkspaceVFX;
                VFXService.MatchCharacter(FriendAvatars:FindFirstChild(u139[3]) or u117, u126);
                local v157 = u126.Humanoid.Animator:LoadAnimation(Animation2);
                v157.Priority = Enum.AnimationPriority.Action4;
                v157:Play(0);
                Animation2:Destroy();
            end,

            ["350"] = function() -- Line: 966
                -- upvalues: u127 (ref), CloneTemplate (copy), CFrame3 (copy), Animations (ref), WorkspaceVFX (ref), VFXService (ref), FriendAvatars (copy), u139 (ref), u117 (copy)
                u127 = CloneTemplate:Clone();
                u127:PivotTo(CFrame3);
                local Animation2 = Instance.new("Animation");
                Animation2.AnimationId = "rbxassetid://" .. Animations.DeadFriend4;
                u127.HumanoidRootPart.Anchored = true;
                u127.Parent = WorkspaceVFX;
                VFXService.MatchCharacter(FriendAvatars:FindFirstChild(u139[4]) or u117, u127);
                local v158 = u127.Humanoid.Animator:LoadAnimation(Animation2);
                v158.Priority = Enum.AnimationPriority.Action4;
                v158:Play(0);
                Animation2:Destroy();
            end,

            ["400"] = function() -- Line: 981
                -- upvalues: u128 (ref), CloneTemplate (copy), CFrame3 (copy), Animations (ref), WorkspaceVFX (ref), VFXService (ref), FriendAvatars (copy), u139 (ref), u117 (copy)
                u128 = CloneTemplate:Clone();
                u128:PivotTo(CFrame3);
                local Animation2 = Instance.new("Animation");
                Animation2.AnimationId = "rbxassetid://" .. Animations.DeadFriend5;
                u128.HumanoidRootPart.Anchored = true;
                u128.Parent = WorkspaceVFX;
                VFXService.MatchCharacter(FriendAvatars:FindFirstChild(u139[5]) or u117, u128);
                local v159 = u128.Humanoid.Animator:LoadAnimation(Animation2);
                v159.Priority = Enum.AnimationPriority.Action4;
                v159:Play(0);
                Animation2:Destroy();
            end,

            ["450"] = function() -- Line: 996
                -- upvalues: u129 (ref), CloneTemplate (copy), CFrame3 (copy), Animations (ref), WorkspaceVFX (ref), VFXService (ref), FriendAvatars (copy), u139 (ref), u117 (copy)
                u129 = CloneTemplate:Clone();
                u129:PivotTo(CFrame3);
                local Animation2 = Instance.new("Animation");
                Animation2.AnimationId = "rbxassetid://" .. Animations.DeadFriend6;
                u129.HumanoidRootPart.Anchored = true;
                u129.Parent = WorkspaceVFX;
                VFXService.MatchCharacter(FriendAvatars:FindFirstChild(u139[6]) or u117, u129);
                local v160 = u129.Humanoid.Animator:LoadAnimation(Animation2);
                v160.Priority = Enum.AnimationPriority.Action4;
                v160:Play(0);
                Animation2:Destroy();
            end,

            ["500"] = function() -- Line: 1011
                -- upvalues: u130 (ref), CloneTemplate (copy), CFrame3 (copy), Animations (ref), WorkspaceVFX (ref), VFXService (ref), FriendAvatars (copy), u139 (ref), u117 (copy)
                u130 = CloneTemplate:Clone();
                u130:PivotTo(CFrame3);
                local Animation2 = Instance.new("Animation");
                Animation2.AnimationId = "rbxassetid://" .. Animations.DeadFriend7;
                u130.HumanoidRootPart.Anchored = true;
                u130.Parent = WorkspaceVFX;
                VFXService.MatchCharacter(FriendAvatars:FindFirstChild(u139[7]) or u117, u130);
                local v161 = u130.Humanoid.Animator:LoadAnimation(Animation2);
                v161.Priority = Enum.AnimationPriority.Action4;
                v161:Play(0);
                Animation2:Destroy();
            end,

            ["648"] = function() -- Line: 1026
                -- upvalues: u151 (copy), VFXService (ref)
                if u151 ~= nil then
                    u151:Play();
                end;

                task.spawn(VFXService.PreloadImages, { "rbxassetid://91924863141962", "rbxassetid://94710719936015", "rbxassetid://86093927832378", "rbxassetid://103017143207210", "rbxassetid://15923960174", "rbxassetid://15923272267", "rbxassetid://105427977618886", "rbxassetid://95439314711436", "rbxassetid://123000773445490", "rbxassetid://123580186353634" }, 5, true, false, 0.3);
            end,

            ["1531"] = function() -- Line: 1042
                -- upvalues: u142 (copy), u143 (copy)
                if u142 ~= nil then
                    u142:Play();
                end;

                if u143 ~= nil then
                    u143:Play();
                end;
            end,

            ["1585"] = function() -- Line: 1047
                -- upvalues: u144 (copy), u145 (copy)
                if u144 ~= nil then
                    u144:Play();
                end;

                if u145 ~= nil then
                    u145:Play();
                end;
            end,

            ["1650"] = function() -- Line: 1052
                -- upvalues: u142 (copy), u143 (copy)
                if u142 ~= nil then
                    u142:Play();
                end;

                if u143 ~= nil then
                    u143:Play();
                end;
            end,

            ["1704"] = function() -- Line: 1057
                -- upvalues: u144 (copy), u145 (copy), CharacterClone (ref)
                if u144 ~= nil then
                    u144:Play();
                end;

                if u145 ~= nil then
                    u145:Play();
                end;

                if CharacterClone ~= nil and CharacterClone.Parent ~= nil then
                    local Torso = CharacterClone:FindFirstChild("Torso");

                    if Torso ~= nil and Torso.Parent ~= nil then
                        local PointLight = Instance.new("PointLight");
                        PointLight:SetAttribute("GriefLight", true);
                        PointLight.Color = Color3.fromRGB(255, 51, 0);
                        PointLight.Range = 55;
                        PointLight.Brightness = 3;
                        PointLight.Parent = Torso;
                    end;
                end;
            end,

            ["1993"] = function() -- Line: 1075
                -- upvalues: u115 (copy), u152 (copy)
                if u115 ~= nil then
                    u115:Play();
                end;

                if u152 ~= nil then
                    u152:Play();
                end;
            end,

            ["2060"] = function() -- Line: 1080
                -- upvalues: u122 (ref), LightingVillage (copy), Lighting (ref)
                for i, _ in u122 do
                    local Attribute = LightingVillage:GetAttribute(i);

                    if Attribute then
                        Lighting[i] = Attribute;
                    end;
                end;

                for _, child in Lighting:GetChildren() do
                    if child:GetAttribute("WarriorGrief") then
                        child:Destroy();
                    end;
                end;

                for _, child in LightingVillage:GetChildren() do
                    child:Clone().Parent = Lighting;
                end;
            end,

            ["2196"] = function() -- Line: 1096
                -- upvalues: u116 (copy), WarriorGrief (copy), TweenService (ref), CharacterClone (ref), Debris (ref)
                if u116 ~= nil then
                    u116:Play();
                end;

                local Highlight = Instance.new("Highlight");
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.FillColor = Color3.fromRGB();
                Highlight.OutlineColor = Color3.fromRGB();
                Highlight.OutlineTransparency = 0;
                Highlight.FillTransparency = 0;
                local TweenInfo_new_ret3 = TweenInfo.new(1, Enum.EasingStyle.Sine, 1);
                local TweenInfo_new_ret4 = TweenInfo.new(5, Enum.EasingStyle.Sine, 1);
                Highlight.Parent = WarriorGrief.Box.Village;
                TweenService:Create(Highlight, TweenInfo_new_ret3, {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                }):Play();

                if CharacterClone ~= nil and CharacterClone.Parent ~= nil then
                    local Torso = CharacterClone:FindFirstChild("Torso");

                    if Torso ~= nil and Torso.Parent ~= nil then
                        for _, child in Torso:GetChildren() do
                            if child:GetAttribute("GriefLight") then
                                TweenService:Create(child, TweenInfo_new_ret4, {
                                    Brightness = 0,
                                    Range = 66
                                }):Play();
                                break;
                            end;
                        end;
                    end;
                end;

                Debris.AddItem(Highlight, 1);
            end,

            ["3042"] = function() -- Line: 1122
                -- upvalues: u150 (copy), TweenService (ref), u154 (copy), CharacterClone (ref), WarriorGrief2 (copy), VFXService (ref)
                if u150 ~= nil and u150.Parent ~= nil then
                    u150.Vignette.ImageColor3 = Color3.fromRGB(94, 165, 255);
                    u150.Vignette.ImageTransparency = 0;
                    TweenService:Create(u150.Vignette, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        ImageColor3 = Color3.fromRGB()
                    }):Play();
                end;

                if u154 ~= nil and u154.Parent ~= nil then
                    if CharacterClone ~= nil and CharacterClone.Parent ~= nil then
                        local v162 = WarriorGrief2.HeadEmit1:Clone();
                        local v163 = WarriorGrief2.HeadEmit2:Clone();
                        local v164 = WarriorGrief2.HeadEmit3:Clone();
                        v162.Parent = CharacterClone.Head;
                        v163.Parent = CharacterClone.Head;
                        v164.Parent = CharacterClone.Head;
                        VFXService.EmitParticlesInInstance(v162);
                        VFXService.EmitParticlesInInstance(v163);
                        VFXService.EmitParticlesInInstance(v164);
                    end;

                    VFXService.EmitParticlesInInstance(u154.EnvironmentFX.Lightning);
                end;

                task.spawn(VFXService.PreloadImages, { "rbxassetid://627331893", "rbxassetid://627332635", "rbxassetid://627331779", "rbxassetid://1345054856", "rbxassetid://627331733", "rbxassetid://627331981", "rbxassetid://627331549", "rbxassetid://627332635", "rbxassetid://1345009717" }, 5, nil, nil, 0.2);
            end,

            ["3400"] = function() -- Line: 1154
                -- upvalues: u153 (copy)
                if u153 ~= nil then
                    u153:Play();
                end;
            end,

            ["4860"] = function() -- Line: 1158
                -- upvalues: u122 (ref), Lighting (ref), u123 (ref), u146 (ref), u148 (copy), u147 (copy), VFXService (ref), Animations (ref), u117 (copy), u140 (copy), SFXService (ref), workspace_CurrentCamera (ref), u2 (ref), u149 (copy), WarriorGrief2 (copy), GroundLooks (ref), WorkspaceVFX (ref), TweenService (ref), Debris (ref)
                for i, v in u122 do
                    pcall(function() -- Line: 1160
                        -- upvalues: Lighting (ref), i (copy), v (copy)
                        Lighting[i] = v;
                    end);
                end;

                for _, child in Lighting:GetChildren() do
                    if child:GetAttribute("WarriorGrief") then
                        child:Destroy();
                    end;
                end;

                for _, v in u123 do
                    if v ~= nil and v.Parent ~= nil then
                        v.Parent = Lighting;
                    end;
                end;

                u122 = nil;
                u123 = nil;
                u146 = true;

                if u148 and u148.Parent then
                    u148:SetAttribute("NoFade", true);
                end;

                if u147 and u147.Parent then
                    u147:SetAttribute("NoFade", true);
                end;

                local v165 = VFXService.InitiateCutscene("WarriorGriefEnd", 360, Animations.AwakenCamEnd, u117.HumanoidRootPart, CFrame.new(0, -3, 0), {
                    Time = 0
                });
                VFXService.ImpactFrameSequence(u140);
                SFXService.PlaySound("WarriorGriefStrike");
                VFXService.EndCameraShake();
                workspace_CurrentCamera.CFrame = u2.CFrame * CFrame.new(
                    4.34607792,
                    0.65052962,
                    6.60121441e-6,
                    0.0529473759,
                    -0.0223069638,
                    0.998348176,
                    0.000851640478,
                    0.999751151,
                    0.0222931467,
                    -0.998596966,
                    -0.00033013057,
                    0.0529531948
                );
                v165.Destroying:Once(function() -- Line: 1182
                    -- upvalues: u149 (ref), VFXService (ref), u147 (ref)
                    if u149 ~= nil then
                        u149:Play();
                    end;

                    VFXService.HandOverTheme(u147);
                end);
                local u166 = WarriorGrief2.HeadGrab.DustExplosion:Clone();
                u166.CFrame = u2.CFrame * CFrame.new(0, 0, -7);
                local u167 = WarriorGrief2.HeadGrab.Thunderbolt:Clone();
                u167.CFrame = u166.CFrame * CFrame.new(0, -3, 0);
                local TweenInfo_new_ret3 = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                local u168 = {
                    TimeScale = 0.1
                };
                local u169 = nil;
                local v170 = VFXService.FindGroundPosition(u117.Torso.Position + Vector3.new(0, 5, 0), 30);

                if v170 then
                    if GroundLooks[v170.Material] then
                        u169 = GroundLooks[v170.Material].Sequence;
                    else
                        u169 = ColorSequence.new(v170.Instance.Color);
                    end;

                    for _, descendant in u167:GetDescendants() do
                        if descendant.Name == "Smoke" then
                            descendant.Color = u169;
                        end;
                    end;
                else
                    for _, descendant in u167:GetDescendants() do
                        if descendant.Name == "Smoke" then
                            descendant:Destroy();
                        end;
                    end;

                    for _, child in u166:GetChildren() do
                        child:Destroy();
                    end;
                end;

                u166.Parent = WorkspaceVFX;
                u167.Parent = WorkspaceVFX;
                task.delay(0.20833333333333334, function() -- Line: 1209
                    -- upvalues: VFXService (ref), u166 (copy), u169 (ref), TweenService (ref), TweenInfo_new_ret3 (copy), u168 (copy), u167 (copy), u117 (ref), u2 (ref)
                    VFXService.ShakeCamera(0, 0.8116666666666666, 35, 0.0275, 0.0275, 0, true, true);
                    VFXService.ScreenFlash(nil, nil, nil, 0.75);

                    if u166 ~= nil and u166.Parent ~= nil then
                        for _, child in u166:GetChildren() do
                            if u169 then
                                child.Color = u169;
                            end;

                            TweenService:Create(child, TweenInfo_new_ret3, u168):Play();
                        end;

                        VFXService.EmitParticlesInInstance(u166);
                    end;

                    if u167 ~= nil and (u167.Parent ~= nil and (u117 ~= nil and u117.Parent ~= nil)) then
                        u167.Anchored = false;
                        u167.Attach.Part0 = u2;
                        VFXService.EmitParticlesInInstance(u167);
                    end;
                end);
                Debris.AddItem(u166, 13);
                Debris.AddItem(u167, 5);
            end
        };
        local u172 = {};
        local u173 = nil;

        for i, _ in u171 do
            local v174 = tonumber(i);
            table.insert(u172, v174);
        end;

        table.sort(u172);
        u173 = u118:GetAttributeChangedSignal("Frame"):Connect(function() -- Line: 1241
            -- upvalues: u171 (ref), u173 (ref), u118 (copy), u121 (ref), u172 (copy)
            if typeof(u171) ~= "table" then
                if u173 ~= nil then
                    u173:Disconnect();
                end;

                u173 = nil;

                return;
            end;

            local Attribute = u118:GetAttribute("Frame");

            if u121 ~= nil and (u121.IsPlaying and u121.Length > 0) then
                local v175 = Attribute / 360;

                if v175 < u121.Length - 0.1 and math.abs(u121.TimePosition - v175) > 0.02 then
                    u121.TimePosition = v175;
                end;
            end;

            local v176 = 0;

            if typeof(u171) == "table" then
                for _, _ in u171 do
                    v176 = v176 + 1;
                end;
            end;

            if v176 <= 0 then
                if u173 ~= nil then
                    u173:Disconnect();
                end;

                u173 = nil;

                if typeof(u171) == "table" then
                    table.clear(u171);
                end;

                u171 = nil;

                return;
            end;

            for _, v in u172 do
                if v <= Attribute then
                    local v177 = tostring(v);

                    if typeof(u171[v177]) == "function" then
                        local success, result = pcall(u171[v177]);

                        if not success then
                            warn(result, v177);
                        end;

                        if typeof(u171) == "table" and u171[v177] ~= nil then
                            u171[v177] = nil;
                        end;
                    end;
                end;
            end;

            local v178 = 0;

            if typeof(u171) == "table" then
                for _, _ in u171 do
                    v178 = v178 + 1;
                end;
            end;

            if v178 > 0 then
                return;
            end;

            if u173 ~= nil then
                u173:Disconnect();
            end;

            u173 = nil;

            if typeof(u171) == "table" then
                table.clear(u171);
            end;

            u171 = nil;
        end);
        u118.Destroying:Once(function() -- Line: 1304
            -- upvalues: CharacterClone (ref), u121 (ref), u120 (ref), u124 (ref), u125 (ref), u126 (ref), u127 (ref), u128 (ref), u129 (ref), u130 (ref), u139 (ref), ScreenGui (copy), u141 (copy), u150 (copy), u154 (copy), u146 (ref), u122 (ref), Lighting (ref), u123 (ref), u148 (copy), TweenService (ref), Debris (ref), u147 (copy), u171 (ref), u173 (ref)
            if CharacterClone ~= nil and CharacterClone.Parent ~= nil then
                CharacterClone:Destroy();
            end;

            CharacterClone = nil;
            u121 = nil;

            if u120 ~= nil then
                u120:Disconnect();
            end;

            u120 = nil;

            if u124 ~= nil and u124.Parent ~= nil then
                u124:Destroy();
            end;

            u124 = nil;

            if u125 ~= nil and u125.Parent ~= nil then
                u125:Destroy();
            end;

            u125 = nil;

            if u126 ~= nil and u126.Parent ~= nil then
                u126:Destroy();
            end;

            u126 = nil;

            if u127 ~= nil and u127.Parent ~= nil then
                u127:Destroy();
            end;

            u127 = nil;

            if u128 ~= nil and u128.Parent ~= nil then
                u128:Destroy();
            end;

            u128 = nil;

            if u129 ~= nil and u129.Parent ~= nil then
                u129:Destroy();
            end;

            u129 = nil;

            if u130 ~= nil and u130.Parent ~= nil then
                u130:Destroy();
            end;

            u130 = nil;
            u139 = nil;

            if ScreenGui ~= nil and ScreenGui.Parent ~= nil then
                ScreenGui:Destroy();
            end;

            if u141 ~= nil and u141.Parent ~= nil then
                u141:Destroy();
            end;

            if u150 ~= nil and u150.Parent ~= nil then
                u150:Destroy();
            end;

            if u154 ~= nil and u154.Parent ~= nil then
                u154:Destroy();
            end;

            if not u146 then
                for i, v in u122 do
                    pcall(function() -- Line: 1357
                        -- upvalues: Lighting (ref), i (copy), v (copy)
                        Lighting[i] = v;
                    end);
                end;

                for _, child in Lighting:GetChildren() do
                    if child:GetAttribute("WarriorGrief") then
                        child:Destroy();
                    end;
                end;

                for _, v in u123 do
                    if v ~= nil and v.Parent ~= nil then
                        v.Parent = Lighting;
                    end;
                end;

                u122 = nil;
                u123 = nil;
            end;

            if u148 and (u148.Parent and not u148:GetAttribute("NoFade")) then
                TweenService:Create(u148, TweenInfo.new(0.25, 1, 1), {
                    Volume = 0
                }):Play();
                Debris.AddItem(u148, 0.25);
            end;

            if u147 and (u147.Parent and not u147:GetAttribute("NoFade")) then
                TweenService:Create(u147, TweenInfo.new(0.25, 1, 1), {
                    Volume = 0
                }):Play();
                Debris.AddItem(u147, 0.25);
            end;

            if typeof(u171) == "table" then
                table.clear(u171);
            end;

            u171 = nil;

            if u173 ~= nil then
                u173:Disconnect();
            end;

            u173 = nil;
        end);
    end,

    ShinjiAwkB = function(p179) -- Line: 1392, Name: ShinjiAwkB
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local V = p179.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        local u180 = Assets.Particles.Shinji.WarriorGrief.Slowed:Clone();
        u180.Motor.Part0 = V.HumanoidRootPart;
        u180.Parent = WorkspaceVFX;
        VFXService.CreateBind(V, "ShinjiAwkBarrage", function() -- Line: 1402
            -- upvalues: u180 (copy), Debris (ref)
            if u180 ~= nil and u180.Parent ~= nil then
                u180.Motor:Destroy();
                u180.Anchored = true;

                for _, v in u180:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;

                Debris.AddItem(u180, 3.5);
            end;
        end);
        VFXService.EmitParticlesInInstance(u180);
    end,

    EShinjiAwkB = function(p181) -- Line: 1417, Name: EShinjiAwkB
        -- upvalues: VFXService (copy)
        local V = p181.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(V, "ShinjiAwkBarrage");
    end,

    ShinjiAwkSFX = function(p182) -- Line: 1425, Name: ShinjiAwkSFX
        -- upvalues: SFXService (copy)
        local U = p182.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(U.Torso, "WarriorGriefOutside");
    end,

    AwakeningReachedEffect = function(p183) -- Line: 1433, Name: AwakeningReachedEffect
        -- upvalues: u1 (ref), TweenService (copy), SFXService (copy)
        local Highlight = Instance.new("Highlight");
        Highlight.Adornee = u1;
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.FillColor = Color3.fromRGB(255, 255, 255);
        local v184 = TweenService:Create(Highlight, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            FillTransparency = 1,
            OutlineTransparency = 1
        });
        v184.Completed:Once(function() -- Line: 1442
            -- upvalues: Highlight (copy)
            if Highlight ~= nil and Highlight.Parent ~= nil then
                Highlight:Destroy();
            end;
        end);
        Highlight.Parent = u1;
        v184:Play();
        SFXService.PlaySound("Warrior\'sGriefAwakeningReached");
    end
};