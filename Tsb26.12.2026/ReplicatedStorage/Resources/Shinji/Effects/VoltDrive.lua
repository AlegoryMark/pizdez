-- ModuleScript: VoltDrive
-- Path: ReplicatedStorage/Resources/Shinji/Effects/VoltDrive

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Assets = ClientHooks.Assets;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local WorkspaceMap = ClientHooks.WorkspaceMap;
local GroundLooks = ClientHooks.GroundLooks;
local LocalSettings = ClientHooks.LocalSettings;
local Debris = ClientHooks.Debris;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local Vermillion = ClientHooks.Vermillion;
local MeshEmit = ClientHooks.MeshEmit;
local u1 = nil;
local u2 = nil;
ClientHooks.OnCharacter(function(p3) -- Line: 20
    -- upvalues: u1 (ref), u2 (ref)
    u1 = p3;
    u2 = p3:WaitForChild("HumanoidRootPart");
end);

return {
    VoltRush = function(p4) -- Line: 27, Name: VoltRush
        -- upvalues: TweenService (copy), Assets (copy), VFXService (copy), WorkspaceVFX (copy), WorkspaceMap (copy), Players (copy), MeshEmit (copy), Debris (copy), GroundLooks (copy), LocalSettings (copy), u1 (ref), Vermillion (copy), u2 (ref)
        local U = p4.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local S = p4.S;
        local E = p4.E;
        local v5 = 5 * ((S.Position - E).Magnitude / 3500);
        local Position = S.Position;
        local Vector3Value = Instance.new("Vector3Value");
        Vector3Value.Value = Position;
        TweenService:Create(Vector3Value, TweenInfo.new(v5, 0), {
            Value = E
        }):Play();
        local Rotation = S.Rotation;
        local v6 = Assets.Particles.Shinji.VoltRush["1"];
        local u7 = VFXService.SetCharacterInvisible(U);
        local u8 = v6.SpeedBlitz:Clone();
        u8.Attach.Part0 = U.HumanoidRootPart;
        u8.Parent = WorkspaceVFX;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local u9 = {
            Segments = 12,
            Thickness = 0.72,
            DirectionMode = "Random",
            StrictDirection = false,
            MaxDistance = 22.5,
            SearchSamples = 13,
            ArcStrength = 7,
            ArcRandomness = 6,
            ArcDetail = 1,
            Wobble = 10,
            JitterRate = 55,
            PulseSpeed = 50,
            PulseStrength = 3,
            SizePulse = 1,
            DisappearTime = 0.4,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 10
            },
            Life = {
                Min = 0.05,
                Max = 0.4
            },
            RayParams = RaycastParams_new_ret
        };
        local LookVector = S.LookVector;

        local function SpawnLightning() -- Line: 78
            -- upvalues: VFXService (ref), u9 (copy), U (copy), LookVector (copy)
            local v10 = VFXService.Lightning(u9, U.HumanoidRootPart, LookVector, 15, 1.2, 0.2);
            local Model = v10.Model;

            if Model.Parent then
                local Highlight = Instance.new("Highlight");
                Highlight.OutlineColor = Color3.fromRGB(84, 158, 255);
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.FillTransparency = 1;
                Highlight.OutlineTransparency = 0;
                Highlight.Parent = Model;
            end;

            v10:Enable();
        end;

        local u11 = 0;
        local u12 = 0;
        local u13 = 0;
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(U);
        local task_spawn_ret = task.spawn(function() -- Line: 111
            -- upvalues: U (copy), Vector3Value (copy), Rotation (copy), PlayerFromCharacter (copy), VFXService (ref), u11 (ref), SpawnLightning (copy), u12 (ref), u13 (ref)
            while U ~= nil and U.Parent ~= nil do
                local v14 = CFrame.new(Vector3Value.Value) * Rotation;

                if PlayerFromCharacter and PlayerFromCharacter.Parent then
                    VFXService.PushTargetCFrame(PlayerFromCharacter, v14);
                end;

                U:PivotTo(v14);

                if u11 >= 0.1 then
                    SpawnLightning();
                    u11 = 0;
                end;

                if u12 >= 0.17 then
                    u13 = u13 + 1;
                    u12 = 0;
                    VFXService.PointLight({
                        Duration = 0.2,
                        EndRange = 25,
                        InitialRange = 15,
                        InitialBrightness = 65,
                        Parent = U.HumanoidRootPart,
                        Color = Color3.fromRGB(111, 176, 255)
                    });

                    if u13 % 3 == 0 then
                        VFXService.PointLight({
                            Duration = 0.1,
                            EndRange = 5,
                            InitialRange = 35,
                            InitialBrightness = 65,
                            Parent = U.HumanoidRootPart,
                            Color = Color3.fromRGB(111, 176, 255)
                        });
                    end;
                end;

                local task_wait_ret = task.wait();
                u11 = u11 + task_wait_ret;
                u12 = u12 + task_wait_ret;
            end;
        end);
        local u15 = MeshEmit:GroupEmit(v6.MeshesBlitz:GetChildren(), U.HumanoidRootPart);
        local u16 = nil;
        local u18 = VFXService.CreateBind(U, "VoltRushBlitz", function() -- Line: 159
            -- upvalues: task_spawn_ret (ref), u7 (copy), VFXService (ref), u16 (ref), u15 (copy), u8 (copy), Debris (ref)
            pcall(task.cancel, task_spawn_ret);
            task_spawn_ret = nil;

            if u7 ~= nil and u7.Parent ~= nil then
                u7:Destroy();
            end;

            VFXService.RemoveCameraShake(u16);

            if typeof(u15) == "table" then
                for _, v in u15 do
                    v:Destroy();
                end;
            end;

            if u8.Parent then
                u8.Attach:Destroy();
                u8.Part.Anchored = true;
                local v17 = 0;

                for _, v in u8:QueryDescendants("ParticleEmitter") do
                    if v and v.Parent then
                        v17 = v17 + 1;
                        v.Enabled = false;

                        if v17 % 3 == 0 then
                            task.wait();
                        end;
                    end;
                end;

                Debris.AddItem(u8, 4);
            end;
        end);
        VFXService.DestroyBind(U, "VoltRushInitVFX", true);
        VFXService.PointLight({
            Duration = 0.7,
            InitialRange = 35,
            EndRange = 8,
            InitialBrightness = 50,
            Parent = U.Torso,
            Color = Color3.fromRGB(83, 143, 255)
        });
        local v19 = S * CFrame.new(0, 1, 0);
        local v20 = VFXService.Pool.Get(v6.Launch);
        v20:PivotTo(v19);
        v20.Parent = WorkspaceVFX;
        local v21 = VFXService.FindGroundPosition(S.Position, 20);

        if v21 then
            if GroundLooks[v21.Material] then
                local _ = GroundLooks[v21.Material].Sequence;
            else
                ColorSequence.new(v21.Instance.Color);
            end;

            local v22;

            if GroundLooks[v21.Material] then
                v22 = GroundLooks[v21.Material].Sequence;
            else
                v22 = ColorSequence.new(v21.Instance.Color);
            end;

            if LocalSettings.FastMode then
                for _, v in v20:QueryDescendants("ParticleEmitter") do
                    if v.Name == "Smoke" then
                        v.Color = v22;
                    end;

                    local v23 = (v:GetAttribute("EmitCount") or 1) / 2;
                    v:Emit((math.ceil(v23)));
                end;
            else
                for _, v in v20:QueryDescendants("ParticleEmitter") do
                    if v.Name == "Smoke" then
                        v.Color = v22;
                    end;

                    v:Emit(v:GetAttribute("EmitCount") or 1);
                end;
            end;
        else
            local Descendants = v6.Launch:GetDescendants();

            for i, descendant in v20:GetDescendants() do
                if descendant.Name == "Smoke" and descendant:IsA("ParticleEmitter") then
                    descendant.Color = Descendants[i].Color;
                end;
            end;

            for _, v in v20:QueryDescendants("ParticleEmitter") do
                if v.Name == "Smoke" then
                    v:AddTag("MatchGround");
                end;
            end;

            VFXService.EmitParticlesInInstance(v20);

            for _, v in v20:QueryDescendants("ParticleEmitter") do
                if v.Name == "Smoke" then
                    v:RemoveTag("MatchGround");
                end;
            end;
        end;

        MeshEmit:GroupEmit(v6.Meshes:GetChildren(), v19);
        VFXService.Pool.Return(v20, 4);

        if U == u1 then
            VFXService.ShakeCamera(0, 0.4, 38.6025, 0.75, 0.75, 0.75);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.3,
                Duration = 0.1,
                Brightness = 0.016,
                Contrast = 0.75,
                Saturation = 0.2,
                Color = Color3.fromRGB(255, 255, 255)
            });
            task.spawn(function() -- Line: 249
                -- upvalues: VFXService (ref), u18 (copy), u16 (ref)
                VFXService.DTWait(0.23);

                if u18 ~= nil and u18.Parent ~= nil then
                    u16 = VFXService.ShakeCamera(0, 20, 42, 0.15, 0.15, 0.15);
                end;
            end);
        elseif (v19.Position - u2.Position).Magnitude <= 50 then
            VFXService.ShakeCamera(0, 0.75, 34.6025, 0.4, 0.4, 0.4);
        end;

        VFXService.Crater.FlyingRocksSimulated({
            Direction = "Up",
            Amount = 11,
            MinSize = Vector3.new(1.4666667, 1.4666667, 1.4666667),
            MaxSize = Vector3.new(3.6, 3.6, 3.6),
            SpeedMin = 110,
            SpeedMax = 150,
            SpreadAngle = 75,
            Lifetime = 5,
            Bounciness = 0.2,
            Friction = 0.25,
            Origin = v19,
            Gravity = workspace.Gravity
        });
        VFXService.DestroyTile(VFXService.GetTile(v19.Position));
    end,

    VoltRushW = function(p24) -- Line: 280, Name: VoltRushW
        -- upvalues: Assets (copy), VFXService (copy), WorkspaceVFX (copy), MeshEmit (copy), SFXService (copy), WorkspaceMap (copy), u1 (ref), u2 (ref)
        local C = p24.C;
        local Wall = Assets.Particles.Shinji.VoltRush.Wall;
        local v25 = VFXService.Pool.Get(Wall.Emit);
        v25:PivotTo(C * CFrame.new(0, -1.5, -15));
        v25.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v25);
        MeshEmit:GroupEmit(Wall.Meshes:GetChildren(), C);
        VFXService.Pool.Return(v25, 5.5);
        local U = p24.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        SFXService.PlaySoundAtCFrame(C, "VoltDriveWall");
        VFXService.DestroyBind(U, "VoltDriveStartSFX", true);
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v26 = {
            Segments = 12,
            Thickness = 0.8,
            DirectionMode = "Random",
            StrictDirection = false,
            MaxDistance = 100,
            SearchSamples = 13,
            ArcStrength = 6,
            ArcRandomness = 6,
            ArcDetail = 1,
            Wobble = 10,
            JitterRate = 55,
            PulseSpeed = 50,
            PulseStrength = 3,
            SizePulse = 1,
            DisappearTime = 0.4,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 180
            },
            Life = {
                Min = 0.05,
                Max = 0.4
            },
            RayParams = RaycastParams_new_ret
        };
        local v27 = VFXService.Lightning(v26, U.Torso, U.HumanoidRootPart, 35, 1.4, 0.4);
        local Model = v27.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(84, 158, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0;
            Highlight.Parent = Model;
        end;

        v27:Enable();
        VFXService.PointLight({
            Duration = 0.7,
            InitialRange = 35,
            EndRange = 8,
            InitialBrightness = 50,
            Parent = U.HumanoidRootPart,
            Color = Color3.fromRGB(83, 143, 255)
        });

        if U == u1 or (U:GetPivot().Position - u2.Position).Magnitude <= 40 then
            VFXService.ShakeCamera(0, 0.5, 35, 0.35, 0.35, 0.35);
        end;
    end,

    EVoltRushV = function(p28) -- Line: 364, Name: EVoltRushV
        -- upvalues: u2 (ref)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") and child:GetAttribute("VoltRush") then
                child:Destroy();
            end;
        end;
    end,

    CVoltRush = function(p29) -- Line: 372, Name: CVoltRush
        -- upvalues: VFXService (copy)
        local U = p29.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, { "VoltRushBlitz", "VoltDriveStartSFX" }, true);
    end,

    EVoltRushI = function(p30) -- Line: 382, Name: EVoltRushI
        -- upvalues: VFXService (copy)
        local U = p30.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, { "VoltRushInitVFX", "VoltDriveStartSFX" }, true);
    end,

    VoltRushI = function(p31) -- Line: 392, Name: VoltRushI
        -- upvalues: SFXService (copy), u1 (ref), u2 (ref), TweenService (copy), Debris (copy), VFXService (copy), LocalSettings (copy), Assets (copy), WorkspaceVFX (copy), GroundLooks (copy), MeshEmit (copy), WorkspaceMap (copy)
        local U = p31.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local u32 = SFXService.PlaySoundInInstance(U.HumanoidRootPart, "VoltDriveStart");

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity:SetAttribute("VoltRush", true);
            BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 75;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 409
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * -NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(0.6, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 0.6);
            VFXService.ShakeCamera(0, 0.4, 19, 0.25, 0.25, 0.25);
            local v33 = u32:GetAttribute("DefaultVolume") - 2.5;
            u32:SetAttribute("DefaultVolume", v33);
            TweenService:Create(u32, TweenInfo.new(0), {
                Volume = v33 * LocalSettings.VolumeMultiplier
            }):Play();
            u32.RollOffMinDistance = 10000;
        end;

        VFXService.CreateBind(U, "VoltDriveStartSFX", function() -- Line: 429
            -- upvalues: u32 (copy), TweenService (ref)
            if u32 and u32.Parent then
                u32:SetAttribute("DefaultVolume", nil);
                TweenService:Create(u32, TweenInfo.new(0.45, 1, 1), {
                    Volume = 0
                }):Play();
            end;
        end);
        local v34 = Assets.Particles.Shinji.VoltRush["0"];
        local v35 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(0, 0, 1.5);
        local v36 = VFXService.Pool.Get(v34.Startup);
        v36:PivotTo(v35);
        v36.Parent = WorkspaceVFX;
        local v37 = VFXService.FindGroundPosition(v35.Position, 20);

        if v37 then
            local v38;

            if GroundLooks[v37.Material] then
                v38 = GroundLooks[v37.Material].Sequence;
            else
                v38 = ColorSequence.new(v37.Instance.Color);
            end;

            for _, child in v36.Part.g:GetChildren() do
                if child.Name == "Smoke" then
                    child.Color = v38;
                end;
            end;
        else
            local Children = v34.Startup.Part.g:GetChildren();

            for i, child in v36.Part.g:GetChildren() do
                if child.Name == "Smoke" then
                    child.Color = Children[i].Color;
                end;
            end;

            for _, child in v36.Part.g:GetChildren() do
                if child.Name == "Smoke" then
                    child:AddTag("MatchGround");
                end;
            end;
        end;

        VFXService.EmitParticlesInInstance(v36);

        if not v37 then
            for _, child in v36.Part.g:GetChildren() do
                if child.Name == "Smoke" then
                    child:RemoveTag("MatchGround");
                end;
            end;
        end;

        MeshEmit:GroupEmit(v34.Meshes:GetChildren(), v35);
        VFXService.PointLight({
            Duration = 0.7,
            InitialRange = 8,
            EndRange = 8,
            InitialBrightness = 50,
            Parent = U.Torso,
            Color = Color3.fromRGB(83, 143, 255)
        });
        VFXService.Pool.Return(v36, 3.5);
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v39 = {
            Segments = 9,
            Thickness = 0.2,
            DirectionMode = "Up",
            StrictDirection = false,
            MaxDistance = 22,
            SearchSamples = 13,
            ArcStrength = 3,
            ArcRandomness = 2,
            ArcDetail = 5,
            Wobble = 3,
            JitterRate = 35,
            PulseSpeed = 50,
            PulseStrength = 2,
            SizePulse = 0.22,
            DisappearTime = 0.4,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = -360,
                Max = 360
            },
            Life = {
                Min = 0.05,
                Max = 0.4
            },
            RayParams = RaycastParams_new_ret
        };
        local v40 = VFXService.Lightning(v39, U.Torso, U.HumanoidRootPart, 15, 1.2, 0.2);
        local Model = v40.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(84, 158, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0;
            Highlight.Parent = Model;
        end;

        v40:Enable();
        local Highlight = Instance.new("Highlight");
        local u41 = VFXService.CreateBind(U, "VoltRushInitVFX", function() -- Line: 536
            -- upvalues: Highlight (copy)
            if Highlight.Parent then
                Highlight:Destroy();
            end;
        end);
        local v42 = TweenService:Create(Highlight, TweenInfo.new(0.26666666666666666, 0), {
            FillTransparency = 1,
            FillColor = Color3.fromRGB()
        });
        v42.Completed:Once(function() -- Line: 541
            -- upvalues: u41 (copy), TweenService (ref), Highlight (copy)
            if u41.Parent == nil then
                return;
            end;

            local v43 = TweenService:Create(Highlight, TweenInfo.new(0.03333333333333333, 0), {
                FillTransparency = 0,
                FillColor = Color3.fromRGB(83, 143, 255)
            });
            v43.Completed:Once(function() -- Line: 544
                -- upvalues: u41 (ref), TweenService (ref), Highlight (ref)
                if u41.Parent == nil then
                    return;
                end;

                local v44 = TweenService:Create(Highlight, TweenInfo.new(0.03333333333333333, 0), {
                    FillTransparency = 1,
                    FillColor = Color3.fromRGB()
                });
                v44.Completed:Once(function() -- Line: 547
                    -- upvalues: u41 (ref), TweenService (ref), Highlight (ref)
                    if u41.Parent == nil then
                        return;
                    end;

                    local v45 = TweenService:Create(Highlight, TweenInfo.new(0.03333333333333333, 0), {
                        FillTransparency = 0,
                        FillColor = Color3.fromRGB(83, 143, 255)
                    });
                    v45.Completed:Once(function() -- Line: 550
                        -- upvalues: u41 (ref), TweenService (ref), Highlight (ref)
                        if u41.Parent == nil then
                            return;
                        end;

                        local v46 = TweenService:Create(Highlight, TweenInfo.new(0.03333333333333333, 0), {
                            FillTransparency = 1,
                            FillColor = Color3.fromRGB()
                        });
                        v46.Completed:Once(function() -- Line: 553
                            -- upvalues: u41 (ref), TweenService (ref), Highlight (ref)
                            if u41.Parent == nil then
                                return;
                            end;

                            local v47 = TweenService:Create(Highlight, TweenInfo.new(0.06666666666666667, 0), {
                                FillTransparency = 0,
                                FillColor = Color3.fromRGB(83, 143, 255)
                            });
                            v47.Completed:Once(function() -- Line: 556
                                -- upvalues: u41 (ref), TweenService (ref), Highlight (ref)
                                if u41.Parent == nil then
                                    return;
                                end;

                                local v48 = TweenService:Create(Highlight, TweenInfo.new(0.25, 0), {
                                    FillTransparency = 1,
                                    FillColor = Color3.fromRGB()
                                });
                                v48.Completed:Once(function() -- Line: 559
                                    -- upvalues: u41 (ref), TweenService (ref), Highlight (ref)
                                    if u41.Parent == nil then
                                        return;
                                    end;

                                    local v49 = TweenService:Create(Highlight, TweenInfo.new(0.016666666666666666, 8, 1), {
                                        FillColor = Color3.fromRGB(83, 143, 255)
                                    });
                                    v49.Completed:Once(function() -- Line: 562
                                        -- upvalues: u41 (ref), TweenService (ref), Highlight (ref)
                                        if u41.Parent == nil then
                                            return;
                                        end;

                                        local v50 = TweenService:Create(Highlight, TweenInfo.new(0.13333333333333333, 0), {
                                            FillTransparency = 0
                                        });
                                        v50.Completed:Once(function() -- Line: 565
                                            -- upvalues: u41 (ref)
                                            if u41.Parent then
                                                u41:Destroy();
                                            end;
                                        end);
                                        v50:Play();
                                    end);
                                    v49:Play();
                                end);
                                v48:Play();
                            end);
                            v47:Play();
                        end);
                        v46:Play();
                    end);
                    v45:Play();
                end);
                v44:Play();
            end);
            v43:Play();
        end);
        Highlight.FillColor = Color3.fromRGB(83, 143, 255);
        Highlight.FillTransparency = 0;
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.OutlineTransparency = 1;
        Highlight.Parent = U;
        v42:Play();
        task.spawn(function() -- Line: 593
            -- upvalues: VFXService (ref), u41 (copy), Assets (ref), RaycastParams_new_ret (copy), U (copy), WorkspaceVFX (ref), GroundLooks (ref), MeshEmit (ref), u1 (ref)
            VFXService.DTWait(0.6166666666666667);

            if u41.Parent == nil then
                return;
            end;

            local v51 = Assets.Particles.Shinji.VoltRush["01"];
            local v52 = {
                Segments = 9,
                Thickness = 0.2,
                DirectionMode = "Up",
                StrictDirection = false,
                MaxDistance = 22,
                SearchSamples = 13,
                ArcStrength = 6,
                ArcRandomness = 2,
                ArcDetail = 5,
                Wobble = 3,
                JitterRate = 35,
                PulseSpeed = 50,
                PulseStrength = 2,
                SizePulse = 0.22,
                DisappearTime = 0.4,
                Color = Color3.fromRGB(134, 170, 255),
                SpreadAngle = {
                    Min = -360,
                    Max = 360
                },
                Life = {
                    Min = 0.05,
                    Max = 0.4
                },
                RayParams = RaycastParams_new_ret
            };
            local CFrame2 = U.HumanoidRootPart.CFrame;
            local v53 = VFXService.Pool.Get(v51.Startup);
            v53:PivotTo(CFrame2);
            v53.Parent = WorkspaceVFX;
            local v54 = VFXService.FindGroundPosition(CFrame2.Position, 20);

            if v54 then
                local v55;

                if GroundLooks[v54.Material] then
                    v55 = GroundLooks[v54.Material].Sequence;
                else
                    v55 = ColorSequence.new(v54.Instance.Color);
                end;

                for _, child in v53.P.g:GetChildren() do
                    if child.Name == "Smoke" then
                        child.Color = v55;
                    end;
                end;
            else
                local Children = v51.Startup.P.g:GetChildren();

                for i, child in v53.P.g:GetChildren() do
                    if child.Name == "Smoke" then
                        child.Color = Children[i].Color;
                    end;
                end;

                for _, child in v53.P.g:GetChildren() do
                    if child.Name == "Smoke" then
                        child:AddTag("MatchGround");
                    end;
                end;
            end;

            VFXService.EmitParticlesInInstance(v53);

            if not v54 then
                for _, child in v53.P.g:GetChildren() do
                    if child.Name == "Smoke" then
                        child:RemoveTag("MatchGround");
                    end;
                end;
            end;

            MeshEmit:GroupEmit(v51.Meshes:GetChildren(), CFrame2);
            VFXService.PointLight({
                Duration = 0.7,
                InitialRange = 8,
                EndRange = 8,
                InitialBrightness = 50,
                Parent = U.Torso,
                Color = Color3.fromRGB(83, 143, 255)
            });
            local v56 = VFXService.Lightning(v52, U.Torso, U.HumanoidRootPart, 15, 1.5, 0.5);
            local Model2 = v56.Model;

            if Model2.Parent then
                local Highlight2 = Instance.new("Highlight");
                Highlight2.OutlineColor = Color3.fromRGB(84, 158, 255);
                Highlight2.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight2.FillTransparency = 1;
                Highlight2.OutlineTransparency = 0;
                Highlight2.Parent = Model2;
            end;

            v56:Enable();
            VFXService.Pool.Return(v53, 4);

            if U == u1 then
                VFXService.ShakeCamera(0, 0.45, 21.5, 0.3, 0.3, 0.3);
            end;
        end);
    end,

    VoltRushG = function(p57) -- Line: 689, Name: VoltRushG
        -- upvalues: SFXService (copy), u1 (ref), TweenService (copy), LocalSettings (copy), VFXService (copy), u2 (ref), Debris (copy), Assets (copy), WorkspaceVFX (copy), MeshEmit (copy), WorkspaceMap (copy)
        local U = p57.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p57.T;
        local v58 = SFXService.PlaySoundInInstance(U.HumanoidRootPart, "VoltDriveGrab");
        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "VoltDriveUser");

        if T and T.Parent then
            SFXService.PlaySoundInInstance(T.HumanoidRootPart, "VoltDriveVictim");
        end;

        if U == u1 or T == u1 then
            local v59 = v58:GetAttribute("DefaultVolume") - 2.5;
            v58:SetAttribute("DefaultVolume", v59);
            TweenService:Create(v58, TweenInfo.new(0), {
                Volume = v59 * LocalSettings.VolumeMultiplier
            }):Play();
            v58.RollOffMinDistance = 10000;
        end;

        VFXService.DestroyBind(U, { "VoltRushBlitz", "VoltDriveStartSFX" }, true);
        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity:SetAttribute("VoltRush", true);
            BodyVelocity.MaxForce = Vector3.new(75000, 75000, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 345;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 723
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1.4, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 1.4);
            VFXService.ShakeCamera(0, 0.6, 34.6025, 0.4, 0.4, 0.4);
        elseif T == u1 or (UprightCFrame.Position - u2.Position).Magnitude <= 35 then
            VFXService.ShakeCamera(0, 0.6, 34.6025, 0.4, 0.4, 0.4);
        end;

        local v60 = Assets.Particles.Shinji.VoltRush["4"];
        local v61 = VFXService.Pool.Get(v60.Grab);
        v61:PivotTo(UprightCFrame * CFrame.new(0, 2, -15));
        v61.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v61);
        MeshEmit:GroupEmit(v60.Meshes:GetChildren(), UprightCFrame);
        VFXService.Pool.Return(v61, 4);
        VFXService.PointLight({
            Duration = 0.7,
            InitialRange = 35,
            EndRange = 8,
            InitialBrightness = 50,
            Parent = U.HumanoidRootPart,
            Color = Color3.fromRGB(83, 143, 255)
        });
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v62 = {
            Segments = 12,
            Thickness = 0.4,
            DirectionMode = "Up",
            StrictDirection = false,
            MaxDistance = 160,
            SearchSamples = 13,
            ArcStrength = 2,
            ArcRandomness = 2,
            ArcDetail = 5,
            Wobble = 3,
            JitterRate = 35,
            PulseSpeed = 50,
            PulseStrength = 2,
            SizePulse = 1,
            DisappearTime = 0.4,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = -360,
                Max = 360
            },
            Life = {
                Min = 0.05,
                Max = 0.4
            },
            RayParams = RaycastParams_new_ret
        };
        local v63 = VFXService.Lightning(v62, U.Torso, U.HumanoidRootPart, 25, 1.2, 0.2);
        local Model = v63.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(84, 158, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0;
            Highlight.Parent = Model;
        end;

        v63:Enable();
        VFXService.Crater.FlyingRocksSimulated({
            Direction = "Up",
            Amount = 7,
            MinSize = Vector3.new(2, 2, 2),
            MaxSize = Vector3.new(3.2, 3.2, 3.2),
            SpeedMin = 75,
            SpeedMax = 110,
            SpreadAngle = 63,
            Lifetime = 4,
            Bounciness = 0.2,
            Friction = 0.25,
            Origin = UprightCFrame,
            Gravity = workspace.Gravity
        });
        local v64 = UprightCFrame * CFrame.new(0, 0, -15);
        local v65 = v64 * CFrame.new(5, 0, 0) * CFrame.Angles(0, -0.5235987755982988, 0);
        local v66 = v64 * CFrame.new(-5, 0, 0) * CFrame.Angles(0, 0.5235987755982988, 0);
        local v67 = v64 * CFrame.new(5, 0, 0) * CFrame.Angles(0, -1.0471975511965976, 0);
        local v68 = v64 * CFrame.new(-5, 0, 0) * CFrame.Angles(0, 1.0471975511965976, 0);
        local v69 = v64 * CFrame.new(5, 0, 0) * CFrame.Angles(0, -0.7853981633974483, 0);
        local v70 = v64 * CFrame.new(-5, 0, 0) * CFrame.Angles(0, 0.7853981633974483, 0);
        VFXService.Crater.FlyingRocksSimulated({
            Amount = 2,
            MinSize = Vector3.new(2, 2, 2),
            MaxSize = Vector3.new(5, 5, 5),
            SpeedMin = 115,
            SpeedMax = 140,
            SpreadAngleX = 0,
            SpreadAngleY = 8,
            SpreadAngleZ = 0,
            Lifetime = 4,
            Bounciness = 0.35,
            Friction = 0.25,
            Origin = v65,
            Direction = v65.LookVector + Vector3.new(0, 1, 0),
            Gravity = workspace.Gravity
        });
        VFXService.Crater.FlyingRocksSimulated({
            Amount = 2,
            MinSize = Vector3.new(2, 2, 2),
            MaxSize = Vector3.new(5, 5, 5),
            SpeedMin = 115,
            SpeedMax = 140,
            SpreadAngleX = 0,
            SpreadAngleY = 15,
            SpreadAngleZ = 0,
            Lifetime = 4,
            Bounciness = 0.35,
            Friction = 0.25,
            Origin = v64,
            Direction = v64.LookVector + Vector3.new(0, 1, 0),
            Gravity = workspace.Gravity
        });
        VFXService.Crater.FlyingRocksSimulated({
            Amount = 2,
            MinSize = Vector3.new(2, 2, 2),
            MaxSize = Vector3.new(5, 5, 5),
            SpeedMin = 115,
            SpeedMax = 140,
            SpreadAngleX = 0,
            SpreadAngleY = 15,
            SpreadAngleZ = 0,
            Lifetime = 4,
            Bounciness = 0.35,
            Friction = 0.25,
            Origin = v66,
            Direction = v66.LookVector + Vector3.new(0, 1, 0),
            Gravity = workspace.Gravity
        });
        VFXService.Crater.FlyingRocksSimulated({
            Amount = 2,
            MinSize = Vector3.new(2, 2, 2),
            MaxSize = Vector3.new(5, 5, 5),
            SpeedMin = 115,
            SpeedMax = 140,
            SpreadAngleX = 0,
            SpreadAngleY = 15,
            SpreadAngleZ = 0,
            Lifetime = 4,
            Bounciness = 0.35,
            Friction = 0.25,
            Origin = v67,
            Direction = v67.LookVector + Vector3.new(0, 1, 0),
            Gravity = workspace.Gravity
        });
        VFXService.Crater.FlyingRocksSimulated({
            Amount = 2,
            MinSize = Vector3.new(2, 2, 2),
            MaxSize = Vector3.new(5, 5, 5),
            SpeedMin = 115,
            SpeedMax = 140,
            SpreadAngleX = 0,
            SpreadAngleY = 15,
            SpreadAngleZ = 0,
            Lifetime = 4,
            Bounciness = 0.35,
            Friction = 0.25,
            Origin = v68,
            Direction = v68.LookVector + Vector3.new(0, 1, 0),
            Gravity = workspace.Gravity
        });
        VFXService.Crater.FlyingRocksSimulated({
            Amount = 2,
            MinSize = Vector3.new(2, 2, 2),
            MaxSize = Vector3.new(5, 5, 5),
            SpeedMin = 115,
            SpeedMax = 140,
            SpreadAngleX = 0,
            SpreadAngleY = 15,
            SpreadAngleZ = 0,
            Lifetime = 4,
            Bounciness = 0.35,
            Friction = 0.25,
            Origin = v69,
            Direction = v69.LookVector + Vector3.new(0, 1, 0),
            Gravity = workspace.Gravity
        });
        VFXService.Crater.FlyingRocksSimulated({
            Amount = 2,
            MinSize = Vector3.new(2, 2, 2),
            MaxSize = Vector3.new(5, 5, 5),
            SpeedMin = 115,
            SpeedMax = 140,
            SpreadAngleX = 0,
            SpreadAngleY = 15,
            SpreadAngleZ = 0,
            Lifetime = 4,
            Bounciness = 0.35,
            Friction = 0.25,
            Origin = v70,
            Direction = v70.LookVector + Vector3.new(0, 1, 0),
            Gravity = workspace.Gravity
        });
    end,

    VoltRushUC = function(p71) -- Line: 953, Name: VoltRushUC
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p71.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            VFXService.ShakeCamera(0, 0.3, 24, 0.1, 0.1, 0.1);
        elseif p71.V then
            VFXService.ShakeCamera(0, 0.3, 24, 0.1, 0.1, 0.1);
        elseif (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 25 then
            VFXService.ShakeCamera(0, 0.3, 24, 0.1, 0.1, 0.1);
        end;

        local v72 = Assets.Particles.Shinji.VoltRush.Contact:Clone();
        v72.Attach.Part0 = U.HumanoidRootPart;
        v72.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v72);
        Debris.AddItem(v72, 3);
    end,

    VoltRushUR = function(p73) -- Line: 983, Name: VoltRushUR
        -- upvalues: u1 (ref), u2 (ref), TweenService (copy), Debris (copy), VFXService (copy), Assets (copy), WorkspaceVFX (copy), MeshEmit (copy), WorkspaceMap (copy)
        local U = p73.U;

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
            BodyVelocity:SetAttribute("VoltRush", true);
            BodyVelocity.MaxForce = Vector3.new(75000, 75000, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 30;
            local NumberValue2 = Instance.new("NumberValue");
            NumberValue2.Value = 90;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1001
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy), NumberValue2 (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    local CFrame2 = u2.CFrame;
                    BodyVelocity.Velocity = CFrame2.LookVector * NumberValue.Value + CFrame2.UpVector * NumberValue2.Value;
                    task.wait();
                end;
            end);
            local TweenInfo_new_ret = TweenInfo.new(0.8, 8, 1);
            local v74 = {
                Value = 0
            };
            TweenService:Create(NumberValue, TweenInfo_new_ret, v74):Play();
            TweenService:Create(NumberValue2, TweenInfo_new_ret, v74):Play();
            Debris.AddItem(BodyVelocity, 5);
            VFXService.ShakeCamera(0, 0.5, 28.5, 0.15, 0.15, 0.15);
        elseif p73.V then
            VFXService.ShakeCamera(0, 0.5, 28.5, 0.15, 0.15, 0.15);
        elseif (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 25 then
            VFXService.ShakeCamera(0, 0.5, 28.5, 0.15, 0.15, 0.15);
        end;

        local v75 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(0, 3, -4);
        local v76 = Assets.Particles.Shinji.VoltRush["5"];
        local v77 = VFXService.Pool.Get(v76.UppercutRelease);
        v77.CFrame = v75 * CFrame.new(0, 5, -3) * CFrame.Angles(-1.3962634015954636, 0, 0);
        v77.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v77);
        MeshEmit:GroupEmit(v76.Meshes:GetChildren(), v75 * CFrame.Angles(1.5707963267948966, 0, 0));
        VFXService.Pool.Return(v77, 3.5);
        VFXService.PointLight({
            Duration = 0.7,
            InitialRange = 35,
            EndRange = 8,
            InitialBrightness = 50,
            Parent = U.HumanoidRootPart,
            Color = Color3.fromRGB(83, 143, 255)
        });
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v78 = {
            Segments = 12,
            Thickness = 0.4,
            DirectionMode = "Random",
            StrictDirection = false,
            MaxDistance = 55,
            SearchSamples = 13,
            ArcStrength = 2,
            ArcRandomness = 2,
            ArcDetail = 5,
            Wobble = 3,
            JitterRate = 35,
            PulseSpeed = 50,
            PulseStrength = 2,
            SizePulse = 1,
            DisappearTime = 0.4,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 0
            },
            Life = {
                Min = 0.05,
                Max = 0.2
            },
            RayParams = RaycastParams_new_ret
        };
        local v79 = VFXService.Lightning(v78, U.Torso, U.HumanoidRootPart, 25, 1.1, 0.1);
        local Model = v79.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(84, 158, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0;
            Highlight.Parent = Model;
        end;

        v79:Enable();
    end,

    VoltRushkC = function(p80) -- Line: 1098, Name: VoltRushkC
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p80.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            VFXService.ShakeCamera(0, 0.3, 26.25, 0.1, 0.1, 0.1);
        elseif p80.V then
            VFXService.ShakeCamera(0, 0.3, 26.25, 0.1, 0.1, 0.1);
        elseif (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 25 then
            VFXService.ShakeCamera(0, 0.3, 26.25, 0.1, 0.1, 0.1);
        end;

        local v81 = Assets.Particles.Shinji.VoltRush.Contact:Clone();
        v81.Attach.Part0 = U.HumanoidRootPart;
        local Attach = v81.Attach;
        Attach.C0 = Attach.C0 * CFrame.new(0, 3, 1.5);
        v81.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v81);
        Debris.AddItem(v81, 3);
    end,

    VoltRushKR = function(p82) -- Line: 1129, Name: VoltRushKR
        -- upvalues: u1 (ref), u2 (ref), TweenService (copy), Debris (copy), VFXService (copy), Assets (copy), WorkspaceVFX (copy), MeshEmit (copy), WorkspaceMap (copy)
        local U = p82.U;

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
            BodyVelocity:SetAttribute("VoltRush", true);
            BodyVelocity.MaxForce = Vector3.new(75000, 75000, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 80;
            local NumberValue2 = Instance.new("NumberValue");
            NumberValue2.Value = 260;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1147
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy), NumberValue2 (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    local CFrame2 = u2.CFrame;
                    BodyVelocity.Velocity = CFrame2.LookVector * NumberValue.Value + CFrame2.UpVector * NumberValue2.Value;
                    task.wait();
                end;
            end);
            local v83 = {
                Value = 0
            };
            TweenService:Create(NumberValue, TweenInfo.new(0.8, 8, 1), v83):Play();
            TweenService:Create(NumberValue2, TweenInfo.new(0.665, 8, 1), v83):Play();
            Debris.AddItem(BodyVelocity, 5);
            VFXService.ShakeCamera(0, 0.5, 31.5, 0.15, 0.15, 0.15);
        elseif p82.V then
            VFXService.ShakeCamera(0, 0.5, 31.5, 0.15, 0.15, 0.15);
        elseif (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 25 then
            VFXService.ShakeCamera(0, 0.5, 31.5, 0.15, 0.15, 0.15);
        end;

        local v84 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(0, 7, -3);
        local v85 = Assets.Particles.Shinji.VoltRush["6"];
        local v86 = VFXService.Pool.Get(v85.KickRelease);
        v86.CFrame = v84 * CFrame.new(0, 5, -3) * CFrame.Angles(-1.3962634015954636, 0, 0);
        v86.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v86);
        MeshEmit:GroupEmit(v85.Meshes:GetChildren(), v84 * CFrame.Angles(1.5707963267948966, 0, 0));
        VFXService.PointLight({
            Duration = 0.7,
            InitialRange = 35,
            EndRange = 8,
            InitialBrightness = 50,
            Parent = U.HumanoidRootPart,
            Color = Color3.fromRGB(83, 143, 255)
        });
        VFXService.Pool.Return(v86, 3.5);
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v87 = {
            Segments = 12,
            Thickness = 0.4,
            DirectionMode = "Random",
            StrictDirection = false,
            MaxDistance = 55,
            SearchSamples = 13,
            ArcStrength = 2,
            ArcRandomness = 2,
            ArcDetail = 5,
            Wobble = 3,
            JitterRate = 35,
            PulseSpeed = 50,
            PulseStrength = 2,
            SizePulse = 1,
            DisappearTime = 0.4,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 0
            },
            Life = {
                Min = 0.05,
                Max = 0.2
            },
            RayParams = RaycastParams_new_ret
        };
        local v88 = VFXService.Lightning(v87, U.Torso, U.HumanoidRootPart, 30, 1.1, 0.1);
        local Model = v88.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(84, 158, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0;
            Highlight.Parent = Model;
        end;

        v88:Enable();
    end,

    VoltRushB = function(p89) -- Line: 1244, Name: VoltRushB
        -- upvalues: VFXService (copy), Debris (copy), u1 (ref), u2 (ref), TweenService (copy), Assets (copy), WorkspaceVFX (copy), MeshEmit (copy), WorkspaceMap (copy)
        local U = p89.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local u90 = nil;
        local u91 = nil;
        local u92 = nil;
        local u93 = VFXService.CreateBind(U, "VoltRushBarrage", function() -- Line: 1255
            -- upvalues: u91 (ref), Debris (ref), u92 (ref), VFXService (ref), u90 (ref)
            if u91 and u91.Parent then
                u91.Attach:Destroy();
                u91.Primary.Anchored = true;

                for _, v in u91:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;

                Debris.AddItem(u91, 3);
            end;

            if typeof(u92) == "table" then
                for _, v in u92 do
                    v:Destroy();
                end;

                u92 = nil;
            end;

            VFXService.RemoveCameraShake(u90);
        end);

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity:SetAttribute("VoltRush", true);
            BodyVelocity.MaxForce = Vector3.new(75000, 75000, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 0;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1283
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(0.6, 8, 1), {
                Value = 60
            }):Play();
            Debris.AddItem(BodyVelocity, 4);
            VFXService.ShakeCamera(0, 0.33, 27.1875, 0.15, 0.15, 0.15);
            task.delay(0.2, function() -- Line: 1297
                -- upvalues: u93 (copy), u90 (ref), VFXService (ref)
                if u93 ~= nil and u93.Parent ~= nil then
                    u90 = VFXService.ShakeCamera(0, 9, 36.5625, 0.07, 0.07, 0.07);
                end;
            end);
        elseif p89.V then
            VFXService.ShakeCamera(0, 0.33, 27.1875, 0.15, 0.15, 0.15);
            task.delay(0.2, function() -- Line: 1305
                -- upvalues: u93 (copy), u90 (ref), VFXService (ref)
                if u93 ~= nil and u93.Parent ~= nil then
                    u90 = VFXService.ShakeCamera(0, 9, 36.5625, 0.07, 0.07, 0.07);
                end;
            end);
        end;

        local v94 = Assets.Particles.Shinji.VoltRush["7"];
        local HumanoidRootPart = U.HumanoidRootPart;
        u91 = v94.Barrage:Clone();
        u91.Attach.Part0 = HumanoidRootPart;
        u91.Parent = WorkspaceVFX;

        for _, v in u91:QueryDescendants("ParticleEmitter") do
            v:Emit(1);
        end;

        u92 = MeshEmit:GroupEmit(v94.Meshes:GetChildren(), HumanoidRootPart);
        VFXService.PointLight({
            Duration = 0.7,
            InitialRange = 35,
            EndRange = 8,
            InitialBrightness = 50,
            Parent = U.HumanoidRootPart,
            Color = Color3.fromRGB(83, 143, 255)
        });
        local T = p89.T;

        if T and T.Parent then
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
            local v95 = {
                Segments = 12,
                Thickness = 0.4,
                DirectionMode = "Random",
                StrictDirection = false,
                MaxDistance = 35,
                SearchSamples = 13,
                ArcStrength = 2,
                ArcRandomness = 2,
                ArcDetail = 5,
                Wobble = 3,
                JitterRate = 35,
                PulseSpeed = 50,
                PulseStrength = 2,
                SizePulse = 1,
                DisappearTime = 0.4,
                Color = Color3.fromRGB(134, 170, 255),
                SpreadAngle = {
                    Min = 0,
                    Max = 0
                },
                Life = {
                    Min = 0.05,
                    Max = 0.2
                },
                RayParams = RaycastParams_new_ret
            };
            local v96 = VFXService.Lightning(v95, T.Torso, U.HumanoidRootPart, 20, 1.5, 0.5);
            local Model = v96.Model;

            if Model.Parent then
                local Highlight = Instance.new("Highlight");
                Highlight.OutlineColor = Color3.fromRGB(84, 158, 255);
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.FillTransparency = 1;
                Highlight.OutlineTransparency = 0;
                Highlight.Parent = Model;
            end;

            v96:Enable();
        end;
    end,

    VoltRushBE = function(p97) -- Line: 1389, Name: VoltRushBE
        -- upvalues: VFXService (copy), u1 (ref), u2 (ref), TweenService (copy), Debris (copy), Assets (copy), WorkspaceVFX (copy), MeshEmit (copy)
        local U = p97.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "VoltRushBarrage", true);

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity:SetAttribute("VoltRush", true);
            BodyVelocity.MaxForce = Vector3.new(75000, 75000, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 105;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1407
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(0.7, 8, 1), {
                Value = 15
            }):Play();
            Debris.AddItem(BodyVelocity, 4);
            VFXService.ShakeCamera(0, 0.3, 32.8125, 0.1, 0.1, 0.1);
        elseif p97.V then
            VFXService.ShakeCamera(0, 0.3, 32.8125, 0.1, 0.1, 0.1);
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local Forward = Assets.Particles.Shinji.VoltRush.Forward;
        local v98 = VFXService.Pool.Get(Forward.Emit);
        v98.CFrame = UprightCFrame + Vector3.new(0, 1, 0);
        v98.Parent = WorkspaceVFX;
        VFXService.Pool.Return(v98, 3);
        VFXService.EmitParticlesInInstance(v98);
        MeshEmit:GroupEmit(Forward.Meshes:GetChildren(), U.HumanoidRootPart);
        VFXService.Highlight({
            Duration = 0.3,
            FadeDirection = "Out",
            InitalFillTransparency = 0,
            Model = U,
            FillColor = Color3.fromRGB(255, 255, 255),
            OutlineColor = Color3.fromRGB(0, 0, 0),
            DepthMode = Enum.HighlightDepthMode.Occluded
        });
    end,

    VoltRushKC = function(p99) -- Line: 1449, Name: VoltRushKC
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), MeshEmit (copy), Debris (copy), WorkspaceMap (copy)
        local U = p99.U;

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
            BodyVelocity:SetAttribute("VoltRush", true);
            BodyVelocity.MaxForce = Vector3.new(75000, 75000, 75000);
            BodyVelocity.Velocity = Vector3.new(0, 0, 0);
            BodyVelocity:SetAttribute("ShinjiHold", true);
            BodyVelocity.Parent = u2;
            VFXService.ShakeCamera(0, 0.5, 33.25, 0.25, 0.25, 0.25);
        elseif p99.V then
            VFXService.ShakeCamera(0, 0.5, 33.25, 0.25, 0.25, 0.25);
        end;

        local HumanoidRootPart = U.HumanoidRootPart;
        local VoltRush = Assets.Particles.Shinji.VoltRush;
        local NumberRange_new_ret = NumberRange.new(0.23333333333333334, 0.23333333333333334);
        local v100 = VoltRush.Contact:Clone();
        v100.Attach.Part0 = HumanoidRootPart;
        local Attach = v100.Attach;
        Attach.C0 = Attach.C0 * CFrame.new(0, -1, 2);
        v100.Impact.Impact.Lifetime = NumberRange_new_ret;
        v100.Impact.Impact2.Lifetime = NumberRange_new_ret;
        v100.Impact.star.Lifetime = NumberRange_new_ret;
        v100.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v100);
        MeshEmit:GroupEmit({ VoltRush["8"].WindBeams }, HumanoidRootPart);
        Debris.AddItem(v100, 3);
        VFXService.PointLight({
            Duration = 0.7,
            InitialRange = 35,
            EndRange = 8,
            InitialBrightness = 50,
            Parent = U.HumanoidRootPart,
            Color = Color3.fromRGB(83, 143, 255)
        });
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v101 = {
            Segments = 12,
            Thickness = 0.4,
            DirectionMode = "Random",
            StrictDirection = false,
            MaxDistance = 55,
            SearchSamples = 13,
            ArcStrength = 2,
            ArcRandomness = 2,
            ArcDetail = 5,
            Wobble = 3,
            JitterRate = 35,
            PulseSpeed = 50,
            PulseStrength = 2,
            SizePulse = 1,
            DisappearTime = 0.4,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 0
            },
            Life = {
                Min = 0.05,
                Max = 0.2
            },
            RayParams = RaycastParams_new_ret
        };
        local v102 = VFXService.Lightning(v101, U.Torso, U.HumanoidRootPart, 25, 1.3, 0.3);
        local Model = v102.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(84, 158, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0;
            Highlight.Parent = Model;
        end;

        v102:Enable();
    end,

    VoltRushR = function(p103) -- Line: 1547, Name: VoltRushR
        -- upvalues: u1 (ref), u2 (ref), TweenService (copy), Debris (copy), VFXService (copy), Assets (copy), SFXService (copy), WorkspaceVFX (copy), MeshEmit (copy), WorkspaceMap (copy)
        local U = p103.U;

        if U and (U.Parent and U == u1) then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(75000, 75000, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 83;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1563
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                task.delay(0.1, function() -- Line: 1565
                    -- upvalues: BodyVelocity (ref)
                    if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                        BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
                    end;
                end);

                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = -u2.CFrame.LookVector * NumberValue.Value + Vector3.new(0, 78.5, 0);
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(2.15, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 0.8);
            VFXService.ShakeCamera(0, 0.6, 36.25, 0.33, 0.33, 0.33);
        elseif p103.V then
            VFXService.ShakeCamera(0, 0.6, 36.25, 0.33, 0.33, 0.33);
        end;

        local C = p103.C;
        local v104 = Assets.Particles.Shinji.VoltRush["9"];
        SFXService.PlaySoundAtCFrame(C, "VoltDriveKick");
        local v105 = VFXService.Pool.Get(v104.FinalKick);
        v105.CFrame = C * CFrame.new(0, 2.5, -5) * CFrame.Angles(0.3490658503988659, 0, 0);
        v105.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v105);
        MeshEmit:GroupEmit(v104.Meshes:GetChildren(), C);
        VFXService.Pool.Return(v105, 3);

        if U and U.Parent then
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
            local v106 = {
                Segments = 12,
                Thickness = 0.4,
                DirectionMode = "Random",
                StrictDirection = false,
                MaxDistance = 55,
                SearchSamples = 13,
                ArcStrength = 2,
                ArcRandomness = 2,
                ArcDetail = 5,
                Wobble = 3,
                JitterRate = 35,
                PulseSpeed = 50,
                PulseStrength = 2,
                SizePulse = 1,
                DisappearTime = 0.4,
                Color = Color3.fromRGB(134, 170, 255),
                SpreadAngle = {
                    Min = 0,
                    Max = 0
                },
                Life = {
                    Min = 0.05,
                    Max = 0.2
                },
                RayParams = RaycastParams_new_ret
            };
            local v107 = VFXService.Lightning(v106, U.Torso, U.HumanoidRootPart, 25, 1.3, 0.3);
            local Model = v107.Model;

            if Model.Parent then
                local Highlight = Instance.new("Highlight");
                Highlight.OutlineColor = Color3.fromRGB(84, 158, 255);
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.FillTransparency = 1;
                Highlight.OutlineTransparency = 0;
                Highlight.Parent = Model;
            end;

            v107:Enable();
        end;
    end,

    VoltRushWR = function(p108) -- Line: 1655, Name: VoltRushWR
        -- upvalues: u1 (ref), u2 (ref), TweenService (copy), Debris (copy), VFXService (copy), SFXService (copy), Assets (copy), WorkspaceVFX (copy), MeshEmit (copy), WorkspaceMap (copy)
        local U = p108.U;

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
            BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 163;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1670
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = -u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1.85, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 1.85);
            VFXService.ShakeCamera(0, 0.55, 36.5, 0.4, 0.4, 0.4);
        end;

        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "VoltDriveLanding");
        local C = p108.C;
        local WallRelease = Assets.Particles.Shinji.VoltRush.WallRelease;
        local v109 = VFXService.Pool.Get(WallRelease.Emit);
        v109:PivotTo(C * CFrame.new(0, 9, -15));
        v109.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v109);
        MeshEmit:GroupEmit(WallRelease.Meshes:GetChildren(), C);
        VFXService.Pool.Return(v109, 5.5);
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v110 = {
            Segments = 12,
            Thickness = 0.8,
            DirectionMode = "Random",
            StrictDirection = false,
            MaxDistance = 100,
            SearchSamples = 13,
            ArcStrength = 6,
            ArcRandomness = 6,
            ArcDetail = 1,
            Wobble = 10,
            JitterRate = 55,
            PulseSpeed = 50,
            PulseStrength = 3,
            SizePulse = 1,
            DisappearTime = 0.4,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 10
            },
            Life = {
                Min = 0.05,
                Max = 0.4
            },
            RayParams = RaycastParams_new_ret
        };
        local v111 = VFXService.Lightning(v110, U.Torso, U.HumanoidRootPart, 35, 1.4, 0.4);
        local Model = v111.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(84, 158, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0;
            Highlight.Parent = Model;
        end;

        v111:Enable();
        VFXService.PointLight({
            Duration = 0.7,
            InitialRange = 35,
            EndRange = 8,
            InitialBrightness = 50,
            Parent = U.HumanoidRootPart,
            Color = Color3.fromRGB(83, 143, 255)
        });
        Debris.AddItem(VFXService.AttachLimbTrails(U), 1.8);
    end,

    VoltRushWS = function(p112) -- Line: 1758, Name: VoltRushWS
        -- upvalues: u1 (ref), u2 (ref), TweenService (copy), Debris (copy), VFXService (copy)
        local U = p112.U;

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
            BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 163;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1773
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = -u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(0.95, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 0.925);
            VFXService.ShakeCamera(0, 0.4, 18, 0.135, 0.135, 0.135);
        end;
    end
};