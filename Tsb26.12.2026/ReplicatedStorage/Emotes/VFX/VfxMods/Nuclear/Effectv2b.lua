-- ModuleScript: Effectv2b
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Nuclear/Effectv2b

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

    local v35 = {};
    local u36 = {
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

    for i, v in pairs(u32) do
        table.insert(v35, {
            bone = v,
            name = i
        });
        u36._originalTransforms[v] = v.Transform;
    end;

    u36._bonesList = v35;

    if #u33 > 0 then
        u36._length = u33[#u33].Time;
    end;

    local function getCombinedScale() -- Line: 183
        -- upvalues: u31 (copy), u28 (copy), u30 (copy), u36 (copy)
        local v37;

        if u31 then
            if u28.Name == "center" then
                v37 = 10 * u30 * u31.Value;
            else
                v37 = 20 * u30 * u31.Value;
            end;
        elseif u28.Name == "center" then
            v37 = 10 * u30;
        else
            v37 = 20 * u30;
        end;

        return v37 * u36._animScale;
    end;

    local function applyFramePoses(p38) -- Line: 206
        -- upvalues: u31 (copy), u28 (copy), u30 (copy), u36 (copy), u32 (copy)
        local v39;

        if u31 then
            if u28.Name == "center" then
                v39 = 10 * u30 * u31.Value;
            else
                v39 = 20 * u30 * u31.Value;
            end;
        elseif u28.Name == "center" then
            v39 = 10 * u30;
        else
            v39 = 20 * u30;
        end;

        local v40 = v39 * u36._animScale;

        for i, v in pairs(p38) do
            local v41 = u32[i];

            if v41 then
                local CFrame2 = v.CFrame;

                if v40 == 1 then
                    v41.Transform = CFrame2;
                else
                    local v42 = CFrame2.X * v40;
                    local v43 = CFrame2.Y * v40;
                    local v44 = CFrame2.Z * v40;
                    local _, _, _, v45, v46, v47, v48, v49, v50, v51, v52, v53 = CFrame2:GetComponents();
                    v41.Transform = CFrame.new(v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53);
                end;
            end;
        end;
    end;

    local function getSegmentAtTime(p54) -- Line: 221
        -- upvalues: u33 (copy)
        if #u33 == 0 then
            return nil, nil, 0;
        end;

        if #u33 == 1 then
            return u33[1], u33[1], 0;
        end;

        if p54 <= u33[1].Time then
            return u33[1], u33[2], 0;
        end;

        for i = 1, #u33 - 1 do
            local v55 = u33[i];
            local v56 = u33[i + 1];

            if v55.Time <= p54 and p54 <= v56.Time then
                local v57 = v56.Time - v55.Time;

                return v55, v56, v57 > 0 and ((p54 - v55.Time) / v57 or 1) or 1;
            end;

            local _ = i;
        end;

        return u33[#u33], u33[#u33], 1;
    end;

    local function applyInterpolated(p58, p59, p60) -- Line: 248
        -- upvalues: u31 (copy), u28 (copy), u30 (copy), u36 (copy), easeAlpha (ref)
        if not (p58 and p59) then
            return;
        end;

        local v61;

        if u31 then
            if u28.Name == "center" then
                v61 = 10 * u30 * u31.Value;
            else
                v61 = 20 * u30 * u31.Value;
            end;
        elseif u28.Name == "center" then
            v61 = 10 * u30;
        else
            v61 = 20 * u30;
        end;

        local v62 = v61 * u36._animScale;
        local Poses = p58.Poses;
        local Poses2 = p59.Poses;
        local v63 = v62 == 1;
        local v64 = {};

        for _, v in ipairs(u36._bonesList) do
            local name = v.name;
            local v65 = Poses[name];
            local v66 = Poses2[name];

            if v65 or v66 then
                local bone = v.bone;
                local v67 = v65 and v65.CFrame or CFrame.identity;
                local v68;

                if v66 then
                    v68 = v66.CFrame or v67;
                else
                    v68 = v67;
                end;

                local v69 = v66 and v66.EasingStyle or Enum.EasingStyle.Linear;
                local v70 = v66 and v66.EasingDirection or Enum.EasingDirection.InOut;
                local v71 = tostring(v69) .. "|" .. tostring(v70);
                local v72 = v64[v71];

                if v72 == nil then
                    v72 = easeAlpha(p60, v69, v70);
                    v64[v71] = v72;
                end;

                local v73 = v67:Lerp(v68, v72);

                if v63 then
                    bone.Transform = v73;
                else
                    local v74 = v73.X * v62;
                    local v75 = v73.Y * v62;
                    local v76 = v73.Z * v62;
                    local _, _, _, v77, v78, v79, v80, v81, v82, v83, v84, v85 = v73:GetComponents();
                    bone.Transform = CFrame.new(v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85);
                end;
            end;
        end;
    end;

    function u36.SetAnimScale(p86: table, p87: number) -- Line: 293
        p86._animScale = p87 or 1;
    end;

    function u36.Play(u88: table, p89: boolean?, p90: number?, p91: number?) -- Line: 297
        -- upvalues: applyFramePoses (copy), u34 (copy), getSegmentAtTime (copy), applyInterpolated (copy)
        u88:Stop(false);
        u88._looped = p89 == true;
        u88._speed = p90 or 1;

        if p91 ~= nil then
            u88._animScale = p91;
        end;

        u88._playing = true;

        if #u88._frames == 0 then
            return;
        end;

        local u92 = 0;
        applyFramePoses(u88._frames[1].Poses);
        u88._conn = u34:Connect(function(p93) -- Line: 316
            -- upvalues: u88 (copy), u92 (ref), applyFramePoses (ref), getSegmentAtTime (ref), applyInterpolated (ref)
            if not u88._playing then
                return;
            end;

            u92 = u92 + p93 * u88._speed;

            if u88._length <= 0 then
                applyFramePoses(u88._frames[#u88._frames].Poses);

                return;
            end;

            local v94 = u92;

            if u88._looped then
                v94 = v94 % u88._length;
            elseif u88._length <= v94 then
                applyFramePoses(u88._frames[#u88._frames].Poses);
                u88:Stop(false);

                return;
            end;

            local v95, v96, v97 = getSegmentAtTime(v94);
            applyInterpolated(v95, v96, v97);
        end);
    end;

    function u36.Stop(p98: table, p99: boolean?) -- Line: 345
        p98._playing = false;

        if p98._conn then
            p98._conn:Disconnect();
            p98._conn = nil;
        end;

        if p99 ~= false then
            for i, v in pairs(p98._originalTransforms) do
                if i and i.Parent then
                    i.Transform = v;
                end;
            end;
        end;
    end;

    return u36;
end;

local function throttledScaleApply(p100, p101, p102, p103) -- Line: 369
end;

local function easeOutBounce(p104) -- Line: 373
    if p104 < 0.36363636363636365 then
        return 7.5625 * p104 * p104;
    end;

    if p104 < 0.7272727272727273 then
        local v105 = p104 - 0.5454545454545454;

        return 7.5625 * v105 * v105 + 0.75;
    end;

    if p104 < 0.9090909090909091 then
        local v106 = p104 - 0.8181818181818182;

        return 7.5625 * v106 * v106 + 0.9375;
    end;

    local v107 = p104 - 0.9545454545454546;

    return 7.5625 * v107 * v107 + 0.984375;
end;

local function easeInBounce(p108) -- Line: 389
    local v109 = 1 - p108;
    local v110;

    if v109 < 0.36363636363636365 then
        v110 = 7.5625 * v109 * v109;
    elseif v109 < 0.7272727272727273 then
        local v111 = v109 - 0.5454545454545454;
        v110 = 7.5625 * v111 * v111 + 0.75;
    elseif v109 < 0.9090909090909091 then
        local v112 = v109 - 0.8181818181818182;
        v110 = 7.5625 * v112 * v112 + 0.9375;
    else
        local v113 = v109 - 0.9545454545454546;
        v110 = 7.5625 * v113 * v113 + 0.984375;
    end;

    return 1 - v110;
end;

local function enableParticles(p114) -- Line: 397
    for _, descendant in ipairs(p114:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
            descendant.Enabled = true;
        end;
    end;
end;

local function disableParticles(p115) -- Line: 405
    for _, descendant in ipairs(p115:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
            descendant.Enabled = false;
        end;
    end;
end;

local function emitEffects(p116, p117, p118) -- Line: 413
    -- upvalues: TweenService (copy), BoatTween (copy)
    local u119 = p117 or 1;

    for _, descendant in ipairs(p116:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            task.spawn(function() -- Line: 419
                -- upvalues: descendant (copy), u119 (ref)
                local v120 = (descendant:GetAttribute("EmitDelay") or 0) * u119;
                local v121 = descendant:GetAttribute("EmitCount") or 0;
                local Attribute = descendant:GetAttribute("EmitDuration");

                if not Attribute or Attribute <= 0 then
                    task.wait(v120);
                    descendant:Emit(v121);

                    return;
                end;

                descendant.Enabled = true;
                task.wait(Attribute * u119);
                descendant.Enabled = false;
            end);
        elseif descendant:IsA("PointLight") and descendant.Name == "SpecialLight" then
            task.spawn(function() -- Line: 435
                -- upvalues: descendant (copy), u119 (ref), TweenService (ref)
                descendant.Enabled = true;
                local v122 = descendant:GetAttribute("Brightness") or descendant.Brightness;
                local v123 = descendant:GetAttribute("Range") or descendant.Range;
                local v124 = (descendant:GetAttribute("Tween") or 0.2) * u119;
                TweenService:Create(descendant, TweenInfo.new(v124, Enum.EasingStyle.Sine), {
                    Brightness = v122,
                    Range = v123
                }):Play();
            end);
        elseif descendant:IsA("Beam") then
            task.spawn(function() -- Line: 448
                -- upvalues: descendant (copy), u119 (ref), BoatTween (ref)
                local v125 = (descendant:GetAttribute("EmitDelay") or 0) * u119;
                local v126 = (descendant:GetAttribute("EmitDuration") or 0.5) * u119;
                local u127 = 0.25 * u119;
                local Transparency = descendant.Transparency;
                task.wait(v125);
                descendant.Transparency = NumberSequence.new(1);
                descendant.Enabled = true;
                BoatTween:Create(descendant, {
                    EasingStyle = "Sine",
                    EasingDirection = "In",
                    Time = v126 / 2,
                    Goal = {
                        Transparency = Transparency
                    }
                }):Play();
                task.delay(v126 / 2, function() -- Line: 466
                    -- upvalues: BoatTween (ref), descendant (ref), u127 (copy)
                    BoatTween:Create(descendant, {
                        EasingStyle = "Sine",
                        EasingDirection = "Out",
                        Time = u127,
                        Goal = {
                            Transparency = NumberSequence.new(1)
                        }
                    }):Play();
                end);
            end);
        end;
    end;
end;

local function createScaleDriver(p128, u129) -- Line: 483
    local u130 = p128:give(Instance.new("NumberValue"));
    u130.Value = u129:GetScale();
    p128:giveTask(u130.Changed:Connect(function() -- Line: 487
        -- upvalues: u129 (copy), u130 (copy)
        u129:ScaleTo(u130.Value);
    end));

    return u130;
end;

local v131 = {};
v131.__index = v131;

function v131.Attack(p132, p133, p134, p135, u136) -- Line: 501
    -- upvalues: Maid (copy), Thrown (copy), Flipbook (copy), TweenService (copy), BoatTween (copy), createKeyframePreviewPlayer (copy), SphereAnimData (copy), createScaleDriver (copy), RunService (copy), disableParticles (copy), emitEffects (copy)
    local u137 = p134 or 1;
    local u138 = p135 or 1;
    local Position = p133.Position;
    local u139 = Maid.new();
    task.delay(15 * u138, function() -- Line: 508
        -- upvalues: u139 (copy)
        u139:doCleaning();
    end);
    local u140 = u139:give(Instance.new("Folder"));
    u140.Name = "Explosion";
    u140.Parent = Thrown;

    local function burst(u141, u142, u143) -- Line: 519
        -- upvalues: u138 (ref), u139 (copy), u140 (copy), Position (copy), Flipbook (ref), u136 (copy), u137 (ref), TweenService (ref)
        task.spawn(function() -- Line: 520
            -- upvalues: u138 (ref), u141 (copy), u142 (copy), u143 (copy), u139 (ref), u140 (ref), Position (ref), Flipbook (ref), u136 (ref), u137 (ref), TweenService (ref)
            if u138 < 1 then
                return;
            end;

            local v144 = script:FindFirstChild(u141);

            if not v144 then
                return;
            end;

            TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

            for i = 1, u142 do
                if u143 then
                    task.wait(u143 * u138);
                end;

                local v145 = u139:give(v144:Clone());
                v145.Parent = u140;
                v145.CFrame = CFrame.new(Position) * CFrame.new(0, 3, 0) * CFrame.fromEulerAnglesXYZ(0, math.random(-180, 180), 0);
                Flipbook.animate(v145.Decal, false, math.random(40, 90) * u138, 1, false, false);
                local v146 = math.random(5, 10) * 0.1 * u138;
                local v147;

                if u136 then
                    v147 = math.random(13, 17) * (u137 * 1.1) * u136.Value;
                else
                    v147 = math.random(13, 17) * (u137 * 1.1);
                end;

                local TweenInfo_new_ret = TweenInfo.new(v146, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenService:Create(v145.Mesh, TweenInfo_new_ret, {
                    Scale = Vector3.new(v147, v147 / 1.3, v147)
                }):Play();
                TweenService:Create(v145, TweenInfo.new(v146 * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    CFrame = v145.CFrame * CFrame.fromEulerAnglesXYZ(0, math.random(1000, 2500), 0)
                }):Play();
                local _ = i;
            end;
        end);
    end;

    local function distortionBurst(u148, u149) -- Line: 567
        -- upvalues: u138 (ref), u139 (copy), u140 (copy), Position (copy), u137 (ref), BoatTween (ref)
        task.spawn(function() -- Line: 568
            -- upvalues: u148 (copy), u149 (copy), u138 (ref), u139 (ref), u140 (ref), Position (ref), u137 (ref), BoatTween (ref)
            for i = 1, u148 do
                if u149 then
                    task.wait(u149 * u138);
                end;

                task.spawn(function() -- Line: 574
                    -- upvalues: u139 (ref), u140 (ref), Position (ref), u137 (ref), u138 (ref), BoatTween (ref)
                    local v150 = u139:give(script.Distortion:Clone());
                    v150.Parent = u140;
                    v150.CFrame = CFrame.new(Position);
                    local v151 = math.random(20, 25) * u137;
                    local v152 = math.random(2, 3) * 0.1 * u138;
                    local v153 = v152 - v152 / 6;
                    local v154 = v152 / 6;
                    local Vector3_new_ret = Vector3.new(v151, v151, v151);
                    BoatTween:Create(v150, {
                        EasingStyle = "Linear",
                        Time = v153,
                        Goal = {
                            Transparency = 1,
                            Size = Vector3_new_ret * 5 / 6
                        }
                    }):Play();
                    task.wait(v153);

                    if v150.Parent then
                        local v155 = v150:FindFirstChildWhichIsA("Highlight");

                        if v155 then
                            v155:Destroy();
                        end;

                        v150.Transparency = 0.95;
                        BoatTween:Create(v150, {
                            EasingStyle = "Linear",
                            Time = v154,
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

    local function bubble() -- Line: 621
        -- upvalues: u140 (copy), Position (copy), createKeyframePreviewPlayer (ref), SphereAnimData (ref), u137 (ref), u136 (copy), u138 (ref), createScaleDriver (ref), u139 (copy), RunService (ref), disableParticles (ref)
        task.spawn(function() -- Line: 622
            -- upvalues: u140 (ref), Position (ref), createKeyframePreviewPlayer (ref), SphereAnimData (ref), u137 (ref), u136 (ref), u138 (ref), createScaleDriver (ref), u139 (ref), RunService (ref), disableParticles (ref)
            local u156 = script.Spheres:Clone();
            u156.Parent = u140;
            u156:PivotTo(CFrame.new(Position));
            u156:ScaleTo(0.01);
            task.delay(10, function() -- Line: 628
                -- upvalues: u156 (copy)
                u156:Destroy();
            end);
            local v157 = {};
            local u158 = {};

            for _, descendant in ipairs(u156:GetDescendants()) do
                if descendant:IsA("Model") and (not v157[descendant] and descendant:FindFirstChildWhichIsA("Bone", true)) then
                    v157[descendant] = true;
                    local v159 = createKeyframePreviewPlayer(descendant, SphereAnimData, u137, u136);
                    v159:Play(true, 2 / u138);
                    table.insert(u158, v159);
                end;
            end;

            local u160 = 0.3 * u138;
            local u161 = 0.3 * u138;
            local u162 = 2 * u137;
            local u163 = u162 * 2;
            local u164 = createScaleDriver(u139, u156);
            local u165 = tick();
            local u166 = nil;
            local u167 = 0;
            u166 = RunService.Heartbeat:Connect(function() -- Line: 671
                -- upvalues: u165 (copy), u160 (copy), u162 (copy), u167 (ref), u164 (copy), u158 (copy), u166 (ref)
                local v168 = (tick() - u165) / u160;
                local math_clamp_ret = math.clamp(v168, 0, 1);
                local v169;

                if math_clamp_ret < 0.36363636363636365 then
                    v169 = 7.5625 * math_clamp_ret * math_clamp_ret;
                elseif math_clamp_ret < 0.7272727272727273 then
                    local v170 = math_clamp_ret - 0.5454545454545454;
                    v169 = 7.5625 * v170 * v170 + 0.75;
                elseif math_clamp_ret < 0.9090909090909091 then
                    local v171 = math_clamp_ret - 0.8181818181818182;
                    v169 = 7.5625 * v171 * v171 + 0.9375;
                else
                    local v172 = math_clamp_ret - 0.9545454545454546;
                    v169 = 7.5625 * v172 * v172 + 0.984375;
                end;

                local v173 = 0.01 + (u162 - 0.01) * v169;
                u167 = u167 + 1;

                if u167 % 2 == 0 or math_clamp_ret >= 1 then
                    u164.Value = v173;
                end;

                for _, v in ipairs(u158) do
                    v:SetAnimScale(v173);
                end;

                if math_clamp_ret >= 1 then
                    u166:Disconnect();
                end;
            end);
            u139:giveTask(u166);
            task.wait(u160);
            u164.Value = u162;

            for _, v in ipairs(u158) do
                v:SetAnimScale(u162);
            end;

            task.wait(1 * u138 - u160 - u161);
            local u174 = tick();
            local u175 = nil;
            local u176 = 0;
            u175 = RunService.Heartbeat:Connect(function() -- Line: 708
                -- upvalues: u174 (copy), u161 (copy), u162 (copy), u163 (copy), u176 (ref), u164 (copy), u158 (copy), u175 (ref), disableParticles (ref), u156 (copy)
                local v177 = (tick() - u174) / u161;
                local math_clamp_ret = math.clamp(v177, 0, 1);
                local v178 = 1 - math_clamp_ret;
                local v179;

                if v178 < 0.36363636363636365 then
                    v179 = 7.5625 * v178 * v178;
                elseif v178 < 0.7272727272727273 then
                    local v180 = v178 - 0.5454545454545454;
                    v179 = 7.5625 * v180 * v180 + 0.75;
                elseif v178 < 0.9090909090909091 then
                    local v181 = v178 - 0.8181818181818182;
                    v179 = 7.5625 * v181 * v181 + 0.9375;
                else
                    local v182 = v178 - 0.9545454545454546;
                    v179 = 7.5625 * v182 * v182 + 0.984375;
                end;

                local v183 = u162 + (u163 - u162) * (1 - v179);
                u176 = u176 + 1;

                if u176 % 2 == 0 or math_clamp_ret >= 1 then
                    u164.Value = v183;
                end;

                for _, v in ipairs(u158) do
                    v:SetAnimScale(v183);
                end;

                if math_clamp_ret >= 1 then
                    u175:Disconnect();
                    disableParticles(u156);

                    for _, v in ipairs(u158) do
                        v:Stop(true);
                    end;

                    u156:Destroy();
                end;
            end);
            u139:giveTask(u175);
            task.wait(u161);
        end);
    end;

    task.spawn(function() -- Line: 742
        -- upvalues: u139 (copy), u140 (copy), Position (copy), u137 (ref), u138 (ref), Flipbook (ref), u136 (copy), TweenService (ref), emitEffects (ref), disableParticles (ref), createKeyframePreviewPlayer (ref), SphereAnimData (ref), createScaleDriver (ref), RunService (ref)
        local u184 = u139:give(script.Explosion:Clone());
        u184.Parent = u140;
        u184.PrimaryPart.Position = Position;
        u184:ScaleTo(u137);

        for _, descendant in ipairs(u184:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * u138, descendant.Lifetime.Max * u138);
            elseif descendant:IsA("PointLight") then
                descendant.Range = descendant.Range * u137;
            end;
        end;

        local u185 = u139:give(script.Root:Clone());
        u185.Parent = u140;
        u185.PrimaryPart.Position = Position;
        u185:ScaleTo(u137);

        for _, descendant in ipairs(u185:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * u138, descendant.Lifetime.Max * u138);
            end;
        end;

        local LocalPlayer = game.Players.LocalPlayer;
        local u186 = LocalPlayer:GetAttribute("S_FastMode") == true;
        local u187 = LocalPlayer:GetAttribute("S_PotatoMode") == true;

        if not (u186 or u187) then
            local u188 = "Sphere2";
            local u189 = 1;
            local u190 = nil;
            task.spawn(function() -- Line: 520
                -- upvalues: u138 (ref), u188 (copy), u189 (copy), u190 (copy), u139 (ref), u140 (ref), Position (ref), Flipbook (ref), u136 (ref), u137 (ref), TweenService (ref)
                if u138 < 1 then
                    return;
                end;

                local v191 = script:FindFirstChild(u188);

                if not v191 then
                    return;
                end;

                TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

                for i = 1, u189 do
                    if u190 then
                        task.wait(u190 * u138);
                    end;

                    local v192 = u139:give(v191:Clone());
                    v192.Parent = u140;
                    v192.CFrame = CFrame.new(Position) * CFrame.new(0, 3, 0) * CFrame.fromEulerAnglesXYZ(0, math.random(-180, 180), 0);
                    Flipbook.animate(v192.Decal, false, math.random(40, 90) * u138, 1, false, false);
                    local v193 = math.random(5, 10) * 0.1 * u138;
                    local v194;

                    if u136 then
                        v194 = math.random(13, 17) * (u137 * 1.1) * u136.Value;
                    else
                        v194 = math.random(13, 17) * (u137 * 1.1);
                    end;

                    local TweenInfo_new_ret = TweenInfo.new(v193, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    TweenService:Create(v192.Mesh, TweenInfo_new_ret, {
                        Scale = Vector3.new(v194, v194 / 1.3, v194)
                    }):Play();
                    TweenService:Create(v192, TweenInfo.new(v193 * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        CFrame = v192.CFrame * CFrame.fromEulerAnglesXYZ(0, math.random(1000, 2500), 0)
                    }):Play();
                    local _ = i;
                end;
            end);
            emitEffects(u184, u138);
            emitEffects(u185, u138);
        end;

        disableParticles(u185);
        task.delay(1 * u138, function() -- Line: 788
            -- upvalues: disableParticles (ref), u185 (copy)
            disableParticles(u185);
        end);

        if not (u186 or u187) then
            local u195 = "Sphere";
            local u196 = 5;
            local u197 = 0.05;
            task.spawn(function() -- Line: 520
                -- upvalues: u138 (ref), u195 (copy), u196 (copy), u197 (copy), u139 (ref), u140 (ref), Position (ref), Flipbook (ref), u136 (ref), u137 (ref), TweenService (ref)
                if u138 < 1 then
                    return;
                end;

                local v198 = script:FindFirstChild(u195);

                if not v198 then
                    return;
                end;

                TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

                for i = 1, u196 do
                    if u197 then
                        task.wait(u197 * u138);
                    end;

                    local v199 = u139:give(v198:Clone());
                    v199.Parent = u140;
                    v199.CFrame = CFrame.new(Position) * CFrame.new(0, 3, 0) * CFrame.fromEulerAnglesXYZ(0, math.random(-180, 180), 0);
                    Flipbook.animate(v199.Decal, false, math.random(40, 90) * u138, 1, false, false);
                    local v200 = math.random(5, 10) * 0.1 * u138;
                    local v201;

                    if u136 then
                        v201 = math.random(13, 17) * (u137 * 1.1) * u136.Value;
                    else
                        v201 = math.random(13, 17) * (u137 * 1.1);
                    end;

                    local TweenInfo_new_ret = TweenInfo.new(v200, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    TweenService:Create(v199.Mesh, TweenInfo_new_ret, {
                        Scale = Vector3.new(v201, v201 / 1.3, v201)
                    }):Play();
                    TweenService:Create(v199, TweenInfo.new(v200 * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        CFrame = v199.CFrame * CFrame.fromEulerAnglesXYZ(0, math.random(1000, 2500), 0)
                    }):Play();
                    local _ = i;
                end;
            end);
        end;

        task.spawn(function() -- Line: 802
            -- upvalues: u140 (ref), Position (ref), createKeyframePreviewPlayer (ref), SphereAnimData (ref), u137 (ref), u136 (ref), u138 (ref), createScaleDriver (ref), u139 (ref), RunService (ref), disableParticles (ref), u185 (copy), u184 (copy), u186 (copy), u187 (copy), emitEffects (ref), Flipbook (ref), TweenService (ref)
            task.spawn(function() -- Line: 622
                -- upvalues: u140 (ref), Position (ref), createKeyframePreviewPlayer (ref), SphereAnimData (ref), u137 (ref), u136 (ref), u138 (ref), createScaleDriver (ref), u139 (ref), RunService (ref), disableParticles (ref)
                local u202 = script.Spheres:Clone();
                u202.Parent = u140;
                u202:PivotTo(CFrame.new(Position));
                u202:ScaleTo(0.01);
                task.delay(10, function() -- Line: 628
                    -- upvalues: u202 (copy)
                    u202:Destroy();
                end);
                local v203 = {};
                local u204 = {};

                for _, descendant in ipairs(u202:GetDescendants()) do
                    if descendant:IsA("Model") and (not v203[descendant] and descendant:FindFirstChildWhichIsA("Bone", true)) then
                        v203[descendant] = true;
                        local v205 = createKeyframePreviewPlayer(descendant, SphereAnimData, u137, u136);
                        v205:Play(true, 2 / u138);
                        table.insert(u204, v205);
                    end;
                end;

                local u206 = 0.3 * u138;
                local u207 = 0.3 * u138;
                local u208 = 2 * u137;
                local u209 = u208 * 2;
                local u210 = createScaleDriver(u139, u202);
                local u211 = tick();
                local u212 = nil;
                local u213 = 0;
                u212 = RunService.Heartbeat:Connect(function() -- Line: 671
                    -- upvalues: u211 (copy), u206 (copy), u208 (copy), u213 (ref), u210 (copy), u204 (copy), u212 (ref)
                    local v214 = (tick() - u211) / u206;
                    local math_clamp_ret = math.clamp(v214, 0, 1);
                    local v215;

                    if math_clamp_ret < 0.36363636363636365 then
                        v215 = 7.5625 * math_clamp_ret * math_clamp_ret;
                    elseif math_clamp_ret < 0.7272727272727273 then
                        local v216 = math_clamp_ret - 0.5454545454545454;
                        v215 = 7.5625 * v216 * v216 + 0.75;
                    elseif math_clamp_ret < 0.9090909090909091 then
                        local v217 = math_clamp_ret - 0.8181818181818182;
                        v215 = 7.5625 * v217 * v217 + 0.9375;
                    else
                        local v218 = math_clamp_ret - 0.9545454545454546;
                        v215 = 7.5625 * v218 * v218 + 0.984375;
                    end;

                    local v219 = 0.01 + (u208 - 0.01) * v215;
                    u213 = u213 + 1;

                    if u213 % 2 == 0 or math_clamp_ret >= 1 then
                        u210.Value = v219;
                    end;

                    for _, v in ipairs(u204) do
                        v:SetAnimScale(v219);
                    end;

                    if math_clamp_ret >= 1 then
                        u212:Disconnect();
                    end;
                end);
                u139:giveTask(u212);
                task.wait(u206);
                u210.Value = u208;

                for _, v in ipairs(u204) do
                    v:SetAnimScale(u208);
                end;

                task.wait(1 * u138 - u206 - u207);
                local u220 = tick();
                local u221 = nil;
                local u222 = 0;
                u221 = RunService.Heartbeat:Connect(function() -- Line: 708
                    -- upvalues: u220 (copy), u207 (copy), u208 (copy), u209 (copy), u222 (ref), u210 (copy), u204 (copy), u221 (ref), disableParticles (ref), u202 (copy)
                    local v223 = (tick() - u220) / u207;
                    local math_clamp_ret = math.clamp(v223, 0, 1);
                    local v224 = 1 - math_clamp_ret;
                    local v225;

                    if v224 < 0.36363636363636365 then
                        v225 = 7.5625 * v224 * v224;
                    elseif v224 < 0.7272727272727273 then
                        local v226 = v224 - 0.5454545454545454;
                        v225 = 7.5625 * v226 * v226 + 0.75;
                    elseif v224 < 0.9090909090909091 then
                        local v227 = v224 - 0.8181818181818182;
                        v225 = 7.5625 * v227 * v227 + 0.9375;
                    else
                        local v228 = v224 - 0.9545454545454546;
                        v225 = 7.5625 * v228 * v228 + 0.984375;
                    end;

                    local v229 = u208 + (u209 - u208) * (1 - v225);
                    u222 = u222 + 1;

                    if u222 % 2 == 0 or math_clamp_ret >= 1 then
                        u210.Value = v229;
                    end;

                    for _, v in ipairs(u204) do
                        v:SetAnimScale(v229);
                    end;

                    if math_clamp_ret >= 1 then
                        u221:Disconnect();
                        disableParticles(u202);

                        for _, v in ipairs(u204) do
                            v:Stop(true);
                        end;

                        u202:Destroy();
                    end;
                end);
                u139:giveTask(u221);
                task.wait(u207);
            end);
            task.wait(1 * u138);

            local function resetLifetimes(p230) -- Line: 806
                -- upvalues: u138 (ref)
                for _, descendant in ipairs(p230:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min / u138, descendant.Lifetime.Max / u138);
                    end;
                end;
            end;

            resetLifetimes(u185);
            resetLifetimes(u184);

            if not (u186 or u187) then
                emitEffects(u184, u138);
                emitEffects(u185, u138);
                local u231 = "Sphere2";
                local u232 = 2;
                local u233 = nil;
                task.spawn(function() -- Line: 520
                    -- upvalues: u138 (ref), u231 (copy), u232 (copy), u233 (copy), u139 (ref), u140 (ref), Position (ref), Flipbook (ref), u136 (ref), u137 (ref), TweenService (ref)
                    if u138 < 1 then
                        return;
                    end;

                    local v234 = script:FindFirstChild(u231);

                    if not v234 then
                        return;
                    end;

                    TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

                    for i = 1, u232 do
                        if u233 then
                            task.wait(u233 * u138);
                        end;

                        local v235 = u139:give(v234:Clone());
                        v235.Parent = u140;
                        v235.CFrame = CFrame.new(Position) * CFrame.new(0, 3, 0) * CFrame.fromEulerAnglesXYZ(0, math.random(-180, 180), 0);
                        Flipbook.animate(v235.Decal, false, math.random(40, 90) * u138, 1, false, false);
                        local v236 = math.random(5, 10) * 0.1 * u138;
                        local v237;

                        if u136 then
                            v237 = math.random(13, 17) * (u137 * 1.1) * u136.Value;
                        else
                            v237 = math.random(13, 17) * (u137 * 1.1);
                        end;

                        local TweenInfo_new_ret = TweenInfo.new(v236, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                        TweenService:Create(v235.Mesh, TweenInfo_new_ret, {
                            Scale = Vector3.new(v237, v237 / 1.3, v237)
                        }):Play();
                        TweenService:Create(v235, TweenInfo.new(v236 * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = v235.CFrame * CFrame.fromEulerAnglesXYZ(0, math.random(1000, 2500), 0)
                        }):Play();
                        local _ = i;
                    end;
                end);
                local u238 = "Sphere";
                local u239 = 5;
                local u240 = nil;
                task.spawn(function() -- Line: 520
                    -- upvalues: u138 (ref), u238 (copy), u239 (copy), u240 (copy), u139 (ref), u140 (ref), Position (ref), Flipbook (ref), u136 (ref), u137 (ref), TweenService (ref)
                    if u138 < 1 then
                        return;
                    end;

                    local v241 = script:FindFirstChild(u238);

                    if not v241 then
                        return;
                    end;

                    TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

                    for i = 1, u239 do
                        if u240 then
                            task.wait(u240 * u138);
                        end;

                        local v242 = u139:give(v241:Clone());
                        v242.Parent = u140;
                        v242.CFrame = CFrame.new(Position) * CFrame.new(0, 3, 0) * CFrame.fromEulerAnglesXYZ(0, math.random(-180, 180), 0);
                        Flipbook.animate(v242.Decal, false, math.random(40, 90) * u138, 1, false, false);
                        local v243 = math.random(5, 10) * 0.1 * u138;
                        local v244;

                        if u136 then
                            v244 = math.random(13, 17) * (u137 * 1.1) * u136.Value;
                        else
                            v244 = math.random(13, 17) * (u137 * 1.1);
                        end;

                        local TweenInfo_new_ret = TweenInfo.new(v243, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                        TweenService:Create(v242.Mesh, TweenInfo_new_ret, {
                            Scale = Vector3.new(v244, v244 / 1.3, v244)
                        }):Play();
                        TweenService:Create(v242, TweenInfo.new(v243 * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = v242.CFrame * CFrame.fromEulerAnglesXYZ(0, math.random(1000, 2500), 0)
                        }):Play();
                        local _ = i;
                    end;
                end);
            end;
        end);
        task.wait(10 * u138);
        u139:doCleaning();
    end);

    return u140;
end;

setmetatable(v131, {
    __index = function(p245, p246) -- Line: 842, Name: __index
        error(("%q is not a valid member of %q"):format(tostring(p246), script.Name), 2);
    end
});

return v131;