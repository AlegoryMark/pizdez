-- ModuleScript: BezierChargeEffect
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/BezierChargeEffect

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local v1 = {};
local CFrame_new = CFrame.new;
local CFrame_lookAt = CFrame.lookAt;
local Vector3_new = Vector3.new;
local math_random = math.random;
local math_abs = math.abs;
local task_spawn = task.spawn;
local task_wait = task.wait;
local _ = task.delay;
local u2 = {};
local u3 = {};
local u4 = nil;
local Debris = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Debris"));

local function warpTime(p5) -- Line: 21
    return p5 * p5 * (3 - 2 * p5);
end;

local function cubicBezier(p6, p7, p8, p9, p10) -- Line: 25
    local v11 = 1 - p10;

    return v11 * v11 * v11 * p6 + 3 * (v11 * v11) * p10 * p7 + 3 * v11 * (p10 * p10) * p8 + p10 * p10 * p10 * p9;
end;

local function lookAt(p12, p13) -- Line: 30
    if (p13 - p12).Magnitude < 0.001 then
        return CFrame.new(p12);
    end;

    return CFrame.lookAt(p12, p13);
end;

local function EnsureMasterLoop() -- Line: 38
    -- upvalues: u4 (ref), RunService (copy), u2 (copy), u3 (copy), Debris (copy)
    if not u4 then
        u4 = RunService.PreRender:Connect(function(p14) -- Line: 40
            -- upvalues: u2 (ref), u3 (ref), Debris (ref), u4 (ref)
            for i = #u2, 1, -1 do
                local v15 = u2[i];
                local v16;

                if v15.Tween.PlaybackState == Enum.PlaybackState.Playing and v15.Part.Parent then
                    v15.Part.CFrame = v15.GetCFrame(v15.TweenValue.Value);
                    v16 = i;
                else
                    table.remove(u2, i);
                    v16 = i;
                end;
            end;

            for i = #u3, 1, -1 do
                local v17 = u3[i];
                local v18;

                if v17._alive then
                    v17.t = v17.t + p14 / v17.d;
                    local math_clamp_ret = math.clamp(v17.t, 0, 1);
                    local v19 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                    local v20 = 1 - v19;
                    local v21 = v20 * v20 * v20 * v17.s + 3 * (v20 * v20) * v19 * v17.p1 + 3 * v20 * (v19 * v19) * v17.p2 + v19 * v19 * v19 * v17.e;
                    local v22 = math.sin(v17.p + v19 * v17.f * 3.141592653589793 * 2) * v17.a;
                    local v23 = math.cos(v17.p * 0.77 + v19 * v17.f * 1.618 * 3.141592653589793 * 2) * (v17.a * 0.6);
                    local v24 = v21 + v17.r * v22 + v17.u * v23;
                    local i2 = v17.i;
                    local l = v17.l;
                    local v25;

                    if (v24 - l).Magnitude < 0.001 then
                        v25 = CFrame.new(l);
                    else
                        v25 = CFrame.lookAt(l, v24);
                    end;

                    i2.CFrame = v25;
                    v17.i.Position = v24;
                    v17.l = v24;

                    if v19 >= 1 then
                        v17._alive = nil;
                        Debris.AddItem(v17.i, v17.li);
                        v18 = i;
                    else
                        v18 = i;
                    end;
                else
                    table.remove(u3, i);
                    v18 = i;
                end;
            end;

            if #u2 == 0 and (#u3 == 0 and u4) then
                u4:Disconnect();
                u4 = nil;
            end;
        end);
    end;
end;

local function getBezierCFrame(p26: number, p27, p28, p29, p30) -- Line: 81
    -- upvalues: CFrame_lookAt (copy)
    local v31 = 1 - p26;
    local v32 = v31 * v31;
    local v33 = p26 * p26;
    local v34 = p27.Position * (v32 * v31) + p28.Position * (v32 * 3 * p26) + p29.Position * (v31 * 3 * v33) + p30.Position * (v33 * p26);
    local v35 = (p28.Position - p27.Position) * (v32 * 3) + (p29.Position - p28.Position) * (v31 * 6 * p26) + (p30.Position - p29.Position) * (v33 * 3);

    if v35.Magnitude < 0.001 then
        if p26 < 0.5 then
            v35 = (p28.Position - p27.Position).Unit;
        else
            v35 = (p30.Position - p29.Position).Unit;
        end;

        if v35.Magnitude < 0.001 then
            local v36 = p30.Position - p27.Position;
            v35 = v36.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v36;
        end;
    end;

    return CFrame_lookAt(v34, v34 + v35);
end;

local Thrown = workspace:WaitForChild("Thrown");

function v1.Create(u37, p38: table) -- Line: 117
    -- upvalues: math_abs (copy), Thrown (copy), task_spawn (copy), task_wait (copy), math_random (copy), Vector3_new (copy), CFrame_new (copy), TweenService (copy), u2 (copy), getBezierCFrame (copy), Debris (copy), u4 (ref), RunService (copy), u3 (copy)
    local v39 = p38 or {};
    local u40 = typeof(u37) == "CFrame" and 1 or (typeof(u37) == "Instance" and (u37.Parent and u37:IsA("BasePart")) and 2 or (typeof(u37) == "Instance" and (u37.Parent and u37:IsA("Attachment")) and 3 or nil));

    if not u40 then
        warn("BezierChargeEffect.Create: \'targetCFrame\' must be a CFrame or Instance.");

        return;
    end;

    local v41 = v39.Count or 30;
    local u42 = v39.SpawnRadius or 20;
    local u43 = v39.MinDuration or 0.8;
    local u44 = v39.MaxDuration or 1.5;
    local u45 = v39.Lifetime or 2;
    local ParticleTemplate = v39.ParticleTemplate;
    local u46 = v39.ControlPointHeight or 15;
    local u47 = math_abs(v39.RandomControlOffset or 8);
    local u48 = Thrown;
    local u49 = v39.EasingStyle or Enum.EasingStyle.Quart;
    local u50 = v39.EasingDirection or Enum.EasingDirection.Out;
    local u51 = v39.SpawnDelay or 0.05;
    local ColorSequence = v39.ColorSequence;
    local TransparencySequence = v39.TransparencySequence;
    local u52 = v39.SwirlStrength or 0;

    if not (ParticleTemplate and ParticleTemplate:IsA("BasePart")) then
        warn("BezierChargeEffect.Create: ParticleTemplate is required and must be a BasePart.");

        return;
    end;

    if v41 <= 1 then
        if u51 > 0 then
            task_wait(u51);
        end;

        local u53 = ParticleTemplate:Clone();
        u53.Parent = u48;
        local v54 = Vector3_new(math_random() * 2 - 1, math_random() * 2 - 1, math_random() * 2 - 1).Unit * math_random(0, u42);
        local u55 = CFrame_new(((u40 == 1 or u40 == 2) and u37.Position or u37.WorldPosition) + v54);
        u53.CFrame = u55;
        local v56 = math_random(u43 * 100, u44 * 100) / 100;
        local u57 = u40 == 1 and u37 or u40 == 2 and u37.CFrame;

        if not u57 then
            if u40 == 3 then
                u57 = u37.WorldCFrame;
            else
                u57 = false;
            end;
        end;

        local u58 = u55:Lerp(u57, 0.5);
        local u59 = Vector3_new(math_random() * 2 - 1, math_random() * 2 - 1, math_random() * 2 - 1).Unit * (math_random() * u47);
        local u60 = Vector3_new(math_random() * 2 - 1, math_random() * 2 - 1, math_random() * 2 - 1).Unit * (math_random() * u47);
        local Unit = (u57.Position - u55.Position).Unit;
        local v61 = Unit:Cross(Vector3.new(0, 1, 0));

        if v61.Magnitude < 0.001 then
            v61 = Unit:Cross(Vector3.new(0, 0, -1));
        end;

        local Unit2 = v61.Unit;
        local u62 = Unit2 * (math_random() * 2 - 1) * u52;
        local u63 = Unit2 * (math_random() * 2 - 1) * u52;
        local u64 = CFrame_new(u55.Position:Lerp(u58.Position, 0.3) + Vector3_new(0, u46, 0) + u59 + u62);
        local u65 = CFrame_new(u58.Position:Lerp(u57.Position, 0.7) + Vector3_new(0, u46, 0) + u60 + u63);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 0;
        local v66 = TweenService:Create(NumberValue, TweenInfo.new(v56, u49, u50), {
            Value = 1
        });
        table.insert(u2, {
            Part = u53,
            Tween = v66,
            TweenValue = NumberValue,

            GetCFrame = function(p67: number) -- Line: 318, Name: GetCFrame
                -- upvalues: u40 (copy), u37 (copy), u53 (copy), u57 (ref), u64 (ref), CFrame_new (ref), u55 (copy), u58 (copy), u46 (copy), Vector3_new (ref), u59 (copy), u62 (copy), u60 (copy), u63 (copy), getBezierCFrame (ref), u65 (copy)
                if u40 == 2 or u40 == 3 then
                    if u37 == nil or (u37.Parent == nil or u53:GetAttribute("TargetRemoved")) then
                        return u53.CFrame;
                    end;

                    local v68 = u40 == 2 and u37.CFrame;

                    if not v68 then
                        if u40 == 3 then
                            v68 = u37.WorldCFrame;
                        else
                            v68 = false;
                        end;
                    end;

                    u57 = v68;
                    u64 = CFrame_new(u55.Position:Lerp(u58.Position, 0.3) + Vector3_new(0, u46, 0) + u59 + u62);
                    CFrame_new(u58.Position:Lerp(u57.Position, 0.7) + Vector3_new(0, u46, 0) + u60 + u63);
                end;

                return getBezierCFrame(p67, u55, u64, u65, u57);
            end
        });
        local v69 = ColorSequence and u53:FindFirstChildOfClass("Trail");

        if v69 then
            v69.Color = ColorSequence;
        end;

        local v70 = TransparencySequence and u53:FindFirstChildOfClass("Trail");

        if v70 then
            v70.Transparency = TransparencySequence;
        end;

        v66:Play();
        Debris.AddItem(u53, u45);

        if not u4 then
            u4 = RunService.PreRender:Connect(function(p71) -- Line: 40
                -- upvalues: u2 (ref), u3 (ref), Debris (ref), u4 (ref)
                for i = #u2, 1, -1 do
                    local v72 = u2[i];
                    local v73;

                    if v72.Tween.PlaybackState == Enum.PlaybackState.Playing and v72.Part.Parent then
                        v72.Part.CFrame = v72.GetCFrame(v72.TweenValue.Value);
                        v73 = i;
                    else
                        table.remove(u2, i);
                        v73 = i;
                    end;
                end;

                for i = #u3, 1, -1 do
                    local v74 = u3[i];
                    local v75;

                    if v74._alive then
                        v74.t = v74.t + p71 / v74.d;
                        local math_clamp_ret = math.clamp(v74.t, 0, 1);
                        local v76 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                        local v77 = 1 - v76;
                        local v78 = v77 * v77 * v77 * v74.s + 3 * (v77 * v77) * v76 * v74.p1 + 3 * v77 * (v76 * v76) * v74.p2 + v76 * v76 * v76 * v74.e;
                        local v79 = math.sin(v74.p + v76 * v74.f * 3.141592653589793 * 2) * v74.a;
                        local v80 = math.cos(v74.p * 0.77 + v76 * v74.f * 1.618 * 3.141592653589793 * 2) * (v74.a * 0.6);
                        local v81 = v78 + v74.r * v79 + v74.u * v80;
                        local i2 = v74.i;
                        local l = v74.l;
                        local v82;

                        if (v81 - l).Magnitude < 0.001 then
                            v82 = CFrame.new(l);
                        else
                            v82 = CFrame.lookAt(l, v81);
                        end;

                        i2.CFrame = v82;
                        v74.i.Position = v81;
                        v74.l = v81;

                        if v76 >= 1 then
                            v74._alive = nil;
                            Debris.AddItem(v74.i, v74.li);
                            v75 = i;
                        else
                            v75 = i;
                        end;
                    else
                        table.remove(u3, i);
                        v75 = i;
                    end;
                end;

                if #u2 == 0 and (#u3 == 0 and u4) then
                    u4:Disconnect();
                    u4 = nil;
                end;
            end);
        end;

        return u53;
    end;

    for i = 1, v41 do
        task_spawn(function() -- Line: 166
            -- upvalues: u51 (copy), task_wait (ref), i (copy), ParticleTemplate (copy), u48 (copy), math_random (ref), Vector3_new (ref), u42 (copy), CFrame_new (ref), u40 (copy), u37 (copy), u43 (copy), u44 (copy), u47 (copy), u52 (copy), u46 (copy), TweenService (ref), u49 (copy), u50 (copy), u2 (ref), getBezierCFrame (ref), ColorSequence (copy), TransparencySequence (copy), Debris (ref), u45 (copy), u4 (ref), RunService (ref), u3 (ref)
            if u51 > 0 then
                task_wait(i * u51);
            end;

            local u83 = ParticleTemplate:Clone();
            u83.Parent = u48;
            local v84 = Vector3_new(math_random() * 2 - 1, math_random() * 2 - 1, math_random() * 2 - 1).Unit * math_random(0, u42);
            local u85 = CFrame_new(((u40 == 1 or u40 == 2) and u37.Position or u37.WorldPosition) + v84);
            u83.CFrame = u85;
            local v86 = math_random(u43 * 100, u44 * 100) / 100;
            local u87 = u40 == 1 and u37 or u40 == 2 and u37.CFrame;

            if not u87 then
                if u40 == 3 then
                    u87 = u37.WorldCFrame;
                else
                    u87 = false;
                end;
            end;

            local u88 = u85:Lerp(u87, 0.5);
            local u89 = Vector3_new(math_random() * 2 - 1, math_random() * 2 - 1, math_random() * 2 - 1).Unit * (math_random() * u47);
            local u90 = Vector3_new(math_random() * 2 - 1, math_random() * 2 - 1, math_random() * 2 - 1).Unit * (math_random() * u47);
            local Unit = (u87.Position - u85.Position).Unit;
            local v91 = Unit:Cross(Vector3.new(0, 1, 0));

            if v91.Magnitude < 0.001 then
                v91 = Unit:Cross(Vector3.new(0, 0, -1));
            end;

            local Unit2 = v91.Unit;
            local u92 = Unit2 * (math_random() * 2 - 1) * u52;
            local u93 = Unit2 * (math_random() * 2 - 1) * u52;
            local u94 = CFrame_new(u85.Position:Lerp(u88.Position, 0.3) + Vector3_new(0, u46, 0) + u89 + u92);
            local u95 = CFrame_new(u88.Position:Lerp(u87.Position, 0.7) + Vector3_new(0, u46, 0) + u90 + u93);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 0;
            local v96 = TweenService:Create(NumberValue, TweenInfo.new(v86, u49, u50), {
                Value = 1
            });
            table.insert(u2, {
                Part = u83,
                Tween = v96,
                TweenValue = NumberValue,

                GetCFrame = function(p97: number) -- Line: 227, Name: GetCFrame
                    -- upvalues: u40 (ref), u37 (ref), u83 (copy), u87 (ref), u94 (ref), CFrame_new (ref), u85 (copy), u88 (copy), u46 (ref), Vector3_new (ref), u89 (copy), u92 (copy), u90 (copy), u93 (copy), getBezierCFrame (ref), u95 (copy)
                    if u40 == 2 or u40 == 3 then
                        if u37 == nil or (u37.Parent == nil or u83:GetAttribute("TargetRemoved")) then
                            return u83.CFrame;
                        end;

                        local v98 = u40 == 2 and u37.CFrame;

                        if not v98 then
                            if u40 == 3 then
                                v98 = u37.WorldCFrame;
                            else
                                v98 = false;
                            end;
                        end;

                        u87 = v98;
                        u94 = CFrame_new(u85.Position:Lerp(u88.Position, 0.3) + Vector3_new(0, u46, 0) + u89 + u92);
                        CFrame_new(u88.Position:Lerp(u87.Position, 0.7) + Vector3_new(0, u46, 0) + u90 + u93);
                    end;

                    return getBezierCFrame(p97, u85, u94, u95, u87);
                end
            });
            local v99 = ColorSequence and u83:FindFirstChildOfClass("Trail");

            if v99 then
                v99.Color = ColorSequence;
            end;

            local v100 = TransparencySequence and u83:FindFirstChildOfClass("Trail");

            if v100 then
                v100.Transparency = TransparencySequence;
            end;

            v96:Play();
            Debris.AddItem(u83, u45);

            if not u4 then
                u4 = RunService.PreRender:Connect(function(p101) -- Line: 40
                    -- upvalues: u2 (ref), u3 (ref), Debris (ref), u4 (ref)
                    for i2 = #u2, 1, -1 do
                        local v102 = u2[i2];
                        local v103;

                        if v102.Tween.PlaybackState == Enum.PlaybackState.Playing and v102.Part.Parent then
                            v102.Part.CFrame = v102.GetCFrame(v102.TweenValue.Value);
                            v103 = i2;
                        else
                            table.remove(u2, i2);
                            v103 = i2;
                        end;
                    end;

                    for i2 = #u3, 1, -1 do
                        local v104 = u3[i2];
                        local v105;

                        if v104._alive then
                            v104.t = v104.t + p101 / v104.d;
                            local math_clamp_ret = math.clamp(v104.t, 0, 1);
                            local v106 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                            local v107 = 1 - v106;
                            local v108 = v107 * v107 * v107 * v104.s + 3 * (v107 * v107) * v106 * v104.p1 + 3 * v107 * (v106 * v106) * v104.p2 + v106 * v106 * v106 * v104.e;
                            local v109 = math.sin(v104.p + v106 * v104.f * 3.141592653589793 * 2) * v104.a;
                            local v110 = math.cos(v104.p * 0.77 + v106 * v104.f * 1.618 * 3.141592653589793 * 2) * (v104.a * 0.6);
                            local v111 = v108 + v104.r * v109 + v104.u * v110;
                            local i3 = v104.i;
                            local l = v104.l;
                            local v112;

                            if (v111 - l).Magnitude < 0.001 then
                                v112 = CFrame.new(l);
                            else
                                v112 = CFrame.lookAt(l, v111);
                            end;

                            i3.CFrame = v112;
                            v104.i.Position = v111;
                            v104.l = v111;

                            if v106 >= 1 then
                                v104._alive = nil;
                                Debris.AddItem(v104.i, v104.li);
                                v105 = i2;
                            else
                                v105 = i2;
                            end;
                        else
                            table.remove(u3, i2);
                            v105 = i2;
                        end;
                    end;

                    if #u2 == 0 and (#u3 == 0 and u4) then
                        u4:Disconnect();
                        u4 = nil;
                    end;
                end);
            end;
        end);
        local _ = i;
    end;
end;

local function parseDirection(p113, p114) -- Line: 351
    -- upvalues: math_random (copy), Vector3_new (copy)
    local v115 = typeof(p114);

    if v115 == "Vector3" then
        return p114.Unit;
    end;

    if v115 == "string" then
        local string_lower_ret = string.lower(p114);

        if string_lower_ret == "front" or string_lower_ret == "forward" then
            return p113.LookVector;
        end;

        if string_lower_ret == "back" or string_lower_ret == "backward" then
            return -p113.LookVector;
        end;

        if string_lower_ret == "right" then
            return p113.RightVector;
        end;

        if string_lower_ret == "left" then
            return -p113.RightVector;
        end;

        if string_lower_ret == "up" then
            return p113.UpVector;
        end;

        if string_lower_ret == "down" then
            return -p113.UpVector;
        end;

        if string_lower_ret == "random" then
            local v116 = Vector3_new(math_random() - 0.5, math_random() - 0.5, math_random() - 0.5);

            return (v116.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v116).Unit;
        end;
    end;

    error("BezierLightning: \'direction\' must be Vector3 or one of: front, back, left, right, up, down, random");
end;

local function resolveRangeDegrees(p117) -- Line: 371
    if typeof(p117) ~= "table" or #p117 < 2 then
        return p117 or 0;
    end;

    local v118 = p117[1];
    local v119 = p117[2];

    if v119 >= v118 then
        local v120 = v119;
        v119 = v118;
        v118 = v120;
    end;

    return v119 + (v118 - v119) * math.random();
end;

local function randomSpread(p121, p122) -- Line: 380
    local v123;

    if typeof(p122) == "table" and #p122 >= 2 then
        local v124 = p122[1];
        local v125 = p122[2];

        if v125 >= v124 then
            local v126 = v125;
            v125 = v124;
            v124 = v126;
        end;

        v123 = v125 + (v124 - v125) * math.random();
    else
        v123 = p122 or 0;
    end;

    if v123 <= 0 then
        return p121.Unit;
    end;

    local math_random_ret = math.random();
    local math_random_ret2 = math.random();
    local Unit = vector.create(math_random_ret, math_random_ret2, math.random()).Unit;
    local v127 = (math.random() - 0.5) * 2 * v123;
    local math_rad_ret = math.rad(v127);

    return CFrame.fromAxisAngle(Unit, math_rad_ret):VectorToWorldSpace(p121).Unit;
end;

local function perpendicular(p128) -- Line: 389
    local Unit = p128.Unit;
    local Unit2 = Unit:Cross(math.abs(Unit.Y) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)).Unit;

    return Unit2, Unit2:Cross(Unit).Unit;
end;

local function makeBoltInstance(p129, p130, p131) -- Line: 397
    local v132 = p129:Clone();
    v132.Parent = p130;
    local v133 = v132:IsA("BasePart") and v132 and v132 or v132:FindFirstChildWhichIsA("BasePart", true);

    if not v133 then
        v132:Destroy();
        error("BezierLightning: template must be a Part or contain a Part (with your Trail)");
    end;

    v133.Anchored = true;
    v133.CanCollide = p131 and true or false;
    v133.CanQuery = false;
    v133.CanTouch = false;

    return v132, v133;
end;

function v1.Lightning(p134) -- Line: 412
    -- upvalues: parseDirection (copy), Thrown (copy), randomSpread (copy), math_random (copy), makeBoltInstance (copy), u3 (copy), u4 (ref), RunService (copy), u2 (copy), Debris (copy)
    local v135;

    if p134 then
        v135 = typeof(p134) == "table";
    else
        v135 = p134;
    end;

    assert(v135, "params table required");
    local v136 = typeof(p134.originCFrame) == "CFrame";
    assert(v136, "originCFrame (CFrame) is required");
    assert(p134.direction ~= nil, "direction is required (Vector3 or keyword)");
    local originCFrame = p134.originCFrame;
    local v137 = parseDirection(originCFrame, p134.direction);
    local v138 = p134.range or 60;
    local v139 = p134.count or 6;
    local v140 = p134.spreadAngle or 6;
    local v141 = p134.speedMin or 100;
    local v142 = p134.speedMax or 140;
    local v143 = p134.amplitude or 2.5;
    local v144 = p134.frequency or 24;
    local v145 = p134.lifetime or 0.25;
    local template = p134.template;
    local v146 = p134.parent or Thrown;
    local v147 = p134.collide or false;
    assert(template, "BezierLightning: No template found. Pass params.template or create ReplicatedStorage.Assets.Skills.PunchOverdrive.BezierTrail");
    local v148 = {};

    for i = 1, v139 do
        local v149 = {
            _alive = true
        };
        local v150 = randomSpread(v137, v140);
        local Position = originCFrame.Position;
        local Unit = v150.Unit;
        local Unit2 = Unit:Cross(math.abs(Unit.Y) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)).Unit;
        local Unit3 = Unit2:Cross(Unit).Unit;
        local v151 = v138 * (0.1 + math_random() * 0.2);
        local v152 = v138 * (0.15 + math_random() * 0.25);
        local v153 = v138 * (0.5 + math_random() * 0.35);
        local v154 = Unit2 * (v151 * (math_random() - 0.5) * 2) + Unit3 * (v151 * (math_random() - 0.5) * 1.2);
        local v155 = Unit2 * (v151 * (math_random() - 0.5) * 1.2) + Unit3 * (v151 * (math_random() - 0.5) * 2);
        local v156, v157 = makeBoltInstance(template, v146, v147);
        v157.CFrame = CFrame.new(Position);
        local v158 = v138 / (v141 + math_random() * (v142 - v141)) * (0.85 + math_random() * 0.3);
        local math_max_ret = math.max(0.05, v158);
        local v159 = math_random() * 3.141592653589793 * 2;
        local v160 = v144 * (0.85 + math_random() * 0.3);
        local v161 = v143 * (0.85 + math_random() * 0.3);
        v149.t = 0;
        v149.p = v159;
        v149.l = Position;
        v149.f = v160;
        v149.a = v161;
        v149.d = math_max_ret;
        v149.s = Position;
        v149.p1 = Position + v150 * v152 + v154;
        v149.p2 = Position + v150 * v153 + v155;
        v149.e = Position + v150 * v138;
        v149.r = Unit2;
        v149.u = Unit3;
        v149.li = v145;
        v149.i = v156;
        table.insert(u3, v149);
        table.insert(v148, v149);
        local v162;

        if u4 then
            v162 = i;
        else
            u4 = RunService.PreRender:Connect(function(p163) -- Line: 40
                -- upvalues: u2 (ref), u3 (ref), Debris (ref), u4 (ref)
                for i2 = #u2, 1, -1 do
                    local v164 = u2[i2];
                    local v165;

                    if v164.Tween.PlaybackState == Enum.PlaybackState.Playing and v164.Part.Parent then
                        v164.Part.CFrame = v164.GetCFrame(v164.TweenValue.Value);
                        v165 = i2;
                    else
                        table.remove(u2, i2);
                        v165 = i2;
                    end;
                end;

                for i2 = #u3, 1, -1 do
                    local v166 = u3[i2];
                    local v167;

                    if v166._alive then
                        v166.t = v166.t + p163 / v166.d;
                        local math_clamp_ret = math.clamp(v166.t, 0, 1);
                        local v168 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                        local v169 = 1 - v168;
                        local v170 = v169 * v169 * v169 * v166.s + 3 * (v169 * v169) * v168 * v166.p1 + 3 * v169 * (v168 * v168) * v166.p2 + v168 * v168 * v168 * v166.e;
                        local v171 = math.sin(v166.p + v168 * v166.f * 3.141592653589793 * 2) * v166.a;
                        local v172 = math.cos(v166.p * 0.77 + v168 * v166.f * 1.618 * 3.141592653589793 * 2) * (v166.a * 0.6);
                        local v173 = v170 + v166.r * v171 + v166.u * v172;
                        local i3 = v166.i;
                        local l = v166.l;
                        local v174;

                        if (v173 - l).Magnitude < 0.001 then
                            v174 = CFrame.new(l);
                        else
                            v174 = CFrame.lookAt(l, v173);
                        end;

                        i3.CFrame = v174;
                        v166.i.Position = v173;
                        v166.l = v173;

                        if v168 >= 1 then
                            v166._alive = nil;
                            Debris.AddItem(v166.i, v166.li);
                            v167 = i2;
                        else
                            v167 = i2;
                        end;
                    else
                        table.remove(u3, i2);
                        v167 = i2;
                    end;
                end;

                if #u2 == 0 and (#u3 == 0 and u4) then
                    u4:Disconnect();
                    u4 = nil;
                end;
            end);
            v162 = i;
        end;
    end;

    return v148;
end;

return v1;