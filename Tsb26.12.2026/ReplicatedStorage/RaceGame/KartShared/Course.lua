-- ModuleScript: Course
-- Path: ReplicatedStorage/RaceGame/KartShared/Course

-- Decompiled with Potassium's decompiler.

local u1 = workspace:FindFirstChild("RaceWorld") or (game:GetService("ReplicatedStorage"):FindFirstChild("RaceWorld") or workspace:WaitForChild("RaceWorld"));
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local u2 = {};
local u3 = nil;
local u4 = setmetatable({}, {
    __mode = "k"
});
local u5 = setmetatable({}, {
    __mode = "k"
});
local u6 = false;
local u7 = (-1 / 0);
local u8 = nil;
local u9 = nil;
local u10 = {};

local function trackerModel() -- Line: 26
    -- upvalues: u1 (copy)
    return u1:FindFirstChild("PositionTracker");
end;

local function partsOf(p11) -- Line: 30
    local Start = p11:FindFirstChild("Start");
    local End = p11:FindFirstChild("End");

    if not (Start and (End and (Start:IsA("BasePart") and End:IsA("BasePart")))) then
        return nil;
    end;

    local v12 = {};
    local Path = p11:FindFirstChild("Path");

    if Path then
        for _, child in Path:GetChildren() do
            if child:IsA("BasePart") and tonumber(child.Name) then
                table.insert(v12, child);
            end;
        end;

        table.sort(v12, function(p13, p14) -- Line: 43
            return tonumber(p13.Name) < tonumber(p14.Name);
        end);
    end;

    table.insert(v12, 1, Start);
    table.insert(v12, End);

    return v12;
end;

local function keyOf(p15) -- Line: 52
    local v16 = Vector3.new(0, 0, 0);

    for _, v in p15 do
        v16 = v16 + v.Position;
    end;

    return #p15 .. "|" .. tostring(v16);
end;

local function stale() -- Line: 60
    -- upvalues: u6 (ref)
    u6 = false;
end;

local function trackerChanged(p17) -- Line: 64
    -- upvalues: u6 (ref)
    if p17.Name == "PositionTracker" then
        u6 = false;
    end;
end;

u1.ChildAdded:Connect(trackerChanged);
u1.ChildRemoved:Connect(trackerChanged);

local function watch(p18) -- Line: 72
    -- upvalues: u8 (ref), u9 (ref), u10 (copy), stale (copy)
    local v19;

    if p18 then
        v19 = p18:FindFirstChild("Path");
    else
        v19 = p18;
    end;

    if p18 == u8 and v19 == u9 then
        return;
    end;

    for _, v in u10 do
        v:Disconnect();
    end;

    table.clear(u10);
    u8 = p18;
    u9 = v19;

    for _, v in { p18, v19 } do
        table.insert(u10, v.ChildAdded:Connect(stale));
        table.insert(u10, v.ChildRemoved:Connect(stale));
    end;
end;

local function current() -- Line: 88
    -- upvalues: u6 (ref), u7 (ref), u3 (ref), u1 (copy), watch (copy), partsOf (copy)
    local os_clock_ret = os.clock();

    if u6 and os_clock_ret - u7 < 1 then
        return u3;
    end;

    u6 = true;
    u7 = os_clock_ret;
    local PositionTracker = u1:FindFirstChild("PositionTracker");
    watch(PositionTracker);

    if not PositionTracker then
        u3 = nil;

        return nil;
    end;

    local v20 = partsOf(PositionTracker);

    if not v20 then
        u3 = nil;

        return nil;
    end;

    local v21 = Vector3.new(0, 0, 0);

    for _, v in v20 do
        v21 = v21 + v.Position;
    end;

    local v22 = #v20 .. "|" .. tostring(v21);
    local LapOut = PositionTracker:FindFirstChild("LapOut");
    local LapIn = PositionTracker:FindFirstChild("LapIn");

    if LapOut and LapIn then
        v22 = v22 .. "|" .. tostring(LapOut.CFrame) .. "|" .. tostring(LapIn.CFrame);
    else
        LapOut = nil;
        LapIn = nil;
    end;

    if u3 and (u3.model == PositionTracker and u3.key == v22) then
        return u3;
    end;

    local v23 = {};
    local v24 = {};
    local v25 = {};
    local v26 = { 0 };

    for i, v in v20 do
        v23[i] = v.Position;
        v24[i] = v:GetAttribute("Left") or 20;
        v25[i] = v:GetAttribute("Right") or 20;

        if i > 1 then
            v26[i] = v26[i - 1] + (v23[i] - v23[i - 1]).Magnitude;
        end;
    end;

    local v27 = {};

    for i = 1, #v23 - 1 do
        local v28 = v23[i];
        local v29 = v23[i + 1];
        local v30 = v29.X - v28.X;
        local v31 = v29.Z - v28.Z;
        local v32 = v30 * v30 + v31 * v31;
        v27[i] = {
            v28.X,
            v28.Y,
            v28.Z,
            v30,
            v29.Y - v28.Y,
            v31,
            v32 <= 1e-6 and 0 or 1 / v32
        };
        local _ = i;
    end;

    local v33 = {
        model = PositionTracker,
        key = v22,
        parts = v20,
        points = v23,
        along = v26,
        length = v26[#v26],
        left = v24,
        right = v25,
        legs = v27
    };

    if LapOut and #v23 >= 2 then
        local v34 = v23[#v23];
        local v35 = v23[1];
        local Unit = ((v34 - v23[#v23 - 1]) * Vector3.new(1, 0, 1)).Unit;
        local Unit2 = ((v23[2] - v35) * Vector3.new(1, 0, 1)).Unit;
        local CFrame2 = LapIn.CFrame;
        v33.outAt = LapOut.CFrame;
        v33.inAt = CFrame2;
        local length = v33.length;
        local v36 = ((LapOut.Position - v34) * Vector3.new(1, 0, 1)):Dot(Unit);
        v33.outAlong = length + math.max(v36, 1);
        local v37 = ((LapIn.Position - v35) * Vector3.new(1, 0, 1)):Dot(Unit2);
        v33.inAlong = math.min(v37, 0);
        v33.lapLength = v33.outAlong - v33.inAlong;
    end;

    u3 = v33;

    return v33;
end;

function u2.points() -- Line: 147
    -- upvalues: current (copy)
    local v38 = current();

    return not v38 and {} or v38.points;
end;

function u2.length() -- Line: 152
    -- upvalues: current (copy)
    local v39 = current();

    return not v39 and 0 or v39.length;
end;

function u2.laps() -- Line: 157
    -- upvalues: current (copy), KartConfig (copy)
    local v40 = current();

    return not (v40 and v40.lapLength) and 1 or math.max(KartConfig.RaceLaps, 1);
end;

function u2.lapEnds() -- Line: 162
    -- upvalues: current (copy)
    local v41 = current();

    if v41 and v41.lapLength then
        return v41.outAlong, v41.inAlong;
    end;

    return nil, nil;
end;

function u2.raceLength() -- Line: 170
    -- upvalues: current (copy), u2 (copy)
    local v42 = current();

    return not v42 and 0 or v42.length + (u2.laps() - 1) * (v42.lapLength or 0);
end;

function u2.total(p43, p44, p45) -- Line: 175
    -- upvalues: current (copy)
    local v46 = current();

    if not (v46 and (v46.lapLength and (p44 and p44 > 1))) then
        return p43;
    end;

    if v46.length / 2 < p43 and (p45 and workspace:GetServerTimeNow() - p45 < 2) then
        p43 = v46.inAlong;
    end;

    return p43 + (p44 - 1) * v46.lapLength;
end;

function u2.onward(p47) -- Line: 186
    -- upvalues: current (copy)
    local v48 = current();

    if not (v48 and v48.lapLength) then
        return nil, nil;
    end;

    local v49 = v48.points[#v48.points];
    local Position = v48.outAt.Position;

    return v49 + (Position - v49) * ((p47 - v48.length) / (v48.outAlong - v48.length)), ((Position - v49) * Vector3.new(1, 0, 1)).Unit;
end;

function u2.through(p50, p51) -- Line: 196
    -- upvalues: current (copy), KartConfig (copy)
    local v52 = current();

    if not (v52 and v52.lapLength) then
        return p50, p51;
    end;

    local v53 = v52.outAt:ToObjectSpace(p50);
    local math_clamp_ret = math.clamp(v53.X, -KartConfig.LapLane, KartConfig.LapLane);

    return v52.inAt * (CFrame.new(math_clamp_ret, v53.Y, 0) * v53.Rotation), v52.inAt:VectorToWorldSpace(v52.outAt:VectorToObjectSpace(p51));
end;

local function best(p54, p55, p56, p57) -- Line: 206
    local X = p55.X;
    local Y = p55.Y;
    local Z = p55.Z;
    local legs = p54.legs;
    local v58 = (1 / 0);
    local v59 = nil;
    local v60 = 0;

    for i = math.max(1, p56), math.min(#legs, p57) do
        local v61 = legs[i];
        local v62 = X - v61[1];
        local v63 = Z - v61[3];
        local v64 = v61[4];
        local v65 = v61[6];
        local v66 = (v62 * v64 + v63 * v65) * v61[7];
        local v67 = v66 < 0 and 0 or (v66 > 1 and 1 or v66);
        local v68 = v62 - v64 * v67;
        local v69 = v63 - v65 * v67;
        local v70 = math.abs(Y - v61[2] - v61[5] * v67) * 3;
        local v71;

        if v70 < v58 then
            local v72 = v70 + math.sqrt(v68 * v68 + v69 * v69);

            if v72 < v58 then
                v60 = v67;
                v59 = i;
                v58 = v72;
                v71 = v59;
                local v73 = v59;
                v59 = v71;
                v73 = v71;
            else
                v71 = i;
            end;
        else
            v71 = i;
        end;
    end;

    return v59, v60, v58;
end;

function u2.locate(p74, p75) -- Line: 229
    -- upvalues: current (copy), best (copy)
    local v76 = current();

    if not v76 or #v76.points < 2 then
        return nil, nil, nil, nil;
    end;

    local v77, v78, v79;

    if p75 then
        v77, v78, v79 = best(v76, p74, p75 - 4, p75 + 14);
    else
        v77 = nil;
        v79 = nil;
        v78 = nil;
    end;

    if not v77 or v79 > 60 then
        v77, v78, v79 = best(v76, p74, 1, #v76.points - 1);
    end;

    local v80 = v76.points[v77];
    local v81 = v76.points[v77 + 1];
    local v82 = (v81 - v80) * Vector3.new(1, 0, 1);
    local v83 = v82.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or v82.Unit;
    local v84 = v76.along[v77] + (v76.along[v77 + 1] - v76.along[v77]) * v78;

    if v77 == 1 and v78 <= 0 then
        v84 = ((p74 - v80) * Vector3.new(1, 0, 1)):Dot(v83);
    elseif v77 == #v76.points - 1 and v78 >= 1 then
        v84 = v76.length + ((p74 - v81) * Vector3.new(1, 0, 1)):Dot(v83);
    end;

    local v85 = v83:Cross(Vector3.new(0, 1, 0));

    return v84, v77, ((p74 - (v80 + (v81 - v80) * v78)) * Vector3.new(1, 0, 1)):Dot(v85), v79;
end;

function u2.progressOf(p86, p87) -- Line: 256
    -- upvalues: u2 (copy), u4 (copy), u5 (copy)
    local v88, v89, _, v90 = u2.locate(p87, u4[p86]);
    local v91 = u5[p86];
    local os_clock_ret = os.clock();

    if not v88 or v90 > 600 then
        if v91 and os_clock_ret - v91.at < 10 then
            return v91.along;
        end;

        return nil;
    end;

    u4[p86] = v89;

    if not v91 then
        u5[p86] = {
            along = v88,
            at = os_clock_ret
        };

        return v88;
    end;

    v91.along = v88;
    v91.at = os_clock_ret;

    return v88;
end;

function u2.sample(p92) -- Line: 272
    -- upvalues: current (copy)
    local v93 = current();

    if not v93 or #v93.points < 2 then
        return nil, nil, nil;
    end;

    local along = v93.along;
    local v94 = #v93.points - 1;
    local v95 = 1;

    while v95 < v94 do
        local v96 = (v95 + v94) // 2;

        if p92 <= along[v96 + 1] then
            v94 = v96;
        else
            v95 = v96 + 1;
        end;
    end;

    local v97 = v93.points[v95];
    local v98 = v93.points[v95 + 1];
    local v99 = v93.along[v95 + 1] - v93.along[v95];
    local v100 = v99 <= 1e-6 and 0 or math.clamp((p92 - v93.along[v95]) / v99, 0, 1);
    local v101 = (v98 - v97) * Vector3.new(1, 0, 1);

    return v97 + (v98 - v97) * v100, v101.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or v101.Unit, v95;
end;

function u2.widthAt(p102) -- Line: 297
    -- upvalues: current (copy)
    local v103 = current();

    if not v103 then
        return 20, 20;
    end;

    local math_clamp_ret = math.clamp(p102, 1, #v103.points);

    return v103.left[math_clamp_ret], v103.right[math_clamp_ret];
end;

function u2.under(p104) -- Line: 306
    -- upvalues: current (copy)
    local v105 = current();

    if not v105 or #v105.points < 2 then
        return nil;
    end;

    local X = p104.X;
    local Z = p104.Z;
    local points = v105.points;
    local v106 = nil;
    local v107 = (1 / 0);

    for i = 1, 2 do
        local v108 = i;

        for i2 = 1, #points - 1 do
            local v109 = points[i2];
            local v110 = points[i2 + 1];
            local v111 = v110.X - v109.X;
            local v112 = v110.Z - v109.Z;
            local v113 = v111 * v111 + v112 * v112;
            local v114 = v113 <= 1e-6 and 0 or math.clamp(((X - v109.X) * v111 + (Z - v109.Z) * v112) / v113, 0, 1);
            local v115 = X - v109.X - v111 * v114;
            local v116 = Z - v109.Z - v112 * v114;
            local math_sqrt_ret = math.sqrt(v115 * v115 + v116 * v116);
            local v117;

            if v108 == 1 then
                v107 = math.min(v107, math_sqrt_ret);
                v117 = i2;
            elseif math_sqrt_ret <= v107 + 15 then
                local v118 = v109.Y + (v110.Y - v109.Y) * v114;

                if v106 then
                    v106 = math.min(v106, v118);
                    v117 = i2;
                else
                    v106 = v118;
                    v117 = i2;
                end;
            else
                v117 = i2;
            end;
        end;

        if v107 > 250 then
            return nil;
        end;
    end;

    return v106 - p104.Y;
end;

function u2.hide() -- Line: 336
    -- upvalues: u1 (copy)
    local PositionTracker = u1:FindFirstChild("PositionTracker");

    if not PositionTracker then
        return;
    end;

    for _, descendant in PositionTracker:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 1;
        end;
    end;
end;

return u2;