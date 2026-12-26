-- ModuleScript: Emit
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Meshes/Emit

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Debris = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Debris"));
local Shared = require(script.Parent.Parent:WaitForChild("Shared"));
local TimeUtils = Shared.TimeUtils;
local Thrown = workspace:WaitForChild("Thrown");
local Random = Shared.MathUtils.Random;
local MoveBatch = Shared.MoveBatch;
local u1 = {};

local function NumberOr(p2: number, p3: any) -- Line: 28
    if type(p3) ~= "number" then
        return p2;
    end;

    if p3 ~= p3 then
        return p2;
    end;

    if p3 == (1 / 0) or p3 == (-1 / 0) then
        return p2;
    end;

    return p3;
end;

local function NonNeg(p4) -- Line: 35
    local v5 = type(p4) ~= "number" and 0 or (p4 ~= p4 and 0 or ((p4 == (1 / 0) or p4 == (-1 / 0)) and 0 or p4));

    return v5 < 0 and 0 or v5;
end;

local function PositiveOr(p6: number, p7: any) -- Line: 41
    if type(p7) == "number" and p7 == p7 then
        if p7 == (1 / 0) or p7 == (-1 / 0) then
            p7 = p6;
        end;
    else
        p7 = p6;
    end;

    if p7 <= 0 then
        return p6;
    end;

    return p7;
end;

local function GenRange(p8) -- Line: 47
    -- upvalues: Random (copy)
    return typeof(p8) ~= "NumberRange" and 0 or Random:NextNumber(p8.Min, p8.Max);
end;

local function RollLifetime(p9) -- Line: 52
    -- upvalues: Random (copy)
    if typeof(p9) ~= "NumberRange" then
        local v10 = type(p9) ~= "number" and 0 or (p9 ~= p9 and 0 or ((p9 == (1 / 0) or p9 == (-1 / 0)) and 0 or p9));

        return v10 < 0 and 0 or v10;
    end;

    local v11 = typeof(p9) ~= "NumberRange" and 0 or Random:NextNumber(p9.Min, p9.Max);
    local v12 = type(v11) ~= "number" and 0 or (v11 ~= v11 and 0 or ((v11 == (1 / 0) or v11 == (-1 / 0)) and 0 or v11));

    return v12 < 0 and 0 or v12;
end;

local function ResolveEasing(p13, p14, p15, p16) -- Line: 59
    if typeof(p13) == "EnumItem" then
        p15 = p13;
    elseif type(p13) == "string" and Enum.EasingStyle[p13] then
        p15 = Enum.EasingStyle[p13];
    end;

    if typeof(p14) == "EnumItem" then
        return p15, p14;
    end;

    if type(p14) == "string" and Enum.EasingDirection[p14] then
        p16 = Enum.EasingDirection[p14];
    end;

    return p15, p16;
end;

local function GetMeshType(p17: userdata) -- Line: 75
    return p17:IsA("Part") and p17:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh";
end;

local function GetModelMeshType(p18: userdata) -- Line: 82
    local Attribute = p18:GetAttribute("Type");

    if typeof(Attribute) == "string" then
        return Attribute;
    end;

    local Start = p18:FindFirstChild("Start");

    return Start and Start:IsA("BasePart") and (Start:IsA("Part") and Start:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh") or "Mesh";
end;

local function RetrieveEndProperties(p19: userdata, p20: userdata) -- Line: 92
    local v21 = {};
    local v22 = (p20:IsA("Part") and p20:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh") == "SpecialMesh" and p20:FindFirstChildOfClass("SpecialMesh");

    if v22 then
        v21.Scale = v22.Scale;

        return v21;
    end;

    if p19.Size ~= p20.Size then
        v21.Size = p20.Size;
    end;

    if p19.Color ~= p20.Color then
        v21.Color = p20.Color;
    end;

    return v21;
end;

local function Resolve(p23) -- Line: 111
    -- upvalues: ResolveEasing (copy)
    local Settings = p23.Settings;
    local _Resolved = p23._Resolved;

    if _Resolved and _Resolved.Source == Settings then
        return _Resolved;
    end;

    local TimeScale = Settings.TimeScale;
    local v24 = type(TimeScale) ~= "number" and 1 or (TimeScale ~= TimeScale and 1 or ((TimeScale == (1 / 0) or TimeScale == (-1 / 0)) and 1 or TimeScale));
    local v25 = v24 <= 0 and 1 or v24;
    local StartTimeScale = Settings.StartTimeScale;

    if type(StartTimeScale) == "number" and StartTimeScale == StartTimeScale then
        if StartTimeScale == (1 / 0) or StartTimeScale == (-1 / 0) then
            StartTimeScale = v25;
        end;
    else
        StartTimeScale = v25;
    end;

    if StartTimeScale <= 0 then
        StartTimeScale = v25;
    end;

    local EndTimeScale = Settings.EndTimeScale;

    if type(EndTimeScale) == "number" and EndTimeScale == EndTimeScale then
        if EndTimeScale == (1 / 0) or EndTimeScale == (-1 / 0) then
            EndTimeScale = v25;
        end;
    else
        EndTimeScale = v25;
    end;

    if EndTimeScale <= 0 then
        EndTimeScale = v25;
    end;

    local v26 = StartTimeScale ~= EndTimeScale;
    local v27, v28 = ResolveEasing(Settings.EasingStyle, Settings.EasingDirection, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v29, v30 = ResolveEasing(Settings.TransparencyEasingStyle, Settings.TransparencyEasingDirection, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v31, v32 = ResolveEasing(Settings.TimeScaleEasingStyle, Settings.TimeScaleEasingDirection, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
    local EmitCount = Settings.EmitCount;
    local v33 = type(EmitCount) ~= "number" and 0 or (EmitCount ~= EmitCount and 0 or ((EmitCount == (1 / 0) or EmitCount == (-1 / 0)) and 0 or EmitCount));
    local math_round_ret = math.round(v33 < 0 and 0 or v33);
    local RotationSpeed = Settings.RotationSpeed;
    local v34 = type(RotationSpeed) ~= "number" and 0 or (RotationSpeed ~= RotationSpeed and 0 or ((RotationSpeed == (1 / 0) or RotationSpeed == (-1 / 0)) and 0 or RotationSpeed));
    local Offset = Settings.Offset;
    local v35 = nil;
    local v36 = nil;
    local v37;

    if typeof(Settings.Lifetime) == "NumberRange" then
        v37 = nil;
    else
        local Lifetime = Settings.Lifetime;
        local v38 = type(Lifetime) ~= "number" and 0 or (Lifetime ~= Lifetime and 0 or ((Lifetime == (1 / 0) or Lifetime == (-1 / 0)) and 0 or Lifetime));
        v37 = v38 < 0 and 0 or v38;

        if not v26 then
            v37 = v37 / StartTimeScale;

            if v37 > 0 then
                v35 = TweenInfo.new(v37, v27, v28);
                v36 = TweenInfo.new(v37, v29, v30);
            end;
        end;
    end;

    local v39 = {
        Source = Settings,
        TimeScale = v25,
        SpeedStart = StartTimeScale,
        SpeedEnd = EndTimeScale,
        Varying = v26,
        Es = v27,
        Ed = v28,
        TransEs = v29,
        TransEd = v30,
        SpeedStyle = v31,
        SpeedDir = v32,
        Count = math_round_ret <= 0 and 1 or math_round_ret
    };
    local EmitDelay = Settings.EmitDelay;
    local v40 = type(EmitDelay) ~= "number" and 0 or (EmitDelay ~= EmitDelay and 0 or ((EmitDelay == (1 / 0) or EmitDelay == (-1 / 0)) and 0 or EmitDelay));
    v39.Delay = v40 < 0 and 0 or v40;
    v39.FixedLife = v37;
    v39.MeshInfo = v35;
    v39.TransInfo = v36;
    local Transparency = Settings.Transparency;
    v39.Transparency = type(Transparency) ~= "number" and 1 or (Transparency ~= Transparency and 1 or ((Transparency == (1 / 0) or Transparency == (-1 / 0)) and 1 or Transparency));
    local StartTransparency = Settings.StartTransparency;
    v39.StartTransparency = type(StartTransparency) ~= "number" and 1 or (StartTransparency ~= StartTransparency and 1 or ((StartTransparency == (1 / 0) or StartTransparency == (-1 / 0)) and 1 or StartTransparency));
    local v41;

    if typeof(Settings.RotationX) == "NumberRange" then
        v41 = Settings.RotationX;
    else
        v41 = nil;
    end;

    v39.RotationX = v41;
    local v42;

    if typeof(Settings.RotationY) == "NumberRange" then
        v42 = Settings.RotationY;
    else
        v42 = nil;
    end;

    v39.RotationY = v42;
    local v43;

    if typeof(Settings.RotationZ) == "NumberRange" then
        v43 = Settings.RotationZ;
    else
        v43 = nil;
    end;

    v39.RotationZ = v43;
    v39.RotationSpeed = v34;
    v39.RotRad = math.rad(v34);
    local v44;

    if typeof(Offset) == "Vector3" and Offset ~= Vector3.new(0, 0, 0) then
        v44 = CFrame.new(Offset);
    else
        v44 = nil;
    end;

    v39.Offset = v44;
    local FlipbookRate = Settings.FlipbookRate;
    v39.FlipbookRate = type(FlipbookRate) ~= "number" and 0 or (FlipbookRate ~= FlipbookRate and 0 or ((FlipbookRate == (1 / 0) or FlipbookRate == (-1 / 0)) and 0 or FlipbookRate));
    v39.FlipbookLinear = Settings.FlipbookLinear == true;
    v39.SpawnOffset = Settings.SpawnOffset == true;
    v39.LockToPart = Settings.LockToPart == true;
    v39.FixedTravel = Settings.FixedTravel == true;
    v39.Move = Settings.Movement and true or false;
    p23._Resolved = v39;

    return v39;
end;

local u45 = {};
local u46 = {};
local u47 = {};
local u48 = {};
local u49 = {};
local u50 = {};
local u51 = 0;
local u52 = {};
local u53 = {};
local u54 = {};
local u55 = {};
local u56 = 0;
local u57 = {};
local u58 = {};
local u59 = {};
local u60 = {};
local u61 = {};
local u62 = {};
local u63 = {};
local u64 = 0;
local u65 = {};
local u66 = 0;
local u67 = {};

local function AcquireHighlightGroup(u68: userdata, p69: userdata) -- Line: 208
    -- upvalues: u67 (copy), Thrown (copy)
    local v70 = u67[u68];

    if v70 and v70.Group.Parent then
        v70.Live = v70.Live + 1;

        return v70.Group;
    end;

    local Model = Instance.new("Model");
    local u71 = p69:Clone();
    u71.Adornee = nil;
    u71.Parent = Model;
    Model.Parent = Thrown;
    local u72 = {
        Live = 1,
        Group = Model
    };
    u67[u68] = u72;
    Model.ChildRemoved:Connect(function(p73) -- Line: 221
        -- upvalues: u71 (copy), u72 (copy), u67 (ref), u68 (copy), Model (copy)
        if p73 == u71 then
            return;
        end;

        local v74 = u72;
        v74.Live = v74.Live - 1;

        if u72.Live <= 0 then
            if u67[u68] == u72 then
                u67[u68] = nil;
            end;

            Model:Destroy();
        end;
    end);

    return Model;
end;

local u75 = nil;

local function ERSwapPop(p76: number) -- Line: 236
    -- upvalues: u51 (ref), u45 (copy), u46 (copy), u47 (copy), u48 (copy), u49 (copy), u50 (copy)
    local v77 = u51;

    if p76 ~= v77 then
        u45[p76] = u45[v77];
        u46[p76] = u46[v77];
        u47[p76] = u47[v77];
        u48[p76] = u48[v77];
        u49[p76] = u49[v77];
        u50[p76] = u50[v77];
        u50[p76].Idx = p76;
    end;

    u45[v77] = nil;
    u49[v77] = nil;
    u50[v77] = nil;
    u51 = v77 - 1;
end;

local function RotSwapPop(p78: number) -- Line: 253
    -- upvalues: u56 (ref), u52 (copy), u53 (copy), u54 (copy), u55 (copy)
    local v79 = u56;

    if p78 ~= v79 then
        u52[p78] = u52[v79];
        u53[p78] = u53[v79];
        u54[p78] = u54[v79];
        u55[p78] = u55[v79];
    end;

    u52[v79] = nil;
    u55[v79] = nil;
    u56 = v79 - 1;
end;

local function FbSwapPop(p80: number) -- Line: 266
    -- upvalues: u64 (ref), u57 (copy), u58 (copy), u59 (copy), u60 (copy), u61 (copy), u62 (copy), u63 (copy)
    local v81 = u64;

    if p80 ~= v81 then
        u57[p80] = u57[v81];
        u58[p80] = u58[v81];
        u59[p80] = u59[v81];
        u60[p80] = u60[v81];
        u61[p80] = u61[v81];
        u62[p80] = u62[v81];
        u63[p80] = u63[v81];
    end;

    u57[v81] = nil;
    u58[v81] = nil;
    u64 = v81 - 1;
end;

local function VtSwapPop(p82: number) -- Line: 282
    -- upvalues: u66 (ref), u65 (copy)
    local v83 = u66;

    if p82 ~= v83 then
        u65[p82] = u65[v83];
    end;

    u65[v83] = nil;
    u66 = v83 - 1;
end;

local function VtApply(p84: table, p85: number) -- Line: 291
    -- upvalues: TweenService (copy), MoveBatch (copy)
    local Value = TweenService:GetValue(p85, p84.MeshStyle, p84.MeshDir);
    local Value2 = TweenService:GetValue(p85, p84.TransStyle, p84.TransDir);
    local v86;

    if p84.RotRad == 0 then
        v86 = nil;
    else
        v86 = CFrame.Angles(0, p84.RotRad * p84.Tau, 0);
    end;

    local Weld = p84.Weld;

    if Weld then
        local C0Start = p84.C0Start;

        if p84.Move then
            C0Start = C0Start:Lerp(p84.C0Goal, Value);
        end;

        if v86 then
            C0Start = C0Start * v86;
        end;

        Weld.C0 = C0Start;
    elseif p84.Move or v86 then
        local StartCF = p84.StartCF;

        if p84.Move then
            StartCF = StartCF:Lerp(p84.CFGoal, Value);
        end;

        if v86 then
            StartCF = StartCF * v86;
        end;

        MoveBatch.Push(p84.Clone, StartCF);
    end;

    if p84.MeshObj then
        p84.MeshObj.Scale = p84.ScaleStart:Lerp(p84.ScaleEnd, Value);
    end;

    if p84.SizeEnd then
        p84.Clone.Size = p84.SizeStart:Lerp(p84.SizeEnd, Value);
    end;

    if p84.ColorEnd then
        p84.Clone.Color = p84.ColorStart:Lerp(p84.ColorEnd, Value);
    end;

    local Decal = p84.Decal;

    if Decal then
        Decal.Transparency = p84.DecalTransStart + (p84.DecalTransEnd - p84.DecalTransStart) * Value2;

        if p84.DecalColorEnd then
            Decal.Color3 = p84.DecalColorStart:Lerp(p84.DecalColorEnd, Value2);
        end;
    elseif p84.PartTransEnd ~= nil then
        p84.Clone.Transparency = p84.PartTransStart + (p84.PartTransEnd - p84.PartTransStart) * Value2;
    end;

    local Frames = p84.Frames;

    if Frames then
        local v87;

        if p84.FbRate > 0 then
            v87 = math.floor(p84.Tau * p84.FbRate) + 1;
        else
            if p84.FbLinear then
                Value = p85;
            end;

            v87 = math.round(1 + (#Frames - 1) * Value);
        end;

        p84.FbDecal.Texture = Frames[math.clamp(v87, 1, #Frames)];
    end;
end;

local function EnsureMasterLoop() -- Line: 340
    -- upvalues: u75 (ref), TimeUtils (copy), u51 (ref), u48 (copy), u46 (copy), u45 (copy), u49 (copy), u47 (copy), u50 (copy), u56 (ref), u52 (copy), u53 (copy), u54 (copy), u55 (copy), MoveBatch (copy), u64 (ref), u57 (copy), u58 (copy), u59 (copy), u60 (copy), u61 (copy), u62 (copy), u63 (copy), TweenService (copy), u66 (ref), u65 (copy), VtApply (copy)
    if u75 and u75:IsAlive() then
        return;
    end;

    u75 = TimeUtils.ScheduleHot(function(p88) -- Line: 342
        -- upvalues: u51 (ref), u48 (ref), u46 (ref), u45 (ref), u49 (ref), u47 (ref), u50 (ref), u56 (ref), u52 (ref), u53 (ref), u54 (ref), u55 (ref), MoveBatch (ref), u64 (ref), u57 (ref), u58 (ref), u59 (ref), u60 (ref), u61 (ref), u62 (ref), u63 (ref), TweenService (ref), u66 (ref), u65 (ref), VtApply (ref), u75 (ref)
        for i = u51, 1, -1 do
            local v89 = u48[i] + p88;
            u48[i] = v89;

            if u46[i] <= v89 then
                u48[i] = 0;
                local v90 = u45[i];
                local success, result = pcall(v90.Emit, v90, u49[i], true);

                if not success then
                    warn((`[Vermillion.Meshes] Emit error: {tostring(result)}`));
                end;
            end;

            local v91 = u47[i] - p88;
            u47[i] = v91;
            local v92;

            if v91 <= 0 then
                local _RateBoxes = u45[i]._RateBoxes;

                if _RateBoxes then
                    _RateBoxes[u50[i]] = nil;
                end;

                local v93 = u51;

                if i ~= v93 then
                    u45[i] = u45[v93];
                    u46[i] = u46[v93];
                    u47[i] = u47[v93];
                    u48[i] = u48[v93];
                    u49[i] = u49[v93];
                    u50[i] = u50[v93];
                    u50[i].Idx = i;
                end;

                u45[v93] = nil;
                u49[v93] = nil;
                u50[v93] = nil;
                u51 = v93 - 1;
                v92 = i;
            else
                v92 = i;
            end;
        end;

        for i = u56, 1, -1 do
            local v94 = u52[i];
            local v95;

            if v94.Parent == nil then
                local v96 = u56;

                if i ~= v96 then
                    u52[i] = u52[v96];
                    u53[i] = u53[v96];
                    u54[i] = u54[v96];
                    u55[i] = u55[v96];
                end;

                u52[v96] = nil;
                u55[v96] = nil;
                u56 = v96 - 1;
                v95 = i;
            else
                local v97 = u55[i];

                if v97 then
                    v97.C0 = v97.C0 * CFrame.Angles(0, u53[i] * p88, 0);
                else
                    MoveBatch.Push(v94, v94.CFrame * CFrame.Angles(0, u53[i] * p88, 0));
                end;

                local v98 = u54[i] - p88;
                u54[i] = v98;

                if v98 <= 0 then
                    local v99 = u56;

                    if i ~= v99 then
                        u52[i] = u52[v99];
                        u53[i] = u53[v99];
                        u54[i] = u54[v99];
                        u55[i] = u55[v99];
                    end;

                    u52[v99] = nil;
                    u55[v99] = nil;
                    u56 = v99 - 1;
                    v95 = i;
                else
                    v95 = i;
                end;
            end;
        end;

        for i = u64, 1, -1 do
            local v100 = u57[i];
            local v101;

            if v100.Parent == nil then
                local v102 = u64;

                if i ~= v102 then
                    u57[i] = u57[v102];
                    u58[i] = u58[v102];
                    u59[i] = u59[v102];
                    u60[i] = u60[v102];
                    u61[i] = u61[v102];
                    u62[i] = u62[v102];
                    u63[i] = u63[v102];
                end;

                u57[v102] = nil;
                u58[v102] = nil;
                u64 = v102 - 1;
                v101 = i;
            else
                local v103 = u58[i];
                local v104 = #v103;
                local v105 = u59[i] + p88;
                u59[i] = v105;
                local v106 = u60[i];
                local v107 = v106 <= 0 and 1 or math.min(v105 / v106, 1);
                local v108 = 1 + (v104 - 1) * TweenService:GetValue(v107, u61[i], u62[i]);
                local math_round_ret = math.round(v108);
                local math_clamp_ret = math.clamp(math_round_ret, 1, v104);

                if math_clamp_ret ~= u63[i] then
                    u63[i] = math_clamp_ret;
                    v100.Texture = v103[math_clamp_ret];
                end;

                if v104 <= math_clamp_ret then
                    local v109 = u64;

                    if i ~= v109 then
                        u57[i] = u57[v109];
                        u58[i] = u58[v109];
                        u59[i] = u59[v109];
                        u60[i] = u60[v109];
                        u61[i] = u61[v109];
                        u62[i] = u62[v109];
                        u63[i] = u63[v109];
                    end;

                    u57[v109] = nil;
                    u58[v109] = nil;
                    u64 = v109 - 1;
                    v101 = i;
                else
                    v101 = i;
                end;
            end;
        end;

        for i = u66, 1, -1 do
            local v110 = u65[i];
            local Clone = v110.Clone;
            local v111;

            if Clone.Parent == nil then
                local v112 = u66;

                if i ~= v112 then
                    u65[i] = u65[v112];
                end;

                u65[v112] = nil;
                u66 = v112 - 1;
                v111 = i;
            else
                local Value = TweenService:GetValue(v110.Tau / v110.Life, v110.SpeedStyle, v110.SpeedDir);
                local v113 = v110.SpeedStart + (v110.SpeedEnd - v110.SpeedStart) * Value;
                local v114 = v110.Tau + (v113 < 0.05 and 0.05 or v113) * p88;

                if v110.Life < v114 then
                    v114 = v110.Life;
                end;

                v110.Tau = v114;

                if v110.Life <= v114 then
                    Clone:Destroy();
                    local v115 = u66;

                    if i ~= v115 then
                        u65[i] = u65[v115];
                    end;

                    u65[v115] = nil;
                    u66 = v115 - 1;
                    v111 = i;
                else
                    VtApply(v110, v114 / v110.Life);
                    v111 = i;
                end;
            end;
        end;

        if u51 ~= 0 or (u56 ~= 0 or (u64 ~= 0 or u66 ~= 0)) then
            return nil;
        end;

        u75 = nil;

        return false;
    end);
end;

local u116 = {};
u116.__index = u116;
local u117 = {};

local function GetCachedEmitter(p118: userdata) -- Line: 440
    -- upvalues: u117 (copy), u1 (copy)
    local v119 = u117[p118];

    if v119 and not v119.Destroyed then
        return v119;
    end;

    local v120 = u1.new(p118);
    u117[p118] = v120;

    return v120;
end;

function u1.new(p121: userdata) -- Line: 450
    -- upvalues: RetrieveEndProperties (copy), u116 (copy)
    local Start = p121:WaitForChild("Start");
    local End = p121:WaitForChild("End");
    local v122 = nil;
    local v123 = p121:FindFirstChildOfClass("ModuleScript");
    local v124;

    if v123 then
        v124 = require(v123);

        if type(v124) ~= "table" then
            v124 = v122;
        end;
    else
        v124 = v122;
    end;

    local v125 = Start:FindFirstChildOfClass("Highlight");
    local v126;

    if v125 then
        v126 = Start:Clone();
        local v127 = v126:FindFirstChildOfClass("Highlight");

        if v127 then
            v127:Destroy();
        end;
    else
        v126 = nil;
    end;

    local v128 = {
        Destroyed = false,
        Model = p121
    };
    local Attribute = p121:GetAttribute("Type");

    if typeof(Attribute) ~= "string" then
        local Start2 = p121:FindFirstChild("Start");
        Attribute = Start2 and Start2:IsA("BasePart") and (Start2:IsA("Part") and Start2:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh") or "Mesh";
    end;

    v128.MeshType = Attribute;
    v128.EndProperties = RetrieveEndProperties(Start, End);
    v128.Settings = p121:GetAttributes();
    v128._Flipbook = v124;
    v128._Start = Start;
    v128._StartStripped = v126;
    v128._Highlight = v125;
    v128._EndOffset = Start.CFrame:ToObjectSpace(End.CFrame);
    v128._EndDecal = End:FindFirstChildOfClass("Decal");

    return setmetatable(v128, u116);
end;

function u116._RotateMesh(p129: table, p130: userdata, p131: number, p132: number, p133: userdata?) -- Line: 481
    -- upvalues: u56 (ref), u52 (copy), u53 (copy), u54 (copy), u55 (copy), u75 (ref), TimeUtils (copy), u51 (ref), u48 (copy), u46 (copy), u45 (copy), u49 (copy), u47 (copy), u50 (copy), MoveBatch (copy), u64 (ref), u57 (copy), u58 (copy), u59 (copy), u60 (copy), u61 (copy), u62 (copy), u63 (copy), TweenService (copy), u66 (ref), u65 (copy), VtApply (copy)
    if p131 == 0 or p132 <= 0 then
        return;
    end;

    u56 = u56 + 1;
    u52[u56] = p130;
    u53[u56] = math.rad(p131);
    u54[u56] = p132;
    u55[u56] = p133;

    if u75 and u75:IsAlive() then
        return;
    end;

    u75 = TimeUtils.ScheduleHot(function(p134) -- Line: 342
        -- upvalues: u51 (ref), u48 (ref), u46 (ref), u45 (ref), u49 (ref), u47 (ref), u50 (ref), u56 (ref), u52 (ref), u53 (ref), u54 (ref), u55 (ref), MoveBatch (ref), u64 (ref), u57 (ref), u58 (ref), u59 (ref), u60 (ref), u61 (ref), u62 (ref), u63 (ref), TweenService (ref), u66 (ref), u65 (ref), VtApply (ref), u75 (ref)
        for i = u51, 1, -1 do
            local v135 = u48[i] + p134;
            u48[i] = v135;

            if u46[i] <= v135 then
                u48[i] = 0;
                local v136 = u45[i];
                local success, result = pcall(v136.Emit, v136, u49[i], true);

                if not success then
                    warn((`[Vermillion.Meshes] Emit error: {tostring(result)}`));
                end;
            end;

            local v137 = u47[i] - p134;
            u47[i] = v137;
            local v138;

            if v137 <= 0 then
                local _RateBoxes = u45[i]._RateBoxes;

                if _RateBoxes then
                    _RateBoxes[u50[i]] = nil;
                end;

                local v139 = u51;

                if i ~= v139 then
                    u45[i] = u45[v139];
                    u46[i] = u46[v139];
                    u47[i] = u47[v139];
                    u48[i] = u48[v139];
                    u49[i] = u49[v139];
                    u50[i] = u50[v139];
                    u50[i].Idx = i;
                end;

                u45[v139] = nil;
                u49[v139] = nil;
                u50[v139] = nil;
                u51 = v139 - 1;
                v138 = i;
            else
                v138 = i;
            end;
        end;

        for i = u56, 1, -1 do
            local v140 = u52[i];
            local v141;

            if v140.Parent == nil then
                local v142 = u56;

                if i ~= v142 then
                    u52[i] = u52[v142];
                    u53[i] = u53[v142];
                    u54[i] = u54[v142];
                    u55[i] = u55[v142];
                end;

                u52[v142] = nil;
                u55[v142] = nil;
                u56 = v142 - 1;
                v141 = i;
            else
                local v143 = u55[i];

                if v143 then
                    v143.C0 = v143.C0 * CFrame.Angles(0, u53[i] * p134, 0);
                else
                    MoveBatch.Push(v140, v140.CFrame * CFrame.Angles(0, u53[i] * p134, 0));
                end;

                local v144 = u54[i] - p134;
                u54[i] = v144;

                if v144 <= 0 then
                    local v145 = u56;

                    if i ~= v145 then
                        u52[i] = u52[v145];
                        u53[i] = u53[v145];
                        u54[i] = u54[v145];
                        u55[i] = u55[v145];
                    end;

                    u52[v145] = nil;
                    u55[v145] = nil;
                    u56 = v145 - 1;
                    v141 = i;
                else
                    v141 = i;
                end;
            end;
        end;

        for i = u64, 1, -1 do
            local v146 = u57[i];
            local v147;

            if v146.Parent == nil then
                local v148 = u64;

                if i ~= v148 then
                    u57[i] = u57[v148];
                    u58[i] = u58[v148];
                    u59[i] = u59[v148];
                    u60[i] = u60[v148];
                    u61[i] = u61[v148];
                    u62[i] = u62[v148];
                    u63[i] = u63[v148];
                end;

                u57[v148] = nil;
                u58[v148] = nil;
                u64 = v148 - 1;
                v147 = i;
            else
                local v149 = u58[i];
                local v150 = #v149;
                local v151 = u59[i] + p134;
                u59[i] = v151;
                local v152 = u60[i];
                local v153 = v152 <= 0 and 1 or math.min(v151 / v152, 1);
                local v154 = 1 + (v150 - 1) * TweenService:GetValue(v153, u61[i], u62[i]);
                local math_round_ret = math.round(v154);
                local math_clamp_ret = math.clamp(math_round_ret, 1, v150);

                if math_clamp_ret ~= u63[i] then
                    u63[i] = math_clamp_ret;
                    v146.Texture = v149[math_clamp_ret];
                end;

                if v150 <= math_clamp_ret then
                    local v155 = u64;

                    if i ~= v155 then
                        u57[i] = u57[v155];
                        u58[i] = u58[v155];
                        u59[i] = u59[v155];
                        u60[i] = u60[v155];
                        u61[i] = u61[v155];
                        u62[i] = u62[v155];
                        u63[i] = u63[v155];
                    end;

                    u57[v155] = nil;
                    u58[v155] = nil;
                    u64 = v155 - 1;
                    v147 = i;
                else
                    v147 = i;
                end;
            end;
        end;

        for i = u66, 1, -1 do
            local v156 = u65[i];
            local Clone = v156.Clone;
            local v157;

            if Clone.Parent == nil then
                local v158 = u66;

                if i ~= v158 then
                    u65[i] = u65[v158];
                end;

                u65[v158] = nil;
                u66 = v158 - 1;
                v157 = i;
            else
                local Value = TweenService:GetValue(v156.Tau / v156.Life, v156.SpeedStyle, v156.SpeedDir);
                local v159 = v156.SpeedStart + (v156.SpeedEnd - v156.SpeedStart) * Value;
                local v160 = v156.Tau + (v159 < 0.05 and 0.05 or v159) * p134;

                if v156.Life < v160 then
                    v160 = v156.Life;
                end;

                v156.Tau = v160;

                if v156.Life <= v160 then
                    Clone:Destroy();
                    local v161 = u66;

                    if i ~= v161 then
                        u65[i] = u65[v161];
                    end;

                    u65[v161] = nil;
                    u66 = v161 - 1;
                    v157 = i;
                else
                    VtApply(v156, v160 / v156.Life);
                    v157 = i;
                end;
            end;
        end;

        if u51 ~= 0 or (u56 ~= 0 or (u64 ~= 0 or u66 ~= 0)) then
            return nil;
        end;

        u75 = nil;

        return false;
    end);
end;

function u116._PlayFlipbook(p162: table, p163: userdata, p164: number) -- Line: 491
    -- upvalues: Resolve (copy), u64 (ref), u57 (copy), u58 (copy), u59 (copy), u61 (copy), u62 (copy), u63 (copy), u60 (copy), u75 (ref), TimeUtils (copy), u51 (ref), u48 (copy), u46 (copy), u45 (copy), u49 (copy), u47 (copy), u50 (copy), u56 (ref), u52 (copy), u53 (copy), u54 (copy), u55 (copy), MoveBatch (copy), TweenService (copy), u66 (ref), u65 (copy), VtApply (copy)
    local v165 = Resolve(p162);
    local _Flipbook = p162._Flipbook;

    if not _Flipbook or #_Flipbook == 0 then
        return;
    end;

    local v166 = p163:FindFirstChildOfClass("Decal");

    if not v166 then
        return;
    end;

    local Es = v165.Es;
    local Ed = v165.Ed;

    if v165.FlipbookLinear then
        Es = Enum.EasingStyle.Linear;
    end;

    u64 = u64 + 1;
    u57[u64] = v166;
    u58[u64] = _Flipbook;
    u59[u64] = 0;
    u61[u64] = Es;
    u62[u64] = Ed;
    u63[u64] = 0;
    local FlipbookRate = v165.FlipbookRate;

    if FlipbookRate > 0 then
        p164 = 1 / FlipbookRate * #_Flipbook / v165.TimeScale;
    end;

    u60[u64] = p164;

    if u75 and u75:IsAlive() then
        return;
    end;

    u75 = TimeUtils.ScheduleHot(function(p167) -- Line: 342
        -- upvalues: u51 (ref), u48 (ref), u46 (ref), u45 (ref), u49 (ref), u47 (ref), u50 (ref), u56 (ref), u52 (ref), u53 (ref), u54 (ref), u55 (ref), MoveBatch (ref), u64 (ref), u57 (ref), u58 (ref), u59 (ref), u60 (ref), u61 (ref), u62 (ref), u63 (ref), TweenService (ref), u66 (ref), u65 (ref), VtApply (ref), u75 (ref)
        for i = u51, 1, -1 do
            local v168 = u48[i] + p167;
            u48[i] = v168;

            if u46[i] <= v168 then
                u48[i] = 0;
                local v169 = u45[i];
                local success, result = pcall(v169.Emit, v169, u49[i], true);

                if not success then
                    warn((`[Vermillion.Meshes] Emit error: {tostring(result)}`));
                end;
            end;

            local v170 = u47[i] - p167;
            u47[i] = v170;
            local v171;

            if v170 <= 0 then
                local _RateBoxes = u45[i]._RateBoxes;

                if _RateBoxes then
                    _RateBoxes[u50[i]] = nil;
                end;

                local v172 = u51;

                if i ~= v172 then
                    u45[i] = u45[v172];
                    u46[i] = u46[v172];
                    u47[i] = u47[v172];
                    u48[i] = u48[v172];
                    u49[i] = u49[v172];
                    u50[i] = u50[v172];
                    u50[i].Idx = i;
                end;

                u45[v172] = nil;
                u49[v172] = nil;
                u50[v172] = nil;
                u51 = v172 - 1;
                v171 = i;
            else
                v171 = i;
            end;
        end;

        for i = u56, 1, -1 do
            local v173 = u52[i];
            local v174;

            if v173.Parent == nil then
                local v175 = u56;

                if i ~= v175 then
                    u52[i] = u52[v175];
                    u53[i] = u53[v175];
                    u54[i] = u54[v175];
                    u55[i] = u55[v175];
                end;

                u52[v175] = nil;
                u55[v175] = nil;
                u56 = v175 - 1;
                v174 = i;
            else
                local v176 = u55[i];

                if v176 then
                    v176.C0 = v176.C0 * CFrame.Angles(0, u53[i] * p167, 0);
                else
                    MoveBatch.Push(v173, v173.CFrame * CFrame.Angles(0, u53[i] * p167, 0));
                end;

                local v177 = u54[i] - p167;
                u54[i] = v177;

                if v177 <= 0 then
                    local v178 = u56;

                    if i ~= v178 then
                        u52[i] = u52[v178];
                        u53[i] = u53[v178];
                        u54[i] = u54[v178];
                        u55[i] = u55[v178];
                    end;

                    u52[v178] = nil;
                    u55[v178] = nil;
                    u56 = v178 - 1;
                    v174 = i;
                else
                    v174 = i;
                end;
            end;
        end;

        for i = u64, 1, -1 do
            local v179 = u57[i];
            local v180;

            if v179.Parent == nil then
                local v181 = u64;

                if i ~= v181 then
                    u57[i] = u57[v181];
                    u58[i] = u58[v181];
                    u59[i] = u59[v181];
                    u60[i] = u60[v181];
                    u61[i] = u61[v181];
                    u62[i] = u62[v181];
                    u63[i] = u63[v181];
                end;

                u57[v181] = nil;
                u58[v181] = nil;
                u64 = v181 - 1;
                v180 = i;
            else
                local v182 = u58[i];
                local v183 = #v182;
                local v184 = u59[i] + p167;
                u59[i] = v184;
                local v185 = u60[i];
                local v186 = v185 <= 0 and 1 or math.min(v184 / v185, 1);
                local v187 = 1 + (v183 - 1) * TweenService:GetValue(v186, u61[i], u62[i]);
                local math_round_ret = math.round(v187);
                local math_clamp_ret = math.clamp(math_round_ret, 1, v183);

                if math_clamp_ret ~= u63[i] then
                    u63[i] = math_clamp_ret;
                    v179.Texture = v182[math_clamp_ret];
                end;

                if v183 <= math_clamp_ret then
                    local v188 = u64;

                    if i ~= v188 then
                        u57[i] = u57[v188];
                        u58[i] = u58[v188];
                        u59[i] = u59[v188];
                        u60[i] = u60[v188];
                        u61[i] = u61[v188];
                        u62[i] = u62[v188];
                        u63[i] = u63[v188];
                    end;

                    u57[v188] = nil;
                    u58[v188] = nil;
                    u64 = v188 - 1;
                    v180 = i;
                else
                    v180 = i;
                end;
            end;
        end;

        for i = u66, 1, -1 do
            local v189 = u65[i];
            local Clone = v189.Clone;
            local v190;

            if Clone.Parent == nil then
                local v191 = u66;

                if i ~= v191 then
                    u65[i] = u65[v191];
                end;

                u65[v191] = nil;
                u66 = v191 - 1;
                v190 = i;
            else
                local Value = TweenService:GetValue(v189.Tau / v189.Life, v189.SpeedStyle, v189.SpeedDir);
                local v192 = v189.SpeedStart + (v189.SpeedEnd - v189.SpeedStart) * Value;
                local v193 = v189.Tau + (v192 < 0.05 and 0.05 or v192) * p167;

                if v189.Life < v193 then
                    v193 = v189.Life;
                end;

                v189.Tau = v193;

                if v189.Life <= v193 then
                    Clone:Destroy();
                    local v194 = u66;

                    if i ~= v194 then
                        u65[i] = u65[v194];
                    end;

                    u65[v194] = nil;
                    u66 = v194 - 1;
                    v190 = i;
                else
                    VtApply(v189, v193 / v189.Life);
                    v190 = i;
                end;
            end;
        end;

        if u51 ~= 0 or (u56 ~= 0 or (u64 ~= 0 or u66 ~= 0)) then
            return nil;
        end;

        u75 = nil;

        return false;
    end);
end;

function u116._EmitOne(p195: table, p196: any, p197: boolean) -- Line: 516
    -- upvalues: Resolve (copy), Random (copy), AcquireHighlightGroup (copy), Thrown (copy), Debris (copy), u66 (ref), u65 (copy), VtApply (copy), u75 (ref), TimeUtils (copy), u51 (ref), u48 (copy), u46 (copy), u45 (copy), u49 (copy), u47 (copy), u50 (copy), u56 (ref), u52 (copy), u53 (copy), u54 (copy), u55 (copy), MoveBatch (copy), u64 (ref), u57 (copy), u58 (copy), u59 (copy), u60 (copy), u61 (copy), u62 (copy), u63 (copy), TweenService (copy)
    local v198 = Resolve(p195);
    local v199;

    if typeof(p196) == "CFrame" then
        v199 = p196;
        p196 = nil;
    else
        if p196.Parent == nil then
            p195:Destroy();

            return;
        end;

        v199 = p196.CFrame;

        if v198.SpawnOffset then
            local v200 = p196.Size * 0.5;
            v199 = v199 * CFrame.new(Random:NextNumber(-v200.X, v200.X), Random:NextNumber(-v200.Y, v200.Y), Random:NextNumber(-v200.Z, v200.Z));
        end;
    end;

    local Varying = v198.Varying;
    local SpeedStart = v198.SpeedStart;
    local SpeedEnd = v198.SpeedEnd;
    local FixedLife = v198.FixedLife;

    if not FixedLife then
        local Lifetime = p195.Settings.Lifetime;

        if typeof(Lifetime) == "NumberRange" then
            local v201 = typeof(Lifetime) ~= "NumberRange" and 0 or Random:NextNumber(Lifetime.Min, Lifetime.Max);
            local v202 = type(v201) ~= "number" and 0 or (v201 ~= v201 and 0 or ((v201 == (1 / 0) or v201 == (-1 / 0)) and 0 or v201));
            FixedLife = v202 < 0 and 0 or v202;
        else
            local v203 = type(Lifetime) ~= "number" and 0 or (Lifetime ~= Lifetime and 0 or ((Lifetime == (1 / 0) or Lifetime == (-1 / 0)) and 0 or Lifetime));
            FixedLife = v203 < 0 and 0 or v203;
        end;

        if not Varying then
            FixedLife = FixedLife / SpeedStart;
        end;
    end;

    if FixedLife <= 0 then
        return;
    end;

    local Es = v198.Es;
    local Ed = v198.Ed;
    local Transparency = v198.Transparency;
    local StartTransparency = v198.StartTransparency;
    local RotationX = v198.RotationX;
    local RotationY = v198.RotationY;
    local RotationZ = v198.RotationZ;
    local v204 = not RotationX and 0 or Random:NextNumber(RotationX.Min, RotationX.Max);
    local v205 = not RotationY and 0 or Random:NextNumber(RotationY.Min, RotationY.Max);
    local v206 = not RotationZ and 0 or Random:NextNumber(RotationZ.Min, RotationZ.Max);
    local v207;

    if p197 then
        v207 = p195._StartStripped;
    else
        v207 = p195._Start;
    end;

    local v208 = v207:Clone();
    v208.Anchored = true;
    v208.CanCollide = false;
    v208.CanQuery = false;
    v208.CanTouch = false;
    v208.CastShadow = false;
    v208.Massless = true;
    v208.EnableFluidForces = false;

    if p195._Flipbook and not Varying then
        p195:_PlayFlipbook(v208, FixedLife);
    end;

    local Offset = v198.Offset;

    if Offset then
        v199 = v199 * Offset;
    end;

    local v209;

    if v204 == 0 and (v205 == 0 and v206 == 0) then
        v209 = nil;
    else
        v209 = CFrame.Angles(math.rad(v204), math.rad(v205), (math.rad(v206)));
        v199 = v199 * v209;
    end;

    v208.CFrame = v199;
    local v210;

    if p196 and v198.LockToPart then
        v208.Anchored = false;
        v208.CanCollide = false;
        v208.Massless = true;
        v210 = Instance.new("Weld");
        v210.Part0 = p196;
        v210.Part1 = v208;
        v210.C0 = p196.CFrame:ToObjectSpace(v208.CFrame);
        v210.Parent = v208;
    else
        v210 = nil;
    end;

    local v211;

    if p197 then
        v211 = AcquireHighlightGroup(p195.Model, p195._Highlight);
    else
        v211 = Thrown;
    end;

    v208.Parent = v211;
    local v212;

    if Varying then
        v212 = FixedLife / 0.05 + 1;
    else
        v212 = FixedLife;
    end;

    Debris.AddItem(v208, v212);
    local _EndOffset = p195._EndOffset;

    if v209 and v198.FixedTravel then
        _EndOffset = v209:Inverse() * _EndOffset * v209;
    end;

    local RotationSpeed = v198.RotationSpeed;

    if not Varying and RotationSpeed ~= 0 then
        p195:_RotateMesh(v208, RotationSpeed * SpeedStart, FixedLife, v210);
    end;

    local Move = v198.Move;
    local TransEs = v198.TransEs;
    local TransEd = v198.TransEd;

    if not Varying then
        local v213 = v198.MeshInfo or TweenInfo.new(FixedLife, Es, Ed);
        local v214 = v198.TransInfo or TweenInfo.new(FixedLife, TransEs, TransEd);

        if p195.MeshType ~= "SpecialMesh" then
            v208.Transparency = StartTransparency;
            local table_clone_ret = table.clone(p195.EndProperties);

            if Move then
                if v210 then
                    TweenService:Create(v210, v213, {
                        C0 = v210.C0 * _EndOffset
                    }):Play();
                else
                    table_clone_ret.CFrame = v208.CFrame * _EndOffset;
                end;
            end;

            table_clone_ret.Transparency = Transparency;
            TweenService:Create(v208, v213, table_clone_ret):Play();

            return;
        end;

        local v215 = v208:FindFirstChildOfClass("SpecialMesh");
        local v216 = v208:FindFirstChildOfClass("Decal");
        local _EndDecal = p195._EndDecal;

        if v216 then
            v216.Transparency = StartTransparency;
            local v217 = {
                Transparency = Transparency
            };

            if _EndDecal then
                v217.Color3 = _EndDecal.Color3;
            end;

            TweenService:Create(v216, v214, v217):Play();
        end;

        if v215 then
            TweenService:Create(v215, v213, p195.EndProperties):Play();

            if v210 then
                TweenService:Create(v210, v213, {
                    C0 = v210.C0 * _EndOffset
                }):Play();

                return;
            end;

            TweenService:Create(v208, v213, {
                CFrame = v208.CFrame * _EndOffset
            }):Play();

            return;
        end;

        local table_clone_ret = table.clone(p195.EndProperties);

        if Move then
            if v210 then
                TweenService:Create(v210, v213, {
                    C0 = v210.C0 * _EndOffset
                }):Play();
            else
                table_clone_ret.CFrame = v208.CFrame * _EndOffset;
            end;
        end;

        TweenService:Create(v208, v213, table_clone_ret):Play();

        return;
    end;

    local v218 = {
        Tau = 0,
        Clone = v208,
        Weld = v210,
        Life = FixedLife,
        SpeedStart = SpeedStart,
        SpeedEnd = SpeedEnd,
        SpeedStyle = v198.SpeedStyle,
        SpeedDir = v198.SpeedDir,
        MeshStyle = Es,
        MeshDir = Ed,
        TransStyle = TransEs,
        TransDir = TransEd,
        RotRad = v198.RotRad,
        Move = Move and true or false
    };

    if v210 then
        v218.C0Start = v210.C0;
        v218.C0Goal = v210.C0 * _EndOffset;
    else
        v218.StartCF = v208.CFrame;
        v218.CFGoal = v208.CFrame * _EndOffset;
    end;

    if p195.MeshType == "SpecialMesh" then
        local v219 = v208:FindFirstChildOfClass("SpecialMesh");
        local v220 = v208:FindFirstChildOfClass("Decal");
        local _EndDecal = p195._EndDecal;

        if v219 then
            v218.Move = true;

            if typeof(p195.EndProperties.Scale) == "Vector3" then
                v218.MeshObj = v219;
                v218.ScaleStart = v219.Scale;
                v218.ScaleEnd = p195.EndProperties.Scale;
            end;
        end;

        if v220 then
            v220.Transparency = StartTransparency;
            v218.Decal = v220;
            v218.DecalTransStart = StartTransparency;
            v218.DecalTransEnd = Transparency;

            if _EndDecal then
                v218.DecalColorStart = v220.Color3;
                v218.DecalColorEnd = _EndDecal.Color3;
            end;
        end;
    else
        v208.Transparency = StartTransparency;
        v218.PartTransStart = StartTransparency;
        v218.PartTransEnd = Transparency;
    end;

    if typeof(p195.EndProperties.Size) == "Vector3" then
        v218.SizeStart = v208.Size;
        v218.SizeEnd = p195.EndProperties.Size;
    end;

    if typeof(p195.EndProperties.Color) == "Color3" then
        v218.ColorStart = v208.Color;
        v218.ColorEnd = p195.EndProperties.Color;
    end;

    local _Flipbook = p195._Flipbook;
    local v221 = _Flipbook and #_Flipbook > 0 and v208:FindFirstChildOfClass("Decal");

    if v221 then
        v218.Frames = _Flipbook;
        v218.FbDecal = v221;
        v218.FbRate = v198.FlipbookRate;
        v218.FbLinear = v198.FlipbookLinear;
    end;

    u66 = u66 + 1;
    u65[u66] = v218;
    VtApply(v218, 0);

    if u75 and u75:IsAlive() then
        return;
    end;

    u75 = TimeUtils.ScheduleHot(function(p222) -- Line: 342
        -- upvalues: u51 (ref), u48 (ref), u46 (ref), u45 (ref), u49 (ref), u47 (ref), u50 (ref), u56 (ref), u52 (ref), u53 (ref), u54 (ref), u55 (ref), MoveBatch (ref), u64 (ref), u57 (ref), u58 (ref), u59 (ref), u60 (ref), u61 (ref), u62 (ref), u63 (ref), TweenService (ref), u66 (ref), u65 (ref), VtApply (ref), u75 (ref)
        for i = u51, 1, -1 do
            local v223 = u48[i] + p222;
            u48[i] = v223;

            if u46[i] <= v223 then
                u48[i] = 0;
                local v224 = u45[i];
                local success, result = pcall(v224.Emit, v224, u49[i], true);

                if not success then
                    warn((`[Vermillion.Meshes] Emit error: {tostring(result)}`));
                end;
            end;

            local v225 = u47[i] - p222;
            u47[i] = v225;
            local v226;

            if v225 <= 0 then
                local _RateBoxes = u45[i]._RateBoxes;

                if _RateBoxes then
                    _RateBoxes[u50[i]] = nil;
                end;

                local v227 = u51;

                if i ~= v227 then
                    u45[i] = u45[v227];
                    u46[i] = u46[v227];
                    u47[i] = u47[v227];
                    u48[i] = u48[v227];
                    u49[i] = u49[v227];
                    u50[i] = u50[v227];
                    u50[i].Idx = i;
                end;

                u45[v227] = nil;
                u49[v227] = nil;
                u50[v227] = nil;
                u51 = v227 - 1;
                v226 = i;
            else
                v226 = i;
            end;
        end;

        for i = u56, 1, -1 do
            local v228 = u52[i];
            local v229;

            if v228.Parent == nil then
                local v230 = u56;

                if i ~= v230 then
                    u52[i] = u52[v230];
                    u53[i] = u53[v230];
                    u54[i] = u54[v230];
                    u55[i] = u55[v230];
                end;

                u52[v230] = nil;
                u55[v230] = nil;
                u56 = v230 - 1;
                v229 = i;
            else
                local v231 = u55[i];

                if v231 then
                    v231.C0 = v231.C0 * CFrame.Angles(0, u53[i] * p222, 0);
                else
                    MoveBatch.Push(v228, v228.CFrame * CFrame.Angles(0, u53[i] * p222, 0));
                end;

                local v232 = u54[i] - p222;
                u54[i] = v232;

                if v232 <= 0 then
                    local v233 = u56;

                    if i ~= v233 then
                        u52[i] = u52[v233];
                        u53[i] = u53[v233];
                        u54[i] = u54[v233];
                        u55[i] = u55[v233];
                    end;

                    u52[v233] = nil;
                    u55[v233] = nil;
                    u56 = v233 - 1;
                    v229 = i;
                else
                    v229 = i;
                end;
            end;
        end;

        for i = u64, 1, -1 do
            local v234 = u57[i];
            local v235;

            if v234.Parent == nil then
                local v236 = u64;

                if i ~= v236 then
                    u57[i] = u57[v236];
                    u58[i] = u58[v236];
                    u59[i] = u59[v236];
                    u60[i] = u60[v236];
                    u61[i] = u61[v236];
                    u62[i] = u62[v236];
                    u63[i] = u63[v236];
                end;

                u57[v236] = nil;
                u58[v236] = nil;
                u64 = v236 - 1;
                v235 = i;
            else
                local v237 = u58[i];
                local v238 = #v237;
                local v239 = u59[i] + p222;
                u59[i] = v239;
                local v240 = u60[i];
                local v241 = v240 <= 0 and 1 or math.min(v239 / v240, 1);
                local v242 = 1 + (v238 - 1) * TweenService:GetValue(v241, u61[i], u62[i]);
                local math_round_ret = math.round(v242);
                local math_clamp_ret = math.clamp(math_round_ret, 1, v238);

                if math_clamp_ret ~= u63[i] then
                    u63[i] = math_clamp_ret;
                    v234.Texture = v237[math_clamp_ret];
                end;

                if v238 <= math_clamp_ret then
                    local v243 = u64;

                    if i ~= v243 then
                        u57[i] = u57[v243];
                        u58[i] = u58[v243];
                        u59[i] = u59[v243];
                        u60[i] = u60[v243];
                        u61[i] = u61[v243];
                        u62[i] = u62[v243];
                        u63[i] = u63[v243];
                    end;

                    u57[v243] = nil;
                    u58[v243] = nil;
                    u64 = v243 - 1;
                    v235 = i;
                else
                    v235 = i;
                end;
            end;
        end;

        for i = u66, 1, -1 do
            local v244 = u65[i];
            local Clone = v244.Clone;
            local v245;

            if Clone.Parent == nil then
                local v246 = u66;

                if i ~= v246 then
                    u65[i] = u65[v246];
                end;

                u65[v246] = nil;
                u66 = v246 - 1;
                v245 = i;
            else
                local Value = TweenService:GetValue(v244.Tau / v244.Life, v244.SpeedStyle, v244.SpeedDir);
                local v247 = v244.SpeedStart + (v244.SpeedEnd - v244.SpeedStart) * Value;
                local v248 = v244.Tau + (v247 < 0.05 and 0.05 or v247) * p222;

                if v244.Life < v248 then
                    v248 = v244.Life;
                end;

                v244.Tau = v248;

                if v244.Life <= v248 then
                    Clone:Destroy();
                    local v249 = u66;

                    if i ~= v249 then
                        u65[i] = u65[v249];
                    end;

                    u65[v249] = nil;
                    u66 = v249 - 1;
                    v245 = i;
                else
                    VtApply(v244, v248 / v244.Life);
                    v245 = i;
                end;
            end;
        end;

        if u51 ~= 0 or (u56 ~= 0 or (u64 ~= 0 or u66 ~= 0)) then
            return nil;
        end;

        u75 = nil;

        return false;
    end);
end;

function u116.Emit(u250: table, u251: any, p252: boolean?) -- Line: 728
    -- upvalues: Resolve (copy)
    if u250.Destroyed then
        return;
    end;

    local v253 = Resolve(u250);
    local Count = v253.Count;
    local u254;

    if u250._Highlight == nil then
        u254 = false;
    else
        u254 = p252 == true and true or Count > 1;
    end;

    local Delay = v253.Delay;

    if Delay > 0 then
        task.delay(Delay, function() -- Line: 738
            -- upvalues: u250 (copy), Count (copy), u251 (copy), u254 (copy)
            if u250.Model.Parent == nil then
                return;
            end;

            for i = 1, Count do
                u250:_EmitOne(u251, u254);
                local _ = i;
            end;
        end);

        return;
    end;

    for i = 1, Count do
        u250:_EmitOne(u251, u254);
        local _ = i;
    end;
end;

function u116.EmitRate(p255: table, p256: number, p257: number, p258: any) -- Line: 752
    -- upvalues: Resolve (copy), u51 (ref), u45 (copy), u46 (copy), u47 (copy), u48 (copy), u49 (copy), u50 (copy), u75 (ref), TimeUtils (copy), u56 (ref), u52 (copy), u53 (copy), u54 (copy), u55 (copy), MoveBatch (copy), u64 (ref), u57 (copy), u58 (copy), u59 (copy), u60 (copy), u61 (copy), u62 (copy), u63 (copy), TweenService (copy), u66 (ref), u65 (copy), VtApply (copy)
    if p255.Destroyed then
        return;
    end;

    local TimeScale = Resolve(p255).TimeScale;
    local v259 = (type(p256) ~= "number" and 0 or (p256 ~= p256 and 0 or ((p256 == (1 / 0) or p256 == (-1 / 0)) and 0 or p256))) / 60 / TimeScale;

    if v259 <= 0 then
        return;
    end;

    local v260 = type(p257) ~= "number" and 0 or (p257 ~= p257 and 0 or ((p257 == (1 / 0) or p257 == (-1 / 0)) and 0 or p257));
    local v261 = (v260 < 0 and 0 or v260) / TimeScale;

    if v261 <= 0 then
        return;
    end;

    u51 = u51 + 1;
    u45[u51] = p255;
    u46[u51] = v259;
    u47[u51] = v261;
    u48[u51] = v259 + 1;
    u49[u51] = p258;
    local v262 = {
        Idx = u51
    };
    u50[u51] = v262;
    local _RateBoxes = p255._RateBoxes;

    if not _RateBoxes then
        _RateBoxes = {};
        p255._RateBoxes = _RateBoxes;
    end;

    _RateBoxes[v262] = true;

    if u75 and u75:IsAlive() then
        return;
    end;

    u75 = TimeUtils.ScheduleHot(function(p263) -- Line: 342
        -- upvalues: u51 (ref), u48 (ref), u46 (ref), u45 (ref), u49 (ref), u47 (ref), u50 (ref), u56 (ref), u52 (ref), u53 (ref), u54 (ref), u55 (ref), MoveBatch (ref), u64 (ref), u57 (ref), u58 (ref), u59 (ref), u60 (ref), u61 (ref), u62 (ref), u63 (ref), TweenService (ref), u66 (ref), u65 (ref), VtApply (ref), u75 (ref)
        for i = u51, 1, -1 do
            local v264 = u48[i] + p263;
            u48[i] = v264;

            if u46[i] <= v264 then
                u48[i] = 0;
                local v265 = u45[i];
                local success, result = pcall(v265.Emit, v265, u49[i], true);

                if not success then
                    warn((`[Vermillion.Meshes] Emit error: {tostring(result)}`));
                end;
            end;

            local v266 = u47[i] - p263;
            u47[i] = v266;
            local v267;

            if v266 <= 0 then
                local _RateBoxes2 = u45[i]._RateBoxes;

                if _RateBoxes2 then
                    _RateBoxes2[u50[i]] = nil;
                end;

                local v268 = u51;

                if i ~= v268 then
                    u45[i] = u45[v268];
                    u46[i] = u46[v268];
                    u47[i] = u47[v268];
                    u48[i] = u48[v268];
                    u49[i] = u49[v268];
                    u50[i] = u50[v268];
                    u50[i].Idx = i;
                end;

                u45[v268] = nil;
                u49[v268] = nil;
                u50[v268] = nil;
                u51 = v268 - 1;
                v267 = i;
            else
                v267 = i;
            end;
        end;

        for i = u56, 1, -1 do
            local v269 = u52[i];
            local v270;

            if v269.Parent == nil then
                local v271 = u56;

                if i ~= v271 then
                    u52[i] = u52[v271];
                    u53[i] = u53[v271];
                    u54[i] = u54[v271];
                    u55[i] = u55[v271];
                end;

                u52[v271] = nil;
                u55[v271] = nil;
                u56 = v271 - 1;
                v270 = i;
            else
                local v272 = u55[i];

                if v272 then
                    v272.C0 = v272.C0 * CFrame.Angles(0, u53[i] * p263, 0);
                else
                    MoveBatch.Push(v269, v269.CFrame * CFrame.Angles(0, u53[i] * p263, 0));
                end;

                local v273 = u54[i] - p263;
                u54[i] = v273;

                if v273 <= 0 then
                    local v274 = u56;

                    if i ~= v274 then
                        u52[i] = u52[v274];
                        u53[i] = u53[v274];
                        u54[i] = u54[v274];
                        u55[i] = u55[v274];
                    end;

                    u52[v274] = nil;
                    u55[v274] = nil;
                    u56 = v274 - 1;
                    v270 = i;
                else
                    v270 = i;
                end;
            end;
        end;

        for i = u64, 1, -1 do
            local v275 = u57[i];
            local v276;

            if v275.Parent == nil then
                local v277 = u64;

                if i ~= v277 then
                    u57[i] = u57[v277];
                    u58[i] = u58[v277];
                    u59[i] = u59[v277];
                    u60[i] = u60[v277];
                    u61[i] = u61[v277];
                    u62[i] = u62[v277];
                    u63[i] = u63[v277];
                end;

                u57[v277] = nil;
                u58[v277] = nil;
                u64 = v277 - 1;
                v276 = i;
            else
                local v278 = u58[i];
                local v279 = #v278;
                local v280 = u59[i] + p263;
                u59[i] = v280;
                local v281 = u60[i];
                local v282 = v281 <= 0 and 1 or math.min(v280 / v281, 1);
                local v283 = 1 + (v279 - 1) * TweenService:GetValue(v282, u61[i], u62[i]);
                local math_round_ret = math.round(v283);
                local math_clamp_ret = math.clamp(math_round_ret, 1, v279);

                if math_clamp_ret ~= u63[i] then
                    u63[i] = math_clamp_ret;
                    v275.Texture = v278[math_clamp_ret];
                end;

                if v279 <= math_clamp_ret then
                    local v284 = u64;

                    if i ~= v284 then
                        u57[i] = u57[v284];
                        u58[i] = u58[v284];
                        u59[i] = u59[v284];
                        u60[i] = u60[v284];
                        u61[i] = u61[v284];
                        u62[i] = u62[v284];
                        u63[i] = u63[v284];
                    end;

                    u57[v284] = nil;
                    u58[v284] = nil;
                    u64 = v284 - 1;
                    v276 = i;
                else
                    v276 = i;
                end;
            end;
        end;

        for i = u66, 1, -1 do
            local v285 = u65[i];
            local Clone = v285.Clone;
            local v286;

            if Clone.Parent == nil then
                local v287 = u66;

                if i ~= v287 then
                    u65[i] = u65[v287];
                end;

                u65[v287] = nil;
                u66 = v287 - 1;
                v286 = i;
            else
                local Value = TweenService:GetValue(v285.Tau / v285.Life, v285.SpeedStyle, v285.SpeedDir);
                local v288 = v285.SpeedStart + (v285.SpeedEnd - v285.SpeedStart) * Value;
                local v289 = v285.Tau + (v288 < 0.05 and 0.05 or v288) * p263;

                if v285.Life < v289 then
                    v289 = v285.Life;
                end;

                v285.Tau = v289;

                if v285.Life <= v289 then
                    Clone:Destroy();
                    local v290 = u66;

                    if i ~= v290 then
                        u65[i] = u65[v290];
                    end;

                    u65[v290] = nil;
                    u66 = v290 - 1;
                    v286 = i;
                else
                    VtApply(v285, v289 / v285.Life);
                    v286 = i;
                end;
            end;
        end;

        if u51 ~= 0 or (u56 ~= 0 or (u64 ~= 0 or u66 ~= 0)) then
            return nil;
        end;

        u75 = nil;

        return false;
    end);
end;

function u116.Destroy(p291) -- Line: 777
    -- upvalues: u117 (copy), u51 (ref), u45 (copy), u46 (copy), u47 (copy), u48 (copy), u49 (copy), u50 (copy)
    if p291.Destroyed then
        return;
    end;

    p291.Destroyed = true;

    if u117[p291.Model] == p291 then
        u117[p291.Model] = nil;
    end;

    local _RateBoxes = p291._RateBoxes;

    if _RateBoxes then
        p291._RateBoxes = nil;

        for i in _RateBoxes do
            local Idx = i.Idx;
            local v292 = u51;

            if Idx ~= v292 then
                u45[Idx] = u45[v292];
                u46[Idx] = u46[v292];
                u47[Idx] = u47[v292];
                u48[Idx] = u48[v292];
                u49[Idx] = u49[v292];
                u50[Idx] = u50[v292];
                u50[Idx].Idx = Idx;
            end;

            u45[v292] = nil;
            u49[v292] = nil;
            u50[v292] = nil;
            u51 = v292 - 1;
        end;
    end;
end;

function u1.QuickEmit(p293: userdata, p294: any) -- Line: 794
    -- upvalues: u117 (copy), u1 (copy), u116 (copy)
    if p293.Parent == nil then
        return;
    end;

    local v295 = u117[p293];

    if not v295 or v295.Destroyed then
        v295 = u1.new(p293);
        u117[p293] = v295;
    end;

    local Settings = v295.Settings;
    local v296;

    if type(Settings.Duration) == "number" then
        v296 = Settings.Duration;
    else
        v296 = nil;
    end;

    local v297;

    if type(Settings.Rate) == "number" then
        v297 = Settings.Rate;
    else
        v297 = nil;
    end;

    if v296 and v297 then
        local table_clone_ret = table.clone(v295);
        local v298 = setmetatable(table_clone_ret, u116);
        v298._RateBoxes = nil;
        v298:EmitRate(v297, v296, p294);

        return v298;
    end;

    v295:Emit(p294);
end;

function u1.GroupEmit(p299, p300) -- Line: 811
    -- upvalues: u1 (copy)
    local v301 = {};

    for _, v in p299 do
        local v302 = u1.QuickEmit(v, p300);

        if v302 then
            table.insert(v301, v302);
        end;
    end;

    return v301;
end;

function u1.Reset() -- Line: 822
    -- upvalues: u51 (ref), u45 (copy), u49 (copy), u50 (copy), u56 (ref), u52 (copy), u55 (copy), u64 (ref), u57 (copy), u58 (copy), u66 (ref), u65 (copy), u117 (copy), u75 (ref)
    for i = 1, u51 do
        local v303 = u45[i];

        if v303 then
            v303._RateBoxes = nil;
        end;

        u45[i] = nil;
        u49[i] = nil;
        u50[i] = nil;
        local _ = i;
    end;

    u51 = 0;

    for i = 1, u56 do
        u52[i] = nil;
        u55[i] = nil;
        local _ = i;
    end;

    u56 = 0;

    for i = 1, u64 do
        u57[i] = nil;
        u58[i] = nil;
        local _ = i;
    end;

    u64 = 0;

    for i = 1, u66 do
        local v304 = u65[i];

        if v304.Clone.Parent ~= nil then
            v304.Clone:Destroy();
        end;

        u65[i] = nil;
        local _ = i;
    end;

    u66 = 0;
    table.clear(u117);

    if u75 then
        pcall(function() -- Line: 851
            -- upvalues: u75 (ref)
            u75:Cancel();
        end);
        u75 = nil;
    end;
end;

function u1._DebugState() -- Line: 856
    -- upvalues: u51 (ref), u56 (ref), u64 (ref), u66 (ref), u75 (ref)
    return {
        ActiveHides = 0,
        ActiveEmitRates = u51,
        ActiveRotations = u56,
        ActiveFlipbooks = u64,
        ActiveTimeWarps = u66,
        MasterHandleSet = u75 ~= nil,
        MasterHandleAlive = u75 and u75:IsAlive() or false
    };
end;

return u1;