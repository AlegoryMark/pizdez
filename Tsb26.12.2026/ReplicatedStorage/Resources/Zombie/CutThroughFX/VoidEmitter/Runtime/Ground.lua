-- ModuleScript: Ground
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/Ground

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RayFilter = require(script.Parent.RayFilter);
local Get = require(script.Parent.Attributes).Get;
local u1 = {
    Key = "GroundColor",
    From = "GroundColorFrom",
    Length = 20,
    Period = 0.25
};

local function number(p2, p3, p4) -- Line: 15
    -- upvalues: Get (copy)
    local v5 = Get(p2, p3);

    if typeof(v5) == "number" and v5 == v5 then
        return v5;
    end;

    return p4;
end;

local function frame(p6) -- Line: 23
    while p6 and (p6 ~= workspace and p6 ~= game) do
        if p6:IsA("Attachment") then
            return p6.WorldCFrame;
        end;

        if p6:IsA("BasePart") then
            return p6.CFrame;
        end;

        if p6:IsA("Model") then
            return p6:GetPivot();
        end;

        p6 = p6.Parent;
    end;

    return nil;
end;

local function owner(p7) -- Line: 39
    while p7 and (p7 ~= workspace and p7 ~= game) do
        if p7:IsA("Model") and p7:FindFirstChildOfClass("Humanoid") then
            return p7;
        end;

        p7 = p7.Parent;
    end;

    return nil;
end;

local function look(p8) -- Line: 49
    local Instance = p8.Instance;

    if not Instance:IsA("Terrain") then
        if Instance:IsA("BasePart") and (Instance.Transparency < 0.9 and Instance.LocalTransparencyModifier < 0.9) then
            return Instance.Color;
        end;

        return nil;
    end;

    local success, result = pcall(Instance.GetMaterialColor, Instance, p8.Material);

    if success then
        return result;
    end;

    return nil;
end;

function u1.On(p9) -- Line: 62
    -- upvalues: Get (copy), u1 (copy)
    return Get(p9, u1.Key) == true;
end;

function u1.Cast(p10, p11, p12, p13) -- Line: 66
    -- upvalues: u1 (copy), frame (copy), Get (copy), owner (copy), Players (copy), RayFilter (copy), look (copy)
    local v14 = p10:FindFirstChild(u1.From);
    local v15;

    if v14 and v14:IsA("ObjectValue") then
        v15 = v14.Value;
    else
        v15 = nil;
    end;

    if v15 and (p12 and p12[v15]) then
        v15 = p12[v15];
    end;

    local v16 = frame(v15 or p11.Parent);

    if not v16 then
        return nil;
    end;

    local v17 = Get(p10, u1.Key .. "_Direction");
    local v18 = typeof(v17) ~= "Vector3" and Vector3.new(0, -1, 0) or v17;

    if Get(p10, u1.Key .. "_Local") == true then
        v18 = v16:VectorToWorldSpace(v18);
    end;

    if v18.Magnitude < 0.001 then
        return nil;
    end;

    local Unit = v18.Unit;
    local v19 = { workspace:FindFirstChild("Live") };

    for _, v in p13 or {} do
        table.insert(v19, v);
    end;

    local v20 = owner(p11);

    if v20 then
        table.insert(v19, v20);
    end;

    local v21;

    if v15 then
        v21 = owner(v15);
    else
        v21 = nil;
    end;

    if v21 then
        table.insert(v19, v21);
    end;

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v19, v.Character);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = RayFilter.Type(p10, u1.Key);
    RaycastParams_new_ret.FilterDescendantsInstances = RayFilter.List(p10, u1.Key, v19);
    RaycastParams_new_ret.IgnoreWater = true;
    local v22 = v16.Position - Unit * 1;
    local Length = u1.Length;
    local v23 = Get(p10, u1.Key .. "_Length");

    if typeof(v23) == "number" and v23 == v23 then
        Length = v23;
    end;

    local v24 = math.clamp(Length, 0, 2000) + 1;

    for i = 1, 4 do
        local v25 = workspace:Raycast(v22, Unit * v24, RaycastParams_new_ret);

        if not v25 then
            return nil;
        end;

        local v26 = look(v25);

        if v26 then
            return v26;
        end;

        v24 = v24 - ((v25.Position - v22).Magnitude + 0.05);

        if v24 <= 0 then
            return nil;
        end;

        v22 = v25.Position + Unit * 0.05;
        local _ = i;
    end;

    return nil;
end;

function u1.Tint(p27, p28, p29) -- Line: 129
    local v30 = {};

    for _, v in p27.Keypoints do
        table.insert(v30, ColorSequenceKeypoint.new(v.Time, v.Value:Lerp(p28, p29)));
    end;

    return ColorSequence.new(v30);
end;

function u1.State(p31, p32, p33) -- Line: 137
    return {
        at = p31,
        map = p32,
        extras = p33
    };
end;

function u1.Step(p34, p35, p36, p37, p38, p39) -- Line: 141
    -- upvalues: u1 (copy), Get (copy)
    if not u1.On(p35) then
        if p34.painted then
            p34.painted = nil;
            p36.Color = p35.Color;
        end;

        return;
    end;

    if p34.castAt == nil or p38 and math.abs(p37 - p34.castAt) >= u1.Period then
        p34.castAt = p37;
        local v40 = u1.Cast(p35, p34.at, p34.map, p34.extras);

        if v40 ~= p34.color then
            p34.color = v40;
            p39 = true;
        end;
    end;

    local v41 = Get(p35, u1.Key .. "_Mix");
    local v42 = (typeof(v41) ~= "number" or v41 ~= v41) and 1 or v41;
    local math_clamp_ret = math.clamp(v42, 0, 1);

    if math_clamp_ret ~= p34.mix then
        p34.mix = math_clamp_ret;
        p39 = true;
    end;

    if not p39 and p34.painted ~= nil then
        return;
    end;

    local v43;

    if p34.color == nil then
        v43 = false;
    else
        v43 = math_clamp_ret > 0;
    end;

    if v43 then
        p36.Color = u1.Tint(p35.Color, p34.color, math_clamp_ret);
    elseif p34.painted then
        p36.Color = p35.Color;
    end;

    p34.painted = v43;
end;

return u1;