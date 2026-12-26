-- ModuleScript: Bolt
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/Bolt

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local os_clock = os.clock;
local Rest = require(script.Parent.Rest);

local function DiscretePulse(p1, p2, p3, p4, p5, p6, p7) -- Line: 7
    local v8 = p3 / (2 * p4) - math.abs((p1 - p5 * p2 + 0.5 * p3) / p4);

    return math.clamp(v8, p6, p7);
end;

local function NoiseBetween(p9, p10, p11, p12, p13) -- Line: 11
    return p12 + (p13 - p12) * (math.noise(p9, p10, p11) + 0.5);
end;

local function CubicBezier(p14, p15, p16, p17, p18) -- Line: 15
    return p14 * (1 - p18) ^ 3 + p15 * 3 * p18 * (1 - p18) ^ 2 + p16 * 3 * (1 - p18) * p18 ^ 2 + p17 * p18 ^ 3;
end;

local Part = Instance.new("Part");
Part.TopSurface = 0;
Part.BottomSurface = 0;
Part.Anchored = true;
Part.CanCollide = false;
Part.CanQuery = false;
Part.CanTouch = false;
Part.Shape = "Cylinder";
Part.Name = "BoltPart";
Part.Material = Enum.Material.Neon;
Part.Color = Color3.new(1, 1, 1);
Part.Transparency = 1;
Part.CastShadow = false;
Part.Locked = true;
local u19 = CFrame.lookAt(Vector3.new(), Vector3.new(1, 0, 0)):Inverse();
local u20 = {};
local u21 = 0;
local u22 = {};
u22.__index = u22;

function u22.new(p23, p24, p25, p26) -- Line: 40
    -- upvalues: u22 (copy), Part (copy), u19 (copy), os_clock (copy), u21 (ref), u20 (copy)
    local v27 = setmetatable({}, u22);
    v27.Enabled = true;
    v27.Attachment0 = p23;
    v27.Attachment1 = p24;
    v27.CurveSize0 = 0;
    v27.CurveSize1 = 0;
    v27.MinRadius = 0;
    v27.MaxRadius = 2.4;
    v27.Frequency = 1;
    v27.AnimationSpeed = 7;
    v27.Thickness = 1;
    v27.MinThicknessMultiplier = 0.2;
    v27.MaxThicknessMultiplier = 1;
    v27.MinTransparency = 0;
    v27.MaxTransparency = 1;
    v27.PulseSpeed = 2;
    v27.PulseLength = 1000000;
    v27.FadeLength = 0.2;
    v27.ContractFrom = 0.5;
    v27.Color = Color3.new(1, 1, 1);
    v27.ColorOffsetSpeed = 3;
    v27.Parts = {};
    local v28 = p26 or workspace.CurrentCamera;
    local WorldPosition = p23.WorldPosition;
    local v29 = p23.WorldPosition + p23.WorldAxis * v27.CurveSize0;
    local v30 = p24.WorldPosition - p24.WorldAxis * v27.CurveSize1;
    local WorldPosition2 = p24.WorldPosition;
    local v31 = p25 or 30;
    local v32 = WorldPosition;
    local v33 = v32;
    local v34 = v32;
    v32 = v33;
    v34 = v33;

    for i = 1, v31 do
        local v35 = i / v31;
        local v36 = WorldPosition * (1 - v35) ^ 3 + v29 * 3 * v35 * (1 - v35) ^ 2 + v30 * 3 * (1 - v35) * v35 ^ 2 + WorldPosition2 * v35 ^ 3;
        local v37;

        if i == v31 then
            v37 = v36;
        else
            v37 = CFrame.lookAt(v32, v36).Position or v36;
        end;

        local v38 = Part:Clone();
        v38.Size = Vector3.new((v37 - v33).Magnitude, 0, 0);
        v38.CFrame = CFrame.lookAt(0.5 * (v33 + v37), v37) * u19;
        v38.Parent = v28;
        v27.Parts[i] = v38;
        v32 = v36;
        v33 = v37;
        local _ = i;
    end;

    v27.PartsHidden = false;
    v27.DisabledTransparency = 1;
    v27.StartT = os_clock();
    v27.RanNum = math.random() * 100;
    u21 = u21 + 1;
    v27.RefIndex = u21;
    u20[v27.RefIndex] = v27;

    return v27;
end;

function u22.Destroy(p39) -- Line: 97
    -- upvalues: u20 (copy)
    if p39.RefIndex then
        u20[p39.RefIndex] = nil;
        p39.RefIndex = nil;
    end;

    for i = 1, #p39.Parts do
        p39.Parts[i]:Destroy();
        local v40;

        if i % 100 == 0 then
            task.wait();
            v40 = i;
        else
            v40 = i;
        end;
    end;

    table.clear(p39.Parts);
    p39.Destroyed = true;
end;

local function updateBranch(p41) -- Line: 111
    -- upvalues: os_clock (copy), u19 (copy)
    if p41.Enabled ~= true then
        if p41.PartsHidden == false then
            p41.PartsHidden = true;
            local DisabledTransparency = p41.DisabledTransparency;

            for i = 1, #p41.Parts do
                p41.Parts[i].Transparency = DisabledTransparency;
                local _ = i;
            end;
        end;

        return true;
    end;

    p41.PartsHidden = false;
    local v42 = 1 - p41.MaxTransparency;
    local v43 = 1 - p41.MinTransparency;
    local MinRadius = p41.MinRadius;
    local MaxRadius = p41.MaxRadius;
    local Thickness = p41.Thickness;
    local Parts = p41.Parts;
    local v44 = #Parts;
    local RanNum = p41.RanNum;
    local StartT = p41.StartT;
    local AnimationSpeed = p41.AnimationSpeed;
    local Frequency = p41.Frequency;
    local MinThicknessMultiplier = p41.MinThicknessMultiplier;
    local MaxThicknessMultiplier = p41.MaxThicknessMultiplier;
    local Attachment0 = p41.Attachment0;
    local Attachment1 = p41.Attachment1;
    local WorldPosition = Attachment0.WorldPosition;
    local v45 = Attachment0.WorldPosition + Attachment0.WorldAxis * p41.CurveSize0;
    local v46 = Attachment1.WorldPosition - Attachment1.WorldAxis * p41.CurveSize1;
    local WorldPosition2 = Attachment1.WorldPosition;
    local v47 = os_clock() - StartT;
    local PulseLength = p41.PulseLength;
    local PulseSpeed = p41.PulseSpeed;
    local FadeLength = p41.FadeLength;
    local Color = p41.Color;
    local ColorOffsetSpeed = p41.ColorOffsetSpeed;
    local v48 = 1 - p41.ContractFrom;

    if v47 >= (PulseLength + 1) / PulseSpeed then
        return false;
    end;

    local v49 = WorldPosition;
    local v50 = v49;
    local v51 = v49;
    v49 = v50;
    v51 = v50;

    for i = 1, v44 do
        local v52 = Parts[i];
        local v53 = i / v44;
        local v54 = PulseLength / (2 * FadeLength) - math.abs((v53 - v47 * PulseSpeed + 0.5 * PulseLength) / FadeLength);
        local math_clamp_ret = math.clamp(v54, v42, v43);
        local v55 = WorldPosition * (1 - v53) ^ 3 + v45 * 3 * v53 * (1 - v53) ^ 2 + v46 * 3 * (1 - v53) * v53 ^ 2 + WorldPosition2 * v53 ^ 3;
        local v56 = -v47;
        local v57 = AnimationSpeed * v56 + Frequency * 10 * v53 - 0.2 + RanNum * 4;
        local v58 = 5 * (AnimationSpeed * 0.01 * v56 / 10 + Frequency * v53) + RanNum * 4;
        local v59 = 0 + 0.6283185307179586 * (math.noise(5 * v57, 1.5, 1 * v58) + 0.5) + (0 + 5.654866776461628 * (math.noise(0.5 * v57, 1.5, 0.1 * v58) + 0.5));
        local v60 = (MinRadius + (MaxRadius - MinRadius) * (math.noise(3.4, v58, v57) + 0.5)) * math.exp((v53 - 0.5) ^ 10 * -5000);
        local v61 = MinThicknessMultiplier + (MaxThicknessMultiplier - MinThicknessMultiplier) * (math.noise(2.3, v58, v57) + 0.5);
        local v62;

        if i == v44 then
            v62 = v55;
        else
            local v63 = CFrame.new(v49, v55) * CFrame.Angles(0, 0, v59);
            local CFrame_Angles = CFrame.Angles;
            local v64 = 6.123233995736766e-17 + 0.9999999999999999 * (math.noise(v58, v57, 2.7) + 0.5);
            local math_clamp_ret2 = math.clamp(v64, -1, 1);
            v62 = (v63 * CFrame_Angles(math.acos(math_clamp_ret2), 0, 0) * CFrame.new(0, 0, -v60)).Position or v55;
        end;

        if v48 < math_clamp_ret then
            v52.Size = Vector3.new((v62 - v50).Magnitude, Thickness * v61 * math_clamp_ret, Thickness * v61 * math_clamp_ret);
            v52.CFrame = CFrame.lookAt(0.5 * (v50 + v62), v62) * u19;
            v52.Transparency = 1 - math_clamp_ret;
        elseif v48 - 1 / (v44 * FadeLength) < math_clamp_ret then
            local v65 = (1 - (math_clamp_ret - (v48 - 1 / (v44 * FadeLength))) * v44 * FadeLength) * (v53 < v47 * PulseSpeed - 0.5 * PulseLength and 1 or -1);
            local v66 = (1 - math.abs(v65)) * (v62 - v50).Magnitude;
            v52.Size = Vector3.new(v66, Thickness * v61 * math_clamp_ret, Thickness * v61 * math_clamp_ret);
            v52.CFrame = CFrame.lookAt(v50 + (v62 - v50) * (math.max(0, v65) + (1 - math.abs(v65)) * 0.5), v62) * u19;
            v52.Transparency = 1 - math_clamp_ret;
        else
            v52.Transparency = 1;
        end;

        local v67;

        if typeof(Color) == "Color3" then
            v52.Color = Color;
            v67 = i;
        else
            local v68 = (RanNum + v53 - v47 * ColorOffsetSpeed) % 1;
            local Keypoints = Color.Keypoints;
            v67 = i;

            for i2 = 1, #Keypoints - 1 do
                if Keypoints[i2].Time < v68 and v68 < Keypoints[i2 + 1].Time then
                    v52.Color = Keypoints[i2].Value:Lerp(Keypoints[i2 + 1].Value, (v68 - Keypoints[i2].Time) / (Keypoints[i2 + 1].Time - Keypoints[i2].Time));
                    break;
                end;

                local _ = i2;
            end;
        end;

        v49 = v55;
        v50 = v62;
    end;

    return true;
end;

function u22.Update(p69) -- Line: 206
    -- upvalues: updateBranch (copy)
    if p69.Destroyed then
        return false;
    end;

    return updateBranch(p69);
end;

function u22.Step() -- Line: 211
    -- upvalues: u20 (copy), updateBranch (copy)
    for _, v in pairs(u20) do
        if not updateBranch(v) then
            v:Destroy();
        end;
    end;
end;

function u22.Count() -- Line: 217
    -- upvalues: u20 (copy)
    local v70 = 0;

    for _ in pairs(u20) do
        v70 = v70 + 1;
    end;

    return v70;
end;

function u22.DestroyAll() -- Line: 223
    -- upvalues: u20 (copy)
    for _, v in pairs(u20) do
        v:Destroy();
    end;

    table.clear(u20);
end;

local u71 = {};
u22.Connection = RunService.Heartbeat:Connect(function(p72) -- Line: 229
    -- upvalues: Rest (copy), u71 (copy), u22 (copy)
    if Rest.Step(u71, p72) then
        u22.Step();
    end;
end);

return u22;