-- ModuleScript: DracoMeteor
-- Path: ReplicatedStorage/Resources/Shinji/Effects/DracoMeteor

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
game:GetService("ReplicatedStorage");
game:GetService("CollectionService");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local Lighting = game:GetService("Lighting");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Animations = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Animations"));
local Assets = ClientHooks.Assets;
local Remotes = ClientHooks.Remotes;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local RockParams = ClientHooks.RockParams;
local GroundLooks = ClientHooks.GroundLooks;
local LocalSettings = ClientHooks.LocalSettings;
local PlayerGui = ClientHooks.PlayerGui;
local AwakeningBarFrame = ClientHooks.AwakeningBarFrame;
local SkillsUI = ClientHooks.SkillsUI;
local Debris = ClientHooks.Debris;
local PartCache = ClientHooks.PartCache;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local MeshEmit = ClientHooks.MeshEmit;
local BeamEmit = ClientHooks.BeamEmit;
local BeamLightning = ClientHooks.BeamLightning;
local BezierChargeEffect = ClientHooks.BezierChargeEffect;
local SpringModule = ClientHooks.SpringModule;
local EditableMeshShader = ClientHooks.EditableMeshShader;
local _ = Players.LocalPlayer;
local workspace_CurrentCamera = workspace.CurrentCamera;
local PreRender = RunService.PreRender;
local Random_new_ret = Random.new();
local u1 = nil;
local u2 = nil;
ClientHooks.OnCharacter(function(p3) -- Line: 38
    -- upvalues: u1 (ref), u2 (ref)
    u1 = p3;
    u2 = p3:WaitForChild("HumanoidRootPart");
end);

return {
    IronDragonAim = function(p4) -- Line: 45, Name: IronDragonAim
        -- upvalues: UserInputService (copy), u1 (ref), u2 (ref), Remotes (copy), Assets (copy), RunService (copy), LocalSettings (copy), PlayerGui (copy), TweenService (copy), VFXService (copy), Debris (copy)
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
        local u5 = UserInputService.MouseIcon == "rbxassetid://95576949534944" and "" or UserInputService.MouseIcon;
        UserInputService.MouseIcon = "rbxassetid://95576949534944";
        local u6 = 0.15;
        local u7 = 0;
        local u8 = 0;
        local u9 = 0;
        local u10 = 0;
        local u11 = u1:GetAttribute("IronDragonBase") or u2.CFrame;
        local Vector2_new_ret = Vector2.new();
        local u13 = UserInputService.InputChanged:Connect(function(p12) -- Line: 67
            -- upvalues: Vector2_new_ret (ref)
            if p12.UserInputType == Enum.UserInputType.Gamepad1 and p12.KeyCode == Enum.KeyCode.Thumbstick2 then
                Vector2_new_ret = p12.Position;
            end;
        end);
        local u14 = "IronDragonAim" .. os.clock();
        local IronDragonAim = Remotes:WaitForChild("IronDragonAim");
        local IronDragon = Assets.Particles.Shinji.IronDragon;
        local u15 = {};
        local u16 = os.clock() - 1;
        local u17 = nil;
        RunService:BindToRenderStep(u14, Enum.RenderPriority.First.Value, function(p18) -- Line: 83
            -- upvalues: u17 (ref), UserInputService (ref), u5 (ref), u6 (ref), Vector2_new_ret (ref), LocalSettings (ref), u7 (ref), u8 (ref), u9 (ref), u10 (ref), u11 (copy), u2 (ref), u16 (ref), IronDragonAim (copy), u15 (copy)
            if not u17 then
                if UserInputService.MouseIcon ~= "rbxassetid://95576949534944" then
                    u5 = UserInputService.MouseIcon;
                    UserInputService.MouseIcon = "rbxassetid://95576949534944";
                end;

                local MouseDelta = UserInputService:GetMouseDelta();
                local LastInputType = UserInputService:GetLastInputType();
                local v19;

                if LastInputType == Enum.UserInputType.Gamepad1 then
                    u6 = 0.15;
                    MouseDelta = -Vector2_new_ret * (LocalSettings.ConsoleSettings.Sensitivity * 1.2 + 10);
                    v19 = -MouseDelta.X * u6;
                elseif LastInputType == Enum.UserInputType.Touch then
                    u6 = 0.275;
                    v19 = MouseDelta.X * u6;
                else
                    u6 = 0.15;
                    v19 = MouseDelta.X * u6;
                end;

                u7 = math.clamp(u7 + -MouseDelta.Y * u6, 0, 48);
                u8 = u8 + v19;
                u9 = u9 + (u7 - u9) * math.clamp(p18 * 8, 0, 1);
                u10 = u10 + (u8 - u10) * math.clamp(p18 * 8, 0, 1);
                local v20 = u11 * CFrame.Angles(0, math.rad(-u10), 0) * CFrame.Angles(math.rad(u9), 0, 0);
                u2.CFrame = v20;

                if os.clock() - u16 >= 0.025 then
                    u16 = u16 + 0.025;
                    IronDragonAim:FireServer(v20);
                end;
            end;

            for _, v in u15 do
                if v and v.Parent then
                    local Glow = v.Glow;
                    Glow.Rotation = Glow.Rotation + 110 * p18;
                end;
            end;
        end);
        local Target = IronDragon.Target;
        local TweenInfo_new_ret = TweenInfo.new(0.55, 8, 1);
        local R = p4.R;
        local Color3_fromRGB_ret = Color3.fromRGB(255, 70, 70);
        local v21 = {
            ImageTransparency = 0.6
        };
        local v22 = {
            ImageTransparency = 0
        };
        local u23 = {
            ImageTransparency = 1
        };

        for _, child in workspace.Live:GetChildren() do
            if child ~= u1 and (child ~= nil and child.Parent ~= nil) then
                local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart");

                if HumanoidRootPart ~= nil and HumanoidRootPart.Parent ~= nil then
                    local v24 = Target:Clone();

                    if typeof(R) == "table" and table.find(R, child) then
                        v24.Glow.ImageColor3 = Color3_fromRGB_ret;
                        v24.Glow.Icon.ImageColor3 = Color3_fromRGB_ret;
                    end;

                    v24.Adornee = HumanoidRootPart;
                    v24.Parent = PlayerGui;
                    table.insert(u15, v24);
                    TweenService:Create(v24.Glow, TweenInfo_new_ret, v21):Play();
                    TweenService:Create(v24.Glow.Icon, TweenInfo_new_ret, v22):Play();
                end;
            end;
        end;

        local u25 = IronDragon.Crosshair:Clone();
        local Icon = u25.Icon;
        u25.Parent = PlayerGui;
        local v26 = TweenService:Create(Icon, TweenInfo_new_ret, v22);
        local u27 = TweenService:Create(Icon, TweenInfo_new_ret, u23);
        u27.Completed:Once(function() -- Line: 153
            -- upvalues: u25 (copy)
            if u25 ~= nil and u25.Parent ~= nil then
                u25:Destroy();
            end;
        end);
        v26:Play();
        VFXService.CreateBind(u1, "IronDragonAim", function() -- Line: 160
            -- upvalues: u13 (ref), u17 (ref), UserInputService (ref), u5 (ref), u27 (copy), u15 (copy), TweenService (ref), TweenInfo_new_ret (copy), u23 (copy), Debris (ref), RunService (ref), u14 (copy), u1 (ref)
            if u13 ~= nil then
                u13:Disconnect();
            end;

            u13 = nil;
            u17 = true;
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;

            if UserInputService.MouseIcon == "rbxassetid://95576949534944" then
                UserInputService.MouseIcon = u5;
            end;

            if u27 ~= nil then
                u27:Play();
            end;

            for _, v in u15 do
                if v ~= nil and v.Parent ~= nil then
                    TweenService:Create(v.Glow, TweenInfo_new_ret, u23):Play();
                    TweenService:Create(v.Glow.Icon, TweenInfo_new_ret, u23):Play();
                    Debris.AddItem(v, 0.55);
                end;
            end;

            task.delay(0.55, function() -- Line: 176
                -- upvalues: RunService (ref), u14 (ref)
                RunService:UnbindFromRenderStep(u14);
            end);

            for _, child in u1:GetChildren() do
                if child:GetAttribute("ShinjiAura") then
                    for _, v in child:QueryDescendants("ParticleEmitter, Beam, PointLight") do
                        if v:IsA("ParticleEmitter") or (v:IsA("Beam") or v:IsA("PointLight")) then
                            v.Enabled = true;
                        end;
                    end;
                end;
            end;
        end);
    end,

    EIronDragonAim = function(p28) -- Line: 192, Name: EIronDragonAim
        -- upvalues: VFXService (copy), u1 (ref)
        VFXService.DestroyBind(u1, "IronDragonAim", true);
    end,

    IronDragon = function(p29) -- Line: 198, Name: IronDragon
        -- upvalues: u1 (ref), SFXService (copy), VFXService (copy), Animations (copy), u2 (ref), SkillsUI (copy), TweenService (copy), AwakeningBarFrame (copy), Debris (copy), Assets (copy), WorkspaceVFX (copy), SpringModule (copy), RunService (copy), Lighting (copy), Random_new_ret (copy), RockParams (copy), PartCache (copy), GroundLooks (copy), EditableMeshShader (copy), BezierChargeEffect (copy), workspace_CurrentCamera (copy), PreRender (copy)
        local U = p29.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local u30 = nil;
        local v31 = nil;
        local u32 = nil;

        if U == u1 then
            local u33 = SFXService.PlaySound("DracoMeteorCutscene");
            local u34 = SFXService.PlaySound("DracoMeteorMusic");
            u30, v31 = VFXService.InitiateCutscene("IronDragon", 360, Animations.IronDragonCam, u2, CFrame.new(0, -3, 0, -1, 0, 8.74227766e-8, 0, 1, 0, -8.74227766e-8, 0, -1), {
                Time = 0.515
            }, {
                Time = 0.55
            });
            local TweenInfo_new_ret = TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local Container = SkillsUI:WaitForChild("Container");
            VFXService.FadeCooldowns();
            local v35 = TweenService:Create(AwakeningBarFrame, TweenInfo.new(1.45, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Position = UDim2.new(0.5, 0, 1.3, 0)
            });
            local v36 = TweenService:Create(Container, TweenInfo_new_ret, {
                Position = UDim2.new(0.5, 0, 1.3, 0)
            });
            v35:Play();
            v36:Play();
            task.spawn(VFXService.PreloadImages, { "rbxassetid://139650104834071", "rbxassetid://100804984254414", "rbxassetid://97000606296342" }, 16, false, true, 1);
            u30.Destroying:Once(function() -- Line: 221
                -- upvalues: VFXService (ref), TweenService (ref), AwakeningBarFrame (ref), TweenInfo_new_ret (copy), Container (copy), u32 (ref), u33 (copy), u34 (copy), Debris (ref)
                VFXService.UnfadeCooldowns();
                TweenService:Create(AwakeningBarFrame, TweenInfo_new_ret, {
                    Position = UDim2.new(0.5, 0, 1, -75)
                }):Play();
                TweenService:Create(Container, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Position = UDim2.new(0.5, 0, 1, -3)
                }):Play();

                if not u32 then
                    local TweenInfo_new_ret2 = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                    local v37 = {
                        Volume = 0
                    };

                    if u33 ~= nil and u33.Parent ~= nil then
                        TweenService:Create(u33, TweenInfo_new_ret2, v37):Play();
                    end;

                    if u34 ~= nil and u34.Parent ~= nil then
                        TweenService:Create(u34, TweenInfo_new_ret2, v37):Play();
                    end;

                    Debris.AddItem(u33, 0.25);
                    Debris.AddItem(u34, 0.25);
                end;
            end);
            VFXService.EndCameraShake();
        else
            SFXService.PlaySoundInInstance(U.HumanoidRootPart, "DracoMeteorUser");
            SFXService.PlaySoundInInstance(U.HumanoidRootPart, "DracoMeteorMusic");
        end;

        local u38 = Assets.Parts.Shinji.Dragon:Clone();
        u38.Attach.Part0 = U.HumanoidRootPart;
        u38.Parent = WorkspaceVFX;
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. Animations.IronDragon;
        local v39 = u38.AnimationController.Animator:LoadAnimation(Animation);
        v39.Priority = Enum.AnimationPriority.Action4;
        v39:Play(0);
        local TweenInfo_new_ret = TweenInfo.new(1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
        local CFrame_new_ret = CFrame.new(0, -300, -30);
        local IronDragon = Assets.Particles.Shinji.IronDragon;
        local Torso = U.Torso;
        local CFrame2 = Torso.CFrame;
        local u40 = {
            CFrame.new(1.7, 2.5, 2.2),
            CFrame.new(-1.7, 2.5, 2.2),
            CFrame.new(3.2, -1, 2.2),
            CFrame.new(-3.2, -1, 2.2),
            CFrame.new(0, -2.5, 2.2)
        };
        local u41 = {};
        local u42 = {};
        local u43 = {};
        local v44 = { { 7.5, 0.42 }, { 6, 0.5 }, { 8.2, 0.41 }, { 10, 0.47 }, { 9, 0.37 } };
        local u45 = { 1, 2, 3, 4, 5 };

        for i, v in u40 do
            u41[i] = (CFrame2 * v).Position;
        end;

        for i = 1, 5 do
            local v46 = IronDragon.VFX_BALL:Clone();
            v46:PivotTo(CFrame2);
            v46.Parent = WorkspaceVFX;
            u43[i] = v46;
            local v47 = SpringModule.new(CFrame2.Position);
            v47.Speed = v44[i][1];
            v47.Damping = v44[i][2];
            v47.Target = u41[i];
            u42[v46] = v47;
            local _ = i;
        end;

        local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local TweenInfo_new_ret3 = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local u48 = {
            Transparency = 1
        };
        local u49 = {
            Brightness = 0
        };
        local u50 = "IronDragonOrbs" .. os.clock();
        local u51 = nil;
        u51 = U.ChildAdded:Connect(function(p52) -- Line: 305
            -- upvalues: u51 (ref), u38 (copy), TweenService (ref), TweenInfo_new_ret (copy), CFrame_new_ret (copy), u32 (ref), u43 (ref), u42 (ref)
            local Name = p52.Name;

            if Name == "ContinueDragon" then
                if u51 ~= nil then
                    u51:Disconnect();
                end;

                u51 = nil;

                if u38 ~= nil and u38.Parent ~= nil then
                    u38.Attach:Destroy();
                    u38.RootPart.Anchored = true;
                    local v53 = TweenService:Create(u38.RootPart, TweenInfo_new_ret, {
                        CFrame = u38.RootPart.CFrame * CFrame_new_ret
                    });
                    v53.Completed:Once(function() -- Line: 316
                        -- upvalues: u38 (ref)
                        if u38 ~= nil and u38.Parent ~= nil then
                            u38:Destroy();
                        end;
                    end);
                    v53:Play();
                end;
            elseif Name == "IncreaseOrbSpeed" then
                u32 = true;

                if u38 ~= nil and u38.Parent ~= nil then
                    TweenService:Create(u38.Attach, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                        C0 = u38.Attach.C0 * CFrame.new(0, 0, 2)
                    }):Play();
                end;

                if typeof(u43) == "table" and typeof(u42) == "table" then
                    for _, v in u43 do
                        local v54 = u42[v];

                        if v54 ~= nil then
                            v54.Speed = v54.Speed + 4;
                        end;
                    end;
                end;
            end;
        end);
        RunService:BindToRenderStep(u50, Enum.RenderPriority.First.Value, function() -- Line: 336
            -- upvalues: U (copy), u40 (ref), u43 (ref), u42 (ref), RunService (ref), u50 (copy), u41 (ref), Torso (copy), u45 (ref)
            if U == nil or (U.Parent == nil or (typeof(u40) ~= "table" or (typeof(u43) ~= "table" or typeof(u42) ~= "table"))) then
                RunService:UnbindFromRenderStep(u50);

                return;
            end;

            local CFrame_new = CFrame.new;
            local v55 = os.clock() * 3;
            local v56 = CFrame_new(0, math.sin(v55) * 0.4, 0);

            for i, v in u43 do
                u41[i] = (Torso.CFrame * u40[i] * v56).Position;
                local v57 = u42[v];
                v57.Target = u41[u45[i]];
                v:PivotTo(CFrame.new(v57:Update()));
            end;
        end);
        local Color3_new_ret = Color3.new(0, 0.682353, 1);
        local u58 = IronDragon.Aura_Part:Clone();
        u58.Attach.Part0 = Torso;
        u58.Parent = WorkspaceVFX;
        local PointLight = Instance.new("PointLight");
        PointLight.Brightness = 0;
        PointLight.Range = 0;
        PointLight.Color = Color3_new_ret;
        local u59;

        if U == u1 then
            u59 = Instance.new("ColorCorrectionEffect");
        else
            u59 = nil;
        end;

        local u60 = nil;
        local u61 = nil;
        local u62 = nil;
        VFXService.CreateBind(U, "IronDragonOrbs", function() -- Line: 364
            -- upvalues: u62 (ref), u51 (ref), RunService (ref), u50 (copy), u43 (ref), u42 (ref), TweenService (ref), TweenInfo_new_ret2 (copy), u48 (copy), Debris (ref), u58 (copy), u61 (ref), PointLight (copy), TweenInfo_new_ret3 (copy), u49 (copy), u59 (ref), u60 (ref), u40 (ref), u41 (ref), u45 (ref), u38 (copy)
            pcall(function() -- Line: 365
                -- upvalues: u62 (ref)
                task.cancel(u62);
            end);
            u62 = nil;

            if u51 ~= nil then
                u51:Disconnect();
            end;

            u51 = nil;
            RunService:UnbindFromRenderStep(u50);

            for _, v in u43 do
                u42[v] = nil;

                if v ~= nil and v.Parent ~= nil then
                    for _, descendant in v:GetDescendants() do
                        if descendant:IsA("BasePart") then
                            TweenService:Create(descendant, TweenInfo_new_ret2, u48):Play();
                        elseif descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    Debris.AddItem(v, 6.5);
                end;
            end;

            if u58 ~= nil and u58.Parent ~= nil then
                u58.Attach:Destroy();
                u58.Anchored = true;

                for _, v in u58:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;

                Debris.AddItem(u58, 3);
            end;

            if u61 ~= nil and u61.Parent ~= nil then
                u61.Attach:Destroy();
                u61.Anchored = true;

                for _, v in u61:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;

                Debris.AddItem(u61, 2);
            end;

            if PointLight ~= nil and PointLight.Parent ~= nil then
                TweenService:Create(PointLight, TweenInfo_new_ret3, u49):Play();
            end;

            if u59 ~= nil and u59.Parent ~= nil then
                TweenService:Create(u59, TweenInfo_new_ret3, u49):Play();
            end;

            if u60 ~= nil and u60.Parent ~= nil then
                TweenService:Create(u60, TweenInfo_new_ret3, {
                    FillTransparency = 1
                }):Play();
            end;

            Debris.AddItem(PointLight, 0.4);
            Debris.AddItem(u59, 0.4);
            Debris.AddItem(u60, 0.4);
            table.clear(u40);
            u40 = nil;
            table.clear(u43);
            u43 = nil;
            table.clear(u42);
            u42 = nil;
            table.clear(u41);
            u41 = nil;
            table.clear(u45);
            u45 = nil;

            if u38 ~= nil and u38.Parent ~= nil then
                u38:Destroy();
            end;
        end);
        PointLight.Parent = Torso;

        if u59 ~= nil then
            u59.Parent = Lighting;
            TweenService:Create(u59, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Brightness = -0.2
            }):Play();
        end;

        TweenService:Create(PointLight, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = 15,
            Range = 25
        }):Play();
        local CFrame3 = U.HumanoidRootPart.CFrame;

        for i = 1, 25 do
            local v63 = CFrame3 * CFrame.new(Random_new_ret:NextNumber(-6, 6), Random_new_ret:NextNumber(5, 6), Random_new_ret:NextNumber(-6, 6));
            local v64 = workspace:Raycast(v63.Position, Vector3.new(0, -10, 0), RockParams);
            local v65;

            if v64 then
                local Part = PartCache:GetPart();
                local v66 = Random_new_ret:NextNumber(0.3, 0.8);
                local PointLight2 = Instance.new("PointLight");
                PointLight2.Brightness = 3;
                PointLight2.Shadows = true;
                PointLight2.Range = 4;
                PointLight2.Color = Color3_new_ret;
                PointLight2.Parent = Part;
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = true;
                Part.Size = vector.create(v66, v66, v66);

                if GroundLooks[v64.Material] then
                    Part.Material = GroundLooks[v64.Material].Material;
                    Part.Color = GroundLooks[v64.Material].Color;
                else
                    Part.Material = v64.Material;
                    Part.Color = v64.Instance.Color;
                end;

                Part.Transparency = 0;
                local v67 = Random_new_ret:NextNumber(2, 5);
                local v68 = v67 * 0.5;
                Part.CFrame = CFrame.new(v64.Position - Vector3.new(0, 5, 0)) * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10));
                TweenService:Create(Part, TweenInfo.new(v67, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    CFrame = v63 * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10))
                }):Play();
                local TweenInfo_new_ret4 = TweenInfo.new(v68, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                local u69 = TweenService:Create(Part, TweenInfo_new_ret4, u48);
                u69.Completed:Once(function() -- Line: 473
                    -- upvalues: PartCache (ref), Part (copy)
                    PartCache:ReturnPart(Part);
                end);
                local u70 = TweenService:Create(PointLight2, TweenInfo_new_ret4, u49);
                task.delay(v68, function() -- Line: 477
                    -- upvalues: u69 (copy), u70 (copy)
                    if u69 ~= nil then
                        u69:Play();
                    end;

                    if u70 ~= nil then
                        u70:Play();
                    end;
                end);
                Debris.AddItem(PointLight2, v67);
                v65 = i;
            else
                v65 = i;
            end;
        end;

        u62 = task.spawn(function() -- Line: 485
            -- upvalues: VFXService (ref), u62 (ref), u61 (ref), IronDragon (copy), U (copy), WorkspaceVFX (ref), Debris (ref), u60 (ref), TweenService (ref), u59 (ref), u49 (copy), PointLight (copy)
            local Color3_new_ret2 = Color3.new(0.396078, 0.756863, 1);
            VFXService.DTWait(0.5);
            task.spawn(function() -- Line: 488
                -- upvalues: VFXService (ref), u62 (ref), u61 (ref), IronDragon (ref), U (ref), WorkspaceVFX (ref), Debris (ref)
                VFXService.DTWait(0.4);

                if u62 == nil then
                    return;
                end;

                u61 = IronDragon.Floor:Clone();
                u61.Attach.Part0 = U.HumanoidRootPart;
                u61.Parent = WorkspaceVFX;
                task.spawn(function() -- Line: 494
                    -- upvalues: VFXService (ref), u62 (ref), u61 (ref), Debris (ref)
                    VFXService.DTWait(1);

                    if u62 == nil then
                        return;
                    end;

                    if u61 ~= nil and u61.Parent ~= nil then
                        local v71 = u61;
                        u61 = nil;
                        v71.Attach:Destroy();
                        v71.Anchored = true;

                        for _, v in v71:QueryDescendants("ParticleEmitter") do
                            v.Enabled = false;
                        end;

                        Debris.AddItem(v71, 2);
                    end;
                end);
            end);
            u60 = Instance.new("Highlight");
            u60.FillTransparency = 1;
            u60.FillColor = Color3_new_ret2;
            u60.OutlineTransparency = 1;
            u60.DepthMode = Enum.HighlightDepthMode.Occluded;
            u60.Parent = U;
            TweenService:Create(u60, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                FillTransparency = 0.5
            }):Play();
            VFXService.DTWait(1);

            if u59 ~= nil and u59.Parent ~= nil then
                TweenService:Create(u59, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), u49):Play();
            end;

            TweenService:Create(u60, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                FillTransparency = 1
            }):Play();
            Debris.AddItem(u59, 1.1);
            Debris.AddItem(u60, 1.1);
            VFXService.DTWait(3);
            local v72 = TweenService:Create(PointLight, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Range = 0,
                Brightness = 0
            });
            v72.Completed:Once(function() -- Line: 525
                -- upvalues: PointLight (ref)
                if PointLight ~= nil and PointLight.Parent ~= nil then
                    PointLight:Destroy();
                end;
            end);
            v72:Play();
        end);

        if v31 ~= nil then
            local NumberSequence_new_ret = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.8, 0), NumberSequenceKeypoint.new(1, 1) });
            local u73 = {
                Count = 1,
                SpawnRadius = 11,
                MinDuration = 0.25,
                MaxDuration = 0.5,
                Lifetime = 2.2,
                ControlPointHeight = 5,
                RandomControlOffset = 75,
                SpawnDelay = 0.01,
                SwirlStrength = 66,
                ParticleTemplate = IronDragon.BezierTrail,
                Parent = WorkspaceVFX,
                EasingStyle = Enum.EasingStyle.Sine,
                EasingDirection = Enum.EasingDirection.In,
                TransparencySequence = NumberSequence_new_ret
            };
            local u74 = nil;
            local u75 = {};

            local function SetupTunnels(p76) -- Line: 558
                -- upvalues: u75 (ref), EditableMeshShader (ref)
                local Speed = p76.Speed;

                for _, v in {
                    { p76.Tunnel1, function(p77, p78, p79) -- Line: 561
                            return p77 + p77.Unit * math.sin(p77.Z - 3 * p78) ^ 2;
                        end, function(p80, p81, p82) -- Line: 561
                            return Vector2.new(p80.X, p80.Y + p81 * 0.25);
                        end },
                    { p76.Tunnel2, nil, function(p83, p84, p85) -- Line: 562
                            return Vector2.new(p83.X, p83.Y * 2 + p84 * 0.25);
                        end },
                    { p76.Tunnel4, nil, function(p86, p87, p88) -- Line: 563
                            return Vector2.new(p86.X, p86.Y + p87 * 0.25);
                        end },
                    { p76.Tunnel5, nil, function(p89, p90, p91) -- Line: 564
                            return Vector2.new(p89.X, p89.Y + p90 * 0.25);
                        end },
                    { p76.Tunnel7, nil, function(p92, p93, p94) -- Line: 565
                            return Vector2.new(p92.X, p92.Y * 3 + p93 * 0.25);
                        end },
                    { p76.Sparks, nil, function(p95, p96, p97) -- Line: 566
                            return Vector2.new(p95.X * 2, p95.Y + p96 * 0.4);
                        end },
                    { p76.Wind, function(p98, p99, p100) -- Line: 567
                            local v101 = p98.Z ^ 2 * 0.1 * math.sign(p98.Z);

                            return vector.create(p98.X + v101, p98.Y + v101, p98.Z);
                        end, function(p102, p103, p104) -- Line: 567
                            return Vector2.new(p102.X, p102.Y + p103 * 0.25);
                        end }
                } do
                    u75[#u75 + 1] = EditableMeshShader.new(v[1], v[2], v[3], Speed, true);
                end;
            end;

            v31:GetMarkerReachedSignal("Streaks"):Once(function() -- Line: 574
                -- upvalues: U (copy), u30 (ref), BezierChargeEffect (ref), u73 (copy), VFXService (ref)
                local CFrame_new_ret2 = CFrame.new(0, 15, 0);

                for i = 1, 30 do
                    if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                        break;
                    end;

                    BezierChargeEffect.Create(U.Torso.CFrame * CFrame_new_ret2, u73);
                    VFXService.DTWait(0.1);
                    local _ = i;
                end;
            end);
            v31:GetMarkerReachedSignal("ScreenEvent"):Once(function() -- Line: 583
                -- upvalues: U (copy), u30 (ref), VFXService (ref), IronDragon (copy), WorkspaceVFX (ref), Debris (ref), GroundLooks (ref), Lighting (ref), TweenService (ref), workspace_CurrentCamera (ref), PreRender (ref), Random_new_ret (ref), RockParams (ref), PartCache (ref), Color3_new_ret (copy), u48 (copy), u49 (copy), u74 (ref), SetupTunnels (copy)
                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    return;
                end;

                local CFrame4 = U.HumanoidRootPart.CFrame;

                if CFrame4.LookVector.Y ~= 0 and (CFrame4.LookVector.X ~= 0 or CFrame4.LookVector.Z ~= 0) then
                    CFrame4 = CFrame.new(CFrame4.Position, CFrame4.Position + vector.create(CFrame4.LookVector.X, 0, CFrame4.LookVector.Z));
                end;

                VFXService.ShakeCamera(0, 1.925, 30.6, 0.25, 0.25, 0.25, true, true);
                task.spawn(function() -- Line: 590
                    -- upvalues: VFXService (ref), U (ref), u30 (ref), CFrame4 (ref), IronDragon (ref), WorkspaceVFX (ref), Debris (ref)
                    VFXService.DTWait(0.2);

                    if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                        return;
                    end;

                    if VFXService.FindGroundPosition(CFrame4.Position + Vector3.new(0, 5, 0), 300) then
                        local v105 = IronDragon.Floor2:Clone();
                        v105.Attach.Part0 = U.HumanoidRootPart;
                        v105.Parent = WorkspaceVFX;
                        VFXService.DTWait(1);

                        if v105 ~= nil and v105.Parent ~= nil then
                            for _, descendant in v105:GetDescendants() do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            Debris.AddItem(v105, 2);
                        end;
                    end;
                end);
                local v106 = IronDragon.GroundSmoke:Clone();
                v106.CFrame = CFrame4 * CFrame.new(0, -2.85, 0);
                v106.Parent = WorkspaceVFX;
                local v107 = VFXService.FindGroundPosition(v106.Position + Vector3.new(0, 5, 0), 50);

                if v107 then
                    local v108;

                    if GroundLooks[v107.Material] then
                        v108 = GroundLooks[v107.Material].Sequence;
                    else
                        v108 = ColorSequence.new(v107.Instance.Color);
                    end;

                    for _, v in v106:QueryDescendants("ParticleEmitter") do
                        if v.Name == "Smoke" then
                            v.Color = v108;
                        end;
                    end;
                else
                    for _, v in v106:QueryDescendants("ParticleEmitter") do
                        if v.Name == "Smoke" then
                            v:Destroy();
                        end;
                    end;
                end;

                VFXService.EmitParticlesInInstance(v106);
                task.spawn(function() -- Line: 625
                    -- upvalues: VFXService (ref), U (ref), u30 (ref), IronDragon (ref), WorkspaceVFX (ref), Debris (ref)
                    VFXService.DTWait(0.1);

                    if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                        return;
                    end;

                    local u109 = IronDragon.CamWeld:Clone();
                    u109.Attach.Part0 = u30.Camera;
                    u109.Parent = u30.Camera;
                    local u110 = IronDragon.Aura_Part:Clone();
                    u110.Attach.Part0 = U.Torso;
                    u110.Parent = WorkspaceVFX;
                    VFXService.DTWait(0.3);

                    if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                        return;
                    end;

                    u109.P.Enabled = false;
                    task.spawn(function() -- Line: 637
                        -- upvalues: VFXService (ref), U (ref), u30 (ref), u110 (copy), Debris (ref), u109 (copy)
                        VFXService.DTWait(5);

                        if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                            return;
                        end;

                        for _, v in u110:QueryDescendants("ParticleEmitter") do
                            v.Enabled = false;
                        end;

                        Debris.AddItem(u110, 3.75);
                        u109:Destroy();
                    end);
                end);
                task.spawn(function() -- Line: 647
                    -- upvalues: VFXService (ref), U (ref), u30 (ref), IronDragon (ref), Debris (ref)
                    VFXService.DTWait(2);

                    if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                        return;
                    end;

                    local v111 = IronDragon.CamWeld:Clone();
                    v111.Attach.Part0 = u30.Camera;
                    v111.Parent = u30.Camera;
                    VFXService.DTWait(1);

                    if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                        return;
                    end;

                    v111.P.Enabled = false;
                    Debris.AddItem(v111, 1);
                end);
                local u112 = {};

                for _, v in {
                    U["Right Arm"],
                    U["Left Arm"],
                    U["Right Leg"],
                    U["Left Leg"]
                } do
                    local v113 = IronDragon.TrailArm:Clone();
                    v113.Attach.Part0 = v;
                    v113.Parent = WorkspaceVFX;
                    table.insert(u112, v113);
                end;

                task.spawn(function() -- Line: 665
                    -- upvalues: VFXService (ref), U (ref), u30 (ref), u112 (ref), Debris (ref)
                    VFXService.DTWait(1);

                    if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                        return;
                    end;

                    for _, v in u112 do
                        if v ~= nil and v.Parent ~= nil then
                            VFXService.TweenBeamTransparency(v.Water1_1, 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                            VFXService.TweenBeamTransparency(v.Water2_1, 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                            VFXService.TweenBeamTransparency(v.Water3_1, 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                        end;
                    end;

                    for _, v in u112 do
                        if v ~= nil and v.Parent ~= nil then
                            Debris.AddItem(v, 1.1);
                        end;
                    end;

                    u112 = nil;
                end);
                local BlurEffect = Instance.new("BlurEffect");
                BlurEffect.Parent = Lighting;
                TweenService:Create(BlurEffect, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Size = 0
                }):Play();
                local v114 = IronDragon.CloudFX:Clone();

                for _, v in v114:QueryDescendants("ParticleEmitter") do
                    v.Lifetime = NumberRange.new(v.Lifetime.Min * 7, v.Lifetime.Max * 7);
                end;

                local v115 = IronDragon.CloudFX:Clone();

                for _, v in v115:QueryDescendants("ParticleEmitter") do
                    v.Lifetime = NumberRange.new(v.Lifetime.Min * 5, v.Lifetime.Max * 5);
                end;

                local v116 = IronDragon.CloudFX:Clone();

                for _, v in v116:QueryDescendants("ParticleEmitter") do
                    v.Lifetime = NumberRange.new(v.Lifetime.Min * 9, v.Lifetime.Max * 9);
                end;

                local CFrame_new_ret2 = CFrame.new(0, 700, 0);
                v114:PivotTo(CFrame4 * CFrame.new(0, 200, 0));
                v115:PivotTo(CFrame4 * CFrame.new(0, 100, 0));
                v116:PivotTo(CFrame4 * CFrame_new_ret2);
                v114.Parent = WorkspaceVFX;
                v115.Parent = WorkspaceVFX;
                v116.Parent = WorkspaceVFX;
                local u117 = IronDragon.SkyBackground2:Clone();
                local v118 = CFrame4 * CFrame_new_ret2 * CFrame.Angles(0, 0, 3.141592653589793);
                u117:PivotTo(v118);
                u117.Parent = WorkspaceVFX;
                TweenService:Create(u117.SkyBackground, TweenInfo.new(60, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    CFrame = v118 * CFrame.Angles(0, 3.141592653589793, 0)
                }):Play();
                VFXService.EmitParticlesInInstance(v114);
                VFXService.EmitParticlesInInstance(v115);
                VFXService.EmitParticlesInInstance(v116);
                VFXService.EmitParticlesInInstance(u117);
                local TweenInfo_new_ret4 = TweenInfo.new(3.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                local u119 = {
                    ImageTransparency = 1
                };
                task.delay(20, function() -- Line: 715
                    -- upvalues: u117 (copy), TweenService (ref), TweenInfo_new_ret4 (copy), u119 (copy), Debris (ref)
                    if u117 ~= nil and u117.Parent ~= nil then
                        for _, v in u117:QueryDescendants("ImageLabel, PointLight") do
                            if v:IsA("ImageLabel") then
                                TweenService:Create(v, TweenInfo_new_ret4, u119):Play();
                            else
                                TweenService:Create(v, TweenInfo_new_ret4, {
                                    Brightness = 0
                                }):Play();
                            end;
                        end;
                    end;

                    Debris.AddItem(u117, 3.6);
                end);
                task.spawn(function() -- Line: 727
                    -- upvalues: VFXService (ref), U (ref), u30 (ref), IronDragon (ref), WorkspaceVFX (ref), workspace_CurrentCamera (ref), PreRender (ref), Debris (ref)
                    VFXService.DTWait(5);

                    if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                        return;
                    end;

                    local v120 = IronDragon.SkyGlow:Clone();
                    local CFrame_new_ret3 = CFrame.new(0, 0, -100);
                    v120.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v120.SkyBackground.A);
                    local v121 = 0;

                    while v121 < 2.5 and (U ~= nil and (U.Parent ~= nil and (u30 ~= nil and (u30.Parent ~= nil and (v120 ~= nil and v120.Parent ~= nil))))) do
                        v120:PivotTo(workspace_CurrentCamera.CFrame * CFrame_new_ret3);
                        v121 = v121 + PreRender:Wait();
                    end;

                    Debris.AddItem(v120, 1);
                end);

                for i = 1, 15 do
                    local v122 = CFrame4 * CFrame.new(Random_new_ret:NextNumber(-35, 35), Random_new_ret:NextNumber(175, 875), Random_new_ret:NextNumber(-35, 35));
                    local v123 = workspace:Raycast(v122.Position, Vector3.new(0, -1500, 0), RockParams);
                    local v124;

                    if v123 then
                        local Part = PartCache:GetPart();
                        local v125 = Random_new_ret:NextNumber(3, 9);
                        local PointLight2 = Instance.new("PointLight");
                        PointLight2.Brightness = 3;
                        PointLight2.Shadows = true;
                        PointLight2.Range = 4;
                        PointLight2.Color = Color3_new_ret;
                        PointLight2.Parent = Part;
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanQuery = false;
                        Part.CanTouch = false;
                        Part.CastShadow = true;
                        Part.Size = vector.create(v125, v125, v125);

                        if GroundLooks[v123.Material] then
                            Part.Material = GroundLooks[v123.Material].Material;
                            Part.Color = GroundLooks[v123.Material].Color;
                        else
                            Part.Material = v123.Material;
                            Part.Color = v123.Instance.Color;
                        end;

                        Part.Transparency = 0;
                        local v126 = Random_new_ret:NextNumber(8, 13);
                        local v127 = v126 * 0.5;
                        Part.CFrame = CFrame.new(v123.Position - Vector3.new(0, 5, 0)) * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10));
                        TweenService:Create(Part, TweenInfo.new(v126, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            CFrame = v122 * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10))
                        }):Play();
                        local TweenInfo_new_ret5 = TweenInfo.new(v127, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                        local u128 = TweenService:Create(Part, TweenInfo_new_ret5, u48);
                        u128.Completed:Once(function() -- Line: 777
                            -- upvalues: PartCache (ref), Part (copy)
                            PartCache:ReturnPart(Part);
                        end);
                        local u129 = TweenService:Create(PointLight2, TweenInfo_new_ret5, u49);
                        task.delay(v127, function() -- Line: 781
                            -- upvalues: u128 (copy), u129 (copy)
                            if u128 ~= nil then
                                u128:Play();
                            end;

                            if u129 ~= nil then
                                u129:Play();
                            end;
                        end);
                        Debris.AddItem(PointLight2, v126);
                        v124 = i;
                    else
                        v124 = i;
                    end;
                end;

                for i = 1, 15 do
                    local v130 = CFrame4 * CFrame.new(Random_new_ret:NextNumber(-35, 35), Random_new_ret:NextNumber(175, 875), Random_new_ret:NextNumber(-35, 35));
                    local v131 = workspace:Raycast(v130.Position, Vector3.new(0, -1500, 0), RockParams);
                    local v132;

                    if v131 then
                        local Part = PartCache:GetPart();
                        local v133 = Random_new_ret:NextNumber(3, 9);
                        local PointLight2 = Instance.new("PointLight");
                        PointLight2.Brightness = 3;
                        PointLight2.Shadows = true;
                        PointLight2.Range = 4;
                        PointLight2.Color = Color3_new_ret;
                        PointLight2.Parent = Part;
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanQuery = false;
                        Part.CastShadow = true;
                        Part.Size = vector.create(v133, v133, v133);
                        Part.CanTouch = false;

                        if GroundLooks[v131.Material] then
                            Part.Material = GroundLooks[v131.Material].Material;
                            Part.Color = GroundLooks[v131.Material].Color;
                        else
                            Part.Material = v131.Material;
                            Part.Color = v131.Instance.Color;
                        end;

                        Part.Transparency = 0;
                        local v134 = Random_new_ret:NextNumber(13.5, 18);
                        local v135 = v134 * 0.5;
                        Part.CFrame = CFrame.new(v131.Position - Vector3.new(0, 5, 0)) * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10));
                        TweenService:Create(Part, TweenInfo.new(v134, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            CFrame = v130 * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10))
                        }):Play();
                        local TweenInfo_new_ret5 = TweenInfo.new(v135, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                        local u136 = TweenService:Create(Part, TweenInfo_new_ret5, u48);
                        u136.Completed:Once(function() -- Line: 820
                            -- upvalues: PartCache (ref), Part (copy)
                            PartCache:ReturnPart(Part);
                        end);
                        local u137 = TweenService:Create(PointLight2, TweenInfo_new_ret5, u49);
                        task.delay(v135, function() -- Line: 824
                            -- upvalues: u136 (copy), u137 (copy)
                            if u136 ~= nil then
                                u136:Play();
                            end;

                            if u137 ~= nil then
                                u137:Play();
                            end;
                        end);
                        Debris.AddItem(PointLight2, v134);
                        v132 = i;
                    else
                        v132 = i;
                    end;
                end;

                local u138 = IronDragon.BCFlatLines:Clone();
                task.spawn(function() -- Line: 832
                    -- upvalues: u138 (copy), WorkspaceVFX (ref), U (ref), u30 (ref), workspace_CurrentCamera (ref), PreRender (ref)
                    local CFrame_new_ret3 = CFrame.new(0, 0, -170);
                    local CFrame_Angles_ret = CFrame.Angles(-1.5707963267948966, -0.2617993877991494, 1.5707963267948966);
                    u138.Parent = WorkspaceVFX;
                    local v139 = 0;

                    while v139 < 1.5 and (U ~= nil and (U.Parent ~= nil and (u30 ~= nil and (u30.Parent ~= nil and (u138 ~= nil and u138.Parent ~= nil))))) do
                        u138:PivotTo(workspace_CurrentCamera.CFrame * CFrame_new_ret3 * CFrame_Angles_ret);
                        v139 = v139 + PreRender:Wait();
                    end;
                end);
                task.spawn(function() -- Line: 843
                    -- upvalues: VFXService (ref), u138 (copy), Debris (ref)
                    VFXService.DTWait(0.5);

                    if u138 ~= nil and u138.Parent ~= nil then
                        for _, v in u138:QueryDescendants("Beam, Trail") do
                            if v:IsA("Beam") or v:IsA("Trail") then
                                VFXService.TweenBeamTransparency(v, 1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                            end;
                        end;

                        Debris.AddItem(u138, 1.3);
                    end;
                end);
                u74 = IronDragon.Domain2:Clone();
                u74:PivotTo(CFrame.new(0, -50000, 0));
                u74.Parent = WorkspaceVFX;
                task.spawn(function() -- Line: 857
                    -- upvalues: SetupTunnels (ref), u74 (ref)
                    SetupTunnels(u74);
                end);
                Debris.AddItem(v106, 3);
                Debris.AddItem(BlurEffect, 3);
                Debris.AddItem(v114, 37);
                Debris.AddItem(v115, 37);
                Debris.AddItem(v116, 37);
                Debris.AddItem(u74, 9);
            end);
            v31:GetMarkerReachedSignal("PassEvent"):Once(function() -- Line: 868
                -- upvalues: U (copy), u30 (ref), IronDragon (copy), WorkspaceVFX (ref), workspace_CurrentCamera (ref), PreRender (ref), VFXService (ref), Debris (ref)
                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    return;
                end;

                local u140 = IronDragon.BCFlatLines:Clone();
                u140:ScaleTo(3);
                task.spawn(function() -- Line: 872
                    -- upvalues: u140 (copy), WorkspaceVFX (ref), U (ref), u30 (ref), workspace_CurrentCamera (ref), PreRender (ref)
                    local CFrame_new_ret2 = CFrame.new(0, 0, -60);
                    local CFrame_Angles_ret = CFrame.Angles(-1.5707963267948966, -1.3089969389957472, 1.5707963267948966);
                    u140.Parent = WorkspaceVFX;
                    local v141 = 0;

                    while v141 < 1.5 and (U ~= nil and (U.Parent ~= nil and (u30 ~= nil and (u30.Parent ~= nil and (u140 ~= nil and u140.Parent ~= nil))))) do
                        u140:PivotTo(workspace_CurrentCamera.CFrame * CFrame_new_ret2 * CFrame_Angles_ret);
                        v141 = v141 + PreRender:Wait();
                    end;
                end);
                task.spawn(function() -- Line: 883
                    -- upvalues: VFXService (ref), u140 (copy), Debris (ref)
                    VFXService.DTWait(0.6);

                    if u140 ~= nil and u140.Parent ~= nil then
                        for _, v in u140:QueryDescendants("Beam") do
                            VFXService.TweenBeamTransparency(v, 0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                        end;

                        Debris.AddItem(u140, 0.9);
                    end;
                end);
                VFXService.DTWait(0.28);

                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    return;
                end;

                VFXService.ShakeCamera(0.565, 2.4, 29, 0.25, 0.25, 0.25, true, true);
            end);
            v31:GetMarkerReachedSignal("SkyEvent"):Once(function() -- Line: 897
                -- upvalues: U (copy), u30 (ref), VFXService (ref), IronDragon (copy), WorkspaceVFX (ref), Debris (ref), u74 (ref), TweenService (ref), u75 (ref)
                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    return;
                end;

                local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);

                if UprightCFrame.LookVector.Y ~= 0 and (UprightCFrame.LookVector.X ~= 0 or UprightCFrame.LookVector.Z ~= 0) then
                    UprightCFrame = CFrame.new(UprightCFrame.Position, UprightCFrame.Position + vector.create(UprightCFrame.LookVector.X, 0, UprightCFrame.LookVector.Z));
                end;

                local u142 = IronDragon.Shine2:Clone();
                u142.CFrame = UprightCFrame * CFrame.new(0, 500, 0) * CFrame.Angles(0, 0, 3.141592653589793);
                u142.Parent = WorkspaceVFX;
                task.delay(10, function() -- Line: 906
                    -- upvalues: u142 (copy), VFXService (ref), Debris (ref)
                    if u142 ~= nil and u142.Parent ~= nil then
                        for _, v in u142:QueryDescendants("Beam, ParticleEmitter") do
                            if v:IsA("Beam") then
                                VFXService.TweenBeamTransparency(v, 1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                            elseif v:IsA("ParticleEmitter") then
                                v.Enabled = false;
                            end;
                        end;

                        Debris.AddItem(u142, 4);
                    end;
                end);

                if u74 ~= nil and u74.Parent ~= nil then
                    u74:PivotTo(UprightCFrame * CFrame.new(0, 300, 0) * CFrame.Angles(-1.5707963267948966, 0, 0));
                    local TweenInfo_new_ret4 = TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                    local v143 = {
                        Transparency = 0
                    };
                    local v144 = {
                        Transparency = 0.01
                    };

                    for _, child in u74:GetChildren() do
                        if child:IsA("BasePart") then
                            if child.Transparency == 1 then
                                if child.Name == "Sparks" then
                                    child.Transparency = 1;
                                    TweenService:Create(child, TweenInfo_new_ret4, v143):Play();
                                end;
                            else
                                child.Transparency = 1;
                                TweenService:Create(child, TweenInfo_new_ret4, v144):Play();
                            end;
                        end;
                    end;

                    local Particles = u74.Particles;
                    task.spawn(function() -- Line: 935
                        -- upvalues: U (ref), u30 (ref), u74 (ref), Particles (copy), VFXService (ref)
                        local CFrame_new_ret2 = CFrame.new(0, 0, 0.017453292519943295);
                        local v145 = 0;

                        while v145 < 6 and (U ~= nil and (U.Parent ~= nil and (u30 ~= nil and (u30.Parent ~= nil and (u74 ~= nil and u74.Parent ~= nil))))) do
                            local v146 = Particles;
                            v146.CFrame = v146.CFrame * CFrame_new_ret2;
                            v145 = v145 + VFXService.DTWait(0.01);
                        end;
                    end);
                    task.spawn(function() -- Line: 944
                        -- upvalues: VFXService (ref), u74 (ref), TweenService (ref)
                        VFXService.DTWait(5.5);
                        local TweenInfo_new_ret5 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                        local v147 = {
                            Transparency = 1
                        };

                        if u74 ~= nil and u74.Parent ~= nil then
                            for _, v in u74:QueryDescendants("BasePart") do
                                if v:IsA("BasePart") then
                                    TweenService:Create(v, TweenInfo_new_ret5, v147):Play();
                                end;
                            end;
                        end;
                    end);
                end;

                for _, v in u75 do
                    if v then
                        v:Animate();
                    end;
                end;

                task.delay(6.6, function() -- Line: 962
                    -- upvalues: u75 (ref)
                    for _, v in u75 do
                        if v then
                            v:Destroy();
                        end;
                    end;

                    table.clear(u75);
                    u75 = nil;
                end);
            end);
            v31:GetMarkerReachedSignal("RotateEvent"):Once(function() -- Line: 973
                -- upvalues: U (copy), u30 (ref), VFXService (ref), IronDragon (copy), WorkspaceVFX (ref), BezierChargeEffect (ref), PreRender (ref), TweenService (ref), Debris (ref)
                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    return;
                end;

                VFXService.ShakeCamera(0, 9, 31, 0.115, 0.115, 0.115, true, true);
                task.spawn(function() -- Line: 976
                    -- upvalues: IronDragon (ref), WorkspaceVFX (ref), U (ref), u30 (ref), BezierChargeEffect (ref), VFXService (ref)
                    local NumberSequence_new_ret2 = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.8, 0), NumberSequenceKeypoint.new(1, 1) });
                    local v148 = {
                        Count = 1,
                        SpawnRadius = 11,
                        MinDuration = 0.25,
                        MaxDuration = 0.5,
                        Lifetime = 2.2,
                        ControlPointHeight = 5,
                        RandomControlOffset = 75,
                        SpawnDelay = 0.01,
                        SwirlStrength = 66,
                        ParticleTemplate = IronDragon.BezierTrail,
                        Parent = WorkspaceVFX,
                        EasingStyle = Enum.EasingStyle.Sine,
                        EasingDirection = Enum.EasingDirection.In,
                        TransparencySequence = NumberSequence_new_ret2
                    };
                    local CFrame_new_ret2 = CFrame.new(0, 15, 0);

                    for i = 1, 35 do
                        if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                            break;
                        end;

                        BezierChargeEffect.Create(U.Torso.CFrame * CFrame_new_ret2, v148);
                        VFXService.DTWait(0.1);
                        local _ = i;
                    end;
                end);
                local v149 = IronDragon.ScreenWind2:Clone();
                v149.Parent = u30.Camera;
                local u157 = {
                    Linear = function(p150) -- Line: 1010, Name: Linear
                        return p150;
                    end,

                    Quad = function(p151) -- Line: 1011, Name: Quad
                        return p151 ^ 2;
                    end,

                    Cubic = function(p152) -- Line: 1012, Name: Cubic
                        return p152 ^ 3;
                    end,

                    Quart = function(p153) -- Line: 1013, Name: Quart
                        return p153 ^ 4;
                    end,

                    Quint = function(p154) -- Line: 1014, Name: Quint
                        return p154 ^ 5;
                    end,

                    Sine = function(p155) -- Line: 1015, Name: Sine
                        return 1 - math.cos(p155 * 3.141592653589793 / 2);
                    end,

                    Exp = function(p156) -- Line: 1016, Name: Exp
                        return p156 == 0 and 0 or 2 ^ (10 * (p156 - 1));
                    end
                };

                local function ApplyEasing(p158, p159, p160) -- Line: 1019
                    if p160 == "In" then
                        return p159(p158);
                    end;

                    if p160 == "Out" then
                        return 1 - p159(1 - p158);
                    end;

                    if p160 ~= "InOut" then
                        return p158;
                    end;

                    if p158 < 0.5 then
                        return p159(p158 * 2) / 2;
                    end;

                    return 1 - p159((1 - p158) * 2) / 2;
                end;

                local u161 = {};
                local u162 = nil;

                local function MasterUpdate(p163) -- Line: 1038
                    -- upvalues: U (ref), u30 (ref), u162 (ref), u161 (copy), ApplyEasing (copy)
                    if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                        if u162 ~= nil then
                            u162:Disconnect();
                        end;

                        u162 = nil;

                        return;
                    end;

                    local os_clock_ret = os.clock();

                    for i = #u161, 1, -1 do
                        local v164 = u161[i];
                        local math_clamp_ret = math.clamp((os_clock_ret - v164.StartTime) / v164.Duration, 0, 1);
                        local v165 = ApplyEasing(math_clamp_ret, v164.EasingFunction, v164.EasingDirection);
                        local v166 = i;

                        for i2 = 1, #v164.StartKeypoints do
                            local Value = v164.StartKeypoints[i2].Value;
                            v164.NewKeypoints[i2] = NumberSequenceKeypoint.new(v164.StartKeypoints[i2].Time, Value + (v164.EndKeypoints[i2].Value - Value) * v165);
                            local _ = i2;
                        end;

                        v164.Beam.Transparency = NumberSequence.new(v164.NewKeypoints);

                        if math_clamp_ret >= 1 then
                            v164.Beam.Transparency = NumberSequence.new(v164.EndKeypoints);
                            table.remove(u161, v166);
                        end;
                    end;

                    if #u161 == 0 and u162 then
                        u162:Disconnect();
                        u162 = nil;
                    end;
                end;

                local function EnableBeamsV2(p167, p168, p169, p170, p171) -- Line: 1073
                    -- upvalues: u157 (copy), u161 (copy), u162 (ref), PreRender (ref), MasterUpdate (copy)
                    local v172 = p170 or "Out";
                    local v173 = u157[p169 or "Linear"] or u157.Linear;

                    if p167:IsA("Beam") then
                        local Keypoints = p167.Transparency.Keypoints;
                        local v174 = {};
                        local v175 = {};
                        local v176 = {};
                        local v177;

                        if typeof(p171) == "NumberSequence" then
                            v177 = p171.Keypoints or nil;
                        else
                            v177 = nil;
                        end;

                        for i, v in Keypoints do
                            v174[i] = NumberSequenceKeypoint.new(v.Time, 1);
                            local v178;

                            if typeof(p171) == "number" then
                                v178 = p171;
                            elseif v177 and v177[i] then
                                v178 = v177[i].Value;
                            else
                                v178 = v.Value;
                            end;

                            v175[i] = NumberSequenceKeypoint.new(v.Time, v178);
                            v176[i] = NumberSequenceKeypoint.new(v.Time, 1);
                        end;

                        p167.Transparency = NumberSequence.new(v174);
                        p167.Enabled = true;
                        local v179 = {
                            Beam = p167,
                            StartKeypoints = v174,
                            EndKeypoints = v175,
                            NewKeypoints = v176,
                            Duration = p168,
                            EasingFunction = v173,
                            EasingDirection = v172,
                            StartTime = os.clock()
                        };
                        table.insert(u161, v179);
                    end;

                    if not u162 and #u161 > 0 then
                        u162 = PreRender:Connect(MasterUpdate);
                    end;
                end;

                local Beam = v149.Beam;
                local Beam2 = v149.Beam2;
                local Position = v149.Position;
                local Orientation = v149.Orientation;
                local _ = Beam.Width0;
                local TextureSpeed = Beam.TextureSpeed;
                local TextureSpeed2 = Beam2.TextureSpeed;
                EnableBeamsV2(Beam, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                EnableBeamsV2(Beam2, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                Beam.TextureSpeed = Beam.TextureSpeed * -2;
                Beam2.TextureSpeed = Beam2.TextureSpeed * -2;
                local TweenInfo_new_ret4 = TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                local TweenInfo_new_ret5 = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenService:Create(v149, TweenInfo_new_ret5, {
                    Orientation = Vector3.new(0, 0, -20),
                    Position = Position + Vector3.new(0.45, -1, 0)
                }):Play();
                TweenService:Create(Beam, TweenInfo_new_ret4, {
                    TextureSpeed = -TextureSpeed / 2
                }):Play();
                TweenService:Create(Beam2, TweenInfo_new_ret4, {
                    TextureSpeed = -TextureSpeed2 / 2
                }):Play();
                VFXService.DTWait(0.25);

                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    if u162 ~= nil then
                        u162:Disconnect();
                    end;

                    u162 = nil;

                    return;
                end;

                local Transparency = Beam.Transparency;
                EnableBeamsV2(Beam, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 1);
                EnableBeamsV2(Beam, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 1);
                VFXService.DTWait(0.35);

                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    if u162 ~= nil then
                        u162:Disconnect();
                    end;

                    u162 = nil;

                    return;
                end;

                local TweenInfo_new_ret6 = TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                Beam.TextureSpeed = TextureSpeed * 3;
                Beam2.TextureSpeed = TextureSpeed2 * 3;
                v149.Position = Position + Vector3.new(0, -0.5, 0);
                EnableBeamsV2(Beam, 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, Transparency);
                EnableBeamsV2(Beam2, 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, Transparency);
                TweenService:Create(v149, TweenInfo_new_ret5, {
                    Orientation = Orientation + Vector3.new(0, 0, 15),
                    Position = Position + Vector3.new(-0.5, 0.5, 0)
                }):Play();
                TweenService:Create(Beam, TweenInfo_new_ret6, {
                    TextureSpeed = TextureSpeed / 3
                }):Play();
                TweenService:Create(Beam2, TweenInfo_new_ret6, {
                    TextureSpeed = TextureSpeed2 / 3
                }):Play();
                VFXService.DTWait(0.35);

                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    if u162 ~= nil then
                        u162:Disconnect();
                    end;

                    u162 = nil;

                    return;
                end;

                EnableBeamsV2(Beam, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 1);
                EnableBeamsV2(Beam, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 1);
                VFXService.DTWait(0.4);

                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    if u162 ~= nil then
                        u162:Disconnect();
                    end;

                    u162 = nil;

                    return;
                end;

                Beam.TextureSpeed = -TextureSpeed;
                Beam2.TextureSpeed = -TextureSpeed2;
                TweenService:Create(v149, TweenInfo_new_ret5, {
                    Orientation = Orientation,
                    Position = Position
                }):Play();
                EnableBeamsV2(Beam, 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, Transparency);
                EnableBeamsV2(Beam2, 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, Transparency);
                VFXService.DTWait(0.5);

                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    if u162 ~= nil then
                        u162:Disconnect();
                    end;

                    u162 = nil;

                    return;
                end;

                VFXService.EndCameraShake();
                VFXService.ShakeCamera(0, 0.96, 31, 0.165, 0.165, 0.15, true, true);
                local TweenInfo_new_ret7 = TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenService:Create(v149, TweenInfo_new_ret5, {
                    Orientation = Orientation + Vector3.new(0, 0, -35),
                    Position = Position + Vector3.new(-0.5, -1, 0)
                }):Play();
                TweenService:Create(Beam, TweenInfo_new_ret7, {
                    TextureSpeed = -TextureSpeed * 1.5
                }):Play();
                TweenService:Create(Beam2, TweenInfo_new_ret7, {
                    TextureSpeed = -TextureSpeed2 * 1.5
                }):Play();
                VFXService.DTWait(0.65);

                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    if u162 ~= nil then
                        u162:Disconnect();
                    end;

                    u162 = nil;

                    return;
                end;

                local v180 = {
                    TextureSpeed = -0.2,
                    Width0 = 1.5,
                    Width1 = 1.5
                };
                TweenService:Create(v149, TweenInfo_new_ret5, {
                    Orientation = Orientation,
                    Position = Position
                }):Play();
                VFXService.TweenBeamTransparency(Beam, 2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out, 1);
                VFXService.TweenBeamTransparency(Beam2, 2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out, 1);
                TweenService:Create(Beam, TweenInfo_new_ret7, v180):Play();
                TweenService:Create(Beam2, TweenInfo_new_ret7, v180):Play();
                task.delay(2.1, function() -- Line: 1215
                    -- upvalues: u162 (ref)
                    if u162 ~= nil then
                        u162:Disconnect();
                    end;

                    u162 = nil;
                end);
                Debris.AddItem(v149, 2.1);
            end);
            v31:GetMarkerReachedSignal("BeamEvent"):Once(function() -- Line: 1224
                -- upvalues: U (copy), u30 (ref), IronDragon (copy), WorkspaceVFX (ref), TweenService (ref), Debris (ref)
                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    return;
                end;

                local v181 = IronDragon.AnotherBeam:Clone();
                v181:PivotTo(CFrame.new(U.Torso.Position - Vector3.new(0, 50, 0)));
                local TweenInfo_new_ret4 = TweenInfo.new(3, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
                v181.Parent = WorkspaceVFX;
                local v182 = {
                    Width0 = 0,
                    Width1 = 0
                };

                for _, v in v181:QueryDescendants("Beam") do
                    TweenService:Create(v, TweenInfo_new_ret4, v182):Play();
                end;

                Debris.AddItem(v181, 3.1);
            end);
            v31:GetMarkerReachedSignal("DomainEvent"):Once(function() -- Line: 1237
                -- upvalues: U (copy), u30 (ref), IronDragon (copy), WorkspaceVFX (ref), VFXService (ref), Debris (ref), TweenService (ref), PreRender (ref)
                if U == nil or (U.Parent == nil or (u30 == nil or u30.Parent == nil)) then
                    return;
                end;

                local u183 = IronDragon.ArmAura:Clone();
                u183.Attach.Part0 = U["Left Arm"];
                u183.Parent = WorkspaceVFX;
                local u184 = IronDragon.RootBeams:Clone();
                local Attach = u184.Attach;
                Attach.Part0 = U.HumanoidRootPart;
                u184.Parent = WorkspaceVFX;
                VFXService.CreateBind(U, "IronDragonAimVFX", function() -- Line: 1246
                    -- upvalues: u183 (copy), Debris (ref), u184 (copy), Attach (copy), TweenService (ref), VFXService (ref)
                    if u183 ~= nil and u183.Parent ~= nil then
                        u183.Attach:Destroy();
                        u183.Anchored = true;

                        for _, child in u183.A:GetChildren() do
                            if child:IsA("ParticleEmitter") then
                                child.Enabled = false;
                            end;
                        end;

                        Debris.AddItem(u183, 2.5);
                    end;

                    if u184 ~= nil and (u184.Parent ~= nil and not u184:GetAttribute("D")) then
                        Attach:Destroy();
                        u184.Anchored = true;
                        task.spawn(function() -- Line: 1258
                            -- upvalues: u184 (ref), TweenService (ref), VFXService (ref), Debris (ref)
                            local TweenInfo_new_ret4 = TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);

                            for _, v in u184:QueryDescendants("Beam") do
                                TweenService:Create(v, TweenInfo_new_ret4, {
                                    Brightness = 2,
                                    TextureSpeed = v.TextureSpeed * 3
                                }):Play();
                            end;

                            VFXService.DTWait(1);

                            if u184 ~= nil and u184.Parent ~= nil then
                                for _, v in u184:QueryDescendants("Beam") do
                                    VFXService.TweenBeamTransparency(v, 1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                                end;

                                Debris.AddItem(u184, 1.2);
                            end;
                        end);
                    end;
                end);
                task.spawn(function() -- Line: 1273
                    -- upvalues: PreRender (ref), u184 (copy), Attach (copy)
                    while true do
                        local v185 = PreRender:Wait();

                        if u184 == nil or (u184.Parent == nil or (Attach == nil or Attach.Parent == nil)) then
                            break;
                        end;

                        local v186 = Attach;
                        v186.C0 = v186.C0 * CFrame.Angles(0, 1.5 * v185, 0);
                    end;
                end);
                task.delay(3, function() -- Line: 1283
                    -- upvalues: u184 (copy), TweenService (ref), VFXService (ref), Debris (ref)
                    if u184 ~= nil and (u184.Parent ~= nil and not u184:GetAttribute("D")) then
                        u184:SetAttribute("D", true);
                        task.spawn(function() -- Line: 1286
                            -- upvalues: u184 (ref), TweenService (ref), VFXService (ref), Debris (ref)
                            local TweenInfo_new_ret4 = TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);

                            for _, v in u184:QueryDescendants("Beam") do
                                TweenService:Create(v, TweenInfo_new_ret4, {
                                    Brightness = 2,
                                    TextureSpeed = v.TextureSpeed * 3
                                }):Play();
                            end;

                            VFXService.DTWait(1);

                            if u184 ~= nil and u184.Parent ~= nil then
                                for _, v in u184:QueryDescendants("Beam") do
                                    VFXService.TweenBeamTransparency(v, 1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                                end;

                                Debris.AddItem(u184, 1.2);
                            end;
                        end);
                    end;
                end);
            end);
        end;

        task.delay(20, function() -- Line: 1305
            -- upvalues: u51 (ref), u38 (copy)
            if u51 ~= nil then
                u51:Disconnect();
            end;

            u51 = nil;

            if u38 ~= nil and u38.Parent ~= nil then
                u38:Destroy();
            end;
        end);
    end,

    IronDragonBeam = function(p187) -- Line: 1317, Name: IronDragonBeam
        -- upvalues: Assets (copy), VFXService (copy), WorkspaceVFX (copy), TweenService (copy), Debris (copy)
        local U = p187.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v188 = Assets.Particles.Shinji.IronDragon.AnotherBeam:Clone();
        local Position = U.Torso.Position;
        local v189 = VFXService.FindGroundPosition(Position, 3000);

        if v189 then
            v188.b1.Position = v189.Position;
            v188.b2.Position = Position + Vector3.new(0, 500, 0);
            local TweenInfo_new_ret = TweenInfo.new(3, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
            v188.Parent = WorkspaceVFX;
            local v190 = {
                Width0 = 0,
                Width1 = 0
            };

            for _, v in v188:QueryDescendants("Beam") do
                TweenService:Create(v, TweenInfo_new_ret, v190):Play();
            end;

            Debris.AddItem(v188, 3.1);
        end;
    end,

    IronDragonUp = function(p191) -- Line: 1338, Name: IronDragonUp
        -- upvalues: VFXService (copy), Players (copy), u1 (ref), RunService (copy), TweenService (copy), Assets (copy), WorkspaceVFX (copy), BezierChargeEffect (copy), Debris (copy), GroundLooks (copy), Random_new_ret (copy), RockParams (copy), PartCache (copy), SFXService (copy), u2 (ref)
        local U = p191.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local F = p191.F;
        local CFrameValue = Instance.new("CFrameValue");
        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        CFrameValue.Value = UprightCFrame;
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(U);

        if U == u1 then
            local os_clock_ret = os.clock();
            local u192 = "IronDragonUp" .. os_clock_ret;
            RunService:BindToRenderStep(u192, Enum.RenderPriority.Camera.Value - 1, function() -- Line: 1355
                -- upvalues: U (copy), RunService (ref), u192 (copy), os_clock_ret (copy), UprightCFrame (copy), F (copy), TweenService (ref), PlayerFromCharacter (copy), VFXService (ref)
                if U == nil or U.Parent == nil then
                    RunService:UnbindFromRenderStep(u192);

                    return;
                end;

                local v193 = (os.clock() - os_clock_ret) / 1.1;
                local math_min_ret = math.min(v193, 1);
                local v194 = UprightCFrame:Lerp(F, TweenService:GetValue(math_min_ret, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));

                if PlayerFromCharacter and PlayerFromCharacter.Parent then
                    VFXService.PushTargetCFrame(PlayerFromCharacter, v194);
                end;

                U:PivotTo(v194);

                if math_min_ret >= 1 then
                    RunService:UnbindFromRenderStep(u192);
                end;
            end);
        else
            task.spawn(function() -- Line: 1371
                -- upvalues: TweenService (ref), CFrameValue (copy), F (copy), U (copy), PlayerFromCharacter (copy), VFXService (ref)
                local TweenInfo_new_ret = TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                task.wait(0.2);
                local v195 = TweenService:Create(CFrameValue, TweenInfo_new_ret, {
                    Value = F
                });
                local u196 = nil;
                v195.Completed:Once(function() -- Line: 1376
                    -- upvalues: u196 (ref)
                    u196 = true;
                end);
                v195:Play();

                while U ~= nil and (U.Parent ~= nil and not u196) do
                    local Value = CFrameValue.Value;

                    if PlayerFromCharacter and PlayerFromCharacter.Parent then
                        VFXService.PushTargetCFrame(PlayerFromCharacter, Value);
                    end;

                    U:PivotTo(Value);
                    task.wait();
                end;

                if U ~= nil and U.Parent ~= nil then
                    local Value = CFrameValue.Value;

                    if PlayerFromCharacter and PlayerFromCharacter.Parent then
                        VFXService.PushTargetCFrame(PlayerFromCharacter, Value);
                    end;

                    U:PivotTo(Value);
                end;
            end);
        end;

        if U == u1 then
            local Color3_new_ret = Color3.new(0, 0.682353, 1);
            local v197 = {
                Brightness = 0
            };
            local v198 = {
                Transparency = 1
            };

            for i = 1, 15 do
                local v199 = UprightCFrame * CFrame.new(Random_new_ret:NextNumber(-22, 22), Random_new_ret:NextNumber(455, 720), Random_new_ret:NextNumber(-22, 22));
                local v200 = workspace:Raycast(v199.Position, Vector3.new(0, -1000, 0), RockParams);
                local v201;

                if v200 then
                    local Part = PartCache:GetPart();
                    local v202 = Random_new_ret:NextNumber(3, 9);
                    local PointLight = Instance.new("PointLight");
                    PointLight.Brightness = 3;
                    PointLight.Shadows = true;
                    PointLight.Range = 4;
                    PointLight.Color = Color3_new_ret;
                    PointLight.Parent = Part;
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.CastShadow = true;
                    Part.Size = vector.create(v202, v202, v202);

                    if GroundLooks[v200.Material] then
                        Part.Material = GroundLooks[v200.Material].Material;
                        Part.Color = GroundLooks[v200.Material].Color;
                    else
                        Part.Material = v200.Material;
                        Part.Color = v200.Instance.Color;
                    end;

                    Part.Transparency = 0;
                    local v203 = Random_new_ret:NextNumber(1.2, 1.6);
                    local v204 = v203 * 0.5;
                    Part.CFrame = CFrame.new(v200.Position - Vector3.new(0, 5, 0)) * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10));
                    TweenService:Create(Part, TweenInfo.new(v203, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        CFrame = v199 * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10))
                    }):Play();
                    local TweenInfo_new_ret = TweenInfo.new(v204, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                    local u205 = TweenService:Create(Part, TweenInfo_new_ret, v198);
                    u205.Completed:Once(function() -- Line: 1728
                        -- upvalues: PartCache (ref), Part (copy)
                        PartCache:ReturnPart(Part);
                    end);
                    local u206 = TweenService:Create(PointLight, TweenInfo_new_ret, v197);
                    task.delay(v204, function() -- Line: 1732
                        -- upvalues: u205 (copy), u206 (copy)
                        if u205 ~= nil then
                            u205:Play();
                        end;

                        if u206 ~= nil then
                            u206:Play();
                        end;
                    end);
                    Debris.AddItem(PointLight, v203);
                    v201 = i;
                else
                    v201 = i;
                end;
            end;

            for _, child in U:GetChildren() do
                if child:GetAttribute("ShinjiAura") then
                    for _, v in child:QueryDescendants("ParticleEmitter, Beam, PointLight") do
                        v.Enabled = false;
                    end;
                end;
            end;

            return;
        end;

        local IronDragon = Assets.Particles.Shinji.IronDragon;
        task.spawn(function() -- Line: 1404
            -- upvalues: IronDragon (copy), WorkspaceVFX (ref), U (copy), BezierChargeEffect (ref), VFXService (ref)
            local NumberSequence_new_ret = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.8, 0), NumberSequenceKeypoint.new(1, 1) });
            local v207 = {
                Count = 1,
                SpawnRadius = 11,
                MinDuration = 0.25,
                MaxDuration = 0.5,
                Lifetime = 2.2,
                ControlPointHeight = 5,
                RandomControlOffset = 75,
                SpawnDelay = 0.01,
                SwirlStrength = 66,
                ParticleTemplate = IronDragon.BezierTrail,
                Parent = WorkspaceVFX,
                EasingStyle = Enum.EasingStyle.Sine,
                EasingDirection = Enum.EasingDirection.In,
                TransparencySequence = NumberSequence_new_ret
            };
            local CFrame_new_ret = CFrame.new(0, 15, 0);

            for i = 1, 35 do
                if U == nil or U.Parent == nil then
                    break;
                end;

                BezierChargeEffect.Create(U.Torso.CFrame * CFrame_new_ret, v207);
                VFXService.DTWait(0.1);
                local _ = i;
            end;
        end);
        local u208 = IronDragon.Floor2:Clone();
        u208.Anchored = true;
        u208.CFrame = UprightCFrame;
        u208.Parent = WorkspaceVFX;
        u208.A:Emit(5);
        u208.B:Emit(5);
        task.delay(1, function() -- Line: 1440
            -- upvalues: u208 (copy), Debris (ref)
            if u208 ~= nil and u208.Parent ~= nil then
                for _, v in u208:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;

                Debris.AddItem(u208, 2);
            end;
        end);
        local v209 = IronDragon.GroundSmoke:Clone();
        v209.CFrame = UprightCFrame * CFrame.new(0, -2.85, 0);
        v209.Parent = WorkspaceVFX;
        local v210 = VFXService.FindGroundPosition(v209.Position + Vector3.new(0, 5, 0), 50);

        if v210 then
            local v211;

            if GroundLooks[v210.Material] then
                v211 = GroundLooks[v210.Material].Sequence;
            else
                v211 = ColorSequence.new(v210.Instance.Color);
            end;

            for _, v in v209:QueryDescendants("ParticleEmitter") do
                if v.Name == "Smoke" then
                    v.Color = v211;
                end;
            end;
        else
            for _, v in v209:QueryDescendants("ParticleEmitter") do
                if v.Name == "Smoke" then
                    v:Destroy();
                end;
            end;
        end;

        VFXService.EmitParticlesInInstance(v209);
        task.spawn(function() -- Line: 1465
            -- upvalues: VFXService (ref), U (copy), IronDragon (copy), Debris (ref)
            VFXService.DTWait(0.1);

            if U == nil or U.Parent == nil then
                return;
            end;

            local v212 = IronDragon.Aura_Part:Clone();
            v212.Attach.Part0 = U.Torso;
            VFXService.DTWait(5.3);

            if U == nil or U.Parent == nil then
                return;
            end;

            for _, v in v212:QueryDescendants("ParticleEmitter") do
                v.Enabled = false;
            end;

            Debris.AddItem(v212, 3.75);
        end);
        local u213 = {};

        for _, v in {
            U["Right Arm"],
            U["Left Arm"],
            U["Right Leg"],
            U["Left Leg"]
        } do
            local v214 = IronDragon.TrailArm:Clone();
            v214.Attach.Part0 = v;
            v214.Parent = WorkspaceVFX;
            table.insert(u213, v214);
        end;

        task.spawn(function() -- Line: 1484
            -- upvalues: VFXService (ref), U (copy), u213 (ref), Debris (ref)
            VFXService.DTWait(1);

            if U == nil or U.Parent == nil then
                return;
            end;

            for _, v in u213 do
                if v ~= nil and v.Parent ~= nil then
                    VFXService.TweenBeamTransparency(v.Water1_1, 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                    VFXService.TweenBeamTransparency(v.Water2_1, 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                    VFXService.TweenBeamTransparency(v.Water3_1, 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                    Debris.AddItem(v, 1.1);
                end;
            end;

            u213 = nil;
        end);
        local v215 = IronDragon.CloudFX:Clone();

        for _, v in v215:QueryDescendants("ParticleEmitter") do
            v.Lifetime = NumberRange.new(v.Lifetime.Min * 7, v.Lifetime.Max * 7);
        end;

        local v216 = IronDragon.CloudFX:Clone();

        for _, v in v216:QueryDescendants("ParticleEmitter") do
            v.Lifetime = NumberRange.new(v.Lifetime.Min * 5, v.Lifetime.Max * 5);
        end;

        local v217 = IronDragon.CloudFX:Clone();

        for _, v in v217:QueryDescendants("ParticleEmitter") do
            v.Lifetime = NumberRange.new(v.Lifetime.Min * 9, v.Lifetime.Max * 9);
        end;

        local CFrame_new_ret = CFrame.new(0, 700, 0);
        v215:PivotTo(UprightCFrame * CFrame.new(0, 200, 0));
        v216:PivotTo(UprightCFrame * CFrame.new(0, 100, 0));
        v217:PivotTo(UprightCFrame * CFrame_new_ret);
        v215.Parent = WorkspaceVFX;
        v216.Parent = WorkspaceVFX;
        v217.Parent = WorkspaceVFX;
        local u218 = IronDragon.SkyBackground2Out:Clone();
        local v219 = UprightCFrame * CFrame_new_ret * CFrame.Angles(0, 0, 3.141592653589793);
        u218:PivotTo(v219);
        local TweenInfo_new_ret = TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);

        for _, child in u218.SkyBackground.SurfaceGui:GetChildren() do
            local ImageTransparency = child.ImageTransparency;
            child.ImageTransparency = 1;
            TweenService:Create(child, TweenInfo_new_ret, {
                ImageTransparency = ImageTransparency
            }):Play();
        end;

        u218.Parent = WorkspaceVFX;
        TweenService:Create(u218.SkyBackground, TweenInfo.new(60, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            CFrame = v219 * CFrame.Angles(0, 3.141592653589793, 0)
        }):Play();
        VFXService.EmitParticlesInInstance(v215);
        VFXService.EmitParticlesInInstance(v216);
        VFXService.EmitParticlesInInstance(v217);
        VFXService.EmitParticlesInInstance(u218);
        local TweenInfo_new_ret2 = TweenInfo.new(3.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local u220 = {
            ImageTransparency = 1
        };
        task.delay(20, function() -- Line: 1533
            -- upvalues: u218 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u220 (copy), Debris (ref)
            if u218 ~= nil and u218.Parent ~= nil then
                for _, v in u218:QueryDescendants("ImageLabel, PointLight") do
                    if v:IsA("ImageLabel") then
                        TweenService:Create(v, TweenInfo_new_ret2, u220):Play();
                    else
                        TweenService:Create(v, TweenInfo_new_ret2, {
                            Brightness = 0
                        }):Play();
                    end;
                end;

                Debris.AddItem(u218, 3.6);
            end;
        end);
        local Color3_new_ret = Color3.new(0, 0.682353, 1);
        local v221 = {
            Transparency = 1
        };
        local v222 = {
            Brightness = 0
        };

        for i = 1, 15 do
            local v223 = UprightCFrame * CFrame.new(Random_new_ret:NextNumber(-35, 35), Random_new_ret:NextNumber(175, 875), Random_new_ret:NextNumber(-35, 35));
            local v224 = workspace:Raycast(v223.Position, Vector3.new(0, -1500, 0), RockParams);
            local v225;

            if v224 then
                local _ = v224.Instance;
                local Part = PartCache:GetPart();
                local v226 = Random_new_ret:NextNumber(3, 9);
                local PointLight = Instance.new("PointLight");
                PointLight.Brightness = 3;
                PointLight.Shadows = true;
                PointLight.Range = 4;
                PointLight.Color = Color3_new_ret;
                PointLight.Parent = Part;
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = true;
                Part.Size = vector.create(v226, v226, v226);

                if GroundLooks[v224.Material] then
                    Part.Material = GroundLooks[v224.Material].Material;
                    Part.Color = GroundLooks[v224.Material].Color;
                else
                    Part.Material = v224.Material;
                    Part.Color = v224.Instance.Color;
                end;

                Part.Transparency = 0;
                local v227 = Random_new_ret:NextNumber(8, 13);
                local v228 = v227 * 0.5;
                Part.CFrame = CFrame.new(v224.Position - Vector3.new(0, 5, 0)) * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10));
                TweenService:Create(Part, TweenInfo.new(v227, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    CFrame = v223 * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10))
                }):Play();
                local TweenInfo_new_ret3 = TweenInfo.new(v228, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                local u229 = TweenService:Create(Part, TweenInfo_new_ret3, v221);
                u229.Completed:Once(function() -- Line: 1585
                    -- upvalues: PartCache (ref), Part (copy)
                    PartCache:ReturnPart(Part);
                end);
                local u230 = TweenService:Create(PointLight, TweenInfo_new_ret3, v222);
                task.delay(v228, function() -- Line: 1589
                    -- upvalues: u229 (copy), u230 (copy)
                    if u229 ~= nil then
                        u229:Play();
                    end;

                    if u230 ~= nil then
                        u230:Play();
                    end;
                end);
                Debris.AddItem(PointLight, v227);
                v225 = i;
            else
                v225 = i;
            end;
        end;

        for i = 1, 15 do
            local v231 = UprightCFrame * CFrame.new(Random_new_ret:NextNumber(-35, 35), Random_new_ret:NextNumber(175, 875), Random_new_ret:NextNumber(-35, 35));
            local v232 = workspace:Raycast(v231.Position, Vector3.new(0, -1500, 0), RockParams);
            local v233;

            if v232 then
                local Part = PartCache:GetPart();
                local v234 = Random_new_ret:NextNumber(3, 9);
                local PointLight = Instance.new("PointLight");
                PointLight.Brightness = 3;
                PointLight.Shadows = true;
                PointLight.Range = 4;
                PointLight.Color = Color3_new_ret;
                PointLight.Parent = Part;
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CastShadow = true;
                Part.Size = vector.create(v234, v234, v234);
                Part.CanTouch = false;

                if GroundLooks[v232.Material] then
                    Part.Material = GroundLooks[v232.Material].Material;
                    Part.Color = GroundLooks[v232.Material].Color;
                else
                    Part.Material = v232.Material;
                    Part.Color = v232.Instance.Color;
                end;

                Part.Transparency = 0;
                local v235 = Random_new_ret:NextNumber(13.5, 18);
                local v236 = v235 * 0.5;
                Part.CFrame = CFrame.new(v232.Position - Vector3.new(0, 5, 0)) * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10));
                TweenService:Create(Part, TweenInfo.new(v235, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    CFrame = v231 * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10))
                }):Play();
                local TweenInfo_new_ret3 = TweenInfo.new(v236, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                local u237 = TweenService:Create(Part, TweenInfo_new_ret3, v221);
                u237.Completed:Once(function() -- Line: 1628
                    -- upvalues: PartCache (ref), Part (copy)
                    PartCache:ReturnPart(Part);
                end);
                local u238 = TweenService:Create(PointLight, TweenInfo_new_ret3, v222);
                task.delay(v236, function() -- Line: 1632
                    -- upvalues: u237 (copy), u238 (copy)
                    if u237 ~= nil then
                        u237:Play();
                    end;

                    if u238 ~= nil then
                        u238:Play();
                    end;
                end);
                Debris.AddItem(PointLight, v235);
                v233 = i;
            else
                v233 = i;
            end;
        end;

        local v239 = UprightCFrame.Position + Vector3.new(0, 0.5, 0);
        local v240 = VFXService.FindGroundPosition(v239, 30);
        local Tile = VFXService.GetTile(v239);
        local v241 = {};
        VFXService.GetCircularRocksProperties(v241, UprightCFrame * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 25, 35 }, 7, { 13, 16 }, { 8.5, 11 }, { 7, 9 }, 0, 0, 0, { "Grow", "Sink", 0.3 }, 5, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0, 0.1 }, nil, nil, 1.875);
        VFXService.GetCircularRocksProperties(v241, UprightCFrame * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 33, 44 }, 6, { 14, 19 }, { 9.5, 11.5 }, { 7, 9 }, 0, 0, 0, { "Grow", "Sink", 0.3 }, 5, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0, 0.14 }, nil, nil, 1.875);
        VFXService.GetCircularRocksProperties(v241, UprightCFrame * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 44, 57 }, 7, { 19, 26 }, { 13, 16 }, { 11, 14 }, 0, 0, 0, { "Grow", "Sink", 0.3 }, 5, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0, 0.14 }, nil, nil, 1.875);
        VFXService.GetCircularRocksProperties(v241, UprightCFrame * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 52, 62 }, 6, { 26, 36 }, { 16, 19 }, { 11, 14 }, 0, 0, 0, { "Grow", "Sink", 0.3 }, 5, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0, 0.14 }, nil, nil, 1.875);
        VFXService.GetCircularRocksProperties(v241, UprightCFrame * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 57, 68 }, 6, { 26, 36 }, { 16, 19 }, { 11, 14 }, 0, 0, 0, { "Grow", "Sink", 0.3 }, 5, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0, 0.14 }, nil, nil, 1.875);
        VFXService.ApplyCircularRocksProperties(v241);
        VFXService.Crater.FlyingRocksSimulated({
            Direction = "Up",
            Amount = 15,
            MinSize = Vector3.new(2.2, 2.2, 2.2),
            MaxSize = Vector3.new(5.4, 5.4, 5.4),
            SpeedMin = 110,
            SpeedMax = 150,
            SpreadAngle = 75,
            Lifetime = 5,
            Bounciness = 0.2,
            Friction = 0.25,
            Origin = UprightCFrame,
            Gravity = workspace.Gravity
        });
        VFXService.DestroyTile(Tile);

        if v240 then
            local v242;

            if GroundLooks[v240.Material] then
                v242 = GroundLooks[v240.Material].Sequence;
            else
                v242 = ColorSequence.new(v240.Instance.Color);
            end;

            local v243 = IronDragon.Jump:Clone();

            for _, v in v243:QueryDescendants("ParticleEmitter") do
                if v.Name == "Smoke" then
                    v.Color = v242;
                end;
            end;

            v243.Position = v240.Position + Vector3.new(0, 0.5, 0);
            local v244 = IronDragon.JumpRing:Clone();
            v244.Position = v243.Position - Vector3.new(0, 5, 0);
            v243.Parent = WorkspaceVFX;
            v244.Parent = WorkspaceVFX;
            SFXService.PlaySoundInInstance(v243, "DracoMeteorJump");
            VFXService.EmitParticlesInInstance(v243);
            TweenService:Create(v244, TweenInfo.new(0.625, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                Size = Vector3.new(200, 4, 200),
                Transparency = 1,
                Position = v244.Position + Vector3.new(0, 60, 0)
            }):Play();
            Debris.AddItem(v243, 5);
            Debris.AddItem(v244, 5);
        end;

        if (UprightCFrame.Position - u2.Position).Magnitude <= 80 then
            VFXService.ShakeCamera(0, 0.75, 40, 0.45, 0.45, 0.45);
        end;

        Debris.AddItem(v209, 3);
        Debris.AddItem(v215, 37);
        Debris.AddItem(v216, 37);
        Debris.AddItem(v217, 37);
    end,

    IronDragonLaunch = function(p245) -- Line: 1750, Name: IronDragonLaunch
        -- upvalues: Players (copy), TweenService (copy), VFXService (copy), Assets (copy), GroundLooks (copy), SFXService (copy), WorkspaceVFX (copy), Debris (copy), Random_new_ret (copy), MeshEmit (copy), BeamEmit (copy), u2 (ref), u1 (ref), BeamLightning (copy)
        local U = p245.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local F = p245.F;
        local Vector3Value = Instance.new("Vector3Value");
        local Position = U.HumanoidRootPart.Position;
        Vector3Value.Value = Position;
        local v246;

        if p245.N then
            v246 = (CFrame.new(Vector3Value.Value, F) * CFrame.Angles(1.5707963267948966, 0, 0)).LookVector;
        else
            v246 = U.HumanoidRootPart.CFrame.LookVector;
        end;

        local u247 = v246 == Vector3.new(0, 0, 0) and Vector3.new(0, 0, 0.001) or v246;
        local u248 = nil;
        local T = p245.T;
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(U);
        task.spawn(function() -- Line: 1771
            -- upvalues: TweenService (ref), Vector3Value (copy), T (copy), F (copy), u248 (ref), U (copy), VFXService (ref), Assets (ref), GroundLooks (ref), SFXService (ref), WorkspaceVFX (ref), Debris (ref), u247 (ref), Random_new_ret (ref), MeshEmit (ref), BeamEmit (ref), u2 (ref), u1 (ref), PlayerFromCharacter (copy)
            local v249 = TweenService:Create(Vector3Value, TweenInfo.new(T, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                Value = F
            });
            v249.Completed:Once(function() -- Line: 1773
                -- upvalues: u248 (ref), U (ref), VFXService (ref), Assets (ref), F (ref), GroundLooks (ref), SFXService (ref), WorkspaceVFX (ref), Debris (ref), u247 (ref), Random_new_ret (ref), TweenService (ref), MeshEmit (ref), BeamEmit (ref), u2 (ref), u1 (ref)
                u248 = true;

                if U ~= nil and U.Parent ~= nil then
                    local Configuration = Instance.new("Configuration");
                    Configuration.Name = "ContinueDragon";
                    Configuration.Parent = U;
                    Configuration:Destroy();
                    VFXService.DestroyBind(U, "IronDragonFallLoop", true);
                    local Drill = Assets.Particles.Shinji.IronDragon.Drill;
                    local v250 = VFXService.FindGroundPosition(F + Vector3.new(0, 5, 0), 100);

                    if v250 then
                        local u251 = Drill.Drill:Clone();
                        local v252 = not GroundLooks[v250.Material] and ColorSequence.new(v250.Instance.Color) or GroundLooks[v250.Material].Sequence;
                        local CFrame_new_ret = CFrame.new(v250.Position + Vector3.new(0, 1.25, 0));
                        local CFrame_Angles_ret = CFrame.Angles(-1.5707963267948966, 0, 0);
                        u251:PivotTo(CFrame_new_ret);
                        SFXService.PlaySoundAtCFrame(CFrame_new_ret, "DracoMeteorImpact");
                        u251.Parent = WorkspaceVFX;
                        VFXService.EmitParticlesInInstance(u251, v252);
                        task.delay(0.7, function() -- Line: 1793
                            -- upvalues: u251 (copy)
                            if u251 ~= nil and u251.Parent ~= nil then
                                for _, v in u251:QueryDescendants("ParticleEmitter, Beam") do
                                    v.Enabled = false;
                                end;
                            end;
                        end);
                        Debris.AddItem(u251, 4);
                        local v253 = CFrame.new(F, F + u247) * CFrame.new(17, -3, 0);
                        local CFrame_new_ret2 = CFrame.new(0, -80, 0);
                        local v254 = Drill.BeamSet:Clone();
                        v254:PivotTo(v253 * CFrame.Angles(0, Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), 0));
                        local TweenInfo_new_ret = TweenInfo.new(0.725, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                        v254.Parent = WorkspaceVFX;
                        TweenService:Create(v254.Main, TweenInfo_new_ret, {
                            CFrame = v254.Main.CFrame * CFrame_new_ret2
                        }):Play();
                        TweenService:Create(v254.Main.A, TweenInfo_new_ret, {
                            Orientation = v254.Main.A.Orientation + Vector3.new(0, 1080, 0)
                        }):Play();
                        local v255 = {
                            Width0 = 0,
                            Width1 = 0
                        };

                        for _, v in v254:QueryDescendants("Beam") do
                            TweenService:Create(v, TweenInfo_new_ret, v255):Play();
                        end;

                        local WindFlash = Drill.WindFlash;
                        local WindSwirl = Drill.WindSwirl;
                        local BlueSwirl = Drill.BlueSwirl;
                        local DrillingMesh = Drill.DrillingMesh;
                        local FlashySwirl = Drill.FlashySwirl;
                        local u256 = MeshEmit.new(Drill.FlashMesh);
                        local u257 = MeshEmit.new(WindFlash);
                        local u258 = MeshEmit.new(WindSwirl);
                        local u259 = MeshEmit.new(BlueSwirl);
                        local u260 = MeshEmit.new(DrillingMesh);
                        local u261 = MeshEmit.new(FlashySwirl);
                        u256:EmitRate(5, 0.7, CFrame_new_ret);
                        u257:EmitRate(6, 0.7, CFrame_new_ret);
                        u258:EmitRate(9, 0.7, CFrame_new_ret);
                        u259:EmitRate(9, 0.7, CFrame_new_ret);
                        u260:EmitRate(8, 0.7, CFrame_new_ret);
                        u261:EmitRate(13, 0.7, CFrame_new_ret);
                        BeamEmit(Drill.LBeams, {
                            RotationSpeed = 2,
                            Rotation = true,
                            Duration = 1,
                            Easing = "Quad",
                            EasingDirection = "In",
                            Properties = {
                                Brightness = 0,
                                LightEmission = 1,
                                TextureSpeed = 0.5,
                                Width0 = 2,
                                Width1 = 25
                            },
                            Offset = CFrame.new()
                        }, CFrame_new_ret * CFrame.new(0, 155, 0) * CFrame_Angles_ret);
                        BeamEmit(Drill.ABeams, {
                            RotationSpeed = 5.4,
                            Rotation = true,
                            Duration = 0.7,
                            Easing = "Quad",
                            EasingDirection = "Out",
                            Properties = {
                                Brightness = 15,
                                LightEmission = 0,
                                TextureSpeed = 7,
                                Width0 = 5,
                                Width1 = 222
                            },
                            Offset = CFrame.new(0, 0, -25)
                        }, CFrame_new_ret * CFrame.new(0, 88, 0) * CFrame_Angles_ret);

                        if (CFrame_new_ret.Position - u2.Position).Magnitude <= 110 then
                            VFXService.ShakeCamera(0, 1, 37, 0.4, 0.4, 0.4);
                        end;

                        Debris.AddItem(v254, 1);
                        task.delay(1, function() -- Line: 1869
                            -- upvalues: u256 (copy), u257 (copy), u258 (copy), u259 (copy), u260 (copy), u261 (copy)
                            u256:Destroy();
                            u257:Destroy();
                            u258:Destroy();
                            u259:Destroy();
                            u260:Destroy();
                            u261:Destroy();
                        end);
                    end;

                    if U == u1 then
                        VFXService.EndCameraShake();
                        VFXService.ShakeCamera(0, 1.1, 48, 0.625, 0.625, 0.625);
                        task.delay(0.35, function() -- Line: 1881
                            -- upvalues: VFXService (ref)
                            VFXService.EndCameraShake();
                            VFXService.ShakeCamera(0, 9, 40.6025, 0.35, 0.35, 0.35);
                        end);
                    end;

                    local v262 = CFrame.new(F) + Vector3.new(0, 0.3, 0);
                    VFXService.Crater.FlyingRocksSimulated({
                        Direction = "Up",
                        Amount = 15,
                        MinSize = Vector3.new(2.2, 2.2, 2.2),
                        MaxSize = Vector3.new(5.4, 5.4, 5.4),
                        SpeedMin = 110,
                        SpeedMax = 150,
                        SpreadAngle = 75,
                        Lifetime = 5,
                        Bounciness = 0.2,
                        Friction = 0.25,
                        Origin = v262,
                        Gravity = workspace.Gravity
                    });
                end;
            end);
            v249:Play();

            while U ~= nil and (U.Parent ~= nil and not u248) do
                local Value = Vector3Value.Value;
                local CFrame_new_ret = CFrame.new(Value, Value + u247);

                if PlayerFromCharacter and PlayerFromCharacter.Parent then
                    VFXService.PushTargetCFrame(PlayerFromCharacter, CFrame_new_ret);
                end;

                U:PivotTo(CFrame_new_ret);
                task.wait();
            end;

            if U == nil or U.Parent == nil then
                return;
            end;

            local Value = Vector3Value.Value;
            local CFrame_new_ret = CFrame.new(Value, Value + u247);

            if PlayerFromCharacter and PlayerFromCharacter.Parent then
                VFXService.PushTargetCFrame(PlayerFromCharacter, CFrame_new_ret);
            end;

            U:PivotTo(CFrame_new_ret);
        end);
        local Configuration = Instance.new("Configuration");
        Configuration.Name = "IncreaseOrbSpeed";
        Configuration.Parent = U;
        Configuration:Destroy();

        if U == u1 then
            VFXService.PushZoom(90);
            VFXService.EndCutscene();
            VFXService.EndCameraShake();
            VFXService.ShakeCamera(0, 0.6, 40.6025, 0.65, 0.65, 0.65);
            task.delay(0.45, function() -- Line: 1937
                -- upvalues: u248 (ref), VFXService (ref)
                if not u248 then
                    VFXService.EndCameraShake();
                    VFXService.ShakeCamera(0, 9, 35.2, 0.265, 0.265, 0.235);
                end;
            end);
            VFXService.PopZoom();
        end;

        local CFrame_new_ret = CFrame.new(0, 0, -20);
        local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local v263 = {
            Transparency = 1
        };
        local TweenInfo_new_ret2 = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local CFrame_new_ret2 = CFrame.new(0, -22.5, 0);
        local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 0);
        local TweenInfo_new_ret3 = TweenInfo.new(0.175, Enum.EasingStyle.Linear);
        local CFrame_Angles_ret2 = CFrame.Angles(0, 0, -3.141592653589793);
        local Launch = Assets.Particles.Shinji.IronDragon.Launch;
        local v264 = CFrame.new(Position, Position + u247) * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(0, 0, -15);
        local v265 = Launch.Emit:Clone();
        v265.CFrame = v264;
        local v266 = Launch.End:Clone();
        local v267 = v264 * CFrame_new_ret * CFrame.Angles(0, -1.5707963267948966, 0);
        v266.CFrame = v267;
        local v268 = Launch.End2:Clone();
        v268.CFrame = v267;
        local v269 = {
            CFrame = v267 * CFrame.new(-66, 0, 0)
        };
        local v270 = Launch.Sphere:Clone();
        v270.CFrame = v264 * CFrame_new_ret;
        local v271 = Launch.Shockwave:Clone();
        v271.CFrame = v264 * CFrame.new(0, 0, -10) * CFrame.Angles(1.5707963267948966, math.random(-15, 15), 0);
        local v272 = Launch.SwirlV2:Clone();
        v272.CFrame = v264 * CFrame_new_ret * CFrame.Angles(1.5707963267948966, math.random(-15, 15), 0);
        v265.Parent = WorkspaceVFX;
        v266.Parent = WorkspaceVFX;
        v268.Parent = WorkspaceVFX;
        v270.Parent = WorkspaceVFX;
        v271.Parent = WorkspaceVFX;
        v272.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v265);
        TweenService:Create(v266.Decal, TweenInfo_new_ret, v263):Play();
        TweenService:Create(v266, TweenInfo.new(0.25, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), v269):Play();
        TweenService:Create(v266.Mesh, TweenInfo_new_ret, {
            Scale = Vector3.new(0.2, 2.09, 2.09)
        }):Play();
        TweenService:Create(v268.Decal, TweenInfo_new_ret2, v263):Play();
        TweenService:Create(v268, TweenInfo.new(0.45, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), v269):Play();
        TweenService:Create(v268.Mesh, TweenInfo_new_ret2, {
            Scale = Vector3.new(0.2, 0.5, 0.5)
        }):Play();
        TweenService:Create(v270, TweenInfo.new(0.265, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = Vector3.new(34.646, 34.646, 124.537),
            Transparency = 1,
            CFrame = v270.CFrame * CFrame.new(0, 0, -37.5)
        }):Play();
        TweenService:Create(v271, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = Vector3.new(51.775, 80.662994, 51.775),
            Transparency = 1,
            CFrame = v271.CFrame * CFrame_new_ret2 * CFrame_Angles_ret
        }):Play();
        TweenService:Create(v272, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = Vector3.new(69.259, 112.08, 66.434),
            Transparency = 1,
            CFrame = v272.CFrame * CFrame_new_ret2 * CFrame_Angles_ret
        }):Play();
        Debris.AddItem(v265, 3);
        Debris.AddItem(v266, 3);
        Debris.AddItem(v268, 3);
        Debris.AddItem(v270, 3);
        Debris.AddItem(v271, 3);
        Debris.AddItem(v272, 3);
        local u273 = Launch.FallLoop:Clone();
        local Attach = u273.Attach;
        Attach.Part0 = U.HumanoidRootPart;
        u273.Parent = WorkspaceVFX;
        task.spawn(function() -- Line: 1999
            -- upvalues: u273 (copy), TweenService (ref), Attach (copy), TweenInfo_new_ret3 (copy), CFrame_Angles_ret2 (copy)
            local function Rotate() -- Line: 2000
                -- upvalues: u273 (ref), TweenService (ref), Attach (ref), TweenInfo_new_ret3 (ref), CFrame_Angles_ret2 (ref), Rotate (copy)
                if u273 == nil or u273.Parent == nil then
                    return;
                end;

                local v274 = TweenService:Create(Attach, TweenInfo_new_ret3, {
                    C0 = Attach.C0 * CFrame_Angles_ret2
                });
                v274.Completed:Once(Rotate);
                v274:Play();
            end;

            Rotate();
        end);
        local Beam2 = Launch.Beam2;
        local CFrame_new_ret3 = CFrame.new(5, 0, 0);

        local function LightningCircle(p275, p276, p277, p278, p279) -- Line: 2011
            -- upvalues: U (copy), Launch (copy), BeamLightning (ref), CFrame_new_ret3 (copy), Beam2 (copy)
            if U == nil or U.Parent == nil then
                return;
            end;

            local math_random_ret = math.random(-15, 15);
            local math_random_ret2 = math.random(-15, 15);
            local v280 = p279 or 1;
            local v281 = 0.15 / v280;
            local v282 = 0.55 / v280;
            local v283 = 0.5 / v280;
            local v284 = Launch.LightningPoints:Clone();
            v284:PivotTo(U.HumanoidRootPart.CFrame * CFrame.Angles(1.5707963267948966 + math.rad(math_random_ret2), math.random(-15, 15), (math.rad(math_random_ret))) * CFrame.new(0, 0, math.random(5, 15)));
            BeamLightning.new(v284.LP1, v284.LP2, 8, 15, CFrame_new_ret3, p275 or 0.5, p276 or math.random(1, 3), p277 or 0.5, v283, "Cubic", "Out", 0.25, 1.0125, nil, Beam2):Destroy(v281, v282, "Bounce", "Out");
            BeamLightning.new(v284.LP2, v284.LP3, 8, 15, CFrame_new_ret3, p275 or 0.5, p276 or math.random(1, 3), p277 or 0.5, v283, "Cubic", "Out", 0.25, 1.0125, nil, Beam2):Destroy(v281, v282, "Bounce", "Out");
            BeamLightning.new(v284.LP3, v284.LP4, 8, 15, CFrame_new_ret3, p275 or 0.5, p276 or math.random(1, 3), p277 or 0.5, v283, "Cubic", "Out", 0.25, 1.0125, nil, Beam2):Destroy(v281, v282, "Bounce", "Out");
            BeamLightning.new(v284.LP4, v284.LP1, 8, 15, CFrame_new_ret3, p275 or 0.5, p276 or math.random(1, 3), p277 or 0.5, v283, "Cubic", "Out", 0.25, 1.0125, nil, Beam2):Destroy(v281, v282, "Bounce", "Out");
            v284:Destroy();
        end;

        local CFrame_Angles_ret3 = CFrame.Angles(1.5707963267948966, 0, 0);

        local function LightningRod() -- Line: 2031
            -- upvalues: U (copy), Launch (copy), CFrame_Angles_ret3 (copy), BeamLightning (ref), Beam2 (copy)
            if U == nil or U.Parent == nil then
                return;
            end;

            local v285 = Launch.LightningStrike2:Clone();
            v285:PivotTo(U.HumanoidRootPart.CFrame * CFrame.new(math.random(-25, 25), math.random(-25, 25), math.random(-25, 25)) * CFrame_Angles_ret3);
            BeamLightning.new(v285.Bottom, v285.Top, 8, math.random(7, 25), CFrame.new(), 0.5, math.random(2, 4), 0.5, 0.35, "Cubic", "Out", 0.25, 0.25, nil, Beam2):Destroy(0.3, 1.1, "Bounce", "Out");
            v285:Destroy();
        end;

        local task_spawn_ret = task.spawn(function() -- Line: 2041
            -- upvalues: LightningCircle (copy), LightningRod (copy)
            local v286 = 0;

            while true do
                local v287 = v286 + 1;

                if v287 % 4 == 0 then
                    task.spawn(LightningCircle, 0.5);
                end;

                if v287 % 2 == 0 then
                    task.spawn(LightningRod);
                end;

                if v287 % 6 == 0 then
                    task.spawn(LightningCircle, 0, math.random(25, 100) * 0.01, 0, nil, 0.5);
                end;

                v286 = v287 >= 6 and 0 or v287;
                task.wait(0.05);
            end;
        end);
        VFXService.CreateBind(U, "IronDragonFallLoop", function() -- Line: 2061
            -- upvalues: task_spawn_ret (ref), u273 (copy), VFXService (ref), Debris (ref)
            pcall(function() -- Line: 2062
                -- upvalues: task_spawn_ret (ref)
                task.cancel(task_spawn_ret);
            end);
            task_spawn_ret = nil;

            if u273 ~= nil and u273.Parent ~= nil then
                u273.Attach:Destroy();
                u273.Anchored = true;

                for _, v in u273:QueryDescendants("ParticleEmitter, Beam, Trail") do
                    if v:IsA("ParticleEmitter") then
                        v.Enabled = false;
                    else
                        VFXService.TweenBeamTransparency(v, 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                    end;
                end;

                Debris.AddItem(u273, 4);
            end;
        end);
        VFXService.EmitParticlesInInstance(u273);
    end,

    IronDragonImpact = function(p288) -- Line: 2084, Name: IronDragonImpact
        -- upvalues: VFXService (copy), GroundLooks (copy), Assets (copy), WorkspaceVFX (copy), MeshEmit (copy), BeamEmit (copy), u2 (ref), Debris (copy), TweenService (copy)
        local v289 = p288.C + Vector3.new(0, 3, 0);
        local v290 = VFXService.FindGroundPosition(v289.Position, 100);

        if v290 then
            local CFrame_new_ret = CFrame.new(v290.Position + Vector3.new(0, 1.75, 0));
            local v291;

            if CFrame_new_ret.LookVector.X == 0 and CFrame_new_ret.LookVector.Z == 0 then
                v291 = CFrame.new(CFrame_new_ret.Position);
            else
                v291 = CFrame.new(CFrame_new_ret.Position, CFrame_new_ret.Position + vector.create(CFrame_new_ret.LookVector.X, 0, CFrame_new_ret.LookVector.Z));
            end;

            local v292;

            if GroundLooks[v290.Material] then
                v292 = GroundLooks[v290.Material].Sequence;
            else
                v292 = ColorSequence.new(v290.Instance.Color);
            end;

            local Explosion = Assets.Particles.Shinji.IronDragon.Explosion;
            local v293 = Explosion.Explosion:Clone();
            v293:PivotTo(v291);

            for _, child in v293.Explosion.S:GetChildren() do
                child.Color = v292;
            end;

            v293.Parent = WorkspaceVFX;
            local CFrame_Angles_ret = CFrame.Angles(-1.5707963267948966, 0, 0);
            VFXService.EmitParticlesInInstance(v293);
            local BeamGlowMesh = Explosion.BeamGlowMesh;
            local BeamGlowMesh2 = Explosion.BeamGlowMesh2;
            local FlashMesh = Explosion.FlashMesh;
            local BlueSwirl = Explosion.BlueSwirl;
            local WindMesh = Explosion.WindMesh;
            local v294 = MeshEmit.new(Explosion.BeamMesh);
            local v295 = MeshEmit.new(BeamGlowMesh);
            local v296 = MeshEmit.new(BeamGlowMesh2);
            local v297 = MeshEmit.new(FlashMesh);
            local v298 = MeshEmit.new(BlueSwirl);
            local v299 = MeshEmit.new(WindMesh);
            v294:Emit(v291);
            v295:Emit(v291);
            v296:Emit(v291);
            v297:Emit(v291);
            v298:Emit(v291);
            v299:Emit(v291);
            BeamEmit(Explosion.LBeams, {
                RotationSpeed = 0,
                Rotation = true,
                Duration = 2,
                Easing = "Quad",
                EasingDirection = "Out",
                Properties = {
                    Brightness = 0,
                    LightEmission = 1,
                    TextureSpeed = 0.6,
                    Width0 = 55,
                    Width1 = 155
                },
                Offset = CFrame.new()
            }, v291 * CFrame.new(0, 155, 0) * CFrame_Angles_ret);
            BeamEmit(Explosion.ABeams, {
                RotationSpeed = 2.5,
                Rotation = true,
                Duration = 1,
                Easing = "Quad",
                EasingDirection = "Out",
                Properties = {
                    Brightness = 15,
                    LightEmission = 0,
                    TextureSpeed = 0.7,
                    Width0 = 0,
                    Width1 = 43
                },
                Offset = CFrame.new(0, 0, -25)
            }, v291 * CFrame.new(0, 88, 0) * CFrame_Angles_ret);

            if not p288.S and (u2.Position - v291.Position).Magnitude <= 110 then
                VFXService.ShakeCamera(0, 1.7, 52.5, 0.775, 0.775, 0.775);
            end;

            Debris.AddItem(v293, 5);
            v294:Destroy();
            v295:Destroy();
            v296:Destroy();
            v297:Destroy();
            v298:Destroy();
            v299:Destroy();
        end;

        local R = p288.R;

        if typeof(R) == "table" then
            VFXService.EndCameraShake();
            VFXService.ShakeCamera(0, 1.7, 52.5, 0.775, 0.775, 0.775);
            local Color3_fromRGB_ret = Color3.fromRGB(255, 0, 0);
            local TweenInfo_new_ret = TweenInfo.new(2, 8, 1);
            local v300 = {
                FillTransparency = 1,
                OutlineTransparency = 1
            };

            for _, v in R do
                if v ~= nil and v.Parent ~= nil then
                    local Highlight = Instance.new("Highlight");
                    Highlight.OutlineColor = Color3_fromRGB_ret;
                    Highlight.FillTransparency = 0;
                    Highlight.Parent = v;
                    TweenService:Create(Highlight, TweenInfo_new_ret, v300):Play();
                    Debris.AddItem(Highlight, 2);
                end;
            end;
        end;

        local v301 = {};
        local Tile = VFXService.GetTile(v289.Position, 10);
        VFXService.GetCircularRocksProperties(v301, v289 * CFrame.Angles(0, math.random(0, 6.283185307179586), 0), { 24.3, 43.2 }, 6, { 16.2, 16 }, { 16.2, 16 }, { 14.85, 17.55 }, 0, 0, 0, { "Grow", "Sink" }, 5, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0.126, 0.225 }, nil, nil, 3);
        VFXService.GetCircularRocksProperties(v301, v289 * CFrame.Angles(0, math.random(0, 6.283185307179586), 0), { 27, 54 }, 5, { 20, 24 }, { 21.6, 27 }, { 14.85, 18.9 }, 0, 0, 0, { "Grow", "Sink" }, 5, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0.125, 0.225 }, nil, nil, 3);
        VFXService.GetCircularRocksProperties(v301, v289 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 59.4, 75.6 }, 8, { 27, 32.4 }, { 21.6, 27 }, { 14.85, 17.55 }, 0, 0, 0, { "Grow", "Sink", 0.3 }, 5, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0.035, 0.2 }, nil, nil, 2);
        VFXService.GetCircularRocksProperties(v301, v289 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 64.8, 78.3 }, 7, { 27, 32.4 }, { 21.6, 27 }, { 13.5, 18.9 }, 0, 0, 0, { "Grow", "Sink", 0.3 }, 5, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0.035, 0.2 }, nil, nil, 2);
        VFXService.ApplyCircularRocksProperties(v301);
        VFXService.Crater.FlyingRocksSimulated({
            Direction = "Up",
            Amount = 25,
            MinSize = Vector3.new(4, 4, 4),
            MaxSize = Vector3.new(7.5, 7.5, 7.5),
            SpeedMin = 150,
            SpeedMax = 180,
            SpreadAngle = 80,
            Lifetime = 5,
            Bounciness = 0.2,
            Friction = 0.25,
            Origin = v289,
            Gravity = workspace.Gravity
        });
        VFXService.DestroyTile(Tile);
    end,

    EIronDragonVFX = function(p302) -- Line: 2215, Name: EIronDragonVFX
        -- upvalues: u1 (ref), VFXService (copy), TweenService (copy), Debris (copy)
        local U = p302.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        if U == u1 then
            VFXService.EndCutscene();
        elseif p302.C then
            local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local v303 = {
                Volume = 0
            };

            for _, child in U.HumanoidRootPart:GetChildren() do
                if child:IsA("Sound") and (child.Name == "DracoMeteorUser" or child.Name == "DracoMeteorMusic") then
                    TweenService:Create(child, TweenInfo_new_ret, v303):Play();
                    Debris.AddItem(child, 0.25);
                end;
            end;
        end;

        VFXService.DestroyBind(U, "IronDragonOrbs", true);
        VFXService.DestroyBind(U, "IronDragonAimVFX", true);
    end
};