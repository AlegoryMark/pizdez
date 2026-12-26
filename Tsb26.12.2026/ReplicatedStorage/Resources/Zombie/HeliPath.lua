-- ModuleScript: HeliPath
-- Path: ReplicatedStorage/Resources/Zombie/HeliPath

-- Decompiled with Potassium's decompiler.

local u2 = {
    IN = 3.45,
    IN_DIST = 480,
    ALT = 160,
    ALT_MAX = 300,
    OVER = 30,
    NEAR = 45,
    TAIL = 70,
    OUTSIDE = CFrame.new(0, 0, 5),
    RISE_AT = 0.6,
    RISE_END = 2.566,
    RADIUS = 160,
    LAP = 10,
    BANK = 0.4886921905584123,
    EXIT = 5,
    EXIT_MAX = 16,
    FLARE = 0.07679448708775051,
    CRUISE = 0.10471975511965978,
    SWAY = 4.1887902047863905,
    TOP = CFrame.new(-0.534, -3.011, -7.415) * CFrame.Angles(0, 3.141592653589793, 0),
    SEAT = CFrame.new(-0.016, 0.009, -4.847) * CFrame.Angles(0, 3.141592653589793, 0),
    VIEW = CFrame.new(-0.147, 0.564, -1.99) * CFrame.Angles(0, 3.141592653589793, 0),
    PIVOT = CFrame.new(-0.14, -1.05, 3.82),
    HOIST = Vector3.new(-1.254, 5.2, -5.66),
    DOOR = CFrame.new(-0.14, 0, 7) * CFrame.Angles(0, 3.141592653589793, 0),
    HULL = CFrame.new(-12, 3, 0),
    HULL_A = Vector3.new(14, 1.5, 0),
    HULL_B = Vector3.new(-44, 4.5, 0),
    HULL_R = 7.5,
    CRASH_MAX = 9,
    OVERTIME = 30,
    SLOW = 0.1,
    R_MIN = 100,
    R_MAX = 320,
    PACE = {
        [-1] = -1,
        [0] = 0,
        [1] = 1
    },
    START = 0.6,
    EASE = 1.4,
    ACC = 0.45,
    JERK = 4,
    SLIDE = 38,
    GLIDE = 60,
    GRIP = 2.5,
    TAKEOFF = 1.5,
    CLIMB = 40,
    TILT = 0.10471975511965978,
    LEAD = 0.15,
    KEEP = 0.5,
    STEPS = 10,

    smooth = function(p1) -- Line: 54, Name: smooth
        local math_clamp_ret = math.clamp(p1, 0, 1);

        return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
    end
};

local function rise(p3) -- Line: 60
    local math_clamp_ret = math.clamp(p3, 0, 1);

    if math_clamp_ret < 0.3 then
        return 1.2658227848101264 * math_clamp_ret * math_clamp_ret / 0.6;
    end;

    if math_clamp_ret < 0.88 then
        return 1.2658227848101264 * (0.15 + math_clamp_ret - 0.3);
    end;

    return 1 - 1.2658227848101264 * (1 - math_clamp_ret) ^ 2 / 0.24;
end;

local function wrap(p4) -- Line: 72
    return (p4 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
end;

function u2.new(p5, p6, p7, p8, p9, p10) -- Line: 76
    -- upvalues: u2 (copy)
    local v11 = p5.LookVector * Vector3.new(1, 0, 1);
    local v12 = v11.Magnitude > 0.01 and v11.Unit or Vector3.new(0, 0, 1);
    local math_atan2_ret = math.atan2(v12.X, v12.Z);
    local v13 = p5.Position + Vector3.new(0, p10, 0) - CFrame.Angles(0, math_atan2_ret, 0):VectorToWorldSpace(u2.TOP.Position);

    return {
        At = p6,
        Hover = v13,
        Yaw = math_atan2_ret,
        Drop = p10,
        Back = CFrame.Angles(0, math_atan2_ret, 0):VectorToWorldSpace(Vector3.new(-1, 0, 0)),
        Over = v13.Y,
        Clear = u2.IN_DIST,
        Center = p7,
        Radius = p8,
        Ride = p9.Ride,
        Board = p9.Board,
        Go = p9.Go
    };
end;

local function start(p14) -- Line: 97
    local v15 = p14.Hover - p14.Center;

    return Vector2.new(v15.X, v15.Z).Magnitude > 1 and math.atan2(v15.Z, v15.X) or 0;
end;

local function keys(p16) -- Line: 103
    -- upvalues: u2 (copy)
    local Ctrl = p16.Ctrl;

    if not Ctrl then
        local v17 = p16.Hover - p16.Center;
        local v18 = p16.RMin or p16.Radius;
        local v19 = p16.RMax or p16.Radius;
        Ctrl = {};
        local v20 = {
            V = 0,
            S = 0,
            Sd = 0,
            Thr = 0,
            Dir = 0,
            T = p16.Go
        };
        local v21 = p16.Hover - p16.Center;
        v20.A = Vector2.new(v21.X, v21.Z).Magnitude > 1 and math.atan2(v21.Z, v21.X) or 0;
        v20.R = Vector2.new(v17.X, v17.Z).Magnitude;
        v20.Goal = u2.START;
        v20.Aim = math.clamp(p16.Radius, v18, v19);
        v20.Slide = u2.GLIDE;
        v20.Lo = v18;
        v20.Hi = v19;
        Ctrl[1] = v20;
        p16.Ctrl = Ctrl;
    end;

    return Ctrl;
end;

local function slide(p22, p23, p24) -- Line: 128
    -- upvalues: u2 (copy)
    local v25 = p22.Slide or u2.SLIDE;

    if p22.Dir < 0 then
        local math_max_ret = math.max(u2.GLIDE - v25, 0);
        local math_clamp_ret = math.clamp((p23 - p22.Hi) / 20, 0, 1);
        v25 = v25 + math_max_ret * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
    end;

    local v26 = 4 * v25 / u2.GRIP;
    local math_clamp_ret = math.clamp(p24 / u2.TAKEOFF, 0, 1);
    local v27 = v25 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));

    if p22.Dir > 0 then
        return v27 * math.clamp((p22.Hi - p23) / v26, 0, 1);
    end;

    if p22.Dir < 0 then
        return -v27 * math.clamp((p23 - p22.Lo) / v26, 0, 1);
    end;

    return -v27 * math.clamp((p23 - (p22.Aim or p23)) / v26, -1, 1);
end;

local function push(p28, p29) -- Line: 143
    -- upvalues: u2 (copy)
    local v30 = 4 * u2.ACC / u2.JERK;

    if p28.Thr > 0 then
        return u2.ACC * math.clamp((1 - p29) / v30, 0, 1);
    end;

    return p28.Thr >= 0 and 0 or -u2.ACC * math.clamp((p29 + 1) / v30, 0, 1);
end;

local function rate(p31, p32, p33, p34, p35, p36, p37) -- Line: 153
    -- upvalues: u2 (copy), slide (copy)
    local v38;

    if p31.Goal then
        local EASE = u2.EASE;
        v38 = -2 * EASE * p37 - EASE * EASE * (p36 - p31.Goal);
    else
        local JERK = u2.JERK;
        local v39 = 4 * u2.ACC / u2.JERK;
        local v40;

        if p31.Thr > 0 then
            v40 = u2.ACC * math.clamp((1 - p36) / v39, 0, 1);
        else
            v40 = p31.Thr >= 0 and 0 or -u2.ACC * math.clamp((p36 + 1) / v39, 0, 1);
        end;

        v38 = JERK * (v40 - p37);
    end;

    return p36 * p32 / math.max(p34, u2.R_MIN), p35, u2.GRIP * (slide(p31, p34, p33) - p35), p37, v38;
end;

local function step(p41, p42, p43, p44, p45, p46, p47, p48, p49) -- Line: 164
    -- upvalues: rate (copy)
    local v50, v51, v52, v53, v54 = rate(p41, p42, p43, p45, p46, p47, p48);
    local v55, v56, v57, v58, v59 = rate(p41, p42, p43 + p49 / 2, p45 + v51 * p49 / 2, p46 + v52 * p49 / 2, p47 + v53 * p49 / 2, p48 + v54 * p49 / 2);
    local v60, v61, v62, v63, v64 = rate(p41, p42, p43 + p49 / 2, p45 + v56 * p49 / 2, p46 + v57 * p49 / 2, p47 + v58 * p49 / 2, p48 + v59 * p49 / 2);
    local v65, v66, v67, v68, v69 = rate(p41, p42, p43 + p49, p45 + v61 * p49, p46 + v62 * p49, p47 + v63 * p49, p48 + v64 * p49);
    local v70 = p49 / 6;

    return p44 + (v50 + 2 * v55 + 2 * v60 + v65) * v70, p45 + (v51 + 2 * v56 + 2 * v61 + v66) * v70, p46 + (v52 + 2 * v57 + 2 * v62 + v67) * v70, p47 + (v53 + 2 * v58 + 2 * v63 + v68) * v70, p48 + (v54 + 2 * v59 + 2 * v64 + v69) * v70;
end;

local u71 = setmetatable({}, {
    __mode = "k"
});

local function state(p72, p73, p74) -- Line: 179
    -- upvalues: u2 (copy), u71 (copy), step (copy)
    local math_clamp_ret = math.clamp(p74, 0, 600);
    local v75 = p72.Radius * 6.283185307179586 / u2.LAP;
    local v76 = u2.KEEP / u2.STEPS;
    local v77 = u71[p73];

    if not v77 then
        v77 = {};
        u71[p73] = v77;
    end;

    local math_floor_ret = math.floor(math_clamp_ret / u2.KEEP);
    local math_min_ret = math.min(math_floor_ret, #v77);
    local A = p73.A;
    local R = p73.R;
    local V = p73.V;
    local S = p73.S;
    local Sd = p73.Sd;

    if math_min_ret > 0 then
        local v78 = v77[math_min_ret];
        A = v78[1];
        R = v78[2];
        V = v78[3];
        S = v78[4];
        Sd = v78[5];
    end;

    local v79 = p73.T - p72.Go;

    while math_min_ret < math_floor_ret do
        for i = 1, u2.STEPS do
            A, R, V, S, Sd = step(p73, v75, v79 + math_min_ret * u2.KEEP + (i - 1) * v76, A, R, V, S, Sd, v76);
            local _ = i;
        end;

        math_min_ret = math_min_ret + 1;
        v77[math_min_ret] = {
            A,
            R,
            V,
            S,
            Sd
        };
    end;

    local v80 = math_clamp_ret - math_floor_ret * u2.KEEP;
    local math_ceil_ret = math.ceil(v80 / v76 - 1e-6);

    if math_ceil_ret > 0 then
        local v81 = v80 / math_ceil_ret;

        for i = 1, math_ceil_ret do
            A, R, V, S, Sd = step(p73, v75, v79 + math_floor_ret * u2.KEEP + (i - 1) * v81, A, R, V, S, Sd, v81);
            local _ = i;
        end;
    end;

    return A, R, V, S, Sd;
end;

local function current(p82, p83) -- Line: 214
    for i = #p82, 2, -1 do
        if p82[i].T <= p83 then
            return p82[i];
        end;

        local _ = i;
    end;

    return p82[1];
end;

local function steered(p84, p85) -- Line: 223
    -- upvalues: keys (copy), state (copy), u2 (copy)
    local v86 = keys(p84);
    local v87;

    for i = #v86, 2, -1 do
        if v86[i].T <= p85 then
            v87 = v86[i];
            break;
        end;

        local _ = i;
    end;

    v87 = v86[1];
    local v88, v89, v90, v91, v92 = state(p84, v87, p85 - v87.T);
    local math_max_ret = math.max(v89, 1);
    local v93 = p85 - p84.Go;
    local v94 = v91 * v91 * p84.Radius / math.max(math_max_ret, u2.R_MIN);
    local v95 = -0.08726646259971647 * v91 - math.clamp(v92 / 0.45, -1, 1) * 0.20943951023931956;
    local v96 = u2.BANK * math.min(v94, 1.2) + u2.TILT * math.clamp(-v90 / u2.SLIDE, -1, 1);
    local v97 = (p84.Yaw + v86[1].A + 1.5707963267948966 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
    local math_clamp_ret = math.clamp(v93 / 2.4, 0, 1);
    local v98 = p84.Hover.Y - p84.Center.Y;
    local v99 = math.abs(v98) * 1.5 / u2.CLIMB;
    local v100 = v93 / math.max(2.8, v99);
    local math_clamp_ret2 = math.clamp(v100, 0, 1);
    local Go = p84.Go;
    local v101 = math.sin(Go * 1.3) * 0.3;
    local v102 = math.sin(Go * 2.1) * 0.35;
    local v103 = math.cos(Go * 1.1) * 0.3;
    local Vector3_new_ret = Vector3.new(v101, v102, v103);
    local math_clamp_ret3 = math.clamp(v93 / 0.8, 0, 1);
    local Center = p84.Center;
    local v104 = math.cos(v88) * math_max_ret;
    local v105 = math.sin(v88) * math_max_ret;

    return Center + Vector3.new(v104, v98 * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)), v105) + Vector3_new_ret * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)), -(v88 + 1.5707963267948966) + v97 * (1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)), v95, v96;
end;

function u2.steer(p106, p107, p108, p109) -- Line: 240
    -- upvalues: keys (copy), u2 (copy), state (copy)
    local v110 = keys(p106);
    local v111 = v110[#v110];
    local math_max_ret = math.max(p107 - p106.At + u2.LEAD, p106.Go, v111.T + 0.02);
    local v112, v113, v114, v115, v116 = state(p106, v111, math_max_ret - v111.T);
    local v117 = p106.RMin or p106.Radius;
    local v118 = p106.RMax or p106.Radius;
    local v119 = {
        T = math_max_ret,
        A = v112,
        R = v113,
        V = v114,
        S = v115,
        Sd = v116,
        Thr = math.sign(p108),
        Dir = math.sign(p109),
        Lo = v117,
        Hi = v118
    };

    if v119.Thr == 0 then
        v119.Goal = v111.Goal;
    end;

    if v119.Dir == 0 then
        if v111.Dir == 0 then
            local Slide = v111.Slide;
            v119.Aim = v111.Aim;
            v119.Slide = Slide;
        else
            v119.Aim = math.clamp(v113 + 2 * v114 / u2.GRIP, v117, v118);
        end;
    end;

    table.insert(v110, v119);

    return v119;
end;

function u2.add(p120, p121) -- Line: 272
    -- upvalues: keys (copy)
    if type(p121) ~= "table" or type(p121.T) ~= "number" then
        return;
    end;

    for _, v in ipairs({ "A", "R", "V", "S", "Sd", "Thr", "Dir", "Lo", "Hi" }) do
        if type(p121[v]) ~= "number" then
            return;
        end;
    end;

    for _, v in ipairs({ "Goal", "Aim", "Slide" }) do
        if p121[v] ~= nil and type(p121[v]) ~= "number" then
            return;
        end;
    end;

    local v122 = keys(p120);

    if p121.T <= v122[#v122].T then
        return;
    end;

    table.insert(v122, p121);
end;

local function raw(p123, p124) -- Line: 293
    -- upvalues: u2 (copy), steered (copy)
    if p124 < u2.IN then
        local math_clamp_ret = math.clamp(p124 / u2.IN, 0, 1);
        local v125 = u2.IN_DIST * ((1 - math_clamp_ret) ^ 3 * (math_clamp_ret + 1));
        local v126 = p123.Over - p123.Hover.Y;
        local v127 = v125 / math.max(p123.Clear - u2.TAIL, 1);
        local math_clamp_ret2 = math.clamp(v127, 0, 1);
        local v128 = u2.FLARE * 12 * math_clamp_ret * (1 - math_clamp_ret) - u2.CRUISE * (1 - math_clamp_ret) ^ 2 * (math_clamp_ret * 2 + 1);

        return p123.Hover + p123.Back * v125 + Vector3.new(0, v126 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)), 0), p123.Yaw, v128, 0;
    end;

    if p124 >= p123.Go then
        return steered(p123, p124);
    end;

    local v129 = p124 - u2.IN;
    local math_clamp_ret = math.clamp(v129 / 0.8, 0, 1);
    local v130 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
    local v131 = -u2.FLARE * 12 / (u2.IN * u2.SWAY) * math.exp(-v129 / 0.55) * math.sin(u2.SWAY * v129);
    local Hover = p123.Hover;
    local v132 = math.sin(p124 * 1.3) * 0.3;
    local v133 = math.sin(p124 * 2.1) * 0.35;
    local v134 = math.cos(p124 * 1.1) * 0.3;

    return Hover + Vector3.new(v132, v133, v134) * v130, p123.Yaw, v131, math.sin(p124 * 1.6) * 0.020943951023931952 * v130;
end;

local function build(p135, p136, p137, p138) -- Line: 311
    return CFrame.new(p135) * CFrame.Angles(0, p136, 0) * CFrame.Angles(0, 0, p137) * CFrame.Angles(p138, 0, 0);
end;

function u2.wreck(p139, p140) -- Line: 315
    -- upvalues: u2 (copy)
    local math_clamp_ret = math.clamp(p140, 0, u2.CRASH_MAX);
    local v141 = Vector3.new(p139.Vel.X, 0, p139.Vel.Z) * ((1 - math.exp(-0.5 * math_clamp_ret)) / 0.5);
    local v142 = p139.Vel.Y * math_clamp_ret - 11 * math_clamp_ret * math_clamp_ret - 1.3333333333333333 * math_clamp_ret ^ 3;
    local v143 = p139.Dir * (1.2 * math_clamp_ret + 1.25 * math_clamp_ret * math_clamp_ret);
    local math_clamp_ret2 = math.clamp(math_clamp_ret / 1.2, 0, 1);
    local v144 = math.cos(v143 + p139.Phase) - math.cos(p139.Phase);
    local v145 = math.sin(v143 + p139.Phase) - math.sin(p139.Phase);
    local v146 = Vector3.new(v144, 0, v145) * (5 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)));
    local v147 = math.exp(-3 * math_clamp_ret) * 0.22 * math.sin(24 * math_clamp_ret);
    local math_clamp_ret3 = math.clamp(math_clamp_ret / 2, 0, 1);
    local v148 = math.sin(4.7 * math_clamp_ret + p139.Phase) * 0.1;
    local math_clamp_ret4 = math.clamp(math_clamp_ret / 0.6, 0, 1);
    local v149 = math.sin(2.6 * math_clamp_ret + p139.Phase) * 0.38;
    local math_clamp_ret5 = math.clamp(math_clamp_ret / 1.1, 0, 1);
    local v150 = p139.Start.Position + v141 + Vector3.new(0, v142, 0) + v146;

    return CFrame.new(v150) * CFrame.Angles(0, v143, 0) * p139.Start.Rotation * CFrame.Angles(0, 0, -0.42 * (math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)) + v148 * (math_clamp_ret4 * math_clamp_ret4 * (3 - 2 * math_clamp_ret4))) * CFrame.Angles(v149 * (math_clamp_ret5 * math_clamp_ret5 * (3 - 2 * math_clamp_ret5)) + v147, 0, 0);
end;

function u2.at(p151, p152) -- Line: 330
    -- upvalues: u2 (copy), build (copy), raw (copy)
    local Down = p151.Down;

    if Down and Down.At <= p152 then
        return u2.wreck(Down, math.min(p152, Down.End) - Down.At);
    end;

    local v153 = p152 - p151.At;
    local v154 = p151.Out and p151.Out - p151.At;

    if not v154 or v153 <= v154 then
        return build(raw(p151, (math.max(v153, 0))));
    end;

    local v155, v156, v157, v158 = raw(p151, (math.max(v154, 0)));
    local v159 = raw(p151, (math.max(v154 - 0.05, 0)));
    local v160 = v153 - v154;
    local v161 = (v155 - v159) / 0.05;
    local XVector = CFrame.Angles(0, v156, 0).XVector;
    local math_clamp_ret = math.clamp(v160 / 1.4, 0, 1);
    local v162 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
    local v163 = (v161 * Vector3.new(1, 0, 1)).Magnitude * v160 + 32 * v160 * v160;
    local math_max_ret = math.max(p151.Over - v155.Y, 0);
    local math_clamp_ret2 = math.clamp(v160 / 1.8, 0, 1);
    local math_clamp_ret3 = math.clamp(v163 / 450, 0, 1);
    local math_clamp_ret4 = math.clamp((v163 - 850) / 900, 0, 1);

    return build(v155 + v161 * v160 + XVector * (32 * v160 * v160) + Vector3.new(0, math_max_ret * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)) + 50 * (math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)) - 330 * (math_clamp_ret4 * math_clamp_ret4 * (3 - 2 * math_clamp_ret4)), 0), v156, v157 + (-0.20943951023931956 - v157) * v162, v158 * (1 - v162));
end;

function u2.rider(p164, p165, p166, p167) -- Line: 351
    -- upvalues: u2 (copy)
    local v168 = p165 - p164.At;
    local v169 = p167 or u2.at(p164, p165);

    if v168 < p164.Board then
        local math_clamp_ret = math.clamp((v168 - p164.Ride - u2.RISE_AT) / (u2.RISE_END - u2.RISE_AT), 0, 1);
        local v170;

        if math_clamp_ret < 0.3 then
            v170 = 1.2658227848101264 * math_clamp_ret * math_clamp_ret / 0.6;
        elseif math_clamp_ret < 0.88 then
            v170 = 1.2658227848101264 * (0.15 + math_clamp_ret - 0.3);
        else
            v170 = 1 - 1.2658227848101264 * (1 - math_clamp_ret) ^ 2 / 0.24;
        end;

        local v171 = v169 * u2.TOP;

        return (CFrame.new(v171.Position) * CFrame.Angles(0, p164.Yaw, 0) * u2.TOP.Rotation):Lerp(v171, v170) * CFrame.new(0, -p164.Drop * (1 - v170), 0);
    end;

    local CFrame_identity = CFrame.identity;
    local OUTSIDE = u2.OUTSIDE;
    local math_clamp_ret = math.clamp((v168 - p164.Board - 0.1) / 0.9, 0, 1);

    return v169 * CFrame_identity:Lerp(OUTSIDE, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)) * u2.PIVOT * CFrame.Angles(0, p166 or 0, 0) * u2.PIVOT:Inverse() * u2.SEAT;
end;

function u2.ends(p172, p173) -- Line: 364
    -- upvalues: u2 (copy)
    local v174 = tonumber(p172.Ends) or 0;

    if type(p172.Slow) ~= "number" then
        return v174;
    end;

    local v175 = v174 + math.max(p173 - p172.Slow, 0) * (1 - u2.SLOW);
    local v176 = tonumber(p172.Cap) or v174;

    return math.min(v175, v176);
end;

function u2.low(p177, p178, p179) -- Line: 372
    -- upvalues: u2 (copy)
    local math_clamp_ret = math.clamp(p177.ZVector.Y, -1, 1);
    local v180 = math.asin(math_clamp_ret) + u2.BANK;

    return p178 - math.clamp(v180, 0, p179);
end;

function u2.angles(p181, p182) -- Line: 377
    local v183 = p181:VectorToObjectSpace(p182);
    local math_atan2_ret = math.atan2(v183.X, v183.Z);
    local math_clamp_ret = math.clamp(v183.Y, -1, 1);

    return math_atan2_ret, math.asin(math_clamp_ret);
end;

function u2.crash(p184, p185, p186) -- Line: 382
    -- upvalues: u2 (copy)
    local v187 = u2.at(p184, p185);
    local v188 = u2.at(p184, p185 - 0.05);
    local v189 = (v187.Position - v188.Position) / 0.05;
    local Random_new_ret = Random.new(p186);
    local v190 = {
        At = p185,
        Start = v187
    };
    local X = v189.X;
    local math_clamp_ret = math.clamp(v189.Y, -20, 20);
    v190.Vel = Vector3.new(X, math_clamp_ret, v189.Z);
    v190.Dir = Random_new_ret:NextInteger(0, 1) * 2 - 1;
    v190.Phase = Random_new_ret:NextNumber(0, 6.283185307179586);
    v190.End = p185 + u2.CRASH_MAX;

    return v190;
end;

function u2.hull(p191, p192, p193, p194) -- Line: 397
    -- upvalues: u2 (copy)
    local v195 = p191 * u2.HULL_A;
    local v196 = p191 * u2.HULL_B - v195;
    local v197 = p192 - v195;
    local v198 = v196:Dot(v196);
    local v199 = p193:Dot(v196);
    local v200 = p193:Dot(v197);
    local v201 = v196:Dot(v197);
    local v202 = v198 - v199 * v199;
    local v203 = v202 > 1e-6 and (math.clamp((v199 * v201 - v200 * v198) / v202, 0, p194) or 0) or 0;
    local math_clamp_ret = math.clamp((v199 * v203 + v201) / v198, 0, 1);
    local math_clamp_ret2 = math.clamp(v199 * math_clamp_ret - v200, 0, p194);
    local Magnitude = (p192 + p193 * math_clamp_ret2 - (v195 + v196 * math_clamp_ret)).Magnitude;

    if u2.HULL_R < Magnitude then
        return nil;
    end;

    local v204 = math_clamp_ret2 - math.sqrt(u2.HULL_R * u2.HULL_R - Magnitude * Magnitude);

    return math.max(v204, 0);
end;

function u2.onHull(p205) -- Line: 413
    -- upvalues: u2 (copy)
    local v206 = u2.HULL_B - u2.HULL_A;
    local v207 = (p205 - u2.HULL_A):Dot(v206) / v206:Dot(v206);
    local math_clamp_ret = math.clamp(v207, 0, 1);

    return (p205 - (u2.HULL_A + v206 * math_clamp_ret)).Magnitude;
end;

return u2;