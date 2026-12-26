-- ModuleScript: LightningRampage
-- Path: ReplicatedStorage/Resources/Shinji/Effects/LightningRampage

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Assets = ClientHooks.Assets;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local WorkspaceMap = ClientHooks.WorkspaceMap;
local GroundLooks = ClientHooks.GroundLooks;
local HeadCameraThread = ClientHooks.HeadCameraThread;
local ResetHeadCameraThread = ClientHooks.ResetHeadCameraThread;
local Debris = ClientHooks.Debris;
local VoxelShared = ClientHooks.VoxelShared;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local ConsoleLockOnHandler = ClientHooks.ConsoleLockOnHandler;
local u1 = nil;
local u2 = nil;
local u3 = nil;
ClientHooks.OnCharacter(function(p4) -- Line: 20
    -- upvalues: u1 (ref), u2 (ref), u3 (ref)
    u1 = p4;
    u2 = p4:WaitForChild("HumanoidRootPart");
    u3 = p4:WaitForChild("Humanoid");
end);

return {
    ELRStartS = function(p5) -- Line: 28, Name: ELRStartS
        -- upvalues: VFXService (copy)
        VFXService.EndCameraShake();
    end,

    LRStartS = function(p6) -- Line: 34, Name: LRStartS
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.5, 30, 0.4, 0.4, 0.4);
        VFXService.ShakeCamera(0, 8, 22, 0.16, 0.16, 0.145);
    end,

    LightningRampageStart = function(p7) -- Line: 41, Name: LightningRampageStart
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy), u1 (ref), u2 (ref)
        local U = p7.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local Roar = Assets.Particles.Shinji.LightningRampage.Roar;
        local RoarEnd = Assets.Particles.Shinji.LightningRampage.RoarEnd;
        TweenInfo.new(2.518518518518518, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
        TweenInfo.new(1.9259259259259258, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        TweenInfo.new(1.9259259259259258, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local CFrame_new_ret = CFrame.new(0, 6.55, 0);
        local CFrame_new_ret2 = CFrame.new(0, 0.5, 0);
        local CFrame_new_ret3 = CFrame.new(0, 5, 0);
        local CFrame_new_ret4 = CFrame.new(0, 6, 0);
        local CFrame_new_ret5 = CFrame.new(0, 3, 0);
        local CFrame_new_ret6 = CFrame.new(0, -3, 0);

        local function Function1() -- Line: 61
            -- upvalues: U (copy), Roar (copy), CFrame_new_ret2 (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref)
            if U == nil or U.Parent == nil then
                return;
            end;

            local v8 = Roar.SpinSW:Clone();
            v8.CFrame = U.HumanoidRootPart.CFrame * CFrame_new_ret2;
            v8.Parent = WorkspaceVFX;
            VFXService.Wind9(v8, 1, 1.5, "Y", true, true, true, true);
            Debris.AddItem(v8, 3);
        end;

        local function Function2() -- Line: 70
            -- upvalues: U (copy), Roar (copy), CFrame_new_ret3 (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref)
            if U == nil or U.Parent == nil then
                return;
            end;

            local v9 = Roar.GroundSw:Clone();
            v9.CFrame = U.HumanoidRootPart.CFrame * CFrame_new_ret3 * CFrame.Angles(0, math.random(-15, 15), 0);
            v9.Parent = WorkspaceVFX;
            VFXService.Wind4(v9, 5, 2, "Y", false, false, true);
            Debris.AddItem(v9, 3);
        end;

        local function Function3() -- Line: 79
            -- upvalues: U (copy), Roar (copy), CFrame_new_ret4 (copy), CFrame_new_ret5 (copy), CFrame_new_ret3 (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref)
            if U == nil or U.Parent == nil then
                return;
            end;

            local CFrame2 = U.HumanoidRootPart.CFrame;
            local v10 = Roar.LightWind2:Clone();
            v10.CFrame = CFrame2 * CFrame_new_ret4 * CFrame.Angles(0, math.random(-15, 15), 0);
            local v11 = Roar.Wind:Clone();
            v11.CFrame = CFrame2 * CFrame_new_ret5 * CFrame.Angles(3.141592653589793, math.random(-15, 15), 0);
            local v12 = Roar.End:Clone();
            v12.CFrame = CFrame2 * CFrame_new_ret3 * CFrame.Angles(0, math.random(-15, 15), 1.5707963267948966);
            v10.Parent = WorkspaceVFX;
            v11.Parent = WorkspaceVFX;
            v12.Parent = WorkspaceVFX;
            VFXService.Wind1(v10, 0.85, 0.5, "Y", "Y", false, false, true);
            VFXService.Wind1(v11, 1, -0.5, "Y", "Y", false, false, true);
            VFXService.Wind11(v12, 1, 0.25, "X", "X", "X", true, true, true);
            Debris.AddItem(v10, 3);
            Debris.AddItem(v11, 3);
            Debris.AddItem(v12, 3);
        end;

        local CFrame_new_ret7 = CFrame.new(0, 2, 0);

        local function RoarEndMeshPreset(p13, p14) -- Line: 100
            -- upvalues: U (copy), RoarEnd (copy), CFrame_new_ret3 (copy), CFrame_new_ret7 (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref)
            if U == nil or U.Parent == nil then
                return;
            end;

            local CFrame2 = U.HumanoidRootPart.CFrame;
            local v15 = RoarEnd.LightWind1:Clone();
            v15.Transparency = v15.Transparency * p14;
            v15.CFrame = CFrame2 * CFrame_new_ret3 * CFrame.Angles(0, math.random(-3, 3), 0);
            local v16 = RoarEnd.MeshPart1:Clone();
            v16.Transparency = v16.Transparency * p14;
            v16.CFrame = CFrame2 * CFrame_new_ret7 * CFrame.Angles(0, math.random(-3, 3), 0);
            local v17 = RoarEnd.Shock3:Clone();
            v17.Transparency = v17.Transparency * p14;
            v17.CFrame = CFrame2 * CFrame.Angles(0, math.random(-3, 3), 0);
            v15.Parent = WorkspaceVFX;
            v16.Parent = WorkspaceVFX;
            v17.Parent = WorkspaceVFX;
            VFXService.Wind1(v15, 0.15 * p13, 0.5, "Y", "Y", false, false, true);
            VFXService.Wind1(v16, 0.35 * p13, 0.5, "Y", "Y", false, false, true);
            VFXService.Wind9(v17, 0.25 * p13, 1.5, "Y", false, false, true, true);
            Debris.AddItem(v15, 3);
            Debris.AddItem(v16, 3);
            Debris.AddItem(v17, 3);
        end;

        local task_spawn_ret = task.spawn(function() -- Line: 124
            -- upvalues: Function1 (copy), Function2 (copy), Function3 (copy)
            local v18 = 0;

            while true do
                local v19 = v18 + 1;

                if v19 % 5 == 0 then
                    task.spawn(Function1);
                end;

                if v19 % 2 == 0 then
                    task.spawn(Function2);
                end;

                if v19 % 3 == 0 then
                    task.spawn(Function3);
                end;

                v18 = v19 >= 5 and 0 or v19;
                task.wait(0.05);
            end;
        end);
        local u20 = Roar.Emit:Clone();
        u20.Attach.Part0 = U.HumanoidRootPart;
        u20.Parent = WorkspaceVFX;
        local u21 = nil;
        local u22 = nil;
        u22 = U.ChildAdded:Connect(function(p23) -- Line: 150
            -- upvalues: u22 (ref), u21 (ref)
            if p23.Name == "LRCancel" then
                if u22 ~= nil then
                    u22:Disconnect();
                end;

                u22 = nil;
                u21 = true;
            end;
        end);
        local u25 = VFXService.CreateBind(U, "LightningRampageEffects", function() -- Line: 161
            -- upvalues: task_spawn_ret (ref), u22 (ref), U (copy), u21 (ref), RoarEnd (copy), CFrame_new_ret6 (copy), WorkspaceVFX (ref), RoarEndMeshPreset (copy), VFXService (ref), u1 (ref), u2 (ref), Debris (ref), u20 (copy)
            pcall(function() -- Line: 162
                -- upvalues: task_spawn_ret (ref)
                task.cancel(task_spawn_ret);
            end);
            task_spawn_ret = nil;

            if u22 ~= nil then
                u22:Disconnect();
            end;

            u22 = nil;

            if U ~= nil and U.Parent ~= nil then
                if u21 then
                    if U == u1 then
                        VFXService.EndCameraShake();
                    end;
                else
                    local v24 = RoarEnd.Emit:Clone();
                    local CFrame2 = U.HumanoidRootPart.CFrame;
                    v24.CFrame = CFrame2 * CFrame_new_ret6;
                    v24.Parent = WorkspaceVFX;
                    RoarEndMeshPreset(1.5, 0.875);
                    VFXService.EmitParticlesInInstance(v24);

                    if U == u1 or (CFrame2.Position - u2.Position).Magnitude <= 35 then
                        VFXService.EndCameraShake();
                        VFXService.ShakeCamera(0, 0.37, 26, 0.4, 0.4, 0.4);
                    end;

                    Debris.AddItem(v24, 4);
                end;
            end;

            if u20 ~= nil and u20.Parent ~= nil then
                u20.Attach:Destroy();
                u20.Anchored = true;

                for _, v in u20:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;
            end;
        end);
        local CFrame2 = U.HumanoidRootPart.CFrame;
        local v26 = Roar.BlueSw1:Clone();
        v26.CFrame = CFrame2 * CFrame_new_ret * CFrame.Angles(0, math.random(-15, 15), 1.5707963267948966);
        local v27 = Roar.BlueSw2:Clone();
        v27.CFrame = CFrame2 * CFrame_new_ret * CFrame.Angles(0, math.random(-15, 15), 1.5707963267948966);
        v26.Parent = WorkspaceVFX;
        v27.Parent = WorkspaceVFX;
        VFXService.Wind11(v26, 5, 0.1, "X", "X", "X", true, true, true);
        VFXService.Wind11(v27, 5, 0.1, "X", "X", "X", true, true, true);
        VFXService.EmitParticlesInInstance(u20);

        if U == u1 then
            VFXService.ShakeCamera(0, 0.37, 26, 0.4, 0.4, 0.4);
            task.delay(0.2, function() -- Line: 212
                -- upvalues: u25 (copy), VFXService (ref)
                if u25 ~= nil and u25.Parent ~= nil then
                    VFXService.EndCameraShake();
                    VFXService.ShakeCamera(0, 8, 22, 0.16, 0.16, 0.145);
                end;
            end);
        end;

        Debris.AddItem(v26, 4);
        Debris.AddItem(v27, 4);
        Debris.AddItem(u20, 4);
    end,

    ELightningRampage = function(p28) -- Line: 226, Name: ELightningRampage
        -- upvalues: VFXService (copy)
        local U = p28.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "LightningRampageEffects", true);
    end,

    LightningRampageRun = function(p29) -- Line: 234, Name: LightningRampageRun
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), u1 (ref), Debris (copy), u2 (ref), ConsoleLockOnHandler (copy), TweenService (copy)
        local U = p29.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local task_spawn_ret = task.spawn(function() -- Line: 241
            -- upvalues: Assets (ref), U (copy), WorkspaceVFX (ref), VFXService (ref), u1 (ref), Debris (ref)
            local CFrame_new_ret = CFrame.new(2.75, -3, -1);
            local CFrame_new_ret2 = CFrame.new(-2.75, -3, -1);
            local Flash = Assets.Particles.Shinji.LightningRampage.Flash;

            for i = 1, 5 do
                if U == nil or U.Parent == nil then
                    break;
                end;

                local v30 = Flash:Clone();

                if i == 1 then
                    v30.CFrame = U.HumanoidRootPart.CFrame * CFrame_new_ret;
                elseif i == 2 then
                    v30.CFrame = U.HumanoidRootPart.CFrame * CFrame_new_ret2;
                elseif i == 3 then
                    v30.CFrame = U.HumanoidRootPart.CFrame * CFrame_new_ret;
                elseif i == 4 then
                    v30.CFrame = U.HumanoidRootPart.CFrame * CFrame_new_ret2;
                elseif i == 5 then
                    v30.CFrame = U.HumanoidRootPart.CFrame * CFrame_new_ret;
                end;

                v30.Parent = WorkspaceVFX;
                VFXService.SetCharacterInvisible(U);
                VFXService.EmitParticlesInInstance(v30);

                if U == u1 then
                    VFXService.ShakeCamera(0, 0.3, 15, 0.2, 0.2, 0.2);
                end;

                Debris.AddItem(v30, 1);
                task.wait(0.05);

                if U == nil or U.Parent == nil then
                    break;
                end;

                VFXService.SetCharacterVisible(U);
                task.wait(0.05);
                local _ = i;
            end;
        end);
        local u31 = nil;
        local u32 = nil;
        u32 = U.ChildAdded:Connect(function(p33) -- Line: 281
            -- upvalues: u32 (ref), u31 (ref)
            if p33.Name == "LRCancel" then
                if u32 ~= nil then
                    u32:Disconnect();
                end;

                u32 = nil;
                u31 = true;
            end;
        end);
        local u34 = VFXService.CreateBind(U, "LightningRampageRun", function() -- Line: 292
            -- upvalues: u32 (ref), u31 (ref), task_spawn_ret (ref), U (copy), VFXService (ref)
            if u32 ~= nil then
                u32:Disconnect();
            end;

            u32 = nil;

            if u31 then
                pcall(function() -- Line: 298
                    -- upvalues: task_spawn_ret (ref)
                    task.cancel(task_spawn_ret);
                end);
                task_spawn_ret = nil;

                if U ~= nil and U.Parent ~= nil then
                    VFXService.SetCharacterVisible(U);
                end;
            end;
        end);

        if U == u1 then
            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(120000, 0, 120000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 160;
            BodyVelocity:SetAttribute("ShinjiHold", true);
            BodyVelocity.Parent = u2;
            ConsoleLockOnHandler:Soften(BodyVelocity);
            task.spawn(function() -- Line: 316
                -- upvalues: BodyVelocity (copy), u34 (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and (BodyVelocity.Parent ~= nil and (u34 ~= nil and u34.Parent ~= nil)) do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;

                if BodyVelocity == nil or BodyVelocity.Parent == nil then
                    return;
                end;

                BodyVelocity:Destroy();
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1.65, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                Value = 40
            }):Play();
            VFXService.ShakeCamera(0, 0.4, 18, 0.135, 0.135, 0.135);
        end;
    end,

    ELightningRampageRun = function(p35) -- Line: 335, Name: ELightningRampageRun
        -- upvalues: VFXService (copy)
        local U = p35.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local Configuration = Instance.new("Configuration");
        Configuration.Name = "LRCancel";
        Configuration.Parent = U;
        Configuration:Destroy();
        VFXService.DestroyBind(U, "LightningRampageRun", true);
        VFXService.DestroyBind(U, "LightningRampageEffects", true);
        VFXService.DestroyBind(U, "LRStartSound", true);
    end,

    LRTP = function(p36) -- Line: 346, Name: LRTP
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local C = p36.C;
        local TP = Assets.Particles.Shinji.LightningRampage.TP;
        local v37 = TP.TP:Clone();
        v37.CFrame = C;
        local v38 = TP.Flash:Clone();
        v38.CFrame = C * CFrame.new(0, -3, 0);
        v37.Parent = WorkspaceVFX;
        v38.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v37);
        VFXService.EmitParticlesInInstance(v38);
        Debris.AddItem(v37, 3.5);
        Debris.AddItem(v38, 3.5);
    end,

    LRBarrage = function(p39) -- Line: 363, Name: LRBarrage
        -- upvalues: Assets (copy), TweenService (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local U = p39.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p39.T;

        if T == nil or T.Parent == nil then
            return;
        end;

        local Barrage = Assets.Particles.Shinji.LightningRampage.Barrage;
        local u40 = { "rbxassetid://126902729405155", "rbxassetid://70827464801967", "rbxassetid://131553245800716", "rbxassetid://74839889203092", "rbxassetid://129377640214217", "rbxassetid://123140594548963", "rbxassetid://112512574890735", "rbxassetid://74201346858124", "rbxassetid://124591458576541", "rbxassetid://120146984563306", "rbxassetid://71360807369390", "rbxassetid://116273471850409", "rbxassetid://128236370291195" };
        local TweenInfo_new_ret = TweenInfo.new(0.16666666666666666, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

        local function PlayTextures(u41) -- Line: 392
            -- upvalues: TweenService (ref), TweenInfo_new_ret (copy), u40 (copy)
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local v42 = TweenService:Create(NumberValue, TweenInfo_new_ret, {
                Value = 13
            });
            task.spawn(function() -- Line: 396
                -- upvalues: u41 (copy), NumberValue (copy), u40 (ref)
                while u41 ~= nil and u41.Parent ~= nil do
                    local math_round_ret = math.round(NumberValue.Value);
                    u41.Texture = u40[math_round_ret];

                    if math_round_ret == 13 then
                        break;
                    end;

                    task.wait();
                end;
            end);
            v42:Play();
        end;

        local CFrame_new_ret = CFrame.new(0, 0, -6);
        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);
        local CFrame_new_ret2 = CFrame.new(0, 0, -1);

        local function QuickPunchMeshPreset() -- Line: 415
            -- upvalues: U (copy), Barrage (copy), CFrame_new_ret (copy), CFrame_Angles_ret (copy), CFrame_new_ret2 (copy), WorkspaceVFX (ref), VFXService (ref), PlayTextures (copy), Debris (ref)
            if U == nil or U.Parent == nil then
                return;
            end;

            local CFrame2 = U.HumanoidRootPart.CFrame;
            local v43 = Barrage.mesh3:Clone();
            v43.CFrame = CFrame2 * CFrame_new_ret * CFrame_Angles_ret;
            local v44 = Barrage.WindSwirl2:Clone();
            v44.CFrame = CFrame2 * CFrame_new_ret2 * CFrame.Angles(1.5707963267948966, math.random(-3, 3), 0);
            local v45 = Barrage.Shockwave:Clone();
            v45:PivotTo(CFrame2 * CFrame.Angles(0, 0, math.random(-15, 15)));
            v43.Parent = WorkspaceVFX;
            v44.Parent = WorkspaceVFX;
            v45.Parent = WorkspaceVFX;
            VFXService.Wind1(v43, 3, -0.75, "Y", "Y", false, false, true);
            VFXService.Wind7(v44, 1.05, 1, "Y", "Y", "Y", false, false, true, false);
            PlayTextures(v45.Shockwave.Decal);
            Debris.AddItem(v43, 1);
            Debris.AddItem(v44, 4);
            Debris.AddItem(v45, 4);
        end;

        local task_spawn_ret = task.spawn(function() -- Line: 436
            -- upvalues: U (copy), QuickPunchMeshPreset (copy)
            while U ~= nil and U.Parent ~= nil do
                QuickPunchMeshPreset();
                task.wait(0.15);
            end;
        end);
        local u46 = Barrage.Victim:Clone();
        u46.Attach.Part0 = T.Torso;
        u46.Parent = WorkspaceVFX;
        local QuickPunch = u46.QuickPunch;
        local QuickPunch2 = u46.QuickPunch2;
        local task_spawn_ret2 = task.spawn(function() -- Line: 454
            -- upvalues: T (copy), QuickPunch (copy), VFXService (ref), QuickPunch2 (copy), u46 (copy), Debris (ref)
            local v47 = 0;

            for i = 1, 26 do
                if T == nil or T.Parent == nil then
                    if u46 ~= nil and u46.Parent ~= nil then
                        u46.Attach:Destroy();
                        u46.Anchored = true;
                        Debris.AddItem(u46, 1);

                        return;
                    end;

                    break;
                end;

                local v48;

                if v47 <= 5 then
                    if QuickPunch == nil or QuickPunch.Parent == nil then
                        break;
                    end;

                    VFXService.EmitParticlesInInstance(QuickPunch);
                    v47 = v47 + 1;
                    task.wait(0.1);
                    v48 = i;
                else
                    if QuickPunch2 == nil or QuickPunch2.Parent == nil then
                        break;
                    end;

                    VFXService.EmitParticlesInInstance(QuickPunch2);
                    task.wait(0.045);
                    v48 = i;
                end;
            end;
        end);
        VFXService.CreateBind(U, "LightningRampageBarrage", function() -- Line: 476
            -- upvalues: task_spawn_ret (ref), task_spawn_ret2 (ref), u46 (copy), Debris (ref)
            pcall(function() -- Line: 477
                -- upvalues: task_spawn_ret (ref)
                task.cancel(task_spawn_ret);
            end);
            task_spawn_ret = nil;
            pcall(function() -- Line: 481
                -- upvalues: task_spawn_ret2 (ref)
                task.cancel(task_spawn_ret2);
            end);
            task_spawn_ret2 = nil;

            if u46 ~= nil and u46.Parent ~= nil then
                u46.Attach:Destroy();
                u46.Anchored = true;
                Debris.AddItem(u46, 1);
            end;
        end);
    end,

    LightningRampageJump = function(p49) -- Line: 494, Name: LightningRampageJump
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceVFX (copy), u1 (ref), u2 (ref), ConsoleLockOnHandler (copy), TweenService (copy), Debris (copy)
        local U = p49.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "LightningRampageRun", true);
        local CFrame2 = U.HumanoidRootPart.CFrame;
        local Jump = Assets.Particles.Shinji.LightningRampage.Jump;
        local v50 = Jump.Start:Clone();
        v50.CFrame = CFrame2 * CFrame.new(0, 0, -4) * CFrame.Angles(-1.5707963267948966, math.random(-3, 3), 0);
        local v51 = Jump.WindSwirl:Clone();
        v51.CFrame = CFrame2 * CFrame.new(0, 0, -1) * CFrame.Angles(0, math.random(-3, 3), 0);
        local v52 = Jump.Emit:Clone();
        v52.CFrame = CFrame2 * CFrame.Angles(-1.53588974175501, 0, 0);
        v50.Parent = WorkspaceVFX;
        v51.Parent = WorkspaceVFX;
        v52.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v52);
        VFXService.Wind7(v50, 0.5, 1, "Y", "Y", "Y", false, false, true, true);
        VFXService.Wind7(v51, 0.75, 1, "Y", "Y", "Y", false, false, true, false);

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(120000, 0, 120000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 152;
            BodyVelocity.Parent = u2;
            ConsoleLockOnHandler:Soften(BodyVelocity);
            local v53 = TweenService:Create(NumberValue, TweenInfo.new(1.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                Value = 0
            });
            v53.Completed:Once(function() -- Line: 529
                -- upvalues: BodyVelocity (copy)
                if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                    BodyVelocity:Destroy();
                end;
            end);
            task.spawn(function() -- Line: 534
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            v53:Play();
            VFXService.ShakeCamera(0, 0.4, 18, 0.135, 0.135, 0.135);
        end;

        Debris.AddItem(v50, 3.5);
        Debris.AddItem(v51, 3.5);
        Debris.AddItem(v52, 3.5);
    end,

    LightningRampageMiss = function(p54) -- Line: 554, Name: LightningRampageMiss
        -- upvalues: u1 (ref), u2 (ref), TweenService (copy), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p54.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(120000, 0, 120000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 112;
            BodyVelocity:SetAttribute("ShinjiHold", true);
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 569
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                Value = 0
            }):Play();
            VFXService.ShakeCamera(0, 0.45, 24, 0.285, 0.285, 0.285);
        end;

        local v55 = Assets.Particles.Shinji.LightningRampage.Crescent:Clone();
        v55.CFrame = U.HumanoidRootPart.CFrame;
        v55.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v55);
        Debris.AddItem(v55, 3.5);
    end,

    LightningRampageSlide = function(p56) -- Line: 591, Name: LightningRampageSlide
        -- upvalues: u2 (ref), TweenService (copy), VFXService (copy)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") then
                child:Destroy();
            end;
        end;

        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.MaxForce = Vector3.new(89000, 0, 89000);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 190;
        NumberValue.Parent = BodyVelocity;
        NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 604
            -- upvalues: NumberValue (copy), BodyVelocity (copy)
            if NumberValue.Value <= 5 and (BodyVelocity ~= nil and BodyVelocity.Parent ~= nil) then
                BodyVelocity:Destroy();
            end;
        end);
        local v57 = TweenService:Create(NumberValue, TweenInfo.new(1.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            Value = 0
        });
        v57.Completed:Once(function() -- Line: 615
            -- upvalues: BodyVelocity (copy)
            if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                BodyVelocity:Destroy();
            end;
        end);
        BodyVelocity.Parent = u2;
        v57:Play();
        task.spawn(function() -- Line: 625
            -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
            while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                task.wait();
            end;
        end);
        VFXService.ShakeCamera(0, 0.4, 18, 0.135, 0.135, 0.135);
    end,

    ELRM = function(p58) -- Line: 639, Name: ELRM
        -- upvalues: u2 (ref)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") then
                child:Destroy();
            end;
        end;
    end,

    LR1 = function(p59) -- Line: 647, Name: LR1
        -- upvalues: u2 (ref), TweenService (copy), VFXService (copy)
        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.MaxForce = Vector3.new(120000, 120000, 120000);
        BodyVelocity.Name = "LR";
        BodyVelocity:SetAttribute("ShinjiHold", true);
        BodyVelocity.Parent = u2;
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 0;
        local v60 = TweenService:Create(NumberValue, TweenInfo.new(0.53, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            Value = 28
        });
        local u61 = TweenService:Create(NumberValue, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            Value = 0
        });
        task.spawn(function() -- Line: 658
            -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
            while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                task.wait();
            end;
        end);
        BodyVelocity:GetAttributeChangedSignal("E"):Once(function() -- Line: 668
            -- upvalues: u61 (copy)
            if u61 ~= nil then
                u61:Play();
            end;
        end);
        v60:Play();
        VFXService.ShakeCamera(0, 0.4, 36, 0.4, 0.4, 0.4);
        VFXService.ShakeCamera(0, 9, 30, 0.125, 0.125, 0.125);
    end,

    ELR = function(p62) -- Line: 677, Name: ELR
        -- upvalues: u2 (ref), Debris (copy), VFXService (copy)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") and child.Name == "LR" then
                child:Destroy();
            end;
        end;

        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.MaxForce = Vector3.new(0, 120000, 0);
        BodyVelocity.Velocity = Vector3.new(0, 84, 0);
        BodyVelocity.Parent = u2;
        Debris.AddItem(BodyVelocity, 0.135);
        VFXService.ShakeCamera(0, 0.55, 33, 0.4, 0.4, 0.37);
    end,

    LR2 = function(p63) -- Line: 693, Name: LR2
        -- upvalues: VFXService (copy), HeadCameraThread (copy), u3 (ref), ResetHeadCameraThread (copy)
        VFXService.ShakeCamera(0, 0.4, 36, 0.4, 0.4, 0.4);
        VFXService.ShakeCamera(0, 9, 30, 0.125, 0.125, 0.125);

        if HeadCameraThread ~= nil then
            HeadCameraThread:Disconnect();
        end;

        u3.CameraOffset = Vector3.new(0, 1.5, 0);
        ResetHeadCameraThread();
    end,

    ELRS = function(p64) -- Line: 705, Name: ELRS
        -- upvalues: VFXService (copy)
        VFXService.EndCameraShake();
    end,

    LRContact = function(p65) -- Line: 711, Name: LRContact
        -- upvalues: Assets (copy), WorkspaceVFX (copy), TweenService (copy), VFXService (copy), u1 (ref), Debris (copy)
        local U = p65.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local LightningRampage = Assets.Particles.Shinji.LightningRampage;
        local v66 = LightningRampage.Contact:Clone();
        v66.Attach.Part0 = U.HumanoidRootPart;
        v66.Parent = WorkspaceVFX;
        local v67 = LightningRampage.Wind1:Clone();
        v67.CFrame = U.HumanoidRootPart.CFrame * CFrame.new(0, -2.5, -1.5);
        v67.Parent = WorkspaceVFX;
        TweenService:Create(v67, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
            Transparency = 1,
            Size = v67.Size + Vector3.new(35, 0, 35)
        }):Play();
        VFXService.EmitParticlesInInstance(v66);

        if U == u1 then
            VFXService.ShakeCamera(0, 0.55, 25, 0.35, 0.35, 0.35);
        end;

        Debris.AddItem(v66, 3);
        Debris.AddItem(v67, 3);
    end,

    LRRelease = function(p68) -- Line: 732, Name: LRRelease
        -- upvalues: Assets (copy), TweenService (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy), SFXService (copy)
        local C = p68.C;
        local LightningRampage = Assets.Particles.Shinji.LightningRampage;
        local u69 = LightningRampage.Wind1:Clone();
        u69.CFrame = C * CFrame.new(0, -2.5, -1.5);
        local v70 = TweenService:Create(u69, TweenInfo.new(0.9, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            Size = u69.Size + Vector3.new(65, 0, 65),
            Position = u69.Position + Vector3.new(0, 25, 0)
        });
        local v71 = TweenService:Create(u69, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
            Transparency = 1
        });
        local u72 = LightningRampage.Winds:Clone();
        u72.CFrame = C * CFrame.Angles(3.141592653589793, 0, 0);
        u69.Parent = WorkspaceVFX;
        u72.Parent = WorkspaceVFX;
        local CFrame_new_ret = CFrame.new(0, 3, 0);

        local function KickPreset(p73, p74) -- Line: 748
            -- upvalues: LightningRampage (copy), CFrame_new_ret (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref), u69 (copy), u72 (copy)
            local v75 = LightningRampage.Start:Clone();
            v75.CFrame = p73 * CFrame.new(0, p74 and 2 or 7, 0) * CFrame.Angles(0, math.random(-15, 15), 0);

            if p74 then
                v75.Size = Vector3.new(22.7304, 8.556, 22.7304);
            end;

            local v76 = LightningRampage.WindSwirl:Clone();
            v76.CFrame = p73 * CFrame.new(0, 7, 0) * CFrame.Angles(0, math.random(-15, 15), 0);

            if p74 then
                v76.Size = Vector3.new(16.5858, 6.4736, 16.5858);
            end;

            local v77 = LightningRampage.LightWind1:Clone();
            local v78 = p73 * CFrame_new_ret;
            v77.CFrame = v78 * CFrame.Angles(0, math.random(-3, 3), 0);
            local v79 = LightningRampage.Wave:Clone();
            v79.CFrame = v78;
            local v80 = LightningRampage.mesh:Clone();
            v80.CFrame = p73 * CFrame.new(0, 4, 0);
            local v81 = LightningRampage.mesh:Clone();
            v81.CFrame = v78;
            local v82 = LightningRampage.ring:Clone();
            v82.CFrame = v78 * CFrame.Angles(0, math.random(-3, 3), 0);
            v75.Parent = WorkspaceVFX;
            v76.Parent = WorkspaceVFX;
            v77.Parent = WorkspaceVFX;
            v79.Parent = WorkspaceVFX;
            v80.Parent = WorkspaceVFX;
            v81.Parent = WorkspaceVFX;
            v82.Parent = WorkspaceVFX;
            VFXService.Wind7(v75, 0.35, 2, "Y", "Y", "Y", false, false, true, true);
            VFXService.Wind7(v76, 0.35, 2, "Y", "Y", "Y", false, false, true, false);
            VFXService.Wind1(v77, 0.45, 0.5, "Y", "Y", false, false, true);
            VFXService.Wind2(v79, 1, 1, "Y", false, false, true);
            VFXService.Wind1(v80, 1.45, 0.75, "Y", "Y", false, false, true);
            VFXService.Wind3(v81, 0.75, 1.45, false, false, true);
            VFXService.Wind1(v82, 1, 0.5, "Y", "Y", true, true, true);
            Debris.AddItem(v75, 5);
            Debris.AddItem(v76, 5);
            Debris.AddItem(v77, 5);
            Debris.AddItem(v79, 5);
            Debris.AddItem(v80, 5);
            Debris.AddItem(v81, 5);
            Debris.AddItem(v82, 5);
            Debris.AddItem(u69, 5);
            Debris.AddItem(u72, 5);
        end;

        SFXService.PlaySoundAtCFrame(C, "LightningRampageImpact");
        VFXService.EmitParticlesInInstance(u72);
        KickPreset(C * CFrame.Angles(3.141592653589793, 0, 0) * CFrame.new(0, 2, 0), true);
        v70:Play();
        v71:Play();

        for _, v in u72.Wind1:QueryDescendants("Beam") do
            VFXService.TweenBeamTransparency(v, 1.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 1);
        end;

        for _, v in u72.Wind2:QueryDescendants("Beam") do
            VFXService.TweenBeamTransparency(v, 1.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 1);
        end;
    end,

    LRContactInit = function(p83) -- Line: 809, Name: LRContactInit
        -- upvalues: SFXService (copy), Assets (copy), WorkspaceVFX (copy), VFXService (copy), u1 (ref), Debris (copy)
        local U = p83.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p83.T;
        SFXService.PlaySoundInInstance(U.Torso, "LightningRampageUserVoice");
        SFXService.PlaySoundInInstance(U.Torso, "LightningRampageUser");

        if T ~= nil and T.Parent ~= nil then
            SFXService.PlaySoundInInstance(T.Torso, "LightningRampageVictim");
        end;

        local v84 = Assets.Particles.Shinji.LightningRampage.ContactInit:Clone();
        v84.Attach.Part0 = U.HumanoidRootPart;
        v84.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v84);
        VFXService.DestroyBind(U, "LRStartSound", true);

        if U == u1 or T == u1 then
            VFXService.ShakeCamera(0, 0.35, 27, 0.3, 0.3, 0.3);
        end;

        Debris.AddItem(v84, 4);
    end,

    LRS = function(p85) -- Line: 831, Name: LRS
        -- upvalues: SFXService (copy), TweenService (copy), VFXService (copy)
        local U = p85.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local Torso = U.Torso;
        local u86 = SFXService.PlaySoundInInstance(Torso, "LightningRampageStartVoice");
        local u87 = SFXService.PlaySoundInInstance(Torso, "LightningRampageStart");
        local u88 = SFXService.PlaySoundInInstance(Torso, "LightningRampageStart2");
        local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local v89 = {
            Volume = 0
        };
        local u90 = TweenService:Create(u86, TweenInfo_new_ret, v89);
        u90.Completed:Once(function() -- Line: 842
            -- upvalues: u86 (copy)
            if u86 ~= nil and u86.Parent ~= nil then
                u86:Destroy();
            end;
        end);
        local u91 = TweenService:Create(u87, TweenInfo_new_ret, v89);
        u91.Completed:Once(function() -- Line: 846
            -- upvalues: u87 (copy)
            if u87 ~= nil and u87.Parent ~= nil then
                u87:Destroy();
            end;
        end);
        local u92 = TweenService:Create(u88, TweenInfo_new_ret, v89);
        u92.Completed:Once(function() -- Line: 850
            -- upvalues: u88 (copy)
            if u88 ~= nil and u88.Parent ~= nil then
                u88:Destroy();
            end;
        end);
        local u93 = VFXService.CreateBind(U, "LRStartSound", function() -- Line: 853
            -- upvalues: u90 (ref), u91 (ref), u92 (ref)
            if u90 ~= nil then
                u90:Play();
            end;

            if u91 ~= nil then
                u91:Play();
            end;

            if u92 ~= nil then
                u92:Play();
            end;
        end);
        u87.Ended:Once(function() -- Line: 858
            -- upvalues: u90 (ref), u91 (ref), u92 (ref), u93 (copy)
            if u90 ~= nil then
                u90:Destroy();
                u90 = nil;
            end;

            if u91 ~= nil then
                u91:Destroy();
                u91 = nil;
            end;

            if u92 ~= nil then
                u92:Destroy();
                u92 = nil;
            end;

            if u93 ~= nil and u93.Parent ~= nil then
                u93:Destroy();
            end;
        end);
    end,

    LRReleaseInit = function(p94) -- Line: 869, Name: LRReleaseInit
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy), u1 (ref)
        local U = p94.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v95 = U.HumanoidRootPart.CFrame * CFrame.new(0, 0, -1.35);
        local LightningRampage = Assets.Particles.Shinji.LightningRampage;
        local CFrame_new_ret = CFrame.new(0, 3, 0);
        local CFrame_Angles_ret = CFrame.Angles(-0.29670597283903605, 0, 0);
        local v96 = v95 * CFrame_new_ret * CFrame_Angles_ret;
        local u97 = LightningRampage.KickFX:Clone();
        u97.CFrame = v96;
        u97.Parent = WorkspaceVFX;
        local CFrame_new_ret2 = CFrame.new(0, 3, 0);

        local function v108(p98, p99) -- Line: 884
            -- upvalues: LightningRampage (copy), CFrame_new_ret2 (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref), u97 (copy)
            local v100 = LightningRampage.Start:Clone();
            v100.CFrame = p98 * CFrame.new(0, p99 and 2 or 7, 0) * CFrame.Angles(0, math.random(-15, 15), 0);

            if p99 then
                v100.Size = Vector3.new(22.7304, 8.556, 22.7304);
            end;

            local v101 = LightningRampage.WindSwirl:Clone();
            v101.CFrame = p98 * CFrame.new(0, 7, 0) * CFrame.Angles(0, math.random(-15, 15), 0);

            if p99 then
                v101.Size = Vector3.new(16.5858, 6.4736, 16.5858);
            end;

            local v102 = LightningRampage.LightWind1:Clone();
            local v103 = p98 * CFrame_new_ret2;
            v102.CFrame = v103 * CFrame.Angles(0, math.random(-3, 3), 0);
            local v104 = LightningRampage.Wave:Clone();
            v104.CFrame = v103;
            local v105 = LightningRampage.mesh:Clone();
            v105.CFrame = p98 * CFrame.new(0, 4, 0);
            local v106 = LightningRampage.mesh:Clone();
            v106.CFrame = v103;
            local v107 = LightningRampage.ring:Clone();
            v107.CFrame = v103 * CFrame.Angles(0, math.random(-3, 3), 0);
            v100.Parent = WorkspaceVFX;
            v101.Parent = WorkspaceVFX;
            v102.Parent = WorkspaceVFX;
            v104.Parent = WorkspaceVFX;
            v105.Parent = WorkspaceVFX;
            v106.Parent = WorkspaceVFX;
            v107.Parent = WorkspaceVFX;
            VFXService.Wind7(v100, 0.35, 2, "Y", "Y", "Y", false, false, true, true);
            VFXService.Wind7(v101, 0.35, 2, "Y", "Y", "Y", false, false, true, false);
            VFXService.Wind1(v102, 0.45, 0.5, "Y", "Y", false, false, true);
            VFXService.Wind2(v104, 1, 1, "Y", false, false, true);
            VFXService.Wind1(v105, 1.45, 0.75, "Y", "Y", false, false, true);
            VFXService.Wind3(v106, 0.75, 1.45, false, false, true);
            VFXService.Wind1(v107, 1, 0.5, "Y", "Y", true, true, true);
            Debris.AddItem(v100, 5);
            Debris.AddItem(v101, 5);
            Debris.AddItem(v102, 5);
            Debris.AddItem(v104, 5);
            Debris.AddItem(v105, 5);
            Debris.AddItem(v106, 5);
            Debris.AddItem(v107, 5);
            Debris.AddItem(u97, 5);
        end;

        VFXService.EmitParticlesInInstance(u97);
        v108(v96);

        if U == u1 then
            VFXService.ShakeCamera(0, 0.42, 32, 0.35, 0.35, 0.35);
        end;
    end,

    LRReleaseInitS = function(p109) -- Line: 939, Name: LRReleaseInitS
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.42, 32, 0.35, 0.35, 0.35);
    end,

    ELRBarrage = function(p110) -- Line: 945, Name: ELRBarrage
        -- upvalues: VFXService (copy), u1 (ref), u2 (ref)
        local U = p110.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "LightningRampageBarrage", true);

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") and child.Name == "LR" then
                    child:SetAttribute("E", true);
                end;
            end;
        end;
    end,

    LRContactS = function() -- Line: 960, Name: LRContactS
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.55, 25, 0.35, 0.35, 0.35);
    end,

    LRCrater = function(p111) -- Line: 964, Name: LRCrater
        -- upvalues: WorkspaceMap (copy), VoxelShared (copy), u1 (ref), VFXService (copy), u2 (ref), Debris (copy), SFXService (copy), Assets (copy), WorkspaceVFX (copy), GroundLooks (copy), TweenService (copy)
        local U = p111.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local S = p111.S;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        VoxelShared.IncludeVoxels(RaycastParams_new_ret);
        local u112 = nil;
        u112 = task.spawn(function() -- Line: 978
            -- upvalues: U (copy), u1 (ref), VFXService (ref), RaycastParams_new_ret (copy), S (copy), u2 (ref), Debris (ref), SFXService (ref), Assets (ref), WorkspaceVFX (ref), GroundLooks (ref), TweenService (ref), u112 (ref)
            local vector_create_ret = vector.create(0, -(U == u1 and 5.4 or 6.85), 0);

            while U ~= nil and (U.Parent ~= nil and VFXService.IsRagdolled(U)) do
                local v113 = workspace:Raycast(U.HumanoidRootPart.Position, vector_create_ret, RaycastParams_new_ret);

                if v113 then
                    local Position = v113.Position;
                    local Tile = VFXService.GetTile(Position + Vector3.new(0, 0.5, 0));

                    if S == true then
                        if U == u1 then
                            local BodyVelocity = Instance.new("BodyVelocity");
                            BodyVelocity.MaxForce = Vector3.new(360000, 360000, 360000);
                            BodyVelocity.Velocity = Vector3.new(0, 68.7, 0);
                            BodyVelocity.Parent = u2;
                            Debris.AddItem(BodyVelocity, 0.2);
                        end;

                        VFXService.ShakeCamera(0, 0.7, 27, 0.4, 0.4, 0.4);
                        SFXService.PlaySoundAtCFrame(CFrame.new(Position), "LightningRampageCrater");
                    else
                        SFXService.PlaySoundAtCFrame(CFrame.new(Position), "LightningRampageCrater");
                    end;

                    local v114 = CFrame.lookAlong(v113.Position, v113.Normal) * CFrame.Angles(-1.5707963267948966, 0, 0);
                    local v115 = Assets.Particles.Core.SmokeImpact.Big:Clone();
                    v115:ScaleTo(1.6);
                    v115:PivotTo(v114);
                    v115.Parent = WorkspaceVFX;
                    local v116 = Assets.Particles.Core.Impact.Medium:Clone();
                    v116.Parent = WorkspaceVFX;
                    v116.WorldCFrame = v114;
                    VFXService.EmitParticlesInInstance(v115, not GroundLooks[v113.Material] and ColorSequence.new(v113.Instance.Color) or GroundLooks[v113.Material].Sequence);
                    VFXService.EmitParticlesInInstance(v116);
                    Debris.AddItem(v115, 4.8);
                    Debris.AddItem(v116, 3);

                    if U and U.Parent then
                        local Highlight = Instance.new("Highlight");
                        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                        local Color3_fromRGB_ret = Color3.fromRGB();
                        Highlight.FillColor = Color3_fromRGB_ret;
                        Highlight.OutlineColor = Color3_fromRGB_ret;
                        Highlight.OutlineTransparency = 0;
                        Highlight.FillTransparency = 0;
                        Highlight.Parent = U;
                        task.delay(0.15, function() -- Line: 1038
                            -- upvalues: Highlight (copy), TweenService (ref), Debris (ref)
                            if Highlight and Highlight.Parent then
                                TweenService:Create(Highlight, TweenInfo.new(0.2, 1, 1), {
                                    FillTransparency = 1,
                                    OutlineTransparency = 1
                                }):Play();
                                TweenService:Create(Highlight, TweenInfo.new(0.3, 1, 1), {
                                    OutlineTransparency = 1
                                }):Play();
                                Debris.AddItem(Highlight, 0.32);
                            end;
                        end);
                    end;

                    local v117 = {};

                    if v113.Normal == Vector3.new(0, 1, 0) then
                        local v118 = CFrame.new(Position) + Vector3.new(0, 0.3, 0);
                        local v119 = {};
                        VFXService.GetCircularRocksProperties(v117, v118 * CFrame.Angles(0, math.random(0, 6.283185307179586), 0), { 6, 16 }, 6, { 6, 8 }, { 6, 8 }, { 5.5, 6.5 }, 0, 0, 0, { "Grow", "Sink" }, 5, false, {
                            IncludeDuplicate = false
                        }, nil, nil, { 0.2, 0.35 }, nil, nil, 2.25);
                        VFXService.GetCircularRocksProperties(v117, v118 * CFrame.Angles(0, math.random(0, 6.283185307179586), 0), { 10, 20 }, 4, { 10, 12 }, { 8, 10 }, { 5.5, 7 }, 0, 0, 0, { "Grow", "Sink" }, 5, false, {
                            IncludeDuplicate = false
                        }, nil, nil, { 0.2, 0.35 }, nil, nil, 2.25);
                        VFXService.GetCircularRocksProperties(v117, v118 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 22, 28 }, 7, { 10, 12 }, { 8, 10 }, { 5.5, 6.5 }, 0, 0, 0, { "Grow", "Sink", 0.3 }, 5, false, {
                            IncludeDuplicate = false
                        }, nil, nil, { 0, 0.1 }, nil, nil, 1.875);
                        VFXService.GetCircularRocksProperties(v117, v118 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 24, 29 }, 6, { 10, 12 }, { 8, 10 }, { 5, 7 }, 0, 0, 0, { "Grow", "Sink", 0.3 }, 5, false, {
                            IncludeDuplicate = false
                        }, nil, nil, { 0, 0.14 }, nil, nil, 1.875);
                        VFXService.GetFlyingRocksProperties(v119, v118, 4, { 7, 55 }, { 80, 80 }, { 7, 55 }, 2, 2, 2, nil, 6);
                        VFXService.GetFlyingRocksProperties(v119, v118, 4, { 7, 55 }, { 80, 80 }, { 7, 55 }, 2.8, 2.8, 2.8, nil, 6);
                        VFXService.GetFlyingRocksProperties(v119, v118, 4, { 7, 55 }, { 87, 87 }, { 7, 55 }, 4, 4, 4, nil, 6);
                        VFXService.GetFlyingRocksProperties(v119, v118, 3, { 7, 55 }, { 80, 80 }, { 7, 55 }, 4.8, 4.8, 4.8, nil, 6);
                        VFXService.ApplyFlyingRocksProperties(v119);
                    else
                        VFXService.GetCircularWallRocksProperties(v117, v114 * CFrame.Angles(0, math.random(0, 6.283185307179586), 0), { 4, 8 }, math.random(4, 6), { 3, 4 }, { 1, 1.6 }, { 2.75, 3.25 }, { -7, 7 }, { -7, 7 }, { -7, 7 }, { "Grow", "Shrink" }, 5, false, {
                            IncludeDuplicate = true
                        }, nil, nil, { 0.25, 0.35 });
                        VFXService.GetCircularWallRocksProperties(v117, v114 * CFrame.Angles(0, math.random(0, 6.283185307179586), 0), { 5, 10 }, math.random(3, 4), { 5, 6 }, { 1.5, 2 }, { 2.75, 3.5 }, { -7, 7 }, { -7, 7 }, { -7, 7 }, { "Grow", "Shrink" }, 5, false, {
                            IncludeDuplicate = true
                        }, nil, nil, { 0.25, 0.35 });
                        VFXService.GetCircularWallRocksProperties(v117, v114 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 11, 14 }, math.random(5, 7), { 5, 6 }, { 1.5, 2.25 }, { 2.75, 3.25 }, { -7, 7 }, { -7, 7 }, { -7, 7 }, { "Grow", "Shrink", 0.3 }, 5, false, {
                            IncludeDuplicate = true
                        }, nil, nil, { 0.25, 0.35 });
                        VFXService.GetCircularWallRocksProperties(v117, v114 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 12, 14.5 }, math.random(5, 7), { 5, 6 }, { 1, 2.5 }, { 1, 2.5 }, { -7, 7 }, { -7, 7 }, { -7, 7 }, { "Grow", "Shrink", 0.3 }, 5, false, {
                            IncludeDuplicate = true
                        });
                    end;

                    VFXService.ApplyCircularRocksProperties(v117);
                    VFXService.DestroyTile(Tile);
                    break;
                end;

                task.wait();
            end;

            u112 = nil;
        end);

        if U == u1 then
            VFXService.ShakeCamera(0, 0.37, 33, 0.3, 0.3, 0.27);
        end;

        task.delay(2.5, function() -- Line: 1084
            -- upvalues: u112 (ref)
            pcall(function() -- Line: 1085
                -- upvalues: u112 (ref)
                task.cancel(u112);
            end);
            u112 = nil;
        end);
    end
};