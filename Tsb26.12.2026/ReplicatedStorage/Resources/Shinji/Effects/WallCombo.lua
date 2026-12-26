-- ModuleScript: WallCombo
-- Path: ReplicatedStorage/Resources/Shinji/Effects/WallCombo

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Assets = ClientHooks.Assets;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local Debris = ClientHooks.Debris;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local u1 = nil;
ClientHooks.OnCharacter(function(p2) -- Line: 14
    -- upvalues: u1 (ref)
    u1 = p2;
end);

return {
    ShinjiWCS = function(p3) -- Line: 20, Name: ShinjiWCS
        -- upvalues: SFXService (copy)
        local U = p3.U;

        if U ~= nil and U.Parent ~= nil then
            SFXService.PlaySoundInInstance(U.Torso, "ShinjiWallComboUser");
        end;
    end,

    ShinjiWCInit = function(p4) -- Line: 30, Name: ShinjiWCInit
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local A = p4.A;
        local D = p4.D;
        local v5 = Assets.Particles.Shinji.Wall.Init:Clone();
        v5.CFrame = CFrame.new(A, A + D);
        v5.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v5);
        Debris.AddItem(v5, 3.5);
    end,

    ShinjiWCInitS = function(p6) -- Line: 43, Name: ShinjiWCInitS
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.3, 8.3, 0.225, 0.225, 0.225);
    end,

    ShinjiWCKick = function(p7) -- Line: 49, Name: ShinjiWCKick
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local A = p7.A;
        local v8 = Assets.Particles.Shinji.Wall.Kick:Clone();
        v8.CFrame = A;
        v8.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v8);
        Debris.AddItem(v8, 4);
    end,

    ShinjiWCKickS = function(p9) -- Line: 61, Name: ShinjiWCKickS
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.34, 30, 0.3, 0.3, 0.27);
    end,

    ShinjiWCBarrage = function(p10) -- Line: 67, Name: ShinjiWCBarrage
        -- upvalues: u1 (ref), Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy), TweenService (copy)
        local U = p10.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local V = p10.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        local u11 = U == u1 and true or V == u1;
        local Wall = Assets.Particles.Shinji.Wall;
        local u12 = Wall.Barrage:Clone();
        u12.Attach.Part0 = U.HumanoidRootPart;
        u12.Parent = WorkspaceVFX;
        local u13 = nil;
        local u14 = VFXService.CreateBind(U, "ShinjiWCBarrage", function() -- Line: 85
            -- upvalues: u13 (ref), u12 (copy), Debris (ref), u11 (copy), VFXService (ref)
            pcall(function() -- Line: 86
                -- upvalues: u13 (ref)
                task.cancel(u13);
            end);
            u13 = nil;

            if u12 ~= nil and u12.Parent ~= nil then
                u12.Attach:Destroy();
                u12.Primary.Anchored = true;

                for _, v in u12:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;

                Debris.AddItem(u12, 3);
            end;

            if u11 then
                VFXService.EndCameraShake();
                VFXService.ShakeCamera(0, 0.33, 14, 0.275, 0.275, 0.22);
            end;
        end);
        u13 = task.spawn(function() -- Line: 104
            -- upvalues: Wall (copy), U (copy), V (copy), TweenService (ref), WorkspaceVFX (ref), u14 (copy)
            local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local TweenInfo_new_ret3 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            local TweenInfo_new_ret4 = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local TweenInfo_new_ret5 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            local TweenInfo_new_ret6 = TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local CFrame_new_ret = CFrame.new(0, 0, -3);
            local CFrame_new_ret2 = CFrame.new(0, 0, -1);
            local CFrame_new_ret3 = CFrame.new(0, -3, 0);
            local CFrame_new_ret4 = CFrame.new(0, 2.5, 0);
            local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);
            local CFrame_Angles_ret2 = CFrame.Angles(0, -1.9198621771937625, 0);
            local SW1 = Wall.SW1;
            local Imp = Wall.Imp;
            local S1 = Wall.S1;
            local S2 = Wall.S2;
            local CFrame2 = U.HumanoidRootPart.CFrame;
            local v15 = 1;
            local v16 = {
                Transparency = 1
            };
            local v17 = {
                Size = Vector3.new(13.5, 0.72, 4.5)
            };

            while U ~= nil and (U.Parent ~= nil and (V ~= nil and V.Parent ~= nil)) do
                if v15 == 1 then
                    local u18 = SW1:Clone();
                    u18.CFrame = CFrame2 * CFrame_new_ret * CFrame_Angles_ret;
                    local v19 = TweenService:Create(u18, TweenInfo_new_ret, v17);
                    local v20 = TweenService:Create(u18, TweenInfo_new_ret2, v16);
                    v20.Completed:Once(function() -- Line: 136
                        -- upvalues: u18 (copy)
                        if u18 ~= nil and u18.Parent ~= nil then
                            u18:Destroy();
                        end;
                    end);
                    local u21 = Imp:Clone();
                    u21.CFrame = CFrame2 * CFrame_new_ret2 * CFrame.Angles(1.5707963267948966, math.random(-3, 3), 0);
                    local v22 = TweenService:Create(u21, TweenInfo_new_ret3, {
                        Size = Vector3.new(7.968, 0, 7.968),
                        CFrame = u21.CFrame * CFrame_new_ret3
                    });
                    local v23 = TweenService:Create(u21, TweenInfo_new_ret4, v16);
                    v23.Completed:Once(function() -- Line: 145
                        -- upvalues: u21 (copy)
                        if u21 ~= nil and u21.Parent ~= nil then
                            u21:Destroy();
                        end;
                    end);
                    u21.Parent = WorkspaceVFX;
                    u18.Parent = WorkspaceVFX;
                    v19:Play();
                    v20:Play();
                    v22:Play();
                    v23:Play();
                    v15 = 2;
                elseif v15 == 2 then
                    local u24 = S1:Clone();
                    u24.CFrame = CFrame2 * CFrame_new_ret * CFrame.Angles(1.5707963267948966, math.random(-3, 3), 0);
                    local v25 = TweenService:Create(u24, TweenInfo_new_ret5, {
                        Size = Vector3.new(11, 7.8226004, 11),
                        CFrame = u24.CFrame * CFrame_new_ret4 * CFrame_Angles_ret2
                    });
                    local v26 = TweenService:Create(u24, TweenInfo_new_ret6, v16);
                    v26.Completed:Once(function() -- Line: 162
                        -- upvalues: u24 (copy)
                        if u24 ~= nil and u24.Parent ~= nil then
                            u24:Destroy();
                        end;
                    end);
                    u24.Parent = WorkspaceVFX;
                    v25:Play();
                    v26:Play();
                    v15 = 3;
                elseif v15 == 3 then
                    local u27 = S2:Clone();
                    u27.CFrame = CFrame2 * CFrame_new_ret * CFrame.Angles(1.5707963267948966, math.random(-3, 3), 0);
                    local v28 = TweenService:Create(u27, TweenInfo_new_ret5, {
                        Size = Vector3.new(7.3689, 5.8226004, 7.4877005),
                        CFrame = u27.CFrame * CFrame_new_ret4 * CFrame_Angles_ret2
                    });
                    local v29 = TweenService:Create(u27, TweenInfo_new_ret6, v16);
                    v29.Completed:Once(function() -- Line: 176
                        -- upvalues: u27 (copy)
                        if u27 ~= nil and u27.Parent ~= nil then
                            u27:Destroy();
                        end;
                    end);
                    u27.Parent = WorkspaceVFX;
                    v28:Play();
                    v29:Play();
                    v15 = 1;
                end;

                task.wait(0.1);
            end;

            if u14 == nil or u14.Parent == nil then
                return;
            end;

            u14:Destroy();
        end);
        VFXService.EmitParticlesInInstance(u12);

        if u11 then
            VFXService.ShakeCamera(0, 9, 27, 0.1, 0.1, 0.1);
        end;
    end,

    EShinjiWCBarrage = function(p30) -- Line: 204, Name: EShinjiWCBarrage
        -- upvalues: VFXService (copy), Assets (copy), TweenService (copy), WorkspaceVFX (copy)
        local U = p30.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "ShinjiWCBarrage", true);
        local v31 = U.HumanoidRootPart.CFrame * CFrame.new(0, 0, -3);
        local TweenInfo_new_ret = TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local TweenInfo_new_ret2 = TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local CFrame_new_ret = CFrame.new(0, 2.5, 0);
        local v32 = {
            Transparency = 1
        };
        local Wall = Assets.Particles.Shinji.Wall;
        local u33 = Wall.S1:Clone();
        u33.CFrame = v31 * CFrame.Angles(1.5707963267948966, math.random(-3, 3), 0);
        local v34 = TweenService:Create(u33, TweenInfo_new_ret, {
            Size = Vector3.new(16, 9.1056, 16),
            CFrame = u33.CFrame * CFrame_new_ret * CFrame.Angles(0, 1.9198621771937625, 0)
        });
        local v35 = TweenService:Create(u33, TweenInfo_new_ret2, v32);
        v35.Completed:Once(function() -- Line: 223
            -- upvalues: u33 (copy)
            if u33 ~= nil and u33.Parent ~= nil then
                u33:Destroy();
            end;
        end);
        local u36 = Wall.S2:Clone();
        u36.CFrame = v31 * CFrame.Angles(1.5707963267948966, math.random(-3, 3), 0);
        local v37 = TweenService:Create(u36, TweenInfo_new_ret, {
            Size = Vector3.new(10.7184, 7.1056, 10.8912),
            CFrame = u36.CFrame * CFrame_new_ret * CFrame.Angles(0, -1.9198621771937625, 0)
        });
        local v38 = TweenService:Create(u36, TweenInfo_new_ret2, v32);
        v38.Completed:Once(function() -- Line: 232
            -- upvalues: u36 (copy)
            if u36 ~= nil and u36.Parent ~= nil then
                u36:Destroy();
            end;
        end);
        u33.Parent = WorkspaceVFX;
        u36.Parent = WorkspaceVFX;
        v34:Play();
        v35:Play();
        v37:Play();
        v38:Play();
    end,

    ShinjiWCNeck = function(p39) -- Line: 246, Name: ShinjiWCNeck
        -- upvalues: Assets (copy), VFXService (copy), u1 (ref)
        local U = p39.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local ColorSequence_new_ret = ColorSequence.new(p39.C);
        local v40 = Assets.Particles.Shinji.Wall.Container.Neck:Clone();

        for _, v in v40.Dust:QueryDescendants("ParticleEmitter") do
            v.Color = ColorSequence_new_ret;
        end;

        v40.Parent = U.HumanoidRootPart;
        VFXService.EmitParticlesInInstance(v40);

        if U == u1 then
            VFXService.ShakeCamera(0, 0.275, 28, 0.26, 0.26, 0.24);
        end;
    end,

    EShinjiWCNeck = function(p41) -- Line: 268, Name: EShinjiWCNeck
        -- upvalues: Debris (copy)
        local U = p41.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        for _, child in U.HumanoidRootPart:GetChildren() do
            if child:GetAttribute("ShinjiWall") then
                for _, v in child:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;

                Debris.AddItem(child, 2);
            end;
        end;
    end,

    ShinjiWCNeckS = function(p42) -- Line: 285, Name: ShinjiWCNeckS
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.275, 28, 0.26, 0.26, 0.24);
    end
};