-- ModuleScript: CameraUtils
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/CameraModule/CameraUtils

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local UserGameSettings = UserSettings():GetService("UserGameSettings");
local u1 = {};

local function round(p2: number) -- Line: 12
    return math.floor(p2 + 0.5);
end;

local u3 = {};
u3.__index = u3;

function u3.new(p4, p5) -- Line: 21
    -- upvalues: u3 (copy)
    return setmetatable({
        vel = 0,
        freq = p4,
        goal = p5,
        pos = p5
    }, u3);
end;

function u3.step(p6: table, p7: number) -- Line: 31
    local v8 = p6.freq * 2 * 3.141592653589793;
    local goal = p6.goal;
    local vel = p6.vel;
    local v9 = p6.pos - goal;
    local math_exp_ret = math.exp(-v8 * p7);
    local v10 = (v9 * (v8 * p7 + 1) + vel * p7) * math_exp_ret + goal;
    p6.pos = v10;
    p6.vel = (vel * (1 - v8 * p7) - v9 * (v8 * v8 * p7)) * math_exp_ret;

    return v10;
end;

u1.Spring = u3;

function u1.map(p11: number, p12: number, p13: number, p14: number, p15: number) -- Line: 54
    return (p11 - p12) * (p15 - p14) / (p13 - p12) + p14;
end;

function u1.mapClamp(p16: number, p17: number, p18: number, p19: number, p20: number) -- Line: 59
    local math_min_ret = math.min(p19, p20);
    local math_max_ret = math.max(p19, p20);

    return math.clamp((p16 - p17) * (p20 - p19) / (p18 - p17) + p19, math_min_ret, math_max_ret);
end;

function u1.getLooseBoundingSphere(p21: table) -- Line: 68
    local table_create_ret = table.create(#p21);

    for i, v in pairs(p21) do
        table_create_ret[i] = v.Position;
    end;

    local v22 = table_create_ret[1];
    local v23 = v22;
    local v24 = 0;

    for _, v in ipairs(table_create_ret) do
        local Magnitude = (v - v22).Magnitude;

        if v24 < Magnitude then
            v23 = v;
            v24 = Magnitude;
        end;
    end;

    local v25 = v23;
    local v26 = 0;

    for _, v in ipairs(table_create_ret) do
        local Magnitude = (v - v23).Magnitude;

        if v26 < Magnitude then
            v25 = v;
            v26 = Magnitude;
        end;
    end;

    local v27 = (v23 + v25) * 0.5;
    local v28 = (v23 - v25).Magnitude * 0.5;

    for _, v in ipairs(table_create_ret) do
        local Magnitude = (v - v27).Magnitude;

        if v28 < Magnitude then
            v27 = v27 + (Magnitude - v28) * 0.5 * (v - v27).Unit;
            v28 = (Magnitude + v28) * 0.5;
        end;
    end;

    return v27, v28;
end;

function u1.sanitizeAngle(p29: number) -- Line: 124
    return (p29 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
end;

function u1.Round(p30: number, p31: number) -- Line: 129
    local v32 = 10 ^ p31;

    return math.floor(p30 * v32 + 0.5) / v32;
end;

function u1.IsFinite(p33: number) -- Line: 134
    local v34;

    if p33 == p33 and p33 ~= (1 / 0) then
        v34 = p33 ~= (-1 / 0);
    else
        v34 = false;
    end;

    return v34;
end;

local function isNaN(p35: number) -- Line: 138
    return p35 ~= p35;
end;

function u1.IsNaN(p36) -- Line: 142
    if typeof(p36) == "CFrame" then
        p36 = p36.Position;
    end;

    if typeof(p36) == "number" then
        return p36 ~= p36;
    end;

    if typeof(p36) ~= "Vector3" then
        return false;
    end;

    local X = p36.X;
    local v37 = X ~= X;

    if not v37 then
        local Y = p36.Y;
        v37 = Y ~= Y;

        if not v37 then
            local Z = p36.Z;
            v37 = Z ~= Z;
        end;
    end;

    return v37;
end;

function u1.IsFiniteVector3(p38: vector) -- Line: 155
    -- upvalues: u1 (copy)
    local v39 = u1.IsFinite(p38.X) and u1.IsFinite(p38.Y) and u1.IsFinite(p38.Z);

    return v39;
end;

function u1.GetAngleBetweenXZVectors(p40: vector, p41: vector) -- Line: 160
    return math.atan2(p41.X * p40.Z - p41.Z * p40.X, p41.X * p40.X + p41.Z * p40.Z);
end;

function u1.RotateVectorByAngleAndRound(p42: vector, p43: number, p44: number) -- Line: 164
    if p42.Magnitude <= 0 then
        return 0;
    end;

    local Unit = p42.Unit;
    local math_atan2_ret = math.atan2(Unit.Z, Unit.X);
    local v45 = (math.atan2(Unit.Z, Unit.X) + p43) / p44 + 0.5;

    return math.floor(v45) * p44 - math_atan2_ret;
end;

local function SCurveTranform(p46: number) -- Line: 178
    local math_clamp_ret = math.clamp(p46, -1, 1);

    if math_clamp_ret >= 0 then
        return math_clamp_ret * 0.35 / (0.35 - math_clamp_ret + 1);
    end;

    return -(-math_clamp_ret * 0.8 / (math_clamp_ret + 0.8 + 1));
end;

local function toSCurveSpace(p47: number) -- Line: 187
    return (math.abs(p47) * 2 - 1) * 1.1 - 0.1;
end;

local function fromSCurveSpace(p48: number) -- Line: 191
    return p48 / 2 + 0.5;
end;

function u1.GamepadLinearToCurve(p49) -- Line: 195
    local function onAxis(p50) -- Line: 196
        local math_abs_ret = math.abs(p50);
        local v51 = (math.abs(math_abs_ret) * 2 - 1) * 1.1 - 0.1;
        local math_clamp_ret = math.clamp(v51, -1, 1);
        local v52;

        if math_clamp_ret >= 0 then
            v52 = math_clamp_ret * 0.35 / (0.35 - math_clamp_ret + 1);
        else
            v52 = -(-math_clamp_ret * 0.8 / (math_clamp_ret + 0.8 + 1));
        end;

        return math.clamp((v52 / 2 + 0.5) * (p50 < 0 and -1 or 1), -1, 1);
    end;

    local Vector2_new = Vector2.new;
    local X = p49.X;
    local math_abs_ret = math.abs(X);
    local v53 = (math.abs(math_abs_ret) * 2 - 1) * 1.1 - 0.1;
    local math_clamp_ret = math.clamp(v53, -1, 1);
    local v54;

    if math_clamp_ret >= 0 then
        v54 = math_clamp_ret * 0.35 / (0.35 - math_clamp_ret + 1);
    else
        v54 = -(-math_clamp_ret * 0.8 / (math_clamp_ret + 0.8 + 1));
    end;

    local math_clamp_ret2 = math.clamp((v54 / 2 + 0.5) * (X < 0 and -1 or 1), -1, 1);
    local Y = p49.Y;
    local math_abs_ret2 = math.abs(Y);
    local v55 = (math.abs(math_abs_ret2) * 2 - 1) * 1.1 - 0.1;
    local math_clamp_ret3 = math.clamp(v55, -1, 1);
    local v56;

    if math_clamp_ret3 >= 0 then
        v56 = math_clamp_ret3 * 0.35 / (0.35 - math_clamp_ret3 + 1);
    else
        v56 = -(-math_clamp_ret3 * 0.8 / (math_clamp_ret3 + 0.8 + 1));
    end;

    return Vector2_new(math_clamp_ret2, (math.clamp((v56 / 2 + 0.5) * (Y < 0 and -1 or 1), -1, 1)));
end;

function u1.ConvertCameraModeEnumToStandard(p57) -- Line: 209
    if p57 == Enum.TouchCameraMovementMode.Default then
        return Enum.ComputerCameraMovementMode.Follow;
    end;

    if p57 == Enum.ComputerCameraMovementMode.Default then
        return Enum.ComputerCameraMovementMode.Classic;
    end;

    if p57 == Enum.TouchCameraMovementMode.Classic or (p57 == Enum.DevTouchCameraMovementMode.Classic or (p57 == Enum.DevComputerCameraMovementMode.Classic or p57 == Enum.ComputerCameraMovementMode.Classic)) then
        return Enum.ComputerCameraMovementMode.Classic;
    end;

    if p57 == Enum.TouchCameraMovementMode.Follow or (p57 == Enum.DevTouchCameraMovementMode.Follow or (p57 == Enum.DevComputerCameraMovementMode.Follow or p57 == Enum.ComputerCameraMovementMode.Follow)) then
        return Enum.ComputerCameraMovementMode.Follow;
    end;

    if p57 == Enum.TouchCameraMovementMode.Orbital or (p57 == Enum.DevTouchCameraMovementMode.Orbital or (p57 == Enum.DevComputerCameraMovementMode.Orbital or p57 == Enum.ComputerCameraMovementMode.Orbital)) then
        return Enum.ComputerCameraMovementMode.Orbital;
    end;

    if p57 == Enum.ComputerCameraMovementMode.CameraToggle or p57 == Enum.DevComputerCameraMovementMode.CameraToggle then
        return Enum.ComputerCameraMovementMode.CameraToggle;
    end;

    if p57 == Enum.DevTouchCameraMovementMode.UserChoice or p57 == Enum.DevComputerCameraMovementMode.UserChoice then
        return Enum.DevComputerCameraMovementMode.UserChoice;
    end;

    return Enum.ComputerCameraMovementMode.Classic;
end;

local function getMouse() -- Line: 258
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer;

    if not LocalPlayer then
        Players:GetPropertyChangedSignal("LocalPlayer"):Wait();
        LocalPlayer = Players.LocalPlayer;
    end;

    assert(LocalPlayer);

    return LocalPlayer:GetMouse();
end;

local u58 = "";
local u59 = nil;

function u1.setMouseIconOverride(p60: string) -- Line: 270
    -- upvalues: Players (copy), u59 (ref), u58 (ref)
    local LocalPlayer = Players.LocalPlayer;

    if not LocalPlayer then
        Players:GetPropertyChangedSignal("LocalPlayer"):Wait();
        LocalPlayer = Players.LocalPlayer;
    end;

    assert(LocalPlayer);
    local Mouse = LocalPlayer:GetMouse();

    if Mouse.Icon ~= u59 then
        u58 = Mouse.Icon;
    end;

    Mouse.Icon = p60;
    u59 = p60;
end;

function u1.restoreMouseIcon() -- Line: 281
    -- upvalues: Players (copy), u59 (ref), u58 (ref)
    local LocalPlayer = Players.LocalPlayer;

    if not LocalPlayer then
        Players:GetPropertyChangedSignal("LocalPlayer"):Wait();
        LocalPlayer = Players.LocalPlayer;
    end;

    assert(LocalPlayer);
    local Mouse = LocalPlayer:GetMouse();

    if Mouse.Icon == u59 then
        Mouse.Icon = u58;
    end;

    u59 = nil;
end;

local Default = Enum.MouseBehavior.Default;
local u61 = nil;

function u1.setMouseBehaviorOverride(p62) -- Line: 292
    -- upvalues: UserInputService (copy), u61 (ref), Default (ref)
    if UserInputService.MouseBehavior ~= u61 then
        Default = UserInputService.MouseBehavior;
    end;

    UserInputService.MouseBehavior = p62;
    u61 = p62;
end;

function u1.restoreMouseBehavior() -- Line: 301
    -- upvalues: UserInputService (copy), u61 (ref), Default (ref)
    if UserInputService.MouseBehavior == u61 then
        UserInputService.MouseBehavior = Default;
    end;

    u61 = nil;
end;

local MovementRelative = Enum.RotationType.MovementRelative;
local u63 = nil;

function u1.setRotationTypeOverride(p64) -- Line: 310
    -- upvalues: UserGameSettings (copy), u63 (ref), MovementRelative (ref)
    if UserGameSettings.RotationType ~= u63 then
        MovementRelative = UserGameSettings.RotationType;
    end;

    UserGameSettings.RotationType = p64;
    u63 = p64;
end;

function u1.restoreRotationType() -- Line: 319
    -- upvalues: UserGameSettings (copy), u63 (ref), MovementRelative (ref)
    if UserGameSettings.RotationType == u63 then
        UserGameSettings.RotationType = MovementRelative;
    end;

    u63 = nil;
end;

return u1;