-- ModuleScript: LightningFlash
-- Path: ReplicatedStorage/Resources/Shinji/Effects/LightningFlash

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Assets = ClientHooks.Assets;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local RockParams = ClientHooks.RockParams;
local TargetSubject = ClientHooks.TargetSubject;
local Debris = ClientHooks.Debris;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local Vermillion = ClientHooks.Vermillion;
local MeshEmit = ClientHooks.MeshEmit;
local BeamLightning = ClientHooks.BeamLightning;
local workspace_CurrentCamera = workspace.CurrentCamera;
local Random_new_ret = Random.new();
local u1 = nil;
local u2 = nil;
local u3 = nil;
ClientHooks.OnCharacter(function(p4) -- Line: 21
    -- upvalues: u1 (ref), u2 (ref), u3 (ref)
    u1 = p4;
    u2 = p4:WaitForChild("HumanoidRootPart");
    u3 = p4:WaitForChild("Humanoid");
end);
local v483 = {
    LFRD = function(p5) -- Line: 29, Name: LFRD
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceVFX (copy), MeshEmit (copy), Debris (copy), u1 (ref), u2 (ref)
        local Request = p5.Request;
        local U = p5.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v6 = nil;
        local v7 = nil;
        local v8 = 25;
        local v9 = 0.325;

        if Request == "LFRD" then
            v6 = CFrame.new(
                2.8194418,
                -0.508786619,
                1.38236046,
                0.964430809,
                0,
                0.264335573,
                0,
                1.00000012,
                0,
                -0.264335573,
                0,
                0.964430809
            );
            v7 = CFrame.new(
                0.0311403275,
                -0.098187089,
                -5.74309921,
                -0.999340892,
                -0.0357655659,
                0.00622182526,
                -0.0346935093,
                0.991373956,
                0.126388267,
                -0.0106885834,
                0.1260892,
                -0.991961062
            );
            v8 = 30;
            v9 = 0.4;
        elseif Request == "LFRD2" then
            v6 = CFrame.new(
                -7.37346458,
                -0.709694862,
                -6.2911377,
                0.00551186735,
                0,
                -0.999984741,
                0,
                1,
                0,
                0.99998486,
                0,
                0.00551186688
            );
            v7 = CFrame.new(
                1.94730473,
                -0.378235459,
                -7.13672256,
                0.899502754,
                -0.0621660873,
                0.432470173,
                0.0116013763,
                0.992875218,
                0.118592262,
                -0.436761379,
                -0.101656824,
                0.893815041
            );
        elseif Request == "LFRD3" then
            v6 = CFrame.new(
                12.0467215,
                -0.11124754,
                4.10528564,
                0.795387805,
                0,
                0.606100917,
                0,
                1,
                0,
                -0.606100917,
                0,
                0.795387805
            );
            v7 = CFrame.new(
                4.99386692,
                -0.112663269,
                -5.15019417,
                0.893415451,
                -0.228845239,
                -0.386572987,
                0.204801381,
                0.973379076,
                -0.102905378,
                0.399831444,
                0.0127665736,
                0.916499734
            );
        elseif Request == "LFRD4" then
            v6 = CFrame.new(1.266298294, -0.711145997, 8.16119194);
            v7 = CFrame.new(
                1.31635189,
                -0.336550832,
                -8.89439392,
                -0.809041321,
                -0.0683373213,
                0.583765507,
                0.118873537,
                0.953666508,
                0.276386023,
                -0.575605154,
                0.293002009,
                -0.763432145
            );
        elseif Request == "LFRD5" then
            v6 = CFrame.new(
                1.21422482,
                -0.39571178,
                -24.4546719,
                -0.999616921,
                0,
                -0.0276788902,
                0,
                0.99999994,
                0,
                0.0276788939,
                0,
                -0.999616802
            );
            v7 = CFrame.new(
                1.64530849,
                -1.0161854,
                -10.4299545,
                -0.997628093,
                0.00245037675,
                0.0687932521,
                0.0576209947,
                0.576487601,
                0.815071762,
                -0.0376614481,
                0.817102432,
                -0.575261652
            );
            v8 = 30;
            v9 = 0.4;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local LightningFlashFinisher = Assets.Particles.Shinji.LightningFlashFinisher;
        local v10 = LightningFlashFinisher.HitFX:Clone();
        v10.Parent = WorkspaceVFX;
        v10.WorldCFrame = UprightCFrame * v7;
        local v11 = LightningFlashFinisher.DashFX:Clone();
        v11:PivotTo(UprightCFrame * v6);

        for _, child in v11:GetChildren() do
            if child.Name == "Slash" then
                child:PivotTo(child:GetPivot() * CFrame.Angles(0, math.random(-15, 15), 0));
                child:SetAttribute("Lifetime", math.random(35, 85) * 0.01);
            end;

            if child:IsA("Model") then
                local v12 = MeshEmit.new(child);
                v12:Emit(child:GetPivot(), true);
                v12:Destroy();
            end;
        end;

        v11.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v10);
        VFXService.EmitParticlesInInstance(v11);
        Debris.AddItem(v10, 3);
        Debris.AddItem(v11, 3);

        if U == u1 or (U.Torso.Position - u2.Position).Magnitude <= 20 then
            VFXService.ShakeCamera(0, 0.35, v8, v9, v9, v9);
        end;
    end,

    LFRStep = function(p13) -- Line: 100, Name: LFRStep
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy), u1 (ref), u2 (ref)
        local U = p13.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v14 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(
            -1.35582829,
            2.18204594,
            -6.56085777,
            -0.937206984,
            -0.16194123,
            0.308897942,
            -0.3413468,
            0.244097561,
            -0.907688498,
            0.0715909451,
            -0.956133604,
            -0.284048021
        );
        local LightningFlashFinisher = Assets.Particles.Shinji.LightningFlashFinisher;
        local v15 = LightningFlashFinisher.HitFX:Clone();
        v15.Parent = WorkspaceVFX;
        v15.WorldCFrame = v14;
        local v16 = LightningFlashFinisher.LightningSpin:Clone();
        v16.Parent = U.Torso;
        VFXService.EmitParticlesInInstance(v15);
        VFXService.EmitParticlesInInstance(v16);
        Debris.AddItem(v15, 3);
        Debris.AddItem(v16, 3);

        if U == u1 or (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 20 then
            VFXService.ShakeCamera(0, 0.35, 24, 0.275, 0.275, 0.275);
        end;
    end,

    LFRInit = function(p17) -- Line: 129, Name: LFRInit
        -- upvalues: u1 (ref), SFXService (copy), Vermillion (copy), Assets (copy), VFXService (copy), WorkspaceVFX (copy), Debris (copy), u2 (ref)
        local U = p17.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        if U == u1 or p17.V then
            SFXService.PlaySound("LightningFlashFinisherReal"):AddTag("SFXFadeOnRespawn");
            Vermillion.Lighting.Flash({
                InDuration = 0.05,
                OutDuration = 0.3,
                Duration = 0.1,
                Brightness = 0.016,
                Contrast = 0.75,
                Saturation = 0.2,
                Color = Color3.fromRGB(255, 255, 255)
            });
        else
            SFXService.PlaySoundInInstance(U.HumanoidRootPart, "LightningFlashFinisherReal");
        end;

        for _, child in U.HumanoidRootPart:GetChildren() do
            if child:IsA("Sound") and child.Name == "LightningFlashStart" then
                child:Destroy();
                break;
            end;
        end;

        local LightningFlashFinisher = Assets.Particles.Shinji.LightningFlashFinisher;
        local v18 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(
            0.0311441422,
            0.114133835,
            -3.62686348,
            -0.990784168,
            0.0477328524,
            0.126760945,
            0.110999495,
            0.822461486,
            0.557885349,
            -0.077626586,
            0.566814423,
            -0.820179999
        );
        local Trail = LightningFlashFinisher.Trail;
        local v19 = LightningFlashFinisher.HitFX:Clone();
        v19.Parent = WorkspaceVFX;
        local v20 = LightningFlashFinisher.Flash:Clone();
        v20.Parent = WorkspaceVFX;
        v19.WorldCFrame = v18;
        v20.WorldCFrame = v18;
        v19.Attachment.Flash1:Destroy();
        v19.Attachment.Flash2:Destroy();
        local u21 = {};

        for _, v in { "Right Arm", "Left Arm", "Right Leg", "Left Leg" } do
            local v22 = U:FindFirstChild(v);

            if v22 ~= nil and v22.Parent ~= nil then
                local v23 = Trail:Clone();
                table.insert(u21, v23);
                v23.Parent = v22;
            end;
        end;

        VFXService.EmitParticlesInInstance(v19);
        VFXService.EmitParticlesInInstance(v20);
        Debris.AddList({ v19, v20 }, 3);
        task.delay(3.5, function() -- Line: 186
            -- upvalues: u21 (copy), VFXService (ref), Debris (ref)
            for _, v in u21 do
                if v ~= nil and v.Parent ~= nil then
                    VFXService.TweenBeamTransparency(v["1"], 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                    VFXService.TweenBeamTransparency(v["2"], 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                    VFXService.TweenBeamTransparency(v["3"], 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                end;
            end;

            Debris.AddList(u21, 1);
        end);

        if U == u1 or (p17.V or (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 23) then
            VFXService.ShakeCamera(0, 0.35, 24, 0.275, 0.275, 0.275);
        end;
    end,

    LFRSlam = function(p24) -- Line: 203, Name: LFRSlam
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), MeshEmit (copy), Debris (copy), Vermillion (copy), u2 (ref), Random_new_ret (copy), BeamLightning (copy)
        local A = p24.A;
        local v25 = {};
        local LightningFlashFinisher = Assets.Particles.Shinji.LightningFlashFinisher;
        local Beam2 = LightningFlashFinisher.Beam2;
        local v26 = LightningFlashFinisher.SmashFX:Clone();
        v26:PivotTo(A);
        local CFrame2 = v26.SmashFX.CFrame;
        v26.Parent = WorkspaceVFX;
        local v27 = CFrame2 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0);
        local Tile = VFXService.GetTile(CFrame2.Position);
        VFXService.GetCircularRocksProperties(v25, CFrame2 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 8.5, 11 }, 5, { 4, 5 }, { 4, 5 }, { 4, 5 }, 0, 0, 0, { "Grow", "Sink" }, 5, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0.32, 0.36 }, nil, nil, 2);
        VFXService.GetCircularRocksProperties(v25, CFrame2 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 14, 19 }, 6, { 4.5, 7 }, { 4.5, 7 }, { 4.5, 7 }, 0, 0, 0, { "Grow", "Sink" }, 5, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0.5, 0.6 }, nil, nil, 2);
        VFXService.GetCircularRocksProperties(v25, v27, { 15, 19 }, 3, { 8, 13 }, { 5.75, 7.25 }, { 4.75, 6.25 }, 0, 0, 0, { "Grow", "Sink" }, 6, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0.15, 0.2 }, nil, nil, 2.15);
        VFXService.GetCircularRocksProperties(v25, v27, { 15, 19 }, 5, { 9, 15 }, { 9.5, 10.5 }, { 8.5, 9.5 }, 0, 0, 0, { "Grow", "Sink" }, 6, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0.15, 0.2 }, nil, nil, 3.5);
        VFXService.GetCircularRocksProperties(v25, CFrame2 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0), { 5.5, 7.5 }, 4, { 3, 5 }, { 3, 5 }, { 3, 5 }, 0, 0, 0, { "Grow", "Sink" }, 5, false, {
            IncludeDuplicate = false
        }, nil, nil, { 0.32, 0.36 }, nil, nil, 2);

        for _, child in v26:GetChildren() do
            if child:IsA("Model") then
                local v28 = MeshEmit.new(child);
                v28:Emit(child:GetPivot(), true);
                v28:Destroy();
            end;
        end;

        VFXService.EmitParticlesInInstance(v26);
        Debris.AddItem(v26, 5);

        if p24.S then
            VFXService.ShakeCamera(0, 0.7, 32, 0.45, 0.45, 0.45);
            Vermillion.Lighting.Flash({
                InDuration = 0.05,
                OutDuration = 0.3,
                Duration = 0.1,
                Brightness = 0.016,
                Contrast = 0.75,
                Saturation = 0.2,
                Color = Color3.fromRGB(255, 255, 255)
            });
        elseif (u2.Position - A.Position).Magnitude <= 40 then
            VFXService.ShakeCamera(0, 0.7, 32, 0.45, 0.45, 0.45);
        end;

        VFXService.ApplyCircularRocksProperties(v25);
        VFXService.Crater.FlyingRocksSimulated({
            Direction = "Up",
            Amount = 11,
            MinSize = Vector3.new(1.4, 1.4, 1.4),
            MaxSize = Vector3.new(3, 3, 3),
            SpeedMin = 80,
            SpeedMax = 100,
            SpreadAngle = 63,
            Lifetime = 5,
            Bounciness = 0.2,
            Friction = 0.25,
            Origin = CFrame2,
            Gravity = workspace.Gravity
        });
        VFXService.DestroyTile(Tile);

        for i = 1, 15 do
            local v29 = LightningFlashFinisher.LightningStrike:Clone();
            v29:PivotTo(CFrame2 * CFrame.Angles(Random_new_ret:NextNumber(-1.5707963267948966, 1.5707963267948966), 0, Random_new_ret:NextNumber(-1.5707963267948966, 1.5707963267948966)));
            local v30 = math.random(60, 270) * 0.01;
            local v31 = math.random(40, 400) * 0.01;
            BeamLightning.new(v29.Top, v29.Bottom, 7, 4, CFrame.new(math.random(-5, 5), 0, 0), 1 / v31, math.random(2, 4) / v31, math.random(2, 4) / v31, 0.5 / v30, "Cubic", "Out", 0.25, 0.75, nil, Beam2):Destroy(0.25 / v30, 0.55 / v30, "Bounce", "Out");
            task.wait(0.04);
            local _ = i;
        end;
    end,

    LFRKnee = function(p32) -- Line: 286, Name: LFRKnee
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy), MeshEmit (copy), u1 (ref), u2 (ref), RockParams (copy), Random_new_ret (copy), BeamLightning (copy)
        local U = p32.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local LightningFlashFinisher = Assets.Particles.Shinji.LightningFlashFinisher;
        local Beam2 = LightningFlashFinisher.Beam2;
        local v33 = LightningFlashFinisher.KneeFX:Clone();
        local v34 = UprightCFrame * CFrame.new(
            -1.05958843,
            4.51680708,
            -4.94721603,
            1,
            0,
            0,
            0,
            0.707106829,
            -0.707106829,
            0,
            0.707106829,
            0.707106829
        );
        v33:PivotTo(v34);
        v33.M6:PivotTo(v33.M6:GetPivot() * CFrame.Angles(0, math.random(-15, 15), 0));
        local v35 = v33.KneeFX:Clone();
        v35.Parent = WorkspaceVFX;
        Debris.AddItem(v35, 4);
        VFXService.CraterSmoke(v34.Position, 10);

        for _, child in v33:GetChildren() do
            if child:IsA("Model") then
                local v36 = MeshEmit.new(child);
                v36:Emit(child:GetPivot(), true);
                v36:Destroy();
            end;
        end;

        VFXService.EmitParticlesInInstance(v35);
        v33:Destroy();

        if U == u1 or (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 20 then
            VFXService.ShakeCamera(0, 0.425, 29, 0.4, 0.4, 0.4);
        end;

        for i = 1, 12 do
            local v37 = {};
            local u38 = LightningFlashFinisher.LightningRod:Clone();
            u38:PivotTo(v34);
            local Position = v34.Position;
            local v39 = math.random(12, 35) * (math.random(1, 2) == 1 and 1 or -1);
            local math_random_ret = math.random(12, 35);
            local v40 = math.random(1, 2) == 1 and 1 or -1;
            local v41 = Position + vector.create(v39, 0, math_random_ret * v40);
            local v42 = workspace:Raycast(v41, Vector3.new(0, -50, 0), RockParams);

            if v42 then
                u38.Bottom.Position = v42.Position;
            end;

            local v43 = math.random(60, 270) * 0.01;
            local v44 = math.random(90, 400) * 0.01;
            local v45 = 0.25 / v43;
            u38.Parent = WorkspaceVFX;
            local v46 = u38.Bottom.CFrame + Vector3.new(0, 3, 0);
            local v47 = Random_new_ret:NextNumber(0.5, 1);
            local v48 = v46 * CFrame.Angles(0, VFXService.GetRandomAngle(), 0);
            VFXService.GetCircularRocksProperties(v37, v48, { 2, 3.5 }, 2, { 1.8, 5 }, { 1.6, 2.5 }, { 1.6, 2.5 }, 0, 0, 0, { "Grow", "Shrink" }, 4, false, {
                IncludeDuplicate = false
            }, nil, 0, { 0.05, 0.1 }, 0, nil, 2);
            VFXService.GetCircularRocksProperties(v37, v48, { 2, 3.5 }, 2, { 1.8, 5 }, { 1.6, 2.5 }, { 1.6, 2.5 }, 0, 0, 0, { "Grow", "Shrink" }, 4, false, {
                IncludeDuplicate = false
            }, nil, 0, { 0.05, 0.1 }, 0, nil, 2);
            BeamLightning.new(u38.Top, u38.Bottom, 7, 4, CFrame.new(math.random(-5, 5), 0, 0), 1 / v44, math.random(2, 4) / v44, math.random(2, 4) / v44, 0.5 / v43, "Cubic", "Out", 0.25, 0.75, nil, Beam2):Destroy(v45, 0.55 / v43, "Bounce", "Out");
            VFXService.EmitParticlesInInstance(u38);
            Debris.AddItem(u38, 3.5);
            VFXService.ApplyCircularRocksProperties(v37);
            local vector_create_ret = vector.create(v47, v47, v47);
            VFXService.Crater.FlyingRocksSimulated({
                Direction = "Up",
                Amount = 2,
                SpeedMin = 50,
                SpeedMax = 72,
                SpreadAngle = 65,
                Lifetime = 2,
                Bounciness = 0.2,
                Friction = 0.25,
                Origin = v46,
                MinSize = vector_create_ret,
                MaxSize = vector_create_ret,
                Gravity = workspace.Gravity
            });
            task.delay(v45, function() -- Line: 363
                -- upvalues: u38 (copy)
                if u38 ~= nil and u38.Parent ~= nil then
                    for _, descendant in u38.Bottom:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end;
            end);

            if U == u1 then
                VFXService.ShakeCamera(0, 0.225, 15, 0.125, 0.125, 0.125);
            end;

            task.wait(0.04);
            local _ = i;
        end;
    end,

    LFRInvis = function(p49) -- Line: 379, Name: LFRInvis
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p49.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "IE", true);

        for _, descendant in U:GetDescendants() do
            if descendant:GetAttribute("IE") == nil then
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant:SetAttribute("IE", descendant.Transparency);
                    descendant.Transparency = 1;
                end;

                if descendant:IsA("BillboardGui") and descendant.Name ~= "ConsoleLockOnUI" or descendant:IsA("Highlight") then
                    descendant:SetAttribute("IE", descendant.Enabled);
                    descendant.Enabled = false;
                end;
            end;
        end;

        local u50 = nil;
        VFXService.CreateBind(U, "IE", function() -- Line: 401
            -- upvalues: u50 (ref), U (copy)
            if u50 ~= nil then
                u50:Disconnect();
            end;

            u50 = nil;

            if U ~= nil and U.Parent ~= nil then
                for _, descendant in U:GetDescendants() do
                    if descendant:GetAttribute("IE") ~= nil then
                        local Attribute = descendant:GetAttribute("IE");
                        local v51 = typeof(Attribute);

                        if v51 == "number" then
                            descendant:SetAttribute("IE", nil);
                            descendant.Transparency = Attribute;
                        elseif v51 == "boolean" then
                            descendant:SetAttribute("IE", nil);
                            descendant.Enabled = Attribute;
                        end;
                    end;
                end;
            end;
        end);
        u50 = U.ChildAdded:Connect(function(u52) -- Line: 422
            -- upvalues: U (copy)
            if U == nil or U.Parent == nil then
                return;
            end;

            if u52:IsA("BasePart") then
                u52:SetAttribute("IE", u52.Transparency);
                u52.Transparency = 1;

                for _, descendant in u52:GetDescendants() do
                    if descendant:GetAttribute("IE") == nil then
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            descendant:SetAttribute("IE", descendant.Transparency);
                            descendant.Transparency = 1;
                        end;

                        if descendant:IsA("BillboardGui") and descendant.Name ~= "ConsoleLockOnUI" or descendant:IsA("Highlight") then
                            descendant:SetAttribute("IE", descendant.Enabled);
                            descendant.Enabled = false;
                        end;
                    end;
                end;
            else
                for _, descendant in u52:GetDescendants() do
                    if descendant:GetAttribute("IE") == nil then
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            descendant:SetAttribute("IE", descendant.Transparency);
                            descendant.Transparency = 1;
                        end;

                        if descendant:IsA("BillboardGui") and descendant.Name ~= "ConsoleLockOnUI" or descendant:IsA("Highlight") then
                            descendant:SetAttribute("IE", descendant.Enabled);
                            descendant.Enabled = false;
                        end;
                    end;
                end;

                task.spawn(function() -- Line: 450
                    -- upvalues: u52 (copy), U (ref)
                    task.wait();

                    if u52 ~= nil and (u52.Parent ~= nil and u52.Parent == U) then
                        for _, descendant in u52:GetDescendants() do
                            if descendant:GetAttribute("IE") == nil then
                                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                    descendant:SetAttribute("IE", descendant.Transparency);
                                    descendant.Transparency = 1;
                                end;

                                if descendant:IsA("BillboardGui") and descendant.Name ~= "ConsoleLockOnUI" or descendant:IsA("Highlight") then
                                    descendant:SetAttribute("IE", descendant.Enabled);
                                    descendant.Enabled = false;
                                end;
                            end;
                        end;
                    end;
                end);
            end;

            for _, descendant in U:GetDescendants() do
                if descendant:GetAttribute("IE") == nil then
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        descendant:SetAttribute("IE", descendant.Transparency);
                        descendant.Transparency = 1;
                    end;

                    if descendant:IsA("BillboardGui") and descendant.Name ~= "ConsoleLockOnUI" or descendant:IsA("Highlight") then
                        descendant:SetAttribute("IE", descendant.Enabled);
                        descendant.Enabled = false;
                    end;
                end;
            end;
        end);
        local u53 = Assets.Particles.Shinji.LightningFlashFinisher.LightningTwitch:Clone();
        u53.Attach.Part0 = U.Torso;
        u53.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(u53);
        Debris.AddItem(u53, 1);
        task.delay(0.5, function() -- Line: 487
            -- upvalues: u53 (copy)
            if u53 ~= nil and u53.Parent ~= nil then
                for _, v in u53:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;
            end;
        end);
    end,

    LightningFlashFK = function(p54) -- Line: 497, Name: LightningFlashFK
        -- upvalues: SFXService (copy), u2 (ref), TweenService (copy), u1 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p54.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p54.T;
        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "LightningFlashFinisherUser");

        if T ~= nil and T.Parent ~= nil then
            SFXService.PlaySoundInInstance(T.HumanoidRootPart, "LightningFlashFinisherVictim");
        end;

        local function Push(p55, p56, p57) -- Line: 510
            -- upvalues: u2 (ref), TweenService (ref)
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(125000, 0, 125000);
            BodyVelocity.Parent = u2;
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = p55;
            local v58 = TweenService:Create(NumberValue, p56, {
                Value = p57
            });
            v58.Completed:Once(function() -- Line: 517
                -- upvalues: BodyVelocity (copy)
                if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                    BodyVelocity:Destroy();
                end;
            end);
            task.spawn(function() -- Line: 522
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            v58:Play();
        end;

        if U == u1 then
            Push(70, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), 5);
            VFXService.ShakeCamera(0, 0.35, 24, 0.325, 0.325, 0.325);
        elseif T == u1 then
            VFXService.ShakeCamera(0, 0.35, 24, 0.325, 0.325, 0.325);
        end;

        local Finisher = Assets.Particles.Shinji.LightningFlash.Finisher;
        local u59 = Finisher.WindBeams:Clone();
        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);
        local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

        for _, v in u59:QueryDescendants("Beam") do
            v.Enabled = true;
            local Brightness = v.Brightness;
            local LightEmission = v.LightEmission;
            v.Brightness = 0;
            v.LightEmission = 1;
            TweenService:Create(v, TweenInfo_new_ret, {
                LightEmission = LightEmission,
                Brightness = Brightness
            }):Play();
        end;

        u59:PivotTo(U.HumanoidRootPart.CFrame * CFrame.new(0, 0, -3.22998046875) * CFrame_Angles_ret * CFrame.new(0, -2, 0) * CFrame.Angles(0, math.random(-3, 3), 0));
        local v60 = TweenService:Create(u59.WindBeams, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            CFrame = u59.WindBeams.CFrame * CFrame.Angles(0, -2.6179938779914944, 0)
        });
        v60.Completed:Once(function() -- Line: 562
            -- upvalues: u59 (copy)
            if u59 ~= nil and u59.Parent ~= nil then
                u59:Destroy();
            end;
        end);
        u59.Parent = WorkspaceVFX;
        v60:Play();
        local TweenInfo_new_ret2 = TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local u61 = {
            Width0 = 0,
            Width1 = 0
        };
        task.delay(0.25, function() -- Line: 571
            -- upvalues: u59 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u61 (copy), Debris (ref)
            if u59 ~= nil and u59.Parent ~= nil then
                for _, v in u59:QueryDescendants("Beam") do
                    TweenService:Create(v, TweenInfo_new_ret2, u61):Play();
                end;

                Debris.AddItem(u59, 0.5);
            end;
        end);
        local u62 = { "rbxassetid://119827538140482", "rbxassetid://94766371110676", "rbxassetid://123208912741587", "rbxassetid://134867710844761", "rbxassetid://83366600435524", "rbxassetid://128353111761737", "rbxassetid://136296600784735", "rbxassetid://104535960303264", "rbxassetid://96504567036241", "rbxassetid://126248396869379", "rbxassetid://81245934474468", "rbxassetid://112557701311012", "rbxassetid://136395168077016", "rbxassetid://140506293591590", "rbxassetid://133281062308678", "rbxassetid://81505048695528", "rbxassetid://18799643112" };

        local function PlayTextures(u63, p64) -- Line: 600
            -- upvalues: TweenService (ref), u62 (copy)
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local v65 = TweenService:Create(NumberValue, TweenInfo.new(p64, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Value = 17
            });
            task.spawn(function() -- Line: 604
                -- upvalues: u63 (copy), NumberValue (copy), u62 (ref)
                while u63 ~= nil and u63.Parent ~= nil do
                    local math_round_ret = math.round(NumberValue.Value);
                    u63.Texture = u62[math_round_ret];

                    if math_round_ret == 17 then
                        break;
                    end;

                    task.wait();
                end;
            end);
            v65:Play();
        end;

        local function MeshCombo1(p66, p67, p68) -- Line: 619
            -- upvalues: Finisher (copy), CFrame_Angles_ret (copy), TweenService (ref), WorkspaceVFX (ref), PlayTextures (copy), Debris (ref)
            local v69 = Finisher.ring:Clone();
            local v70 = p66 * CFrame.new(0, 0, 4 * p67) * CFrame_Angles_ret;
            local v71 = 0.35 * p68;
            local TweenInfo_new_ret3 = TweenInfo.new(v71, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret4 = TweenInfo.new(0.55 * p68, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local v72 = {
                Transparency = 1
            };
            v69.CFrame = v70;
            local v73 = TweenService:Create(v69, TweenInfo_new_ret3, {
                CFrame = v70 * CFrame.new(0, -5 * p67, 0)
            });
            local v74 = TweenService:Create(v69.Decal, TweenInfo_new_ret3, v72);
            local v75 = TweenService:Create(v69.Mesh, TweenInfo_new_ret3, {
                Scale = Vector3.new(-2.297, -5, -2.283) * p67
            });
            local v76 = Finisher.ring2:Clone();
            v76.CFrame = v70;
            local v77 = TweenService:Create(v76, TweenInfo_new_ret4, {
                CFrame = v70 * CFrame.new(0, -9 * p67, 0) * CFrame_Angles_ret
            });
            local v78 = TweenService:Create(v76.Decal, TweenInfo_new_ret4, v72);
            local v79 = TweenService:Create(v76.Mesh, TweenInfo_new_ret4, {
                Scale = Vector3.new(-5.034, -0.5, -5.004) * p67
            });
            local v80 = Finisher.RunSwirls2:Clone();
            local v81 = p66 * CFrame.new(0, 0, -5 * p67);
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-180, 180);
            v80.CFrame = v81 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0);
            local v82 = Finisher.mesh:Clone();
            v82.CFrame = p66 * CFrame.new(0, 0, -10 * p67) * CFrame_Angles_ret;
            local v83 = 10 * p67;
            local v84 = TweenService:Create(v82, TweenInfo.new(0.5 * p68, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = v82.Size + vector.create(v83, 0, v83),
                CFrame = v82.CFrame * CFrame.new(0, v83, 0)
            });
            v69.Parent = WorkspaceVFX;
            v76.Parent = WorkspaceVFX;
            v80.Parent = WorkspaceVFX;
            v82.Parent = WorkspaceVFX;
            v73:Play();
            v74:Play();
            v75:Play();
            v77:Play();
            v78:Play();
            v79:Play();
            PlayTextures(v80.Decal, v71);
            v84:Play();
            Debris.AddItem(v69, 3);
            Debris.AddItem(v76, 3);
            Debris.AddItem(v80, 3);
            Debris.AddItem(v82, 3);
        end;

        local TweenInfo_new_ret3 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        (function(p85, p86, p87, p88, p89) -- Line: 660, Name: Kick
            -- upvalues: Finisher (copy), U (copy), WorkspaceVFX (ref), VFXService (ref), MeshCombo1 (copy), TweenService (ref), TweenInfo_new_ret3 (copy), u61 (copy), T (copy), Debris (ref)
            local v90 = Finisher.KickBeam:Clone();
            local CFrame2 = U.HumanoidRootPart.CFrame;
            v90.Attach.Part0 = U.HumanoidRootPart;
            v90.Main.Orientation = p85;
            v90.Attachment.Orientation = p88;
            v90.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v90);
            MeshCombo1(CFrame2, 1, 1);

            if p87 then
                TweenService:Create(v90.Attach, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    C0 = v90.Attach.C0 * CFrame.Angles(-1.5707963267948966, 0, 0)
                }):Play();
            else
                TweenService:Create(v90.Main, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Orientation = p86
                }):Play();
            end;

            for _, v in v90:QueryDescendants("Beam") do
                TweenService:Create(v, TweenInfo_new_ret3, u61):Play();
            end;

            if T ~= nil and T.Parent ~= nil then
                if p89 then
                    local v91 = Finisher.Container.HitV2:Clone();
                    v91.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v91);
                    Debris.AddItem(v91, 3.25);
                else
                    local v92 = Finisher.Container.HitV1:Clone();
                    v92.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v92);
                    Debris.AddItem(v92, 3.25);
                end;
            end;

            Debris.AddItem(v90, 1.5);
        end)(Vector3.new(0, 90, 0), Vector3.new(0, -35, 0), nil, Vector3.new(0, 0, 0), nil);
    end,

    LightningFlashFK2 = function(p93) -- Line: 696, Name: LightningFlashFK2
        -- upvalues: u2 (ref), TweenService (copy), u1 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p93.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p93.T;

        local function v98(p94, p95, p96) -- Line: 704
            -- upvalues: u2 (ref), TweenService (ref)
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(200000, 0, 200000);
            BodyVelocity.Parent = u2;
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = p94;
            local v97 = TweenService:Create(NumberValue, p95, {
                Value = p96
            });
            v97.Completed:Once(function() -- Line: 711
                -- upvalues: BodyVelocity (copy)
                if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                    BodyVelocity:Destroy();
                end;
            end);
            task.spawn(function() -- Line: 716
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            v97:Play();
        end;

        if U == u1 then
            v98(63, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), 5);
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        elseif T == u1 then
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        end;

        local Finisher = Assets.Particles.Shinji.LightningFlash.Finisher;
        local u99 = { "rbxassetid://119827538140482", "rbxassetid://94766371110676", "rbxassetid://123208912741587", "rbxassetid://134867710844761", "rbxassetid://83366600435524", "rbxassetid://128353111761737", "rbxassetid://136296600784735", "rbxassetid://104535960303264", "rbxassetid://96504567036241", "rbxassetid://126248396869379", "rbxassetid://81245934474468", "rbxassetid://112557701311012", "rbxassetid://136395168077016", "rbxassetid://140506293591590", "rbxassetid://133281062308678", "rbxassetid://81505048695528", "rbxassetid://18799643112" };

        local function u103(u100, p101) -- Line: 758
            -- upvalues: TweenService (ref), u99 (copy)
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local v102 = TweenService:Create(NumberValue, TweenInfo.new(p101, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Value = 17
            });
            task.spawn(function() -- Line: 762
                -- upvalues: u100 (copy), NumberValue (copy), u99 (ref)
                while u100 ~= nil and u100.Parent ~= nil do
                    local math_round_ret = math.round(NumberValue.Value);
                    u100.Texture = u99[math_round_ret];

                    if math_round_ret == 17 then
                        break;
                    end;

                    task.wait();
                end;
            end);
            v102:Play();
        end;

        local u104 = {
            Width0 = 0,
            Width1 = 0
        };
        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);

        local function u124(p105, p106, p107) -- Line: 780
            -- upvalues: Finisher (copy), CFrame_Angles_ret (copy), TweenService (ref), WorkspaceVFX (ref), u103 (copy), Debris (ref)
            local v108 = Finisher.ring:Clone();
            local v109 = p105 * CFrame.new(0, 0, 4 * p106) * CFrame_Angles_ret;
            local v110 = 0.35 * p107;
            local TweenInfo_new_ret = TweenInfo.new(v110, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(0.55 * p107, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local v111 = {
                Transparency = 1
            };
            v108.CFrame = v109;
            local v112 = TweenService:Create(v108, TweenInfo_new_ret, {
                CFrame = v109 * CFrame.new(0, -5 * p106, 0)
            });
            local v113 = TweenService:Create(v108.Decal, TweenInfo_new_ret, v111);
            local v114 = TweenService:Create(v108.Mesh, TweenInfo_new_ret, {
                Scale = Vector3.new(-2.297, -5, -2.283) * p106
            });
            local v115 = Finisher.ring2:Clone();
            v115.CFrame = v109;
            local v116 = TweenService:Create(v115, TweenInfo_new_ret2, {
                CFrame = v109 * CFrame.new(0, -9 * p106, 0) * CFrame_Angles_ret
            });
            local v117 = TweenService:Create(v115.Decal, TweenInfo_new_ret2, v111);
            local v118 = TweenService:Create(v115.Mesh, TweenInfo_new_ret2, {
                Scale = Vector3.new(-5.034, -0.5, -5.004) * p106
            });
            local v119 = Finisher.RunSwirls2:Clone();
            local v120 = p105 * CFrame.new(0, 0, -5 * p106);
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-180, 180);
            v119.CFrame = v120 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0);
            local v121 = Finisher.mesh:Clone();
            v121.CFrame = p105 * CFrame.new(0, 0, -10 * p106) * CFrame_Angles_ret;
            local v122 = 10 * p106;
            local v123 = TweenService:Create(v121, TweenInfo.new(0.5 * p107, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = v121.Size + vector.create(v122, 0, v122),
                CFrame = v121.CFrame * CFrame.new(0, v122, 0)
            });
            v108.Parent = WorkspaceVFX;
            v115.Parent = WorkspaceVFX;
            v119.Parent = WorkspaceVFX;
            v121.Parent = WorkspaceVFX;
            v112:Play();
            v113:Play();
            v114:Play();
            v116:Play();
            v117:Play();
            v118:Play();
            u103(v119.Decal, v110);
            v123:Play();
            Debris.AddItem(v108, 3);
            Debris.AddItem(v115, 3);
            Debris.AddItem(v119, 3);
            Debris.AddItem(v121, 3);
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        (function(p125, p126, p127, p128, p129) -- Line: 821, Name: Kick
            -- upvalues: Finisher (copy), U (copy), WorkspaceVFX (ref), VFXService (ref), u124 (copy), TweenService (ref), TweenInfo_new_ret (copy), u104 (copy), T (copy), Debris (ref)
            local v130 = Finisher.KickBeam:Clone();
            local CFrame2 = U.HumanoidRootPart.CFrame;
            v130.Attach.Part0 = U.HumanoidRootPart;
            v130.Main.Orientation = p125;
            v130.Attachment.Orientation = p128;
            v130.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v130);
            u124(CFrame2, 1, 1);

            if p127 then
                TweenService:Create(v130.Attach, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    C0 = v130.Attach.C0 * CFrame.Angles(-1.5707963267948966, 0, 0)
                }):Play();
            else
                TweenService:Create(v130.Main, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Orientation = p126
                }):Play();
            end;

            for _, v in v130:QueryDescendants("Beam") do
                TweenService:Create(v, TweenInfo_new_ret, u104):Play();
            end;

            if T ~= nil and T.Parent ~= nil then
                if p129 then
                    local v131 = Finisher.Container.HitV2:Clone();
                    v131.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v131);
                    Debris.AddItem(v131, 3.25);
                else
                    local v132 = Finisher.Container.HitV1:Clone();
                    v132.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v132);
                    Debris.AddItem(v132, 3.25);
                end;
            end;

            Debris.AddItem(v130, 1.5);
        end)(Vector3.new(0, 90, 0), Vector3.new(0, -35, 0), nil, Vector3.new(0, 0, 0), nil);
    end,

    LightningFlashFK3 = function(p133) -- Line: 857, Name: LightningFlashFK3
        -- upvalues: u2 (ref), TweenService (copy), u1 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p133.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p133.T;

        local function v138(p134, p135, p136) -- Line: 865
            -- upvalues: u2 (ref), TweenService (ref)
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(200000, 0, 200000);
            BodyVelocity.Parent = u2;
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = p134;
            local v137 = TweenService:Create(NumberValue, p135, {
                Value = p136
            });
            v137.Completed:Once(function() -- Line: 872
                -- upvalues: BodyVelocity (copy)
                if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                    BodyVelocity:Destroy();
                end;
            end);
            task.spawn(function() -- Line: 877
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            v137:Play();
        end;

        if U == u1 then
            v138(63, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), 5);
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        elseif T == u1 then
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        end;

        local Finisher = Assets.Particles.Shinji.LightningFlash.Finisher;
        local u139 = { "rbxassetid://119827538140482", "rbxassetid://94766371110676", "rbxassetid://123208912741587", "rbxassetid://134867710844761", "rbxassetid://83366600435524", "rbxassetid://128353111761737", "rbxassetid://136296600784735", "rbxassetid://104535960303264", "rbxassetid://96504567036241", "rbxassetid://126248396869379", "rbxassetid://81245934474468", "rbxassetid://112557701311012", "rbxassetid://136395168077016", "rbxassetid://140506293591590", "rbxassetid://133281062308678", "rbxassetid://81505048695528", "rbxassetid://18799643112" };

        local function u143(u140, p141) -- Line: 919
            -- upvalues: TweenService (ref), u139 (copy)
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local v142 = TweenService:Create(NumberValue, TweenInfo.new(p141, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Value = 17
            });
            task.spawn(function() -- Line: 923
                -- upvalues: u140 (copy), NumberValue (copy), u139 (ref)
                while u140 ~= nil and u140.Parent ~= nil do
                    local math_round_ret = math.round(NumberValue.Value);
                    u140.Texture = u139[math_round_ret];

                    if math_round_ret == 17 then
                        break;
                    end;

                    task.wait();
                end;
            end);
            v142:Play();
        end;

        local u144 = {
            Width0 = 0,
            Width1 = 0
        };
        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);

        local function u164(p145, p146, p147) -- Line: 941
            -- upvalues: Finisher (copy), CFrame_Angles_ret (copy), TweenService (ref), WorkspaceVFX (ref), u143 (copy), Debris (ref)
            local v148 = Finisher.ring:Clone();
            local v149 = p145 * CFrame.new(0, 0, 4 * p146) * CFrame_Angles_ret;
            local v150 = 0.35 * p147;
            local TweenInfo_new_ret = TweenInfo.new(v150, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(0.55 * p147, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local v151 = {
                Transparency = 1
            };
            v148.CFrame = v149;
            local v152 = TweenService:Create(v148, TweenInfo_new_ret, {
                CFrame = v149 * CFrame.new(0, -5 * p146, 0)
            });
            local v153 = TweenService:Create(v148.Decal, TweenInfo_new_ret, v151);
            local v154 = TweenService:Create(v148.Mesh, TweenInfo_new_ret, {
                Scale = Vector3.new(-2.297, -5, -2.283) * p146
            });
            local v155 = Finisher.ring2:Clone();
            v155.CFrame = v149;
            local v156 = TweenService:Create(v155, TweenInfo_new_ret2, {
                CFrame = v149 * CFrame.new(0, -9 * p146, 0) * CFrame_Angles_ret
            });
            local v157 = TweenService:Create(v155.Decal, TweenInfo_new_ret2, v151);
            local v158 = TweenService:Create(v155.Mesh, TweenInfo_new_ret2, {
                Scale = Vector3.new(-5.034, -0.5, -5.004) * p146
            });
            local v159 = Finisher.RunSwirls2:Clone();
            local v160 = p145 * CFrame.new(0, 0, -5 * p146);
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-180, 180);
            v159.CFrame = v160 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0);
            local v161 = Finisher.mesh:Clone();
            v161.CFrame = p145 * CFrame.new(0, 0, -10 * p146) * CFrame_Angles_ret;
            local v162 = 10 * p146;
            local v163 = TweenService:Create(v161, TweenInfo.new(0.5 * p147, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = v161.Size + vector.create(v162, 0, v162),
                CFrame = v161.CFrame * CFrame.new(0, v162, 0)
            });
            v148.Parent = WorkspaceVFX;
            v155.Parent = WorkspaceVFX;
            v159.Parent = WorkspaceVFX;
            v161.Parent = WorkspaceVFX;
            v152:Play();
            v153:Play();
            v154:Play();
            v156:Play();
            v157:Play();
            v158:Play();
            u143(v159.Decal, v150);
            v163:Play();
            Debris.AddItem(v148, 3);
            Debris.AddItem(v155, 3);
            Debris.AddItem(v159, 3);
            Debris.AddItem(v161, 3);
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        (function(p165, p166, p167, p168, p169) -- Line: 982, Name: Kick
            -- upvalues: Finisher (copy), U (copy), WorkspaceVFX (ref), VFXService (ref), u164 (copy), TweenService (ref), TweenInfo_new_ret (copy), u144 (copy), T (copy), Debris (ref)
            local v170 = Finisher.KickBeam:Clone();
            local CFrame2 = U.HumanoidRootPart.CFrame;
            v170.Attach.Part0 = U.HumanoidRootPart;
            v170.Main.Orientation = p165;
            v170.Attachment.Orientation = p168;
            v170.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v170);
            u164(CFrame2, 1, 1);

            if p167 then
                TweenService:Create(v170.Attach, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    C0 = v170.Attach.C0 * CFrame.Angles(-1.5707963267948966, 0, 0)
                }):Play();
            else
                TweenService:Create(v170.Main, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Orientation = p166
                }):Play();
            end;

            for _, v in v170:QueryDescendants("Beam") do
                TweenService:Create(v, TweenInfo_new_ret, u144):Play();
            end;

            if T ~= nil and T.Parent ~= nil then
                if p169 then
                    local v171 = Finisher.Container.HitV2:Clone();
                    v171.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v171);
                    Debris.AddItem(v171, 3.25);
                else
                    local v172 = Finisher.Container.HitV1:Clone();
                    v172.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v172);
                    Debris.AddItem(v172, 3.25);
                end;
            end;

            Debris.AddItem(v170, 1.5);
        end)(Vector3.new(0, 90, 0), Vector3.new(0, -35, 0), nil, Vector3.new(0, 0, 0), true);
    end,

    LightningFlashFK4 = function(p173) -- Line: 1018, Name: LightningFlashFK4
        -- upvalues: u2 (ref), TweenService (copy), u1 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p173.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p173.T;

        local function v178(p174, p175, p176) -- Line: 1026
            -- upvalues: u2 (ref), TweenService (ref)
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(200000, 0, 200000);
            BodyVelocity.Parent = u2;
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = p174;
            local v177 = TweenService:Create(NumberValue, p175, {
                Value = p176
            });
            v177.Completed:Once(function() -- Line: 1033
                -- upvalues: BodyVelocity (copy)
                if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                    BodyVelocity:Destroy();
                end;
            end);
            task.spawn(function() -- Line: 1038
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            v177:Play();
        end;

        if U == u1 then
            v178(63, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), 5);
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        elseif T == u1 then
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        end;

        local Finisher = Assets.Particles.Shinji.LightningFlash.Finisher;
        local u179 = { "rbxassetid://119827538140482", "rbxassetid://94766371110676", "rbxassetid://123208912741587", "rbxassetid://134867710844761", "rbxassetid://83366600435524", "rbxassetid://128353111761737", "rbxassetid://136296600784735", "rbxassetid://104535960303264", "rbxassetid://96504567036241", "rbxassetid://126248396869379", "rbxassetid://81245934474468", "rbxassetid://112557701311012", "rbxassetid://136395168077016", "rbxassetid://140506293591590", "rbxassetid://133281062308678", "rbxassetid://81505048695528", "rbxassetid://18799643112" };

        local function u183(u180, p181) -- Line: 1080
            -- upvalues: TweenService (ref), u179 (copy)
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local v182 = TweenService:Create(NumberValue, TweenInfo.new(p181, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Value = 17
            });
            task.spawn(function() -- Line: 1084
                -- upvalues: u180 (copy), NumberValue (copy), u179 (ref)
                while u180 ~= nil and u180.Parent ~= nil do
                    local math_round_ret = math.round(NumberValue.Value);
                    u180.Texture = u179[math_round_ret];

                    if math_round_ret == 17 then
                        break;
                    end;

                    task.wait();
                end;
            end);
            v182:Play();
        end;

        local u184 = {
            Width0 = 0,
            Width1 = 0
        };
        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);

        local function u204(p185, p186, p187) -- Line: 1102
            -- upvalues: Finisher (copy), CFrame_Angles_ret (copy), TweenService (ref), WorkspaceVFX (ref), u183 (copy), Debris (ref)
            local v188 = Finisher.ring:Clone();
            local v189 = p185 * CFrame.new(0, 0, 4 * p186) * CFrame_Angles_ret;
            local v190 = 0.35 * p187;
            local TweenInfo_new_ret = TweenInfo.new(v190, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(0.55 * p187, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local v191 = {
                Transparency = 1
            };
            v188.CFrame = v189;
            local v192 = TweenService:Create(v188, TweenInfo_new_ret, {
                CFrame = v189 * CFrame.new(0, -5 * p186, 0)
            });
            local v193 = TweenService:Create(v188.Decal, TweenInfo_new_ret, v191);
            local v194 = TweenService:Create(v188.Mesh, TweenInfo_new_ret, {
                Scale = Vector3.new(-2.297, -5, -2.283) * p186
            });
            local v195 = Finisher.ring2:Clone();
            v195.CFrame = v189;
            local v196 = TweenService:Create(v195, TweenInfo_new_ret2, {
                CFrame = v189 * CFrame.new(0, -9 * p186, 0) * CFrame_Angles_ret
            });
            local v197 = TweenService:Create(v195.Decal, TweenInfo_new_ret2, v191);
            local v198 = TweenService:Create(v195.Mesh, TweenInfo_new_ret2, {
                Scale = Vector3.new(-5.034, -0.5, -5.004) * p186
            });
            local v199 = Finisher.RunSwirls2:Clone();
            local v200 = p185 * CFrame.new(0, 0, -5 * p186);
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-180, 180);
            v199.CFrame = v200 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0);
            local v201 = Finisher.mesh:Clone();
            v201.CFrame = p185 * CFrame.new(0, 0, -10 * p186) * CFrame_Angles_ret;
            local v202 = 10 * p186;
            local v203 = TweenService:Create(v201, TweenInfo.new(0.5 * p187, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = v201.Size + vector.create(v202, 0, v202),
                CFrame = v201.CFrame * CFrame.new(0, v202, 0)
            });
            v188.Parent = WorkspaceVFX;
            v195.Parent = WorkspaceVFX;
            v199.Parent = WorkspaceVFX;
            v201.Parent = WorkspaceVFX;
            v192:Play();
            v193:Play();
            v194:Play();
            v196:Play();
            v197:Play();
            v198:Play();
            u183(v199.Decal, v190);
            v203:Play();
            Debris.AddItem(v188, 3);
            Debris.AddItem(v195, 3);
            Debris.AddItem(v199, 3);
            Debris.AddItem(v201, 3);
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        (function(p205, p206, p207, p208, p209) -- Line: 1143, Name: Kick
            -- upvalues: Finisher (copy), U (copy), WorkspaceVFX (ref), VFXService (ref), u204 (copy), TweenService (ref), TweenInfo_new_ret (copy), u184 (copy), T (copy), Debris (ref)
            local v210 = Finisher.KickBeam:Clone();
            local CFrame2 = U.HumanoidRootPart.CFrame;
            v210.Attach.Part0 = U.HumanoidRootPart;
            v210.Main.Orientation = p205;
            v210.Attachment.Orientation = p208;
            v210.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v210);
            u204(CFrame2, 1, 1);

            if p207 then
                TweenService:Create(v210.Attach, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    C0 = v210.Attach.C0 * CFrame.Angles(-1.5707963267948966, 0, 0)
                }):Play();
            else
                TweenService:Create(v210.Main, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Orientation = p206
                }):Play();
            end;

            for _, v in v210:QueryDescendants("Beam") do
                TweenService:Create(v, TweenInfo_new_ret, u184):Play();
            end;

            if T ~= nil and T.Parent ~= nil then
                if p209 then
                    local v211 = Finisher.Container.HitV2:Clone();
                    v211.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v211);
                    Debris.AddItem(v211, 3.25);
                else
                    local v212 = Finisher.Container.HitV1:Clone();
                    v212.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v212);
                    Debris.AddItem(v212, 3.25);
                end;
            end;

            Debris.AddItem(v210, 1.5);
        end)(Vector3.new(-15, 90, 0), Vector3.new(11.436, -49.019, 9.772), nil, Vector3.new(0, 0, 15), nil);
    end,

    LightningFlashFK5 = function(p213) -- Line: 1179, Name: LightningFlashFK5
        -- upvalues: u2 (ref), TweenService (copy), u1 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p213.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p213.T;

        local function v218(p214, p215, p216) -- Line: 1187
            -- upvalues: u2 (ref), TweenService (ref)
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(200000, 0, 200000);
            BodyVelocity.Parent = u2;
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = p214;
            local v217 = TweenService:Create(NumberValue, p215, {
                Value = p216
            });
            v217.Completed:Once(function() -- Line: 1194
                -- upvalues: BodyVelocity (copy)
                if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                    BodyVelocity:Destroy();
                end;
            end);
            task.spawn(function() -- Line: 1199
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            v217:Play();
        end;

        if U == u1 then
            v218(63, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), 5);
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        elseif T == u1 then
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        end;

        local Finisher = Assets.Particles.Shinji.LightningFlash.Finisher;
        local u219 = { "rbxassetid://119827538140482", "rbxassetid://94766371110676", "rbxassetid://123208912741587", "rbxassetid://134867710844761", "rbxassetid://83366600435524", "rbxassetid://128353111761737", "rbxassetid://136296600784735", "rbxassetid://104535960303264", "rbxassetid://96504567036241", "rbxassetid://126248396869379", "rbxassetid://81245934474468", "rbxassetid://112557701311012", "rbxassetid://136395168077016", "rbxassetid://140506293591590", "rbxassetid://133281062308678", "rbxassetid://81505048695528", "rbxassetid://18799643112" };

        local function u223(u220, p221) -- Line: 1241
            -- upvalues: TweenService (ref), u219 (copy)
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local v222 = TweenService:Create(NumberValue, TweenInfo.new(p221, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Value = 17
            });
            task.spawn(function() -- Line: 1245
                -- upvalues: u220 (copy), NumberValue (copy), u219 (ref)
                while u220 ~= nil and u220.Parent ~= nil do
                    local math_round_ret = math.round(NumberValue.Value);
                    u220.Texture = u219[math_round_ret];

                    if math_round_ret == 17 then
                        break;
                    end;

                    task.wait();
                end;
            end);
            v222:Play();
        end;

        local u224 = {
            Width0 = 0,
            Width1 = 0
        };
        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);

        local function u244(p225, p226, p227) -- Line: 1263
            -- upvalues: Finisher (copy), CFrame_Angles_ret (copy), TweenService (ref), WorkspaceVFX (ref), u223 (copy), Debris (ref)
            local v228 = Finisher.ring:Clone();
            local v229 = p225 * CFrame.new(0, 0, 4 * p226) * CFrame_Angles_ret;
            local v230 = 0.35 * p227;
            local TweenInfo_new_ret = TweenInfo.new(v230, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(0.55 * p227, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local v231 = {
                Transparency = 1
            };
            v228.CFrame = v229;
            local v232 = TweenService:Create(v228, TweenInfo_new_ret, {
                CFrame = v229 * CFrame.new(0, -5 * p226, 0)
            });
            local v233 = TweenService:Create(v228.Decal, TweenInfo_new_ret, v231);
            local v234 = TweenService:Create(v228.Mesh, TweenInfo_new_ret, {
                Scale = Vector3.new(-2.297, -5, -2.283) * p226
            });
            local v235 = Finisher.ring2:Clone();
            v235.CFrame = v229;
            local v236 = TweenService:Create(v235, TweenInfo_new_ret2, {
                CFrame = v229 * CFrame.new(0, -9 * p226, 0) * CFrame_Angles_ret
            });
            local v237 = TweenService:Create(v235.Decal, TweenInfo_new_ret2, v231);
            local v238 = TweenService:Create(v235.Mesh, TweenInfo_new_ret2, {
                Scale = Vector3.new(-5.034, -0.5, -5.004) * p226
            });
            local v239 = Finisher.RunSwirls2:Clone();
            local v240 = p225 * CFrame.new(0, 0, -5 * p226);
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-180, 180);
            v239.CFrame = v240 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0);
            local v241 = Finisher.mesh:Clone();
            v241.CFrame = p225 * CFrame.new(0, 0, -10 * p226) * CFrame_Angles_ret;
            local v242 = 10 * p226;
            local v243 = TweenService:Create(v241, TweenInfo.new(0.5 * p227, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = v241.Size + vector.create(v242, 0, v242),
                CFrame = v241.CFrame * CFrame.new(0, v242, 0)
            });
            v228.Parent = WorkspaceVFX;
            v235.Parent = WorkspaceVFX;
            v239.Parent = WorkspaceVFX;
            v241.Parent = WorkspaceVFX;
            v232:Play();
            v233:Play();
            v234:Play();
            v236:Play();
            v237:Play();
            v238:Play();
            u223(v239.Decal, v230);
            v243:Play();
            Debris.AddItem(v228, 3);
            Debris.AddItem(v235, 3);
            Debris.AddItem(v239, 3);
            Debris.AddItem(v241, 3);
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        (function(p245, p246, p247, p248, p249) -- Line: 1304, Name: Kick
            -- upvalues: Finisher (copy), U (copy), WorkspaceVFX (ref), VFXService (ref), u244 (copy), TweenService (ref), TweenInfo_new_ret (copy), u224 (copy), T (copy), Debris (ref)
            local v250 = Finisher.KickBeam:Clone();
            local CFrame2 = U.HumanoidRootPart.CFrame;
            v250.Attach.Part0 = U.HumanoidRootPart;
            v250.Main.Orientation = p245;
            v250.Attachment.Orientation = p248;
            v250.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v250);
            u244(CFrame2, 1, 1);

            if p247 then
                TweenService:Create(v250.Attach, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    C0 = v250.Attach.C0 * CFrame.Angles(-1.5707963267948966, 0, 0)
                }):Play();
            else
                TweenService:Create(v250.Main, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Orientation = p246
                }):Play();
            end;

            for _, v in v250:QueryDescendants("Beam") do
                TweenService:Create(v, TweenInfo_new_ret, u224):Play();
            end;

            if T ~= nil and T.Parent ~= nil then
                if p249 then
                    local v251 = Finisher.Container.HitV2:Clone();
                    v251.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v251);
                    Debris.AddItem(v251, 3.25);
                else
                    local v252 = Finisher.Container.HitV1:Clone();
                    v252.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v252);
                    Debris.AddItem(v252, 3.25);
                end;
            end;

            Debris.AddItem(v250, 1.5);
        end)(Vector3.new(-25, -90, 0), Vector3.new(22.129, 40.498, -23.82), nil, Vector3.new(0, 0, -25), true);
    end,

    LightningFlashFK6 = function(p253) -- Line: 1340, Name: LightningFlashFK6
        -- upvalues: u2 (ref), TweenService (copy), u1 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p253.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p253.T;

        local function v258(p254, p255, p256) -- Line: 1348
            -- upvalues: u2 (ref), TweenService (ref)
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(200000, 0, 200000);
            BodyVelocity.Parent = u2;
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = p254;
            local v257 = TweenService:Create(NumberValue, p255, {
                Value = p256
            });
            v257.Completed:Once(function() -- Line: 1355
                -- upvalues: BodyVelocity (copy)
                if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                    BodyVelocity:Destroy();
                end;
            end);
            task.spawn(function() -- Line: 1360
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            v257:Play();
        end;

        if U == u1 then
            v258(63, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), 5);
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        elseif T == u1 then
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        end;

        local Finisher = Assets.Particles.Shinji.LightningFlash.Finisher;
        local u259 = { "rbxassetid://119827538140482", "rbxassetid://94766371110676", "rbxassetid://123208912741587", "rbxassetid://134867710844761", "rbxassetid://83366600435524", "rbxassetid://128353111761737", "rbxassetid://136296600784735", "rbxassetid://104535960303264", "rbxassetid://96504567036241", "rbxassetid://126248396869379", "rbxassetid://81245934474468", "rbxassetid://112557701311012", "rbxassetid://136395168077016", "rbxassetid://140506293591590", "rbxassetid://133281062308678", "rbxassetid://81505048695528", "rbxassetid://18799643112" };

        local function u263(u260, p261) -- Line: 1402
            -- upvalues: TweenService (ref), u259 (copy)
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local v262 = TweenService:Create(NumberValue, TweenInfo.new(p261, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Value = 17
            });
            task.spawn(function() -- Line: 1406
                -- upvalues: u260 (copy), NumberValue (copy), u259 (ref)
                while u260 ~= nil and u260.Parent ~= nil do
                    local math_round_ret = math.round(NumberValue.Value);
                    u260.Texture = u259[math_round_ret];

                    if math_round_ret == 17 then
                        break;
                    end;

                    task.wait();
                end;
            end);
            v262:Play();
        end;

        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);

        local function v283(p264, p265, p266) -- Line: 1423
            -- upvalues: Finisher (copy), CFrame_Angles_ret (copy), TweenService (ref), WorkspaceVFX (ref), u263 (copy), Debris (ref)
            local v267 = Finisher.ring:Clone();
            local v268 = p264 * CFrame.new(0, 0, 4 * p265) * CFrame_Angles_ret;
            local v269 = 0.35 * p266;
            local TweenInfo_new_ret = TweenInfo.new(v269, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(0.55 * p266, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local v270 = {
                Transparency = 1
            };
            v267.CFrame = v268;
            local v271 = TweenService:Create(v267, TweenInfo_new_ret, {
                CFrame = v268 * CFrame.new(0, -5 * p265, 0)
            });
            local v272 = TweenService:Create(v267.Decal, TweenInfo_new_ret, v270);
            local v273 = TweenService:Create(v267.Mesh, TweenInfo_new_ret, {
                Scale = Vector3.new(-2.297, -5, -2.283) * p265
            });
            local v274 = Finisher.ring2:Clone();
            v274.CFrame = v268;
            local v275 = TweenService:Create(v274, TweenInfo_new_ret2, {
                CFrame = v268 * CFrame.new(0, -9 * p265, 0) * CFrame_Angles_ret
            });
            local v276 = TweenService:Create(v274.Decal, TweenInfo_new_ret2, v270);
            local v277 = TweenService:Create(v274.Mesh, TweenInfo_new_ret2, {
                Scale = Vector3.new(-5.034, -0.5, -5.004) * p265
            });
            local v278 = Finisher.RunSwirls2:Clone();
            local v279 = p264 * CFrame.new(0, 0, -5 * p265);
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-180, 180);
            v278.CFrame = v279 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0);
            local v280 = Finisher.mesh:Clone();
            v280.CFrame = p264 * CFrame.new(0, 0, -10 * p265) * CFrame_Angles_ret;
            local v281 = 10 * p265;
            local v282 = TweenService:Create(v280, TweenInfo.new(0.5 * p266, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = v280.Size + vector.create(v281, 0, v281),
                CFrame = v280.CFrame * CFrame.new(0, v281, 0)
            });
            v267.Parent = WorkspaceVFX;
            v274.Parent = WorkspaceVFX;
            v278.Parent = WorkspaceVFX;
            v280.Parent = WorkspaceVFX;
            v271:Play();
            v272:Play();
            v273:Play();
            v275:Play();
            v276:Play();
            v277:Play();
            u263(v278.Decal, v269);
            v282:Play();
            Debris.AddItem(v267, 3);
            Debris.AddItem(v274, 3);
            Debris.AddItem(v278, 3);
            Debris.AddItem(v280, 3);
        end;

        local CFrame2 = U.HumanoidRootPart.CFrame;
        local v284 = Finisher.KickV2:Clone();
        v284.CFrame = CFrame2 * CFrame.new(0, -1.8, -1);
        local v285 = Finisher.Container.HitV1:Clone();
        v285.Parent = U.HumanoidRootPart;
        v284.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v284);
        VFXService.EmitParticlesInInstance(v285);
        v283(CFrame2, 1.15, 1.15);
        Debris.AddItem(v284, 3.4);
        Debris.AddItem(v285, 3.4);
    end,

    LightningFlashFK7 = function(p286) -- Line: 1478, Name: LightningFlashFK7
        -- upvalues: u2 (ref), TweenService (copy), u1 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p286.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p286.T;

        local function v291(p287, p288, p289) -- Line: 1486
            -- upvalues: u2 (ref), TweenService (ref)
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(200000, 0, 200000);
            BodyVelocity.Parent = u2;
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = p287;
            local v290 = TweenService:Create(NumberValue, p288, {
                Value = p289
            });
            v290.Completed:Once(function() -- Line: 1493
                -- upvalues: BodyVelocity (copy)
                if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                    BodyVelocity:Destroy();
                end;
            end);
            task.spawn(function() -- Line: 1498
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            v290:Play();
        end;

        if U == u1 then
            v291(63, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), 5);
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        elseif T == u1 then
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        end;

        local Finisher = Assets.Particles.Shinji.LightningFlash.Finisher;
        local u292 = { "rbxassetid://119827538140482", "rbxassetid://94766371110676", "rbxassetid://123208912741587", "rbxassetid://134867710844761", "rbxassetid://83366600435524", "rbxassetid://128353111761737", "rbxassetid://136296600784735", "rbxassetid://104535960303264", "rbxassetid://96504567036241", "rbxassetid://126248396869379", "rbxassetid://81245934474468", "rbxassetid://112557701311012", "rbxassetid://136395168077016", "rbxassetid://140506293591590", "rbxassetid://133281062308678", "rbxassetid://81505048695528", "rbxassetid://18799643112" };

        local function u296(u293, p294) -- Line: 1540
            -- upvalues: TweenService (ref), u292 (copy)
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local v295 = TweenService:Create(NumberValue, TweenInfo.new(p294, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Value = 17
            });
            task.spawn(function() -- Line: 1544
                -- upvalues: u293 (copy), NumberValue (copy), u292 (ref)
                while u293 ~= nil and u293.Parent ~= nil do
                    local math_round_ret = math.round(NumberValue.Value);
                    u293.Texture = u292[math_round_ret];

                    if math_round_ret == 17 then
                        break;
                    end;

                    task.wait();
                end;
            end);
            v295:Play();
        end;

        local u297 = {
            Width0 = 0,
            Width1 = 0
        };
        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);

        local function u317(p298, p299, p300) -- Line: 1562
            -- upvalues: Finisher (copy), CFrame_Angles_ret (copy), TweenService (ref), WorkspaceVFX (ref), u296 (copy), Debris (ref)
            local v301 = Finisher.ring:Clone();
            local v302 = p298 * CFrame.new(0, 0, 4 * p299) * CFrame_Angles_ret;
            local v303 = 0.35 * p300;
            local TweenInfo_new_ret = TweenInfo.new(v303, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(0.55 * p300, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local v304 = {
                Transparency = 1
            };
            v301.CFrame = v302;
            local v305 = TweenService:Create(v301, TweenInfo_new_ret, {
                CFrame = v302 * CFrame.new(0, -5 * p299, 0)
            });
            local v306 = TweenService:Create(v301.Decal, TweenInfo_new_ret, v304);
            local v307 = TweenService:Create(v301.Mesh, TweenInfo_new_ret, {
                Scale = Vector3.new(-2.297, -5, -2.283) * p299
            });
            local v308 = Finisher.ring2:Clone();
            v308.CFrame = v302;
            local v309 = TweenService:Create(v308, TweenInfo_new_ret2, {
                CFrame = v302 * CFrame.new(0, -9 * p299, 0) * CFrame_Angles_ret
            });
            local v310 = TweenService:Create(v308.Decal, TweenInfo_new_ret2, v304);
            local v311 = TweenService:Create(v308.Mesh, TweenInfo_new_ret2, {
                Scale = Vector3.new(-5.034, -0.5, -5.004) * p299
            });
            local v312 = Finisher.RunSwirls2:Clone();
            local v313 = p298 * CFrame.new(0, 0, -5 * p299);
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-180, 180);
            v312.CFrame = v313 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0);
            local v314 = Finisher.mesh:Clone();
            v314.CFrame = p298 * CFrame.new(0, 0, -10 * p299) * CFrame_Angles_ret;
            local v315 = 10 * p299;
            local v316 = TweenService:Create(v314, TweenInfo.new(0.5 * p300, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = v314.Size + vector.create(v315, 0, v315),
                CFrame = v314.CFrame * CFrame.new(0, v315, 0)
            });
            v301.Parent = WorkspaceVFX;
            v308.Parent = WorkspaceVFX;
            v312.Parent = WorkspaceVFX;
            v314.Parent = WorkspaceVFX;
            v305:Play();
            v306:Play();
            v307:Play();
            v309:Play();
            v310:Play();
            v311:Play();
            u296(v312.Decal, v303);
            v316:Play();
            Debris.AddItem(v301, 3);
            Debris.AddItem(v308, 3);
            Debris.AddItem(v312, 3);
            Debris.AddItem(v314, 3);
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        (function(p318, p319, p320, p321, p322) -- Line: 1603, Name: Kick
            -- upvalues: Finisher (copy), U (copy), WorkspaceVFX (ref), VFXService (ref), u317 (copy), TweenService (ref), TweenInfo_new_ret (copy), u297 (copy), T (copy), Debris (ref)
            local v323 = Finisher.KickBeam:Clone();
            local CFrame2 = U.HumanoidRootPart.CFrame;
            v323.Attach.Part0 = U.HumanoidRootPart;
            v323.Main.Orientation = p318;
            v323.Attachment.Orientation = p321;
            v323.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v323);
            u317(CFrame2, 1, 1);

            if p320 then
                TweenService:Create(v323.Attach, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    C0 = v323.Attach.C0 * CFrame.Angles(-1.5707963267948966, 0, 0)
                }):Play();
            else
                TweenService:Create(v323.Main, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Orientation = p319
                }):Play();
            end;

            for _, v in v323:QueryDescendants("Beam") do
                TweenService:Create(v, TweenInfo_new_ret, u297):Play();
            end;

            if T ~= nil and T.Parent ~= nil then
                if p322 then
                    local v324 = Finisher.Container.HitV2:Clone();
                    v324.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v324);
                    Debris.AddItem(v324, 3.25);
                else
                    local v325 = Finisher.Container.HitV1:Clone();
                    v325.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v325);
                    Debris.AddItem(v325, 3.25);
                end;
            end;

            Debris.AddItem(v323, 1.5);
        end)(Vector3.new(0, 90, 0), Vector3.new(0, -35, 0), nil, Vector3.new(0, 0, 0), nil);
    end,

    LightningFlashFK8 = function(p326) -- Line: 1639, Name: LightningFlashFK8
        -- upvalues: u2 (ref), TweenService (copy), u1 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p326.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p326.T;

        local function v331(p327, p328, p329) -- Line: 1647
            -- upvalues: u2 (ref), TweenService (ref)
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(200000, 0, 200000);
            BodyVelocity.Parent = u2;
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = p327;
            local v330 = TweenService:Create(NumberValue, p328, {
                Value = p329
            });
            v330.Completed:Once(function() -- Line: 1654
                -- upvalues: BodyVelocity (copy)
                if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                    BodyVelocity:Destroy();
                end;
            end);
            task.spawn(function() -- Line: 1659
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            v330:Play();
        end;

        if U == u1 then
            v331(63, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), 5);
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        elseif T == u1 then
            VFXService.ShakeCamera(0, 0.35, 21, 0.3, 0.3, 0.3);
        end;

        local Finisher = Assets.Particles.Shinji.LightningFlash.Finisher;
        local u332 = { "rbxassetid://119827538140482", "rbxassetid://94766371110676", "rbxassetid://123208912741587", "rbxassetid://134867710844761", "rbxassetid://83366600435524", "rbxassetid://128353111761737", "rbxassetid://136296600784735", "rbxassetid://104535960303264", "rbxassetid://96504567036241", "rbxassetid://126248396869379", "rbxassetid://81245934474468", "rbxassetid://112557701311012", "rbxassetid://136395168077016", "rbxassetid://140506293591590", "rbxassetid://133281062308678", "rbxassetid://81505048695528", "rbxassetid://18799643112" };

        local function u336(u333, p334) -- Line: 1701
            -- upvalues: TweenService (ref), u332 (copy)
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local v335 = TweenService:Create(NumberValue, TweenInfo.new(p334, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Value = 17
            });
            task.spawn(function() -- Line: 1705
                -- upvalues: u333 (copy), NumberValue (copy), u332 (ref)
                while u333 ~= nil and u333.Parent ~= nil do
                    local math_round_ret = math.round(NumberValue.Value);
                    u333.Texture = u332[math_round_ret];

                    if math_round_ret == 17 then
                        break;
                    end;

                    task.wait();
                end;
            end);
            v335:Play();
        end;

        local u337 = {
            Width0 = 0,
            Width1 = 0
        };
        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);

        local function u357(p338, p339, p340) -- Line: 1723
            -- upvalues: Finisher (copy), CFrame_Angles_ret (copy), TweenService (ref), WorkspaceVFX (ref), u336 (copy), Debris (ref)
            local v341 = Finisher.ring:Clone();
            local v342 = p338 * CFrame.new(0, 0, 4 * p339) * CFrame_Angles_ret;
            local v343 = 0.35 * p340;
            local TweenInfo_new_ret = TweenInfo.new(v343, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(0.55 * p340, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local v344 = {
                Transparency = 1
            };
            v341.CFrame = v342;
            local v345 = TweenService:Create(v341, TweenInfo_new_ret, {
                CFrame = v342 * CFrame.new(0, -5 * p339, 0)
            });
            local v346 = TweenService:Create(v341.Decal, TweenInfo_new_ret, v344);
            local v347 = TweenService:Create(v341.Mesh, TweenInfo_new_ret, {
                Scale = Vector3.new(-2.297, -5, -2.283) * p339
            });
            local v348 = Finisher.ring2:Clone();
            v348.CFrame = v342;
            local v349 = TweenService:Create(v348, TweenInfo_new_ret2, {
                CFrame = v342 * CFrame.new(0, -9 * p339, 0) * CFrame_Angles_ret
            });
            local v350 = TweenService:Create(v348.Decal, TweenInfo_new_ret2, v344);
            local v351 = TweenService:Create(v348.Mesh, TweenInfo_new_ret2, {
                Scale = Vector3.new(-5.034, -0.5, -5.004) * p339
            });
            local v352 = Finisher.RunSwirls2:Clone();
            local v353 = p338 * CFrame.new(0, 0, -5 * p339);
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-180, 180);
            v352.CFrame = v353 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0);
            local v354 = Finisher.mesh:Clone();
            v354.CFrame = p338 * CFrame.new(0, 0, -10 * p339) * CFrame_Angles_ret;
            local v355 = 10 * p339;
            local v356 = TweenService:Create(v354, TweenInfo.new(0.5 * p340, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = v354.Size + vector.create(v355, 0, v355),
                CFrame = v354.CFrame * CFrame.new(0, v355, 0)
            });
            v341.Parent = WorkspaceVFX;
            v348.Parent = WorkspaceVFX;
            v352.Parent = WorkspaceVFX;
            v354.Parent = WorkspaceVFX;
            v345:Play();
            v346:Play();
            v347:Play();
            v349:Play();
            v350:Play();
            v351:Play();
            u336(v352.Decal, v343);
            v356:Play();
            Debris.AddItem(v341, 3);
            Debris.AddItem(v348, 3);
            Debris.AddItem(v352, 3);
            Debris.AddItem(v354, 3);
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        (function(p358, p359, p360, p361, p362) -- Line: 1764, Name: Kick
            -- upvalues: Finisher (copy), U (copy), WorkspaceVFX (ref), VFXService (ref), u357 (copy), TweenService (ref), TweenInfo_new_ret (copy), u337 (copy), T (copy), Debris (ref)
            local v363 = Finisher.KickBeam:Clone();
            local Attachment = v363.Attachment;
            Attachment.Parent = U.HumanoidRootPart;
            local CFrame2 = U.HumanoidRootPart.CFrame;
            v363.Attach.Part0 = U.HumanoidRootPart;
            v363.Main.Orientation = p358;
            Attachment.Orientation = p361;
            v363.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v363);
            VFXService.EmitParticlesInInstance(Attachment);
            u357(CFrame2, 1, 1);

            if p360 then
                TweenService:Create(v363.Attach, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    C0 = v363.Attach.C0 * CFrame.Angles(-1.5707963267948966, 0, 0)
                }):Play();
            else
                TweenService:Create(v363.Main, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Orientation = p359
                }):Play();
            end;

            for _, v in v363:QueryDescendants("Beam") do
                TweenService:Create(v, TweenInfo_new_ret, u337):Play();
            end;

            if T ~= nil and T.Parent ~= nil then
                if p362 then
                    local v364 = Finisher.Container.HitV2:Clone();
                    v364.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v364);
                    Debris.AddItem(v364, 3.25);
                else
                    local v365 = Finisher.Container.HitV1:Clone();
                    v365.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v365);
                    Debris.AddItem(v365, 3.25);
                end;
            end;

            Debris.AddItem(v363, 1.5);
            Debris.AddItem(Attachment, 1.5);
        end)(Vector3.new(90, 90, 0), nil, true, Vector3.new(0, 0, -90), true);
    end,

    LightningFlashFKL = function(p366) -- Line: 1802, Name: LightningFlashFKL
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), Assets (copy), TweenService (copy), WorkspaceVFX (copy), Debris (copy), SFXService (copy)
        local U = p366.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p366.T;

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            VFXService.ShakeCamera(0, 0.5, 30, 0.35, 0.35, 0.35);
        elseif T == u1 then
            VFXService.ShakeCamera(0, 0.5, 30, 0.35, 0.35, 0.35);
        end;

        local Finisher = Assets.Particles.Shinji.LightningFlash.Finisher;
        local u367 = { "rbxassetid://119827538140482", "rbxassetid://94766371110676", "rbxassetid://123208912741587", "rbxassetid://134867710844761", "rbxassetid://83366600435524", "rbxassetid://128353111761737", "rbxassetid://136296600784735", "rbxassetid://104535960303264", "rbxassetid://96504567036241", "rbxassetid://126248396869379", "rbxassetid://81245934474468", "rbxassetid://112557701311012", "rbxassetid://136395168077016", "rbxassetid://140506293591590", "rbxassetid://133281062308678", "rbxassetid://81505048695528", "rbxassetid://18799643112" };

        local function u371(u368, p369) -- Line: 1841
            -- upvalues: TweenService (ref), u367 (copy)
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 1;
            local v370 = TweenService:Create(NumberValue, TweenInfo.new(p369, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Value = 17
            });
            task.spawn(function() -- Line: 1845
                -- upvalues: u368 (copy), NumberValue (copy), u367 (ref)
                while u368 ~= nil and u368.Parent ~= nil do
                    local math_round_ret = math.round(NumberValue.Value);
                    u368.Texture = u367[math_round_ret];

                    if math_round_ret == 17 then
                        break;
                    end;

                    task.wait();
                end;
            end);
            v370:Play();
        end;

        local u372 = {
            Width0 = 0,
            Width1 = 0
        };
        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);

        local function u392(p373, p374, p375) -- Line: 1863
            -- upvalues: Finisher (copy), CFrame_Angles_ret (copy), TweenService (ref), WorkspaceVFX (ref), u371 (copy), Debris (ref)
            local v376 = Finisher.ring:Clone();
            local v377 = p373 * CFrame.new(0, 0, 4 * p374) * CFrame_Angles_ret;
            local v378 = 0.35 * p375;
            local TweenInfo_new_ret = TweenInfo.new(v378, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(0.55 * p375, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local v379 = {
                Transparency = 1
            };
            v376.CFrame = v377;
            local v380 = TweenService:Create(v376, TweenInfo_new_ret, {
                CFrame = v377 * CFrame.new(0, -5 * p374, 0)
            });
            local v381 = TweenService:Create(v376.Decal, TweenInfo_new_ret, v379);
            local v382 = TweenService:Create(v376.Mesh, TweenInfo_new_ret, {
                Scale = Vector3.new(-2.297, -5, -2.283) * p374
            });
            local v383 = Finisher.ring2:Clone();
            v383.CFrame = v377;
            local v384 = TweenService:Create(v383, TweenInfo_new_ret2, {
                CFrame = v377 * CFrame.new(0, -9 * p374, 0) * CFrame_Angles_ret
            });
            local v385 = TweenService:Create(v383.Decal, TweenInfo_new_ret2, v379);
            local v386 = TweenService:Create(v383.Mesh, TweenInfo_new_ret2, {
                Scale = Vector3.new(-5.034, -0.5, -5.004) * p374
            });
            local v387 = Finisher.RunSwirls2:Clone();
            local v388 = p373 * CFrame.new(0, 0, -5 * p374);
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-180, 180);
            v387.CFrame = v388 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0);
            local v389 = Finisher.mesh:Clone();
            v389.CFrame = p373 * CFrame.new(0, 0, -10 * p374) * CFrame_Angles_ret;
            local v390 = 10 * p374;
            local v391 = TweenService:Create(v389, TweenInfo.new(0.5 * p375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = v389.Size + vector.create(v390, 0, v390),
                CFrame = v389.CFrame * CFrame.new(0, v390, 0)
            });
            v376.Parent = WorkspaceVFX;
            v383.Parent = WorkspaceVFX;
            v387.Parent = WorkspaceVFX;
            v389.Parent = WorkspaceVFX;
            v380:Play();
            v381:Play();
            v382:Play();
            v384:Play();
            v385:Play();
            v386:Play();
            u371(v387.Decal, v378);
            v391:Play();
            Debris.AddItem(v376, 3);
            Debris.AddItem(v383, 3);
            Debris.AddItem(v387, 3);
            Debris.AddItem(v389, 3);
        end;

        local CFrame_new_ret = CFrame.new(0, 3, 0);
        local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

        local function MeshCombo2(p393) -- Line: 1907
            -- upvalues: Finisher (copy), CFrame_new_ret (copy), TweenService (ref), TweenInfo_new_ret (copy), WorkspaceVFX (ref), Debris (ref)
            local v394 = Finisher["4"]:Clone();
            v394.CFrame = p393;
            local v395 = Finisher.GroundShockwave1:Clone();
            v395.CFrame = p393 * CFrame_new_ret;
            local v396 = Finisher.WindMesh1:Clone();
            v396.CFrame = p393;
            local v397 = Finisher.Wind1:Clone();
            v397.CFrame = p393;
            local v398 = TweenService:Create(v394, TweenInfo.new(0.7, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = v394.Size + Vector3.new(60, 0, 60),
                CFrame = v394.CFrame * CFrame.Angles(0, 3.141592653589793, 0)
            });
            local v399 = TweenService:Create(v395, TweenInfo_new_ret, {
                Position = v395.Position + Vector3.new(0, -18, 0)
            });
            local v400 = TweenService:Create(v395.Mesh, TweenInfo_new_ret, {
                Scale = v395.Mesh.Scale + Vector3.new(54, -60, 54)
            });
            local v401 = TweenService:Create(v395.Decal, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Transparency = 1
            });
            local v402 = TweenService:Create(v396, TweenInfo.new(0.65, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = v396.Size + Vector3.new(18, -12, 18),
                Position = v396.Position + Vector3.new(0, -18, 0)
            });
            local v403 = TweenService:Create(v397, TweenInfo.new(0.15, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = v397.Size + Vector3.new(60, 0, 60)
            });
            v394.Parent = WorkspaceVFX;
            v395.Parent = WorkspaceVFX;
            v396.Parent = WorkspaceVFX;
            v397.Parent = WorkspaceVFX;
            v398:Play();
            v399:Play();
            v400:Play();
            v401:Play();
            v402:Play();
            v403:Play();
            Debris.AddItem(v394, 0.8);
            Debris.AddItem(v395, 0.8);
            Debris.AddItem(v396, 0.8);
            Debris.AddItem(v397, 0.8);
        end;

        local TweenInfo_new_ret2 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        (function(p404, p405, p406, p407, p408) -- Line: 1939, Name: Kick
            -- upvalues: Finisher (copy), U (copy), WorkspaceVFX (ref), VFXService (ref), u392 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), u372 (copy), T (copy), Debris (ref)
            local v409 = Finisher.KickBeam:Clone();
            local CFrame2 = U.HumanoidRootPart.CFrame;
            v409.Attach.Part0 = U.HumanoidRootPart;
            v409.Main.Orientation = p404;
            v409.Attachment.Orientation = p407;
            v409.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v409);
            u392(CFrame2, 1, 1);

            if p406 then
                TweenService:Create(v409.Attach, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    C0 = v409.Attach.C0 * CFrame.Angles(-1.5707963267948966, 0, 0)
                }):Play();
            else
                TweenService:Create(v409.Main, TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Orientation = p405
                }):Play();
            end;

            for _, v in v409:QueryDescendants("Beam") do
                TweenService:Create(v, TweenInfo_new_ret2, u372):Play();
            end;

            if T ~= nil and T.Parent ~= nil then
                if p408 then
                    local v410 = Finisher.Container.HitV2:Clone();
                    v410.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v410);
                    Debris.AddItem(v410, 3.25);
                else
                    local v411 = Finisher.Container.HitV1:Clone();
                    v411.Parent = U.HumanoidRootPart;
                    VFXService.EmitParticlesInInstance(v411);
                    Debris.AddItem(v411, 3.25);
                end;
            end;

            Debris.AddItem(v409, 1.5);
        end)(Vector3.new(0, 90, 0), Vector3.new(0, -35, 0), nil, Vector3.new(0, 0, 0), nil);
        local CFrame_Angles_ret2 = CFrame.Angles(-1.5707963267948966, 0, 0);
        local C = p366.C;
        local v412 = Finisher.FinalKickFX:Clone();
        v412.CFrame = C * CFrame.new(0, 0, -3);
        local v413 = Finisher.FinalKickBeams:Clone();
        v413:PivotTo(v412.CFrame * CFrame.new(0, 0, -2) * CFrame_Angles_ret);
        local v414 = Finisher.MeshV4:Clone();
        v414.CFrame = C * CFrame.new(0, 0, -15) * CFrame_Angles_ret2;
        local v415 = TweenService:Create(v414, TweenInfo.new(1.15, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
            Size = v414.Size + Vector3.new(0, 45, 0),
            CFrame = v414.CFrame * CFrame.new(0, 22.5, 0) * CFrame.Angles(0, 3.141592653589793, 0)
        });
        local v416 = TweenService:Create(v414, TweenInfo.new(1.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1
        });
        v412.Parent = WorkspaceVFX;
        v413.Parent = WorkspaceVFX;
        v414.Parent = WorkspaceVFX;
        SFXService.PlaySoundAtCFrame(C, "LightningFlashFinisherFK");
        VFXService.EmitParticlesInInstance(v412);
        v415:Play();
        v416:Play();
        MeshCombo2(C * CFrame_new_ret);
        u392(C, 3, 3);
        local TweenInfo_new_ret3 = TweenInfo.new(0.45, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
        local TweenInfo_new_ret4 = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);

        for _, v in v413:QueryDescendants("Attachment") do
            if v.Name == "Main" then
                local math_random_ret = math.random(-360, 360);
                v.Orientation = vector.create(0, math_random_ret, 0);
                local v417 = {};
                local Orientation = v.Orientation;
                local math_random_ret2 = math.random(-180, 180);
                v417.Orientation = Orientation + vector.create(0, math_random_ret2, 0);
                local Position = v.Position;
                local v418 = -math.random(5, 15);
                v417.Position = Position + vector.create(0, v418);
                TweenService:Create(v, TweenInfo_new_ret3, v417):Play();
                TweenService:Create(v.Parent.Beam, TweenInfo_new_ret4, u372):Play();
            end;
        end;

        Debris.AddItem(v412, 4);
        Debris.AddItem(v413, 4);
        Debris.AddItem(v414, 4);
    end,

    LightningFlashH = function(p419) -- Line: 2007, Name: LightningFlashH
        -- upvalues: SFXService (copy), Assets (copy), VFXService (copy), u1 (ref), Debris (copy)
        local U = p419.U;

        if U ~= nil and U.Parent ~= nil then
            SFXService.PlaySoundInInstance(U.Torso, "LightningFlashUser");
            SFXService.PlaySoundInInstance(U.Torso, "LightningFlashUser2");
        end;

        local V = p419.V;

        if V ~= nil and V.Parent ~= nil then
            SFXService.PlaySoundInInstance(V.Torso, "LightningFlashVictim");
        end;

        if U == nil or U.Parent == nil then
            return;
        end;

        if V == nil or V.Parent == nil then
            return;
        end;

        local Hit = Assets.Particles.Shinji.LightningFlash.Hit;
        local v420 = Hit["1"]:Clone();
        local v421 = Hit.Impact:Clone();
        v420.Parent = U.HumanoidRootPart;
        v421.Parent = V.Torso;
        VFXService.EmitParticlesInInstance(v420);
        VFXService.EmitParticlesInInstance(v421);

        if u1 == U or u1 == V then
            VFXService.ShakeCamera(0, 0.28, 23, 0.25, 0.25, 0.22);
        end;

        Debris.AddItem(v420, 3);
        Debris.AddItem(v421, 3);
    end,

    LightningFlashH2 = function(p422) -- Line: 2043, Name: LightningFlashH2
        -- upvalues: Assets (copy), VFXService (copy), u1 (ref), workspace_CurrentCamera (copy), u3 (ref), TargetSubject (copy), Debris (copy)
        local U = p422.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local V = p422.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        local Hit = Assets.Particles.Shinji.LightningFlash.Hit;
        local v423 = Hit["2"]:Clone();
        local v424 = Hit.Impact:Clone();
        v423.Parent = U.HumanoidRootPart;
        v424.Parent = V.Torso;
        VFXService.EmitParticlesInInstance(v423);
        VFXService.EmitParticlesInInstance(v424);

        if u1 == U or u1 == V then
            workspace_CurrentCamera.CameraSubject = u3;
            TargetSubject.Value = u3;
            VFXService.EndCameraShake();
            VFXService.ShakeCamera(0, 0.33, 28, 0.425, 0.425, 0.425);
        end;

        Debris.AddItem(v423, 3);
        Debris.AddItem(v424, 3);
    end,

    LightningFlashH3 = function(p425) -- Line: 2074, Name: LightningFlashH3
        -- upvalues: Assets (copy), VFXService (copy), u1 (ref), workspace_CurrentCamera (copy), u3 (ref), TargetSubject (copy), Debris (copy)
        local U = p425.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local V = p425.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        local Hit = Assets.Particles.Shinji.LightningFlash.Hit;
        local v426 = Hit["3"]:Clone();
        local v427 = Hit.Impact:Clone();
        v426.Parent = U.HumanoidRootPart;
        v427.Parent = V.Torso;
        VFXService.EmitParticlesInInstance(v426);
        VFXService.EmitParticlesInInstance(v427);

        if u1 == U or u1 == V then
            workspace_CurrentCamera.CameraSubject = u3;
            TargetSubject.Value = u3;
            VFXService.EndCameraShake();
            VFXService.ShakeCamera(0, 0.33, 28, 0.425, 0.425, 0.425);
        end;

        Debris.AddItem(v426, 3);
        Debris.AddItem(v427, 3);
    end,

    LightningFlashH4 = function(p428) -- Line: 2105, Name: LightningFlashH4
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), u1 (ref), Debris (copy)
        local U = p428.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local CFrame_new_ret = CFrame.new(-0.224931717, 7.7329998, -10.1248827, 1, 0, 0, 0, -4.37113883e-8, -1, 0, 1, -4.37113883e-8);
        local v429 = Assets.Particles.Shinji.LightningFlash.LastContact:Clone();
        v429.CFrame = U.HumanoidRootPart.CFrame * CFrame_new_ret;
        v429.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v429);

        if u1 == U then
            VFXService.EndCameraShake();
            VFXService.ShakeCamera(0, 0.33, 28, 0.425, 0.425, 0.425);
        end;

        Debris.AddItem(v429, 4);
    end,

    LightningFlashH4S = function(p430) -- Line: 2128, Name: LightningFlashH4S
        -- upvalues: VFXService (copy)
        VFXService.EndCameraShake();
        VFXService.ShakeCamera(0, 0.33, 28, 0.425, 0.425, 0.425);
    end,

    LightningFlashES = function(p431) -- Line: 2135, Name: LightningFlashES
        -- upvalues: workspace_CurrentCamera (copy), u3 (ref), TargetSubject (copy), VFXService (copy)
        workspace_CurrentCamera.CameraSubject = u3;
        TargetSubject.Value = u3;
        VFXService.EndCameraShake();
        VFXService.ShakeCamera(0, 0.33, 28, 0.425, 0.425, 0.425);
    end,

    ResetCS = function(p432) -- Line: 2144, Name: ResetCS
        -- upvalues: workspace_CurrentCamera (copy), u3 (ref), TargetSubject (copy)
        workspace_CurrentCamera.CameraSubject = u3;
        TargetSubject.Value = u3;
    end,

    LightningFlashH5 = function(p433) -- Line: 2151, Name: LightningFlashH5
        -- upvalues: Assets (copy), WorkspaceVFX (copy), SFXService (copy), VFXService (copy), u1 (ref), workspace_CurrentCamera (copy), u3 (ref), TargetSubject (copy), Debris (copy)
        local U = p433.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local CFrame_new_ret = CFrame.new(-0.224931717, 7.7329998, -10.1248827, 1, 0, 0, 0, -4.37113883e-8, -1, 0, 1, -4.37113883e-8);
        local v434 = U.HumanoidRootPart.CFrame * CFrame_new_ret;
        local v435 = Assets.Particles.Shinji.LightningFlash.Kick:Clone();
        v435.CFrame = v434;
        v435.Parent = WorkspaceVFX;
        SFXService.PlaySoundAtCFrame(v434, "LightningFlashKick");
        VFXService.EmitParticlesInInstance(v435);

        if u1 == U then
            workspace_CurrentCamera.CameraSubject = u3;
            TargetSubject.Value = u3;
            VFXService.ShakeCamera(0, 0.34, 30, 0.33, 0.33, 0.285);
        end;

        Debris.AddItem(v435, 4);
    end,

    LightningFlashH5S = function(p436) -- Line: 2177, Name: LightningFlashH5S
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.34, 30, 0.33, 0.33, 0.285);
    end,

    LightningFlashR = function(p437) -- Line: 2183, Name: LightningFlashR
        -- upvalues: Assets (copy), VFXService (copy), u1 (ref), Debris (copy)
        local V = p437.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        local v438 = Assets.Particles.Shinji.LightningFlash.Release["1"]:Clone();
        v438.Parent = V.HumanoidRootPart;
        VFXService.EmitParticlesInInstance(v438);

        if u1 == V then
            VFXService.ShakeCamera(0, 0.28, 26, 0.28, 0.28, 0.24);
        end;

        Debris.AddItem(v438, 3.5);
    end,

    LightningFlashR2 = function(p439) -- Line: 2203, Name: LightningFlashR2
        -- upvalues: Assets (copy), VFXService (copy), u1 (ref), Debris (copy)
        local V = p439.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        local v440 = Assets.Particles.Shinji.LightningFlash.Release["2"]:Clone();
        v440.Parent = V.HumanoidRootPart;
        VFXService.EmitParticlesInInstance(v440);

        if u1 == V then
            VFXService.ShakeCamera(0, 0.28, 26, 0.28, 0.28, 0.24);
        end;

        Debris.AddItem(v440, 3.5);
    end,

    LightningFlashR3 = function(p441) -- Line: 2223, Name: LightningFlashR3
        -- upvalues: Assets (copy), VFXService (copy), u1 (ref), Debris (copy)
        local V = p441.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        local v442 = Assets.Particles.Shinji.LightningFlash.Release["3"]:Clone();
        v442.Parent = V.HumanoidRootPart;
        VFXService.EmitParticlesInInstance(v442);

        if u1 == V then
            VFXService.ShakeCamera(0, 0.28, 26, 0.28, 0.28, 0.24);
        end;

        Debris.AddItem(v442, 3.5);
    end,

    LightningFlashRS = function(p443) -- Line: 2243, Name: LightningFlashRS
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.28, 26, 0.28, 0.28, 0.24);
    end,

    LightningFlashI = function(p444) -- Line: 2249, Name: LightningFlashI
        -- upvalues: SFXService (copy), TweenService (copy), VFXService (copy), Assets (copy), WorkspaceVFX (copy), u1 (ref), Debris (copy)
        local U = p444.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local u445 = SFXService.PlaySoundInInstance(U.HumanoidRootPart, "LightningFlashStart");
        local u446 = SFXService.PlaySoundInInstance(U.HumanoidRootPart, "LightningFlashStart2");
        local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local u447 = TweenService:Create(u445, TweenInfo_new_ret, {
            Volume = 0
        });
        local u448 = TweenService:Create(u446, TweenInfo_new_ret, {
            Volume = 0
        });
        u447.Completed:Once(function() -- Line: 2261
            -- upvalues: u445 (copy)
            if u445 ~= nil and u445.Parent ~= nil then
                u445:Destroy();
            end;
        end);
        u448.Completed:Once(function() -- Line: 2266
            -- upvalues: u446 (copy)
            if u446 ~= nil and u446.Parent ~= nil then
                u446:Destroy();
            end;
        end);
        local u449 = VFXService.CreateBind(U, "LightningFlashSound", function() -- Line: 2272
            -- upvalues: u447 (copy), u448 (copy)
            if u447 ~= nil then
                u447:Play();
            end;

            if u448 ~= nil then
                u448:Play();
            end;
        end);
        local v450 = Assets.Particles.Shinji.LightningFlash.Init2:Clone();
        v450.Motor.Part0 = U.HumanoidRootPart;
        v450.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v450);

        if U == u1 then
            VFXService.ShakeCamera(0, 0.25, 8, 0.225, 0.225, 0.225);
        end;

        u445.Ended:Once(function() -- Line: 2286
            -- upvalues: u449 (copy)
            if u449 ~= nil and u449.Parent ~= nil then
                u449:Destroy();
            end;
        end);
        Debris.AddItem(v450, 2.5);
    end,

    ELFS = function(p451) -- Line: 2295, Name: ELFS
        -- upvalues: VFXService (copy), u1 (ref), workspace_CurrentCamera (copy), u3 (ref), TargetSubject (copy), TweenService (copy), Debris (copy)
        local U = p451.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local V = p451.V;
        VFXService.DestroyBind(U, "LightningFlashSound", true);
        VFXService.DestroyBind(U, "IE", true);

        if U == u1 then
            workspace_CurrentCamera.CameraSubject = u3;
            TargetSubject.Value = u3;
            VFXService.EndCameraShake();
        elseif V == u1 then
            VFXService.EndCameraShake();
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local v452 = {
            Volume = 0
        };

        if U ~= nil and U.Parent ~= nil then
            for _, child in U.Torso:GetChildren() do
                if child:IsA("Sound") and (child.Name == "LightningFlashUser" or child.Name == "LightningFlashUser2") then
                    child:RemoveTag("NormalSFX");
                    TweenService:Create(child, TweenInfo_new_ret, v452):Play();
                    Debris.AddItem(child, 0.15);
                end;
            end;

            for _, child in U.HumanoidRootPart:GetChildren() do
                if child:IsA("Sound") and child.Name == "LightningFlashFinisherUser" then
                    child:RemoveTag("NormalSFX");
                    TweenService:Create(child, TweenInfo_new_ret, v452):Play();
                    Debris.AddItem(child, 0.15);
                end;
            end;
        end;

        if V ~= nil and V.Parent ~= nil then
            for _, child in V.Torso:GetChildren() do
                if child:IsA("Sound") and child.Name == "LightningFlashVictim" then
                    child:RemoveTag("NormalSFX");
                    TweenService:Create(child, TweenInfo_new_ret, v452):Play();
                    Debris.AddItem(child, 0.15);
                end;
            end;

            for _, child in V.HumanoidRootPart:GetChildren() do
                if child:IsA("Sound") and child.Name == "LightningFlashFinisherVictim" then
                    child:RemoveTag("NormalSFX");
                    TweenService:Create(child, TweenInfo_new_ret, v452):Play();
                    Debris.AddItem(child, 0.15);
                end;
            end;
        end;
    end,

    LightningFlashM = function(p453) -- Line: 2352, Name: LightningFlashM
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), u1 (ref), Debris (copy)
        local U = p453.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local CFrame_new_ret = CFrame.new(0.0000677108765, -2.8729701, 0.000116348267, 1, 0, 0, 0, 1, 0, 0, 0, 1);
        local v454 = Assets.Particles.Shinji.LightningFlash.Init:Clone();
        v454.CFrame = U.HumanoidRootPart.CFrame * CFrame_new_ret;
        v454.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v454);

        if U == u1 then
            VFXService.ShakeCamera(0, 0.3, 16, 0.245, 0.245, 0.245);
        end;

        Debris.AddItem(v454, 2.5);
    end,

    LightningFlashD = function(p455) -- Line: 2372, Name: LightningFlashD
        -- upvalues: Assets (copy), WorkspaceVFX (copy), TweenService (copy), VFXService (copy), Debris (copy), u1 (ref), workspace_CurrentCamera (copy), TargetSubject (copy)
        local U = p455.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v456 = Assets.Particles.Shinji.LightningFlash.Dash:Clone();
        local v457 = Assets.Particles.Shinji.LightningFlash.DashP["1"]:Clone();
        local v458 = Assets.Particles.Shinji.LightningFlash.DashP["2"]:Clone();
        local u459 = Assets.Particles.Shinji.LightningFlash.Invisible["1"]:Clone();
        v457.Parent = U.HumanoidRootPart;
        v458.Parent = U.HumanoidRootPart;
        u459.Parent = U.HumanoidRootPart;
        v456.Position = v457.WorldPosition;
        v456.Parent = WorkspaceVFX;
        TweenService:Create(v456, TweenInfo.new(0.05, Enum.EasingStyle.Linear), {
            Position = v458.WorldPosition
        }):Play();
        v457:Destroy();
        v458:Destroy();
        task.spawn(function() -- Line: 2393
            -- upvalues: u459 (copy), VFXService (ref), Debris (ref)
            for i = 1, 3 do
                if u459 == nil or u459.Parent == nil then
                    break;
                end;

                VFXService.EmitParticlesInInstance(u459);
                task.wait(0.137);
                local _ = i;
            end;

            Debris.AddItem(u459, 2.5);
        end);

        if U == u1 then
            workspace_CurrentCamera.CameraSubject = v456;
            TargetSubject.Value = v456;
            VFXService.EndCameraShake();
            VFXService.ShakeCamera(0, 9, 20, 0.3, 0.3, 0.3);
        end;

        Debris.AddItem(v456, 5);
    end,

    LightningFlashDS = function(p460) -- Line: 2415, Name: LightningFlashDS
        -- upvalues: VFXService (copy)
        VFXService.EndCameraShake();
        VFXService.ShakeCamera(0, 9, 20, 0.3, 0.3, 0.3);
    end,

    LightningFlashD2 = function(p461) -- Line: 2422, Name: LightningFlashD2
        -- upvalues: Assets (copy), WorkspaceVFX (copy), TweenService (copy), Debris (copy)
        local U = p461.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v462 = Assets.Particles.Shinji.LightningFlash.Dash:Clone();
        local v463 = Assets.Particles.Shinji.LightningFlash.DashP["2"]:Clone();
        local v464 = Assets.Particles.Shinji.LightningFlash.DashP["3"]:Clone();
        v463.Parent = U.HumanoidRootPart;
        v464.Parent = U.HumanoidRootPart;
        v462.Position = v463.WorldPosition;
        v462.Parent = WorkspaceVFX;
        TweenService:Create(v462, TweenInfo.new(0.05, Enum.EasingStyle.Linear), {
            Position = v464.WorldPosition
        }):Play();
        v463:Destroy();
        v464:Destroy();
        Debris.AddItem(v462, 0.2);
    end,

    LightningFlashD3 = function(p465) -- Line: 2444, Name: LightningFlashD3
        -- upvalues: Assets (copy), WorkspaceVFX (copy), TweenService (copy), VFXService (copy), Debris (copy), u1 (ref), workspace_CurrentCamera (copy), TargetSubject (copy)
        local U = p465.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v466 = Assets.Particles.Shinji.LightningFlash.Dash:Clone();
        local v467 = Assets.Particles.Shinji.LightningFlash.DashP["3"]:Clone();
        local v468 = Assets.Particles.Shinji.LightningFlash.DashP["4"]:Clone();
        local u469 = Assets.Particles.Shinji.LightningFlash.Invisible["1"]:Clone();
        v467.Parent = U.HumanoidRootPart;
        v468.Parent = U.HumanoidRootPart;
        u469.Parent = U.HumanoidRootPart;
        v466.Position = v467.WorldPosition;
        v466.Parent = WorkspaceVFX;
        TweenService:Create(v466, TweenInfo.new(0.05, Enum.EasingStyle.Linear), {
            Position = v468.WorldPosition
        }):Play();
        v467:Destroy();
        v468:Destroy();
        task.spawn(function() -- Line: 2465
            -- upvalues: u469 (copy), VFXService (ref), Debris (ref)
            for i = 1, 3 do
                if u469 == nil or u469.Parent == nil then
                    break;
                end;

                VFXService.EmitParticlesInInstance(u469);
                task.wait(0.125);
                local _ = i;
            end;

            Debris.AddItem(u469, 2.5);
        end);

        if U == u1 then
            workspace_CurrentCamera.CameraSubject = v466;
            TargetSubject.Value = v466;
            VFXService.EndCameraShake();
            VFXService.ShakeCamera(0, 9, 20, 0.3, 0.3, 0.3);
        end;

        Debris.AddItem(v466, 5);
    end,

    LightningFlashD4 = function(p470) -- Line: 2487, Name: LightningFlashD4
        -- upvalues: Assets (copy), WorkspaceVFX (copy), TweenService (copy), VFXService (copy), Debris (copy), u1 (ref), workspace_CurrentCamera (copy), TargetSubject (copy)
        local U = p470.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v471 = Assets.Particles.Shinji.LightningFlash.Subject:Clone();
        local v472 = Assets.Particles.Shinji.LightningFlash.Dash:Clone();
        local v473 = Assets.Particles.Shinji.LightningFlash.DashP["4"]:Clone();
        local v474 = Assets.Particles.Shinji.LightningFlash.DashP["5"]:Clone();
        local v475 = Assets.Particles.Shinji.LightningFlash.DashP["6"]:Clone();
        local u476 = Assets.Particles.Shinji.LightningFlash.Invisible["2"]:Clone();
        v473.Parent = U.HumanoidRootPart;
        v474.Parent = U.HumanoidRootPart;
        v475.Parent = U.HumanoidRootPart;
        u476.Parent = U.HumanoidRootPart;
        v472.Position = v473.WorldPosition;
        v472.Parent = WorkspaceVFX;
        v471.Position = v473.WorldPosition;
        v471.Parent = WorkspaceVFX;
        local TweenInfo_new_ret = TweenInfo.new(0.05, Enum.EasingStyle.Linear);
        local v477 = TweenService:Create(v472, TweenInfo_new_ret, {
            Position = v474.WorldPosition
        });
        local v478 = TweenService:Create(v471, TweenInfo_new_ret, {
            Position = v475.WorldPosition
        });
        v477:Play();
        v478:Play();
        v473:Destroy();
        v474:Destroy();
        v475:Destroy();
        task.spawn(function() -- Line: 2517
            -- upvalues: u476 (copy), VFXService (ref), Debris (ref)
            for i = 1, 2 do
                if u476 == nil or u476.Parent == nil then
                    break;
                end;

                VFXService.EmitParticlesInInstance(u476);
                task.wait(0.125);
                local _ = i;
            end;

            Debris.AddItem(u476, 2.5);
        end);

        if U == u1 then
            workspace_CurrentCamera.CameraSubject = v471;
            TargetSubject.Value = v471;
            VFXService.EndCameraShake();
            VFXService.ShakeCamera(0, 9, 36, 0.4, 0.4, 0.4);
        end;

        Debris.AddItem(v472, 0.2);
        Debris.AddItem(v471, 5);
    end,

    LightningFlashD5 = function(p479) -- Line: 2540, Name: LightningFlashD5
        -- upvalues: Assets (copy), WorkspaceVFX (copy), TweenService (copy), Debris (copy)
        local U = p479.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v480 = Assets.Particles.Shinji.LightningFlash.Dash:Clone();
        local v481 = Assets.Particles.Shinji.LightningFlash.DashP["5"]:Clone();
        local v482 = Assets.Particles.Shinji.LightningFlash.DashP["6"]:Clone();
        v481.Parent = U.HumanoidRootPart;
        v482.Parent = U.HumanoidRootPart;
        v480.Position = v481.WorldPosition;
        v480.Parent = WorkspaceVFX;
        TweenService:Create(v480, TweenInfo.new(0.05, Enum.EasingStyle.Linear), {
            Position = v482.WorldPosition
        }):Play();
        v481:Destroy();
        v482:Destroy();
        Debris.AddItem(v480, 0.2);
    end
};
v483["LFRD" .. 2] = v483.LFRD;
v483["LFRD" .. 3] = v483.LFRD;
v483["LFRD" .. 4] = v483.LFRD;
v483["LFRD" .. 5] = v483.LFRD;

return v483;