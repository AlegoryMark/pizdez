-- ModuleScript: Cast
-- Path: ReplicatedStorage/Fishing/Cast

-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local script_Parent = script.Parent;
local Config = require(script_Parent:WaitForChild("Config"));
local Effects = require(script_Parent:WaitForChild("Effects"));
local Catch = require(script_Parent:WaitForChild("Catch"));
local Assets = script_Parent:WaitForChild("Assets");
local u1 = {
    onBite = nil,
    onReveal = nil
};
local u2 = {};
local u3 = nil;

function u1.tipOf(p4) -- Line: 19
    -- upvalues: Config (copy)
    local Character = p4.Character;

    if Character then
        Character = Character:FindFirstChild(Config.ToolName);
    end;

    if Character then
        Character = Character:FindFirstChild("LineTip", true);
    end;

    if Character and Character:IsA("Attachment") then
        return Character;
    end;

    return nil;
end;

local function waterAt(p5) -- Line: 27
    -- upvalues: Config (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Thrown"), workspace:FindFirstChild("Live") };
    RaycastParams_new_ret.IgnoreWater = false;
    local v6 = workspace:Raycast(p5 + Vector3.new(0, 2, 0), Vector3.new(0, -4, 0), RaycastParams_new_ret);

    if v6 and (v6.Instance:IsA("Terrain") and v6.Material == Enum.Material.Water or v6.Instance:HasTag(Config.WaterTag)) then
        return v6.Instance;
    end;

    return nil;
end;

local function flightParams() -- Line: 39
    -- upvalues: Players (copy)
    local v7 = { workspace:FindFirstChild("Thrown"), workspace:FindFirstChild("Live") };

    for _, v in ipairs(Players:GetPlayers()) do
        if v.Character then
            table.insert(v7, v.Character);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v7;
    RaycastParams_new_ret.IgnoreWater = true;
    RaycastParams_new_ret.RespectCanCollide = true;

    return RaycastParams_new_ret;
end;

local function makeBait() -- Line: 52
    -- upvalues: Assets (copy), Effects (copy)
    local Bait = Assets:FindFirstChild("Bait");
    local v8;

    if Bait then
        v8 = Bait:Clone();
    else
        v8 = Instance.new("Part");
        v8.Shape = Enum.PartType.Ball;
        v8.Size = Vector3.new(0.4, 0.4, 0.4);
        v8.Color = Color3.fromRGB(220, 40, 40);
    end;

    Effects.quiet(v8);
    local v9 = v8:IsA("BasePart") and v8 and v8 or (v8.PrimaryPart or v8:FindFirstChildWhichIsA("BasePart", true));
    local LineEnd = v8:FindFirstChild("LineEnd", true);

    if not (LineEnd and LineEnd:IsA("Attachment")) then
        LineEnd = Instance.new("Attachment");
        LineEnd.Name = "LineEnd";
        LineEnd.Parent = v9;
    end;

    return v8, LineEnd, v9;
end;

local function standing(p10) -- Line: 74
    local v11 = (Vector3.new(0, 1, 0)):Cross(p10);
    local Magnitude = v11.Magnitude;
    local v12 = (Vector3.new(0, 1, 0)):Dot(p10);

    if Magnitude >= 0.0001 then
        return CFrame.fromAxisAngle(v11 / Magnitude, (math.atan2(Magnitude, v12)));
    end;

    if v12 > 0 then
        return CFrame.identity;
    end;

    return CFrame.Angles(3.141592653589793, 0, 0);
end;

local function place(p13, p14, p15) -- Line: 81
    -- upvalues: standing (copy)
    local v16 = CFrame.new(p14) * standing(p15 or Vector3.new(0, 1, 0));

    if p13.bait:IsA("BasePart") then
        p13.bait.CFrame = v16;
    else
        p13.bait:PivotTo(v16);
    end;

    p13.pos = p14;
end;

local function turn(p17, p18, p19, p20) -- Line: 87
    local v21 = p17.up:Lerp(p18, 1 - math.exp(-p19 * p20));

    if v21.Magnitude > 0.001 then
        p18 = v21.Unit;
    end;

    p17.up = p18;

    return p17.up;
end;

local function pointAlong(p22, p23, p24) -- Line: 93
    local Unit = (p24.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or p24).Unit;
    local v25;

    if math.abs(Unit.Y) > 0.999 then
        v25 = CFrame.lookAt(p23, p23 + Unit, Vector3.new(1, 0, 0));
    else
        v25 = CFrame.lookAt(p23, p23 + Unit);
    end;

    p22.WorldCFrame = v25 * CFrame.Angles(0, 1.5707963267948966, 0);
end;

local function drawLine(p26, p27) -- Line: 100
    -- upvalues: Config (copy), pointAlong (copy)
    local v28 = Config.Line or {};
    local WorldPosition = p26.tip.WorldPosition;
    local WorldPosition2 = p26.endAtt.WorldPosition;
    local v29 = WorldPosition2 - WorldPosition;
    local Magnitude = v29.Magnitude;
    local v30 = 0;

    if p26.phase == "fly" then
        v30 = (v28.FlySlack or 0.05) * Magnitude;
    elseif p26.phase == "wait" or p26.phase == "nibble" then
        v30 = (v28.Slack or 0.12) * Magnitude;
    elseif p26.phase == "reel" then
        v30 = ((not p26.yankLift and 0 or math.clamp(p26.t / p26.reelTime, 0, 1) * 0.06) + 0.02) * Magnitude;
    end;

    if p26.water and v30 > 0 then
        local v31 = WorldPosition.Y - p26.target.Y - 0.03;
        local v32 = WorldPosition2.Y - p26.target.Y - 0.03;

        for i = 1, 19 do
            local v33 = i / 20;
            local math_max_ret = math.max(0, (v31 + (v32 - v31) * v33) / (v33 * 3 * (1 - v33)));
            v30 = math.min(v30, math_max_ret);
            local _ = i;
        end;
    end;

    p26.sag = p26.sag + (v30 - p26.sag) * (1 - math.exp(-p27 * 6));
    local v34 = WorldPosition + v29 / 3 - Vector3.new(0, 1, 0) * p26.sag;
    local v35 = WorldPosition2 - v29 / 3 - Vector3.new(0, 1, 0) * p26.sag;
    p26.start.WorldPosition = WorldPosition;
    pointAlong(p26.start, WorldPosition, v34 - WorldPosition);
    pointAlong(p26.endAtt, WorldPosition2, WorldPosition2 - v35);
    p26.line.CurveSize0 = (v34 - WorldPosition).Magnitude;
    p26.line.CurveSize1 = (WorldPosition2 - v35).Magnitude;
end;

local function soundAt(p36, p37, p38) -- Line: 131
    -- upvalues: Config (copy), Debris (copy)
    local v39 = Config.Sounds or {};

    if not (v39[p36] and p37) then
        return nil;
    end;

    local Sound = Instance.new("Sound");
    Sound.Name = "Fishing" .. p36;
    Sound.SoundId = v39[p36];
    Sound.Volume = v39[p36 .. "Volume"] or 0.5;
    Sound.Looped = p38 == true;
    Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
    Sound.Parent = p37;
    Sound:Play();

    if not p38 then
        Sound.Ended:Once(function() -- Line: 143
            -- upvalues: Sound (copy)
            Sound:Destroy();
        end);
        Debris:AddItem(Sound, 15);
    end;

    return Sound;
end;

local function fightSounds(p40, p41) -- Line: 149
    -- upvalues: soundAt (copy)
    for _, v in ipairs(p40.loops or {}) do
        v:Destroy();
    end;

    p40.loops = {};

    if p41 then
        local loops = p40.loops;
        local v42 = soundAt("BobberLoop", p40.main, true);
        table.insert(loops, v42);
        local loops2 = p40.loops;
        local v43 = soundAt("StruggleLoop", p40.tip, true);
        table.insert(loops2, v43);
    end;
end;

local function dropMark(p44) -- Line: 158
    if p44.stopMark then
        p44.stopMark();
    end;

    p44.stopMark = nil;
end;

local function inWater(p45) -- Line: 163
    return (p45.phase == "wait" or p45.phase == "nibble") and true or p45.phase == "bite";
end;

local function clear(p46) -- Line: 167
    -- upvalues: u2 (copy), fightSounds (copy)
    local v47 = u2[p46];

    if not v47 then
        return;
    end;

    u2[p46] = nil;

    if v47.stopMark then
        v47.stopMark();
    end;

    v47.stopMark = nil;
    fightSounds(v47, false);

    if v47.stopStay then
        v47.stopStay();
    end;

    if v47.bait then
        v47.bait:Destroy();
    end;

    if v47.start then
        v47.start:Destroy();
    end;
end;

u1.cancel = clear;

local function startReel(p48, p49) -- Line: 179
    -- upvalues: fightSounds (copy), Config (copy)
    if p48.stopMark then
        p48.stopMark();
    end;

    p48.stopMark = nil;
    fightSounds(p48, false);

    if p48.stopStay then
        p48.stopStay();
        p48.stopStay = nil;
    end;

    p48.phase = "reel";
    p48.t = 0;
    p48.reelFrom = p48.pos;
    local v50;

    if p48.water == nil then
        v50 = false;
    else
        v50 = not p49;
    end;

    p48.reelWet = v50;
    local WorldPosition = p48.tip.WorldPosition;
    local Magnitude = (WorldPosition - p48.pos).Magnitude;
    local Yank = Config.Yank;

    if p48.reelWet and Yank then
        local math_clamp_ret = math.clamp(Magnitude / Config.MaxDistance, 0, 1);
        p48.reelTime = Yank.Time[1] + (Yank.Time[2] - Yank.Time[1]) * math_clamp_ret;
        p48.yankLift = (Yank.Height or 0.45) * Vector3.new(WorldPosition.X - p48.pos.X, 0, WorldPosition.Z - p48.pos.Z).Magnitude;

        return;
    end;

    p48.reelTime = math.max(Config.ReelTime or 0.28, Magnitude / (Config.ReelSpeed or 75));
    p48.yankLift = nil;
    p48.hop = 1 + (Config.ReelHop or 0.15) * Vector3.new(WorldPosition.X - p48.pos.X, 0, WorldPosition.Z - p48.pos.Z).Magnitude;
end;

local function bob(p51) -- Line: 204
    -- upvalues: Config (copy)
    local Float = Config.Float;
    local v52 = Float.Height * math.sin(p51.float * 6.283185307179586 / Float.Period);

    return Vector3.new(0, v52, 0);
end;

local function settle(p53) -- Line: 209
    -- upvalues: Config (copy)
    local Plop = Config.Plop;
    local v54 = Plop and (Plop.Time or 0) or 0;
    local v55 = (not Plop or p53.float >= v54) and 0 or -(Plop.Dip or 0.35) / 0.62 * math.exp(-3.5 * p53.float) * math.sin(p53.float * 10);
    local Vector3_new_ret = Vector3.new(0, v55, 0);
    local Float = Config.Float;
    local v56 = Float.Height * math.sin(p53.float * 6.283185307179586 / Float.Period);

    return Vector3_new_ret + Vector3.new(0, v56, 0) * (v54 <= 0 and 1 or math.min(1, p53.float / v54));
end;

local function rocking(p57) -- Line: 219
    -- upvalues: Config (copy)
    local Float = Config.Float;
    local math_rad_ret = math.rad(Float.Tilt or 0);
    local math_tan_ret = math.tan(math_rad_ret);
    local v58 = p57.float * 6.283185307179586 / Float.Period;
    local v59 = p57.rockAxis:Cross(Vector3.new(0, 1, 0));

    return (Vector3.new(0, 1, 0) + p57.rockAxis * math_tan_ret * math.sin(v58 * 0.8) + v59 * math_tan_ret * 0.5 * math.sin(v58 * 1.3 + 1)).Unit;
end;

local function bigStyle(p60) -- Line: 227
    -- upvalues: Config (copy)
    local v61 = Config.Bite or {};
    local v62 = {
        Splash = p60 and p60.BigSplash or v61.BigSplash,
        Drops = v61.BigDrops
    };
    local v63;

    if p60 then
        v63 = p60.Drop or nil;
    else
        v63 = nil;
    end;

    v62.Drop = v63;
    local v64;

    if p60 then
        v64 = p60.DropSplash or nil;
    else
        v64 = nil;
    end;

    v62.DropSplash = v64;
    local v65;

    if p60 then
        v65 = p60.DropColors or nil;
    else
        v65 = nil;
    end;

    v62.DropColors = v65;
    local v66;

    if p60 then
        v66 = p60.DropGravity or nil;
    else
        v66 = nil;
    end;

    v62.DropGravity = v66;
    v62.Extra = p60 and p60.BigBurst or nil;

    return v62;
end;

local function startNibble(p67, p68) -- Line: 240
    -- upvalues: Config (copy), Effects (copy)
    local Bite = Config.Bite;
    p68.phase = "nibble";
    p68.t = 0;
    Effects.splash(p68.target, p68.water, p68.rng, Bite.Nibble.Splash);
    p68.stopMark = Effects.hookAlert(p67.Character, Bite.Window);
end;

local function startBite(p69, p70) -- Line: 248
    -- upvalues: fightSounds (copy), soundAt (copy), Effects (copy), Players (copy), u1 (copy)
    p70.rng = Random.new(p70.seed + 1);

    if p70.stopMark then
        p70.stopMark();
    end;

    p70.stopMark = nil;
    p70.phase = "bite";
    p70.t = 0;
    p70.tugs = 0;
    p70.nextTug = 0;
    p70.tug = nil;
    p70.landAt = nil;
    fightSounds(p70, true);
    soundAt("ReelStart", p70.tip);
    Effects.reelFlash(p69.Character);

    if p69 == Players.LocalPlayer and u1.onBite then
        task.spawn(u1.onBite, p70.rarityName);
    end;
end;

local function land(u71, p72, p73) -- Line: 263
    -- upvalues: Effects (copy), bigStyle (copy), Config (copy), soundAt (copy), Players (copy), u1 (copy), Catch (copy), startReel (copy)
    if p73 then
        p72.rng = Random.new(p73);
    end;

    Effects.splash(p72.target, p72.water, p72.rng, 1, (bigStyle(p72.rarity)));
    local v74 = Config.Sounds or {};
    local v75 = v74.CatchRarity and v74.CatchRarity[p72.rarityName or "Normal"];

    if v75 then
        Effects.sound(v75, p72.pos or p72.target, v74.CatchRarityVolume);
    end;

    soundAt("CatchRod", p72.tip);
    local rarityName = p72.rarityName;

    local function reveal() -- Line: 272
        -- upvalues: u71 (copy), Players (ref), u1 (ref), rarityName (copy)
        if u71 == Players.LocalPlayer and u1.onReveal then
            task.spawn(u1.onReveal, rarityName);
        end;
    end;

    local table_pack_ret = table.pack(Config.catchTimes(p73 or p72.rng:NextInteger(1, 1073741824)));
    local start = Catch.start;
    local target = p72.target;
    local water = p72.water;
    local rng = p72.rng;
    local v76 = {
        Times = table_pack_ret,
        OnPop = reveal,
        Rarity = rarityName
    };
    local v77;

    if Config.Prizes == nil then
        v77 = false;
    else
        v77 = Config.Prizes[rarityName or "Normal"] ~= nil;
    end;

    v76.Carry = v77;

    if not (start(u71, target, water, rng, v76) or (u71 ~= Players.LocalPlayer or not u1.onReveal)) then
        task.spawn(u1.onReveal, rarityName);
    end;

    startReel(p72);
end;

local function waterSound(p78, p79) -- Line: 282
    -- upvalues: Config (copy), Effects (copy)
    local v80 = Config.Sounds or {};

    if v80[p78] then
        Effects.sound(v80[p78], p79, v80[p78 .. "Volume"], v80.PitchVary);
    end;
end;

local function obstacle(p81, p82, p83, p84) -- Line: 287
    -- upvalues: Config (copy)
    local v85 = p83 - p82;

    if v85.Magnitude < 0.001 then
        return nil;
    end;

    local v86 = workspace:Raycast(p82, v85, p84);

    if not v86 or v86.Instance:HasTag(Config.WaterTag) then
        return nil;
    end;

    if (v86.Position - p81.target).Magnitude < 0.75 then
        return nil;
    end;

    return v86;
end;

local function stepFly(p87, p88, p89) -- Line: 296
    -- upvalues: Config (copy), place (copy), startReel (copy), Effects (copy)
    local math_min_ret = math.min(p87.t / p87.flight, 1);
    local v90 = Config.Drag or 0;
    local v91;

    if v90 > 0.001 then
        v91 = (1 - math.exp(-v90 * math_min_ret)) / (1 - math.exp(-v90));
    else
        v91 = math_min_ret;
    end;

    local v92 = p87.from:Lerp(p87.target, v91);
    local Vector3_new_ret = Vector3.new(v92.X, p87.from.Y + (p87.target.Y - p87.from.Y) * math_min_ret + p87.arc * 4 * math_min_ret * (1 - math_min_ret), v92.Z);
    local pos = p87.pos;
    local v93 = Vector3_new_ret - pos;
    local v94;

    if v93.Magnitude < 0.001 then
        v94 = nil;
    else
        v94 = workspace:Raycast(pos, v93, p89);

        if v94 and not v94.Instance:HasTag(Config.WaterTag) then
            if (v94.Position - p87.target).Magnitude < 0.75 then
                v94 = nil;
            end;
        else
            v94 = nil;
        end;
    end;

    if v94 then
        place(p87, v94.Position + v94.Normal * 0.2, p87.up);
        startReel(p87, true);

        return;
    end;

    local v95 = (Vector3_new_ret - p87.pos) / math.max(p88, 0.001);
    local v96 = v95.Magnitude <= 2 and Vector3.new(0, 1, 0) or -v95.Unit;
    local v97 = p87.up:Lerp(v96, 1 - math.exp(-10 * p88));

    if v97.Magnitude > 0.001 then
        v96 = v97.Unit;
    end;

    p87.up = v96;
    place(p87, Vector3_new_ret, p87.up);

    if math_min_ret < 1 then
        return;
    end;

    if not p87.water then
        place(p87, p87.rest, p87.up);
        startReel(p87, true);

        return;
    end;

    p87.phase = "wait";
    p87.t = 0;
    p87.float = 0;
    Effects.splash(p87.target, p87.water, p87.rng);
    local target = p87.target;
    local v98 = Config.Sounds or {};

    if v98.BobberLand then
        Effects.sound(v98.BobberLand, target, v98.BobberLandVolume, v98.PitchVary);
    end;

    p87.stopStay = Effects.stay(p87.target);
end;

local function pullAt(p99) -- Line: 324
    if p99 < 0.2 then
        return p99 / 0.2;
    end;

    return 1 - (p99 - 0.2) / 0.8;
end;

local function stepNibble(p100, p101) -- Line: 328
    -- upvalues: Config (copy), place (copy), settle (copy), rocking (copy)
    local Bite = Config.Bite;
    local Nibble = Bite.Nibble;
    local math_floor_ret = math.floor(p100.t / Nibble.Gap);
    local v102 = (p100.t - math_floor_ret * Nibble.Gap) / Nibble.Time;
    local v103;

    if v102 < 1 and math_floor_ret * Nibble.Gap + Nibble.Time <= Bite.Window then
        local v104;

        if v102 < 0.2 then
            v104 = v102 / 0.2;
        else
            v104 = 1 - (v102 - 0.2) / 0.8;
        end;

        v103 = Nibble.Dip * (math_floor_ret == 0 and 1 or 0.6) * v104;
    else
        v103 = 0;
    end;

    local v105 = p100.rest + settle(p100) - Vector3.new(0, 1, 0) * v103;
    local v106 = rocking(p100);
    local v107 = p100.up:Lerp(v106, 1 - math.exp(-6 * p101));

    if v107.Magnitude > 0.001 then
        v106 = v107.Unit;
    end;

    p100.up = v106;
    place(p100, v105, p100.up);

    if p100.t >= Bite.Window then
        if p100.stopMark then
            p100.stopMark();
        end;

        p100.stopMark = nil;
        p100.phase = "wait";
        p100.t = 0;
        p100.missedAt = os.clock();
        p100.misses = (p100.misses or 0) + 1;
    end;
end;

local function stepBite(p108, p109, p110) -- Line: 347
    -- upvalues: Config (copy), Effects (copy), place (copy), land (copy)
    local Bite = Config.Bite;
    local v111 = not Config.Minigame;

    if p109.t >= p109.nextTug and (not v111 or p109.tugs < Bite.Tugs) then
        p109.tugs = p109.tugs + 1;
        local v112 = p109.rng:NextNumber(0, 6.283185307179586);
        local v113 = {
            at = p109.t
        };
        local math_cos_ret = math.cos(v112);
        local math_sin_ret = math.sin(v112);
        v113.dir = Vector3.new(math_cos_ret, 0, math_sin_ret);
        p109.tug = v113;
        p109.nextTug = p109.t + p109.rng:NextNumber(Bite.Gap[1], Bite.Gap[2]);
        local rarity = p109.rarity;

        if rarity and rarity.TugSplash and (not v111 or p109.tugs > Bite.Tugs - (rarity.RareTugs or Bite.Tugs)) then
            Effects.splash(p109.target, p109.water, p109.rng, rarity.TugScale or 1, {
                Splash = rarity.TugSplash,
                Drops = Bite.TugSplash,
                Drop = rarity.Drop,
                DropSplash = rarity.DropSplash,
                DropCount = rarity.TugDrops,
                Particles = rarity.TugParticles,
                DropColors = rarity.DropColors,
                DropGravity = rarity.DropGravity
            });
        else
            Effects.splash(p109.target, p109.water, p109.rng, Bite.TugSplash);
        end;

        if v111 and p109.tugs >= Bite.Tugs then
            p109.landAt = p109.t + Bite.Finish;
        end;
    end;

    local Float = Config.Float;
    local v114 = Float.Height * math.sin(p109.float * 6.283185307179586 / Float.Period);
    local Vector3_new_ret = Vector3.new(0, v114, 0);
    local tug = p109.tug;
    local v115 = tug and ((p109.t - tug.at) / Bite.TugTime or 1) or 1;
    local v116;

    if v115 >= 0 and v115 < 1 then
        local v117;

        if v115 < 0.2 then
            v117 = v115 / 0.2;
        else
            v117 = 1 - (v115 - 0.2) / 0.8;
        end;

        Vector3_new_ret = Vector3_new_ret + (Vector3.new(0, -Bite.Dip, 0) + tug.dir * Bite.Jerk) * v117;
        v116 = Vector3.new(0, 1, 0) - tug.dir * v117 * 1.1;
    else
        v116 = Vector3.new(0, 1, 0);
    end;

    local math_sin_ret = math.sin(p109.t * 21);
    local math_cos_ret = math.cos(p109.t * 17);
    local v118 = Vector3.new(math_sin_ret, 0, math_cos_ret) * 0.08;
    local v119 = p109.rest + Vector3_new_ret;
    local Unit = (v116 + v118).Unit;
    local v120 = p109.up:Lerp(Unit, 1 - math.exp(-14 * p110));

    if v120.Magnitude > 0.001 then
        Unit = v120.Unit;
    end;

    p109.up = Unit;
    place(p109, v119, p109.up);

    if p109.landAt and p109.t >= p109.landAt then
        land(p108, p109);
    end;
end;

local function stepReel(p121, p122, p123) -- Line: 380
    -- upvalues: place (copy), clear (copy)
    local math_min_ret = math.min(p122.t / p122.reelTime, 1);
    local WorldPosition = p122.tip.WorldPosition;
    local v124;

    if p122.yankLift then
        local v125 = math_min_ret * ((1 - math_min_ret) * 0.7 + 1);
        local reelFrom = p122.reelFrom;
        local v126 = reelFrom:Lerp(WorldPosition, 0.35);
        local X = v126.X;
        local v127 = math.max(reelFrom.Y, WorldPosition.Y) + p122.yankLift;
        local Vector3_new_ret = Vector3.new(X, v127, v126.Z);
        v124 = reelFrom * (1 - v125) ^ 2 + Vector3_new_ret * (v125 * 2 * (1 - v125)) + WorldPosition * (v125 * v125);
    else
        local v128 = 1 - (1 - math_min_ret) ^ 2.2;
        local reelFrom = p122.reelFrom;
        local v129 = reelFrom:Lerp(WorldPosition, 0.3);
        local X = v129.X;
        local v130 = math.max(reelFrom.Y, WorldPosition.Y) + p122.hop;
        local Vector3_new_ret = Vector3.new(X, v130, v129.Z);
        v124 = reelFrom * (1 - v128) ^ 2 + Vector3_new_ret * (v128 * 2 * (1 - v128)) + WorldPosition * (v128 * v128);
    end;

    local v131 = WorldPosition - v124;
    local v132 = v131.Magnitude <= 0.1 and Vector3.new(0, 1, 0) or v131.Unit;
    local v133 = p122.up:Lerp(v132, 1 - math.exp(-16 * p123));

    if v133.Magnitude > 0.001 then
        v132 = v133.Unit;
    end;

    p122.up = v132;
    place(p122, v124, p122.up);

    if math_min_ret >= 1 then
        clear(p121);
    end;
end;

local function step(p134) -- Line: 402
    -- upvalues: u2 (copy), clear (copy), flightParams (copy), stepFly (copy), place (copy), settle (copy), rocking (copy), Config (copy), Effects (copy), stepNibble (copy), stepBite (copy), stepReel (copy), drawLine (copy), u3 (ref)
    local v135 = nil;

    for i, v in pairs(u2) do
        local tip = v.tip;

        if tip.Parent and tip:IsDescendantOf(workspace) then
            v.t = v.t + p134;

            if v.phase == "fly" then
                v135 = v135 or flightParams();
                stepFly(v, p134, v135);
            elseif v.phase == "wait" then
                v.float = v.float + p134;
                local v136 = v.rest + settle(v);
                local v137 = rocking(v);
                local v138 = v.up:Lerp(v137, 1 - math.exp(-6 * p134));

                if v138.Magnitude > 0.001 then
                    v137 = v138.Unit;
                end;

                v.up = v137;
                place(v, v136, v.up);

                if Config.Bite and (v.known and v.t >= Config.biteWait(v.seed, v.misses)) then
                    local Bite = Config.Bite;
                    v.phase = "nibble";
                    v.t = 0;
                    Effects.splash(v.target, v.water, v.rng, Bite.Nibble.Splash);
                    v.stopMark = Effects.hookAlert(i.Character, Bite.Window);
                end;
            elseif v.phase == "nibble" then
                v.float = v.float + p134;
                stepNibble(v, p134);
            elseif v.phase == "bite" then
                v.float = v.float + p134;
                stepBite(i, v, p134);
            elseif v.phase == "reel" then
                stepReel(i, v, p134);
            end;

            if u2[i] == v then
                drawLine(v, p134);
            end;
        else
            clear(i);
        end;
    end;

    if next(u2) == nil and u3 then
        u3:Disconnect();
        u3 = nil;
    end;
end;

function u1.castSound(p139) -- Line: 435
    -- upvalues: soundAt (copy), u1 (copy)
    soundAt("CastRod", u1.tipOf(p139));
end;

local function setFish(p140, p141) -- Line: 439
    -- upvalues: Config (copy)
    local v142;

    if typeof(p141) == "string" and Config.Rarities then
        v142 = Config.Rarities[p141] or nil;
    else
        v142 = nil;
    end;

    p140.rarity = v142;
    p140.rarityName = v142 and p141 and p141 or nil;
    p140.known = true;
end;

function u1.fish(p143, p144, p145) -- Line: 446
    -- upvalues: u2 (copy), Config (copy)
    local v146 = u2[p143];

    if v146 and v146.seed == p144 then
        local v147;

        if typeof(p145) == "string" and Config.Rarities then
            v147 = Config.Rarities[p145] or nil;
        else
            v147 = nil;
        end;

        v146.rarity = v147;
        v146.rarityName = v147 and p145 and p145 or nil;
        v146.known = true;
    end;
end;

function u1.cast(p148, p149, p150, p151) -- Line: 451
    -- upvalues: u1 (copy), clear (copy), makeBait (copy), Config (copy), waterAt (copy), Players (copy), place (copy), Effects (copy), u2 (copy), drawLine (copy), u3 (ref), RunService (copy), step (copy)
    local v152 = u1.tipOf(p148);

    if not v152 or typeof(p149) ~= "Vector3" then
        return;
    end;

    clear(p148);
    local v153, v154, v155 = makeBait();
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "FishingLineStart";
    Attachment:SetAttribute("ExemptAtt", true);
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = v152.WorldPosition;
    local Beam = Instance.new("Beam");
    Beam.Name = "Line";
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = v154;
    Beam.Width0 = Config.Line.Width;
    Beam.Width1 = Config.Line.Width;
    Beam.Color = ColorSequence.new(Config.Line.Color);
    Beam.Transparency = NumberSequence.new(Config.Line.Transparency);
    Beam.FaceCamera = true;
    Beam.Segments = 16;
    Beam.Parent = v155;
    local WorldPosition = v152.WorldPosition;
    local Magnitude = (p149 - WorldPosition).Magnitude;
    local math_clamp_ret = math.clamp(Magnitude / Config.MaxDistance, 0, 1);
    local v156 = waterAt(p149);
    local Attribute = v155:GetAttribute("WaterOffset");
    local v157 = typeof(Attribute) ~= "number" and 0.08 or Attribute;
    local v158 = p150 or math.random(1, 1073741824);
    local v159 = Random.new(v158 + 7):NextNumber(0, 6.283185307179586);
    local v160 = {
        t = 0,
        phase = "fly",
        sag = 0,
        up = Vector3.new(0, 1, 0),
        tip = v152,
        bait = v153,
        main = v155,
        endAtt = v154,
        start = Attachment,
        line = Beam,
        from = WorldPosition,
        target = p149,
        water = v156,
        seed = v158,
        rng = Random.new(v158)
    };
    local math_cos_ret = math.cos(v159);
    local math_sin_ret = math.sin(v159);
    v160.rockAxis = Vector3.new(math_cos_ret, 0, math_sin_ret);
    v160.flight = Config.FlightTime[1] + (Config.FlightTime[2] - Config.FlightTime[1]) * math_clamp_ret;
    v160.arc = Config.ArcHeight[1] + Config.ArcHeight[2] * Magnitude;

    if not v156 then
        v157 = v155.Size.Y / 2;
    end;

    v160.rest = p149 + Vector3.new(0, v157, 0);

    if p148 ~= Players.LocalPlayer then
        local v161;

        if typeof(p151) == "string" and Config.Rarities then
            v161 = Config.Rarities[p151] or nil;
        else
            v161 = nil;
        end;

        v160.rarity = v161;
        v160.rarityName = v161 and p151 and p151 or nil;
        v160.known = true;
    end;

    place(v160, WorldPosition);
    v153.Parent = Effects.folder();
    u2[p148] = v160;
    drawLine(v160, 0);

    if not u3 then
        u3 = RunService.RenderStepped:Connect(step);
    end;
end;

function u1.hook(p162) -- Line: 497
    -- upvalues: u2 (copy), Config (copy), startBite (copy)
    local v163 = u2[p162];

    if v163 and (Config.Bite and (v163.phase == "nibble" or v163.phase == "wait")) then
        startBite(p162, v163);
    end;
end;

function u1.failSound(p164) -- Line: 502
    -- upvalues: u2 (copy), soundAt (copy)
    local v165 = u2[p164];

    if v165 then
        soundAt("Snap", v165.tip);
    end;
end;

function u1.snap(p166) -- Line: 507
    -- upvalues: clear (copy)
    clear(p166);
end;

function u1.reel(p167) -- Line: 511
    -- upvalues: u2 (copy), Effects (copy), startReel (copy)
    local v168 = u2[p167];

    if not v168 or v168.phase == "reel" then
        return;
    end;

    if ((v168.phase == "wait" or v168.phase == "nibble") and true or v168.phase == "bite") and v168.water then
        Effects.splash(v168.target, v168.water, v168.rng);
    end;

    startReel(v168);
end;

function u1.land(p169, p170) -- Line: 518
    -- upvalues: u2 (copy), land (copy)
    local v171 = u2[p169];

    if not (v171 and v171.water and (v171.phase == "wait" or v171.phase == "nibble" or v171.phase == "bite")) then
        return;
    end;

    land(p169, v171, typeof(p170) == "number" and p170 and p170 or nil);
end;

function u1.state(p172) -- Line: 524
    -- upvalues: u2 (copy)
    return u2[p172];
end;

return u1;