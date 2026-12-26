-- ModuleScript: KernelPanic
-- Path: ReplicatedStorage/Resources/VirusOverlord/KernelPanic

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local ContentProvider = game:GetService("ContentProvider");
local Hooks = require(script:WaitForChild("Hooks"));
local Animations = require(script:WaitForChild("Animations"));
local Lightning = require(script:WaitForChild("Lightning"));
local Kit = Hooks.Kit;
local WorkspaceVFX = Hooks.WorkspaceVFX;
local PlayerGui = Hooks.PlayerGui;
local LocalSettings = Hooks.LocalSettings;
local ActiveLaunchSims = Hooks.ActiveLaunchSims;
local Debris = Hooks.Debris;
local SFXService = Hooks.SFXService;
local VFXService = Hooks.VFXService;
local Vermillion = Hooks.Vermillion;
local Virablades = Hooks.Virablades;
local _ = Players.LocalPlayer;
local workspace_CurrentCamera = workspace.CurrentCamera;
local Custom = Enum.CameraType.Custom;
local u1 = nil;
local u2 = nil;
local u3 = nil;
Hooks.OnCharacter(function(p4) -- Line: 25
    -- upvalues: u1 (ref), u2 (ref), u3 (ref)
    u1 = p4;
    u2 = p4:WaitForChild("HumanoidRootPart");
    u3 = p4:WaitForChild("Humanoid");
end);
local u241 = {
    KPO = function(u5) -- Line: 33, Name: KPO
        -- upvalues: VFXService (copy), u1 (ref), u3 (ref), Kit (copy), workspace_CurrentCamera (copy), WorkspaceVFX (copy), Animations (copy), Debris (copy), Vermillion (copy), Virablades (copy), TweenService (copy), Hooks (copy), SFXService (copy)
        local U = u5.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local HumanoidRootPart = U:FindFirstChild("HumanoidRootPart");

        if not (HumanoidRootPart and HumanoidRootPart.Parent) then
            return;
        end;

        VFXService.DestroyBind(U, "KPOrb", true);

        if U == u1 and u5.A then
            local u6 = VFXService.CameraAim(45, {
                Time = 0.35,
                EasingStyle = Enum.EasingStyle.Sine
            }, {
                Time = 0.35,
                EasingStyle = Enum.EasingStyle.Sine
            });
            task.spawn(function() -- Line: 46
                -- upvalues: HumanoidRootPart (copy), u6 (copy), u3 (ref), u1 (ref)
                local KernelPanicHover = HumanoidRootPart:WaitForChild("KernelPanicHover", 1);
                local Position = HumanoidRootPart.Position;

                while KernelPanicHover and (KernelPanicHover.Parent and (u6 and u6.Parent)) do
                    u3:ChangeState(Enum.HumanoidStateType.Physics);
                    HumanoidRootPart.CFrame = HumanoidRootPart.CFrame.Rotation + Position;
                    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                    task.wait();
                end;

                if u6 and u6.Parent then
                    u6:Destroy();
                end;

                if not u1:FindFirstChild("Ragdoll") then
                    u3:ChangeState(Enum.HumanoidStateType.GettingUp);
                end;
            end);
        end;

        local u7 = Kit;
        local UprightCFrame = VFXService.GetUprightCFrame(HumanoidRootPart.CFrame);
        local u8;

        if u5.A then
            u8 = nil;
        else
            u8 = VFXService.GetGroundColor(UprightCFrame.Position);
        end;

        local math_max_ret = math.max(1 - (HumanoidRootPart.Position - workspace_CurrentCamera.Focus.Position).Magnitude / 120, 0);
        local u9 = u7.Orb:Clone();
        local PrimaryPart = u9.PrimaryPart;
        local Bone = PrimaryPart.Bone;
        PrimaryPart.CFrame = HumanoidRootPart.CFrame;
        u9.Parent = WorkspaceVFX;
        VFXService.AttachInstance(PrimaryPart, HumanoidRootPart, CFrame.identity);
        local Animator = u9.AnimationController.Animator;
        local u10 = {};

        for i, v in {
            [0] = Animations.KernelPanicOrbWindup,
            [1] = Animations.KernelPanicOrbHold1,
            [2] = Animations.KernelPanicOrbHold2
        } do
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. v;
            local v11 = Animator:LoadAnimation(Animation);
            v11.Priority = Enum.AnimationPriority.Action4;
            v11.Looped = i > 0;
            u10[i] = v11;
        end;

        u10[0]:Play(0);
        u10[0].Stopped:Once(function() -- Line: 90
            -- upvalues: u9 (copy), u10 (copy)
            if u9.Parent then
                u10[1]:Play(0);
            end;
        end);
        local Normal = u7.Normal;
        local u12 = Normal.Origin:Clone();
        u12.CFrame = UprightCFrame;
        u12.Parent = WorkspaceVFX;
        local u13 = {};
        local u14 = {};

        local function Burst(p15: userdata, p16: number) -- Line: 103
            -- upvalues: u12 (copy), WorkspaceVFX (ref), VFXService (ref), u8 (copy), Debris (ref), u13 (copy)
            local v17 = p15:Clone();
            v17:PivotTo(u12.CFrame);
            v17.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v17, u8);
            Debris.AddItem(v17, p16);
            table.insert(u13, v17);

            return v17;
        end;

        local function Shape(p18: userdata) -- Line: 113
            -- upvalues: Vermillion (ref), u12 (copy), u14 (copy)
            for _, child in Vermillion.Meshes.GroupEmit(p18:GetChildren(), u12) do
                table.insert(u14, child);
            end;
        end;

        for i, v in Virablades.Get(U) do
            local v19;

            if i == 1 then
                v19 = Normal.Weapon.BladeywadeyRight;
            else
                v19 = Normal.Weapon.BladeywadeyLeft;
            end;

            local v20 = v19:Clone();
            local Weld = Instance.new("Weld");
            Weld.Part0 = v.Blade2;
            Weld.Part1 = v20;
            local v21;

            if i == 1 then
                v21 = CFrame.new(0, 0.6017, 0);
            else
                v21 = CFrame.identity;
            end;

            Weld.C0 = v21;
            Weld.Parent = v20;
            v20.CFrame = v.Blade2.CFrame * Weld.C0;
            v20.Anchored = false;
            v20.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v20);
            Debris.AddItem(v20, 1.25);
        end;

        local v22 = Normal.Swooosh:Clone();
        v22:PivotTo(u12.CFrame);
        v22.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v22, u8);
        Debris.AddItem(v22, 1.7);
        table.insert(u13, v22);

        for _, child in Vermillion.Meshes.GroupEmit(Normal.SwoooshMesh:GetChildren(), u12) do
            table.insert(u14, child);
        end;

        if math_max_ret > 0 and not workspace_CurrentCamera:GetAttribute("InCutscene") then
            VFXService.ShakeCamera(0, 0.35, math_max_ret * 10, 0.2, 0.2, 0.2);
        end;

        local u23;

        if U == u1 then
            u23 = Instance.new("ColorCorrectionEffect");
            u23.Parent = workspace_CurrentCamera;
        else
            u23 = nil;
        end;

        local u24 = nil;

        local function Tense(p25: number, p26: userdata, p27: number, p28: table) -- Line: 147
            -- upvalues: U (copy), u1 (ref), workspace_CurrentCamera (ref), u24 (ref), TweenService (ref), Hooks (ref), u23 (ref)
            if U == u1 and not workspace_CurrentCamera:GetAttribute("InCutscene") then
                if u24 then
                    u24:Cancel();
                end;

                u24 = TweenService:Create(workspace_CurrentCamera, p26, {
                    FieldOfView = Hooks.FieldOfView() - p25
                });
                u24:Play();
            end;

            if u23 then
                TweenService:Create(u23, TweenInfo.new(p27, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), p28):Play();
            end;
        end;

        Tense(3, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), 0.5, {
            Brightness = -0.015,
            Contrast = 0.07,
            Saturation = -0.07,
            TintColor = Color3.fromRGB(255, 245, 245)
        });
        local u29 = nil;
        local u30 = 0;
        local u31 = nil;
        local u32 = nil;
        local u33 = nil;
        local u34 = nil;
        local u35 = Normal.calmacalma:GetPivot():ToObjectSpace(Normal.calmacalma.whoa.CFrame);
        local u36 = nil;
        local u37 = SFXService.PlaySoundInInstance(HumanoidRootPart, "KernelPanicStartup");
        local u38 = VFXService.CreateBind(U, "KPOrb", function() -- Line: 171
            -- upvalues: u37 (copy), TweenService (ref), Debris (ref), VFXService (ref), PrimaryPart (copy), u9 (copy), u12 (copy), u14 (copy), u13 (copy), u36 (ref), u34 (ref), u29 (ref), u24 (ref), workspace_CurrentCamera (ref), Hooks (ref), u23 (ref)
            if u37 and u37.Parent then
                u37:RemoveTag("NormalSFX");
                TweenService:Create(u37, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Volume = 0
                }):Play();
                Debris.AddItem(u37, 0.3);
            end;

            VFXService.UnattachInstance(PrimaryPart);
            u9:Destroy();
            u12:Destroy();

            for _, v in u14 do
                v:Destroy();
            end;

            for _, v in u13 do
                for _, v2 in v:QueryDescendants("ParticleEmitter") do
                    v2.Enabled = false;
                end;
            end;

            if u36 then
                Debris.AddItem(u36, 3);
            end;

            if u34 then
                for _, child in u34.Attachment:GetChildren() do
                    child.Enabled = false;
                end;

                Debris.AddItem(u34, 0.65);
            end;

            if u29 then
                for _, child in u29.Spin:GetChildren() do
                    child.Enabled = false;
                end;

                Debris.AddItem(u29, 3.5);
            end;

            if u24 then
                u24:Cancel();

                if not workspace_CurrentCamera:GetAttribute("InCutscene") then
                    TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        FieldOfView = Hooks.FieldOfView()
                    }):Play();
                end;
            end;

            if u23 then
                TweenService:Create(u23, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Brightness = 0,
                    Contrast = 0,
                    Saturation = 0,
                    TintColor = Color3.new(1, 1, 1)
                }):Play();
                Debris.AddItem(u23, 0.4);
            end;
        end);
        local ObjectValue = Instance.new("ObjectValue");
        ObjectValue.Name = "Core";
        ObjectValue.Value = Bone;
        ObjectValue.Parent = u38;
        local u39 = false;
        local u40 = false;
        local u41 = nil;
        local u42 = 0;
        local u43 = 0;
        local u44 = 0.25;
        Vermillion.Time.Schedule(function(p45, p46) -- Line: 227
            -- upvalues: u38 (copy), u44 (ref), math_max_ret (ref), HumanoidRootPart (copy), workspace_CurrentCamera (ref), VFXService (ref), u12 (copy), u13 (copy), u32 (ref), Normal (copy), WorkspaceVFX (ref), u8 (copy), Debris (ref), u5 (copy), u33 (ref), Vermillion (ref), u14 (copy), u34 (ref), u35 (copy), u40 (ref), u39 (ref), Virablades (ref), U (copy), u29 (ref), u7 (copy), u30 (ref), u31 (ref), u43 (ref), u41 (ref), u10 (copy), Tense (copy), u36 (ref), u42 (ref)
            if u38.Parent == nil then
                return false;
            end;

            if u44 <= p46 then
                u44 = p46 + 0.25;
                math_max_ret = math.max(1 - (HumanoidRootPart.Position - workspace_CurrentCamera.Focus.Position).Magnitude / 120, 0);
            end;

            local UprightCFrame2 = VFXService.GetUprightCFrame(HumanoidRootPart.CFrame);
            u12.CFrame = UprightCFrame2;

            for _, v in u13 do
                if v.Parent then
                    v:PivotTo(UprightCFrame2);
                end;
            end;

            if not u32 and p46 >= 0.36666666666666664 then
                local v47 = Normal.calmacalma:Clone();
                v47:PivotTo(u12.CFrame);
                v47.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(v47, u8);
                Debris.AddItem(v47, 2.4);
                table.insert(u13, v47);
                u32 = v47;

                if u5.A then
                    u32.whoa:Destroy();
                end;

                u33 = u32:GetPivot():ToObjectSpace(u32.SpinmaShi.Whoacool.CFrame);

                for _, child in Vermillion.Meshes.GroupEmit(Normal.calmacalmaMesh:GetChildren(), u12) do
                    table.insert(u14, child);
                end;

                if math_max_ret > 0 and not workspace_CurrentCamera:GetAttribute("InCutscene") then
                    VFXService.ShakeCamera(0, 0.4, math_max_ret * 12, 0.25, 0.25, 0.25);
                end;
            end;

            if u32 and u32.Parent then
                u32.SpinmaShi.Whoacool.CFrame = UprightCFrame2 * u33 * CFrame.Angles(0, -3.141592653589793 * (p46 - 0.36666666666666664), 0);
            end;

            if not (u34 or (u5.A or p46 < 1.7666666666666666)) then
                u34 = Normal.calmacalma.whoa:Clone();

                for _, v in u34:QueryDescendants("ParticleEmitter") do
                    if v.Parent == u34.Attachment and v.Orientation == Enum.ParticleOrientation.VelocityPerpendicular then
                        v.Brightness = v.Brightness * 0.5;
                        v.Enabled = true;
                    else
                        v:Destroy();
                    end;
                end;

                u34.Parent = WorkspaceVFX;
            end;

            if u34 then
                u34.CFrame = UprightCFrame2 * u35;
            end;

            if not u40 and p46 >= 0.95 then
                u40 = true;

                for _, child in Vermillion.Meshes.GroupEmit(Normal.ChargeitupMesh:GetChildren(), u12) do
                    table.insert(u14, child);
                end;

                if math_max_ret > 0 and not workspace_CurrentCamera:GetAttribute("InCutscene") then
                    VFXService.ShakeCamera(0, 0.3, math_max_ret * 9, 0.18, 0.18, 0.18);
                end;
            end;

            if not u39 and p46 >= 0.8 then
                u39 = true;

                for _, v in Virablades.Get(U) do
                    if v.Parent then
                        v.Blade1.Transparency = 1;
                        v.Blade2.Transparency = 1;
                    end;
                end;
            end;

            if not (u29 or (u5.A or p46 < 0.9333333333333333)) then
                u29 = u7.Spin.Spin:Clone();
                u29:PivotTo(VFXService.GetUprightCFrame(HumanoidRootPart.CFrame));

                if u8 then
                    for _, child in u29.Spin:GetChildren() do
                        if child:HasTag("MatchGround") then
                            child.Color = u8;
                        end;
                    end;
                end;

                u29.Parent = WorkspaceVFX;
                u30 = p46;
                u31 = u29:GetPivot():ToObjectSpace(u29.Spin.CFrame);
            end;

            if u29 then
                u29:PivotTo(UprightCFrame2);
                u29.Spin.CFrame = UprightCFrame2 * u31 * CFrame.Angles(0, 4.1887902047863905 * (p46 - u30), 0);
            end;

            local Attribute = u38:GetAttribute("Level");

            if not (Attribute or (math_max_ret <= 0 or (p46 < 0.36666666666666664 or (u43 > p46 or workspace_CurrentCamera:GetAttribute("InCutscene"))))) then
                u43 = p46 + 0.2;
                VFXService.ShakeCamera(0.05, 0.3, math_max_ret * 5, 0.08, 0.08, 0.08);
            end;

            if not Attribute then
                return nil;
            end;

            local v48 = Attribute == 2;

            if u41 ~= Attribute then
                u41 = Attribute;

                if v48 then
                    u10[1]:Stop(0.1);
                    u10[2]:Play(0.1);
                    Tense(24, TweenInfo.new(4, Enum.EasingStyle.Linear), 0.4, {
                        Brightness = -0.04,
                        Contrast = 0.2,
                        Saturation = -0.24,
                        TintColor = Color3.fromRGB(255, 225, 225)
                    });
                else
                    Tense(7, TweenInfo.new(2, Enum.EasingStyle.Linear), 0.8, {
                        Brightness = -0.025,
                        Contrast = 0.12,
                        Saturation = -0.14,
                        TintColor = Color3.fromRGB(255, 236, 236)
                    });
                end;

                for _, v in u14 do
                    v:Destroy();
                end;

                table.clear(u14);

                if u36 then
                    for _, v in u36:QueryDescendants("ParticleEmitter") do
                        v.Enabled = false;
                    end;

                    Debris.AddItem(u36, 3);
                end;

                local v49;

                if v48 then
                    v49 = Normal.Charge2;
                else
                    v49 = Normal.Charge1;
                end;

                u36 = v49:Clone();
                u36:PivotTo(UprightCFrame2);
                u36.Parent = WorkspaceVFX;
                table.insert(u13, u36);
                u42 = 0;
            end;

            if u42 <= p46 then
                u42 = p46 + (v48 and 1.25 or 2.05);
                VFXService.EmitParticlesInInstance(u36, u8);
                local v50;

                if v48 then
                    v50 = Normal.Charge2Mesh;
                else
                    v50 = Normal.Charge1Mesh;
                end;

                for _, child in Vermillion.Meshes.GroupEmit(v50:GetChildren(), u12) do
                    table.insert(u14, child);
                end;
            end;

            if math_max_ret > 0 and (u43 <= p46 and not workspace_CurrentCamera:GetAttribute("InCutscene")) then
                u43 = p46 + 0.2;

                if v48 then
                    VFXService.ShakeCamera(0.05, 0.3, math_max_ret * 15, 0.2, 0.2, 0.2);
                else
                    VFXService.ShakeCamera(0.05, 0.3, math_max_ret * 8, 0.12, 0.12, 0.12);
                end;
            end;

            return nil;
        end);
    end,

    KPH = function(p51) -- Line: 373, Name: KPH
        local U = p51.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local KPOrb = U:FindFirstChild("KPOrb");

        if KPOrb then
            KPOrb:SetAttribute("Level", p51.L);
        end;
    end,

    KPE = function(p52) -- Line: 384, Name: KPE
        -- upvalues: VFXService (copy), u1 (ref), Virablades (copy)
        local U = p52.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, { "KPOrb", "KPLaser" }, true);

        if U == u1 then
            VFXService.DestroyBind(U, "_CameraAim", true);
        end;

        for _, v in Virablades.Get(U) do
            if v.Parent then
                Virablades.Show(v);
            end;
        end;
    end,

    KPS = function(p53) -- Line: 403, Name: KPS
        -- upvalues: u1 (ref), Debris (copy), RunService (copy), Kit (copy), workspace_CurrentCamera (copy), Virablades (copy), VFXService (copy), SFXService (copy), WorkspaceVFX (copy), Vermillion (copy), LocalSettings (copy), TweenService (copy)
        local U = p53.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local HumanoidRootPart = U:FindFirstChild("HumanoidRootPart");

        if not (HumanoidRootPart and HumanoidRootPart.Parent) then
            return;
        end;

        local v54;

        if U == u1 then
            v54 = U:FindFirstChild("_CameraAim");
        else
            v54 = false;
        end;

        if v54 and p53.T then
            v54:Destroy();
        elseif v54 then
            v54:SetAttribute("Lock", true);
        end;

        if U == u1 and not p53.T then
            local KernelPanicHover = HumanoidRootPart:FindFirstChild("KernelPanicHover");

            if KernelPanicHover then
                KernelPanicHover:Destroy();
            end;

            local BodyVelocity = Instance.new("BodyVelocity");

            if KernelPanicHover then
                BodyVelocity.MaxForce = Vector3.new(170000, 170000, 170000);
            else
                BodyVelocity.MaxForce = Vector3.new(170000, 0, 170000);
            end;

            BodyVelocity.Velocity = p53.C.LookVector * -120 + Vector3.new(0, 10, 0);
            BodyVelocity.Parent = HumanoidRootPart;
            Debris.AddItem(BodyVelocity, KernelPanicHover and 0.15 or 0.08);

            if not KernelPanicHover then
                local function IsMover(p55) -- Line: 433
                    -- upvalues: BodyVelocity (copy)
                    local v56;

                    if p55 == BodyVelocity then
                        v56 = false;
                    else
                        v56 = p55:IsA("BodyMover") or p55:IsA("Constraint");
                    end;

                    return v56;
                end;

                local v57 = false;

                for _, child in HumanoidRootPart:GetChildren() do
                    local v58;

                    if child == BodyVelocity then
                        v58 = false;
                    else
                        v58 = child:IsA("BodyMover") or child:IsA("Constraint");
                    end;

                    if v58 then
                        v57 = true;
                        break;
                    end;
                end;

                if not v57 then
                    local v59 = u1:FindFirstChildOfClass("Humanoid");
                    local u60 = false;
                    local u61 = nil;
                    local u62 = nil;
                    local u63 = nil;
                    local u64 = nil;

                    local function Stop() -- Line: 447
                        -- upvalues: u60 (ref), u61 (ref), u62 (ref), u63 (ref), u64 (ref)
                        if u60 then
                            return;
                        end;

                        u60 = true;
                        u61:Disconnect();
                        u62:Disconnect();
                        u63:Disconnect();

                        if u64 then
                            u64:Disconnect();
                        end;
                    end;

                    local function CapRise(p65) -- Line: 456
                        -- upvalues: HumanoidRootPart (copy)
                        local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity;

                        if p65 < AssemblyLinearVelocity.Y then
                            HumanoidRootPart.AssemblyLinearVelocity = vector.create(AssemblyLinearVelocity.X, p65, AssemblyLinearVelocity.Z);
                        end;
                    end;

                    u61 = RunService.PostSimulation:Connect(function() -- Line: 463
                        -- upvalues: HumanoidRootPart (copy)
                        local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity;

                        if AssemblyLinearVelocity.Y > 30 then
                            HumanoidRootPart.AssemblyLinearVelocity = vector.create(AssemblyLinearVelocity.X, 30, AssemblyLinearVelocity.Z);
                        end;
                    end);
                    u62 = HumanoidRootPart.ChildAdded:Connect(function(p66) -- Line: 466
                        -- upvalues: BodyVelocity (copy), u60 (ref), u61 (ref), u62 (ref), u63 (ref), u64 (ref)
                        local v67;

                        if p66 == BodyVelocity then
                            v67 = false;
                        else
                            v67 = p66:IsA("BodyMover") or p66:IsA("Constraint");
                        end;

                        if v67 then
                            if u60 then
                                return;
                            end;

                            u60 = true;
                            u61:Disconnect();
                            u62:Disconnect();
                            u63:Disconnect();

                            if u64 then
                                u64:Disconnect();
                            end;
                        end;
                    end);
                    u63 = BodyVelocity.AncestryChanged:Connect(function() -- Line: 469
                        -- upvalues: BodyVelocity (copy), HumanoidRootPart (copy), u60 (ref), u61 (ref), u62 (ref), u63 (ref), u64 (ref)
                        if BodyVelocity.Parent == HumanoidRootPart and HumanoidRootPart:IsDescendantOf(workspace) then
                            return;
                        end;

                        if HumanoidRootPart:IsDescendantOf(workspace) then
                            local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity;

                            if AssemblyLinearVelocity.Y > 0 then
                                HumanoidRootPart.AssemblyLinearVelocity = vector.create(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z);
                            end;
                        end;

                        if u60 then
                            return;
                        end;

                        u60 = true;
                        u61:Disconnect();
                        u62:Disconnect();
                        u63:Disconnect();

                        if u64 then
                            u64:Disconnect();
                        end;
                    end);

                    if v59 then
                        u64 = v59.StateChanged:Connect(function(p68, p69) -- Line: 475
                            -- upvalues: u60 (ref), u61 (ref), u62 (ref), u63 (ref), u64 (ref)
                            if p69 == Enum.HumanoidStateType.Jumping then
                                if u60 then
                                    return;
                                end;

                                u60 = true;
                                u61:Disconnect();
                                u62:Disconnect();
                                u63:Disconnect();

                                if u64 then
                                    u64:Disconnect();
                                end;
                            end;
                        end);
                    end;
                end;
            end;
        end;

        local v70 = Kit;
        local LookVector = p53.C.LookVector;
        local L = p53.L;
        local V = p53.V;
        local T = p53.T;
        local v71 = T and T.Parent and T:FindFirstChild("HumanoidRootPart");
        local u72;

        if v71 then
            u72 = T:FindFirstChild("Torso") or v71;
        else
            u72 = v71;
        end;

        local math_max_ret = math.max(1 - (HumanoidRootPart.Position - workspace_CurrentCamera.Focus.Position).Magnitude / 120, 0);
        local Position = p53.C.Position;
        local KPOrb = U:FindFirstChild("KPOrb");

        if KPOrb then
            KPOrb = KPOrb:FindFirstChild("Core");
        end;

        local v73 = Virablades.Get(U);
        local u74 = v73[1] and v73[1]:FindFirstChild("Blade1");
        local u75 = v73[2] and v73[2]:FindFirstChild("Blade1");

        if u74 and u75 then
            Position = (u74.Position + u75.Position) / 2;
        elseif KPOrb and KPOrb.Value then
            Position = KPOrb.Value.TransformedWorldCFrame.Position;
        end;

        VFXService.DestroyBind(U, { "KPOrb", "KPLaser" }, true);

        if U == u1 then
            SFXService.PlaySound("KernelPanicShoot");

            if not T then
                SFXService.PlaySound("KernelPanicBladePullout");
            end;
        else
            SFXService.PlaySoundInInstance(HumanoidRootPart, "KernelPanicShoot");

            if not T then
                SFXService.PlaySoundInInstance(HumanoidRootPart, "KernelPanicBladePullout");
            end;
        end;

        local Normal = v70.Normal;
        local v76;

        if v71 then
            local v77 = (v71.Position - Position):Dot(LookVector);
            local math_min_ret = math.min(v77, L);
            v76 = math.max(math_min_ret, 0.001);
        else
            v76 = L;
        end;

        local v78 = CFrame.lookAlong(Position, LookVector) * CFrame.Angles(0, -1.5707963267948966, 0);
        local v79 = Normal.Longshoot:Clone();
        v79.Size = vector.create(v76, 1, 1);
        v79.CFrame = v78 * CFrame.new(-v76 / 2, 0, 0);
        v79.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v79);
        Debris.AddItem(v79, 2.2);

        for _, child in Normal.LongshootMesh:GetChildren() do
            local v80 = child:Clone();
            local Attribute = v80:GetAttribute("Reach");
            local v81;

            if Attribute then
                v81 = math.min(v76 / Attribute, 1);
            else
                v81 = v76 / 200.5364;
            end;

            for _, v in { "Start", "End" } do
                local v82 = v80[v];
                v82.CFrame = v82.CFrame.Rotation + v82.Position * vector.create(v81, 1, 1);

                if v80:GetAttribute("Stretch") then
                    local v83 = v82:FindFirstChildOfClass("SpecialMesh");

                    if v83 then
                        v83.Scale = v83.Scale * vector.create(1, v81, 1);
                    else
                        v82.Size = v82.Size * vector.create(1, v81, 1);
                    end;
                end;
            end;

            v80:SetAttribute("Offset", v80.Start.Position);
            Vermillion.Meshes.NewEmitter(v80):Emit(v78);
            v80:Destroy();
        end;

        if not v71 then
            local u84 = v70.Shot:Clone();
            u84.Size = Vector3.new(1, 1, 0.001);
            u84.CFrame = CFrame.lookAlong(Position, LookVector);
            u84.Parent = WorkspaceVFX;
            local Random_new_ret = Random.new();
            local os_clock_ret = os.clock();
            local u85 = 1;
            local u86 = Position;
            local u87 = Position + LookVector * v76;
            Vermillion.Time.Schedule(function() -- Line: 559
                -- upvalues: os_clock_ret (copy), u84 (copy), u74 (copy), u75 (copy), u86 (ref), u85 (ref), Random_new_ret (copy), u87 (copy)
                local os_clock_ret2 = os.clock();
                local v88 = os_clock_ret2 - os_clock_ret - 0.25;

                if v88 >= 0.4 then
                    u84:Destroy();

                    return false;
                end;

                if u74 and (u75 and (u74.Parent and u75.Parent)) then
                    u86 = (u74.Position + u75.Position) / 2;
                end;

                u85 = -u85;
                local v89 = 3.141592653589793 * math.clamp(v88 / 0.4, 0, 1);
                local v90 = (math.cos(v89) + 1) / 2 * (1 + u85 * 0.2 * Random_new_ret:NextNumber(0.5, 1));
                local math_min_ret = math.min((os_clock_ret2 - os_clock_ret) * 2500, (u87 - u86).Magnitude);
                local math_max_ret2 = math.max(math_min_ret, 0.001);
                u84.Size = vector.create(v90, v90, math_max_ret2);
                u84.CFrame = CFrame.lookAlong(u86, (u87 - u86).Unit) * CFrame.new(0, 0, -math_max_ret2 / 2);

                return nil;
            end);
        end;

        if v71 then
            local u91 = v70.Shot:Clone();
            u91.Size = Vector3.new(1, 1, 0.001);
            u91.CFrame = CFrame.lookAlong(Position, LookVector);
            u91.Parent = WorkspaceVFX;
            local u92 = VFXService.CreateBind(U, "KPLaser", function() -- Line: 592
                -- upvalues: u91 (copy)
                u91:Destroy();
            end);

            if not u92 then
                u91:Destroy();

                return;
            end;

            Debris.AddItem(u92, 10);
            local Random_new_ret = Random.new();
            local os_clock_ret = os.clock();
            local u93 = LookVector;
            local u94 = L;
            local u95 = 1;
            local u96 = Position - HumanoidRootPart.Position;
            local u97 = Position + LookVector * L;
            Vermillion.Time.Schedule(function() -- Line: 607
                -- upvalues: u92 (copy), u74 (copy), u75 (copy), Position (ref), HumanoidRootPart (copy), u96 (copy), u72 (copy), os_clock_ret (copy), u97 (ref), u93 (ref), u94 (ref), u95 (ref), Random_new_ret (copy), u91 (copy)
                if u92.Parent == nil then
                    return false;
                end;

                local os_clock_ret2 = os.clock();
                local Attribute = u92:GetAttribute("Until");
                local v98 = not Attribute and 0 or os_clock_ret2 - Attribute - 0.5;

                if v98 >= 0.4 then
                    u92:Destroy();

                    return false;
                end;

                if u74 and (u75 and (u74.Parent and u75.Parent)) then
                    Position = (u74.Position + u75.Position) / 2;
                elseif HumanoidRootPart.Parent then
                    Position = HumanoidRootPart.Position + u96;
                end;

                if u72.Parent and (Attribute == nil or os_clock_ret2 < Attribute) and os_clock_ret2 - os_clock_ret >= 0.25 then
                    u97 = u72.Position;
                end;

                u93 = (u97 - Position).Unit;
                u94 = math.max((u97 - Position).Magnitude, 0.001);
                u95 = -u95;
                local v99 = 3.141592653589793 * math.clamp(v98 / 0.4, 0, 1);
                local v100 = (math.cos(v99) + 1) / 2 * (1 + u95 * 0.2 * Random_new_ret:NextNumber(0.5, 1));
                local math_min_ret = math.min((os_clock_ret2 - os_clock_ret) * 2500, u94);
                local math_max_ret2 = math.max(math_min_ret, 0.001);
                u91.Size = vector.create(v100, v100, math_max_ret2);
                u91.CFrame = CFrame.lookAlong(Position, u93) * CFrame.new(0, 0, -math_max_ret2 / 2);

                return nil;
            end);
        end;

        local CFrame_lookAlong_ret = CFrame.lookAlong(HumanoidRootPart.Position, LookVector);
        local v101 = Normal.Shootit:Clone();
        v101:PivotTo(CFrame_lookAlong_ret);
        v101.Parent = WorkspaceVFX;
        local v102 = VFXService.FindGroundPosition(HumanoidRootPart.Position, 4.5);
        local EmitParticlesInInstance = VFXService.EmitParticlesInInstance;
        local v103;

        if v102 ~= nil then
            v103 = VFXService.GetGroundColor(HumanoidRootPart.Position);
        else
            v103 = nil;
        end;

        EmitParticlesInInstance(v101, v103);
        Vermillion.Meshes.GroupEmit(Normal.ShootitMesh:GetChildren(), CFrame_lookAlong_ret);

        for _, v in v101:QueryDescendants("Beam") do
            Vermillion.Beams.Tween(v, v.Name == "Beam" and {
                TextureSpeed = 1,
                TextureLength = 87,
                Transparency = 1
            } or {
                TextureSpeed = 1,
                Transparency = 1
            }, {
                Duration = 0.6,
                Style = "Linear"
            });
        end;

        Debris.AddItem(v101, 3);

        if v102 then
            local CFrame_new_ret = CFrame.new(v102.Position);

            if V then
                VFXService.Crater.Presets.SpiralImpact({
                    Amount = 3,
                    Radius = 2.1,
                    SizeMultiplier = 0.8,
                    Origin = CFrame_new_ret,
                    Linger = NumberRange.new(4, 6)
                });
                VFXService.Crater.Presets.SpiralImpact({
                    Amount = 7,
                    Radius = 10.5,
                    RadiusStep = 0.5,
                    SizeMultiplier = 1,
                    Origin = CFrame_new_ret,
                    Linger = NumberRange.new(4, 6)
                });
                VFXService.Crater.Presets.SpiralImpact({
                    Amount = 7,
                    Radius = 18.8,
                    RadiusStep = 0.5,
                    SizeMultiplier = 1.65,
                    Origin = CFrame_new_ret,
                    Linger = NumberRange.new(4, 6)
                });
                VFXService.Crater.FlyingRocksPhysics({
                    Amount = 11,
                    SpeedMultiplierY = 2,
                    SpeedMultiplierX = 1.5,
                    SizeMultiplier = 1.25,
                    Origin = CFrame_new_ret.Position
                });
            else
                VFXService.Crater.Presets.SpiralImpact({
                    Amount = 4,
                    Radius = 2.1,
                    Direction = Vector3.new(0, -10, 0),
                    Origin = CFrame_new_ret,
                    Linger = NumberRange.new(4, 6)
                });
                VFXService.Crater.Presets.SpiralImpact({
                    Amount = 9,
                    Radius = 10.5,
                    RadiusStep = 0.5,
                    Direction = Vector3.new(0, -10, 0),
                    SizeMultiplier = 1.2,
                    Origin = CFrame_new_ret,
                    Linger = NumberRange.new(4, 6)
                });
                VFXService.Crater.FlyingRocksPhysics({
                    Amount = 14,
                    Direction = Vector3.new(0, -10, 0),
                    SpeedMultiplierY = 1.3,
                    SpeedMultiplierX = 0.8,
                    Origin = CFrame_new_ret.Position
                });
            end;
        end;

        if p53.N then
            local v104 = p53.C.Position + LookVector * L + p53.N;
            local v105 = p53.N.Y < 0.7;
            local v106 = CFrame.new(v104, v104 + p53.N) * CFrame.Angles(-1.5707963267948966, 0, 0);
            local v107 = Kit.Core.Big:Clone();
            v107:PivotTo(v106);
            v107.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v107, VFXService.GetGroundColor(v104));
            Debris.AddItem(v107, 4);
            VFXService.Crater.Presets.SpiralImpact({
                Amount = 3,
                Radius = 2.1,
                SizeMultiplier = 0.8,
                Origin = v106,
                Direction = p53.N * -10,
                Linger = NumberRange.new(4, 6)
            });
            VFXService.Crater.Presets.SpiralImpact({
                Amount = 7,
                Radius = 10.5,
                RadiusStep = 0.5,
                SizeMultiplier = 1,
                Origin = v106,
                Direction = p53.N * -10,
                Linger = NumberRange.new(4, 6)
            });
            VFXService.Crater.Presets.SpiralImpact({
                Amount = 7,
                Radius = 18.8,
                RadiusStep = 0.5,
                SizeMultiplier = 1.65,
                Origin = v106,
                Direction = p53.N * -10,
                Linger = NumberRange.new(4, 6)
            });
            local FlyingRocksPhysics = VFXService.Crater.FlyingRocksPhysics;
            local v108 = {
                Amount = 11,
                SpeedMultiplierY = 2,
                SpeedMultiplierX = 1.5,
                SizeMultiplier = 1.25,
                Origin = v104,
                Direction = p53.N * -10
            };
            local v109;

            if v105 then
                v109 = p53.N * 20;
            else
                v109 = nil;
            end;

            v108.Velocity = v109;
            v108.SpreadAngle = v105 and 120 or nil;
            FlyingRocksPhysics(v108);
        end;

        if math_max_ret > 0 and not workspace_CurrentCamera:GetAttribute("InCutscene") then
            VFXService.ShakeCamera(0, 1, math_max_ret * 18, 0.75, 0.75, 0.75);

            if (U == u1 or T == u1) and LocalSettings.PhotosensitiveMode == false then
                local Flash = Vermillion.Lighting.Flash;
                local v110 = {
                    InDuration = 0,
                    OutDuration = V and 1 or 0.7
                };
                local v111;

                if V then
                    v111 = Color3.fromRGB(255, 190, 190);
                else
                    v111 = Color3.fromRGB(255, 215, 215);
                end;

                v110.Color = v111;
                v110.Brightness = V and 0.25 or 0.12;
                v110.Saturation = V and -0.4 or -0.25;
                v110.Contrast = V and 0.55 or 0.35;
                Flash(v110);
                local BloomEffect = Instance.new("BloomEffect");
                BloomEffect.Intensity = 0;
                BloomEffect.Size = V and 50 or 40;
                BloomEffect.Threshold = V and 0.7 or 0.85;
                BloomEffect.Parent = workspace_CurrentCamera;
                TweenService:Create(BloomEffect, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Intensity = V and 1.6 or 1
                }):Play();
                task.delay(0.03, function() -- Line: 784
                    -- upvalues: TweenService (ref), BloomEffect (copy), V (copy)
                    TweenService:Create(BloomEffect, TweenInfo.new(V and 1.1 or 0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Intensity = 0
                    }):Play();
                end);
                Debris.AddItem(BloomEffect, 1.3);
            end;
        end;

        if v71 then
            if math_max_ret > 0 and not workspace_CurrentCamera:GetAttribute("InCutscene") then
                VFXService.ShakeCamera(0, 1.2, math_max_ret * 20, 0.85, 0.85, 0.85);
            end;

            local v112 = v70.Pull.Pull.Hit:Clone();
            v112:PivotTo(CFrame.lookAlong(Position + LookVector * (v71.Position - Position):Dot(LookVector), LookVector));
            v112.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v112, VFXService.GetGroundColor(v71.Position));
            Debris.AddItem(v112, 4);
        end;

        task.delay(0.9, function() -- Line: 802
            -- upvalues: U (copy), Virablades (ref)
            if U.Parent == nil or U:FindFirstChild("KPPin") then
                return;
            end;

            for _, v in Virablades.Get(U) do
                if v.Parent then
                    Virablades.Show(v);
                end;
            end;
        end);
    end,

    KPP = function(u113) -- Line: 813, Name: KPP
        -- upvalues: Kit (copy), WorkspaceVFX (copy), u1 (ref), SFXService (copy), TweenService (copy), RunService (copy), Vermillion (copy), Debris (copy), VFXService (copy)
        local U = u113.U;
        local T = u113.T;

        if U == nil or (U.Parent == nil or (T == nil or T.Parent == nil)) then
            return;
        end;

        local HumanoidRootPart = U:FindFirstChild("HumanoidRootPart");
        local HumanoidRootPart2 = T:FindFirstChild("HumanoidRootPart");

        if not (HumanoidRootPart and HumanoidRootPart2) then
            return;
        end;

        local KPLaser = U:FindFirstChild("KPLaser");

        if KPLaser then
            KPLaser:SetAttribute("Until", os.clock() + u113.D);
        end;

        local Pull = Kit.Pull.Pull;
        local u114 = Pull:GetPivot():ToObjectSpace(Pull.Pull.CFrame);
        local u115 = T:FindFirstChild("Torso") or HumanoidRootPart2;
        local u116 = Pull.Pull:Clone();
        u116.CFrame = CFrame.lookAlong(u115.Position, u115.Position - HumanoidRootPart.Position) * u114;
        u116.Parent = WorkspaceVFX;
        local u117;

        if U == u1 or T == u1 then
            u117 = SFXService.PlaySound("KernelPanicPullLoop");
        else
            u117 = SFXService.PlaySoundInInstance(HumanoidRootPart2, "KernelPanicPullLoop");
        end;

        u117.Looped = true;
        local Volume = u117.Volume;
        u117.Volume = 0;
        TweenService:Create(u117, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
            Volume = Volume
        }):Play();
        local u118;

        if U == u1 then
            u118 = SFXService.PlaySound("KernelPanicPullLoopL2");
        else
            u118 = nil;
        end;

        if u118 then
            u118.Looped = true;
        end;

        local u119 = "KPReel" .. os.clock();
        local CFrame2 = HumanoidRootPart2.CFrame;
        local os_clock_ret = os.clock();
        RunService:BindToRenderStep(u119, Enum.RenderPriority.Camera.Value - 1, function() -- Line: 849
            -- upvalues: os_clock_ret (copy), u113 (copy), HumanoidRootPart2 (copy), HumanoidRootPart (copy), T (copy), RunService (ref), u119 (copy), CFrame2 (copy)
            local v120 = (os.clock() - os_clock_ret) / u113.D;

            if v120 >= 1 or not (HumanoidRootPart2.Parent and (HumanoidRootPart.Parent and (T:FindFirstChild("RootAnchor") and not T:FindFirstChild("KPVictimPin")))) then
                RunService:UnbindFromRenderStep(u119);

                return;
            end;

            HumanoidRootPart2.CFrame = CFrame2:Lerp(HumanoidRootPart.CFrame * u113.O, v120 * v120);
        end);
        local Position = HumanoidRootPart2.Position;
        local u121 = 0;
        local u122 = false;
        Vermillion.Time.Schedule(function(p123, p124) -- Line: 862
            -- upvalues: HumanoidRootPart2 (copy), HumanoidRootPart (copy), KPLaser (copy), u113 (copy), u122 (ref), u117 (copy), TweenService (ref), Debris (ref), u118 (copy), u116 (copy), u115 (copy), u114 (copy), u121 (ref), Position (ref), VFXService (ref)
            local v125;

            if HumanoidRootPart2.Parent == nil or HumanoidRootPart.Parent == nil then
                v125 = true;
            elseif KPLaser then
                v125 = KPLaser.Parent == nil and true or os.clock() >= (KPLaser:GetAttribute("Until") or 0) + 0.5;
            else
                v125 = u113.D <= p124;
            end;

            if not (u122 or not v125 and u113.D > p124) then
                u122 = true;

                if u117.Parent then
                    TweenService:Create(u117, TweenInfo.new(0.5, 1, 1), {
                        Volume = 0
                    }):Play();
                    Debris.AddItem(u117, 0.5);
                end;

                if u118 and u118.Parent then
                    TweenService:Create(u118, TweenInfo.new(0.5, 1, 1), {
                        Volume = 0
                    }):Play();
                    Debris.AddItem(u118, 0.5);
                end;
            end;

            if v125 then
                for _, v in u116:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;

                Debris.AddItem(u116, 2);

                return false;
            end;

            local Position2 = HumanoidRootPart2.Position;
            local Position3 = u115.Position;
            u116.CFrame = CFrame.lookAlong(Position3, Position3 - HumanoidRootPart.Position) * u114;
            u121 = math.min(u121 + (Position2 - Position).Magnitude, 2.1);
            Position = Position2;

            while u121 >= 0.7 do
                u121 = u121 - 0.7;
                VFXService.Crater.Trail({
                    SizeMultiplier = 0.25,
                    Origin = HumanoidRootPart2.CFrame,
                    XOffsetRange = NumberRange.new(-1.5, 1.5),
                    ZOffsetRange = NumberRange.new(-0.5, 0.5),
                    LingerTime = NumberRange.new(3, 5)
                });
            end;

            return nil;
        end);
    end,

    KPC = function(u126) -- Line: 909, Name: KPC
        -- upvalues: Virablades (copy), VFXService (copy), Animations (copy), u1 (ref), SFXService (copy), RunService (copy), TweenService (copy), Debris (copy), ActiveLaunchSims (copy), LocalSettings (copy), Kit (copy), WorkspaceVFX (copy), Vermillion (copy), Lightning (copy), workspace_CurrentCamera (copy), Hooks (copy), PlayerGui (copy), u3 (ref), u2 (ref), Custom (copy)
        local U = u126.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        for _, v in Virablades.Get(U) do
            if v.Parent then
                v.Blade1.Transparency = 1;
                v.Blade2.Transparency = 1;
            end;
        end;

        local HumanoidRootPart = U:FindFirstChild("HumanoidRootPart");
        local u127;

        if HumanoidRootPart then
            u127 = HumanoidRootPart:FindFirstChild("RootJoint");
        else
            u127 = HumanoidRootPart;
        end;

        if not u127 then
            return;
        end;

        VFXService.DestroyBind(U, "KPPin", true);
        local KPLaser = U:FindFirstChild("KPLaser");

        if KPLaser then
            KPLaser:SetAttribute("Until", os.clock() + 2.2666666666666666);
        end;

        local T = u126.T;
        local B = u126.B;
        local u128 = B * u126.O;
        local C0 = u127.C0;
        local u129 = C0:Inverse() * u126.E * C0;
        local u130 = 0;
        local u131 = 0;
        local u132 = nil;
        local u133 = nil;
        local u134 = "KPPin" .. os.clock();

        local function Sort(p135: userdata) -- Line: 944
            -- upvalues: Animations (ref), u132 (ref), u133 (ref)
            local v136 = p135.Animation and (p135.Animation.AnimationId or "") or "";

            if string.find(v136, tostring(Animations.KernelPanicCutsceneUser), 1, true) then
                u132 = p135;

                return;
            end;

            if string.find(v136, tostring(Animations.KernelPanicCutsceneUserEnd), 1, true) then
                u133 = p135;
            end;
        end;

        local u137 = U.Humanoid.Animator.AnimationPlayed:Connect(Sort);

        for _, v in U.Humanoid.Animator:GetPlayingAnimationTracks() do
            Sort(v);
        end;

        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. Animations.KernelPanicCutsceneUserEnd;
        local u138 = U.Humanoid.Animator:LoadAnimation(Animation);
        local os_clock_ret = os.clock();
        local u139;

        if U == u1 or T == u1 then
            u139 = SFXService.PlaySound("KernelPanicCutscene");
        else
            u139 = SFXService.PlaySoundInInstance(HumanoidRootPart, "KernelPanicCutscene");
        end;

        local u140 = VFXService.CreateBind(U, "KPPin", function() -- Line: 965
            -- upvalues: RunService (ref), u134 (copy), u137 (copy), u138 (copy), u127 (copy), C0 (copy), u139 (copy), os_clock_ret (copy), TweenService (ref), Debris (ref)
            RunService:UnbindFromRenderStep(u134);
            u137:Disconnect();
            u138:Destroy();
            u127.C0 = C0;

            if u139 and (u139.Parent and os.clock() - os_clock_ret < 11.5) then
                TweenService:Create(u139, TweenInfo.new(0.2, 1, 1), {
                    Volume = 0
                }):Play();
                Debris.AddItem(u139, 0.2);
            end;
        end);
        RunService:BindToRenderStep(u134, Enum.RenderPriority.Character.Value + 2, function() -- Line: 976
            -- upvalues: u133 (ref), u132 (ref), u131 (ref), u130 (ref), u127 (copy), HumanoidRootPart (copy), B (copy), C0 (copy), u129 (copy)
            local v141 = not u133 and 0 or u133.WeightCurrent;
            local v142 = not u132 and 0 or u132.WeightCurrent;
            local v143 = u132 and not u132.IsPlaying and u131 <= v142;
            u131 = v142;
            local v144 = v143 and 0 or v142;

            if v141 + v144 > 0.001 then
                u130 = v141 / (v141 + v144);
            end;

            u127.C0 = HumanoidRootPart.CFrame:Inverse() * B * C0 * CFrame.identity:Lerp(u129, u130);
        end);
        local u145 = T and T.Parent and T:FindFirstChild("HumanoidRootPart");
        local u146;

        if u145 then
            u146 = u145:FindFirstChild("RootJoint");
        else
            u146 = u145;
        end;

        if u146 then
            VFXService.DestroyBind(T, "KPVictimPin", true);
            local C02 = u146.C0;
            local u147 = "KPVictimPin" .. os.clock();
            local u148 = nil;
            local u149 = nil;
            local u150 = nil;
            local u151 = VFXService.CreateBind(T, "KPVictimPin", function() -- Line: 1001
                -- upvalues: RunService (ref), u147 (copy), u146 (copy), C02 (copy)
                RunService:UnbindFromRenderStep(u147);
                u146.C0 = C02;
            end);
            RunService:BindToRenderStep(u147, Enum.RenderPriority.Character.Value + 2, function() -- Line: 1006
                -- upvalues: u148 (ref), u151 (ref), u128 (copy), C02 (copy), u146 (copy), u149 (ref), u145 (copy), u150 (ref), ActiveLaunchSims (ref), T (copy)
                if not u148 and (u151:GetAttribute("Release") or u151:GetAttribute("Ended")) then
                    u148 = u128 * C02 * u146.Transform * u146.C1:Inverse();
                    u149 = os.clock();
                end;

                if not u148 then
                    u146.C0 = u145.CFrame:Inverse() * u128 * C02;

                    return;
                end;

                if not u150 and ActiveLaunchSims[T] then
                    u150 = os.clock();
                end;

                if not u150 then
                    local v152 = u151:GetAttribute("Release") and not u151:GetAttribute("Ended") and os.clock() - u149 < 0.6;

                    if (u146.Transform.Position.Magnitude >= 0.02 or v152) and (u146.Enabled and os.clock() - u149 <= 1.5) then
                        u146.C0 = u145.CFrame:Inverse() * u148 * u146.C1 * u146.Transform:Inverse();

                        return;
                    end;

                    u151:Destroy();

                    return;
                end;

                local v153 = (os.clock() - u150) / 0.15;
                local math_min_ret = math.min(v153, 1);

                if math_min_ret >= 1 or not u146.Enabled then
                    u151:Destroy();

                    return;
                end;

                local v154;

                if u146.Transform.Position.Magnitude < 3 then
                    v154 = u146.Transform;
                else
                    v154 = CFrame.identity;
                end;

                local v155 = u145.CFrame * C02 * v154 * u146.C1:Inverse();
                u146.C0 = u145.CFrame:Inverse() * u148:Lerp(v155, 1 - (1 - math_min_ret) * (1 - math_min_ret)) * u146.C1 * u146.Transform:Inverse();
            end);
            Debris.AddItem(u151, 15);
        end;

        local u156 = U == u1 and true or T == u1;
        local u157;

        if u156 then
            u157 = LocalSettings.PhotosensitiveMode == false;
        else
            u157 = u156;
        end;

        local Cutscene = Kit.Cutscene;
        local Torso = U:FindFirstChild("Torso");
        local u158 = U:FindFirstChild("Right Arm");
        local u159;

        if T then
            u159 = T:FindFirstChild("Torso");
        end;

        local u160;

        if T then
            u160 = T:FindFirstChild("Head");
        else
            u160 = T;
        end;

        if u140 and (Torso and (u158 and (u159 and u160))) then
            local Color3_fromRGB_ret = Color3.fromRGB(255, 0, 0);
            local GroundColor = VFXService.GetGroundColor(B.Position);
            local os_clock_ret2 = os.clock();
            local u161 = 0;
            local Position = u159.Position;
            local u162 = 0;
            local u163 = 0;
            local u164 = {};
            local u165 = {};
            local u166 = {};
            local u167 = nil;
            local u168 = nil;
            local u169 = nil;
            local u170 = nil;
            local u171 = nil;
            local u172 = nil;
            local u173 = nil;
            local u188 = {
                ["0"] = function() -- Line: 1071
                    -- upvalues: Cutscene (copy), B (copy), WorkspaceVFX (ref), VFXService (ref), GroundColor (copy), Debris (ref), u165 (copy)
                    local v174 = Cutscene.Beginning:Clone();
                    v174:PivotTo(B);
                    v174.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v174, GroundColor);
                    Debris.AddItem(v174, 4);
                    table.insert(u165, v174);
                end,

                ["54"] = function() -- Line: 1080
                    -- upvalues: Cutscene (copy), B (copy), WorkspaceVFX (ref), VFXService (ref), GroundColor (copy), Debris (ref), u165 (copy), u169 (ref), u159 (copy), u160 (copy), u164 (copy), Vermillion (ref), u166 (copy)
                    local v175 = Cutscene.Eye:Clone();
                    v175:PivotTo(B);
                    v175.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v175, GroundColor);
                    Debris.AddItem(v175, 3.6);
                    table.insert(u165, v175);
                    u169 = v175.MoreVFX.Rasclat.Great;
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = u159;
                    Weld.Part1 = v175.MoreVFX.Sigmastuff;
                    Weld.C0 = CFrame.new(
                        -0.1128,
                        0.4709,
                        -0.3955,
                        -0.9848,
                        -0.1337,
                        -0.1106,
                        -0.0947,
                        0.9482,
                        -0.3033,
                        0.1454,
                        -0.2882,
                        -0.9465
                    );
                    Weld.Parent = v175.MoreVFX.Sigmastuff;
                    v175.MoreVFX.Sigmastuff.CFrame = u159.CFrame * CFrame.new(
                        -0.1128,
                        0.4709,
                        -0.3955,
                        -0.9848,
                        -0.1337,
                        -0.1106,
                        -0.0947,
                        0.9482,
                        -0.3033,
                        0.1454,
                        -0.2882,
                        -0.9465
                    );
                    v175.MoreVFX.Sigmastuff.Anchored = false;
                    local Weld2 = Instance.new("Weld");
                    Weld2.Part0 = u160;
                    Weld2.Part1 = v175.aaaaaamyHead;
                    Weld2.C0 = CFrame.new(0, 0, -0.0644);
                    Weld2.Parent = v175.aaaaaamyHead;
                    v175.aaaaaamyHead.CFrame = u160.CFrame * CFrame.new(0, 0, -0.0644);
                    v175.aaaaaamyHead.Anchored = false;

                    for _, descendant in v175:GetDescendants() do
                        if descendant.Name == "Lightning" and descendant:IsA("Attachment") then
                            table.insert(u164, descendant);
                        end;
                    end;

                    for _, child in Vermillion.Meshes.GroupEmit(Cutscene.EyeMesh:GetChildren(), B) do
                        table.insert(u166, child);
                    end;

                    local v176 = Cutscene.Thisiswhywevfx:Clone();
                    v176:PivotTo(B);
                    v176.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v176, GroundColor);
                    Debris.AddItem(v176, 2);
                    table.insert(u165, v176);
                end,

                ["190"] = function() -- Line: 1123
                    -- upvalues: Virablades (ref), U (copy)
                    for _, v in Virablades.Get(U) do
                        if v.Parent then
                            Virablades.Show(v);
                        end;
                    end;
                end,

                ["194"] = function() -- Line: 1131
                    -- upvalues: Cutscene (copy), B (copy), WorkspaceVFX (ref), VFXService (ref), GroundColor (copy), Debris (ref), u165 (copy)
                    local v177 = Cutscene.Scene2.Thisiswhywevfx:Clone();
                    v177:PivotTo(B);
                    v177.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v177, GroundColor);
                    Debris.AddItem(v177, 1.4);
                    table.insert(u165, v177);
                end,

                ["222"] = function() -- Line: 1140
                    -- upvalues: Vermillion (ref), Cutscene (copy), B (copy), u166 (copy)
                    for _, child in Vermillion.Meshes.GroupEmit(Cutscene.Scene2.SwooshMesh:GetChildren(), B) do
                        table.insert(u166, child);
                    end;
                end,

                ["251"] = function() -- Line: 1146
                    -- upvalues: Cutscene (copy), B (copy), WorkspaceVFX (ref), VFXService (ref), GroundColor (copy), Debris (ref), u165 (copy), Vermillion (ref), u166 (copy)
                    local v178 = Cutscene.Scene2.Afterthrow:Clone();
                    v178:PivotTo(B);
                    v178.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v178, GroundColor);
                    Debris.AddItem(v178, 1.2);
                    table.insert(u165, v178);

                    for _, child in Vermillion.Meshes.GroupEmit(Cutscene.Scene2.AfterthrowMesh:GetChildren(), B) do
                        table.insert(u166, child);
                    end;
                end,

                ["293"] = function() -- Line: 1159
                    -- upvalues: Cutscene (copy), B (copy), WorkspaceVFX (ref), VFXService (ref), GroundColor (copy), Debris (ref), u165 (copy), Torso (copy)
                    local v179 = Cutscene.Scene3.aura:Clone();
                    v179:PivotTo(B);
                    v179.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v179, GroundColor);
                    Debris.AddItem(v179, 2.4);
                    table.insert(u165, v179);
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = Torso;
                    Weld.Part1 = v179;
                    Weld.C0 = CFrame.new(0.0262, 1.397, -0.3722, -0.8884, 0.3471, -0.3005, -0.2435, 0.1986, 0.9494, 0.3892, 0.9166, -0.0919);
                    Weld.Parent = v179;
                    v179.CFrame = Torso.CFrame * CFrame.new(0.0262, 1.397, -0.3722, -0.8884, 0.3471, -0.3005, -0.2435, 0.1986, 0.9494, 0.3892, 0.9166, -0.0919);
                    v179.Anchored = false;
                end,

                ["340"] = function() -- Line: 1176
                    -- upvalues: Virablades (ref), U (copy)
                    for _, v in Virablades.Get(U) do
                        if v.Name ~= "Left" then
                            v.Blade1.Transparency = 1;
                            v.Blade2.Transparency = 1;
                        end;
                    end;
                end,

                ["348"] = function() -- Line: 1185
                    -- upvalues: Cutscene (copy), B (copy), WorkspaceVFX (ref), VFXService (ref), GroundColor (copy), Debris (ref), u165 (copy), u158 (copy)
                    local v180 = Cutscene.Scene3.Vacuumcleaner:Clone();
                    v180:PivotTo(B);
                    v180.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v180, GroundColor);
                    Debris.AddItem(v180, 1.9);
                    table.insert(u165, v180);
                    local v181 = Cutscene.Scene3.iwannabefree:Clone();
                    v181:PivotTo(B);
                    v181.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v181, GroundColor);
                    Debris.AddItem(v181, 1.4);
                    table.insert(u165, v181);
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = u158;
                    Weld.Part1 = v181;
                    Weld.C0 = CFrame.new(0.0434, -1.182, -0.0643);
                    Weld.Parent = v181;
                    v181.CFrame = u158.CFrame * CFrame.new(0.0434, -1.182, -0.0643);
                    v181.Anchored = false;
                end,

                ["471"] = function() -- Line: 1209
                    -- upvalues: u157 (copy), VFXService (ref)
                    if u157 then
                        VFXService.ScreenFlash(nil, 0, nil, 0.35);
                    end;
                end,

                ["399"] = function() -- Line: 1215
                    -- upvalues: Cutscene (copy), B (copy), WorkspaceVFX (ref), VFXService (ref), GroundColor (copy), Debris (ref), u165 (copy), u160 (copy), Vermillion (ref), u166 (copy)
                    local v182 = Cutscene.Scene3.HeadPunch:Clone();
                    v182:PivotTo(B);
                    v182.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v182, GroundColor);
                    Debris.AddItem(v182, 2.1);
                    table.insert(u165, v182);
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = u160;
                    Weld.Part1 = v182;
                    Weld.C0 = CFrame.new(-0.003, 0.1011, 0.0281, 0.9655, 0.0793, 0.248, 0.0921, -0.9949, -0.0406, 0.2436, 0.062, -0.9679);
                    Weld.Parent = v182;
                    v182.CFrame = u160.CFrame * CFrame.new(-0.003, 0.1011, 0.0281, 0.9655, 0.0793, 0.248, 0.0921, -0.9949, -0.0406, 0.2436, 0.062, -0.9679);
                    v182.Anchored = false;
                    local v183 = Cutscene.Scene3.HeadPunchImpact:Clone();
                    v183:PivotTo(B);
                    v183.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v183, GroundColor);
                    Debris.AddItem(v183, 3.7);
                    table.insert(u165, v183);

                    for _, child in Vermillion.Meshes.GroupEmit(Cutscene.Scene3.HeadPunchMesh:GetChildren(), B) do
                        table.insert(u166, child);
                    end;
                end,

                ["488"] = function() -- Line: 1243
                    -- upvalues: Cutscene (copy), B (copy), WorkspaceVFX (ref), VFXService (ref), GroundColor (copy), Debris (ref), u165 (copy), Vermillion (ref), u166 (copy)
                    local v184 = Cutscene.Scene4.Smoke:Clone();
                    v184:PivotTo(B);
                    v184.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v184, GroundColor);
                    Debris.AddItem(v184, 5);
                    table.insert(u165, v184);

                    for _, child in Vermillion.Meshes.GroupEmit(Cutscene.Scene4.SmokeMesh:GetChildren(), B) do
                        table.insert(u166, child);
                    end;
                end,

                ["553"] = function() -- Line: 1256
                    -- upvalues: Cutscene (copy), B (copy), WorkspaceVFX (ref), VFXService (ref), GroundColor (copy), Debris (ref), u165 (copy), Torso (copy), Vermillion (ref), u166 (copy)
                    local v185 = Cutscene.Scene4.aura:Clone();
                    v185:PivotTo(B);
                    v185.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v185, GroundColor);
                    Debris.AddItem(v185, 1.7);
                    table.insert(u165, v185);
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = Torso;
                    Weld.Part1 = v185;
                    Weld.C0 = CFrame.new(-0.3503, -0.1204, 0.3811, 0, 0, 1, 0, 1, 0, -1, 0, 0);
                    Weld.Parent = v185;
                    v185.CFrame = Torso.CFrame * CFrame.new(-0.3503, -0.1204, 0.3811, 0, 0, 1, 0, 1, 0, -1, 0, 0);
                    v185.Anchored = false;
                    local v186 = Cutscene.Scene4.Eye:Clone();
                    v186:PivotTo(B);
                    v186.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v186, GroundColor);
                    Debris.AddItem(v186, 2.4);
                    table.insert(u165, v186);

                    for _, child in Vermillion.Meshes.GroupEmit(Cutscene.Scene4.EyeMesh:GetChildren(), B) do
                        table.insert(u166, child);
                    end;
                end,

                ["605"] = function() -- Line: 1284
                    -- upvalues: Cutscene (copy), B (copy), WorkspaceVFX (ref), VFXService (ref), GroundColor (copy), Debris (ref), u165 (copy), u173 (ref), Vermillion (ref), u166 (copy), u156 (copy), u171 (ref), u172 (ref), Lightning (ref)
                    local v187 = Cutscene.Scene4.Beam:Clone();
                    v187:PivotTo(B);
                    v187.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v187, GroundColor);
                    Debris.AddItem(v187, 4.3);
                    table.insert(u165, v187);
                    u173 = v187.Balright.Attachment.BeamLight;

                    for _, child in Vermillion.Meshes.GroupEmit(Cutscene.Scene4.BeamMesh:GetChildren(), B) do
                        table.insert(u166, child);
                    end;

                    if u156 then
                        u171 = Cutscene.Scene4.EyeLaser:Clone();
                        u171:PivotTo(B);
                        u171.Parent = WorkspaceVFX;
                        VFXService.EmitParticlesInInstance(u171, GroundColor);
                        Debris.AddItem(u171, 1.7);
                        table.insert(u165, u171);
                        u172 = Vermillion.Meshes.GroupEmit(Cutscene.Scene4.EyeLaserMesh:GetChildren(), B);
                        Lightning(u171:FindFirstChild("Lightning", true).Parent.CFrame, "Laser");
                    end;
                end,

                ["646"] = function() -- Line: 1309
                    -- upvalues: T (copy)
                    for _, child in T:GetChildren() do
                        if child:IsA("Configuration") and child.Name == "KPVictimPin" then
                            child:SetAttribute("Release", true);
                        end;
                    end;
                end
            };
            local u189 = {};
            local u190 = nil;

            for i, _ in u188 do
                local v191 = tonumber(i);
                table.insert(u189, v191);
            end;

            table.sort(u189);

            local function RunEvents() -- Line: 1327
                -- upvalues: u189 (copy), u161 (ref), u188 (copy)
                for _, v in u189 do
                    if u161 < v then
                        break;
                    end;

                    local v192 = tostring(v);
                    local v193 = u188[v192];

                    if v193 ~= nil then
                        u188[v192] = nil;
                        local success, result = pcall(v193);

                        if not success then
                            warn(result, v192);
                        end;
                    end;
                end;
            end;

            local u194 = false;
            Vermillion.Time.Schedule(function(p195) -- Line: 1342
                -- upvalues: u140 (copy), os_clock_ret2 (copy), u159 (copy), Torso (copy), U (copy), T (copy), u133 (ref), u132 (ref), u161 (ref), u194 (ref), Position (ref), RunEvents (copy), u163 (ref), u164 (copy), Lightning (ref), u156 (copy), VFXService (ref), u169 (ref), u167 (ref), Color3_fromRGB_ret (copy), u170 (ref), Cutscene (copy), B (copy), WorkspaceVFX (ref), Debris (ref), u173 (ref), u190 (ref), workspace_CurrentCamera (ref), u171 (ref), u172 (ref), u162 (ref), u168 (ref), u165 (copy), u166 (copy)
                local v196 = (u140.Parent == nil or (os.clock() - os_clock_ret2 >= 12 or (u159.Parent == nil or (Torso.Parent == nil or U.Parent == nil)))) and true or T.Parent == nil;
                local v197;

                if u133 and u133.IsPlaying then
                    v197 = u133;
                elseif u132 and u132.IsPlaying then
                    v197 = u132;
                else
                    v197 = nil;
                end;

                if v196 then
                    u161 = (1 / 0);
                elseif v197 then
                    u194 = true;
                    u161 = math.max(u161, (v197 == u133 and 604 or 0) + v197.TimePosition * 60);
                elseif u194 then
                    u161 = u161 + p195 * 60;
                else
                    u161 = (os.clock() - os_clock_ret2) * 60;
                end;

                local Position2 = u159.Position;
                local v198 = Position2 - Position;
                Position = Position2;

                if not v196 then
                    RunEvents();
                end;

                if u161 >= 54 and (u161 < 174 and u163 <= os.clock()) then
                    u163 = os.clock() + 0.2;

                    for _, v in u164 do
                        if v.Parent then
                            Lightning(v.Parent.CFrame, "Siphon");
                        end;
                    end;

                    if u156 then
                        VFXService.ShakeCamera(0, 0.2, 23, 0.02, 0.02, 0.02, true, true);
                    end;
                end;

                if u169 and u169.Parent then
                    u169.Enabled = (u161 < 176 or u161 >= 190 and u161 < 201) and true or u161 >= 250;
                    local v199;

                    if u161 < 190 then
                        v199 = 2;
                    elseif u161 < 250 then
                        v199 = 2 - (u161 - 190) / 60;
                    else
                        v199 = math.max(1 - (u161 - 250) / 17, 0);
                    end;

                    u169.Brightness = v199;
                end;

                if u161 >= 54 and u161 < 75 then
                    if not u167 then
                        u167 = Instance.new("Highlight");
                        u167.DepthMode = Enum.HighlightDepthMode.Occluded;
                        u167.FillColor = Color3.fromRGB(189, 0, 0);
                        u167.OutlineColor = Color3_fromRGB_ret;
                        u167.Parent = U;
                    end;
                elseif u167 then
                    u167:Destroy();
                    u167 = nil;
                end;

                if u156 and (u161 >= 50 and u161 < 187) then
                    if not u170 then
                        u170 = Cutscene.Box:Clone();
                        u170:PivotTo(B);
                        u170.Parent = WorkspaceVFX;
                        Debris.AddItem(u170, 4);
                    end;

                    local math_min_ret = math.min((u161 - 50) / 9, (187 - u161) / 6);
                    u170.Transparency = 1 - math.clamp(math_min_ret, 0, 1) * 0.3;
                elseif u170 then
                    u170:Destroy();
                    u170 = nil;
                end;

                if u173 and u173.Parent then
                    u173.Enabled = u161 >= 609;
                    u173.Brightness = math.clamp((686 - u161) / 31, 0, 1) * 2;
                end;

                if u161 >= 605 and u161 < 653 then
                    if not u190 then
                        local v200 = u156 and 1 or math.max(1 - (Torso.Position - workspace_CurrentCamera.Focus.Position).Magnitude / 120, 0);

                        if v200 > 0 then
                            u190 = VFXService.ShakeCamera(0, 9, v200 * 30, 0.2, 0.2, 0.2);
                        end;
                    end;
                elseif u190 then
                    VFXService.RemoveCameraShake(u190);
                    u190 = nil;

                    if not v196 then
                        VFXService.ShakeCamera(0, 0.7, (u156 and 1 or math.max(1 - (Torso.Position - workspace_CurrentCamera.Focus.Position).Magnitude / 120, 0)) * 36, 0.3, 0.3, 0.3);
                    end;
                end;

                if u171 and u161 >= 618 then
                    u171:Destroy();
                    u171 = nil;

                    for _, v in u172 do
                        v:Destroy();
                    end;
                end;

                if u161 >= 226 and u161 < 244 or u161 >= 484 and u161 < 528 then
                    local vector_create_ret = vector.create(v198.X, 0, v198.Z);

                    if vector_create_ret.Magnitude > 0.001 then
                        u162 = math.min(u162 + vector_create_ret.Magnitude, 2.1);

                        while u162 >= 0.7 do
                            u162 = u162 - 0.7;
                            VFXService.Crater.Trail({
                                SizeMultiplier = 0.25,
                                Origin = CFrame.lookAlong(Position2, vector_create_ret),
                                XOffsetRange = NumberRange.new(-1.5, 1.5),
                                ZOffsetRange = NumberRange.new(-0.5, 0.5),
                                LingerTime = NumberRange.new(3, 5)
                            });
                        end;
                    end;
                end;

                if u161 >= 194 and u161 < 199 or (u161 >= 396 and u161 < 401 or u161 >= 487 and u161 < 521) then
                    if not u168 then
                        u168 = Instance.new("Highlight");
                        u168.DepthMode = Enum.HighlightDepthMode.Occluded;
                        u168.OutlineColor = Color3.new(1, 1, 1);
                        u168.Parent = T;
                    end;

                    local math_clamp_ret = math.clamp((u161 - 487) / 34, 0, 1);
                    u168.FillColor = Color3.fromRGB(255, 68, 68):Lerp(Color3.new(1, 1, 1), (math.clamp((u161 - 396) / 91, 0, 1)));
                    u168.FillTransparency = math_clamp_ret * 0.6 + 0.4;
                    u168.OutlineTransparency = math_clamp_ret * 0.5 + 0.5;
                elseif u168 then
                    u168:Destroy();
                    u168 = nil;
                end;

                if v196 and os.clock() - os_clock_ret2 < 11.5 then
                    for _, v in u165 do
                        v:Destroy();
                    end;

                    for _, v in u166 do
                        v:Destroy();
                    end;
                end;

                if v196 then
                    return false;
                end;

                return nil;
            end);
        end;

        if not u156 then
            return;
        end;

        VFXService.DestroyBind(u1, { "CutsceneCameraBind", "CutsceneSmoothOutBind" }, true);
        local Model = Instance.new("Model");
        Model.Name = "CameraRig";
        local Part = Instance.new("Part");
        Part.Name = "RootPart";
        Part.Transparency = 1;
        Part.CanCollide = false;
        Part.CanTouch = false;
        Part.CanQuery = false;
        Part.CastShadow = false;
        Part.Massless = true;
        Part.Size = Vector3.new(0, 0, 0);
        local u201 = {};

        for _, v in { "CamPart", "FovPart" } do
            local v202 = Part:Clone();
            v202.Name = v;
            v202.Parent = Model;
            local Motor6D = Instance.new("Motor6D");
            Motor6D.Name = v;
            Motor6D.Part0 = Part;
            Motor6D.Part1 = v202;
            Motor6D.Parent = Part;
            u201[v] = Motor6D;
        end;

        Part.Anchored = true;
        Part.CFrame = B * CFrame.new(0.35, -0.21, -11.8) * CFrame.Angles(0, 3.141592653589793, 0);
        Part.Parent = Model;
        local AnimationController = Instance.new("AnimationController");
        AnimationController.Parent = Model;
        local Animator = Instance.new("Animator");
        Animator.Parent = AnimationController;
        Model.Parent = WorkspaceVFX;
        local Animation2 = Instance.new("Animation");
        Animation2.AnimationId = "rbxassetid://" .. Animations.KernelPanicCamera;
        local u203 = Animator:LoadAnimation(Animation2);
        u203.Priority = Enum.AnimationPriority.Action4;
        u203.Looped = false;
        u203:Play(0);
        local CFrame2 = workspace_CurrentCamera.CFrame;
        local FieldOfView = workspace_CurrentCamera.FieldOfView;
        local os_clock_ret2 = os.clock();
        local u204 = "CutsceneCamera" .. os_clock_ret2;
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        workspace_CurrentCamera:SetAttribute("InCutscene", true);
        Hooks.CutsceneCamera(true);
        local u205;

        if u145 then
            local u206 = "KPCinematic" .. os_clock_ret2;
            local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
            ColorCorrectionEffect.Parent = workspace_CurrentCamera;
            local BlurEffect = Instance.new("BlurEffect");
            BlurEffect.Enabled = false;
            BlurEffect.Parent = workspace_CurrentCamera;
            local DepthOfFieldEffect = Instance.new("DepthOfFieldEffect");
            DepthOfFieldEffect.Enabled = false;
            DepthOfFieldEffect.InFocusRadius = 10;
            DepthOfFieldEffect.NearIntensity = 0.75;
            DepthOfFieldEffect.Parent = workspace_CurrentCamera;
            local Color3_fromRGB_ret = Color3.fromRGB(84, 79, 92);
            local Color3_fromRGB_ret2 = Color3.fromRGB(16, 59, 124);
            local Color3_fromRGB_ret3 = Color3.fromRGB(75, 73, 61);
            local Color3_fromRGB_ret4 = Color3.fromRGB(135, 131, 113);
            local Color3_fromRGB_ret5 = Color3.fromRGB(0, 0, 0);
            Vermillion.Lighting.Tween({
                Duration = 0.85,
                HoldDuration = 11.15,
                OutDuration = 0,
                Brightness = 2.7,
                EnvironmentDiffuseScale = 0.925,
                EnvironmentSpecularScale = 0.493,
                EasingStyle = Enum.EasingStyle.Sine,
                EasingDirection = Enum.EasingDirection.InOut,
                ColorShiftTop = Color3_fromRGB_ret3,
                ColorShiftBottom = Color3_fromRGB_ret4,
                Ambient = Color3_fromRGB_ret,
                OutdoorAmbient = Color3_fromRGB_ret2
            });
            local u207 = {
                Brightness = { { 51, 2.7 }, { 54, 0.32 }, { 109, 0 }, { 184, 0 }, { 198, 2.7 }, { 221, 2.7 }, { 225, 4 }, { 243, 2.7 }, { 254, 2.7 }, { 257, 1 }, { 267, 1 }, { 280, 2.7 }, { 294, 2.7 }, { 300, 1.47 }, { 327, 2.577 }, { 382, 2.7 }, { 393, 0 }, { 411, 2 }, { 419, 4 }, { 451, 2 }, { 492, 2.7 }, { 529, 2.7 }, { 579, 0 }, { 617, 0.21 }, { 623, 0.21 }, { 672, 2.7 } },
                EnvironmentDiffuseScale = { { 51, 0.925 }, { 54, 0.45 }, { 184, 0.4 }, { 198, 0.925 }, { 221, 0.925 }, { 225, 0.158 }, { 243, 0.925 }, { 254, 0.925 }, { 257, 0.358 }, { 267, 0.358 }, { 280, 0.925 }, { 294, 0.925 }, { 300, 0 }, { 327, 0.8325 }, { 382, 0.925 }, { 393, 0 }, { 411, 0.8325 }, { 419, 0.611 }, { 451, 0.611 }, { 492, 0.925 }, { 529, 0.925 }, { 579, 0 }, { 623, 0.368 }, { 672, 0.925 } },
                EnvironmentSpecularScale = { { 221, 0.493 }, { 225, 0 }, { 243, 0.493 }, { 382, 0.493 }, { 393, 0 }, { 411, 0.493 }, { 529, 0.493 }, { 579, 0 }, { 623, 0 }, { 672, 0.493 } },
                Ambient = {
                    { 51, Color3_fromRGB_ret },
                    { 54, Color3_fromRGB_ret5 },
                    { 184, Color3_fromRGB_ret5 },
                    { 198, Color3_fromRGB_ret },
                    { 382, Color3_fromRGB_ret },
                    { 393, Color3_fromRGB_ret5 },
                    { 411, Color3_fromRGB_ret },
                    { 419, Color3_fromRGB_ret5 },
                    { 451, Color3_fromRGB_ret5 },
                    { 492, Color3_fromRGB_ret },
                    { 529, Color3_fromRGB_ret },
                    { 579, Color3.fromRGB(36, 34, 40) },
                    { 617, Color3_fromRGB_ret5 },
                    { 623, Color3_fromRGB_ret5 },
                    { 672, Color3_fromRGB_ret }
                },
                OutdoorAmbient = {
                    { 254, Color3_fromRGB_ret2 },
                    { 257, Color3.fromRGB(124, 0, 0) },
                    { 267, Color3.fromRGB(124, 0, 0) },
                    { 280, Color3_fromRGB_ret2 },
                    { 294, Color3_fromRGB_ret2 },
                    { 300, Color3.fromRGB(124, 124, 124) },
                    { 327, Color3.fromRGB(27, 66, 124) },
                    { 451, Color3.fromRGB(27, 66, 124) },
                    { 492, Color3_fromRGB_ret2 }
                },
                ColorShift_Top = {
                    { 294, Color3_fromRGB_ret3 },
                    { 300, Color3.fromRGB(181, 0, 0) },
                    { 327, Color3_fromRGB_ret3 },
                    { 411, Color3_fromRGB_ret3 },
                    { 419, Color3.fromRGB(236, 0, 0) },
                    { 451, Color3.fromRGB(139, 0, 0) },
                    { 623, Color3.fromRGB(139, 0, 0) },
                    { 672, Color3_fromRGB_ret3 }
                },
                ColorShift_Bottom = {
                    { 411, Color3_fromRGB_ret4 },
                    { 419, Color3.fromRGB(195, 0, 0) },
                    { 451, Color3.fromRGB(65, 0, 0) },
                    { 492, Color3_fromRGB_ret4 }
                }
            };
            local u208 = {
                Contrast = { { 54, 0.15 }, { 113, 0.25 }, { 222, 0.2 }, { 237, 0 }, { 256, 0.5 }, { 281, 0 }, { 295, 0.1 }, { 565, 0.1 }, { 568, 0.5 }, { 602, 0.1 }, { 611, 0 } },
                TintColor = {
                    { 54, Color3.fromRGB(255, 233, 233) },
                    { 602, Color3.fromRGB(255, 222, 222) },
                    { 611, Color3.fromRGB(209, 10, 10) }
                },
                Saturation = { { 395, 0 }, { 398, -3 }, { 400, -3 }, { 401, 5 }, { 404, 0 } },
                Brightness = { { 54, 0 }, { 295, 0.1 }, { 491, 0 }, { 597, 0 }, { 602, 0.3 }, { 611, 0.3 }, { 618, 0.3 }, { 628, 0 } }
            };
            local u209 = { { 182, 222 }, { 237, 256 }, { 281, 295 }, { 411, 491 } };
            local u210 = { { 401, 24 }, { 410, 0 }, { 488, 24 }, { 497, 0 } };
            local u211 = { { 573, 0.75 }, { 587, 0.01 } };
            local u212 = { { 573, 0.05 }, { 587, 25.5 }, { 601, 25.5 }, { 633, 7.84 } };
            local Color3_fromRGB_ret6 = Color3.fromRGB(154, 0, 0);
            local u213 = {
                { 52, Color3_fromRGB_ret5 },
                { 53, Color3_fromRGB_ret6 },
                { 77, Color3_fromRGB_ret5 },
                { 86, Color3_fromRGB_ret5 },
                { 87, Color3_fromRGB_ret6 },
                { 97, Color3_fromRGB_ret5 },
                { 115, Color3_fromRGB_ret5 },
                { 116, Color3_fromRGB_ret6 },
                { 140, Color3_fromRGB_ret5 },
                { 154, Color3_fromRGB_ret5 },
                { 155, Color3_fromRGB_ret6 },
                { 179, Color3_fromRGB_ret5 },
                { 193, Color3_fromRGB_ret5 },
                { 194, Color3_fromRGB_ret6 },
                { 218, Color3_fromRGB_ret5 },
                { 398, Color3_fromRGB_ret5 },
                { 399, Color3.fromRGB(255, 0, 0) },
                { 412, Color3_fromRGB_ret5 }
            };
            local ScreenGui = Instance.new("ScreenGui");
            ScreenGui.Name = "KernelPanicVignette";
            ScreenGui.IgnoreGuiInset = true;
            ScreenGui.ResetOnSpawn = false;
            ScreenGui.DisplayOrder = 10;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = "rbxassetid://92157668605474";
            ImageLabel.ImageColor3 = Color3_fromRGB_ret5;
            ImageLabel.Position = UDim2.new(0, -25, 0, -45);
            ImageLabel.Size = UDim2.new(1, 50, 1, 90);
            ImageLabel.ImageTransparency = 1;
            ImageLabel.Parent = ScreenGui;
            ScreenGui.Parent = PlayerGui;
            TweenService:Create(ImageLabel, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageTransparency = 0
            }):Play();
            local u214 = { {
                    Frame = 0,
                    Shake = { 0, 0.3, 24, 0.035 }
                }, {
                    Frame = 53,
                    Shake = { 0, 0.35, 25, 0.055 }
                }, {
                    Frame = 192,
                    Shake = { 0, 0.4, 26, 0.09 }
                }, {
                    Frame = 222,
                    Shake = { 0, 0.3, 24, 0.035 }
                }, {
                    Frame = 244,
                    Shake = { 0, 0.5, 29, 0.17 }
                }, {
                    Frame = 293,
                    Shake = { 0, 0.3, 24, 0.035 }
                }, {
                    Frame = 340,
                    Shake = { 0.9, 0.03, 23, 0.025 }
                }, {
                    Frame = 348,
                    Shake = { 0, 0.3, 24, 0.035 }
                }, {
                    Frame = 396,
                    Shake = { 0, 0.5, 30, 0.18 }
                }, {
                    Frame = 462,
                    Shake = { 0, 0.45, 28, 0.16 }
                }, {
                    Frame = 484,
                    Shake = { 0, 0.5, 28, 0.14 }
                }, {
                    Frame = 553,
                    Shake = { 0, 0.3, 24, 0.035 }
                }, {
                    Frame = 601,
                    Shake = { 0, 0.45, 28, 0.15 }
                } };
            local u215 = {
                { 0, Cutscene.BeginningofsomethingScreen },
                { 54, Cutscene.ScreenEffect },
                { 54, Cutscene.EnabledScreen },
                { 54, Cutscene.ScreenEffectsMain },
                { 119, Cutscene.EnabledScreen2 },
                { 194, Cutscene.Scene2.ShockwavesScreen },
                { 222, Cutscene.Scene2.SwooshScreen },
                { 251, Cutscene.Scene2.ScreenEffect },
                { 293, Cutscene.Scene3.SwooshScreen },
                { 399, Cutscene.Scene3.HeadPunchScreen },
                { 488, Cutscene.Scene4.ScreenSmoke },
                { 553, Cutscene.Scene4.ScreenGlare }
            };
            local u216 = {};
            local u217 = {};

            local function Keyed(p218: table, p219: number) -- Line: 1652
                for i = 2, #p218 do
                    local v220 = p218[i - 1];
                    local v221 = p218[i];

                    if p219 < v221[1] then
                        local math_clamp_ret = math.clamp((p219 - v220[1]) / (v221[1] - v220[1]), 0, 1);

                        if typeof(v220[2]) == "Color3" then
                            return v220[2]:Lerp(v221[2], math_clamp_ret);
                        end;

                        return v220[2] + (v221[2] - v220[2]) * math_clamp_ret;
                    end;

                    local _ = i;
                end;

                return p218[#p218][2];
            end;

            RunService:BindToRenderStep(u206, Enum.RenderPriority.Camera.Value + 2, function() -- Line: 1663
                -- upvalues: u203 (copy), u207 (copy), Keyed (copy), u157 (copy), u215 (copy), u217 (copy), Vermillion (ref), u214 (copy), u216 (copy), VFXService (ref), u209 (copy), ColorCorrectionEffect (copy), u208 (copy), BlurEffect (copy), u210 (copy), DepthOfFieldEffect (copy), u211 (copy), u212 (copy), ImageLabel (copy), u213 (copy)
                local v222 = u203.TimePosition * 60;

                if v222 >= 51 then
                    for i, v in u207 do
                        local v223 = Keyed(v, v222);
                        local game_Lighting = game.Lighting;

                        if i == "Brightness" and not u157 then
                            v223 = math.min(v223, 2.7);
                        end;

                        game_Lighting[i] = v223;
                    end;
                end;

                for i, v in u215 do
                    if v222 < v[1] then
                        break;
                    end;

                    if not u217[i] then
                        u217[i] = true;
                        Vermillion.ScreenParticles(v[2], nil, nil, nil, true);
                    end;
                end;

                for i, v in u214 do
                    if v222 < v.Frame then
                        break;
                    end;

                    if not u216[i] then
                        u216[i] = true;
                        VFXService.ShakeCamera(v.Shake[1], v.Shake[2], v.Shake[3], v.Shake[4], v.Shake[4], v.Shake[4], true, true);
                    end;
                end;

                local v224 = true;

                for _, v in u209 do
                    if v[1] <= v222 and v222 < v[2] then
                        v224 = false;
                        break;
                    end;
                end;

                ColorCorrectionEffect.Enabled = v224;
                ColorCorrectionEffect.Contrast = Keyed(u208.Contrast, v222);
                ColorCorrectionEffect.TintColor = Keyed(u208.TintColor, v222);

                if u157 then
                    ColorCorrectionEffect.Saturation = Keyed(u208.Saturation, v222);
                    ColorCorrectionEffect.Brightness = Keyed(u208.Brightness, v222);
                end;

                BlurEffect.Enabled = v222 >= 401 and v222 < 410 and true or v222 >= 488;
                BlurEffect.Size = Keyed(u210, v222);
                DepthOfFieldEffect.Enabled = v222 >= 544;
                DepthOfFieldEffect.FarIntensity = Keyed(u211, v222);
                DepthOfFieldEffect.FocusDistance = Keyed(u212, v222);

                if u157 then
                    ImageLabel.ImageColor3 = Keyed(u213, v222);
                end;
            end);

            u205 = function() -- Line: 1718
                -- upvalues: RunService (ref), u206 (copy), ScreenGui (copy), ColorCorrectionEffect (copy), BlurEffect (copy), DepthOfFieldEffect (copy), Vermillion (ref)
                RunService:UnbindFromRenderStep(u206);
                ScreenGui:Destroy();
                ColorCorrectionEffect:Destroy();
                BlurEffect:Destroy();
                DepthOfFieldEffect:Destroy();
                Vermillion.Lighting.Set({
                    HoldDuration = 0
                });
            end;
        else
            u205 = nil;
        end;

        local u225 = false;
        local u233 = VFXService.CreateBind(u1, "CutsceneCameraBind", function() -- Line: 1731
            -- upvalues: u205 (ref), RunService (ref), u204 (copy), workspace_CurrentCamera (ref), Hooks (ref), Model (copy), u225 (ref), u3 (ref), VFXService (ref), u157 (copy), U (copy), u1 (ref), B (copy), u126 (copy), u2 (ref), Custom (ref), TweenService (ref), Debris (ref)
            if u205 then
                u205();
            end;

            RunService:UnbindFromRenderStep(u204);
            workspace_CurrentCamera:SetAttribute("InCutscene", nil);
            Hooks.ClearScreens();
            Hooks.CutsceneCamera(false);
            Model:Destroy();

            if u225 then
                u3.CameraOffset = Vector3.new(0, 25, 0);
                VFXService.PushZoom(50);

                if u157 then
                    VFXService.ScreenFlash(nil, nil, nil, 0.55);
                end;

                workspace_CurrentCamera.FieldOfView = Hooks.FieldOfView();
                local v226;

                if U == u1 then
                    v226 = (B * u126.E).Rotation + u2.Position;
                else
                    v226 = u2.CFrame;
                end;

                workspace_CurrentCamera.CFrame = v226 * CFrame.Angles(-0.39269908169872414, 0, 0);
                workspace_CurrentCamera.CameraType = Custom;
                VFXService.ShakeCamera(0, 0.725, 48, 0.8, 0.8, 0.8);
                VFXService.PopZoom();

                return;
            end;

            local CFrame3 = workspace_CurrentCamera.CFrame;
            local u227 = nil;
            local os_clock_ret3 = os.clock();
            local u228 = "CutsceneCameraSmoothOut" .. os_clock_ret3;
            local u229 = nil;
            RunService:BindToRenderStep(u228 .. "Before", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 1758
                -- upvalues: u229 (ref), workspace_CurrentCamera (ref)
                if u229 then
                    workspace_CurrentCamera.CFrame = u229;
                end;
            end);
            RunService:BindToRenderStep(u228, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 1763
                -- upvalues: u229 (ref), workspace_CurrentCamera (ref), u227 (ref), CFrame3 (copy), TweenService (ref), os_clock_ret3 (copy)
                u229 = workspace_CurrentCamera.CFrame;
                u227 = u227 or workspace_CurrentCamera.CFrame:Inverse() * CFrame3;
                local v230 = workspace_CurrentCamera;
                local CFrame4 = v230.CFrame;
                local CFrame_identity = CFrame.identity;
                local v231 = (os.clock() - os_clock_ret3) / 0.6;
                v230.CFrame = CFrame4 * u227:Lerp(CFrame_identity, TweenService:GetValue(math.min(v231, 1), Enum.EasingStyle.Exponential, Enum.EasingDirection.Out));
            end);
            local u232 = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                FieldOfView = Hooks.FieldOfView()
            });
            u232:Play();
            Debris.AddItem(VFXService.CreateBind(u1, "CutsceneSmoothOutBind", function() -- Line: 1772
                -- upvalues: RunService (ref), u228 (copy), u229 (ref), workspace_CurrentCamera (ref), u232 (copy)
                RunService:UnbindFromRenderStep(u228);
                RunService:UnbindFromRenderStep(u228 .. "Before");

                if u229 then
                    workspace_CurrentCamera.CFrame = u229;
                end;

                u232:Cancel();
            end), 0.6);
            workspace_CurrentCamera.CameraType = Custom;
        end);
        RunService:BindToRenderStep(u204, Enum.RenderPriority.Camera.Value + 1, function(p234) -- Line: 1785
            -- upvalues: TweenService (ref), os_clock_ret2 (copy), workspace_CurrentCamera (ref), CFrame2 (copy), Part (copy), u201 (copy), Hooks (ref), FieldOfView (copy), u203 (copy), u225 (ref), u233 (copy)
            local v235 = (os.clock() - os_clock_ret2) / 0.5;
            local Value = TweenService:GetValue(math.min(v235, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
            workspace_CurrentCamera.CFrame = CFrame2:Lerp(Part.CFrame * u201.CamPart.Transform, Value) * Hooks.Jig(p234);
            workspace_CurrentCamera.FieldOfView = FieldOfView + (70 + u201.FovPart.Transform.Y - FieldOfView) * Value;

            if u203.TimePosition * 60 >= 600 then
                u225 = true;
                u233:Destroy();
            end;
        end);
        u203.Stopped:Once(function() -- Line: 1796
            -- upvalues: u233 (copy)
            if u233 ~= nil and u233.Parent ~= nil then
                u233:Destroy();
            end;
        end);
        Debris.AddItem(u233, 13);
    end,

    KPF = function(p236) -- Line: 1805, Name: KPF
        -- upvalues: u1 (ref), VFXService (copy), Virablades (copy)
        local U = p236.U;

        if p236.T and p236.T.Parent then
            for _, child in p236.T:GetChildren() do
                if child:IsA("Configuration") and child.Name == "KPVictimPin" then
                    child:SetAttribute("Ended", os.clock());
                end;
            end;
        end;

        if U == u1 or p236.T == u1 then
            VFXService.EndCutscene();
        end;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "KPPin", true);

        for _, v in Virablades.Get(U) do
            if v.Parent then
                Virablades.Show(v);
            end;
        end;
    end,

    SSH = function(p237) -- Line: 1831, Name: SSH
        -- upvalues: TweenService (copy), Debris (copy)
        local T = p237.T;

        if T == nil or T.Parent == nil then
            return;
        end;

        local Highlight = Instance.new("Highlight");
        local Color3_fromRGB_ret = Color3.fromRGB();
        Highlight.FillColor = Color3_fromRGB_ret;
        Highlight.OutlineColor = Color3_fromRGB_ret;
        Highlight.FillTransparency = 0;
        Highlight.OutlineTransparency = 0;
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.Parent = T;
        TweenService:Create(Highlight, TweenInfo.new(0.3, 1, 0), {
            FillTransparency = 1
        }):Play();
        TweenService:Create(Highlight, TweenInfo.new(0.5, 1, 0), {
            OutlineTransparency = 1
        }):Play();
        Debris.AddItem(Highlight, 0.6);
    end,

    KPL = function(p238) -- Line: 1851, Name: KPL
        -- upvalues: VFXService (copy), SFXService (copy), Debris (copy), TweenService (copy)
        local v239 = p238.T and p238.T:FindFirstChild("HumanoidRootPart");

        if not v239 then
            return;
        end;

        VFXService.DestroyBind(p238.T, "KPFlight", true);
        local u240 = SFXService.PlaySoundInInstance(v239, "LaunchWindup");
        u240.Looped = true;
        Debris.AddItem(VFXService.CreateBind(p238.T, "KPFlight", function() -- Line: 1860
            -- upvalues: u240 (copy), TweenService (ref), Debris (ref)
            if u240.Parent then
                TweenService:Create(u240, TweenInfo.new(0.15), {
                    Volume = 0
                }):Play();
                Debris.AddItem(u240, 0.2);
            end;
        end), 5);
    end,

    AwakenAnimationBegin = function() -- Line: 1869, Name: AwakenAnimationBegin
        -- upvalues: Hooks (copy)
        Hooks.FX.FadeCooldowns();
    end,

    AwakenAnimationEnd = function() -- Line: 1873, Name: AwakenAnimationEnd
        -- upvalues: Hooks (copy)
        Hooks.FX.UnfadeCooldowns();
    end
};
local u242 = {};
local u243 = false;

function u242.load() -- Line: 1883
    -- upvalues: u243 (ref), Animations (copy), ContentProvider (copy), Kit (copy)
    if u243 then
        return;
    end;

    u243 = true;
    local v244 = {};

    for _, v in Animations do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. v;
        table.insert(v244, Animation);
    end;

    ContentProvider:PreloadAsync(v244);
    ContentProvider:PreloadAsync({ Kit });
end;

function u242.landed(p245) -- Line: 1896
    -- upvalues: VFXService (copy)
    if p245 then
        VFXService.DestroyBind(p245, "KPFlight", true);
    end;
end;

function u242.run(p246, p247) -- Line: 1902
    -- upvalues: Hooks (copy), u242 (copy), u241 (copy)
    Hooks.SetCore(p247);
    task.spawn(u242.load);
    local v248 = u241[p246.Request];

    if v248 then
        task.spawn(v248, p246);
    end;
end;

return u242;