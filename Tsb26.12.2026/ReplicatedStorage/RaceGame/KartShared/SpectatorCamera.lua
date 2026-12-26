-- ModuleScript: SpectatorCamera
-- Path: ReplicatedStorage/RaceGame/KartShared/SpectatorCamera

-- Decompiled with Potassium's decompiler.

local u1 = workspace:FindFirstChild("RaceWorld") or (game:GetService("ReplicatedStorage"):FindFirstChild("RaceWorld") or workspace:WaitForChild("RaceWorld"));
local Players = game:GetService("Players");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local RunService = game:GetService("RunService");
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local Course = require(script.Parent:WaitForChild("Course"));
local Targeting = require(script.Parent:WaitForChild("Targeting"));
local RaceStandings = RaceGame:WaitForChild("RaceStandings");
local Karts = workspace:WaitForChild("Karts");
local LocalPlayer = Players.LocalPlayer;
local Random_new_ret = Random.new();
local u2 = setmetatable({}, {
    __mode = "k"
});

local function isMarker(p3) -- Line: 84
    local Parent = p3.Parent;
    local v4 = p3:IsA("BasePart");

    if v4 then
        if Parent == nil or Parent.Parent == nil then
            v4 = false;
        else
            v4 = Parent.Parent.Name == "Spectator shots";
        end;
    end;

    return v4;
end;

local function hideMarker(p5) -- Line: 88
    local Parent = p5.Parent;
    local v6 = p5:IsA("BasePart");

    if v6 then
        if Parent == nil or Parent.Parent == nil then
            v6 = false;
        else
            v6 = Parent.Parent.Name == "Spectator shots";
        end;
    end;

    if v6 then
        p5.LocalTransparencyModifier = 1;
    end;
end;

local v7 = u1:FindFirstChild("Spectator shots", true);
local u8 = {};
local u9 = {};
local u10 = { {
        name = "behind",
        up = 25,
        ahead = { -64, -88 },
        side = { 18, 12 }
    }, {
        name = "front",
        up = 24,
        ahead = { 102, 70 },
        side = { 20, 14 }
    }, {
        name = "front side",
        up = 26,
        ahead = { 64, 44 },
        side = { 54, 54 }
    }, {
        name = "back side",
        up = 26,
        ahead = { -62, -42 },
        side = { 54, 54 }
    }, {
        name = "side",
        up = 26,
        ahead = { -14, 14 },
        side = { 82, 82 }
    } };
local u11 = { 0, 18 };
local u12 = 0;
local u13 = {};
local u14 = { 1, 0.7, 0.5 };
local u15 = { {
        back = 74,
        up = 27,
        spread = 80
    }, {
        back = 74,
        up = 40,
        spread = 80
    }, {
        back = 66,
        up = 27,
        spread = 45
    }, {
        back = 60,
        up = 19,
        spread = 60
    }, {
        back = 52,
        up = 14,
        spread = 40
    }, {
        back = 74,
        up = 58,
        spread = 60
    } };

for _, v in not v7 and {} or v7:GetDescendants() do
    local Parent = v.Parent;
    local v16 = v:IsA("BasePart");

    if v16 then
        if Parent == nil or Parent.Parent == nil then
            v16 = false;
        else
            v16 = Parent.Parent.Name == "Spectator shots";
        end;
    end;

    if v16 then
        v.LocalTransparencyModifier = 1;
    end;
end;

local function isParked(p17, p18) -- Line: 120
    -- upvalues: u8 (copy)
    local os_clock_ret = os.clock();
    local Position = p18.Position;
    local v19 = u8[p17];

    if v19 then
        if (Position - v19.at).Magnitude > 16 then
            v19.at = Position;
            v19.since = os_clock_ret;
        end;
    else
        v19 = {
            at = Position
        };
        local v20;

        if p18.AssemblyLinearVelocity.Magnitude < 3 then
            v20 = os_clock_ret - 1.5;
        else
            v20 = os_clock_ret;
        end;

        v19.since = v20;
        u8[p17] = v19;
    end;

    return os_clock_ret - v19.since >= 1.5;
end;

local function courseAt(p21, p22) -- Line: 160
    -- upvalues: Course (copy)
    local v23, v24 = Course.sample(p21);
    local v25 = p21 - Course.length();

    if v25 > 0 and p22 then
        local v26, v27 = Course.onward(Course.length() + math.min(v25, p22));

        return v26, v27;
    end;

    if v25 > 0 then
        return v23 + v24 * math.min(v25, 60), v24;
    end;

    if p21 < 0 then
        local v28 = select(2, Course.lapEnds()) or -60;
        v23 = v23 + v24 * math.max(p21, v28);
    end;

    return v23, v24;
end;

local function speedOf(p29) -- Line: 173
    return math.clamp((p29.root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude, 70, 125);
end;

local function staysFor(p30) -- Line: 177
    -- upvalues: Course (copy)
    return (not p30.past or p30.parked) and (1 / 0) or (Course.length() + p30.past - 12 - p30.along) / math.clamp((p30.root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude, 70, 125);
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
local OverlapParams_new_ret = OverlapParams.new();
OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
local RaycastParams_new_ret2 = RaycastParams.new();
RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
local u31 = {};

local function inTheWay(p32, p33, p34) -- Line: 226
    -- upvalues: RaycastParams_new_ret (copy), u31 (copy)
    for i = 1, 40 do
        local v35;

        if p34 then
            v35 = workspace:Spherecast(p32, p34, p33, RaycastParams_new_ret);
        else
            v35 = workspace:Raycast(p32, p33, RaycastParams_new_ret);
        end;

        if not v35 or v35.Instance.Transparency < 0.5 then
            return v35;
        end;

        table.insert(u31, v35.Instance);
        RaycastParams_new_ret:AddToFilter(v35.Instance);
        local _ = i;
    end;

    return nil;
end;

local function clearBetween(p36, p37) -- Line: 238
    -- upvalues: inTheWay (copy)
    return inTheWay(p36, p37 - p36) == nil;
end;

local u38 = { Vector3.new(1, 0, 0), Vector3.new(-1, -0, -0), Vector3.new(0, 1, 0), Vector3.new(-0, -1, -0), Vector3.new(0, 0, 1), Vector3.new(-0, -0, -1) };
local u39 = {};

local function getMapShots() -- Line: 100
    -- upvalues: u1 (copy)
    local v40 = u1:FindFirstChild("Spectator shots", true);
    local v41 = {};

    for _, v in not v40 and {} or v40:GetChildren() do
        local From = v:FindFirstChild("From");
        local To = v:FindFirstChild("To");

        if From and (To and (From:IsA("BasePart") and To:IsA("BasePart"))) then
            local v42 = {
                last = (-1 / 0),
                order = tonumber(v.Name) or (1 / 0),
                from = From.CFrame,
                to = To.CFrame,
                fovFrom = From:GetAttribute("Fov") or 60,
                fovTo = To:GetAttribute("Fov") or 60
            };
            table.insert(v41, v42);
        end;
    end;

    table.sort(v41, function(p43, p44) -- Line: 114
        return p43.order < p44.order;
    end);

    return v41;
end;

local function stillRacing(p45) -- Line: 132
    -- upvalues: RaceStandings (copy), LocalPlayer (copy), Course (copy), Targeting (copy), u2 (copy), isParked (copy)
    local v46 = {};

    for _, child in RaceStandings:GetChildren() do
        local Attribute = child:GetAttribute("UserId");

        if Attribute and Attribute ~= LocalPlayer.UserId and child:GetAttribute("Finished") ~= nil == (p45 == true) then
            v46[Attribute] = true;
        end;
    end;

    local v47 = Course.laps();
    local v48 = Course.lapEnds();
    local v49 = {};

    for _, v in Targeting.racers() do
        local v50 = Targeting.userIdOf(v);
        local v51 = Targeting.rootOf(v);

        if v51 and (v50 and v46[v50]) then
            local v52, v53, v54 = Course.locate(v51.Position, u2[v]);

            if v52 then
                u2[v] = v53;
                local v55 = {
                    id = v50,
                    kart = v,
                    root = v51,
                    along = v52,
                    across = v54,
                    bot = Targeting.isBot(v)
                };
                local v56;

                if p45 or (v:GetAttribute("Lap") or 1) >= v47 then
                    v56 = nil;
                else
                    v56 = v48 - Course.length();
                end;

                v55.past = v56;
                v55.off = v:HasTag("SledWrecked") or (v:GetAttribute("GapFall") and true or false);
                v55.parked = isParked(v50, v51);
                table.insert(v49, v55);
            end;
        end;
    end;

    return v49;
end;

local function routeOf(p57, p58) -- Line: 181
    -- upvalues: Course (copy), courseAt (copy)
    if p57.parked then
        return table.create(13, p57.root.Position + Vector3.new(0, 1, 0));
    end;

    local math_clamp_ret = math.clamp((p57.root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude, 70, 125);
    local v59 = (not p57.past or p57.parked) and (1 / 0) or (Course.length() + p57.past - 12 - p57.along) / math.clamp((p57.root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude, 70, 125);
    local v60 = {};

    for i = 0, 12 do
        local v61;

        if v59 < p58 * i / 12 then
            v60[i + 1] = Vector3.new(0, 100000, 0);
            v61 = i;
        else
            local v62, v63 = courseAt(p57.along + math_clamp_ret * p58 * i / 12, p57.past);
            v60[i + 1] = v62 + v63:Cross(Vector3.new(0, 1, 0)) * (p57.across * (1 - i / 12)) + Vector3.new(0, 3, 0);
            v61 = i;
        end;
    end;

    return v60;
end;

local function inside(p64, p65) -- Line: 243
    -- upvalues: RaycastParams_new_ret2 (copy), u38 (copy)
    if p64:IsA("Part") and p64.Shape == Enum.PartType.Block then
        return true;
    end;

    RaycastParams_new_ret2.FilterDescendantsInstances = { p64 };

    for _, v in u38 do
        local v66 = v * (p64.Size.Magnitude + 5);

        if workspace:Raycast(p65 + v66, -v66, RaycastParams_new_ret2) and not workspace:Raycast(p65, v66, RaycastParams_new_ret2) then
            return true;
        end;
    end;

    return false;
end;

local function lookAgain() -- Line: 207
    -- upvalues: Karts (copy), u1 (copy), u31 (copy), Players (copy), RaycastParams_new_ret (copy), OverlapParams_new_ret (copy)
    local v67 = { Karts, workspace.CurrentCamera, u1:FindFirstChild("PositionTracker") };

    for i = #u31, 1, -1 do
        local v68 = u31[i];
        local v69;

        if v68:IsDescendantOf(workspace) and v68.Transparency >= 0.5 then
            table.insert(v67, v68);
            v69 = i;
        else
            table.remove(u31, i);
            v69 = i;
        end;
    end;

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v67, v.Character);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v67;
    OverlapParams_new_ret.FilterDescendantsInstances = v67;
end;

for i = -1, 1 do
    local v70 = i;

    for i2 = -1, 1 do
        if v70 == 0 then
            local _ = i2 == 0;
        end;

        local Unit = Vector3.new(v70, i2, -1).Unit;
        table.insert(u39, Unit);

        if v70 ~= 0 or i2 ~= 0 then
            local Unit2 = Vector3.new(v70, i2, 0).Unit;
            table.insert(u39, Unit2);
        end;

        if v70 == 0 then
            local _ = i2 == 0;
        end;

        local Unit2 = Vector3.new(v70, i2, 1).Unit;
        table.insert(u39, Unit2);
        local _ = i2;
    end;
end;

local function roomAt(p71) -- Line: 266
    -- upvalues: u39 (copy), inTheWay (copy), OverlapParams_new_ret (copy), inside (copy)
    for _, v in u39 do
        if inTheWay(p71, v * 5) then
            return false;
        end;
    end;

    for _, v in workspace:GetPartBoundsInRadius(p71, 0.5, OverlapParams_new_ret) do
        if v.Transparency < 0.5 and inside(v, p71) then
            return false;
        end;
    end;

    return true;
end;

local function roomAlong(p72, p73) -- Line: 280
    -- upvalues: inTheWay (copy)
    local v74 = inTheWay(p72, p73, 5);
    local v75 = inTheWay(p72, p73, 2);
    local v76 = inTheWay(p72, p73);
    local v77 = not v74 and (1 / 0) or v74.Distance;
    local v78 = not v75 and (1 / 0) or v75.Distance;
    local v79 = not v76 and (1 / 0) or math.max(v76.Distance - 2, 0);

    return math.min(v77, v78, v79, p73.Magnitude);
end;

local function halfScreen(p80) -- Line: 290
    local ViewportSize = workspace.CurrentCamera.ViewportSize;
    local v81 = math.rad(p80) / 2;
    local math_tan_ret = math.tan(v81);

    return math_tan_ret * ViewportSize.X / math.max(ViewportSize.Y, 1), math_tan_ret;
end;

local function onScreen(p82, p83, p84, p85, p86) -- Line: 296
    local v87 = p82:PointToObjectSpace(p84);
    local ViewportSize = workspace.CurrentCamera.ViewportSize;
    local v88 = math.rad(p83) / 2;
    local math_tan_ret = math.tan(v88);
    local v89 = math_tan_ret * ViewportSize.X / math.max(ViewportSize.Y, 1);
    local v90;

    if v87.Z < -10 and (-v87.Z < p86 and math.abs(v87.X) < -v87.Z * v89 * p85) then
        v90 = math.abs(v87.Y) < -v87.Z * math_tan_ret * p85;
    else
        v90 = false;
    end;

    return v90;
end;

local function smoothDamp(p91, p92, p93, p94, p95) -- Line: 302
    local v96 = 2 / p94;
    local v97 = v96 * p95;
    local v98 = 1 / (1 + v97 + 0.48 * v97 * v97 + 0.235 * v97 * v97 * v97);
    local v99 = p91 - p93;
    local v100 = (p92 + v96 * v99) * p95;

    return p93 + (v99 + v100) * v98, (p92 - v96 * v100) * v98;
end;

local function turnTo(p101, p102, p103, p104) -- Line: 311
    local v105 = 3.6363636363636362 * p104;
    local v106 = 1 / (1 + v105 + 0.48 * v105 * v105 + 0.235 * v105 * v105 * v105);
    local v107 = p101 - p103;
    local v108 = (p102 + 3.6363636363636362 * v107) * p104;

    return p101 + math.clamp(p103 + (v107 + v108) * v106 - p101, -0.3490658503988659 * p104, 0.3490658503988659 * p104), math.clamp((p102 - 3.6363636363636362 * v108) * v106, -0.3490658503988659, 0.3490658503988659);
end;

local function turnFor(p109, p110, p111, p112) -- Line: 317
    local v113 = (CFrame.new(p109) * CFrame.Angles(0, p110, 0)):PointToObjectSpace(p112);
    local math_atan2_ret = math.atan2(-v113.X, -v113.Z);
    local Y = v113.Y;
    local math_sqrt_ret = math.sqrt(v113.X * v113.X + v113.Z * v113.Z);
    local v114 = math.atan2(Y, math_sqrt_ret) - p111;
    local ViewportSize = workspace.CurrentCamera.ViewportSize;
    local v115 = 0.5773502691896257 * ViewportSize.X / math.max(ViewportSize.Y, 1);
    local v116 = math.atan(v115) * 0.38;

    return math_atan2_ret - math.clamp(math_atan2_ret, -v116, v116), v114 - math.clamp(v114, -0.22689280275926285, 0.13962634015954636);
end;

local function facing(p117, p118, p119) -- Line: 325
    return CFrame.new(p117) * CFrame.Angles(0, p118, 0) * CFrame.Angles(p119, 0, 0);
end;

local function mapShot(u120) -- Line: 329
    -- upvalues: u12 (ref)
    u120.last = u12;

    return {
        kind = "map",

        at = function(p121) -- Line: 333, Name: at
            -- upvalues: u120 (copy)
            return u120.from:Lerp(u120.to, p121), u120.fovFrom + (u120.fovTo - u120.fovFrom) * p121;
        end
    };
end;

local function mapShotWorks(p122, p123) -- Line: 339
    -- upvalues: onScreen (copy), inTheWay (copy)
    for i = 0, 12 do
        local v124 = i / 12;
        local v125 = p122.from:Lerp(p122.to, v124);
        local v126 = p122.fovFrom + (p122.fovTo - p122.fovFrom) * v124;
        local v127 = i;
        local v128 = false;

        for _, v in p123 do
            local v129 = v[v127 + 1];

            if onScreen(v125, v126, v129, 0.85, 240) and inTheWay(v129, v125.Position - v129) == nil then
                v128 = true;
                break;
            end;
        end;

        if not v128 then
            return false;
        end;
    end;

    return true;
end;

local function lineFor(p130, p131, p132, p133, p134) -- Line: 359
    -- upvalues: Course (copy), turnFor (copy), roomAt (copy), roomAlong (copy), inTheWay (copy)
    local v135 = p130[1];
    local v136 = p130[#p130];
    local v137 = (v136 - v135) * Vector3.new(1, 0, 1);
    local math_max_ret = math.max(v137.Magnitude, 40);
    local v138;

    if v137.Magnitude > 5 then
        v138 = v137.Unit;
    else
        v138 = select(2, Course.sample(Course.locate(v135)));
    end;

    local v139 = v138:Cross(Vector3.new(0, 1, 0));
    local v140 = 0;

    for _, v in p130 do
        v140 = v140 + (v - v135):Dot(v139) / #p130;
    end;

    local v141 = Vector3.new(0, 1, 0) * (p131.up + p133 - 3);
    local v142 = v135 + v138 * p131.ahead[1] + v139 * (p131.side[1] * p132 + v140) + v141;
    local v143 = v135 + v138 * (math_max_ret + p131.ahead[2]) + v139 * (p131.side[2] * p132 + v140) + Vector3.new(0, 1, 0) * (v136.Y - v135.Y) + v141;
    local v144 = Vector3.new(0, 0, 0);
    local v145 = {};

    for i, v in p130 do
        local v146 = (v - v135):Dot(v138) / math_max_ret;
        v145[i] = v142 + (v143 - v142) * v146;
        v144 = v144 + (v + Vector3.new(0, 8, 0) - v145[i]).Unit;
    end;

    if v144.Magnitude < 1 then
        return nil;
    end;

    local Unit = v144.Unit;
    local math_atan2_ret = math.atan2(-Unit.X, -Unit.Z);
    local math_asin_ret = math.asin(Unit.Y);
    local v147 = nil;
    local v148 = 0;
    local v149 = 0;

    for i, v in p130 do
        local v150 = v145[i];
        local Magnitude = (v - v150).Magnitude;

        if Magnitude < 34 or Magnitude > 190 then
            return nil;
        end;

        local v151, v152 = turnFor(v150, math_atan2_ret, math_asin_ret, v);
        local math_deg_ret = math.deg(v151);

        if math.abs(math_deg_ret) > 26 then
            return nil;
        end;

        local math_deg_ret2 = math.deg(v152);

        if math.abs(math_deg_ret2) > 26 or v147 and math.abs(math_deg_ret - v147) > 13 * p134 / 12 then
            return nil;
        end;

        local math_abs_ret = math.abs(math_deg_ret);
        local math_deg_ret3 = math.deg(v152);
        local math_abs_ret2 = math.abs(math_deg_ret3);
        v148 = math.max(v148, math_abs_ret, math_abs_ret2);
        v147 = math_deg_ret;
    end;

    local v153 = v143 - v142;

    if not roomAt(v145[1]) then
        return nil;
    end;

    local v154 = v153.Unit * math.min(v153.Magnitude * 1.4, 1000);
    local v155 = roomAlong(v145[1], v154) / v153.Magnitude;

    if v155 < 1.08 then
        return nil;
    end;

    for i, v in p130 do
        local v156 = v145[i];

        if inTheWay(v, v156 + (v156 - v).Unit * 4 - v) ~= nil then
            v149 = v149 + 1;

            if v149 > 1 then
                return nil;
            end;
        end;

        if inTheWay(v156, Vector3.new(-0, -9, -0)) then
            return nil;
        end;
    end;

    local v157 = {
        least = 0,
        kind = p131.name,
        from = v142,
        to = v143,
        first = v135,
        way = v138,
        length = math_max_ret,
        yaw = math_atan2_ret,
        pitch = math_asin_ret,
        most = v155
    };
    local v158 = -math.deg(math_asin_ret) - 17;
    v157.score = -v148 * 0.6 - p133 * 0.35 - v149 * 14 - math.max(v158, 0) * 1.5 + math.min(v155 - 1, 0.3999999999999999) * 25;

    return v157;
end;

local function lineShot(p159, u160) -- Line: 431
    -- upvalues: KartConfig (copy), turnFor (copy)
    local root = p159.root;
    local Position = root.Position;
    local u161 = (Position - u160.first):Dot(u160.way) / u160.length;
    local u162 = root.AssemblyLinearVelocity:Dot(u160.way) / u160.length;
    local u163 = nil;
    local u164 = nil;
    local u165 = 0;
    local u166 = 0;
    local u167 = {
        kind = u160.kind,
        racer = p159
    };
    local u168 = false;

    function u167.step(p169) -- Line: 439
        -- upvalues: root (copy), u168 (ref), Position (ref), u162 (ref), u160 (copy), u161 (ref), u167 (copy), KartConfig (ref), turnFor (ref), u163 (ref), u164 (ref), u165 (ref), u166 (ref)
        local v170 = Vector3.new(0, 0, 0);

        if root:IsDescendantOf(workspace) and not u168 then
            u168 = (root.Position - Position).Magnitude > 150;

            if not u168 then
                v170 = root.AssemblyLinearVelocity;
                Position = root.Position;
            end;
        end;

        u162 = u162 + (v170:Dot(u160.way) / u160.length - u162) * (1 - math.exp(-5 * p169));
        u161 = u161 + u162 * p169;
        u161 = u161 + ((Position - u160.first):Dot(u160.way) / u160.length - u161) * (1 - math.exp(-1.6 * p169));
        u167.gone = u168;
        u167.over = u168 or u161 + u162 * (KartConfig.SpectateCut / 2 + 0.3) > u160.most;
        u161 = math.clamp(u161, u160.least, u160.most);
        local v171 = u160.from + (u160.to - u160.from) * u161;
        local v172, v173 = turnFor(v171, u160.yaw, u160.pitch, Position);

        if not u163 then
            u163 = v172;
            u164 = v173;
        end;

        local v174 = u163;
        local v175 = u165;
        local v176 = 3.6363636363636362 * p169;
        local v177 = 1 / (1 + v176 + 0.48 * v176 * v176 + 0.235 * v176 * v176 * v176);
        local v178 = v174 - v172;
        local v179 = (v175 + 3.6363636363636362 * v178) * p169;
        local v180 = v174 + math.clamp(v172 + (v178 + v179) * v177 - v174, -0.3490658503988659 * p169, 0.3490658503988659 * p169);
        local math_clamp_ret = math.clamp((v175 - 3.6363636363636362 * v179) * v177, -0.3490658503988659, 0.3490658503988659);
        u163 = v180;
        u165 = math_clamp_ret;
        local v181 = u164;
        local v182 = u166;
        local v183 = 3.6363636363636362 * p169;
        local v184 = 1 / (1 + v183 + 0.48 * v183 * v183 + 0.235 * v183 * v183 * v183);
        local v185 = v181 - v173;
        local v186 = (v182 + 3.6363636363636362 * v185) * p169;
        local v187 = v181 + math.clamp(v173 + (v185 + v186) * v184 - v181, -0.3490658503988659 * p169, 0.3490658503988659 * p169);
        local math_clamp_ret2 = math.clamp((v182 - 3.6363636363636362 * v186) * v184, -0.3490658503988659, 0.3490658503988659);
        u164 = v187;
        u166 = math_clamp_ret2;
        local v188 = u160.yaw + u163;
        local v189 = u160.pitch + u164;

        return CFrame.new(v171) * CFrame.Angles(0, v188, 0) * CFrame.Angles(v189, 0, 0), 60;
    end;

    return u167;
end;

local function smoothCourse(p190, p191, p192) -- Line: 465
    -- upvalues: courseAt (copy)
    local v193 = Vector3.new(0, 0, 0);

    for i = -2, 2 do
        v193 = v193 + courseAt(p190 + i * p191 / 2, p192);
        local _ = i;
    end;

    return v193 / 5;
end;

local function trailFor(u194, p195) -- Line: 473
    -- upvalues: routeOf (copy), Course (copy), u15 (copy), smoothCourse (copy), roomAt (copy), roomAlong (copy), KartConfig (copy), inTheWay (copy)
    local v196 = u194.parked and 0 or math.clamp((u194.root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude, 70, 125);
    local v197 = routeOf(u194, p195);
    local v198 = (not u194.past or u194.parked) and (1 / 0) or (Course.length() + u194.past - 12 - u194.along) / math.clamp((u194.root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude, 70, 125);
    local v199 = nil;

    for _, v in u15 do
        local u200 = u194.along - v.back;

        local function placeAt(p201) -- Line: 480
            -- upvalues: smoothCourse (ref), u200 (copy), v (copy), u194 (copy)
            return smoothCourse(u200 + p201, v.spread, u194.past) + Vector3.new(0, 1, 0) * v.up;
        end;

        local v202 = 0;
        local v203 = smoothCourse(u200 + 0, v.spread, u194.past) + Vector3.new(0, 1, 0) * v.up;
        local v204;

        if roomAt(v203) then
            v204 = v;

            while v202 < math.max(v196 * p195 * 1.4, 16) do
                local v205 = smoothCourse(u200 + (v202 + 20), v204.spread, u194.past) + Vector3.new(0, 1, 0) * v204.up;
                local v206 = v205 - v203;
                local v207 = roomAlong(v203, v206) / math.max(v206.Magnitude, 0.1);
                v202 = v202 + math.min(v207, 1) * 20;

                if v207 < 0.999 then
                    break;
                end;

                v203 = v205;
            end;
        else
            v204 = v;
        end;

        local v208;

        if u194.parked then
            v208 = v202 <= 0 and 0 or p195;
        else
            v208 = math.min(v202 / v196 - KartConfig.SpectateCut / 2 - 0.3, v198, p195);
        end;

        local v209 = 0;

        for i, v2 in v197 do
            local v210 = p195 * (i - 1) / 12;

            if v208 < v210 then
                break;
            end;

            if inTheWay(v2, smoothCourse(u200 + v196 * v210, v204.spread, u194.past) + Vector3.new(0, 1, 0) * v204.up - v2) ~= nil then
                v209 = v209 + 1;

                if v209 > 1 then
                    v208 = v210 - p195 / 12;
                    break;
                end;
            end;
        end;

        v199 = (not v199 or v199.lasts + 0.4 < v208) and {
            back = v204.back,
            up = v204.up,
            spread = v204.spread,
            lasts = v208,
            most = u200 + v202
        } or v199;

        if math.min(p195, v198) <= v208 then
            break;
        end;
    end;

    return v199;
end;

local function trailShot(u211, u212) -- Line: 522
    -- upvalues: KartConfig (copy), Course (copy), u2 (copy), smoothCourse (copy)
    local root = u211.root;
    local along = u211.along;
    local math_max_ret = math.max((root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude, 0);
    local u213 = {
        kind = "trail",
        racer = u211,
        time = math.clamp(u212.lasts, 1.5, KartConfig.SpectateShotTime)
    };
    local u214 = false;

    function u213.step(p215) -- Line: 528
        -- upvalues: root (copy), u214 (ref), Course (ref), u2 (ref), u211 (copy), along (ref), math_max_ret (ref), u212 (copy), u213 (copy), KartConfig (ref), smoothCourse (ref)
        if root:IsDescendantOf(workspace) and not u214 then
            local v216, v217 = Course.locate(root.Position, u2[u211.kart]);
            local v218;

            if v216 == nil then
                v218 = false;
            else
                v218 = math.abs(v216 - along) > 150;
            end;

            u214 = v218;

            if v216 and not u214 then
                u2[u211.kart] = v217;
                math_max_ret = math_max_ret + ((root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude - math_max_ret) * (1 - math.exp(-5 * p215));
                along = along + math_max_ret * p215;
                along = along + (v216 - along) * (1 - math.exp(-1.6 * p215));
            end;
        end;

        local v219 = along - u212.back;
        u213.gone = u214;
        u213.over = u214 or v219 + math_max_ret * (KartConfig.SpectateCut / 2 + 0.3) > u212.most;
        local v220 = smoothCourse(math.min(v219, u212.most), u212.spread, u211.past) + Vector3.new(0, 1, 0) * u212.up;

        return CFrame.lookAt(v220, smoothCourse(along + 26, 110, u211.past) + Vector3.new(0, 8, 0)), 60;
    end;

    return u213;
end;

local function restedShot(p221) -- Line: 548
    -- upvalues: u12 (ref)
    local u222 = nil;

    for _, v in p221 do
        if not u222 or v.last < u222.last then
            u222 = v;
        end;
    end;

    if u222 then
        u222.last = u12;
        u222 = {
            kind = "map",

            at = function(p223) -- Line: 333, Name: at
                -- upvalues: u222 (copy)
                return u222.from:Lerp(u222.to, p223), u222.fovFrom + (u222.fovTo - u222.fovFrom) * p223;
            end
        };
    end;

    return u222;
end;

local u224 = nil;

local function bestLine(p225, p226) -- Line: 560
    -- upvalues: u10 (copy), u11 (copy), lineFor (copy), u224 (ref), Random_new_ret (copy)
    local v227 = nil;

    for _, v in u10 do
        local v228 = v;

        for _, v2 in u11 do
            local v229 = v2;

            for i = -1, 1, 2 do
                local v230 = lineFor(p225, v228, i, v229, p226);
                local v231;

                if v230 then
                    v230.score = v230.score + ((v228.name == u224 and 0 or 9) + Random_new_ret:NextNumber(0, 5));

                    if v227 and v230.score <= v227.score then
                        v231 = i;
                    else
                        v227 = v230;
                        v231 = i;
                    end;
                else
                    v231 = i;
                end;
            end;
        end;
    end;

    return v227;
end;

local function nextShot(p232) -- Line: 578
    -- upvalues: u12 (ref), lookAgain (copy), KartConfig (copy), stillRacing (copy), u224 (ref), mapShotWorks (copy), routeOf (copy), u13 (copy), Course (copy), Random_new_ret (copy), u14 (copy), bestLine (copy), lineShot (copy), trailFor (copy), trailShot (copy)
    u12 = u12 + 1;
    lookAgain();
    local SpectateShotTime = KartConfig.SpectateShotTime;
    local v233 = stillRacing();

    if #v233 == 0 then
        u224 = "map";
        local v234 = {};

        for i, v in stillRacing(true) do
            v234[i] = table.create(13, v.root.Position + Vector3.new(0, 1, 0));
        end;

        for _, v in p232 do
            if #v234 > 0 and mapShotWorks(v, v234) then
                v.last = u12;

                return {
                    kind = "map",

                    at = function(p235) -- Line: 333, Name: at
                        -- upvalues: v (copy)
                        return v.from:Lerp(v.to, p235), v.fovFrom + (v.fovTo - v.fovFrom) * p235;
                    end
                };
            end;
        end;

        local u236 = nil;

        for _, v in p232 do
            if not u236 or v.last < u236.last then
                u236 = v;
            end;
        end;

        if u236 then
            u236.last = u12;
            u236 = {
                kind = "map",

                at = function(p237) -- Line: 333, Name: at
                    -- upvalues: u236 (copy)
                    return u236.from:Lerp(u236.to, p237), u236.fovFrom + (u236.fovTo - u236.fovFrom) * p237;
                end
            };
        end;

        return u236;
    end;

    local v238 = {};

    for _, v in v233 do
        if not (v.parked or v.off) then
            table.insert(v238, v);
        end;
    end;

    if #v238 > 0 then
        v233 = v238;
    end;

    if u224 ~= "map" and #v238 > 0 then
        local v239 = {};

        for i, v in v233 do
            v239[i] = routeOf(v, SpectateShotTime);
        end;

        local math_min_ret = math.min(2, #p232 - 1);

        for _, v in p232 do
            if math_min_ret < u12 - v.last and mapShotWorks(v, v239) then
                u224 = "map";
                v.last = u12;

                return {
                    kind = "map",

                    at = function(p240) -- Line: 333, Name: at
                        -- upvalues: v (copy)
                        return v.from:Lerp(v.to, p240), v.fovFrom + (v.fovTo - v.fovFrom) * p240;
                    end
                };
            end;
        end;
    end;

    for _, v in v233 do
        local v241 = v;
        local v242 = 0;

        for _, v2 in v233 do
            if v2 ~= v241 and math.abs(v2.along - v241.along) < 110 then
                v242 = v242 + 1;
            end;
        end;

        v241.score = math.min(u12 - (u13[v241.id] or (-1 / 0)), 12) * 2 + math.min(v242, 3) + (v241.bot and 0 or 2) - (v241.off and 40 or 0) - (((not v241.past or v241.parked) and (1 / 0) or (Course.length() + v241.past - 12 - v241.along) / math.clamp((v241.root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude, 70, 125)) < SpectateShotTime and 20 or 0) + Random_new_ret:NextNumber();
    end;

    table.sort(v233, function(p243, p244) -- Line: 632
        return p243.score > p244.score;
    end);
    local v245 = nil;

    for _, v in u14 do
        local v246 = v;

        for i = 1, math.min(#v233, 4) do
            local v247 = v233[i];
            local v248;

            if ((not v247.past or v247.parked) and (1 / 0) or (Course.length() + v247.past - 12 - v247.along) / math.clamp((v247.root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude, 70, 125)) > SpectateShotTime * v246 then
                v248 = bestLine(routeOf(v233[i], SpectateShotTime * v246), SpectateShotTime * v246);
            else
                v248 = nil;
            end;

            if v248 then
                v245 = lineShot(v233[i], v248);
                v245.time = SpectateShotTime * v246;
                break;
            end;

            local _ = i;
        end;

        if v245 then
            break;
        end;
    end;

    if not v245 then
        local v249 = nil;
        local v250 = nil;

        for i = 1, #v233 do
            local v251 = trailFor(v233[i], SpectateShotTime);

            if v249 and v251.lasts <= v249.lasts then
                v251 = v249;
            else
                v250 = v233[i];
            end;

            if v251.lasts >= 4 then
                v249 = v251;
                break;
            end;

            v249 = v251;
            local _ = i;
        end;

        v245 = trailShot(v250, v249);
    end;

    u13[v245.racer.id] = u12;
    v245.parked = v245.racer.parked;
    u224 = v245.kind;

    return v245;
end;

local u252 = false;
local u253 = nil;

function u9.stop() -- Line: 672
    -- upvalues: RunService (copy), u253 (ref), u252 (ref), KartConfig (copy)
    RunService:UnbindFromRenderStep("RaceSpectatorCamera");

    if u253 then
        u253.Visible = false;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if u252 then
        u252 = false;
        workspace_CurrentCamera.FieldOfView = KartConfig.CameraFOV;
        workspace_CurrentCamera:SetAttribute("Cutscene", nil);
        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
    end;
end;

function u9.start(u254) -- Line: 686
    -- upvalues: u9 (copy), u253 (ref), getMapShots (copy), LocalPlayer (copy), u13 (copy), u8 (copy), u12 (ref), u224 (ref), nextShot (copy), u252 (ref), KartConfig (copy), RunService (copy), inTheWay (copy), stillRacing (copy), onScreen (copy)
    u9.stop();
    u253 = u254;
    local u255 = getMapShots();

    for _, v in u255 do
        task.spawn(function() -- Line: 691
            -- upvalues: v (copy), LocalPlayer (ref)
            local v256 = v.from:Lerp(v.to, 0.5);
            pcall(LocalPlayer.RequestStreamAroundAsync, LocalPlayer, v256.Position + v256.LookVector * 120, 5);
        end);
    end;

    table.clear(u13);
    table.clear(u8);
    u12 = 0;
    u224 = nil;
    local u257 = nextShot(u255);

    if not u257 then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    u252 = true;
    workspace_CurrentCamera:SetAttribute("Cutscene", true);
    local u258 = KartConfig.SpectateCut / 2;
    local u259 = KartConfig.SpectateBlack / 2;
    local u260 = u258;
    local u261 = true;
    local u262 = u257.time or KartConfig.SpectateShotTime;
    local u263 = 0;
    local u264 = u260;
    local u265 = nil;
    local u266 = false;
    local u267 = u257.parked == true;
    RunService:BindToRenderStep("RaceSpectatorCamera", Enum.RenderPriority.Camera.Value + 2, function(p268) -- Line: 713
        -- upvalues: u260 (ref), u267 (ref), u262 (ref), u258 (copy), u261 (ref), u263 (ref), u264 (ref), u265 (ref), u266 (ref), u257 (ref), nextShot (ref), u255 (copy), KartConfig (ref), inTheWay (ref), workspace_CurrentCamera (copy), stillRacing (ref), onScreen (ref), u259 (copy), u254 (copy)
        local math_min_ret = math.min(p268, 0.1);
        u260 = u260 + math_min_ret;

        if u267 and u258 < u262 - u260 then
            u262 = math.max(u262 + math_min_ret, u260 + 2.5);
        end;

        if u262 <= u260 then
            u261 = false;
            u260 = 0;
            u263 = 0;
            u264 = 0;
            u265 = nil;
            u266 = false;
            u257 = nextShot(u255) or u257;
            u267 = u257.parked == true;
            u262 = u257.time or KartConfig.SpectateShotTime;
        end;

        local v269, v270;

        if u257.step then
            v269, v270 = u257.step(math_min_ret);
        else
            v269, v270 = u257.at(u260 / KartConfig.SpectateShotTime);
        end;

        u263 = u263 + math_min_ret;
        local v271 = u263 >= 0.1;

        if u257.step then
            local v272 = u257.over or u266;

            if u266 then
                v269 = v269.Rotation + u265;
            elseif u265 then
                local v273 = v269.Position - u265;

                if v273.Magnitude > 0.01 then
                    local v274 = inTheWay(u265, v273, 2);

                    if v274 then
                        v272 = true;
                        u266 = true;
                        v269 = v269.Rotation + (u265 + v273.Unit * v274.Distance);
                    elseif v271 and inTheWay(u265, v273 / math_min_ret * (u258 + 0.3), 2) then
                        v272 = true;
                    end;
                end;
            end;

            u265 = v269.Position;

            if v272 and (u257.gone or not u267) then
                u262 = math.min(u262, u260 + u258);
            end;
        end;

        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        workspace_CurrentCamera.CFrame = v269;
        workspace_CurrentCamera.FieldOfView = v270;

        if v271 then
            u263 = 0;
            local v275 = stillRacing();
            local v276 = #v275 == 0;
            u267 = false;

            for _, v in v275 do
                if u257.racer and (v.id == u257.racer.id and v.parked) then
                    u267 = true;
                end;
            end;

            for _, v in v275 do
                if not (v.parked or v.off) then
                    u267 = false;
                end;
            end;

            if v276 and (u257.racer and (u258 < u262 - u260 and workspace:GetAttribute("RaceState") == "Racing")) then
                u262 = math.max(u262, u260 + u258 + 0.30000000000000004);
            end;

            if u257.racer and u257.racer.kart:GetAttribute("Finished") then
                table.insert(v275, u257.racer);
            end;

            for _, v in v275 do
                local v277 = v.root.Position + Vector3.new(0, 1, 0);

                if not u257.step then
                    v277 = v277 + v.root.AssemblyLinearVelocity * 0.6;
                end;

                if onScreen(v269, v270, v277, 0.95, 280) then
                    local v278 = v.root.Position + Vector3.new(0, 1, 0);

                    if inTheWay(v278, v269.Position - v278) == nil then
                        v276 = true;
                        break;
                    end;
                end;
            end;

            if v276 or u267 and u257.parked then
                u264 = u260;
            elseif u260 - u264 >= (u257.step and 0.45 or 0) and u260 >= 1.5 - u258 then
                u262 = math.min(u262, u260 + u258);
            end;
        end;

        local v279;

        if u261 then
            v279 = u262 - u260;
        else
            v279 = math.min(u260, u262 - u260);
        end;

        local v280 = (v279 - u259) / math.max(u258 - u259, 0.01);
        local math_clamp_ret = math.clamp(v280, 0, 1);
        local v281 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
        u254.BackgroundTransparency = v281;
        u254.Visible = v281 < 1;
    end);
end;

return u9;