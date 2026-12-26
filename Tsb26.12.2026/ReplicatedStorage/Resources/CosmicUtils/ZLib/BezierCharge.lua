-- ModuleScript: BezierCharge
-- Path: ReplicatedStorage/Resources/CosmicUtils/ZLib/BezierCharge

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local RunService = game:GetService("RunService");
local v1 = {};

local function getBezierFrameAndBasis(p2: number, p3, p4, p5, p6) -- Line: 10
    local v7 = 1 - p2;
    local v8 = v7 * v7;
    local v9 = p2 * p2;
    local Position = p3.Position;
    local Position2 = p4.Position;
    local Position3 = p5.Position;
    local Position4 = p6.Position;
    local v10 = Position * (v8 * v7) + Position2 * (v8 * 3 * p2) + Position3 * (v7 * 3 * v9) + Position4 * (v9 * p2);
    local v11 = (Position2 - Position) * (v8 * 3) + (Position3 - Position2) * (v7 * 6 * p2) + (Position4 - Position3) * (v9 * 3);

    if v11.Magnitude < 0.001 then
        if p2 < 0.5 then
            v11 = Position2 - Position;
        else
            v11 = Position4 - Position3;
        end;

        if v11.Magnitude < 0.001 then
            local v12 = Position4 - Position;
            v11 = v12.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v12;
        end;
    end;

    local Unit = v11.Unit;
    local v13 = Unit:Cross(Vector3.new(0, 1, 0));

    if v13.Magnitude < 0.0001 then
        v13 = Unit:Cross(Vector3.new(0, 0, -1));
    end;

    local Unit2 = v13.Unit;
    local Unit3 = Unit2:Cross(Unit).Unit;

    return CFrame.lookAt(v10, v10 + Unit), Unit2, Unit3, Unit;
end;

local function randomUnitVector() -- Line: 107
    local v14 = math.random() * 2 - 1;
    local v15 = math.random() * 2 - 1;
    local v16 = math.random() * 2 - 1;
    local Vector3_new_ret = Vector3.new(v14, v15, v16);

    return Vector3_new_ret.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or Vector3_new_ret.Unit;
end;

local function expDamp(p17: vector, p18: number, p19: number) -- Line: 118
    if p18 <= 0 then
        return p17;
    end;

    return p17 * math.exp(-p18 * p19);
end;

function v1.Create(u20, p21: table) -- Line: 124
    -- upvalues: RunService (copy), TweenService (copy), getBezierFrameAndBasis (copy), Debris (copy)
    local v22 = p21 or {};

    if typeof(u20) ~= "CFrame" then
        warn("BezierChargeEffect.Create: \'targetCFrame\' must be a CFrame value, but received " .. typeof(u20));

        return;
    end;

    local v23 = v22.Count or 30;
    local u24 = v22.SpawnRadius or 20;
    local u25 = v22.MinDuration or 0.8;
    local u26 = v22.MaxDuration or 1.5;
    local u27 = v22.Lifetime or 2;
    local ParticleTemplate = v22.ParticleTemplate;
    local u28 = v22.ControlPointHeight or 15;
    local math_abs_ret = math.abs(v22.RandomControlOffset or 8);
    local u29 = v22.Parent or (workspace:FindFirstChild("Effects") or workspace);
    local u30 = v22.EasingStyle or Enum.EasingStyle.Quart;
    local u31 = v22.EasingDirection or Enum.EasingDirection.Out;
    local u32 = v22.SpawnDelay or 0.05;
    local ColorSequence = v22.ColorSequence;
    local TransparencySequence = v22.TransparencySequence;
    local WidthSequence = v22.WidthSequence;
    local u33 = v22.SwirlStrength or 0;
    local math_max_ret = math.max(v22.Speed or 1, 0.001);
    local u34 = v22.WorldAcceleration or Vector3.new(0, 0, 0);
    local u35 = v22.InitialVelocity or Vector3.new(0, 0, 0);
    local math_max_ret2 = math.max(v22.Drag or 0, 0);
    local u36 = v22.Noise or 0;
    local u37 = v22.NoiseFrequency or 1;
    local _ = v22.RandomRotation == nil;
    local RandomRotation = v22.RandomRotation;
    local u38 = v22.RotationSpeed or NumberRange.new(-45, 45);
    local u39 = v22.AlignToTangent == nil and true or v22.AlignToTangent;
    local u40 = v22.Loop or false;
    local u41 = v22.EmitOnCreate == nil and true or v22.EmitOnCreate;
    local u42 = v22.SpiralBeforeTravel or false;
    local u43 = v22.SpiralTime or 1;
    local u44 = v22.SpiralRadius or 15;
    local u45 = v22.SpiralSpeed or 6.283185307179586;
    local u46 = v22.SpiralHeight or 0;
    local u47 = v22.SpiralInward == nil and true or v22.SpiralInward;
    local TrailTexture = v22.TrailTexture;
    local TrailTextureLength = v22.TrailTextureLength;
    local TrailTextureSpeed = v22.TrailTextureSpeed;
    local TrailFaceCamera = v22.TrailFaceCamera;
    local TrailLightEmission = v22.TrailLightEmission;
    local TrailLightInfluence = v22.TrailLightInfluence;

    if ParticleTemplate and ParticleTemplate:IsA("BasePart") then
        for i = 1, v23 do
            task.spawn(function() -- Line: 185
                -- upvalues: u32 (copy), i (copy), ParticleTemplate (copy), u29 (copy), u24 (copy), u20 (copy), u42 (copy), u43 (copy), u47 (copy), u44 (copy), u45 (copy), u46 (copy), u39 (copy), RunService (ref), u25 (copy), u26 (copy), math_max_ret (copy), math_abs_ret (copy), u33 (copy), u28 (copy), u30 (copy), u31 (copy), TweenService (ref), u35 (copy), u38 (copy), ColorSequence (copy), TransparencySequence (copy), WidthSequence (copy), TrailTexture (copy), TrailTextureLength (copy), TrailTextureSpeed (copy), TrailFaceCamera (copy), TrailLightEmission (copy), TrailLightInfluence (copy), math_max_ret2 (copy), u34 (copy), getBezierFrameAndBasis (ref), u37 (copy), u36 (copy), RandomRotation (copy), u41 (copy), u40 (copy), u27 (copy), Debris (ref)
                if u32 > 0 then
                    task.wait(i * u32);
                end;

                local u48 = ParticleTemplate:Clone();
                u48.Anchored = false;
                u48.CanCollide = false;
                u48.CanTouch = false;
                u48.Massless = true;
                u48.Parent = u29;
                local v49 = math.random() * 2 - 1;
                local v50 = math.random() * 2 - 1;
                local v51 = math.random() * 2 - 1;
                local Vector3_new_ret = Vector3.new(v49, v50, v51);
                local v52 = (Vector3_new_ret.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or Vector3_new_ret.Unit) * math.random(0, u24);
                u48.CFrame = CFrame.new(u20.Position + v52);

                if u42 then
                    local os_clock_ret = os.clock();

                    while os.clock() - os_clock_ret < u43 do
                        local v53 = os.clock() - os_clock_ret;
                        local math_clamp_ret = math.clamp(v53 / u43, 0, 1);
                        local v54 = u47 and u44 * (1 - math_clamp_ret) or u44;
                        local v55 = v53 * u45;
                        local v56 = math.cos(v55) * v54;
                        local v57 = math.sin(v55) * v54;
                        local v58 = u20.Position + Vector3.new(v56, u46 * math_clamp_ret, v57);
                        local v59 = -math.sin(v55);
                        local math_cos_ret = math.cos(v55);
                        local Vector3_new_ret2 = Vector3.new(v59, 0, math_cos_ret);
                        local v60 = Vector3_new_ret2.Magnitude < 0.0001 and Vector3.new(0, 0, 1) or Vector3_new_ret2;

                        if u39 then
                            u48.CFrame = CFrame.lookAt(v58, v58 + v60);
                        else
                            u48.CFrame = CFrame.new(v58);
                        end;

                        RunService.Heartbeat:Wait();
                    end;
                end;

                local v61 = math.random(u25 * 100, u26 * 100) / 100 / math_max_ret;
                local CFrame_new_ret = CFrame.new(u48.Position);
                local u62 = u20;
                local v63 = CFrame_new_ret:Lerp(u62, 0.5);
                local v64 = math.random() * 2 - 1;
                local v65 = math.random() * 2 - 1;
                local v66 = math.random() * 2 - 1;
                local Vector3_new_ret2 = Vector3.new(v64, v65, v66);
                local v67 = (Vector3_new_ret2.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or Vector3_new_ret2.Unit) * (math.random() * math_abs_ret);
                local v68 = math.random() * 2 - 1;
                local v69 = math.random() * 2 - 1;
                local v70 = math.random() * 2 - 1;
                local Vector3_new_ret3 = Vector3.new(v68, v69, v70);
                local v71 = (Vector3_new_ret3.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or Vector3_new_ret3.Unit) * (math.random() * math_abs_ret);
                local v72 = u62.Position - CFrame_new_ret.Position;
                local v73 = v72.Magnitude > 0.0001 and v72.Unit or Vector3.new(0, 0, -1);
                local v74 = v73:Cross(Vector3.new(0, 1, 0));

                if v74.Magnitude < 0.0001 then
                    v74 = v73:Cross(Vector3.new(0, 0, -1));
                end;

                local Unit = v74.Unit;
                local v75 = Unit * ((math.random() * 2 - 1) * u33);
                local v76 = Unit * ((math.random() * 2 - 1) * u33);
                local v77 = CFrame_new_ret.Position:Lerp(v63.Position, 0.3) + Vector3.new(0, u28, 0) + v67 + v75;
                local v78 = v63.Position:Lerp(u62.Position, 0.7) + Vector3.new(0, u28, 0) + v71 + v76;
                local CFrame_new_ret2 = CFrame.new(v77);
                local CFrame_new_ret3 = CFrame.new(v78);
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 0;
                local u79 = TweenService:Create(NumberValue, TweenInfo.new(v61, u30, u31, 0, false, 0), {
                    Value = 1
                });
                local os_clock_ret = os.clock();
                local u80 = os_clock_ret;
                local u81 = u35;
                local u82 = 0;
                local math_random_ret = math.random(u38.Min, u38.Max);
                local v83 = u48:FindFirstChildOfClass("Trail");

                if v83 then
                    if ColorSequence then
                        v83.Color = ColorSequence;
                    end;

                    if TransparencySequence then
                        v83.Transparency = TransparencySequence;
                    end;

                    if WidthSequence then
                        v83.WidthScale = WidthSequence;
                    end;

                    if TrailTexture then
                        v83.Texture = TrailTexture;
                    end;

                    if TrailTextureLength then
                        v83.TextureLength = TrailTextureLength;
                    end;

                    if TrailTextureSpeed then
                        v83.TextureSpeed = TrailTextureSpeed;
                    end;

                    if TrailFaceCamera ~= nil then
                        v83.FaceCamera = TrailFaceCamera;
                    end;

                    if TrailLightEmission then
                        v83.LightEmission = TrailLightEmission;
                    end;

                    if TrailLightInfluence then
                        v83.LightInfluence = TrailLightInfluence;
                    end;
                end;

                local u84 = nil;
                u84 = RunService.Heartbeat:Connect(function(p85) -- Line: 294
                    -- upvalues: u48 (copy), u84 (ref), u81 (ref), math_max_ret2 (ref), u34 (ref), getBezierFrameAndBasis (ref), NumberValue (copy), CFrame_new_ret (copy), CFrame_new_ret2 (copy), CFrame_new_ret3 (copy), u62 (copy), os_clock_ret (copy), u37 (ref), i (ref), u36 (ref), u80 (ref), RandomRotation (ref), u82 (ref), math_random_ret (copy), u39 (ref)
                    if not (u48 and u48.Parent) then
                        if u84 then
                            u84:Disconnect();
                        end;

                        return;
                    end;

                    local v86 = u81;
                    local v87 = math_max_ret2;

                    if v87 > 0 then
                        v86 = v86 * math.exp(-v87 * p85);
                    end;

                    u81 = v86 + u34 * p85;
                    local v88, v89, v90, v91 = getBezierFrameAndBasis(NumberValue.Value, CFrame_new_ret, CFrame_new_ret2, CFrame_new_ret3, u62);
                    local v92 = os.clock() - os_clock_ret;
                    local math_noise_ret = math.noise(v92 * u37, i, 0);
                    local math_noise_ret2 = math.noise(v92 * u37, 0, i);
                    local v93 = u81 * (os.clock() - u80);
                    u80 = os.clock();

                    if RandomRotation then
                        u82 = u82 + math.rad(math_random_ret) * p85;
                        v88 = v88 * CFrame.fromAxisAngle(v91, u82);
                    end;

                    local v94 = v88.Position + (v89 * math_noise_ret + v90 * math_noise_ret2) * u36 + v93;

                    if u39 then
                        u48.CFrame = CFrame.lookAt(v94, v94 + v91);

                        return;
                    end;

                    u48.CFrame = CFrame.new(v94);
                end);

                local function cleanup() -- Line: 331
                    -- upvalues: u84 (ref), NumberValue (copy), u79 (copy)
                    if u84 then
                        u84:Disconnect();
                    end;

                    NumberValue:Destroy();
                    u79:Destroy();
                end;

                local function playOnce() -- Line: 337
                    -- upvalues: NumberValue (copy), u79 (copy)
                    NumberValue.Value = 0;
                    u79:Play();
                end;

                if u41 then
                    NumberValue.Value = 0;
                    u79:Play();
                end;

                u79.Completed:Connect(function() -- Line: 346
                    -- upvalues: u40 (ref), os_clock_ret (copy), u27 (ref), NumberValue (copy), u79 (copy), u84 (ref)
                    if u40 and os.clock() - os_clock_ret < u27 then
                        NumberValue.Value = 0;
                        u79:Play();

                        return;
                    end;

                    if u84 then
                        u84:Disconnect();
                    end;

                    NumberValue:Destroy();
                    u79:Destroy();
                end);
                Debris:AddItem(u48, u27);
            end);
            local _ = i;
        end;

        return;
    end;

    warn("BezierChargeEffect.Create: ParticleTemplate is required and must be a BasePart.");
end;

return v1;