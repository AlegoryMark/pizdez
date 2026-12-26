-- ModuleScript: Checkpoints
-- Path: ReplicatedStorage/RaceGame/KartShared/Checkpoints

-- Decompiled with Potassium's decompiler.

local u1 = workspace:FindFirstChild("RaceWorld") or (game:GetService("ReplicatedStorage"):FindFirstChild("RaceWorld") or workspace:WaitForChild("RaceWorld"));
local Players = game:GetService("Players");
local u2 = {};
local u3 = nil;
local u4 = nil;

local function gateOf(p5, p6) -- Line: 17
    local v7 = {};

    for _, descendant in p5:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name == "Pole" then
            table.insert(v7, descendant);
        end;
    end;

    if #v7 < 2 then
        return nil;
    end;

    local v8 = v7[1];
    local v9 = v7[2];
    local v10 = (v9.Position - v8.Position) * Vector3.new(1, 0, 1);

    if v10.Magnitude < 1 then
        return nil;
    end;

    local math_min_ret = math.min(v8.Position.Y - v8.Size.Y / 2, v9.Position.Y - v9.Size.Y / 2);
    local math_max_ret = math.max(v8.Position.Y + v8.Size.Y / 2, v9.Position.Y + v9.Size.Y / 2);
    local v11 = (v8.Position + v9.Position) / 2;
    local Unit = v10.Unit;

    return {
        number = p6,
        middle = Vector3.new(v11.X, math_min_ret, v11.Z),
        across = Unit,
        normal = Unit:Cross(Vector3.new(0, 1, 0)).Unit,
        halfWidth = v10.Magnitude / 2,
        bottom = math_min_ret,
        top = math_max_ret
    };
end;

local u12 = (-1 / 0);

function u2.gates() -- Line: 48
    -- upvalues: u4 (ref), u3 (ref), u12 (ref), u1 (copy), gateOf (copy)
    local v13 = u4;

    if not (v13 and v13:IsDescendantOf(workspace)) then
        local os_clock_ret = os.clock();

        if u3 and (not v13 and os_clock_ret - u12 < 1) then
            return u3;
        end;

        u12 = os_clock_ret;
        v13 = u1:FindFirstChild("Race gates", true);
    end;

    if u3 and u4 == v13 then
        return u3;
    end;

    local v14 = {};

    if v13 then
        for _, child in v13:GetChildren() do
            local v15 = tonumber(string.match(child.Name, "^Checkpoint%s*(%d+)$"));

            if v15 then
                v15 = gateOf(child, v15);
            end;

            if v15 then
                table.insert(v14, v15);
            end;
        end;
    end;

    table.sort(v14, function(p16, p17) -- Line: 72
        return p16.number < p17.number;
    end);
    u3 = v14;
    u4 = v13;

    return v14;
end;

function u2.start() -- Line: 79
    -- upvalues: u1 (copy), u2 (copy)
    local v18 = u1:FindFirstChild("Start grid", true);

    if not v18 then
        return nil;
    end;

    local v19 = Vector3.new(0, 0, 0);
    local v20 = 0;
    local v21 = nil;
    local v22 = 0;

    for _, descendant in v18:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name == "Check" then
            v19 = v19 + descendant.Position;
            v20 = v20 + 1;
            v21 = v21 or descendant.CFrame.LookVector * Vector3.new(1, 0, 1);
        end;
    end;

    if v20 == 0 then
        return nil;
    end;

    local v23 = v19 / v20;
    local v24 = (not v21 or v21.Magnitude <= 0.01) and Vector3.new(1, 0, 0) or v21.Unit;
    local v25 = u2.gates()[1];

    if v25 and (v25.middle - v23):Dot(v24) < 0 then
        v24 = -v24;
    end;

    local Unit = v24:Cross(Vector3.new(0, 1, 0)).Unit;

    for _, descendant in v18:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name == "Check" then
            local v26 = (descendant.Position - v23):Dot(Unit);
            local v27 = math.abs(v26) + math.max(descendant.Size.X, descendant.Size.Z) / 2;
            v22 = math.max(v22, v27);
        end;
    end;

    return {
        number = 0,
        middle = v23,
        across = Unit,
        normal = v24,
        halfWidth = v22,
        bottom = v23.Y,
        top = v23.Y
    };
end;

function u2.crossed(p28, p29, p30) -- Line: 110
    local v31 = (p29 - p28.middle):Dot(p28.normal);
    local v32 = (p30 - p28.middle):Dot(p28.normal);

    if v31 < 0 == (v32 < 0) or v31 == v32 then
        return nil;
    end;

    local v33 = p29 + (p30 - p29) * (v31 / (v31 - v32));
    local v34 = (v33 - p28.middle):Dot(p28.across);

    if math.abs(v34) > p28.halfWidth + 4 then
        return nil;
    end;

    return v33.Y >= p28.bottom - 15 and v33.Y <= p28.top + 80 and (v32 > 0 and 1 or -1) or nil;
end;

local function groundUnder(p35) -- Line: 126
    -- upvalues: Players (copy)
    local v36 = {};
    local Karts = workspace:FindFirstChild("Karts");

    if Karts then
        table.insert(v36, Karts);
    end;

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v36, v.Character);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v36;
    RaycastParams_new_ret.RespectCanCollide = true;
    local v37 = workspace:Raycast(p35 + Vector3.new(0, 20, 0), Vector3.new(0, -160, 0), RaycastParams_new_ret);

    if v37 then
        v37 = v37.Position;
    end;

    return v37;
end;

function u2.spot(p38, p39, p40, p41) -- Line: 145
    -- upvalues: groundUnder (copy)
    local v42 = p38.middle + p39 * p41 + p38.across * p40;
    local v43 = groundUnder(v42);
    local v44;

    if v43 then
        v44 = v43.Y;
    else
        v44 = p38.middle.Y;
    end;

    local Vector3_new_ret = Vector3.new(v42.X, v44 + 0.85 + 0.6, v42.Z);

    return CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + p39);
end;

return u2;