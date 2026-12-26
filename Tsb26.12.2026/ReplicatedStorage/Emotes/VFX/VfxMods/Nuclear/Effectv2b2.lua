-- ModuleScript: Effectv2b2
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Nuclear/Effectv2b2

-- Decompiled with Potassium's decompiler.

game:GetService("Debris");
game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local script_Modules = script.Modules;
local Flipbook = require(script_Modules.Flipbook);
local Maid = require(script_Modules.Maid);
local BoatTween = require(game.ReplicatedStorage.library.BoatTween);
local Thrown = workspace:WaitForChild("Thrown");
local SphereAnimData = require(script:WaitForChild("SphereAnimData"));
Random.new();

local function getUpdateSignal() -- Line: 23
    -- upvalues: RunService (copy)
    if RunService:IsRunning() then
        return RunService.Heartbeat;
    end;

    return RunService.RenderStepped;
end;

local function collectBones(p1: userdata) -- Line: 30
    local v2 = {};

    for _, descendant in ipairs(p1:GetDescendants()) do
        if descendant:IsA("Bone") then
            v2[descendant.Name] = descendant;
        end;
    end;

    return v2;
end;

local Linear = Enum.PoseEasingStyle.Linear;
local In = Enum.PoseEasingDirection.In;

local function buildFrames(p3) -- Line: 45
    -- upvalues: Linear (copy), In (copy)
    local bones = p3.bones;
    local v4 = {};
    local v5 = {};

    for _, v in ipairs(p3.keyframes) do
        v4 = table.clone(v4);
        local v6 = v;

        for _, v2 in ipairs(v.identity) do
            v4[bones[v2]] = {
                CFrame = CFrame.identity,
                EasingStyle = Linear,
                EasingDirection = In
            };
        end;

        for i, v2 in pairs(v6.translation) do
            v4[bones[i]] = {
                CFrame = CFrame.new(v2[1], v2[2], v2[3]),
                EasingStyle = Linear,
                EasingDirection = In
            };
        end;

        for i, v2 in pairs(v6.full) do
            v4[bones[i]] = {
                CFrame = CFrame.new(v2[1], v2[2], v2[3], v2[4], v2[5], v2[6], v2[7], v2[8], v2[9], v2[10], v2[11], v2[12]),
                EasingStyle = Linear,
                EasingDirection = In
            };
        end;

        for i, v2 in pairs(v6.easing) do
            local v7 = v4[bones[i]];

            if v7 then
                v7.EasingStyle = Enum.PoseEasingStyle[v2[1]];
                v7.EasingDirection = Enum.PoseEasingDirection[v2[2]];
            end;
        end;

        table.insert(v5, {
            Name = v6.name,
            Time = v6.time,
            Poses = v4
        });
    end;

    return v5;
end;

local function easeAlpha(p8: number, p9: any, p10: any) -- Line: 81
    local math_clamp_ret = math.clamp(p8, 0, 1);
    local v11 = p9 or Enum.EasingStyle.Linear;
    local v12 = p10 or Enum.EasingDirection.InOut;

    if v11 == Enum.EasingStyle.Linear then
        return math_clamp_ret;
    end;

    if v11 == Enum.EasingStyle.Sine then
        if v12 == Enum.EasingDirection.In then
            return 1 - math.cos(math_clamp_ret * 3.141592653589793 / 2);
        end;

        if v12 == Enum.EasingDirection.Out then
            return math.sin(math_clamp_ret * 3.141592653589793 / 2);
        end;

        return -(math.cos(3.141592653589793 * math_clamp_ret) - 1) / 2;
    end;

    if v11 == Enum.EasingStyle.Quad then
        if v12 == Enum.EasingDirection.In then
            return math_clamp_ret * math_clamp_ret;
        end;

        if v12 == Enum.EasingDirection.Out then
            return 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
        end;

        if math_clamp_ret < 0.5 then
            return math_clamp_ret * 2 * math_clamp_ret;
        end;

        return 1 - (math_clamp_ret * -2 + 2) ^ 2 / 2;
    end;

    if v11 ~= Enum.EasingStyle.Cubic then
        return math_clamp_ret;
    end;

    if v12 == Enum.EasingDirection.In then
        return math_clamp_ret ^ 3;
    end;

    if v12 == Enum.EasingDirection.Out then
        return 1 - (1 - math_clamp_ret) ^ 3;
    end;

    if math_clamp_ret < 0.5 then
        return math_clamp_ret ^ 3 * 4;
    end;

    return 1 - (math_clamp_ret * -2 + 2) ^ 3 / 2;
end;

local function scaleCFrameTranslation(p13, p14: number) -- Line: 127
    local v15 = p13.X * p14;
    local v16 = p13.Y * p14;
    local v17 = p13.Z * p14;
    local _, _, _, v18, v19, v20, v21, v22, v23, v24, v25, v26 = p13:GetComponents();

    return CFrame.new(v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26);
end;

local function getModelScale(u27: userdata) -- Line: 137
    if u27:IsA("Model") and u27.PrimaryPart then
        local success, result = pcall(function() -- Line: 140
            -- upvalues: u27 (copy)
            return u27:GetScale();
        end);

        if success and (type(result) == "number" and result > 0) then
            return result;
        end;
    end;

    return 1;
end;

local function createKeyframePreviewPlayer(u28: userdata, p29: userdata, u30: number?, u31: any) -- Line: 148
    -- upvalues: collectBones (copy), buildFrames (copy), RunService (copy), easeAlpha (copy)
    local u32 = collectBones(u28);
    local u33 = buildFrames(p29);
    local u34;

    if RunService:IsRunning() then
        u34 = RunService.Heartbeat;
    else
        u34 = RunService.RenderStepped;
    end;

    local u35 = {
        _conn = nil,
        _playing = false,
        _speed = 1,
        _looped = false,
        _length = 0,
        _frames = u33,
        _bonesByName = u32,
        _originalTransforms = {},
        _animScale = u30 or 1
    };

    for _, v in pairs(u32) do
        u35._originalTransforms[v] = v.Transform;
    end;

    if #u33 > 0 then
        u35._length = u33[#u33].Time;
    end;

    local function getCombinedScale() -- Line: 178
        -- upvalues: u31 (copy), u28 (copy), u30 (copy), u35 (copy)
        local v36;

        if u31 then
            if u28.Name == "center" then
                v36 = 10 * u30 * u31.Value;
            else
                v36 = 20 * u30 * u31.Value;
            end;
        elseif u28.Name == "center" then
            v36 = 10 * u30;
        else
            v36 = 20 * u30;
        end;

        return v36 * u35._animScale;
    end;

    local function applyFramePoses(p37) -- Line: 201
        -- upvalues: u31 (copy), u28 (copy), u30 (copy), u35 (copy), u32 (copy)
        local v38;

        if u31 then
            if u28.Name == "center" then
                v38 = 10 * u30 * u31.Value;
            else
                v38 = 20 * u30 * u31.Value;
            end;
        elseif u28.Name == "center" then
            v38 = 10 * u30;
        else
            v38 = 20 * u30;
        end;

        local v39 = v38 * u35._animScale;

        for i, v in pairs(p37) do
            local v40 = u32[i];

            if v40 then
                local CFrame2 = v.CFrame;
                local v41 = CFrame2.X * v39;
                local v42 = CFrame2.Y * v39;
                local v43 = CFrame2.Z * v39;
                local _, _, _, v44, v45, v46, v47, v48, v49, v50, v51, v52 = CFrame2:GetComponents();
                v40.Transform = CFrame.new(v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52);
            end;
        end;
    end;

    local function getSegmentAtTime(p53) -- Line: 211
        -- upvalues: u33 (copy)
        if #u33 == 0 then
            return nil, nil, 0;
        end;

        if #u33 == 1 then
            return u33[1], u33[1], 0;
        end;

        if p53 <= u33[1].Time then
            return u33[1], u33[2], 0;
        end;

        for i = 1, #u33 - 1 do
            local v54 = u33[i];
            local v55 = u33[i + 1];

            if v54.Time <= p53 and p53 <= v55.Time then
                local v56 = v55.Time - v54.Time;

                return v54, v55, v56 > 0 and ((p53 - v54.Time) / v56 or 1) or 1;
            end;

            local _ = i;
        end;

        return u33[#u33], u33[#u33], 1;
    end;

    local function applyInterpolated(p57, p58, p59) -- Line: 238
        -- upvalues: u31 (copy), u28 (copy), u30 (copy), u35 (copy), u32 (copy), easeAlpha (ref)
        if not (p57 and p58) then
            return;
        end;

        local v60;

        if u31 then
            if u28.Name == "center" then
                v60 = 10 * u30 * u31.Value;
            else
                v60 = 20 * u30 * u31.Value;
            end;
        elseif u28.Name == "center" then
            v60 = 10 * u30;
        else
            v60 = 20 * u30;
        end;

        local v61 = v60 * u35._animScale;
        local Poses = p57.Poses;
        local Poses2 = p58.Poses;

        for i, v in pairs(u32) do
            local v62 = Poses[i];
            local v63 = Poses2[i];

            if v62 or v63 then
                local v64 = v62 and v62.CFrame or CFrame.identity;
                local v65;

                if v63 then
                    v65 = v63.CFrame or v64;
                else
                    v65 = v64;
                end;

                local v66 = v64:Lerp(v65, (easeAlpha(p59, v63 and v63.EasingStyle or Enum.EasingStyle.Linear, v63 and v63.EasingDirection or Enum.EasingDirection.InOut)));
                local v67 = v66.X * v61;
                local v68 = v66.Y * v61;
                local v69 = v66.Z * v61;
                local _, _, _, v70, v71, v72, v73, v74, v75, v76, v77, v78 = v66:GetComponents();
                v.Transform = CFrame.new(v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78);
            end;
        end;
    end;

    function u35.SetAnimScale(p79: table, p80: number) -- Line: 268
        p79._animScale = p80 or 1;
    end;

    function u35.Play(u81: table, p82: boolean?, p83: number?, p84: number?) -- Line: 272
        -- upvalues: applyFramePoses (copy), u34 (copy), getSegmentAtTime (copy), applyInterpolated (copy)
        u81:Stop(false);
        u81._looped = p82 == true;
        u81._speed = p83 or 1;

        if p84 ~= nil then
            u81._animScale = p84;
        end;

        u81._playing = true;

        if #u81._frames == 0 then
            return;
        end;

        local u85 = 0;
        applyFramePoses(u81._frames[1].Poses);
        u81._conn = u34:Connect(function(p86) -- Line: 291
            -- upvalues: u81 (copy), u85 (ref), applyFramePoses (ref), getSegmentAtTime (ref), applyInterpolated (ref)
            if not u81._playing then
                return;
            end;

            u85 = u85 + p86 * u81._speed;

            if u81._length <= 0 then
                applyFramePoses(u81._frames[#u81._frames].Poses);

                return;
            end;

            local v87 = u85;

            if u81._looped then
                v87 = v87 % u81._length;
            elseif u81._length <= v87 then
                applyFramePoses(u81._frames[#u81._frames].Poses);
                u81:Stop(false);

                return;
            end;

            local v88, v89, v90 = getSegmentAtTime(v87);
            applyInterpolated(v88, v89, v90);
        end);
    end;

    function u35.Stop(p91: table, p92: boolean?) -- Line: 320
        p91._playing = false;

        if p91._conn then
            p91._conn:Disconnect();
            p91._conn = nil;
        end;

        if p92 ~= false then
            for i, v in pairs(p91._originalTransforms) do
                if i and i.Parent then
                    i.Transform = v;
                end;
            end;
        end;
    end;

    return u35;
end;

local function easeOutBounce(p93) -- Line: 340
    if p93 < 0.36363636363636365 then
        return 7.5625 * p93 * p93;
    end;

    if p93 < 0.7272727272727273 then
        local v94 = p93 - 0.5454545454545454;

        return 7.5625 * v94 * v94 + 0.75;
    end;

    if p93 < 0.9090909090909091 then
        local v95 = p93 - 0.8181818181818182;

        return 7.5625 * v95 * v95 + 0.9375;
    end;

    local v96 = p93 - 0.9545454545454546;

    return 7.5625 * v96 * v96 + 0.984375;
end;

local function easeInBounce(p97) -- Line: 356
    local v98 = 1 - p97;
    local v99;

    if v98 < 0.36363636363636365 then
        v99 = 7.5625 * v98 * v98;
    elseif v98 < 0.7272727272727273 then
        local v100 = v98 - 0.5454545454545454;
        v99 = 7.5625 * v100 * v100 + 0.75;
    elseif v98 < 0.9090909090909091 then
        local v101 = v98 - 0.8181818181818182;
        v99 = 7.5625 * v101 * v101 + 0.9375;
    else
        local v102 = v98 - 0.9545454545454546;
        v99 = 7.5625 * v102 * v102 + 0.984375;
    end;

    return 1 - v99;
end;

local function enableParticles(p103) -- Line: 364
    for _, descendant in ipairs(p103:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
            descendant.Enabled = true;
        end;
    end;
end;

local function disableParticles(p104) -- Line: 372
    for _, descendant in ipairs(p104:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
            descendant.Enabled = false;
        end;
    end;
end;

local function emitEffects(p105, p106, p107) -- Line: 380
    -- upvalues: TweenService (copy), BoatTween (copy)
    local u108 = p106 or 1;

    for _, descendant in ipairs(p105:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            task.spawn(function() -- Line: 386
                -- upvalues: descendant (copy), u108 (ref)
                local v109 = (descendant:GetAttribute("EmitDelay") or 0) * u108;
                local v110 = descendant:GetAttribute("EmitCount") or 0;
                local Attribute = descendant:GetAttribute("EmitDuration");

                if not Attribute or Attribute <= 0 then
                    task.wait(v109);
                    descendant:Emit(v110);

                    return;
                end;

                descendant.Enabled = true;
                task.wait(Attribute * u108);
                descendant.Enabled = false;
            end);
        elseif descendant:IsA("PointLight") and descendant.Name == "SpecialLight" then
            task.spawn(function() -- Line: 402
                -- upvalues: descendant (copy), u108 (ref), TweenService (ref)
                descendant.Enabled = true;
                local v111 = descendant:GetAttribute("Brightness") or descendant.Brightness;
                local v112 = descendant:GetAttribute("Range") or descendant.Range;
                local v113 = (descendant:GetAttribute("Tween") or 0.2) * u108;
                TweenService:Create(descendant, TweenInfo.new(v113, Enum.EasingStyle.Sine), {
                    Brightness = v111,
                    Range = v112
                }):Play();
            end);
        elseif descendant:IsA("Beam") then
            task.spawn(function() -- Line: 415
                -- upvalues: descendant (copy), u108 (ref), BoatTween (ref)
                local v114 = (descendant:GetAttribute("EmitDelay") or 0) * u108;
                local v115 = (descendant:GetAttribute("EmitDuration") or 0.5) * u108;
                local u116 = 0.25 * u108;
                local Transparency = descendant.Transparency;
                task.wait(v114);
                descendant.Transparency = NumberSequence.new(1);
                descendant.Enabled = true;
                BoatTween:Create(descendant, {
                    EasingStyle = "Sine",
                    EasingDirection = "In",
                    Time = v115 / 2,
                    Goal = {
                        Transparency = Transparency
                    }
                }):Play();
                task.delay(v115 / 2, function() -- Line: 433
                    -- upvalues: BoatTween (ref), descendant (ref), u116 (copy)
                    BoatTween:Create(descendant, {
                        EasingStyle = "Sine",
                        EasingDirection = "Out",
                        Time = u116,
                        Goal = {
                            Transparency = NumberSequence.new(1)
                        }
                    }):Play();
                end);
            end);
        end;
    end;
end;

local function createScaleDriver(p117, u118) -- Line: 450
    local u119 = p117:give(Instance.new("NumberValue"));
    u119.Value = u118:GetScale();
    p117:giveTask(u119.Changed:Connect(function() -- Line: 454
        -- upvalues: u118 (copy), u119 (copy)
        u118:ScaleTo(u119.Value);
    end));

    return u119;
end;

local v120 = {};
v120.__index = v120;

function v120.Attack(p121, p122, p123, p124, u125) -- Line: 468
    -- upvalues: Maid (copy), Thrown (copy), Flipbook (copy), TweenService (copy), BoatTween (copy), createKeyframePreviewPlayer (copy), SphereAnimData (copy), createScaleDriver (copy), RunService (copy), disableParticles (copy)
    local u126 = p123 or 1;
    local u127 = p124 or 1;
    local Position = p122.Position;
    local u128 = Maid.new();
    task.delay(15 * u127, function() -- Line: 475
        -- upvalues: u128 (copy)
        u128:doCleaning();
    end);
    local u129 = u128:give(Instance.new("Folder"));
    u129.Name = "Explosion";
    u129.Parent = Thrown;

    local function burst(u130, u131, u132) -- Line: 486
        -- upvalues: u127 (ref), u128 (copy), u129 (copy), Position (copy), Flipbook (ref), u126 (ref), TweenService (ref)
        task.spawn(function() -- Line: 487
            -- upvalues: u127 (ref), u130 (copy), u131 (copy), u132 (copy), u128 (ref), u129 (ref), Position (ref), Flipbook (ref), u126 (ref), TweenService (ref)
            if u127 < 1 then
                return;
            end;

            local v133 = script:FindFirstChild(u130);

            if not v133 then
                return;
            end;

            for i = 1, u131 do
                if u132 then
                    task.wait(u132 * u127);
                end;

                local v134 = u128:give(v133:Clone());
                v134.Parent = u129;
                v134.CFrame = CFrame.new(Position) * CFrame.new(0, 3, 0) * CFrame.fromEulerAnglesXYZ(0, math.random(-180, 180), 0);
                Flipbook.animate(v134.Decal, false, math.random(40, 90) * u127, 1, false, false);
                local v135 = math.random(5, 10) * 0.1 * u127;
                local v136;

                if animscaler then
                    v136 = math.random(13, 17) * (u126 * 1.1) * animscaler.Value;
                else
                    v136 = math.random(13, 17) * (u126 * 1.1);
                end;

                local TweenInfo_new_ret = TweenInfo.new(v135, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenService:Create(v134.Mesh, TweenInfo_new_ret, {
                    Scale = Vector3.new(v136, v136 / 1.3, v136)
                }):Play();
                TweenService:Create(v134, TweenInfo.new(v135 * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = v134.CFrame * CFrame.fromEulerAnglesXYZ(0, math.random(1000, 2500), 0)
                }):Play();
                local _ = i;
            end;
        end);
    end;

    local function distortionBurst(u137, u138) -- Line: 532
        -- upvalues: u127 (ref), u128 (copy), u129 (copy), Position (copy), u126 (ref), BoatTween (ref)
        task.spawn(function() -- Line: 533
            -- upvalues: u137 (copy), u138 (copy), u127 (ref), u128 (ref), u129 (ref), Position (ref), u126 (ref), BoatTween (ref)
            for i = 1, u137 do
                if u138 then
                    task.wait(u138 * u127);
                end;

                task.spawn(function() -- Line: 539
                    -- upvalues: u128 (ref), u129 (ref), Position (ref), u126 (ref), u127 (ref), BoatTween (ref)
                    local v139 = u128:give(script.Distortion:Clone());
                    v139.Parent = u129;
                    v139.CFrame = CFrame.new(Position);
                    local v140 = math.random(20, 25) * u126;
                    local v141 = math.random(2, 3) * 0.1 * u127;
                    local v142 = v141 - v141 / 6;
                    local v143 = v141 / 6;
                    local Vector3_new_ret = Vector3.new(v140, v140, v140);
                    BoatTween:Create(v139, {
                        EasingStyle = "Linear",
                        Time = v142,
                        Goal = {
                            Transparency = 1,
                            Size = Vector3_new_ret * 5 / 6
                        }
                    }):Play();
                    task.wait(v142);

                    if v139.Parent then
                        local v144 = v139:FindFirstChildWhichIsA("Highlight");

                        if v144 then
                            v144:Destroy();
                        end;

                        v139.Transparency = 0.95;
                        BoatTween:Create(v139, {
                            EasingStyle = "Linear",
                            Time = v143,
                            Goal = {
                                Transparency = 1,
                                Size = Vector3_new_ret
                            }
                        }):Play();
                    end;
                end);
                local _ = i;
            end;
        end);
    end;

    local function bubble() -- Line: 586
        -- upvalues: u129 (copy), Position (copy), createKeyframePreviewPlayer (ref), SphereAnimData (ref), u126 (ref), u127 (ref), createScaleDriver (ref), u128 (copy), RunService (ref), disableParticles (ref)
        task.spawn(function() -- Line: 587
            -- upvalues: u129 (ref), Position (ref), createKeyframePreviewPlayer (ref), SphereAnimData (ref), u126 (ref), u127 (ref), createScaleDriver (ref), u128 (ref), RunService (ref), disableParticles (ref)
            local u145 = script.Spheres:Clone();
            u145.Parent = u129;
            u145.PrimaryPart.CFrame = CFrame.new(Position);
            u145:ScaleTo(0.01);
            local v146 = {};
            local u147 = {};

            for _, descendant in ipairs(u145:GetDescendants()) do
                if descendant:IsA("Model") and (not v146[descendant] and descendant:FindFirstChildWhichIsA("Bone", true)) then
                    v146[descendant] = true;
                    local v148 = createKeyframePreviewPlayer(descendant, SphereAnimData, u126, animscaler);
                    v148:Play(true, 2 / u127);
                    table.insert(u147, v148);
                end;
            end;

            local u149 = 0.3 * u127;
            local u150 = 0.3 * u127;
            local u151 = 2 * u126;
            local u152 = u151 * 2;
            local u153 = createScaleDriver(u128, u145);
            local u154 = tick();
            local u155 = nil;
            u155 = RunService.Heartbeat:Connect(function() -- Line: 631
                -- upvalues: u154 (copy), u149 (copy), u151 (copy), u153 (copy), u147 (copy), u155 (ref)
                local v156 = (tick() - u154) / u149;
                local math_clamp_ret = math.clamp(v156, 0, 1);
                local v157;

                if math_clamp_ret < 0.36363636363636365 then
                    v157 = 7.5625 * math_clamp_ret * math_clamp_ret;
                elseif math_clamp_ret < 0.7272727272727273 then
                    local v158 = math_clamp_ret - 0.5454545454545454;
                    v157 = 7.5625 * v158 * v158 + 0.75;
                elseif math_clamp_ret < 0.9090909090909091 then
                    local v159 = math_clamp_ret - 0.8181818181818182;
                    v157 = 7.5625 * v159 * v159 + 0.9375;
                else
                    local v160 = math_clamp_ret - 0.9545454545454546;
                    v157 = 7.5625 * v160 * v160 + 0.984375;
                end;

                local v161 = 0.01 + (u151 - 0.01) * v157;
                u153.Value = v161;

                for _, v in ipairs(u147) do
                    v:SetAnimScale(v161);
                end;

                if math_clamp_ret >= 1 then
                    u155:Disconnect();
                end;
            end);
            u128:giveTask(u155);
            task.wait(u149);
            u153.Value = u151;

            for _, v in ipairs(u147) do
                v:SetAnimScale(u151);
            end;

            task.wait(1 * u127 - u149 - u150);
            local u162 = tick();
            local u163 = nil;
            u163 = RunService.Heartbeat:Connect(function() -- Line: 665
                -- upvalues: u162 (copy), u150 (copy), u151 (copy), u152 (copy), u153 (copy), u147 (copy), u163 (ref), disableParticles (ref), u145 (copy)
                local v164 = (tick() - u162) / u150;
                local math_clamp_ret = math.clamp(v164, 0, 1);
                local v165 = 1 - math_clamp_ret;
                local v166;

                if v165 < 0.36363636363636365 then
                    v166 = 7.5625 * v165 * v165;
                elseif v165 < 0.7272727272727273 then
                    local v167 = v165 - 0.5454545454545454;
                    v166 = 7.5625 * v167 * v167 + 0.75;
                elseif v165 < 0.9090909090909091 then
                    local v168 = v165 - 0.8181818181818182;
                    v166 = 7.5625 * v168 * v168 + 0.9375;
                else
                    local v169 = v165 - 0.9545454545454546;
                    v166 = 7.5625 * v169 * v169 + 0.984375;
                end;

                local v170 = u151 + (u152 - u151) * (1 - v166);
                u153.Value = v170;

                for _, v in ipairs(u147) do
                    v:SetAnimScale(v170);
                end;

                if math_clamp_ret >= 1 then
                    u163:Disconnect();
                    disableParticles(u145);

                    for _, v in ipairs(u147) do
                        v:Stop(true);
                    end;

                    u145:Destroy();
                end;
            end);
            u128:giveTask(u163);
            task.wait(u150);
        end);
    end;

    task.spawn(function() -- Line: 696
        -- upvalues: u128 (copy), u129 (copy), Position (copy), u126 (ref), u127 (ref), Flipbook (ref), TweenService (ref), disableParticles (ref), BoatTween (ref), createKeyframePreviewPlayer (ref), SphereAnimData (ref), createScaleDriver (ref), RunService (ref), u125 (copy)
        local u171 = u128:give(script.Explosion:Clone());
        u171.Parent = u129;
        u171.PrimaryPart.Position = Position;
        u171:ScaleTo(u126);

        for _, descendant in ipairs(u171:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * u127, descendant.Lifetime.Max * u127);
            elseif descendant:IsA("PointLight") then
                descendant.Range = descendant.Range * u126;
            end;
        end;

        local u172 = u128:give(script.Root:Clone());
        u172.PrimaryPart.Position = Position;
        u172:ScaleTo(u126);

        for _, descendant in ipairs(u172:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * u127, descendant.Lifetime.Max * u127);
            end;
        end;

        local u173 = "Sphere2";
        local u174 = 1;
        local u175 = nil;
        task.spawn(function() -- Line: 487
            -- upvalues: u127 (ref), u173 (copy), u174 (copy), u175 (copy), u128 (ref), u129 (ref), Position (ref), Flipbook (ref), u126 (ref), TweenService (ref)
            if u127 < 1 then
                return;
            end;

            local v176 = script:FindFirstChild(u173);

            if not v176 then
                return;
            end;

            for i = 1, u174 do
                if u175 then
                    task.wait(u175 * u127);
                end;

                local v177 = u128:give(v176:Clone());
                v177.Parent = u129;
                v177.CFrame = CFrame.new(Position) * CFrame.new(0, 3, 0) * CFrame.fromEulerAnglesXYZ(0, math.random(-180, 180), 0);
                Flipbook.animate(v177.Decal, false, math.random(40, 90) * u127, 1, false, false);
                local v178 = math.random(5, 10) * 0.1 * u127;
                local v179;

                if animscaler then
                    v179 = math.random(13, 17) * (u126 * 1.1) * animscaler.Value;
                else
                    v179 = math.random(13, 17) * (u126 * 1.1);
                end;

                local TweenInfo_new_ret = TweenInfo.new(v178, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenService:Create(v177.Mesh, TweenInfo_new_ret, {
                    Scale = Vector3.new(v179, v179 / 1.3, v179)
                }):Play();
                TweenService:Create(v177, TweenInfo.new(v178 * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = v177.CFrame * CFrame.fromEulerAnglesXYZ(0, math.random(1000, 2500), 0)
                }):Play();
                local _ = i;
            end;
        end);
        local u180 = "Sphere";
        local u181 = 3;
        local u182 = nil;
        task.spawn(function() -- Line: 487
            -- upvalues: u127 (ref), u180 (copy), u181 (copy), u182 (copy), u128 (ref), u129 (ref), Position (ref), Flipbook (ref), u126 (ref), TweenService (ref)
            if u127 < 1 then
                return;
            end;

            local v183 = script:FindFirstChild(u180);

            if not v183 then
                return;
            end;

            for i = 1, u181 do
                if u182 then
                    task.wait(u182 * u127);
                end;

                local v184 = u128:give(v183:Clone());
                v184.Parent = u129;
                v184.CFrame = CFrame.new(Position) * CFrame.new(0, 3, 0) * CFrame.fromEulerAnglesXYZ(0, math.random(-180, 180), 0);
                Flipbook.animate(v184.Decal, false, math.random(40, 90) * u127, 1, false, false);
                local v185 = math.random(5, 10) * 0.1 * u127;
                local v186;

                if animscaler then
                    v186 = math.random(13, 17) * (u126 * 1.1) * animscaler.Value;
                else
                    v186 = math.random(13, 17) * (u126 * 1.1);
                end;

                local TweenInfo_new_ret = TweenInfo.new(v185, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenService:Create(v184.Mesh, TweenInfo_new_ret, {
                    Scale = Vector3.new(v186, v186 / 1.3, v186)
                }):Play();
                TweenService:Create(v184, TweenInfo.new(v185 * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = v184.CFrame * CFrame.fromEulerAnglesXYZ(0, math.random(1000, 2500), 0)
                }):Play();
                local _ = i;
            end;
        end);
        task.delay(1 * u127, function() -- Line: 728
            -- upvalues: disableParticles (ref), u172 (copy)
            disableParticles(u172);
        end);
        local u187 = "Sphere2";
        local u188 = 10;
        local u189 = 0.05;
        task.spawn(function() -- Line: 487
            -- upvalues: u127 (ref), u187 (copy), u188 (copy), u189 (copy), u128 (ref), u129 (ref), Position (ref), Flipbook (ref), u126 (ref), TweenService (ref)
            if u127 < 1 then
                return;
            end;

            local v190 = script:FindFirstChild(u187);

            if not v190 then
                return;
            end;

            for i = 1, u188 do
                if u189 then
                    task.wait(u189 * u127);
                end;

                local v191 = u128:give(v190:Clone());
                v191.Parent = u129;
                v191.CFrame = CFrame.new(Position) * CFrame.new(0, 3, 0) * CFrame.fromEulerAnglesXYZ(0, math.random(-180, 180), 0);
                Flipbook.animate(v191.Decal, false, math.random(40, 90) * u127, 1, false, false);
                local v192 = math.random(5, 10) * 0.1 * u127;
                local v193;

                if animscaler then
                    v193 = math.random(13, 17) * (u126 * 1.1) * animscaler.Value;
                else
                    v193 = math.random(13, 17) * (u126 * 1.1);
                end;

                local TweenInfo_new_ret = TweenInfo.new(v192, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenService:Create(v191.Mesh, TweenInfo_new_ret, {
                    Scale = Vector3.new(v193, v193 / 1.3, v193)
                }):Play();
                TweenService:Create(v191, TweenInfo.new(v192 * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = v191.CFrame * CFrame.fromEulerAnglesXYZ(0, math.random(1000, 2500), 0)
                }):Play();
                local _ = i;
            end;
        end);
        local u194 = "Sphere";
        local u195 = 5;
        local u196 = 0.05;
        task.spawn(function() -- Line: 487
            -- upvalues: u127 (ref), u194 (copy), u195 (copy), u196 (copy), u128 (ref), u129 (ref), Position (ref), Flipbook (ref), u126 (ref), TweenService (ref)
            if u127 < 1 then
                return;
            end;

            local v197 = script:FindFirstChild(u194);

            if not v197 then
                return;
            end;

            for i = 1, u195 do
                if u196 then
                    task.wait(u196 * u127);
                end;

                local v198 = u128:give(v197:Clone());
                v198.Parent = u129;
                v198.CFrame = CFrame.new(Position) * CFrame.new(0, 3, 0) * CFrame.fromEulerAnglesXYZ(0, math.random(-180, 180), 0);
                Flipbook.animate(v198.Decal, false, math.random(40, 90) * u127, 1, false, false);
                local v199 = math.random(5, 10) * 0.1 * u127;
                local v200;

                if animscaler then
                    v200 = math.random(13, 17) * (u126 * 1.1) * animscaler.Value;
                else
                    v200 = math.random(13, 17) * (u126 * 1.1);
                end;

                local TweenInfo_new_ret = TweenInfo.new(v199, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenService:Create(v198.Mesh, TweenInfo_new_ret, {
                    Scale = Vector3.new(v200, v200 / 1.3, v200)
                }):Play();
                TweenService:Create(v198, TweenInfo.new(v199 * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = v198.CFrame * CFrame.fromEulerAnglesXYZ(0, math.random(1000, 2500), 0)
                }):Play();
                local _ = i;
            end;
        end);
        local u201 = 15;
        local u202 = 0.05;
        task.spawn(function() -- Line: 533
            -- upvalues: u201 (copy), u202 (copy), u127 (ref), u128 (ref), u129 (ref), Position (ref), u126 (ref), BoatTween (ref)
            for i = 1, u201 do
                if u202 then
                    task.wait(u202 * u127);
                end;

                task.spawn(function() -- Line: 539
                    -- upvalues: u128 (ref), u129 (ref), Position (ref), u126 (ref), u127 (ref), BoatTween (ref)
                    local v203 = u128:give(script.Distortion:Clone());
                    v203.Parent = u129;
                    v203.CFrame = CFrame.new(Position);
                    local v204 = math.random(20, 25) * u126;
                    local v205 = math.random(2, 3) * 0.1 * u127;
                    local v206 = v205 - v205 / 6;
                    local v207 = v205 / 6;
                    local Vector3_new_ret = Vector3.new(v204, v204, v204);
                    BoatTween:Create(v203, {
                        EasingStyle = "Linear",
                        Time = v206,
                        Goal = {
                            Transparency = 1,
                            Size = Vector3_new_ret * 5 / 6
                        }
                    }):Play();
                    task.wait(v206);

                    if v203.Parent then
                        local v208 = v203:FindFirstChildWhichIsA("Highlight");

                        if v208 then
                            v208:Destroy();
                        end;

                        v203.Transparency = 0.95;
                        BoatTween:Create(v203, {
                            EasingStyle = "Linear",
                            Time = v207,
                            Goal = {
                                Transparency = 1,
                                Size = Vector3_new_ret
                            }
                        }):Play();
                    end;
                end);
                local _ = i;
            end;
        end);
        task.spawn(function() -- Line: 736
            -- upvalues: u129 (ref), Position (ref), createKeyframePreviewPlayer (ref), SphereAnimData (ref), u126 (ref), u127 (ref), createScaleDriver (ref), u128 (ref), RunService (ref), disableParticles (ref), u172 (copy), u171 (copy), u125 (ref), Flipbook (ref), TweenService (ref)
            task.spawn(function() -- Line: 587
                -- upvalues: u129 (ref), Position (ref), createKeyframePreviewPlayer (ref), SphereAnimData (ref), u126 (ref), u127 (ref), createScaleDriver (ref), u128 (ref), RunService (ref), disableParticles (ref)
                local u209 = script.Spheres:Clone();
                u209.Parent = u129;
                u209.PrimaryPart.CFrame = CFrame.new(Position);
                u209:ScaleTo(0.01);
                local v210 = {};
                local u211 = {};

                for _, descendant in ipairs(u209:GetDescendants()) do
                    if descendant:IsA("Model") and (not v210[descendant] and descendant:FindFirstChildWhichIsA("Bone", true)) then
                        v210[descendant] = true;
                        local v212 = createKeyframePreviewPlayer(descendant, SphereAnimData, u126, animscaler);
                        v212:Play(true, 2 / u127);
                        table.insert(u211, v212);
                    end;
                end;

                local u213 = 0.3 * u127;
                local u214 = 0.3 * u127;
                local u215 = 2 * u126;
                local u216 = u215 * 2;
                local u217 = createScaleDriver(u128, u209);
                local u218 = tick();
                local u219 = nil;
                u219 = RunService.Heartbeat:Connect(function() -- Line: 631
                    -- upvalues: u218 (copy), u213 (copy), u215 (copy), u217 (copy), u211 (copy), u219 (ref)
                    local v220 = (tick() - u218) / u213;
                    local math_clamp_ret = math.clamp(v220, 0, 1);
                    local v221;

                    if math_clamp_ret < 0.36363636363636365 then
                        v221 = 7.5625 * math_clamp_ret * math_clamp_ret;
                    elseif math_clamp_ret < 0.7272727272727273 then
                        local v222 = math_clamp_ret - 0.5454545454545454;
                        v221 = 7.5625 * v222 * v222 + 0.75;
                    elseif math_clamp_ret < 0.9090909090909091 then
                        local v223 = math_clamp_ret - 0.8181818181818182;
                        v221 = 7.5625 * v223 * v223 + 0.9375;
                    else
                        local v224 = math_clamp_ret - 0.9545454545454546;
                        v221 = 7.5625 * v224 * v224 + 0.984375;
                    end;

                    local v225 = 0.01 + (u215 - 0.01) * v221;
                    u217.Value = v225;

                    for _, v in ipairs(u211) do
                        v:SetAnimScale(v225);
                    end;

                    if math_clamp_ret >= 1 then
                        u219:Disconnect();
                    end;
                end);
                u128:giveTask(u219);
                task.wait(u213);
                u217.Value = u215;

                for _, v in ipairs(u211) do
                    v:SetAnimScale(u215);
                end;

                task.wait(1 * u127 - u213 - u214);
                local u226 = tick();
                local u227 = nil;
                u227 = RunService.Heartbeat:Connect(function() -- Line: 665
                    -- upvalues: u226 (copy), u214 (copy), u215 (copy), u216 (copy), u217 (copy), u211 (copy), u227 (ref), disableParticles (ref), u209 (copy)
                    local v228 = (tick() - u226) / u214;
                    local math_clamp_ret = math.clamp(v228, 0, 1);
                    local v229 = 1 - math_clamp_ret;
                    local v230;

                    if v229 < 0.36363636363636365 then
                        v230 = 7.5625 * v229 * v229;
                    elseif v229 < 0.7272727272727273 then
                        local v231 = v229 - 0.5454545454545454;
                        v230 = 7.5625 * v231 * v231 + 0.75;
                    elseif v229 < 0.9090909090909091 then
                        local v232 = v229 - 0.8181818181818182;
                        v230 = 7.5625 * v232 * v232 + 0.9375;
                    else
                        local v233 = v229 - 0.9545454545454546;
                        v230 = 7.5625 * v233 * v233 + 0.984375;
                    end;

                    local v234 = u215 + (u216 - u215) * (1 - v230);
                    u217.Value = v234;

                    for _, v in ipairs(u211) do
                        v:SetAnimScale(v234);
                    end;

                    if math_clamp_ret >= 1 then
                        u227:Disconnect();
                        disableParticles(u209);

                        for _, v in ipairs(u211) do
                            v:Stop(true);
                        end;

                        u209:Destroy();
                    end;
                end);
                u128:giveTask(u227);
                task.wait(u214);
            end);
            task.wait(1 * u127);

            local function resetLifetimes(p235) -- Line: 740
                -- upvalues: u127 (ref)
                for _, descendant in ipairs(p235:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min / u127, descendant.Lifetime.Max / u127);
                    end;
                end;
            end;

            resetLifetimes(u172);
            resetLifetimes(u171);

            while u125.Parent do
                wait();
            end;

            local u236 = "Sphere2";
            local u237 = 2;
            local u238 = nil;
            task.spawn(function() -- Line: 487
                -- upvalues: u127 (ref), u236 (copy), u237 (copy), u238 (copy), u128 (ref), u129 (ref), Position (ref), Flipbook (ref), u126 (ref), TweenService (ref)
                if u127 < 1 then
                    return;
                end;

                local v239 = script:FindFirstChild(u236);

                if not v239 then
                    return;
                end;

                for i = 1, u237 do
                    if u238 then
                        task.wait(u238 * u127);
                    end;

                    local v240 = u128:give(v239:Clone());
                    v240.Parent = u129;
                    v240.CFrame = CFrame.new(Position) * CFrame.new(0, 3, 0) * CFrame.fromEulerAnglesXYZ(0, math.random(-180, 180), 0);
                    Flipbook.animate(v240.Decal, false, math.random(40, 90) * u127, 1, false, false);
                    local v241 = math.random(5, 10) * 0.1 * u127;
                    local v242;

                    if animscaler then
                        v242 = math.random(13, 17) * (u126 * 1.1) * animscaler.Value;
                    else
                        v242 = math.random(13, 17) * (u126 * 1.1);
                    end;

                    local TweenInfo_new_ret = TweenInfo.new(v241, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    TweenService:Create(v240.Mesh, TweenInfo_new_ret, {
                        Scale = Vector3.new(v242, v242 / 1.3, v242)
                    }):Play();
                    TweenService:Create(v240, TweenInfo.new(v241 * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        CFrame = v240.CFrame * CFrame.fromEulerAnglesXYZ(0, math.random(1000, 2500), 0)
                    }):Play();
                    local _ = i;
                end;
            end);
            local u243 = "Sphere";
            local u244 = 5;
            local u245 = nil;
            task.spawn(function() -- Line: 487
                -- upvalues: u127 (ref), u243 (copy), u244 (copy), u245 (copy), u128 (ref), u129 (ref), Position (ref), Flipbook (ref), u126 (ref), TweenService (ref)
                if u127 < 1 then
                    return;
                end;

                local v246 = script:FindFirstChild(u243);

                if not v246 then
                    return;
                end;

                for i = 1, u244 do
                    if u245 then
                        task.wait(u245 * u127);
                    end;

                    local v247 = u128:give(v246:Clone());
                    v247.Parent = u129;
                    v247.CFrame = CFrame.new(Position) * CFrame.new(0, 3, 0) * CFrame.fromEulerAnglesXYZ(0, math.random(-180, 180), 0);
                    Flipbook.animate(v247.Decal, false, math.random(40, 90) * u127, 1, false, false);
                    local v248 = math.random(5, 10) * 0.1 * u127;
                    local v249;

                    if animscaler then
                        v249 = math.random(13, 17) * (u126 * 1.1) * animscaler.Value;
                    else
                        v249 = math.random(13, 17) * (u126 * 1.1);
                    end;

                    local TweenInfo_new_ret = TweenInfo.new(v248, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    TweenService:Create(v247.Mesh, TweenInfo_new_ret, {
                        Scale = Vector3.new(v249, v249 / 1.3, v249)
                    }):Play();
                    TweenService:Create(v247, TweenInfo.new(v248 * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        CFrame = v247.CFrame * CFrame.fromEulerAnglesXYZ(0, math.random(1000, 2500), 0)
                    }):Play();
                    local _ = i;
                end;
            end);
        end);
        task.wait(10 * u127);
        u128:doCleaning();
    end);

    return u129;
end;

setmetatable(v120, {
    __index = function(p250, p251) -- Line: 769, Name: __index
        error(("%q is not a valid member of %q"):format(tostring(p251), script.Name), 2);
    end
});

return v120;