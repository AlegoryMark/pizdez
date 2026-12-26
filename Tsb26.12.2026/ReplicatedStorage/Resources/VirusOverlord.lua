-- ModuleScript: VirusOverlord
-- Path: ReplicatedStorage/Resources/VirusOverlord

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local ContentProvider = game:GetService("ContentProvider");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local tools = require(script.Parent:WaitForChild("SpartanWarrior")).tools;
local tween = tools.tween;
local destroyIn = tools.destroyIn;
local lookFlat = tools.lookFlat;
local upright = tools.upright;
local mapRay = tools.mapRay;
local groundColour = tools.groundColour;
local colourUnder = tools.colourUnder;
local emit = tools.emit;
local switch = tools.switch;
local place = tools.place;
local weldTo = tools.weldTo;
local shake = tools.shake;
local contrast = tools.contrast;
local light = tools.light;
local flipbook = tools.flipbook;
local between = tools.between;
local Color3_new_ret = Color3.new();
local Color3_new_ret2 = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(255, 0, 0);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 53, 53);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 201, 201);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 74, 19);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 66, 66);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 19, 19);
local CFrame_new_ret = CFrame.new(0, -6.76326656, -7.59671211);
local u1 = { "Right Arm", "Left Arm", "Right Leg", "Left Leg" };
local CFrame_new_ret2 = CFrame.new(0, 0, -3.5);
local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 1.5707963267948966);
local u2 = {
    ["Dash Start Single"] = 89930620338700,
    ["Dash Start Twin"] = 108252141474155,
    ["Dash Hit Single"] = 111068555816687,
    ["Dash Hit Twin"] = 107948391189737,
    ["Searing Shot"] = 98796534757969,
    ["Searing Rush"] = 75355416879500,
    ["Searing Stab"] = 80106130824888,
    ["Searing Victim"] = 101334540300434,
    ["Searing Air"] = 90819834858529,
    ["Searing Air Shot"] = 118326722127236,
    ["Blazing Downfall"] = 125549432267174,
    ["Blazing Grab"] = 97663848717054,
    ["Blazing Victim"] = 114739774574567,
    ["Blazing Dive"] = 124151869193078,
    ["Blazing Dive Hit"] = 77594057092443,
    ["Laser Rush"] = 127211461772303,
    ["Laser Grab"] = 89135471610204,
    ["Laser Victim"] = 139574595781391,
    ["Laser Slash"] = 127848030104569,
    ["Laser Whiff"] = 128244914483443,
    ["Laser Slashed 1"] = 139835845298920,
    ["Laser Slashed 2"] = 86789632501521,
    ["Laser Slashed 3"] = 117401809626414,
    ["Laser Slashed 4"] = 72764617793952,
    ["Twin Stance"] = 83824546924985,
    ["Twin Stepback"] = 124866392112033,
    ["Twin Dash"] = 133800447689280,
    ["Twin Victim"] = 79829011730948,
    ["Corrupted Spikes"] = 128794641384751,
    ["Awaken Cast"] = 139910324806945,
    ["Awaken Grab"] = 97513567958762,
    ["Cryptic Rushdown"] = 95615889900851,
    ["Infernal Blades"] = 138097505797019,
    ["Viral Cut"] = 139340469037628,
    ["Glitch Takeover"] = 91141482456775
};
local u3 = {
    SearingCast = { 84953142186377, 4 },
    SearingShoot = { 132847273117349, 6 },
    SearingExplosion = { 102484587457326, 3.75 },
    SearingRush = { 94589100112419, 3.5 },
    SearingStab = { 90488948820979, 3.5 },
    SearingAir = { 118536399896149, 3.25 },
    SearingAirCharge = { 119285112733240, 3.75 },
    SearingAirShoot = { 90396329522462, 6 },
    BlazingCast = { 86179295882680, 4 },
    BlazingGrab = { 110442269614209, 4 },
    BlazingDive = { 134528122358270, 4 },
    BlazingExplosion = { 115653334704694, 4 },
    BlazingDebris = { 89134362641180, 4 },
    LaserCast = { 132633942136529, 2.5 },
    LaserGrab = { 114282324058404, 2.5 },
    LaserSlash = { 134123573954229, 4 },
    LaserWhirl = { 83803459858968, 4 },
    LaserCut = { 108584678560510, 4 },
    TwinStance = { 116206933190780, 3.5 },
    TwinStep = { 132411263140346, 4 },
    TwinFoley = { 90462895410427, 4.5 },
    TwinCut = { 80713043888620, 6 },
    SpikesCast = { 90129264979735, 3.5 },
    SpikesWeak = { 85296622217145, 4 },
    SpikesStrong = { 130706169063343, 4 },
    AwakenInit = { 84665326876546, 2.55 },
    AwakenInitMusic = { 137182502314894, 2.55 },
    AwakenCutscene = { 102959489641671, 5 },
    AwakenTheme = { 137822589911101, 2.5 },
    CrypticRushdown = { 71257294576907, 6.25 },
    CrypticRushdownCrater = { 120286581247374, 6.25 },
    CrypticRushdownCrater2 = { 128898826660239, 6.25 },
    CrypticRushdownHit1 = { 127511651540653, 6.25 },
    CrypticRushdownHit2 = { 83939018333552, 6.25 },
    CrypticRushdownHit3 = { 138512437154501, 6.25 },
    CrypticRushdownHit4 = { 114171996791310, 6.25 },
    FlamePillarUser = { 111609614266361, 7.5 },
    FlamePillarExplosion = { 73272877625526, 6 },
    FlamePillarInfection = { 126266802899433, 6 },
    ViralCutUser = { 94058545128600, 6.5 },
    ViralCutProjectile = { 140599258397436, 6 },
    ViralCutExplosion = { 109153714452571, 3 },
    M1Swing1 = { 99328970311205, 2 },
    M1Swing2 = { 104640102452700, 2 },
    M1Swing3 = { 122996781167380, 2 },
    M1Swing4 = { 106636111280781, 2 },
    M1Hit1 = { 73959101578806, 2 },
    M1Hit2 = { 116486739302943, 2 },
    M1Hit3 = { 78838315214761, 2 },
    M1Hit4 = { 123362652628473, 2.75 },
    MeterTick = { 73959101578806, 0.9 }
};
local u4 = {};
local LocalPlayer = Players.LocalPlayer;
local Kit = script:WaitForChild("Kit");
tools.dropRocks(Kit);
local Random_new_ret = Random.new();
local u5 = {};
local u6 = {};
local u7 = {};
local u8 = {};
local u9 = nil;

local function cf(...) -- Line: 166
    return CFrame.new(...);
end;

local function turn(p10, p11, p12) -- Line: 170
    return CFrame.Angles(p10, p11, p12);
end;

local function expo(p13) -- Line: 174
    return p13 >= 1 and 1 or 1 - 2 ^ (-10 * p13);
end;

local function quad(p14) -- Line: 178
    return 1 - (1 - math.min(p14, 1)) ^ 2;
end;

local function mine(p15) -- Line: 182
    -- upvalues: LocalPlayer (copy)
    return p15.char == LocalPlayer.Character;
end;

local function U(p16) -- Line: 186
    -- upvalues: upright (copy)
    return upright(p16.root.CFrame);
end;

local function ground(p17) -- Line: 190
    -- upvalues: colourUnder (copy)
    return colourUnder(p17.Position);
end;

local function sound(p18, p19, p20) -- Line: 194
    -- upvalues: u3 (copy), cf (copy)
    local v21 = {
        SoundId = "rbxassetid://" .. u3[p18][1],
        Volume = u3[p18][2] * (p20 and 0.5 or 1)
    };

    if p20 then
        v21.Parent = game:GetService("SoundService");
    elseif typeof(p19) == "Instance" then
        v21.Parent = p19;
    else
        v21.CFrame = typeof(p19) == "CFrame" and p19 and p19 or cf(p19);
    end;

    local shared_sfx_ret = shared.sfx(v21);
    shared_sfx_ret:Play();

    return shared_sfx_ret;
end;

local function voice(p22, p23) -- Line: 211
    -- upvalues: sound (copy)
    p22.sounds[p23] = sound(p23, p22.root);
end;

local function quiet(p24, p25, p26) -- Line: 215
    -- upvalues: tween (copy), destroyIn (copy)
    local v27 = p24.sounds[p25];
    p24.sounds[p25] = nil;

    if v27 and v27.Parent then
        tween(v27, p26, "Sine", {
            Volume = 0
        });
        destroyIn(v27, p26 + 0.05);
    end;
end;

local function jolt(p28, p29, p30, p31) -- Line: 224
    -- upvalues: shake (copy)
    shake(p28, (p29 / 33) ^ 2 * 10, p30 or p28.root.Position, p31 or 0);
end;

local function rattle(p32, p33) -- Line: 228
    -- upvalues: LocalPlayer (copy)
    if p32 == LocalPlayer.Character and shared.addshake then
        shared.addshake((p33 / 33) ^ 2 * 10);
    end;
end;

local function flash(p34, p35, p36, p37, p38) -- Line: 234
    -- upvalues: contrast (copy)
    contrast({
        char = p34
    }, p35, p36, p37, p38 and {
        TintColor = p38
    });
end;

local function inside(p39, p40, p41) -- Line: 238
    -- upvalues: destroyIn (copy)
    if p40 then
        local v42 = p39:Clone();
        v42.Parent = p40;
        destroyIn(v42, p41);

        return v42;
    end;
end;

local function spot(p43, p44, p45, p46) -- Line: 248
    -- upvalues: destroyIn (copy), emit (copy)
    local workspace_Terrain = workspace.Terrain;
    local v47;

    if workspace_Terrain then
        v47 = p43:Clone();
        v47.Parent = workspace_Terrain;
        destroyIn(v47, p45);
    else
        v47 = nil;
    end;

    v47.WorldCFrame = p44;
    emit(v47, p46);

    return v47;
end;

local function burstAt(p48, p49, p50, p51) -- Line: 255
    -- upvalues: place (copy), emit (copy)
    local v52 = place(p48, p49, p50);
    emit(v52, p51);

    return v52;
end;

local function screen(p53) -- Line: 261
    -- upvalues: destroyIn (copy), emit (copy), RunService (copy)
    local workspace_Terrain = workspace.Terrain;
    local u54;

    if workspace_Terrain then
        u54 = p53:Clone();
        u54.Parent = workspace_Terrain;
        destroyIn(u54, 1);
    else
        u54 = nil;
    end;

    local Attribute = u54:GetAttribute("Offset");
    u54.WorldCFrame = workspace.CurrentCamera.CFrame * Attribute;
    emit(u54);
    local u55 = RunService.PreRender:Connect(function() -- Line: 264, Name: follow
        -- upvalues: u54 (copy), Attribute (copy)
        u54.WorldCFrame = workspace.CurrentCamera.CFrame * Attribute;
    end);
    task.delay(1, function() -- Line: 270
        -- upvalues: u55 (copy)
        u55:Disconnect();
    end);
end;

local function fadeTrails(p56, p57) -- Line: 275
    -- upvalues: switch (copy), destroyIn (copy)
    for _, descendant in ipairs(p56:GetDescendants()) do
        if descendant:IsA("Trail") then
            descendant.Enabled = false;
        end;
    end;

    switch(p56, false, "ParticleEmitter");

    if p57 then
        destroyIn(p56, p57);
    end;
end;

local function glowOn(p58, p59, p60, p61, p62) -- Line: 287
    local Highlight = Instance.new("Highlight");
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = p58;
    Highlight.FillColor = p59;
    Highlight.FillTransparency = p60;
    Highlight.OutlineColor = p61;
    Highlight.OutlineTransparency = p62;
    Highlight.Parent = p58;

    return Highlight;
end;

local u63 = setmetatable({}, {
    __mode = "k"
});

local function seq(p64, p65) -- Line: 300
    -- upvalues: u63 (copy), tween (copy), destroyIn (copy)
    local v66 = u63[p64];

    if v66 and v66.Parent then
        v66.Enabled = false;
    end;

    local v67 = p65[1];
    local v68 = v67[2];
    local v69 = v67[3];
    local v70 = v67[4];
    local v71 = v67[5];
    local Highlight = Instance.new("Highlight");
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = p64;
    Highlight.FillColor = v68;
    Highlight.FillTransparency = v69;
    Highlight.OutlineColor = v70;
    Highlight.OutlineTransparency = v71;
    Highlight.Parent = p64;
    u63[p64] = Highlight;

    for i = 2, #p65 do
        local u72 = p65[i - 1];
        local u73 = p65[i];
        task.delay(u72[1], function() -- Line: 310
            -- upvalues: tween (ref), Highlight (copy), u73 (copy), u72 (copy)
            tween(Highlight, u73[1] - u72[1], "Sine", {
                FillColor = u73[2],
                FillTransparency = u73[3],
                OutlineColor = u73[4],
                OutlineTransparency = u73[5]
            }, "InOut");
        end);
        local _ = i;
    end;

    destroyIn(Highlight, p65[#p65][1]);

    return Highlight;
end;

local function hurtFlash(p74) -- Line: 323
    -- upvalues: seq (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy)
    seq(p74, {
        {
            0,
            Color3_fromRGB_ret2,
            0.2,
            Color3_new_ret,
            0
        },
        {
            0.35,
            Color3_fromRGB_ret2,
            1,
            Color3_new_ret,
            1
        }
    });
end;

local function darkFlash(p75) -- Line: 327
    -- upvalues: seq (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy)
    seq(p75, {
        {
            0,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            0
        },
        {
            0.5,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        }
    });
end;

local function fadeGlow(p76, p77, p78, p79, p80, u81, u82, u83) -- Line: 331
    -- upvalues: tween (copy), destroyIn (copy)
    local Highlight = Instance.new("Highlight");
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = p76;
    Highlight.FillColor = p77;
    Highlight.FillTransparency = p78;
    Highlight.OutlineColor = p79;
    Highlight.OutlineTransparency = 0;
    Highlight.Parent = p76;
    task.delay(p80, function() -- Line: 333
        -- upvalues: tween (ref), Highlight (copy), u81 (copy), u83 (copy), u82 (copy), destroyIn (ref)
        tween(Highlight, u81, "Sine", {
            FillTransparency = 1
        }, u83);
        tween(Highlight, u82, "Sine", {
            OutlineTransparency = 1
        }, u83);
        destroyIn(Highlight, u82 + 0.05);
    end);
end;

local function beamKeys(u84, u85) -- Line: 340
    -- upvalues: RunService (copy)
    local u86 = {};

    for _, descendant in ipairs(u84:GetDescendants()) do
        if descendant:IsA("Beam") then
            table.insert(u86, { descendant, descendant.Transparency });
        end;
    end;

    local os_clock_ret = os.clock();
    local u87 = nil;

    local function step() -- Line: 349
        -- upvalues: os_clock_ret (copy), u85 (copy), u86 (copy), u84 (copy), u87 (ref)
        local v88 = os.clock() - os_clock_ret;
        local v89 = u85[#u85];
        local v90 = u85[#u85];

        for i = 2, #u85 do
            if v88 < u85[i][1] then
                v89 = u85[i - 1];
                v90 = u85[i];
                break;
            end;

            local _ = i;
        end;

        local v91 = v89 == v90 and 1 or 1 - (1 - math.min((v88 - v89[1]) / (v90[1] - v89[1]), 1)) ^ 2;
        local v92 = v89[2] + (v90[2] - v89[2]) * v91;

        for _, v in ipairs(u86) do
            local v93 = v;
            local v94 = {};

            for _, v2 in ipairs(v[2].Keypoints) do
                table.insert(v94, NumberSequenceKeypoint.new(v2.Time, 1 - (1 - v2.Value) * (1 - v92)));
            end;

            v93[1].Enabled = true;
            v93[1].Transparency = NumberSequence.new(v94);
            v93[1].TextureSpeed = v89[3] + (v90[3] - v89[3]) * v91;

            if v89[4] then
                v93[1].Width0 = v89[4] + (v90[4] - v89[4]) * v91;
                v93[1].Width1 = v93[1].Width0;
            end;
        end;

        if v89 == v90 or not u84.Parent then
            u87:Disconnect();
        end;
    end;

    u87 = RunService.PreRender:Connect(step);
    step();
end;

local function easing(p95, p96) -- Line: 381
    return Enum.EasingStyle[p95:GetAttribute(p96 .. "EasingStyle") or "Quad"], Enum.EasingDirection[p95:GetAttribute(p96 .. "EasingDirection") or "Out"];
end;

local function meshCopy(p97, p98, p99, p100) -- Line: 385
    -- upvalues: between (copy), cf (copy), Random_new_ret (copy), easing (copy), TweenService (copy), flipbook (copy), destroyIn (copy)
    local Start = p97.Start;
    local End = p97.End;
    local v101 = p97:GetAttribute("TimeScale") or 1;
    local v102 = between(p97:GetAttribute("Lifetime"));
    local math_max_ret = math.max(v102 / (v101 > 0 and v101 and v101 or 1), 0.02);
    local v103 = typeof(p98) == "CFrame" and p98 and p98 or p98.CFrame;

    if p97:GetAttribute("SpawnOffset") and typeof(p98) == "Instance" then
        local v104 = p98.Size / 2;
        v103 = v103 * cf(Random_new_ret:NextNumber(-v104.X, v104.X), Random_new_ret:NextNumber(-v104.Y, v104.Y), Random_new_ret:NextNumber(-v104.Z, v104.Z));
    end;

    local v105 = Start:Clone();
    local v106 = v103 * cf(p97:GetAttribute("Offset") or Vector3.new(0, 0, 0));
    local v107 = between(p97:GetAttribute("RotationX"));
    local math_rad_ret = math.rad(v107);
    local v108 = between(p97:GetAttribute("RotationY"));
    local math_rad_ret2 = math.rad(v108);
    local v109 = between(p97:GetAttribute("RotationZ"));
    local math_rad_ret3 = math.rad(v109);
    v105.CFrame = v106 * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3);
    v105.CastShadow = false;
    v105.Anchored = not p100;

    if p99 then
        for _, child in ipairs(v105:GetChildren()) do
            if child:IsA("Highlight") then
                child:Destroy();
            end;
        end;
    end;

    local TweenInfo_new_ret = TweenInfo.new(math_max_ret, easing(p97, ""));
    local v110 = Start.CFrame:ToObjectSpace(End.CFrame);
    local v111 = v105:FindFirstChildOfClass("SpecialMesh");
    local v112 = v105:FindFirstChildOfClass("Decal");
    local v113 = {};
    local v114 = p97:GetAttribute("StartTransparency") or 1;
    local v115 = p97:GetAttribute("Transparency") or 1;

    if v111 then
        TweenService:Create(v111, TweenInfo_new_ret, {
            Scale = End:FindFirstChildOfClass("SpecialMesh").Scale
        }):Play();

        if v112 then
            local v116 = End:FindFirstChildOfClass("Decal");
            v112.Transparency = v114;
            TweenService:Create(v112, TweenInfo.new(math_max_ret, easing(p97, "Transparency")), {
                Transparency = v115,
                Color3 = v116 and v116.Color3 or v112.Color3
            }):Play();
        end;
    else
        v105.Transparency = v114;
        v113.Transparency = v115;
        v113.Size = End.Size;
        v113.Color = End.Color;
    end;

    if p100 then
        v105.Massless = true;
        local Weld = Instance.new("Weld");
        Weld.Part0 = p98;
        Weld.Part1 = v105;
        Weld.C0 = p98.CFrame:ToObjectSpace(v105.CFrame);
        Weld.Parent = v105;

        if v111 or p97:GetAttribute("Movement") then
            TweenService:Create(Weld, TweenInfo_new_ret, {
                C0 = Weld.C0 * v110
            }):Play();
        end;
    elseif v111 or p97:GetAttribute("Movement") then
        v113.CFrame = v105.CFrame * v110;
    end;

    v105.Parent = p99 or workspace.Thrown;

    if next(v113) then
        TweenService:Create(v105, TweenInfo_new_ret, v113):Play();
    end;

    local v117 = p97:FindFirstChildWhichIsA("ModuleScript", true);

    if v117 and v112 then
        flipbook(v112, v117, math_max_ret);
    end;

    destroyIn(v105, math_max_ret);
end;

local function burst(p118, u119, u120) -- Line: 450
    -- upvalues: destroyIn (copy), meshCopy (copy)
    local u121 = true;

    for _, v in ipairs(p118:IsA("Model") and { p118 } or p118:GetChildren()) do
        task.delay(v:GetAttribute("EmitDelay") or 0, function() -- Line: 453
            -- upvalues: v (copy), destroyIn (ref), u120 (copy), u119 (copy), u121 (ref), meshCopy (ref)
            local v122 = v:GetAttribute("EmitCount") or 1;
            local math_max_ret = math.max(v122, 1);
            local Attribute = v:GetAttribute("Rate");
            local Attribute2 = v:GetAttribute("Duration");
            local v123;

            if Attribute then
                if Attribute2 then
                    v123 = Attribute > 0;
                else
                    v123 = Attribute2;
                end;
            else
                v123 = Attribute;
            end;

            local v124 = v.Start:FindFirstChildOfClass("Highlight");
            local v125;

            if v124 and (v123 or math_max_ret > 1) then
                v125 = Instance.new("Model");
                v124:Clone().Parent = v125;
                v125.Parent = workspace.Thrown;
                local Attribute3 = v:GetAttribute("Lifetime");
                destroyIn(v125, (Attribute2 or 0) + (typeof(Attribute3) == "NumberRange" and Attribute3.Max or (Attribute3 or 0)) + 0.2);
            else
                v125 = nil;
            end;

            local v126 = 0;
            local v127;

            if u120 == true then
                v127 = true;
            elseif u120 == "auto" and (v:GetAttribute("LockToPart") == true and typeof(u119) == "Instance") then
                v127 = u119:IsA("BasePart");
            else
                v127 = false;
            end;

            while u121 and (typeof(u119) ~= "Instance" or u119.Parent) do
                for i = 1, math_max_ret do
                    meshCopy(v, u119, v125, v127);
                    local _ = i;
                end;

                if not v123 then
                    break;
                end;

                v126 = v126 + task.wait(Attribute / 60);

                if Attribute2 <= v126 then
                    break;
                end;
            end;
        end);
    end;

    return function() -- Line: 485
        -- upvalues: u121 (ref)
        u121 = false;
    end;
end;

local function roll(p128) -- Line: 490
    -- upvalues: Random_new_ret (copy)
    if type(p128) == "table" then
        p128 = Random_new_ret:NextNumber(p128[1], p128[2]) or p128;
    end;

    return p128;
end;

local function spiral(p129, u130, u131) -- Line: 494
    -- upvalues: Color3_new_ret (copy), Color3_fromRGB_ret (copy), Random_new_ret (copy), RunService (copy)
    local u132 = typeof(u130) == "CFrame" and u130 or (u130:IsA("Attachment") and u130.WorldCFrame or u130.CFrame);
    local v133 = nil;

    if u131.axis then
        local v134 = u131.axis == "up" and Vector3.new(0, 1, 0) or u132.LookVector;
        local v135 = u131.axis == "up" and u132.LookVector or u132.UpVector;
        local v136 = v135 - v134 * v135:Dot(v134);

        if v136.Magnitude < 0.01 then
            v136 = u132.RightVector:Cross(v134);
        end;

        u132 = CFrame.fromMatrix(u132.Position, v136.Unit:Cross(v134), v134);
        u130 = v133;
    elseif not u131.follow then
        u130 = v133;
    end;

    local workspace_Thrown = workspace.Thrown;

    if u131.glow then
        workspace_Thrown = Instance.new("Model");
        workspace_Thrown.Parent = workspace.Thrown;
        local v137 = workspace_Thrown;
        local Highlight = Instance.new("Highlight");
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.Adornee = v137;
        Highlight.FillColor = Color3_new_ret;
        Highlight.FillTransparency = 0;
        Highlight.OutlineColor = Color3_fromRGB_ret;
        Highlight.OutlineTransparency = 0;
        Highlight.Parent = v137;
        Highlight.Adornee = nil;
    end;

    local u138 = {};
    local v139 = 0;
    local amount = u131.amount;

    if type(amount) == "table" then
        amount = Random_new_ret:NextNumber(amount[1], amount[2]) or amount;
    end;

    local math_round_ret = math.round(amount);

    for i = 1, math_round_ret do
        local v140 = p129:Clone();
        v140.Anchored = true;
        local v141 = i;

        for _, child in ipairs(v140:GetChildren()) do
            if child:IsA("Highlight") and (u131.glow or v141 > 2) then
                child:Destroy();
            end;
        end;

        local v142 = {
            part = v140,
            size = p129.Size,
            angle = (v141 - 1) / math_round_ret * 3.141592653589793 * 2
        };
        local from = u131.from;

        if type(from) == "table" then
            from = Random_new_ret:NextNumber(from[1], from[2]) or from;
        end;

        v142.from = from;
        local to = u131.to;

        if type(to) == "table" then
            to = Random_new_ret:NextNumber(to[1], to[2]) or to;
        end;

        v142.to = to;
        local height = u131.height;

        if type(height) == "table" then
            height = Random_new_ret:NextNumber(height[1], height[2]) or height;
        end;

        v142.height = height;
        local turns = u131.turns;

        if type(turns) == "table" then
            turns = Random_new_ret:NextNumber(turns[1], turns[2]) or turns;
        end;

        v142.turns = turns * 3.141592653589793 * 2;
        local time = u131.time;

        if type(time) == "table" then
            time = Random_new_ret:NextNumber(time[1], time[2]) or time;
        end;

        v142.time = time;
        v139 = math.max(v139, v142.time);
        table.insert(u138, v142);
    end;

    local os_clock_ret = os.clock();

    local function v150() -- Line: 538
        -- upvalues: os_clock_ret (copy), u130 (ref), u132 (ref), u138 (copy), u131 (copy), workspace_Thrown (ref)
        local v143 = os.clock() - os_clock_ret;

        if u130 and u130:IsDescendantOf(workspace) then
            u132 = u130:IsA("Attachment") and u130.WorldCFrame or u130.CFrame;
        end;

        for _, v in ipairs(u138) do
            local math_min_ret = math.min(v143 / v.time, 1);
            local v144 = 1 - (1 - math.min(math_min_ret, 1)) ^ 2;
            local v145 = v.angle + v.turns * v144;
            local v146 = v.from + (v.to - v.from) * v144;
            local v147 = u132.Position + u132.RightVector * math.cos(v145) * v146 + u132.UpVector * v.height * v144 - u132.LookVector * math.sin(v145) * v146;
            local v148 = v.last and v147 - v.last;

            if v148 and v148.Magnitude > 0.001 then
                v.look = CFrame.lookAlong(Vector3.new(0, 0, 0), v148);
            end;

            v.last = v147;
            local part = v.part;
            local v149 = v.look or u132.Rotation;
            local math_rad_ret = math.rad((u131.spin or 35) * v143);
            part.CFrame = v149 * CFrame.Angles(0, math_rad_ret, 0) + v147;
            v.part.Size = v.size * math.max(u131.scale + ((u131.shrink or 1) - u131.scale) * math_min_ret, 0.001);

            if not v.shown then
                v.shown = true;
                v.part.Parent = workspace_Thrown;
            end;
        end;
    end;

    v150();
    local u151 = RunService.PreRender:Connect(v150);
    task.delay(v139 + 0.5, function() -- Line: 563
        -- upvalues: u151 (copy), u138 (copy), u131 (copy), workspace_Thrown (ref)
        u151:Disconnect();

        for _, v in ipairs(u138) do
            v.part:Destroy();
        end;

        if u131.glow then
            workspace_Thrown:Destroy();
        end;
    end);
end;

local function bolt(p152, p153, p154) -- Line: 574
    -- upvalues: Random_new_ret (copy), mapRay (copy), Color3_fromRGB_ret6 (copy), tween (copy), destroyIn (copy)
    local v155 = p154.up and Vector3.new(0, 1, 0) or Random_new_ret:NextUnitVector();
    local math_rad_ret = math.rad(p154.spread);
    local CFrame_lookAlong_ret = CFrame.lookAlong(Vector3.new(0, 0, 0), v155);
    local v156 = Random_new_ret:NextNumber(-math_rad_ret, math_rad_ret);
    local v157 = Random_new_ret:NextNumber(-math_rad_ret, math_rad_ret);
    local LookVector = (CFrame_lookAlong_ret * CFrame.Angles(v156, v157, 0)).LookVector;
    local reach = p154.reach;

    if type(reach) == "table" then
        reach = Random_new_ret:NextNumber(reach[1], reach[2]) or reach;
    end;

    local v158 = mapRay(p153, LookVector * reach);
    local v159 = v158 and v158.Position or p153 + LookVector * reach;
    local v160 = Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(1, 3);
    local life = p154.life;

    if type(life) == "table" then
        life = Random_new_ret:NextNumber(life[1], life[2]) or life;
    end;

    local v161 = p153;

    for i = 1, p154.parts do
        local v162 = i / p154.parts;
        local v163 = p153:Lerp(v159, v162) + v160 * math.sin(v162 * 3.141592653589793);

        if i < p154.parts then
            v163 = v163 + Random_new_ret:NextUnitVector() * 0.7;
        end;

        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret6;
        local v164 = 0.13 * (1.1 - v162 * 0.8);
        Part.Size = Vector3.new(v164, v164, (v163 - v161).Magnitude + 0.05);
        Part.CFrame = CFrame.lookAt((v161 + v163) / 2, v163);
        Part.Parent = p152;
        tween(Part, life + 0.1, "Sine", {
            Size = Vector3.new(0.01, 0.01, Part.Size.Z)
        }, "In");
        destroyIn(Part, life + 0.1);
        v161 = v163;
        local _ = i;
    end;
end;

local function lightning(u165, u166) -- Line: 608
    -- upvalues: Color3_new_ret (copy), Color3_fromRGB_ret (copy), bolt (copy)
    local u167 = true;
    local Model = Instance.new("Model");
    Model.Parent = workspace.Thrown;
    local Highlight = Instance.new("Highlight");
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = Model;
    Highlight.FillColor = Color3_new_ret;
    Highlight.FillTransparency = 0;
    Highlight.OutlineColor = Color3_fromRGB_ret;
    Highlight.OutlineTransparency = 0;
    Highlight.Parent = Model;
    Highlight.Adornee = nil;
    task.spawn(function() -- Line: 613
        -- upvalues: u166 (copy), u167 (ref), u165 (copy), bolt (ref), Model (copy)
        for i = 1, u166.count do
            if not (u167 and u165:IsDescendantOf(workspace)) then
                break;
            end;

            bolt(Model, u165.Position, u166);
            task.wait(u166.gap);
            local _ = i;
        end;

        task.wait(0.5);
        Model:Destroy();
    end);

    return function() -- Line: 624
        -- upvalues: u167 (ref)
        u167 = false;
    end;
end;

local function ring(p168, p169, p170, p171, p172) -- Line: 629
    -- upvalues: u9 (ref), cf (copy), Random_new_ret (copy)
    if not (p168 and u9) then
        return;
    end;

    u9.grounddebris({
        nosound = true,
        silenttiles = true,
        nodebris = true,
        ground = p168.Instance,
        cframe = cf(p168.Position),
        normal = p168.Normal,
        amount = p169,
        sizemult = p171,
        new = { p170 - 0.25, p170 + 0.25 },
        add = {
            sounds = true
        },
        notiles = not p172,
        Seed = Random_new_ret:NextInteger(1, 2000000000)
    });
end;

local function below(p173, p174) -- Line: 649
    -- upvalues: mapRay (copy)
    return mapRay(p173 + Vector3.new(0, 0.1, 0), (Vector3.new(0, -(p174 or 20), 0)));
end;

local function dress(p175, p176) -- Line: 653
    -- upvalues: groundColour (copy)
    p175.Material = p176.Material == Enum.Material.Grass and Enum.Material.Slate or (p176.Instance:IsA("Terrain") and Enum.Material.Slate or p176.Material);
    p175.Color = groundColour(p176).Keypoints[1].Value;
    p175.CollisionGroup = "nocol";
    p175.CanQuery = false;
    p175.CanTouch = false;
end;

local function toss(p177, p178, p179, p180, p181, p182, p183, p184, p185) -- Line: 661
    -- upvalues: LocalPlayer (copy), Random_new_ret (copy), cf (copy), dress (copy), tween (copy), destroyIn (copy)
    if not p177 then
        return;
    end;

    if LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode") then
        p178 = math.ceil(p178 / 2);
    end;

    local math_rad_ret = math.rad(p184 / 2);

    for i = 1, p178 do
        local Part = Instance.new("Part");
        Part.Size = Vector3.new(1, 1, 1) * Random_new_ret:NextNumber(p179, p180);
        local v186 = cf(p177.Position + p177.Normal * (Part.Size.Y / 2 + 0.2));
        local v187 = Random_new_ret:NextNumber(-3, 3);
        local v188 = Random_new_ret:NextNumber(-3, 3);
        local v189 = Random_new_ret:NextNumber(-3, 3);
        Part.CFrame = v186 * CFrame.Angles(v187, v188, v189);
        dress(Part, p177);
        Part.Parent = workspace.Thrown;
        local CFrame_lookAlong_ret = CFrame.lookAlong(Vector3.new(0, 0, 0), p183 or p177.Normal, Vector3.new(1, 0, 0));
        local v190 = Random_new_ret:NextNumber(-math_rad_ret, math_rad_ret);
        local v191 = Random_new_ret:NextNumber(-math_rad_ret, math_rad_ret);
        Part.AssemblyLinearVelocity = (CFrame_lookAlong_ret * CFrame.Angles(v190, v191, 0)).LookVector * Random_new_ret:NextNumber(p181, p182);
        Part.AssemblyAngularVelocity = Random_new_ret:NextUnitVector() * 5;
        task.delay((p185 or 2) + Random_new_ret:NextNumber(-0.5, 0.5), function() -- Line: 677
            -- upvalues: tween (ref), Part (copy), destroyIn (ref)
            tween(Part, 0.6, "Sine", {
                Transparency = 1,
                Size = Part.Size / 2
            });
            destroyIn(Part, 0.6);
        end);
        local _ = i;
    end;
end;

local u192 = nil;

local function halt() -- Line: 685
    -- upvalues: u192 (ref)
    if u192 then
        u192.con:Disconnect();
        u192.body:Destroy();
        u192 = nil;
    end;
end;

local function ragdolled(p193) -- Line: 693
    return not p193.Parent or p193.Parent:FindFirstChild("Ragdoll") ~= nil;
end;

local function glide(p194, p195, p196, p197) -- Line: 697
    -- upvalues: mapRay (copy)
    local v198 = p195 * Vector3.new(1, 0, 1);
    local v199 = p195.Y < 0 and mapRay(p194.Position, Vector3.new(0, -4.5, 0)) and (v198.Magnitude > 0.05 and (v198.Unit or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0)) or p195;

    if v199.Magnitude < 0.05 then
        return v199, p196;
    end;

    local v200 = mapRay(p194.Position, v199 * (p196 * p197 * 1.5 + 3.5));

    if v200 and (v200.Normal.Y > 0.5 and v199.Y < 0) then
        return v198.Magnitude > 0.05 and v198.Unit or Vector3.new(0, 0, 0), p196;
    end;

    if v200 then
        local v201 = math.max(v200.Distance - 2.5, 0) / p197 / 1.5;
        p196 = math.min(p196, v201);
    end;

    return v199, p196;
end;

local function push(p202, u203) -- Line: 714
    -- upvalues: LocalPlayer (copy), u192 (ref), glide (copy), RunService (copy)
    if p202.char ~= LocalPlayer.Character then
        return;
    end;

    if u192 then
        u192.con:Disconnect();
        u192.body:Destroy();
        u192 = nil;
    end;

    local root = p202.root;
    local u204 = u203.last or 0;
    local u205 = 0;
    local u206 = nil;
    local BodyVelocity = Instance.new("BodyVelocity");
    BodyVelocity.Name = "VirusPush";
    BodyVelocity.MaxForce = u203.force;

    local function velocity(p207) -- Line: 725
        -- upvalues: u204 (copy), u203 (copy), u205 (ref), root (copy), glide (ref), u206 (ref)
        local v208 = u205 / u203.over;
        local v209 = u204 + (u203.speed - u204) * (1 - (v208 >= 1 and 1 or 1 - 2 ^ (-10 * v208)));
        local v210 = u203.way(root);

        if u203.fly then
            v210, v209 = glide(root, v210, v209, p207);
        end;

        if not (u206 or u203.stop and u203.stop(root, v210, v209 * p207)) then
            return v210 * v209 + Vector3.new(0, u203.lift or 0, 0);
        end;

        u206 = u206 or u205;

        return Vector3.new(0, 0, 0);
    end;

    BodyVelocity.Velocity = velocity(0.016666666666666666);
    BodyVelocity.Parent = root;
    u192 = {
        body = BodyVelocity,
        free = u203.free,
        con = RunService.PreSimulation:Connect(function(p211) -- Line: 740
            -- upvalues: u205 (ref), u203 (copy), u206 (ref), root (copy), u192 (ref), BodyVelocity (copy), velocity (copy)
            u205 = u205 + p211;

            if u205 < u203.time and (not u206 or u205 - u206 <= 0.35) then
                local v212 = root;

                if v212.Parent and v212.Parent:FindFirstChild("Ragdoll") == nil then
                    root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);

                    if u203.lift and u205 > u203.liftTime then
                        BodyVelocity.MaxForce = Vector3.new(u203.force.X, 0, u203.force.Z);
                    end;

                    BodyVelocity.Velocity = velocity(p211);

                    return;
                end;
            end;

            if u192 then
                u192.con:Disconnect();
                u192.body:Destroy();
                u192 = nil;
            end;

            if u203.after then
                u203.after();
            end;
        end)
    };
end;

local function force(p213, p214) -- Line: 758
    return Vector3.new(p213, p214 and p213 and p213 or 0, p213);
end;

local function ahead(p215) -- Line: 762
    -- upvalues: lookFlat (copy)
    return lookFlat(p215.CFrame);
end;

local function behind(p216) -- Line: 766
    -- upvalues: lookFlat (copy)
    return -lookFlat(p216.CFrame);
end;

local function toCamera() -- Line: 770
    return workspace.CurrentCamera.CFrame.LookVector;
end;

local function fromCamera() -- Line: 774
    return -workspace.CurrentCamera.CFrame.LookVector;
end;

local function sendAim(p217) -- Line: 778
    -- upvalues: LocalPlayer (copy), RunService (copy)
    local Aim = p217.data.Aim;

    if p217.char ~= LocalPlayer.Character or typeof(Aim) ~= "Instance" then
        return;
    end;

    local u218 = 0;
    local u219 = RunService.PreRender:Connect(function() -- Line: 784
        -- upvalues: u218 (ref), Aim (copy)
        if os.clock() - u218 >= 0.022222222222222223 and Aim.Parent then
            u218 = os.clock();
            Aim:FireServer(workspace.CurrentCamera.CFrame.LookVector);
        end;
    end);

    function p217.clean.send() -- Line: 790
        -- upvalues: u219 (copy)
        u219:Disconnect();
    end;
end;

local function enemyAt(p220, p221, p222) -- Line: 795
    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Live };

    for _, v in ipairs(workspace:GetPartBoundsInBox(p221, p222, OverlapParams_new_ret)) do
        local Parent = v.Parent;
        local v223;

        if Parent then
            if Parent == p220.Parent or Parent.Parent ~= workspace.Live then
                v223 = false;
            else
                v223 = Parent:FindFirstChildOfClass("Humanoid");
            end;
        else
            v223 = Parent;
        end;

        if v223 and (v223.Health > 0 and not Parent:FindFirstChildOfClass("ForceField")) then
            return true;
        end;
    end;
end;

local u224 = nil;

local function dropAim() -- Line: 809
    -- upvalues: u224 (ref)
    if not u224 then
        return;
    end;

    local v225 = u224;
    u224 = nil;
    v225.con:Disconnect();
    v225.lock:Destroy();
    v225.align:Destroy();
    v225.point:Destroy();
end;

local function level(p226) -- Line: 821
    -- upvalues: u224 (ref), u192 (ref)
    if u224 and not u224.level then
        u224.level = os.clock();
        u224.from = u224.align.CFrame;

        if p226 then
            u224.free = true;
            local math_clamp_ret = math.clamp(u224.from.LookVector.Y, -1, 1);
            u224.pitch = math.asin(math_clamp_ret);
            u224.lock:Destroy();
            u224.point.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, 1, 0), Vector3.new(0, 0, 1));
            u224.align.AlignType = Enum.AlignType.PrimaryAxisParallel;
            u224.align.PrimaryAxis = u224.from.UpVector;
        end;

        local root = u224.root;
        local AssemblyLinearVelocity = root.AssemblyLinearVelocity;

        if AssemblyLinearVelocity.Y < -35 and not u192 then
            root.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X, -35, AssemblyLinearVelocity.Z);
        end;
    end;
end;

local function cameraTurn(p227, p228) -- Line: 841
    -- upvalues: mapRay (copy), lookFlat (copy)
    local CFrame2 = workspace.CurrentCamera.CFrame;
    local math_clamp_ret = math.clamp(CFrame2.LookVector.Y, -1, 1);
    local math_asin_ret = math.asin(math_clamp_ret);

    if p228.lowest then
        math_asin_ret = math.max(math_asin_ret, p228.lowest);
    end;

    local v229 = not (p228.steep or (math_asin_ret >= -0.3490658503988659 or not mapRay(p227.Position, Vector3.new(0, -5, 0)))) and -0.3490658503988659 or math_asin_ret;

    return CFrame.lookAlong(Vector3.new(0, 0, 0), lookFlat(CFrame2)) * CFrame.Angles(v229, 0, 0);
end;

local function aim(p230, p231, p232) -- Line: 853
    -- upvalues: LocalPlayer (copy), u224 (ref), RunService (copy), lookFlat (copy), mapRay (copy), cameraTurn (copy)
    if p230.char ~= LocalPlayer.Character then
        return;
    end;

    local root = p230.root;

    if u224 and (u224.root ~= root or u224.free) and u224 then
        local v233 = u224;
        u224 = nil;
        v233.con:Disconnect();
        v233.lock:Destroy();
        v233.align:Destroy();
        v233.point:Destroy();
    end;

    local u234 = u224;

    if not u234 then
        u234 = {
            root = root,
            lock = Instance.new("Accessory")
        };
        u234.lock.Name = "NoRotate";
        u234.lock.Parent = p230.char;
        u234.point = Instance.new("Attachment");
        u234.point.Parent = root;
        u234.align = Instance.new("AlignOrientation");
        u234.align.Mode = Enum.OrientationAlignmentMode.OneAttachment;
        u234.align.Attachment0 = u234.point;
        u234.align.RigidityEnabled = true;
        u234.align.CFrame = root.CFrame.Rotation;
        u234.align.Parent = root;
        u224 = u234;
        local u235 = p230.char:FindFirstChildOfClass("Humanoid");
        u234.con = RunService.PreSimulation:Connect(function() -- Line: 877
            -- upvalues: root (copy), u235 (copy), u224 (ref), u234 (ref), lookFlat (ref), mapRay (ref)
            local v236 = root;

            if not v236.Parent or v236.Parent:FindFirstChild("Ragdoll") ~= nil or (not u235 or u235.Health <= 0) then
                if not u224 then
                    return;
                end;

                local v237 = u224;
                u224 = nil;
                v237.con:Disconnect();
                v237.lock:Destroy();
                v237.align:Destroy();
                v237.point:Destroy();

                return;
            end;

            if not u234.level then
                local v238;

                if u234.time > 0 then
                    local v239 = (os.clock() - u234.started) / u234.time;
                    v238 = v239 >= 1 and 1 or 1 - 2 ^ (-10 * v239) or 1;
                else
                    v238 = 1;
                end;

                u234.align.CFrame = u234.from:Lerp(u234.look(root, u234.o), v238);

                if u235:GetState() ~= Enum.HumanoidStateType.Freefall and not mapRay(root.Position, Vector3.new(0, -3.5, 0)) then
                    u235:ChangeState(Enum.HumanoidStateType.Freefall);
                end;

                return;
            end;

            local v240 = (os.clock() - u234.level) / 0.35;
            local CFrame_lookAlong_ret = CFrame.lookAlong(Vector3.new(0, 0, 0), lookFlat(u234.from));

            if v240 < 1 then
                local math_sin_ret = math.sin(v240 * 3.141592653589793 / 2);

                if not u234.free then
                    u234.align.CFrame = u234.from:Lerp(CFrame_lookAlong_ret, math_sin_ret);

                    return;
                end;

                local v241 = root.CFrame.RightVector * Vector3.new(1, 0, 1);
                local v242 = v241.Magnitude > 0.01 and (Vector3.new(0, 1, 0)):Cross(v241.Unit) or CFrame_lookAlong_ret.LookVector;
                u234.align.PrimaryAxis = (CFrame.lookAlong(Vector3.new(0, 0, 0), v242) * CFrame.Angles(u234.pitch * (1 - math_sin_ret), 0, 0)).UpVector;

                return;
            end;

            if u234.free then
                local v243 = root;
                v243.AssemblyAngularVelocity = v243.AssemblyAngularVelocity * Vector3.new(0, 1, 0);
            else
                root.CFrame = CFrame_lookAlong_ret + root.Position;
                root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
            end;

            if not u224 then
                return;
            end;

            local v244 = u224;
            u224 = nil;
            v244.con:Disconnect();
            v244.lock:Destroy();
            v244.align:Destroy();
            v244.point:Destroy();
        end);
    end;

    u234.o = p232 or {};
    u234.look = u234.o.look or cameraTurn;
    u234.level = nil;
    u234.from = u234.align.CFrame;
    u234.time = p231;
    u234.started = os.clock();
end;

local function hover(u245, u246, u247) -- Line: 920
    -- upvalues: LocalPlayer (copy), u192 (ref), RunService (copy)
    if u245.char ~= LocalPlayer.Character then
        return;
    end;

    if u192 then
        u192.con:Disconnect();
        u192.body:Destroy();
        u192 = nil;
    end;

    local root = u245.root;
    local Position = root.Position;
    local u248 = 0;
    local u252 = RunService.PreSimulation:Connect(function(p249) -- Line: 928
        -- upvalues: u248 (ref), root (copy), u245 (copy), Position (copy), u246 (copy), u247 (copy)
        u248 = u248 + p249;
        local v250 = root;

        if not v250.Parent or v250.Parent:FindFirstChild("Ragdoll") ~= nil then
            u245.clean.hover();

            return;
        end;

        local v251 = u248 / u247;
        root.CFrame = root.CFrame.Rotation + Position:Lerp(u246, v251 >= 1 and 1 or 1 - 2 ^ (-10 * v251));
        root.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
        root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    end);

    function u245.clean.hover() -- Line: 938
        -- upvalues: u252 (copy)
        u252:Disconnect();
    end;
end;

local function wipe(p253, p254) -- Line: 943
    local v255 = p253.clean[p254];
    p253.clean[p254] = nil;

    if v255 then
        v255();
    end;
end;

local function wiper(u256) -- Line: 951
    return function(p257) -- Line: 952
        -- upvalues: u256 (copy)
        local v258 = u256;
        local v259 = p257.clean[v258];
        p257.clean[v258] = nil;

        if v259 then
            v259();
        end;
    end;
end;

local function rumble(p260, u261) -- Line: 957
    -- upvalues: LocalPlayer (copy)
    if p260.char ~= LocalPlayer.Character then
        return;
    end;

    local u262 = true;

    function p260.clean.rumble() -- Line: 962
        -- upvalues: u262 (ref)
        u262 = false;
    end;

    task.spawn(function() -- Line: 965
        -- upvalues: u262 (ref), u261 (copy)
        local os_clock_ret = os.clock();

        while u262 and os.clock() - os_clock_ret < u261 do
            shared.addshake(0.3);
            task.wait(0.08);
        end;
    end);
end;

local function explosion(p263, p264, p265, p266, p267) -- Line: 974
    -- upvalues: emit (copy), groundColour (copy), burst (copy), light (copy), Color3_fromRGB_ret4 (copy), destroyIn (copy)
    local v268 = p263:Clone();
    v268:PivotTo(p265);

    if p267 then
        v268.Main.Crack.WorldPosition = p267.Position + p267.Normal * 0.1;
    end;

    v268.Parent = workspace.Thrown;

    if p267 then
        p267 = groundColour(p267);
    end;

    emit(v268, p267);
    burst(p264, p266);
    light(v268.Main, Color3_fromRGB_ret4, 1.2, 18, 4, 6);
    destroyIn(v268, 4);
end;

local function blackened(p269) -- Line: 987
    -- upvalues: Color3_new_ret (copy), tween (copy), destroyIn (copy)
    for _, v in ipairs(p269 or {}) do
        if typeof(v) == "Instance" and v.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.Adornee = v;
            Highlight.FillColor = Color3_new_ret;
            Highlight.FillTransparency = 0;
            Highlight.OutlineColor = Color3_new_ret;
            Highlight.OutlineTransparency = 0;
            Highlight.Parent = v;
            local u270 = 0.3;
            local u271 = "In";
            local u272 = 0.5;
            task.delay(0, function() -- Line: 333
                -- upvalues: tween (ref), Highlight (copy), u270 (copy), u271 (copy), u272 (copy), destroyIn (ref)
                tween(Highlight, u270, "Sine", {
                    FillTransparency = 1
                }, u271);
                tween(Highlight, u272, "Sine", {
                    OutlineTransparency = 1
                }, u271);
                destroyIn(Highlight, u272 + 0.05);
            end);
        end;
    end;
end;

local function caught(p273) -- Line: 995
    -- upvalues: LocalPlayer (copy)
    return table.find(p273 or {}, LocalPlayer.Character) ~= nil;
end;

local SearingShot = Kit.Searing.SearingShot;
local SearingShotUseTwice = Kit.Searing.SearingShotUseTwice;
local SearingShotAir = Kit.Searing.SearingShotAir;
local u274 = { "Right Leg", "Left Leg", "Right Arm", "Left Arm" };

local function charge(p275, p276, p277) -- Line: 1003
    -- upvalues: emit (copy), inside (copy), SearingShot (copy), destroyIn (copy), beamKeys (copy)
    emit(inside(SearingShot.Spin["#Glint"], p275.char:FindFirstChild("Right Arm"), 3));
    local torso = p275.torso;
    local v278;

    if torso then
        v278 = p276:Clone();
        v278.Parent = torso;
        destroyIn(v278, 3);
    else
        v278 = nil;
    end;

    emit(v278);
    beamKeys(v278, {
        {
            0,
            0,
            4 * p277,
            3
        },
        {
            0.35,
            0,
            3 * p277,
            3
        },
        {
            0.55,
            1,
            0.5 * p277,
            2
        }
    });
end;

u6["Searing Shot"] = {
    last = 55,
    rows = {
        { 0, function(p279) -- Line: 1012
                -- upvalues: sound (copy)
                p279.sounds.SearingCast = sound("SearingCast", p279.root);
            end },
        { 11, function(p280) -- Line: 1015
                -- upvalues: upright (copy), SearingShot (copy), colourUnder (copy), place (copy), emit (copy), charge (copy), push (copy), behind (copy), shake (copy)
                local v281 = upright(p280.root.CFrame);
                local WindUp = SearingShot.Spin.WindUp;
                local v282 = colourUnder(v281.Position);
                emit(place(WindUp, v281, 4), v282);
                charge(p280, SearingShot.Spin["#Spin"], 1);
                push(p280, {
                    speed = 100,
                    over = 1.2,
                    time = 1.2,
                    fly = true,
                    way = behind,
                    force = Vector3.new(50000, 0, 50000)
                });
                shake(p280, 2.0661157024793386, p280.root.Position, 0);
            end },
        { 34, function(p283) -- Line: 1022
                -- upvalues: push (copy), behind (copy), shake (copy), contrast (copy)
                push(p283, {
                    speed = 185,
                    over = 0.45,
                    time = 0.42,
                    fly = true,
                    free = true,
                    way = behind,
                    force = Vector3.new(75000, 0, 75000)
                });
                shake(p283, 3.1427915518824605, p283.root.Position, 0);
                contrast({
                    char = p283.char
                }, 0.05, 0.3, 0.3, nil);
            end }
    }
};
u6["Searing Rush"] = {
    last = 60,
    rows = {
        { 0, function(p284) -- Line: 1038
                -- upvalues: sound (copy), upright (copy), SearingShotUseTwice (copy), colourUnder (copy), place (copy), emit (copy), burst (copy), light (copy), Color3_fromRGB_ret5 (copy), hurtFlash (copy), spiral (copy), cf (copy), inside (copy), aim (copy), LocalPlayer (copy), mapRay (copy), hover (copy), shake (copy)
                p284.sounds.SearingRush = sound("SearingRush", p284.root);
                local v285 = upright(p284.root.CFrame);
                local Startup = SearingShotUseTwice.Startup.Startup;
                local v286 = colourUnder(v285.Position);
                emit(place(Startup, v285, 3), v286);
                burst(SearingShotUseTwice.Startup.Mesh, v285);
                light(p284.torso, Color3_fromRGB_ret5, 0.5, 8, 5, 2);
                hurtFlash(p284.char);
                spiral(SearingShotUseTwice.Startup.Trail, v285 * cf(0, -3, 0), {
                    axis = "up",
                    scale = 0.1,
                    shrink = 0,
                    amount = { 1, 2 },
                    from = { 1, 2 },
                    to = { 2, 5 },
                    height = { 1, 8 },
                    turns = { -1.4, -0.8 },
                    time = { 0.25, 0.55 }
                });
                local v287 = p284.char:FindFirstChild("#VIRABLADES");

                for _, v in ipairs(v287 and v287:GetChildren() or {}) do
                    emit(inside(SearingShotUseTwice.Startup["#Glint"], v:FindFirstChild("Blade1"), 3));
                end;

                aim(p284, 0.35);

                if p284.char == LocalPlayer.Character and not mapRay(p284.root.Position, Vector3.new(0, -5, 0)) then
                    hover(p284, p284.root.Position, 1);
                end;

                shake(p284, 1.322314049586777, p284.root.Position, 0);
            end },
        { 26, function(p288) -- Line: 1056
                -- upvalues: LocalPlayer (copy), glide (copy), lookFlat (copy), SearingShotUseTwice (copy), upright (copy), emit (copy), ground (copy), destroyIn (copy), weldTo (copy), Kit (copy), switch (copy), fadeTrails (copy), burst (copy), cf (copy), spiral (copy), light (copy), Color3_fromRGB_ret5 (copy), hurtFlash (copy), aim (copy), push (copy), toCamera (copy), level (copy), enemyAt (copy), screen (copy), shake (copy)
                local hover2 = p288.clean.hover;
                p288.clean.hover = nil;

                if hover2 then
                    hover2();
                end;

                local root = p288.root;
                local v289 = p288.char == LocalPlayer.Character and glide(root, workspace.CurrentCamera.CFrame.LookVector, 0, 0.016666666666666666) or root.CFrame.LookVector;

                if v289.Magnitude < 0.05 then
                    v289 = lookFlat(root.CFrame);
                end;

                local CFrame_lookAlong_ret = CFrame.lookAlong(root.Position, v289);
                local v290 = SearingShotUseTwice.Dash.FlyingEmit:Clone();
                v290:PivotTo(CFrame_lookAlong_ret);
                v290.G.CFrame = upright(CFrame_lookAlong_ret);
                v290.Parent = workspace.Thrown;
                emit(v290, ground(CFrame_lookAlong_ret));
                destroyIn(v290, 3.5);
                local u291 = weldTo(SearingShotUseTwice.Dash.MidAirAura, root, CFrame.identity);
                emit(u291);
                destroyIn(u291, 3);
                local u292 = {};

                for _, v in ipairs({ "Right", "Left" }) do
                    local v293 = p288.char:FindFirstChild(v .. " Leg");
                    local v294;

                    if v293 then
                        local v295 = Kit.Searing["StrongThruster" .. string.sub(v, 1, 1)];

                        if v293 then
                            v294 = v295:Clone();
                            v294.Parent = v293;
                            destroyIn(v294, 3);
                        else
                            v294 = nil;
                        end;
                    else
                        v294 = v293;
                    end;

                    table.insert(u292, v294);
                end;

                for _, v in ipairs(u292) do
                    switch(v, true, "ParticleEmitter");
                end;

                function p288.clean.jets() -- Line: 1081
                    -- upvalues: u292 (copy), switch (ref)
                    for _, v in ipairs(u292) do
                        switch(v, false, "ParticleEmitter");
                    end;
                end;

                function p288.clean.aura() -- Line: 1086
                    -- upvalues: fadeTrails (ref), u291 (copy)
                    fadeTrails(u291);
                end;

                burst(SearingShotUseTwice.Dash.Mesh, CFrame_lookAlong_ret);
                local v296 = CFrame_lookAlong_ret * cf(0, -3, 0);
                spiral(SearingShotUseTwice.Dash.Trail, v296, {
                    axis = "forward",
                    scale = 0.1,
                    shrink = 0,
                    amount = { 1, 2 },
                    from = { 1, 2 },
                    to = { 2, 5 },
                    height = { 1, 8 },
                    turns = { -1.4, -0.8 },
                    time = { 0.25, 0.55 }
                });
                spiral(SearingShotUseTwice.Dash.GlitchCubeTrail, v296, {
                    axis = "forward",
                    scale = 2,
                    shrink = 0,
                    glow = true,
                    amount = { 1, 2 },
                    from = { 1, 2 },
                    to = { 2, 8 },
                    height = { 10, 17 },
                    turns = { -1.4, -0.8 },
                    time = { 0.5, 1 }
                });
                light(p288.torso, Color3_fromRGB_ret5, 0.5, 8, 5, 2);
                hurtFlash(p288.char);

                if p288.char == LocalPlayer.Character then
                    aim(p288, 0);
                    push(p288, {
                        speed = 375,
                        over = 2,
                        time = 0.6133,
                        fly = true,
                        way = toCamera,
                        force = Vector3.new(95000, 95000, 95000),
                        after = level,

                        stop = function(p297, p298, p299) -- Line: 1097, Name: stop
                            -- upvalues: enemyAt (ref), cf (ref)
                            local Vector3_new_ret = Vector3.new(7, 7, 9 + p299);
                            local v300;

                            if p298.Magnitude > 0.05 then
                                v300 = enemyAt(p297, CFrame.lookAlong(p297.Position, p298) * cf(0, 0, -Vector3_new_ret.Z / 2), Vector3_new_ret);
                            else
                                v300 = false;
                            end;

                            return v300;
                        end
                    });
                    screen(Kit.Searing.Screen.HardShockwave2);
                end;

                shake(p288, 2.9752066115702474, p288.root.Position, 0);
            end },
        { 49, function(p301) -- Line: 1031, Name: auraOff
                local aura = p301.clean.aura;
                p301.clean.aura = nil;

                if aura then
                    aura();
                end;

                local jets = p301.clean.jets;
                p301.clean.jets = nil;

                if jets then
                    jets();
                end;
            end }
    }
};
u6["Searing Stab"] = {
    last = 40,
    rows = {
        { 0, function(p302) -- Line: 1112
                -- upvalues: quiet (copy), sound (copy), cf (copy), SearingShotUseTwice (copy), place (copy), emit (copy), RunService (copy), LocalPlayer (copy), burst (copy), wipe (copy), spiral (copy), hurtFlash (copy), light (copy), Color3_fromRGB_ret5 (copy), aim (copy), push (copy), toCamera (copy), screen (copy), Kit (copy), flash (copy), Color3_fromRGB_ret3 (copy), shake (copy)
                quiet(p302, "SearingRush", 0.15);
                p302.sounds.SearingStab = sound("SearingStab", p302.root);
                local root = p302.root;
                local Target = p302.data.Target;
                local u303 = cf(0, 0.383542061, -1.67591858) * CFrame.Angles(-0.2855358656262723, 0, 0);
                local u304 = place(SearingShotUseTwice.Stab.Stab, root.CFrame * u303, 3.5);
                emit(u304, nil);
                local u305 = RunService.PreRender:Connect(function() -- Line: 1118
                    -- upvalues: u304 (copy), root (copy), u303 (copy)
                    u304.CFrame = root.CFrame * u303;
                end);
                task.delay(p302.char == LocalPlayer.Character and 0.45 or 0.2, function() -- Line: 1121
                    -- upvalues: u305 (copy)
                    u305:Disconnect();
                end);
                burst(SearingShotUseTwice.Stab.Mesh, root, true);
                task.delay(0.15, wipe, p302, "jets");
                task.delay(0.3, wipe, p302, "aura");
                local v306 = root.CFrame * cf(0, 0, -10);
                spiral(SearingShotUseTwice.Startup.Trail, v306, {
                    axis = "forward",
                    scale = 0.1,
                    amount = { 1, 2 },
                    from = { 1, 2 },
                    to = { 2, 6 },
                    height = { 9, 18 },
                    turns = { -1.4, -0.8 },
                    time = { 0.3, 0.65 }
                });
                spiral(SearingShotUseTwice.Dash.GlitchCubeTrail, v306, {
                    axis = "forward",
                    scale = 1.5,
                    shrink = 0,
                    glow = true,
                    amount = { 1, 2 },
                    from = { 1, 2 },
                    to = { 4, 10 },
                    height = { 9, 18 },
                    turns = { -1.4, -0.8 },
                    time = { 0.4, 1.5 }
                });

                if Target and Target:FindFirstChild("Torso") then
                    hurtFlash(Target);
                    light(Target.Torso, Color3_fromRGB_ret5, 0.5, 8, 5, 2);
                end;

                if p302.char == LocalPlayer.Character then
                    aim(p302, 0);
                    push(p302, {
                        speed = 270,
                        over = 1,
                        time = 2,
                        fly = true,
                        way = toCamera,
                        force = Vector3.new(95000, 95000, 95000)
                    });
                    screen(Kit.Searing.Screen.HardShockwave1);
                elseif Target == LocalPlayer.Character then
                    screen(SearingShotUseTwice.Stab.ScreenVictim);
                end;

                for _, v in ipairs({ p302.char, Target }) do
                    flash(v, 0.05, 0.2, 0.2, Color3_fromRGB_ret3);
                end;

                shake(p302, 3.6730945821854917, p302.root.Position, 0);

                if Target == LocalPlayer.Character and shared.addshake then
                    shared.addshake(3.6730945821854917);
                end;
            end },
        { 25, function(p307) -- Line: 1147
                -- upvalues: SearingShotUseTwice (copy), place (copy), emit (copy), burst (copy), Color3_new_ret (copy), tween (copy), destroyIn (copy), seq (copy), Color3_new_ret2 (copy), push (copy), fromCamera (copy), LocalPlayer (copy), screen (copy), shake (copy)
                local Target = p307.data.Target;
                local CFrame2 = p307.root.CFrame;
                emit(place(SearingShotUseTwice.KickEnd.Kick, CFrame2, 3.5), nil);
                burst(SearingShotUseTwice.KickEnd.Mesh, CFrame2);

                if Target and Target.Parent then
                    local Highlight = Instance.new("Highlight");
                    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                    Highlight.Adornee = Target;
                    Highlight.FillColor = Color3_new_ret;
                    Highlight.FillTransparency = 0;
                    Highlight.OutlineColor = Color3_new_ret;
                    Highlight.OutlineTransparency = 0;
                    Highlight.Parent = Target;
                    local u308 = 0.325;
                    local u309 = nil;
                    local u310 = 0.65;
                    task.delay(0.2, function() -- Line: 333
                        -- upvalues: tween (ref), Highlight (copy), u308 (copy), u309 (copy), u310 (copy), destroyIn (ref)
                        tween(Highlight, u308, "Sine", {
                            FillTransparency = 1
                        }, u309);
                        tween(Highlight, u310, "Sine", {
                            OutlineTransparency = 1
                        }, u309);
                        destroyIn(Highlight, u310 + 0.05);
                    end);
                end;

                seq(p307.char, {
                    {
                        0,
                        Color3_new_ret2,
                        0.2,
                        Color3_new_ret,
                        0.5
                    },
                    {
                        0.3,
                        Color3_new_ret2,
                        1,
                        Color3_new_ret,
                        1
                    }
                });
                push(p307, {
                    speed = 225,
                    over = 0.85,
                    time = 0.2,
                    fly = true,
                    way = fromCamera,
                    force = Vector3.new(95000, 95000, 95000)
                });

                if p307.char == LocalPlayer.Character or Target == LocalPlayer.Character then
                    screen(SearingShotUseTwice.KickEnd.Screen);
                end;

                shake(p307, 5.289256198347108, p307.root.Position, 0);

                if Target == LocalPlayer.Character and shared.addshake then
                    shared.addshake(5.289256198347108);
                end;
            end }
    }
};
local v311 = {
    last = 48,
    freeTurn = true
};
local v312 = {};
local v313 = {};
local u314 = "air";
v313[1], v313[2] = 44, function(p315) -- Line: 952
    -- upvalues: u314 (copy)
    local v316 = u314;
    local v317 = p315.clean[v316];
    p315.clean[v316] = nil;

    if v317 then
        v317();
    end;
end;
v312[1], v312[2], v312[3] = { 0, function(p318) -- Line: 1169
        -- upvalues: sound (copy), aim (copy)
        p318.sounds.SearingAir = sound("SearingAir", p318.root);
        aim(p318, 0.2);
    end }, { 6, function(p319) -- Line: 1173
        -- upvalues: cameraTurn (copy), LocalPlayer (copy), u274 (copy), SearingShotAir (copy), destroyIn (copy), emit (copy), colourUnder (copy), place (copy), burst (copy), light (copy), darkFlash (copy), switch (copy), aim (copy), push (copy), level (copy), shake (copy)
        local root = p319.root;

        local function climb() -- Line: 1175
            -- upvalues: cameraTurn (ref), root (copy)
            return cameraTurn(root, {}).LookVector;
        end;

        local CFrame_lookAlong_ret = CFrame.lookAlong(root.Position, p319.char == LocalPlayer.Character and cameraTurn(root, {}).LookVector or root.CFrame.LookVector);
        local u320 = {};

        for _, v in ipairs(u274) do
            local v321 = p319.char:FindFirstChild(v);
            local v322;

            if v321 then
                local StrongThruster = SearingShotAir.StrongThruster;

                if v321 then
                    v322 = StrongThruster:Clone();
                    v322.Parent = v321;
                    destroyIn(v322, 2);
                else
                    v322 = nil;
                end;
            else
                v322 = v321;
            end;

            if v322 then
                emit(v322);
                table.insert(u320, v322);
            end;
        end;

        local Up = SearingShotAir.Up;
        local v323 = colourUnder(CFrame_lookAlong_ret.Position);
        local v324 = place(Up, CFrame_lookAlong_ret, 3.3);
        emit(v324, v323);
        local u325 = burst(SearingShotAir.Mesh.Fly, root);
        burst(SearingShotAir.Mesh.Up, CFrame_lookAlong_ret);
        light(v324.Main, Color3.fromRGB(255, 30, 30), 0.5, 11, 3, 6);
        darkFlash(p319.char);

        function p319.clean.air() -- Line: 1193
            -- upvalues: u325 (copy), u320 (copy), switch (ref)
            u325();

            for _, v in ipairs(u320) do
                switch(v, false, "ParticleEmitter");
            end;
        end;

        aim(p319, 0.2);
        push(p319, {
            speed = 220,
            last = 30,
            over = 2.5,
            time = 0.8,
            fly = true,
            way = climb,
            force = Vector3.new(95000, 95000, 95000),

            after = function() -- Line: 1200, Name: after
                -- upvalues: level (ref)
                level(true);
            end
        });
        shake(p319, 3.4917355371900833, p319.root.Position, 0);
    end }, v313;
v311.rows = v312;
u6["Searing Air"] = v311;
u6["Searing Air Shot"] = {
    last = 40,
    rows = {
        { 0, function(p326) -- Line: 1213
                -- upvalues: sound (copy), charge (copy), SearingShotAir (copy), aim (copy), push (copy), fromCamera (copy), shake (copy)
                p326.sounds.SearingAirCharge = sound("SearingAirCharge", p326.root);
                charge(p326, SearingShotAir["#Spin"], -1);
                aim(p326, 0.35, {
                    steep = true
                });
                push(p326, {
                    speed = 135,
                    over = 0.75,
                    time = 1,
                    fly = true,
                    way = fromCamera,
                    force = Vector3.new(150000, 150000, 150000)
                });
                shake(p326, 2.0661157024793386, p326.root.Position, 0);
            end },
        { 17, function(p327) -- Line: 1220
                -- upvalues: push (copy), fromCamera (copy), level (copy), contrast (copy), shake (copy)
                push(p327, {
                    speed = 110,
                    over = 1,
                    time = 0.3,
                    fly = true,
                    free = true,
                    way = fromCamera,
                    force = Vector3.new(150000, 150000, 150000),
                    after = level
                });
                contrast({
                    char = p327.char
                }, 0.05, 0.3, 0.3, nil);
                shake(p327, 3.859044995408632, p327.root.Position, 35);
            end }
    }
};

function u7.Shot(u328) -- Line: 1229
    -- upvalues: SearingShotAir (copy), SearingShot (copy), emit (copy), light (copy), Color3_fromRGB_ret4 (copy), sound (copy), burst (copy), RunService (copy), u8 (copy), colourUnder (copy), place (copy), tween (copy), cf (copy), beamKeys (copy)
    local v329 = u328.Kind == "Air" and SearingShotAir or SearingShot.Shoot;
    local From = u328.From;
    local To = u328.To;
    local CFrame_lookAlong_ret = CFrame.lookAlong(Vector3.new(0, 0, 0), (To - From).Magnitude > 0.1 and (To - From or Vector3.new(0, 0, 1)) or Vector3.new(0, 0, 1));
    local v330 = CFrame_lookAlong_ret + From;
    local u331 = v329.Projectile:Clone();
    u331.CFrame = v330;
    u331.Parent = workspace.Thrown;
    emit(u331);
    light(u331, Color3_fromRGB_ret4, 1, 11, 5);
    local u332 = {
        ball = u331,
        sound = sound(u328.Kind == "Air" and "SearingAirShoot" or "SearingShoot", u331),
        stop = burst(v329.Mesh.Projectile, u331)
    };
    local os_clock_ret = os.clock();
    u332.con = RunService.PreRender:Connect(function() -- Line: 1241
        -- upvalues: os_clock_ret (copy), u328 (copy), u331 (copy), CFrame_lookAlong_ret (copy), From (copy), To (copy), u332 (copy), u8 (ref)
        local v333 = (os.clock() - os_clock_ret) / u328.Time;
        u331.CFrame = CFrame_lookAlong_ret + From:Lerp(To, (math.min(v333, 1)));

        if os.clock() - os_clock_ret > u328.Time + 2 then
            u332.con:Disconnect();
            u331:Destroy();
            u8[u328.Id] = nil;
        end;
    end);
    u8[u328.Id] = u332;
    local Shot = v329.Shot;
    local v334 = colourUnder(v330.Position);
    local v335 = place(Shot, v330, 4);
    emit(v335, v334);
    burst(v329.Mesh.Shot, v335.Main);

    if u328.Kind ~= "Air" then
        v335.BeamsGround:Destroy();

        return;
    end;

    local WindBeam = v335.WindBeam;
    tween(WindBeam, 0.76, "Quad", {
        CFrame = WindBeam.CFrame * cf(0, -11, 0) * CFrame.Angles(0, 2.618, 0)
    });
    beamKeys(WindBeam, { { 0, 0.32, 4 }, { 0.35, 0.4, 3 }, { 0.8, 1, 0.8 } });
    light(v335.Main, Color3_fromRGB_ret4, 0.43, 11, 3, 4);
end;

function u7.Burst(p336) -- Line: 1263
    -- upvalues: u8 (copy), fadeTrails (copy), lookFlat (copy), mapRay (copy), explosion (copy), SearingShot (copy), sound (copy), blackened (copy), ring (copy), toss (copy), shake (copy), LocalPlayer (copy)
    local v337 = u8[p336.Id];
    u8[p336.Id] = nil;

    if v337 then
        v337.con:Disconnect();
        v337.stop();
        v337.sound:Destroy();
        v337.ball.CFrame = v337.ball.CFrame.Rotation + p336.Position;
        fadeTrails(v337.ball, 3);
    end;

    local Position = p336.Position;
    local Normal = p336.Normal;
    local CFrame_lookAlong_ret = CFrame.lookAlong(Position, lookFlat(CFrame.lookAlong(Vector3.new(0, 0, 0), p336.Way)));
    local v338;

    if p336.Kind == "Air" then
        v338 = mapRay(Position + Normal * 0.5, -Normal * 8);

        if v338 then
            local Normal2 = v338.Normal;
            CFrame_lookAlong_ret = CFrame.lookAlong(v338.Position + Normal2 * 3, Normal2, math.abs(Normal2.Y) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)) * CFrame.Angles(-1.5707963267948966, 0, 0);
        end;
    else
        v338 = mapRay(Position, Vector3.new(0, -7.5, 0));
    end;

    explosion(SearingShot.Shoot.Explosion, SearingShot.Shoot.Mesh.Explosion, CFrame_lookAlong_ret, p336.Kind == "Air" and CFrame_lookAlong_ret and CFrame_lookAlong_ret or CFrame.lookAlong(Position, p336.Way), v338);
    sound("SearingExplosion", CFrame_lookAlong_ret);
    blackened(p336.Hits);
    ring(v338, 8, 6.5, 1, true);
    ring(v338, 5, 3, 0.7);
    toss(v338, 4, 0.8, 2.2, 45, 70, nil, 70);
    local v339 = {};
    local v340;

    if p336.Char == LocalPlayer.Character or table.find(p336.Hits or {}, LocalPlayer.Character) ~= nil then
        v340 = LocalPlayer.Character or nil;
    else
        v340 = nil;
    end;

    v339.char = v340;
    shake(v339, 4.6, Position, 35);
end;

local BlazingDownfall = Kit.Blazing.BlazingDownfall;
local BlazingDownfallUseTwice = Kit.Blazing.BlazingDownfallUseTwice;
local GlitchCubeTrail = BlazingDownfall.ThrowAnticipation.GlitchCubeTrail;
u6["Blazing Downfall"] = {
    last = 73,
    rows = {
        { 0, function(p341) -- Line: 1301
                -- upvalues: sound (copy), BlazingDownfall (copy), destroyIn (copy), shake (copy)
                p341.sounds.BlazingCast = sound("BlazingCast", p341.root);
                local Init = BlazingDownfall.Init;
                local v342 = p341.char:FindFirstChild("Left Arm");
                local v343;

                if v342 then
                    v343 = Init:Clone();
                    v343.Parent = v342;
                    destroyIn(v343, 0.7);
                else
                    v343 = nil;
                end;

                for _, v in ipairs(v343 and v343:GetChildren() or {}) do
                    if v:IsA("ParticleEmitter") then
                        v:Emit(1);
                    end;
                end;

                shake(p341, 0.22956841138659323, p341.root.Position, 15);
            end },
        { 21, function(p344) -- Line: 1311
                -- upvalues: upright (copy), BlazingDownfall (copy), colourUnder (copy), place (copy), emit (copy), burst (copy), light (copy), mapRay (copy), ring (copy), toss (copy), shake (copy)
                local v345 = upright(p344.root.CFrame);
                local Swipe = BlazingDownfall.Swipe;
                local v346 = colourUnder(v345.Position);
                emit(place(Swipe, v345, 4), v346);
                burst(BlazingDownfall.Meshes.Swipe, v345);
                light(p344.root, Color3.fromRGB(255, 64, 0), 0.8, 10, 2, 2);
                local v347 = mapRay(v345.Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0));
                ring(v347, 5, 3, 0.45);
                toss(v347, 5, 0.4, 0.8, 25, 55, (v345 * CFrame.Angles(0.7853981633974483, 0, 0)).LookVector, 50);
                shake(p344, 4.857667584940312, p344.root.Position, 20);
            end },
        { 50, function(p348) -- Line: 1321
                -- upvalues: upright (copy), BlazingDownfall (copy), colourUnder (copy), place (copy), emit (copy), burst (copy), light (copy), contrast (copy), shake (copy)
                local v349 = upright(p348.root.CFrame);
                local FlameBreath = BlazingDownfall.Flamebreath.FlameBreath;
                local v350 = colourUnder(v349.Position);
                local v351 = place(FlameBreath, v349, 4.3);
                emit(v351, v350);
                burst(BlazingDownfall.Flamebreath.Mesh, v351);
                light(v351, Color3.fromRGB(255, 70, 37), 0.65, 9, 4, 5);
                contrast({
                    char = p348.char
                }, 0.05, 0.3, 0.3, nil);
                shake(p348, 1.7998163452708908, p348.root.Position, 20);
            end }
    }
};
u6["Blazing Grab"] = {
    last = 71,
    rows = {
        { 0, function(p352) -- Line: 1335
                -- upvalues: quiet (copy), sound (copy), contrast (copy)
                quiet(p352, "BlazingCast", 0.25);
                p352.sounds.BlazingGrab = sound("BlazingGrab", p352.root);
                contrast({
                    char = p352.char
                }, 0.05, 0.3, 0.3, nil);
                contrast({
                    char = p352.data.Target
                }, 0.05, 0.3, 0.3, nil);
            end },
        { 14, function(p353) -- Line: 1341
                -- upvalues: upright (copy), LocalPlayer (copy), mapRay (copy), aim (copy), hover (copy), BlazingDownfall (copy), colourUnder (copy), place (copy), emit (copy), burst (copy), Kit (copy), destroyIn (copy), switch (copy), light (copy), seq (copy), Color3_new_ret2 (copy), ring (copy), toss (copy), shake (copy)
                local v354 = upright(p353.root.CFrame);

                if p353.char == LocalPlayer.Character then
                    local v355 = mapRay(p353.root.Position, Vector3.new(0, 29, 0));
                    local v356 = v355 and math.max(v355.Distance - 5, 0) or 24;
                    aim(p353, 0.35, {
                        steep = true
                    });
                    hover(p353, p353.root.Position + Vector3.new(0, v356, 0), 1.5);
                end;

                local Up = BlazingDownfall.Up;
                local v357 = colourUnder(v354.Position);
                emit(place(Up, v354, 3.1), v357);
                burst(BlazingDownfall.Meshes.Up, v354);
                burst(BlazingDownfall.Meshes.FlyUp, v354);
                local u358 = {};

                for _, v in ipairs({ "Right Leg", "Left Leg" }) do
                    local v359 = p353.char:FindFirstChild(v);
                    local v360;

                    if v359 then
                        local StrongThrusterR = Kit.Blazing.StrongThrusterR;

                        if v359 then
                            v360 = StrongThrusterR:Clone();
                            v360.Parent = v359;
                            destroyIn(v360, 2.4);
                        else
                            v360 = nil;
                        end;
                    else
                        v360 = v359;
                    end;

                    table.insert(u358, v360);
                end;

                for _, v in ipairs(u358) do
                    switch(v, true, "ParticleEmitter");
                end;

                function p353.clean.jets() -- Line: 1360
                    -- upvalues: u358 (copy), switch (ref)
                    for _, v in ipairs(u358) do
                        switch(v, false, "ParticleEmitter");
                    end;
                end;

                light(p353.torso, Color3.fromRGB(255, 81, 37), 0.6, 10, 2, 22);
                seq(p353.char, {
                    {
                        0,
                        Color3_new_ret2,
                        0,
                        Color3_new_ret2,
                        0
                    },
                    {
                        0.5,
                        Color3_new_ret2,
                        1,
                        Color3_new_ret2,
                        1
                    }
                });
                local v361 = mapRay(v354.Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0));
                ring(v361, 6, 4, 0.9, true);
                toss(v361, 7, 0.7, 2, 45, 70, nil, 90);
                shake(p353, 3.6730945821854917, p353.root.Position, 0);
            end },
        { 26, function(p362) -- Line: 1372
                -- upvalues: BlazingDownfall (copy), destroyIn (copy), emit (copy), switch (copy), burst (copy), light (copy), Color3_fromRGB_ret5 (copy), seq (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), upright (copy), spiral (copy), cf (copy), GlitchCubeTrail (copy)
                local Startup = BlazingDownfall.ThrowAnticipation.Startup;
                local torso = p362.torso;
                local v363;

                if torso then
                    v363 = Startup:Clone();
                    v363.Parent = torso;
                    destroyIn(v363, 3);
                else
                    v363 = nil;
                end;

                emit(v363);
                task.delay(0.15, switch, v363, false, "ParticleEmitter");
                burst(BlazingDownfall.ThrowAnticipation.wind1, p362.root);
                light(p362.torso, Color3_fromRGB_ret5, 0.5, 8, 5, 2);
                seq(p362.char, {
                    {
                        0,
                        Color3_new_ret,
                        1,
                        Color3_fromRGB_ret,
                        1
                    },
                    {
                        0.15,
                        Color3_new_ret,
                        0.5,
                        Color3_fromRGB_ret,
                        0
                    },
                    {
                        0.35,
                        Color3_new_ret,
                        1,
                        Color3_fromRGB_ret,
                        1
                    }
                });
                local v364 = upright(p362.root.CFrame);
                spiral(BlazingDownfall.ThrowAnticipation.Trail, v364 * cf(0, 4, 0), {
                    axis = "up",
                    scale = 0.1,
                    shrink = 0,
                    amount = { 1, 2 },
                    from = { 1, 2 },
                    to = { 4, 7 },
                    height = { 1, 8 },
                    turns = { -1.4, -0.8 },
                    time = { 0.25, 0.55 }
                });
                spiral(GlitchCubeTrail, v364 * cf(0, 6.5, 0), {
                    scale = 1.1,
                    shrink = 0,
                    spin = 25,
                    glow = true,
                    amount = { 1, 2 },
                    from = { 3.5, 4.5 },
                    to = { 3.5, 4.5 },
                    height = { -1, 1.5 },
                    turns = { 0.4, 0.55 },
                    time = { 0.4, 0.6 }
                });
            end },
        { 49, function(p365) -- Line: 1383
                -- upvalues: seq (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), push (copy), level (copy), tween (copy), destroyIn (copy), BlazingDownfall (copy), place (copy), emit (copy), burst (copy), spiral (copy), GlitchCubeTrail (copy), cf (copy), contrast (copy), shake (copy), LocalPlayer (copy)
                local hover2 = p365.clean.hover;
                p365.clean.hover = nil;

                if hover2 then
                    hover2();
                end;

                local jets = p365.clean.jets;
                p365.clean.jets = nil;

                if jets then
                    jets();
                end;

                local Target = p365.data.Target;
                local CFrame2 = p365.root.CFrame;
                seq(p365.char, {
                    {
                        0,
                        Color3_new_ret,
                        0.2,
                        Color3_fromRGB_ret,
                        0
                    },
                    {
                        0.35,
                        Color3_new_ret,
                        1,
                        Color3_fromRGB_ret,
                        1
                    }
                });
                local u366 = -workspace.CurrentCamera.CFrame.LookVector;
                push(p365, {
                    speed = 120,
                    over = 1.1,
                    time = 0.3,
                    fly = true,
                    free = true,

                    way = function() -- Line: 1390, Name: way
                        -- upvalues: u366 (copy)
                        return u366;
                    end,

                    force = Vector3.new(75000, 75000, 75000),
                    after = level
                });

                if Target and Target.Parent then
                    local Highlight = Instance.new("Highlight");
                    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                    Highlight.Adornee = Target;
                    Highlight.FillColor = Color3_new_ret;
                    Highlight.FillTransparency = 0;
                    Highlight.OutlineColor = Color3_new_ret;
                    Highlight.OutlineTransparency = 0;
                    Highlight.Parent = Target;
                    local u367 = 0.325;
                    local u368 = nil;
                    local u369 = 0.65;
                    task.delay(0.2, function() -- Line: 333
                        -- upvalues: tween (ref), Highlight (copy), u367 (copy), u368 (copy), u369 (copy), destroyIn (ref)
                        tween(Highlight, u367, "Sine", {
                            FillTransparency = 1
                        }, u368);
                        tween(Highlight, u369, "Sine", {
                            OutlineTransparency = 1
                        }, u368);
                        destroyIn(Highlight, u369 + 0.05);
                    end);
                end;

                emit(place(BlazingDownfall.Throw, CFrame2, 3), nil);
                burst(BlazingDownfall.Meshes.Throw, CFrame2);
                spiral(BlazingDownfall.TrailEnd, CFrame2, {
                    axis = "forward",
                    amount = 1,
                    scale = 0.05,
                    shrink = 0,
                    from = { 2.5, 7.5 },
                    to = { 4, 8 },
                    height = { 7.5, 32.5 },
                    turns = { -1.4, -0.8 },
                    time = { 0.25, 0.75 }
                });
                spiral(GlitchCubeTrail, CFrame2 * cf(0, -1, -2), {
                    axis = "forward",
                    scale = 2,
                    shrink = 0,
                    glow = true,
                    amount = { 2, 3 },
                    from = { 3, 8 },
                    to = { 4.5, 12.5 },
                    height = { 12.5, 40 },
                    turns = { -0.98, -0.32 },
                    time = { 0.25, 1.5 }
                });

                for _, v in ipairs({ p365.char, Target }) do
                    contrast({
                        char = v
                    }, 0.05, 0.3, 0.3, nil);
                end;

                shake(p365, 3.6730945821854917, p365.root.Position, 0);

                if Target == LocalPlayer.Character and shared.addshake then
                    shared.addshake(3.6730945821854917);
                end;
            end }
    }
};
local v370 = {
    last = 50
};
local v371 = {};
local v372 = {};
local u373 = "fist";
v372[1], v372[2] = 46, function(p374) -- Line: 952
    -- upvalues: u373 (copy)
    local v375 = u373;
    local v376 = p374.clean[v375];
    p374.clean[v375] = nil;

    if v376 then
        v376();
    end;
end;
v371[1], v371[2], v371[3] = { 0, function(p377) -- Line: 1412
        -- upvalues: sound (copy), BlazingDownfallUseTwice (copy), destroyIn (copy), emit (copy), seq (copy), aim (copy), push (copy), fromCamera (copy), shake (copy)
        p377.sounds.BlazingDive = sound("BlazingDive", p377.root);
        local v378 = BlazingDownfallUseTwice["#Glint"];
        local v379 = p377.char:FindFirstChild("Right Arm");
        local v380;

        if v379 then
            v380 = v378:Clone();
            v380.Parent = v379;
            destroyIn(v380, 2);
        else
            v380 = nil;
        end;

        if v380 then
            emit(v380);
        end;

        local Color3_fromRGB_ret7 = Color3.fromRGB(255, 48, 11);
        seq(p377.char, {
            {
                0,
                Color3_fromRGB_ret7,
                0.3,
                Color3_fromRGB_ret7,
                0.1
            },
            {
                0.1,
                Color3_fromRGB_ret7,
                0.9,
                Color3_fromRGB_ret7,
                0.23
            },
            {
                0.3,
                Color3_fromRGB_ret7,
                1,
                Color3_fromRGB_ret7,
                1
            }
        });
        aim(p377, 0.3, {
            steep = true
        });
        push(p377, {
            speed = 220,
            over = 0.8,
            time = 0.7,
            fly = true,
            way = fromCamera,
            force = Vector3.new(75000, 75000, 75000)
        });
        shake(p377, 2.8122130394857665, p377.root.Position, 0);
    end }, { 18, function(p381) -- Line: 1424
        -- upvalues: BlazingDownfallUseTwice (copy), place (copy), emit (copy), burst (copy), light (copy), darkFlash (copy), destroyIn (copy), switch (copy), fadeTrails (copy), aim (copy), push (copy), toCamera (copy), level (copy), mapRay (copy), enemyAt (copy), cf (copy), contrast (copy), shake (copy)
        local CFrame2 = p381.root.CFrame;
        emit(place(BlazingDownfallUseTwice.WindUp, CFrame2, 3), nil);
        burst(BlazingDownfallUseTwice.Mesh, CFrame2);
        light(p381.root, Color3.fromRGB(255, 42, 42), 0.23, 11, 5);
        darkFlash(p381.char);
        local v382 = BlazingDownfallUseTwice["#Fireball"];
        local v383 = p381.char:FindFirstChild("Right Arm");
        local u384;

        if v383 then
            u384 = v382:Clone();
            u384.Parent = v383;
            destroyIn(u384, 2);
        else
            u384 = nil;
        end;

        if u384 then
            switch(u384, true, "ParticleEmitter");
            emit(u384);
            light(u384, Color3.fromRGB(255, 78, 24), 0.4, 17, 5, 14);

            function p381.clean.fist() -- Line: 1435
                -- upvalues: fadeTrails (ref), u384 (copy)
                fadeTrails(u384);
            end;
        end;

        aim(p381, 0, {
            steep = true
        });
        push(p381, {
            over = 2.5,
            time = 0.5133,
            way = toCamera,
            speed = p381.data.Slow and 380 or 430,
            force = Vector3.new(110000, 110000, 110000),

            after = function() -- Line: 1440, Name: after
                -- upvalues: level (ref)
                level(true);
            end,

            stop = function(p385, p386, p387) -- Line: 1440, Name: stop
                -- upvalues: mapRay (ref), enemyAt (ref), cf (ref)
                local Vector3_new_ret = Vector3.new(11, 12, 12 + p387);

                return mapRay(p385.Position, p386 * (12 + p387)) or enemyAt(p385, CFrame.lookAlong(p385.Position, p386) * cf(0, 0, -Vector3_new_ret.Z / 2), Vector3_new_ret);
            end
        });
        contrast({
            char = p381.char
        }, 0.05, 0.3, 0.3, nil);
        shake(p381, 3.4917355371900833, p381.root.Position, 0);
    end }, v372;
v370.rows = v371;
u6["Blazing Dive"] = v370;
u6["Blazing Dive Hit"] = {
    last = 16,
    rows = {
        { 0, function(p388) -- Line: 1454
                -- upvalues: quiet (copy), mapRay (copy), explosion (copy), Kit (copy), sound (copy), hurtFlash (copy), blackened (copy), ring (copy), toss (copy), push (copy), fromCamera (copy), level (copy), shake (copy), LocalPlayer (copy)
                local fist = p388.clean.fist;
                p388.clean.fist = nil;

                if fist then
                    fist();
                end;

                quiet(p388, "BlazingDive", 0.25);
                local data = p388.data;
                local Position = data.Position;
                local Normal = data.Normal;

                if not Position then
                    return;
                end;

                local v389 = mapRay(Position, -Normal * 7.5);
                local CFrame_lookAlong_ret = CFrame.lookAlong(Position, Normal, math.abs(Normal.Y) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0));
                explosion(Kit.Blazing.Explosion, Kit.Blazing.BlackWind, CFrame_lookAlong_ret * CFrame.Angles(-1.5707963267948966, 0, 0), CFrame_lookAlong_ret, v389);
                sound("BlazingExplosion", Position);
                hurtFlash(p388.char);
                blackened(data.Hits);

                if v389 then
                    sound("BlazingDebris", Position);
                    ring(v389, 8, 7.5, 1.1, true);
                    ring(v389, 5, 3, 0.75);
                    toss(v389, 6, 0.8, 2.3, 45, 75, nil, 80);
                end;

                push(p388, {
                    speed = 200,
                    over = 1,
                    time = 0.2,
                    fly = true,
                    free = true,
                    way = fromCamera,
                    force = Vector3.new(75000, 75000, 75000),

                    after = function() -- Line: 1474, Name: after
                        -- upvalues: level (ref)
                        level(true);
                    end
                });
                shake(p388, 4.444444444444445, Position or p388.root.Position, 25);

                if table.find(data.Hits or {}, LocalPlayer.Character) ~= nil and (LocalPlayer.Character == LocalPlayer.Character and shared.addshake) then
                    shared.addshake(4.444444444444445);
                end;
            end }
    }
};
local LaserRush = Kit.Laser.LaserRush;
local LaserRushUseTwice = Kit.Laser.LaserRushUseTwice;

local function burnPoint(p390, p391) -- Line: 1488
    -- upvalues: CFrame_new_ret (copy), mapRay (copy)
    local Position = (p390 * (p391 or CFrame_new_ret)).Position;

    return mapRay(p390.Position, (Position - p390.Position).Unit * 15), Position;
end;

local function scar(p392, p393) -- Line: 1493
    -- upvalues: mapRay (copy), Random_new_ret (copy), dress (copy), cf (copy), tween (copy), destroyIn (copy)
    local v394 = mapRay(p392 + Vector3.new(0, 0.1, 0), Vector3.new(0, -10, 0));

    for i = 1, v394 and 2 or 0 do
        local v395 = Random_new_ret:NextNumber(0.75, 2.4);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        dress(Part, v394);
        Part.Size = Vector3.new(0.05, 0.05, 0.05);
        local v396 = cf(v394.Position - Vector3.new(0, v395 / 4, 0)) * p393 * cf(Random_new_ret:NextInteger(-4, 4), 0, Random_new_ret:NextInteger(-3, 3));
        local v397 = Random_new_ret:NextNumber(-3, 3);
        local v398 = Random_new_ret:NextNumber(-3, 3);
        local v399 = Random_new_ret:NextNumber(-3, 3);
        Part.CFrame = v396 * CFrame.Angles(v397, v398, v399);
        Part.Parent = workspace.Thrown;
        tween(Part, 0.55, "Exponential", {
            Size = Vector3.new(1, 1, 1) * v395
        });
        task.delay(Random_new_ret:NextNumber(3, 5), function() -- Line: 1505
            -- upvalues: tween (ref), Part (copy), destroyIn (ref)
            tween(Part, 0.75, "Exponential", {
                Position = Part.Position - Vector3.new(0, 5, 0)
            }, "In");
            destroyIn(Part, 0.75);
        end);
        local _ = i;
    end;
end;

local function fireLaser(u400) -- Line: 1512
    -- upvalues: upright (copy), LaserRush (copy), switch (copy), CFrame_new_ret (copy), mapRay (copy), cf (copy), toss (copy), scar (copy), colourUnder (copy), destroyIn (copy), emit (copy), RunService (copy), lightning (copy), fadeTrails (copy), tween (copy), place (copy), burst (copy)
    local laser = u400.clean.laser;
    u400.clean.laser = nil;

    if laser then
        laser();
    end;

    local Head = u400.char:FindFirstChild("Head");

    if not Head then
        return;
    end;

    local v401 = upright(u400.root.CFrame);
    local u402 = LaserRush.EyesBeam:Clone();
    u402.Attach.Part0 = Head;
    u402.Parent = Head;
    switch(u402, true, "Beam");
    local u403 = LaserRush.LaserGroundEffect:Clone();
    local os_clock_ret = os.clock();
    local u404 = 0;
    local u405 = 0;
    local u406 = 0;

    local function v416(p407) -- Line: 1525
        -- upvalues: u400 (copy), upright (ref), CFrame_new_ret (ref), mapRay (ref), u402 (copy), cf (ref), os_clock_ret (copy), u403 (copy), u404 (ref), u405 (ref), u406 (ref), toss (ref), scar (ref), colourUnder (ref), LaserRush (ref), destroyIn (ref), emit (ref)
        local v408 = upright(u400.root.CFrame);
        local Position = (v408 * CFrame_new_ret).Position;
        local v409 = mapRay(v408.Position, (Position - v408.Position).Unit * 15);

        if v409 then
            Position = v409.Position + Vector3.new(0, 0.3, 0) or Position;
        end;

        local Attach = u402.Attach;
        local C0 = u402.Attach.C0;
        local v410 = cf(0, 0, -(Position - v408.Position).Magnitude);
        local v411 = (os.clock() - os_clock_ret) / 0.1;
        local v412 = math.min(v411, 1) * 3.141592653589793 / 2;
        Attach.C0 = C0:Lerp(v410, (math.sin(v412)));
        u403.CFrame = v408.Rotation + Position;
        u404 = u404 - p407;
        u405 = u405 - p407;
        u406 = u406 - p407;

        if u404 <= 0 then
            u404 = 0.16;
            toss(v409, 1, 0.5, 1.4, 25, 45, nil, 70, 1.5);
        end;

        if u405 <= 0 then
            u405 = 0.12;
            scar(Position, v408.Rotation);
        end;

        if u406 <= 0 then
            u406 = 0.114;
            local v413 = colourUnder(Position);

            if v413 then
                local Smoke = LaserRush.Smoke;
                local v414 = cf(Position);
                local workspace_Terrain = workspace.Terrain;
                local v415;

                if workspace_Terrain then
                    v415 = Smoke:Clone();
                    v415.Parent = workspace_Terrain;
                    destroyIn(v415, 2.8);
                else
                    v415 = nil;
                end;

                v415.WorldCFrame = v414;
                emit(v415, v413);
            end;
        end;
    end;

    v416(0);
    u403.Parent = workspace.Thrown;
    emit(u403);
    emit(u402.Eyes);
    local u417 = RunService.PreRender:Connect(v416);
    local u418 = lightning(u403, {
        up = true,
        spread = 45,
        parts = 12,
        count = 30,
        gap = 0.08333333333333333,
        reach = { 5, 16 },
        life = { 0.032, 0.067 }
    });

    function u400.clean.laser() -- Line: 1555
        -- upvalues: u417 (copy), u418 (copy), fadeTrails (ref), u403 (copy), switch (ref), u402 (copy), tween (ref), destroyIn (ref)
        u417:Disconnect();
        u418();
        fadeTrails(u403, 3);
        switch(u402, false, "ParticleEmitter");

        for _, descendant in ipairs(u402:GetDescendants()) do
            if descendant:IsA("Beam") then
                tween(descendant, 0.35, "Exponential", {
                    Width0 = 0,
                    Width1 = 0
                });
            end;
        end;

        tween(u402.Attach, 0.1, "Sine", {
            C0 = CFrame.identity
        });
        destroyIn(u402, 2);
    end;

    emit(place(LaserRush.Start, v401 * cf(0, 2.14670773, 0), 2.5), nil);
    burst(LaserRush.Meshes.Start, u400.root);
end;

local function blowUp(p419) -- Line: 1572
    -- upvalues: upright (copy), CFrame_new_ret (copy), mapRay (copy), LaserRush (copy), colourUnder (copy), place (copy), emit (copy), burst (copy), light (copy), spiral (copy), ring (copy), shake (copy)
    local laser = p419.clean.laser;
    p419.clean.laser = nil;

    if laser then
        laser();
    end;

    local rumble2 = p419.clean.rumble;
    p419.clean.rumble = nil;

    if rumble2 then
        rumble2();
    end;

    local v420 = upright(p419.root.CFrame);
    local Position = (v420 * CFrame_new_ret).Position;
    local v421 = mapRay(v420.Position, (Position - v420.Position).Unit * 15);

    if v421 then
        Position = v421.Position or Position;
    end;

    local v422 = v420.Rotation + Position + Vector3.new(0, 3, 0);
    local Explosion = LaserRush.Explosion;
    local v423 = colourUnder(v422.Position);
    local v424 = place(Explosion, v422, 4);
    emit(v424, v423);
    burst(LaserRush.Meshes.Explosion, v422);
    light(v424, Color3.fromRGB(255, 7, 7), 0.76, 15, 6, 8);
    spiral(LaserRush.GlitchPart, v422, {
        from = 6,
        scale = 1,
        shrink = 0,
        glow = true,
        amount = { 3, 8 },
        to = { 8, 13 },
        height = { -1, 13 },
        turns = { -0.65, -0.43 },
        time = { 0.43, 1.65 }
    });
    spiral(LaserRush.Trail, v422, {
        scale = 1,
        amount = { 3, 5 },
        from = { 4, 6 },
        to = { 7, 15 },
        height = { 2, 11 },
        turns = { -1, -0.5 },
        time = { 0.43, 1.2 }
    });
    ring(v421, 8, 6.5, 1, true);
    ring(v421, 5, 3, 0.7);
    shake(p419, 2.6538108356290175, p419.root.Position, 20);
end;

u6["Laser Rush"] = {
    last = 67,
    rows = {
        { 0, function(p425) -- Line: 1590
                -- upvalues: sound (copy), LocalPlayer (copy), mapRay (copy), hover (copy), upright (copy), LaserRush (copy), groundColour (copy), below (copy), place (copy), emit (copy), burst (copy), light (copy), seq (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), lightning (copy), shake (copy)
                p425.sounds.LaserCast = sound("LaserCast", p425.root);
                local root = p425.root;

                if p425.char == LocalPlayer.Character then
                    local v426 = mapRay(root.Position, Vector3.new(0, -15, 0));
                    local v427;

                    if v426 then
                        local X = root.Position.X;
                        local math_max_ret = math.max(v426.Position.Y + 7, root.Position.Y);
                        v427 = Vector3.new(X, math_max_ret, root.Position.Z) or root.Position;
                    else
                        v427 = root.Position;
                    end;

                    hover(p425, v427, 1);
                end;

                local v428 = upright(p425.root.CFrame);
                local v429 = mapRay(v428.Position, Vector3.new(0, -5, 0)) and 1 or -1.5;
                local v430 = v428 + Vector3.new(0, v429, 0);
                local Cast = LaserRush.Cast;
                local v431 = groundColour(below(v430.Position));
                emit(place(Cast, v430, 3), v431);
                burst(LaserRush.Meshes.Cast, root);
                light(root, Color3.fromRGB(255, 7, 7), 0.43, 7, 11, 8);
                seq(p425.char, {
                    {
                        0,
                        Color3_new_ret,
                        -1,
                        Color3_fromRGB_ret,
                        -2
                    },
                    {
                        0.13,
                        Color3_new_ret,
                        1,
                        Color3_fromRGB_ret,
                        -1
                    },
                    {
                        0.23,
                        Color3_new_ret,
                        1,
                        Color3.fromRGB(98, 0, 0),
                        -3
                    },
                    {
                        0.3,
                        Color3_new_ret,
                        1,
                        Color3_fromRGB_ret,
                        -2
                    },
                    {
                        0.6,
                        Color3_new_ret,
                        1,
                        Color3_fromRGB_ret,
                        -1
                    },
                    {
                        1,
                        Color3_new_ret,
                        1,
                        Color3_fromRGB_ret,
                        1
                    }
                });
                lightning(p425.torso, {
                    spread = 180,
                    parts = 12,
                    count = 3,
                    gap = 0.2,
                    reach = { 11, 20 },
                    life = { 0.032, 0.32 }
                });
                shake(p425, 1.322314049586777, p425.root.Position, 15);
            end },
        { 15, function(p432) -- Line: 1606
                -- upvalues: LaserRush (copy), destroyIn (copy), emit (copy)
                local Eyes = LaserRush.Eyes;
                local Head = p432.char:FindFirstChild("Head");
                local v433;

                if Head then
                    v433 = Eyes:Clone();
                    v433.Parent = Head;
                    destroyIn(v433, 3);
                else
                    v433 = nil;
                end;

                if v433 then
                    emit(v433);
                end;
            end },
        { 31, function(p434) -- Line: 1612
                -- upvalues: fireLaser (copy), push (copy), ahead (copy), shake (copy), rumble (copy)
                local hover2 = p434.clean.hover;
                p434.clean.hover = nil;

                if hover2 then
                    hover2();
                end;

                fireLaser(p434);
                push(p434, {
                    speed = 200,
                    last = 50,
                    over = 0.8,
                    time = 0.8,
                    fly = true,
                    way = ahead,
                    force = Vector3.new(75000, 75000, 75000)
                });
                shake(p434, 3.3149678604224064, p434.root.Position, 0);
                rumble(p434, 0.5);
            end },
        { 47, function(p435) -- Line: 1619
                -- upvalues: blowUp (copy), push (copy), ahead (copy)
                blowUp(p435);
                push(p435, {
                    speed = 150,
                    over = 0.8,
                    time = 0.8,
                    lift = 34,
                    liftTime = 0.1,
                    fly = true,
                    way = ahead,
                    force = Vector3.new(75000, 75000, 75000)
                });
            end }
    }
};
u6["Laser Grab"] = {
    last = 60,

    enter = function(p436) -- Line: 1628, Name: enter
        -- upvalues: fireLaser (copy)
        if not p436.clean.laser then
            fireLaser(p436);
        end;
    end,

    rows = {
        { 0, function(p437) -- Line: 1634
                -- upvalues: quiet (copy), sound (copy), upright (copy), cf (copy), CFrame_new_ret (copy), mapRay (copy), LaserRush (copy), groundColour (copy), place (copy), emit (copy), push (copy), ahead (copy), rumble (copy), shake (copy)
                local hover2 = p437.clean.hover;
                p437.clean.hover = nil;

                if hover2 then
                    hover2();
                end;

                quiet(p437, "LaserCast", 0.15);
                p437.sounds.LaserGrab = sound("LaserGrab", p437.root);
                local v438 = upright(p437.root.CFrame);
                local Position = (v438 * (cf(0, -6.76326656, -9) or CFrame_new_ret)).Position;
                local v439 = mapRay(v438.Position, (Position - v438.Position).Unit * 15);
                local GrabStart = LaserRush.GrabStart;

                if v439 then
                    Position = v439.Position + Vector3.new(0, 0.3, 0) or Position;
                end;

                local v440 = v438.Rotation + Position;
                local v441 = groundColour(v439);
                emit(place(GrabStart, v440, 4), v441);
                push(p437, {
                    speed = 315,
                    over = 1.4,
                    time = 1.4,
                    fly = true,
                    way = ahead,
                    force = Vector3.new(75000, 75000, 75000)
                });
                rumble(p437, 0.65);
                shake(p437, 3.3149678604224064, p437.root.Position, 20);
            end },
        { 39, function(p442) -- Line: 1645
                -- upvalues: blowUp (copy), push (copy), behind (copy), LocalPlayer (copy)
                blowUp(p442);
                push(p442, {
                    speed = 285,
                    over = 0.8,
                    time = 0.8,
                    lift = 24,
                    liftTime = 0.135,
                    fly = true,
                    way = behind,
                    force = Vector3.new(75000, 75000, 75000)
                });

                if p442.data.Target == LocalPlayer.Character and shared.addshake then
                    shared.addshake(2.6538108356290175);
                end;
            end }
    }
};

local function sweep(p443, p444) -- Line: 1654
    -- upvalues: cf (copy), tween (copy), destroyIn (copy)
    local v445 = p443:Clone();
    v445.CFrame = p444 * cf(p443:GetAttribute("Offset")) * CFrame.Angles(0, 1.5707963267948966, 0);
    v445.Parent = workspace.Thrown;

    for _, child in ipairs(v445.Beams:GetChildren()) do
        child.Enabled = true;
        tween(child, 1.6, "Quad", {
            Width0 = 2,
            TextureSpeed = 0.3,
            Brightness = 0,
            LightEmission = 1
        });
    end;

    tween(v445, 1.6, "Quad", {
        Position = v445.Position - Vector3.new(0, 1, 0)
    });
    destroyIn(v445, 1.6);
end;

local function spinner(u446, u447) -- Line: 1666
    -- upvalues: RunService (copy)
    local os_clock_ret = os.clock();
    local u448 = nil;
    u448 = RunService.PreRender:Connect(function(p449) -- Line: 1669
        -- upvalues: os_clock_ret (copy), u446 (copy), u448 (ref), u447 (copy)
        local v450 = os.clock() - os_clock_ret;

        if u446 <= v450 then
            u448:Disconnect();

            return;
        end;

        u447(v450, p449);
    end);
end;

local function cubes(p451, p452) -- Line: 1679
    -- upvalues: spiral (copy), LaserRushUseTwice (copy)
    spiral(LaserRushUseTwice.GlitchCubeTrail, p451, {
        shrink = 0,
        glow = true,
        amount = { 2, 3 },
        from = { 7, 10 },
        to = { 10, 16 },
        height = { -2, 3 },
        turns = { 0.33, 0.7 },
        time = { 0.6, 2 },
        scale = p452
    });
end;

u6["Laser Slash"] = {
    last = 107,
    rows = {
        { 0, function(p453) -- Line: 1685
                -- upvalues: sound (copy), upright (copy), LaserRushUseTwice (copy), cf (copy), emit (copy), groundColour (copy), below (copy), destroyIn (copy), RunService (copy), inside (copy), weldTo (copy), burst (copy), spiral (copy), light (copy), Color3_fromRGB_ret5 (copy), hurtFlash (copy), push (copy), ahead (copy), shake (copy)
                p453.sounds.LaserSlash = sound("LaserSlash", p453.root);
                p453.sounds.LaserWhirl = sound("LaserWhirl", p453.root);
                local root = p453.root;
                local v454 = upright(p453.root.CFrame);
                local u455 = LaserRushUseTwice.Cast:Clone();
                local u456 = cf(0, -0.866271019, 0.935493469);
                u455.CFrame = v454;
                u455.spinpart.CFrame = root.CFrame * u456;
                u455.Parent = workspace.Thrown;
                emit(u455, groundColour(below(v454.Position, 14)));
                destroyIn(u455, 3);

                local function u459(p457) -- Line: 1696
                    -- upvalues: u455 (copy), root (copy), u456 (copy)
                    local spinpart = u455.spinpart;
                    local v458 = root.CFrame * u456;
                    local math_rad_ret = math.rad(-720 * (1 - (1 - p457) ^ 5));
                    spinpart.CFrame = v458 * CFrame.Angles(0, math_rad_ret, 0);
                end;

                local os_clock_ret = os.clock();
                local u460 = nil;
                local u461 = 0.7;
                u460 = RunService.PreRender:Connect(function(p462) -- Line: 1669
                    -- upvalues: os_clock_ret (copy), u461 (copy), u460 (ref), u459 (copy)
                    local v463 = os.clock() - os_clock_ret;

                    if u461 <= v463 then
                        u460:Disconnect();

                        return;
                    end;

                    u459(v463, p462);
                end);
                emit(inside(LaserRushUseTwice.Torso, p453.torso, 2));
                local v464 = weldTo(LaserRushUseTwice.StartAura, root, CFrame.identity);
                emit(v464);
                destroyIn(v464, 2);
                burst(LaserRushUseTwice.CastMeshes, root);
                spiral(LaserRushUseTwice.GlitchCubeTrail, root, {
                    follow = true,
                    scale = 1.2,
                    shrink = 0,
                    spin = 25,
                    glow = true,
                    amount = { 2, 3 },
                    from = { 3.5, 4.5 },
                    to = { 3.5, 4.5 },
                    height = { -1, 1.5 },
                    turns = { 0.65, 0.9 },
                    time = { 0.4, 0.6 }
                });
                light(p453.torso, Color3_fromRGB_ret5, 0.5, 8, 5, 2);
                hurtFlash(p453.char);
                push(p453, {
                    speed = 5,
                    last = 35,
                    over = 0.65,
                    time = 0.65,
                    way = ahead,
                    force = Vector3.new(75000, 0, 75000)
                });
                shake(p453, 0.5876951331496787, p453.root.Position, 0);
            end },
        { 6, function(p465) -- Line: 1710
                -- upvalues: push (copy), ahead (copy)
                push(p465, {
                    speed = 147,
                    over = 1.2,
                    time = 1.2,
                    fly = true,
                    way = ahead,
                    force = Vector3.new(75000, 0, 75000)
                });
            end },
        { 24, function(p466) -- Line: 1713
                -- upvalues: LaserRushUseTwice (copy), destroyIn (copy), emit (copy), ground (copy), light (copy)
                local v467 = p466.char:FindFirstChild("#VIRABLADES");

                if v467 then
                    v467 = v467:FindFirstChild("Right");
                end;

                if v467 then
                    local SparksFX = LaserRushUseTwice.SparksFX;
                    local Blade1 = v467:FindFirstChild("Blade1");

                    if Blade1 then
                        v467 = SparksFX:Clone();
                        v467.Parent = Blade1;
                        destroyIn(v467, 1.5);
                    else
                        v467 = nil;
                    end;
                end;

                if v467 then
                    emit(v467, ground(p466.root));
                    light(v467, Color3.fromRGB(255, 98, 46), 0.5, 10, 2, 2);
                end;
            end }
    }
};

u7["Slash Hit"] = function(p468, p469) -- Line: 1726
    -- upvalues: quiet (copy), LocalPlayer (copy), u192 (ref), sound (copy), LaserRushUseTwice (copy), colourUnder (copy), place (copy), emit (copy), tween (copy), RunService (copy), seq (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), light (copy), destroyIn (copy), Color3_fromRGB_ret2 (copy), contrast (copy), shake (copy)
    local At = p468.At;

    if p469 then
        quiet(p469, "LaserWhirl", 0.05);

        if p469.char == LocalPlayer.Character and u192 then
            u192.con:Disconnect();
            u192.body:Destroy();
            u192 = nil;
        end;
    end;

    sound("LaserCut", At);
    local StopTimeSlash = LaserRushUseTwice.StopTimeSlash;
    local v470 = colourUnder(At.Position);
    local v471 = place(StopTimeSlash, At, 3);
    emit(v471, v470);

    for _, descendant in ipairs(v471:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            tween(descendant, 0.17, "Sine", {
                TimeScale = 0
            });
            task.delay(0.4, tween, descendant, 0.05, "Sine", {
                TimeScale = 1
            });
        end;
    end;

    local spinpart = v471.spinpart;
    local u472 = 0;
    local CFrame2 = spinpart.CFrame;

    local function u476(p473, p474) -- Line: 1744
        -- upvalues: u472 (ref), spinpart (copy), CFrame2 (copy)
        u472 = math.min(u472 + (p473 < 0.17 and 1 - p473 / 0.17 or (p473 < 0.4 and 0 or 1)) * p474, 1.2);
        local v475 = math.sin(u472 / 1.2 * 3.141592653589793 / 2) * -3.7699111843077517;
        spinpart.CFrame = CFrame2 * CFrame.Angles(0, v475, 0);
    end;

    local os_clock_ret = os.clock();
    local u477 = nil;
    local u478 = 2;
    u477 = RunService.PreRender:Connect(function(p479) -- Line: 1669
        -- upvalues: os_clock_ret (copy), u478 (copy), u477 (ref), u476 (copy)
        local v480 = os.clock() - os_clock_ret;

        if u478 <= v480 then
            u477:Disconnect();

            return;
        end;

        u476(v480, p479);
    end);
    seq(p468.Char, {
        {
            0,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            0
        },
        {
            0.5,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        }
    });
    light(v471, Color3_fromRGB_ret, 0.9, 25, 2.2);

    for _, v in ipairs(p468.Hits) do
        local v481;

        if typeof(v) == "Instance" then
            v481 = v:FindFirstChild("Torso");
        else
            v481 = false;
        end;

        if v481 then
            local HitFX = LaserRushUseTwice.HitFX;
            local v482;

            if v481 then
                v482 = HitFX:Clone();
                v482.Parent = v481;
                destroyIn(v482, 0.7);
            else
                v482 = nil;
            end;

            emit(v482);
            local v483 = v;

            for _, descendant in ipairs(v482:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    tween(descendant, 0.1, "Sine", {
                        TimeScale = 0
                    });
                    task.delay(0.4, tween, descendant, 0.05, "Sine", {
                        TimeScale = 1
                    });
                end;
            end;

            local Highlight = Instance.new("Highlight");
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.Adornee = v483;
            Highlight.FillColor = Color3_fromRGB_ret2;
            Highlight.FillTransparency = 0.4;
            Highlight.OutlineColor = Color3_new_ret;
            Highlight.OutlineTransparency = 0;
            Highlight.Parent = v483;
            local u484 = 0.3;
            local u485 = "In";
            local u486 = 0.3;
            task.delay(0, function() -- Line: 333
                -- upvalues: tween (ref), Highlight (copy), u484 (copy), u485 (copy), u486 (copy), destroyIn (ref)
                tween(Highlight, u484, "Sine", {
                    FillTransparency = 1
                }, u485);
                tween(Highlight, u486, "Sine", {
                    OutlineTransparency = 1
                }, u485);
                destroyIn(Highlight, u486 + 0.05);
            end);
        end;
    end;

    local v487 = p468.Char == LocalPlayer.Character and true or table.find(p468.Hits or {}, LocalPlayer.Character) ~= nil;

    if v487 then
        contrast({
            char = LocalPlayer.Character
        }, 0.35, 0.05, 0.3, nil);
    end;

    shake({
        char = v487 and LocalPlayer.Character or nil
    }, 6.7, At.Position, 20);
end;

u7["Slash End"] = function(p488, p489) -- Line: 1772
    -- upvalues: LaserRushUseTwice (copy), colourUnder (copy), place (copy), emit (copy), burst (copy), sweep (copy), RunService (copy), light (copy), seq (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), cubes (copy), mapRay (copy), cf (copy), toss (copy), ring (copy), push (copy), behind (copy), LocalPlayer (copy), flash (copy), Color3_fromRGB_ret3 (copy), shake (copy)
    local At = p488.At;
    local Slash = LaserRushUseTwice.Slash;
    local v490 = colourUnder(At.Position);
    local v491 = place(Slash, At, 5);
    emit(v491, v490);
    burst(LaserRushUseTwice.SlashMeshes, At);
    sweep(LaserRushUseTwice.WindSlash, At);
    local Hold = v491.Hold;
    local CFrame2 = Hold.CFrame;

    local function u494(p492) -- Line: 1779
        -- upvalues: Hold (copy), CFrame2 (copy)
        local v493 = math.sin(p492 / 1.2 * 3.141592653589793 / 2) * -3.7699111843077517;
        Hold.CFrame = CFrame2 * CFrame.Angles(0, v493, 0);
    end;

    local os_clock_ret = os.clock();
    local u495 = nil;
    local u496 = 1.2;
    u495 = RunService.PreRender:Connect(function(p497) -- Line: 1669
        -- upvalues: os_clock_ret (copy), u496 (copy), u495 (ref), u494 (copy)
        local v498 = os.clock() - os_clock_ret;

        if u496 <= v498 then
            u495:Disconnect();

            return;
        end;

        u494(v498, p497);
    end);
    light(v491, Color3.fromRGB(255, 14, 14), 0.9, 22, 2, 5);
    seq(p488.Char, {
        {
            0,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            0
        },
        {
            0.35,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        }
    });
    cubes(At, 2.4);
    local v499 = mapRay(At.Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0));
    local v500 = mapRay((At * cf(0, 0, -10)).Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0));
    toss(v499, 7, 1.1, 3, 60, 105, (At.RightVector + Vector3.new(0, 0.6, 0)).Unit, 60, 2.5);
    toss(v500, 3, 0.8, 2.2, 40, 65, nil, 70);
    ring(v500, 11, 11, 1.3, true);
    ring(v500, 7, 4.5, 0.9);

    if p489 then
        push(p489, {
            speed = 110,
            over = 0.7,
            time = 0.45,
            fly = true,
            free = true,
            way = behind,
            force = Vector3.new(75000, 0, 75000)
        });
    end;

    local v501 = p488.Char == LocalPlayer.Character and true or table.find(p488.Hits or {}, LocalPlayer.Character) ~= nil;

    if v501 then
        flash(LocalPlayer.Character, 0.05, 0.2, 0.2, Color3_fromRGB_ret3);
    end;

    shake({
        char = v501 and LocalPlayer.Character or nil
    }, 10, At.Position, 30);
end;

u6["Laser Whiff"] = {
    last = 38,
    rows = {
        { 0, function(p502) -- Line: 1802
                -- upvalues: upright (copy), cf (copy), LaserRushUseTwice (copy), colourUnder (copy), place (copy), emit (copy), burst (copy), sweep (copy), light (copy), cubes (copy), mapRay (copy), ring (copy), toss (copy), shake (copy)
                local v503 = upright(p502.root.CFrame);
                local v504 = v503 * cf(0, 0, -10);
                local SlashWhiff = LaserRushUseTwice.SlashWhiff;
                local v505 = colourUnder(v504.Position);
                local v506 = place(SlashWhiff, v503, 3.5);
                emit(v506, v505);
                burst(LaserRushUseTwice.SlashMeshesSmall, v503);
                sweep(LaserRushUseTwice.WindSlashSmall, v503);
                light(v506, Color3.fromRGB(255, 14, 14), 0.9, 22, 2, 5);
                cubes(v506.Hold.CFrame, 1.7);
                local v507 = mapRay(v504.Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0));
                ring(v507, 8, 7, 1.1, true);
                ring(v507, 5, 3, 0.75);
                toss(v507, 8, 0.8, 2.2, 40, 65, nil, 80);
                shake(p502, 6.694214876033059, p502.root.Position, 30);
            end }
    }
};
local Counter = Kit.Twin.Counter;

local function stanceOff(p508) -- Line: 1824
    -- upvalues: quiet (copy)
    local stance = p508.clean.stance;
    p508.clean.stance = nil;

    if stance then
        stance();
    end;

    quiet(p508, "TwinStance", 0.25);
end;

u6["Twin Stance"] = {
    last = 120,
    rows = {
        { 0, function(p509) -- Line: 1831
                -- upvalues: sound (copy), upright (copy), Counter (copy), colourUnder (copy), place (copy), emit (copy), burst (copy), RunService (copy), switch (copy), cf (copy), destroyIn (copy), spiral (copy), darkFlash (copy), light (copy), flash (copy), Color3_fromRGB_ret3 (copy), shake (copy)
                p509.sounds.TwinStance = sound("TwinStance", p509.root);
                local root = p509.root;
                local v510 = upright(p509.root.CFrame);
                local Cuts = Counter.Cast.Cuts;
                local v511 = colourUnder(v510.Position);
                local u512 = place(Cuts, v510, 3.2);
                emit(u512, v511);
                burst(Counter.Cast.GlitchCube, u512.Hold);
                local os_clock_ret = os.clock();
                local u513 = nil;
                u513 = RunService.PreRender:Connect(function() -- Line: 1838
                    -- upvalues: os_clock_ret (copy), u512 (copy), u513 (ref), upright (ref), root (copy)
                    if os.clock() - os_clock_ret > 1 or not u512.Parent then
                        u513:Disconnect();

                        return;
                    end;

                    u512:PivotTo(upright(root.CFrame));
                end);

                function p509.clean.stance() -- Line: 1845
                    -- upvalues: u513 (ref), switch (ref), u512 (copy)
                    u513:Disconnect();
                    switch(u512, false, "ParticleEmitter");
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.CFrame = cf(0, -3, 0);
                Attachment.Parent = root;
                destroyIn(Attachment, 1.6);
                spiral(Counter.Cast.Glitch, Attachment, {
                    follow = true,
                    scale = 1,
                    shrink = 0,
                    glow = true,
                    amount = { 3, 6 },
                    from = { 1, 2 },
                    to = { 1, 4 },
                    height = { 1, 6 },
                    turns = { -0.98, -0.32 },
                    time = { 0.5, 0.9 }
                });
                darkFlash(p509.char);
                light(root, Color3.fromRGB(255, 28, 28), 0.9, 8, 4, 5);
                flash(p509.char, 0.05, 0.2, 0.2, Color3_fromRGB_ret3);
                shake(p509, 1.322314049586777, p509.root.Position, 0);
            end },
        { 48, function(p514) -- Line: 1859
                -- upvalues: seq (copy), Color3_fromRGB_ret (copy)
                local Color3_fromRGB_ret7 = Color3.fromRGB(255, 75, 75);
                seq(p514.char, {
                    {
                        0,
                        Color3_fromRGB_ret7,
                        0.25,
                        Color3_fromRGB_ret,
                        0
                    },
                    {
                        0.55,
                        Color3_fromRGB_ret7,
                        1,
                        Color3_fromRGB_ret,
                        1
                    }
                });
            end }
    }
};
u6["Twin Stepback"] = {
    last = 119,
    rows = {
        { 0, function(p515) -- Line: 1869
                -- upvalues: quiet (copy), sound (copy), upright (copy), LocalPlayer (copy), lookFlat (copy), aim (copy), UserInputService (copy), Counter (copy), colourUnder (copy), place (copy), emit (copy), burst (copy), weldTo (copy), destroyIn (copy), seq (copy), Color3_new_ret2 (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), cf (copy), spiral (copy), light (copy), push (copy), behind (copy), shake (copy)
                local stance = p515.clean.stance;
                p515.clean.stance = nil;

                if stance then
                    stance();
                end;

                quiet(p515, "TwinStance", 0.25);
                p515.sounds.TwinStep = sound("TwinStep", p515.root);
                p515.sounds.TwinFoley = sound("TwinFoley", p515.root);
                local root = p515.root;
                local v516 = upright(p515.root.CFrame);
                local u517 = p515.data.Target and p515.data.Target:FindFirstChild("HumanoidRootPart");

                if p515.char == LocalPlayer.Character then
                    local u518 = lookFlat(root.CFrame);
                    aim(p515, 0.1, {
                        look = function(p519) -- Line: 1877, Name: look
                            -- upvalues: u517 (copy), u518 (ref), UserInputService (ref), lookFlat (ref)
                            local v520 = u517 and u517.Parent and (u517.Position - p519.Position) * Vector3.new(1, 0, 1);

                            if v520 and (v520.Magnitude > 1 and v520.Magnitude < 70) then
                                u518 = v520.Unit;
                            elseif not u517 and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
                                u518 = lookFlat(workspace.CurrentCamera.CFrame);
                            end;

                            return CFrame.lookAlong(Vector3.new(0, 0, 0), u518);
                        end
                    });
                end;

                if u517 then
                    v516 = CFrame.lookAlong(root.Position, lookFlat(CFrame.lookAt(root.Position, u517.Position)));
                end;

                local Dash = Counter.Stepback.Dash;
                local v521 = v516 * CFrame.Angles(0, 3.141592653589793, 0);
                local v522 = colourUnder(v516.Position);
                local v523 = place(Dash, v521, 4);
                emit(v523, v522);
                burst(Counter.Stepback.Mesh, root);
                local v524 = weldTo(Counter.Stepback.Aura, root, CFrame.identity);
                emit(v524);
                destroyIn(v524, 2.5);
                seq(p515.char, {
                    {
                        0,
                        Color3_new_ret2,
                        1,
                        Color3_new_ret2,
                        1
                    },
                    {
                        0.5,
                        Color3_new_ret,
                        1,
                        Color3_fromRGB_ret,
                        1
                    },
                    {
                        0.78,
                        Color3_new_ret,
                        0,
                        Color3_fromRGB_ret,
                        0
                    }
                });
                local v525 = v516 * CFrame.Angles(0, 3.141592653589793, 0);
                local v526 = v525 * cf(0, -3, 0) * CFrame.Angles(-1.5707963267948966, 0, 0);
                spiral(Counter.Stepback.TrailEnd, v526, {
                    scale = 0.05,
                    shrink = 0,
                    amount = { 1, 2 },
                    from = { 2.5, 7.5 },
                    to = { 4, 8 },
                    height = { 7.5, 32.5 },
                    turns = { -1.4, -0.8 },
                    time = { 0.25, 0.75 }
                });
                spiral(Counter.Stepback.GlitchCubeTrail, v525 * cf(0, -1, 6.5) * CFrame.Angles(0, -1.5707963267948966, 1.5707963267948966), {
                    scale = 2,
                    shrink = 0,
                    glow = true,
                    amount = { 2, 5 },
                    from = { 3, 8 },
                    to = { 4.5, 12.5 },
                    height = { 12.5, 25 },
                    turns = { -0.98, -0.32 },
                    time = { 0.25, 1.5 }
                });
                spiral(Counter.Stepback.Glitch, v523.Cast.CFrame * cf(0, -1, 0) * CFrame.Angles(0, 1.5707963267948966, 1.5707963267948966), {
                    scale = 1,
                    shrink = 0,
                    glow = true,
                    amount = { 4, 7 },
                    from = { 3, 5 },
                    to = { 3, 6 },
                    height = { 3, 23 },
                    turns = { -0.98, -0.32 },
                    time = { 0.5, 1.32 }
                });
                local Attachment = Instance.new("Attachment");
                Attachment.CFrame = CFrame.Angles(1.5707963267948966, 0, 0);
                Attachment.Parent = root;
                destroyIn(Attachment, 1.5);
                spiral(Counter.Stepback.Trail, Attachment, {
                    follow = true,
                    scale = 1,
                    amount = { 2, 5 },
                    from = { 1, 3 },
                    to = { 5, 7 },
                    height = { 6, 8 },
                    turns = { -1.23, -0.5 },
                    time = { 0.3, 0.76 }
                });
                light(p515.torso, Color3.fromRGB(255, 28, 28), 0.32, 11, 7, 5);
                push(p515, {
                    speed = 143,
                    over = 0.9,
                    time = 0.9,
                    fly = true,
                    way = behind,
                    force = Vector3.new(75000, 0, 75000)
                });
                shake(p515, 4.857667584940312, p515.root.Position, 0);
            end },
        { 18, function(p527) -- Line: 1910
                -- upvalues: emit (copy), inside (copy), Counter (copy)
                emit(inside(Counter.Stepback["#Glint"], p527.torso, 2));
            end }
    }
};
u6["Twin Dash"] = {
    last = 60,
    rows = {
        { 0, function(p528) -- Line: 1919
                -- upvalues: cf (copy), LocalPlayer (copy), u224 (ref), u192 (ref), push (copy), ahead (copy), Counter (copy), colourUnder (copy), place (copy), emit (copy), tween (copy), burst (copy), spiral (copy), darkFlash (copy), light (copy), sound (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy), destroyIn (copy), contrast (copy), shake (copy)
                local data = p528.data;
                local From = data.From;
                local To = data.To;

                if not (From and To) then
                    return;
                end;

                p528.line = From * cf(0, 0, -15);

                if p528.char == LocalPlayer.Character then
                    if u224 then
                        local v529 = u224;
                        u224 = nil;
                        v529.con:Disconnect();
                        v529.lock:Destroy();
                        v529.align:Destroy();
                        v529.point:Destroy();
                    end;

                    if u192 then
                        u192.con:Disconnect();
                        u192.body:Destroy();
                        u192 = nil;
                    end;

                    p528.root.CFrame = To;
                    p528.root.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    push(p528, {
                        speed = 23,
                        last = 23,
                        over = 1,
                        time = 2,
                        fly = true,
                        way = ahead,
                        force = Vector3.new(75000, 75000, 75000)
                    });
                end;

                local First = Counter.First.First;
                local line = p528.line;
                local v530 = colourUnder(p528.line.Position);
                local v531 = place(First, line, 4);
                emit(v531, v530);

                for _, descendant in ipairs(v531:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        tween(descendant, 0.1, "Sine", {
                            TimeScale = 0.1
                        });
                        task.delay(0.2, tween, descendant, 0.2, "Sine", {
                            TimeScale = 1
                        });
                    end;
                end;

                burst(Counter.First.Mesh.First, v531.Root);
                burst(Counter.First.Mesh.FirstSpread, v531.Dash);
                spiral(Counter.First.Trail, p528.line * cf(0, -3, 0), {
                    axis = "forward",
                    scale = 0.1,
                    amount = { 1, 2 },
                    from = { 3, 10 },
                    to = { 3, 10 },
                    height = { 20, 35 },
                    turns = { -1.4, -0.8 },
                    time = { 0.5, 1 }
                });
                darkFlash(p528.char);
                light(p528.torso, Color3.fromRGB(255, 28, 28), 0.5, 9, 7, 5);

                for _, v in ipairs(data.Hits) do
                    local v532;

                    if typeof(v) == "Instance" then
                        v532 = v:FindFirstChild("HumanoidRootPart");
                    else
                        v532 = false;
                    end;

                    if v532 then
                        sound("TwinCut", v532);
                        local Highlight = Instance.new("Highlight");
                        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                        Highlight.Adornee = v;
                        Highlight.FillColor = Color3_fromRGB_ret2;
                        Highlight.FillTransparency = 0.4;
                        Highlight.OutlineColor = Color3_new_ret;
                        Highlight.OutlineTransparency = 0;
                        Highlight.Parent = v;
                        local u533 = 0.3;
                        local u534 = "In";
                        local u535 = 0.3;
                        task.delay(0, function() -- Line: 333
                            -- upvalues: tween (ref), Highlight (copy), u533 (copy), u534 (copy), u535 (copy), destroyIn (ref)
                            tween(Highlight, u533, "Sine", {
                                FillTransparency = 1
                            }, u534);
                            tween(Highlight, u535, "Sine", {
                                OutlineTransparency = 1
                            }, u534);
                            destroyIn(Highlight, u535 + 0.05);
                        end);
                    end;
                end;

                if p528.char == LocalPlayer.Character or table.find(data.Hits or {}, LocalPlayer.Character) ~= nil then
                    contrast({
                        char = LocalPlayer.Character
                    }, 0.35, 0.125, 0.3, nil);
                end;

                shake(p528, 6.694214876033059, p528.root.Position, 0);

                if table.find(data.Hits or {}, LocalPlayer.Character) ~= nil and (LocalPlayer.Character == LocalPlayer.Character and shared.addshake) then
                    shared.addshake(6.694214876033059);
                end;
            end },
        { 18, function(u536) -- Line: 1960
                -- upvalues: Counter (copy), colourUnder (copy), place (copy), emit (copy), burst (copy), ring (copy), cf (copy), Random_new_ret (copy), mapRay (copy), light (copy), spiral (copy), upright (copy), destroyIn (copy), Kit (copy), groundColour (copy), toss (copy), push (copy), ahead (copy), LocalPlayer (copy), flash (copy), shake (copy)
                local line = u536.line;

                if not line then
                    return;
                end;

                local End = Counter.End.End;
                local v537 = colourUnder(line.Position);
                local v538 = place(End, line, 4);
                emit(v538, v537);
                burst(Counter.End.Mesh.End, line);
                burst(Counter.End.Mesh.EndSpread, v538.Dash);

                for i = 0, 5 do
                    ring(mapRay((line * cf(0, 0, Random_new_ret:NextNumber(-27, 27))).Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0)), 2, 1.3 ^ i * 4 * 0.6, 1.1 ^ i * 0.6);
                    local _ = i;
                end;

                light(v538.Root, Color3.fromRGB(255, 14, 14), 1, 22, 3, 13);
                local v539 = line * cf(0, -3, 0);
                spiral(Counter.End.TrailEnd, v539, {
                    axis = "forward",
                    scale = 0.1,
                    amount = { 2, 4 },
                    from = { 5, 15 },
                    to = { 8, 16 },
                    height = { 15, 65 },
                    turns = { -1.4, -0.8 },
                    time = { 0.5, 1.5 }
                });
                spiral(Counter.End.GlitchCubeTrail, v539, {
                    axis = "forward",
                    scale = 1.35,
                    shrink = 0,
                    glow = true,
                    amount = { 1, 2 },
                    from = { 1, 2 },
                    to = { 2, 8 },
                    height = { 10, 17 },
                    turns = { -1.4, -0.8 },
                    time = { 2, 3 }
                });
                spiral(Counter.End.GlitchCubeTrail, line * cf(0, -1, 13) * CFrame.Angles(0, -1.5707963267948966, 1.5707963267948966), {
                    scale = 4,
                    shrink = 0,
                    glow = true,
                    amount = { 3, 6 },
                    from = { 6, 16 },
                    to = { 9, 25 },
                    height = { 25, 80 },
                    turns = { -0.98, -0.32 },
                    time = { 0.5, 3 }
                });
                local v540 = upright(u536.root.CFrame);
                local Slide = Counter.End.Slide;
                local v541 = colourUnder(v540.Position);
                local workspace_Terrain = workspace.Terrain;
                local v542;

                if workspace_Terrain then
                    v542 = Slide:Clone();
                    v542.Parent = workspace_Terrain;
                    destroyIn(v542, 3.9);
                else
                    v542 = nil;
                end;

                v542.WorldCFrame = v540;
                emit(v542, v541);
                burst(Counter.End.Ring, v540);

                for _, v in ipairs({ "Right Arm", "Left Arm", "Right Leg", "Left Leg" }) do
                    local v543 = u536.char:FindFirstChild(v);

                    for _, v2 in ipairs(v543 and Kit.Twin.LimbTrails:GetChildren() or {}) do
                        if v2:IsA("Attachment") then
                            local v544;

                            if v543 then
                                v544 = v2:Clone();
                                v544.Parent = v543;
                                destroyIn(v544, 0.9);
                            else
                                v544 = nil;
                            end;

                            v544.Name = "Virus" .. v2.Name;
                        end;
                    end;

                    for _, v2 in ipairs(v543 and Kit.Twin.LimbTrails:GetChildren() or {}) do
                        if v2:IsA("Trail") then
                            local u545 = v2:Clone();
                            u545.Attachment0 = v543:FindFirstChild("Virusa1");
                            u545.Attachment1 = v543:FindFirstChild("Virusa2");
                            u545.Parent = v543;
                            task.delay(0.4, function() -- Line: 1992
                                -- upvalues: u545 (copy)
                                u545.Enabled = false;
                            end);
                            destroyIn(u545, 0.9);
                        end;
                    end;
                end;

                task.spawn(function() -- Line: 1999
                    -- upvalues: u536 (copy), mapRay (ref), Kit (ref), upright (ref), destroyIn (ref), emit (ref), groundColour (ref), toss (ref)
                    for i = 1, 6 do
                        if not u536.root.Parent then
                            return;
                        end;

                        local root = u536.root;

                        if not root.Parent or root.Parent:FindFirstChild("Ragdoll") ~= nil then
                            return;
                        end;

                        local v546 = mapRay(u536.root.Position, Vector3.new(0, -5, 0));
                        local v547;

                        if v546 then
                            local Smoke = Kit.Twin.Smoke;
                            local v548 = upright(u536.root.CFrame).Rotation + v546.Position + Vector3.new(0, 0.6, 0);
                            local workspace_Terrain2 = workspace.Terrain;
                            local v549;

                            if workspace_Terrain2 then
                                v549 = Smoke:Clone();
                                v549.Parent = workspace_Terrain2;
                                destroyIn(v549, 3);
                            else
                                v549 = nil;
                            end;

                            v549.WorldCFrame = v548;
                            emit(v549, nil);
                            v547 = i;

                            for _, descendant in ipairs(v549.Smoke:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Color = groundColour(v546);
                                end;
                            end;

                            toss(v546, 1, 0.25, 0.8, 22, 45, nil, 65, 1);
                        else
                            v547 = i;
                        end;

                        task.wait(0.0625);
                    end;
                end);
                push(u536, {
                    speed = 170,
                    over = 1.4,
                    time = 0.65,
                    fly = true,
                    free = true,
                    way = ahead,
                    force = Vector3.new(75000, 0, 75000)
                });

                if u536.char == LocalPlayer.Character or table.find(u536.data.Hits or {}, LocalPlayer.Character) ~= nil then
                    flash(LocalPlayer.Character, 0.1, 0.4, 0.3, Color3.fromRGB(255, 235, 235));
                end;

                shake(u536, 8.264462809917354, u536.root.Position, 0);

                if table.find(u536.data.Hits or {}, LocalPlayer.Character) ~= nil and (LocalPlayer.Character == LocalPlayer.Character and shared.addshake) then
                    shared.addshake(8.264462809917354);
                end;
            end }
    }
};
local CorruptedSpikes = Kit.Spikes.CorruptedSpikes;

local function away() -- Line: 2033
    local v550 = -workspace.CurrentCamera.CFrame.LookVector;

    if v550.Y < 0 then
        v550 = v550 * Vector3.new(1, 0, 1) or v550;
    end;

    return v550;
end;

u6["Corrupted Spikes"] = {
    last = 51,
    rows = {
        { 0, function(p551) -- Line: 2040
                -- upvalues: sound (copy), sendAim (copy)
                p551.sounds.SpikesCast = sound("SpikesCast", p551.root);
                sendAim(p551);
            end },
        { 8, function(p552) -- Line: 2044
                -- upvalues: LocalPlayer (copy), lookFlat (copy), CorruptedSpikes (copy), mapRay (copy), emit (copy), ground (copy), destroyIn (copy), beamKeys (copy), seq (copy), Color3_new_ret2 (copy), aim (copy), push (copy), away (copy), shake (copy)
                local root = p552.root;
                local v553 = p552.char == LocalPlayer.Character and workspace.CurrentCamera.CFrame.LookVector or root.CFrame.LookVector;
                local CFrame_lookAlong_ret = CFrame.lookAlong(root.Position, lookFlat(CFrame.lookAlong(Vector3.new(0, 0, 0), v553)));
                local v554 = CorruptedSpikes.Jump:Clone();
                v554:PivotTo(CFrame_lookAlong_ret);
                local v555 = mapRay(CFrame_lookAlong_ret.Position, Vector3.new(0, -8, 0));
                local v556 = v555 and v555.Position or CFrame_lookAlong_ret.Position - Vector3.new(0, 3, 0);
                local math_clamp_ret = math.clamp(-v553.Y, 0, 1);
                local math_asin_ret = math.asin(math_clamp_ret);
                local math_max_ret = math.max(0.6981317007977318, math_asin_ret);
                local v557 = -CFrame_lookAlong_ret.LookVector * math.cos(math_max_ret);
                local math_sin_ret = math.sin(math_max_ret);
                local v558 = v557 + Vector3.new(0, math_sin_ret, 0);
                v554.Hold.CFrame = CFrame.fromMatrix(v556 + v558 * 3.565, CFrame_lookAlong_ret.RightVector, v558);
                v554.Parent = workspace.Thrown;
                emit(v554, ground(CFrame_lookAlong_ret));
                destroyIn(v554, 2.5);
                local v559 = CorruptedSpikes["#Spin"];
                local torso = p552.torso;
                local v560;

                if torso then
                    v560 = v559:Clone();
                    v560.Parent = torso;
                    destroyIn(v560, 0.6);
                else
                    v560 = nil;
                end;

                emit(v560);
                beamKeys(v560, { { 0, 0, -4, 3 }, { 0.2, 0, -3, 3 }, { 0.33, 1, -0.5, 2 } });
                seq(p552.char, {
                    {
                        0,
                        Color3_new_ret2,
                        0.3,
                        Color3_new_ret2,
                        0.3
                    },
                    {
                        0.3,
                        Color3_new_ret2,
                        1,
                        Color3_new_ret2,
                        1
                    }
                });
                aim(p552, 0.1);
                push(p552, {
                    speed = 187,
                    over = 1.1,
                    time = 1.1,
                    fly = true,
                    way = away,
                    force = Vector3.new(95000, 95000, 95000)
                });
                shake(p552, 2.350780532598715, p552.root.Position, 0);
            end },
        { 30.5, function(p561) -- Line: 2066
                -- upvalues: CorruptedSpikes (copy), destroyIn (copy), emit (copy), seq (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), push (copy), behind (copy), LocalPlayer (copy), level (copy), flash (copy), Color3_fromRGB_ret3 (copy), shake (copy)
                local User = CorruptedSpikes.Hit.User;
                local CFrame2 = p561.root.CFrame;
                local workspace_Terrain = workspace.Terrain;
                local v562;

                if workspace_Terrain then
                    v562 = User:Clone();
                    v562.Parent = workspace_Terrain;
                    destroyIn(v562, 2);
                else
                    v562 = nil;
                end;

                v562.WorldCFrame = CFrame2;
                emit(v562, nil);
                seq(p561.char, {
                    {
                        0,
                        Color3_new_ret,
                        0,
                        Color3_fromRGB_ret,
                        0
                    },
                    {
                        0.35,
                        Color3_new_ret,
                        1,
                        Color3_fromRGB_ret,
                        1
                    }
                });
                push(p561, {
                    speed = 125,
                    over = 0.7,
                    time = 0.7,
                    lift = 15,
                    liftTime = 0.15,
                    fly = true,
                    way = behind,
                    force = Vector3.new(95000, 95000, 95000)
                });

                if p561.char == LocalPlayer.Character then
                    level();
                end;

                flash(p561.char, 0.05, 0.2, 0.2, Color3_fromRGB_ret3);
                shake(p561, 3.3149678604224064, p561.root.Position, 0);
            end }
    }
};

function u7.Spikes(p563) -- Line: 2080
    -- upvalues: sound (copy), LocalPlayer (copy), upright (copy), CorruptedSpikes (copy), colourUnder (copy), place (copy), emit (copy), burst (copy), seq (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), light (copy), flash (copy), Color3_fromRGB_ret3 (copy)
    local Hit = p563.Hit;
    local v564;

    if Hit then
        v564 = Hit:FindFirstChild("HumanoidRootPart");
    else
        v564 = Hit;
    end;

    if not v564 then
        return;
    end;

    sound(p563.Strong and "SpikesStrong" or "SpikesWeak", v564, p563.Char == LocalPlayer.Character);
    local v565 = upright(v564.CFrame);
    local Cuts = CorruptedSpikes.Hit.Cuts;
    local v566 = colourUnder(v565.Position);
    emit(place(Cuts, v565, 3.2), v566);
    burst(CorruptedSpikes.Hit.Mesh, v564);
    seq(Hit, {
        {
            0,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            0
        },
        {
            0.35,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        }
    });
    light(v564, Color3.fromRGB(255, 23, 23), 0.35, 11, 15, 4);
    flash(Hit, 0.05, 0.2, 0.2, Color3_fromRGB_ret3);

    if Hit == LocalPlayer.Character and shared.addshake then
        shared.addshake(3.3149678604224064);
    end;
end;

local Awaken = Kit.Awaken;
local Camera = Awaken.Camera;
local AwakenInitial = Awaken.VFX.AwakenInitial;
local Awaken2 = Awaken.VFX.Awaken;
local EndDoubleSlash = Awaken2.EndDoubleSlash;
local ScreenParticles = Awaken.VFX.ScreenParticles;
local Aura = Awaken.Cosmetics.Aura;
local Color3_fromRGB = Color3.fromRGB;
local u567 = Color3_fromRGB(255, 26, 26);
local u568 = Color3_fromRGB(255, 17, 17);
local u569 = {};
local u570 = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" };
local u571 = {
    A = {
        {
            0,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            0
        },
        {
            0.5,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        },
        {
            0.9,
            Color3_new_ret2,
            1,
            Color3_new_ret2,
            1
        }
    },
    B = {
        {
            0,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            0
        },
        {
            0.3,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        },
        {
            0.8,
            Color3_new_ret2,
            1,
            Color3_new_ret2,
            1
        }
    },
    C = {
        {
            0,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            0
        },
        {
            0.9,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        },
        {
            1.2,
            Color3_new_ret2,
            1,
            Color3_new_ret2,
            1
        }
    },
    D = {
        {
            0,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            0
        },
        {
            1,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            0
        },
        {
            1.2,
            Color3_new_ret2,
            1,
            Color3_new_ret2,
            1
        }
    },
    E = {
        {
            0,
            Color3_new_ret2,
            0,
            Color3_fromRGB_ret,
            0
        },
        {
            1,
            Color3_new_ret2,
            0,
            Color3_fromRGB_ret,
            0
        },
        {
            1.2,
            Color3_new_ret2,
            1,
            Color3_new_ret2,
            1
        }
    }
};

for i, v in pairs(require(Awaken2.DepthOfFieldKeyframes)) do
    table.insert(u569, { i, v });
end;

table.sort(u569, function(p572, p573) -- Line: 2121
    return p572[1] < p573[1];
end);
local u574 = nil;
local u575 = nil;
local u576 = nil;
local u577 = {};
local AssetService = game:GetService("AssetService");
local u578 = {};

local function meshPart(u579) -- Line: 2130
    -- upvalues: u578 (copy), AssetService (copy)
    local v580 = u578[u579];

    if not v580 then
        local v581;
        v581, v580 = pcall(function() -- Line: 2133
            -- upvalues: AssetService (ref), u579 (copy)
            return AssetService:CreateMeshPartAsync(Content.fromAssetId(u579), {
                RenderFidelity = Enum.RenderFidelity.Precise,
                CollisionFidelity = Enum.CollisionFidelity.Box
            });
        end);

        if not (v581 and v580) then
            return nil;
        end;

        u578[u579] = v580;
    end;

    return v580:Clone();
end;

local u582 = setmetatable({}, {
    __mode = "k"
});
local u583 = setmetatable({}, {
    __mode = "k"
});
local u584 = setmetatable({}, {
    __mode = "k"
});

local function CF(p585, p586, p587, p588, p589, p590) -- Line: 2148
    -- upvalues: cf (copy)
    local v591 = cf(p585, p586, p587);
    local math_rad_ret = math.rad(p588);
    local math_rad_ret2 = math.rad(p589);
    local math_rad_ret3 = math.rad(p590);

    return v591 * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3);
end;

local function watching(p592) -- Line: 2152
    -- upvalues: LocalPlayer (copy)
    local Target = p592.data.Target;
    local v593 = p592.char == LocalPlayer.Character;

    if not v593 then
        if Target == nil then
            v593 = false;
        else
            v593 = Target == LocalPlayer.Character;
        end;
    end;

    return v593;
end;

local function quake(p594) -- Line: 2157
    if shared.addshake then
        shared.addshake((math.min((p594 / 33) ^ 2 * 10, 10)));
    end;
end;

local function pulse(p595, u596, p597) -- Line: 2163
    if not p595 then
        return;
    end;

    for _, descendant in ipairs(p595:GetDescendants()) do
        local u598 = descendant:IsA("ParticleEmitter");

        if (u598 or descendant:IsA("Beam") and not p597) and not descendant:HasTag("MatchGround") then
            task.delay(descendant:GetAttribute("EmitDelay") or 0, function() -- Line: 2170
                -- upvalues: descendant (copy), u598 (copy), u596 (copy)
                if not descendant.Parent then
                    return;
                end;

                local Attribute = descendant:GetAttribute("EmitCount");

                if u598 and Attribute then
                    descendant:Emit(Attribute);
                end;

                local v599 = u598 and u596 or descendant:GetAttribute("EmitDuration");

                if v599 and v599 > 0 then
                    descendant.Enabled = true;
                    task.delay(v599, function() -- Line: 2181
                        -- upvalues: descendant (ref)
                        descendant.Enabled = false;
                    end);
                end;
            end);
        end;
    end;
end;

local function soil(p600, p601) -- Line: 2190
    -- upvalues: colourUnder (copy)
    local v602 = p600:FindFirstChild("Main") or p600;
    local Smoke = v602:FindFirstChild("Smoke");

    return colourUnder((Smoke and Smoke.WorldPosition or (v602:IsA("BasePart") and v602.Position or p600:GetPivot().Position)) + Vector3.new(0, p601, 0));
end;

local function bladePart(p603, p604, p605) -- Line: 2197
    local v606 = p603:FindFirstChild("#VIRABLADES");

    if v606 then
        v606 = v606:FindFirstChild(p604);
    end;

    if v606 then
        v606 = v606:FindFirstChild(p605);
    end;

    return v606;
end;

local function glint(p607, p608, p609, p610) -- Line: 2203
    -- upvalues: emit (copy), inside (copy)
    local v611 = p608:FindFirstChild("#VIRABLADES");

    if v611 then
        v611 = v611:FindFirstChild(p609);
    end;

    if v611 then
        v611 = v611:FindFirstChild("Blade1");
    end;

    if v611 and v611.Transparency < 1 then
        emit(inside(p607, v611, p610));
    end;
end;

local function hlSeq(p612, p613) -- Line: 2210
    -- upvalues: seq (copy), u571 (copy)
    if typeof(p612) == "Instance" and p612.Parent then
        seq(p612, u571[p613]);
    end;
end;

local function lamp(p614, p615, p616, p617, p618, p619, p620) -- Line: 2216
    -- upvalues: tween (copy), destroyIn (copy)
    if not p614 then
        return;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = p615;
    PointLight.Range = p617;
    PointLight.Brightness = math.min(p619, 40);
    PointLight.Shadows = p620 == true;
    PointLight.Parent = p614;
    tween(PointLight, p616, "Sine", {
        Brightness = 0,
        Range = p618
    });
    destroyIn(PointLight, p616);
end;

local function spotlight(p621, p622, p623, p624, p625, p626, p627, p628) -- Line: 2230
    -- upvalues: tween (copy), destroyIn (copy)
    if not p621 then
        return;
    end;

    local SpotLight = Instance.new("SpotLight");
    SpotLight.Color = p622;
    SpotLight.Range = p624[1];
    SpotLight.Brightness = math.min(p625[1], 40);
    SpotLight.Angle = p626[1];
    SpotLight.Face = Enum.NormalId[p627];
    SpotLight.Shadows = p628 == true;
    SpotLight.Parent = p621;
    tween(SpotLight, p623, "Sine", {
        Range = p624[2],
        Brightness = math.min(p625[2], 40),
        Angle = p626[2]
    });
    destroyIn(SpotLight, p623);
end;

local function torsoOf(p629) -- Line: 2246
    return typeof(p629) == "Instance" and p629:FindFirstChild("Torso") or nil;
end;

local function handles(p630) -- Line: 2250
    local v631 = {};

    for _, descendant in ipairs(p630:GetDescendants()) do
        local v632 = descendant:IsA("Accessory") and descendant:FindFirstChild("Handle");

        if v632 and v632:IsA("BasePart") then
            table.insert(v631, v632);
        end;
    end;

    return v631;
end;

local function swing(p633, p634, p635) -- Line: 2261
    -- upvalues: tween (copy)
    if p633 then
        tween(p633, p635, "Quad", {
            CFrame = p633.CFrame * p634
        });
    end;
end;

local function stick(u636, u637, p638) -- Line: 2267
    -- upvalues: RunService (copy), upright (copy)
    local u639 = RunService.Heartbeat:Connect(function() -- Line: 2268
        -- upvalues: u636 (copy), u637 (copy), upright (ref)
        if u636.Parent and u637.Parent then
            u636:PivotTo(upright(u637.CFrame));
        end;
    end);
    task.delay(p638, function() -- Line: 2273
        -- upvalues: u639 (copy)
        u639:Disconnect();
    end);
end;

local function anchorOn(u640) -- Line: 2278
    -- upvalues: upright (copy), RunService (copy)
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.CFrame = upright(u640.CFrame);
    Part.Parent = workspace.Thrown;
    local u641 = RunService.Heartbeat:Connect(function() -- Line: 2288
        -- upvalues: u640 (copy), Part (copy), upright (ref)
        if u640.Parent then
            Part.CFrame = upright(u640.CFrame);
        end;
    end);
    task.delay(4, function() -- Line: 2293
        -- upvalues: u641 (copy), Part (copy)
        u641:Disconnect();
        Part:Destroy();
    end);

    return Part;
end;

local function beamSeq(u642, p643) -- Line: 2300
    -- upvalues: RunService (copy)
    if not u642 then
        return;
    end;

    local v644 = {};
    local u645 = {};

    for i, v in ipairs(p643) do
        local v646 = {
            time = v[1],
            tr = v[2],
            sp = v[3],
            w0 = v[4],
            w1 = v[5]
        };

        for i2, v2 in pairs(v644) do
            if v646[i2] == nil then
                v646[i2] = v2;
            end;
        end;

        u645[i] = v646;
        v644 = v646;
    end;

    local u647 = {};

    for _, descendant in ipairs(u642:GetDescendants()) do
        if descendant:IsA("Beam") then
            table.insert(u647, {
                beam = descendant,
                base = descendant.Transparency
            });
        end;
    end;

    local os_clock_ret = os.clock();
    local u648 = nil;

    local function v658() -- Line: 2323
        -- upvalues: os_clock_ret (copy), u645 (copy), u647 (copy), u642 (copy), u648 (ref)
        local v649 = os.clock() - os_clock_ret;
        local u650 = u645[#u645];
        local u651 = u645[#u645];

        for i = 2, #u645 do
            if v649 < u645[i].time then
                u650 = u645[i - 1];
                u651 = u645[i];
                break;
            end;

            local _ = i;
        end;

        local u652 = u650 == u651 and 1 or 1 - (1 - math.min((v649 - u650.time) / (u651.time - u650.time), 1)) ^ 2;

        local function mix(p653) -- Line: 2333
            -- upvalues: u650 (ref), u651 (ref), u652 (copy)
            local v654 = u650[p653];
            local v655 = u651[p653];

            if v654 == nil then
                return v655;
            end;

            if v655 == nil then
                return v654;
            end;

            return v654 + (v655 - v654) * u652;
        end;

        local tr = u650.tr;
        local tr2 = u651.tr;

        if tr == nil then
            tr = tr2;
        elseif tr2 ~= nil then
            tr = tr + (tr2 - tr) * u652;
        end;

        local sp = u650.sp;
        local sp2 = u651.sp;

        if sp == nil then
            sp = sp2;
        elseif sp2 ~= nil then
            sp = sp + (sp2 - sp) * u652;
        end;

        local w0 = u650.w0;
        local w02 = u651.w0;

        if w0 == nil then
            w0 = w02;
        elseif w02 ~= nil then
            w0 = w0 + (w02 - w0) * u652;
        end;

        local w1 = u650.w1;
        local w12 = u651.w1;

        if w1 == nil then
            w1 = w12;
        elseif w12 ~= nil then
            w1 = w1 + (w12 - w1) * u652;
        end;

        for _, v in ipairs(u647) do
            if v.beam.Parent then
                local v656;

                if tr then
                    v656 = v;
                    local v657 = {};

                    for _, v2 in ipairs(v.base.Keypoints) do
                        table.insert(v657, NumberSequenceKeypoint.new(v2.Time, 1 - (1 - v2.Value) * (1 - tr)));
                    end;

                    v656.beam.Transparency = NumberSequence.new(v657);
                else
                    v656 = v;
                end;

                v656.beam.Enabled = true;

                if sp then
                    v656.beam.TextureSpeed = sp;
                end;

                if w0 then
                    v656.beam.Width0 = w0;
                end;

                if w1 then
                    v656.beam.Width1 = w1;
                end;
            end;
        end;

        if u650 == u651 or not u642.Parent then
            u648:Disconnect();
        end;
    end;

    u648 = RunService.PreRender:Connect(v658);
    v658();
end;

local function slow(p659, p660, p661, p662, u663) -- Line: 2372
    -- upvalues: tween (copy)
    for _, descendant in ipairs(p659:GetDescendants()) do
        local v664 = nil;
        local u665 = nil;

        if descendant:IsA("ParticleEmitter") then
            u665 = {
                TimeScale = descendant.TimeScale
            };
            v664 = {
                TimeScale = p661
            };
        elseif descendant:IsA("Beam") then
            v664 = {
                TextureSpeed = descendant.TextureSpeed * p661
            };
            u665 = {
                TextureSpeed = descendant.TextureSpeed
            };
        end;

        if v664 then
            tween(descendant, p660, "Sine", v664);
            task.delay(p662, function() -- Line: 2382
                -- upvalues: descendant (copy), tween (ref), u663 (copy), u665 (ref)
                if descendant.Parent then
                    tween(descendant, u663, "Sine", u665);
                end;
            end);
        end;
    end;
end;

local function whiteFlash(u666) -- Line: 2391
    -- upvalues: Color3_new_ret2 (copy), LocalPlayer (copy), tween (copy), destroyIn (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "VirusAwakenFlash";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 50;
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3_new_ret2;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = LocalPlayer.PlayerGui;
    tween(Frame, 0.06, "Sine", {
        BackgroundTransparency = 0.5
    });
    task.delay(0.06, function() -- Line: 2405
        -- upvalues: tween (ref), Frame (copy), u666 (copy)
        tween(Frame, u666, "Exponential", {
            BackgroundTransparency = 1
        });
    end);
    destroyIn(ScreenGui, u666 + 0.1);
end;

local function grade(p667, p668, p669, p670, p671, p672) -- Line: 2411
    -- upvalues: tween (copy), Color3_new_ret2 (copy), destroyIn (copy)
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Parent = workspace.CurrentCamera;
    local math_max_ret = math.max(p667, 0.08);
    local math_max_ret2 = math.max(p668, 0.15);
    tween(ColorCorrectionEffect, math_max_ret, "Sine", {
        TintColor = p669,
        Brightness = math.clamp(p670, -0.3, 0.3),
        Saturation = math.clamp(p671, -1, 0.5),
        Contrast = math.min(p672, 0.5)
    });
    task.delay(math_max_ret, function() -- Line: 2421
        -- upvalues: tween (ref), ColorCorrectionEffect (copy), math_max_ret2 (ref), Color3_new_ret2 (ref)
        tween(ColorCorrectionEffect, math_max_ret2, "Sine", {
            Brightness = 0,
            Saturation = 0,
            Contrast = 0,
            TintColor = Color3_new_ret2
        });
    end);
    destroyIn(ColorCorrectionEffect, math_max_ret + math_max_ret2 + 0.1);
end;

local function ambience(p673, p674, u675, p676) -- Line: 2427
    -- upvalues: u575 (ref), Lighting (copy), tween (copy)
    if u575 then
        u575.stop();
    end;

    local u677 = {
        saved = {},
        tweens = {}
    };

    for i in pairs(p676) do
        u677.saved[i] = Lighting[i];
    end;

    function u677.stop() -- Line: 2435
        -- upvalues: u677 (copy), Lighting (ref), u575 (ref)
        if u677.done then
            return;
        end;

        u677.done = true;

        for _, v in ipairs(u677.tweens) do
            v:Cancel();
        end;

        for i, v in pairs(u677.saved) do
            Lighting[i] = v;
        end;

        if u575 == u677 then
            u575 = nil;
        end;
    end;

    u575 = u677;
    table.insert(u677.tweens, tween(Lighting, p673, "Sine", p676));
    task.delay(p673 + p674, function() -- Line: 2452
        -- upvalues: u677 (copy), tween (ref), Lighting (ref), u675 (copy)
        if u677.done then
            return;
        end;

        table.insert(u677.tweens, tween(Lighting, u675, "Sine", u677.saved));
        task.delay(u675, u677.stop);
    end);
end;

local function userFlash(p678, p679, p680, p681) -- Line: 2461
    -- upvalues: u583 (copy), Color3_fromRGB_ret (copy), LocalPlayer (copy), tween (copy), destroyIn (copy)
    local v682 = u583[p678.char];

    if v682 then
        v682:Destroy();
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = p679;
    Highlight.OutlineColor = Color3_fromRGB_ret;
    Highlight.FillTransparency = 0;
    Highlight.OutlineTransparency = 0;
    local Target = p678.data.Target;
    local v683 = p678.char == LocalPlayer.Character;

    if not v683 then
        if Target == nil then
            v683 = false;
        else
            v683 = Target == LocalPlayer.Character;
        end;
    end;

    Highlight.DepthMode = v683 and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded;
    Highlight.Parent = p678.char;
    u583[p678.char] = Highlight;
    tween(Highlight, p680, "Exponential", {
        FillTransparency = 1,
        OutlineTransparency = 1
    });
    destroyIn(Highlight, p681);
end;

local function bodyFlicker(p684) -- Line: 2478
    -- upvalues: u584 (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), Random_new_ret (copy)
    local v685 = u584[p684];

    if v685 then
        v685:Destroy();
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = p684;
    Highlight.FillColor = Color3_new_ret;
    Highlight.FillTransparency = 0;
    Highlight.OutlineColor = Color3_fromRGB_ret;
    Highlight.OutlineTransparency = 0;
    Highlight.Parent = p684;
    u584[p684] = Highlight;
    task.spawn(function() -- Line: 2485
        -- upvalues: Highlight (copy), Random_new_ret (ref), Color3_fromRGB_ret (ref), Color3_new_ret (ref)
        local os_clock_ret = os.clock();

        while Highlight.Parent and os.clock() - os_clock_ret < 0.5 do
            local v686 = Random_new_ret:NextInteger(1, 4) == 1 and 1 or (os.clock() - os_clock_ret) / 0.5;
            Highlight.FillTransparency = v686;
            Highlight.OutlineTransparency = v686;
            Highlight.FillColor = Random_new_ret:NextInteger(1, 3) == 1 and Color3_fromRGB_ret or Color3_new_ret;
            Highlight.OutlineColor = Random_new_ret:NextInteger(1, 3) == 1 and Color3_new_ret or Color3_fromRGB_ret;
            task.wait(Random_new_ret:NextNumber(0.02, 0.05));
        end;

        Highlight:Destroy();
    end);
end;

local function glowRise(p687) -- Line: 2499
    -- upvalues: Color3_new_ret2 (copy), Color3_fromRGB_ret (copy), tween (copy), destroyIn (copy)
    local Highlight = Instance.new("Highlight");
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = p687;
    Highlight.FillColor = Color3_new_ret2;
    Highlight.FillTransparency = 1;
    Highlight.OutlineColor = Color3_fromRGB_ret;
    Highlight.OutlineTransparency = 1;
    Highlight.Parent = p687;
    tween(Highlight, 0.6, "Exponential", {
        FillTransparency = 0.185,
        OutlineTransparency = 0
    });
    task.delay(0.2, function() -- Line: 2502
        -- upvalues: tween (ref), Highlight (copy)
        tween(Highlight, 0.45, "Exponential", {
            FillTransparency = 1,
            OutlineTransparency = 1
        });
    end);
    destroyIn(Highlight, 1.2);
end;

local function bladeFlicker(p688, p689) -- Line: 2508
    -- upvalues: u582 (copy), Random_new_ret (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), Color3_new_ret2 (copy)
    local u690 = p688:FindFirstChild("#VIRABLADES");

    if u690 then
        u690 = u690:FindFirstChild(p689);
    end;

    if u690 then
        u690 = u690:FindFirstChild("Blade1");
    end;

    local u691 = p688:FindFirstChild("#VIRABLADES");

    if u691 then
        u691 = u691:FindFirstChild(p689);
    end;

    if u691 then
        u691 = u691:FindFirstChild("Blade2");
    end;

    if not (u690 and (u691 and u690.Transparency < 1)) then
        return;
    end;

    local u692 = { u690, u691 };
    local u693 = {};

    for i, v in ipairs(u692) do
        u582[v] = u582[v] or {
            Size = v.Size,
            Color = v.Color,
            Material = v.Material
        };
        u693[i] = v.Transparency;
    end;

    local function restore() -- Line: 2519
        -- upvalues: u692 (copy), u582 (ref), u693 (copy)
        for i, v in ipairs(u692) do
            local v694 = u582[v];
            local Color = v694.Color;
            local Material = v694.Material;
            local v695 = u693[i];
            v.Size = v694.Size;
            v.Color = Color;
            v.Material = Material;
            v.Transparency = v695;
        end;
    end;

    restore();
    task.spawn(function() -- Line: 2526
        -- upvalues: u690 (copy), u691 (copy), Random_new_ret (ref), u582 (ref), Color3_fromRGB_ret (ref), Color3_new_ret (ref), Color3_new_ret2 (ref), restore (copy)
        local os_clock_ret = os.clock();

        while u690.Parent and (u691.Parent and os.clock() - os_clock_ret < 0.9) do
            local v696 = (os.clock() - os_clock_ret) / 0.7;
            local v697 = math.min(v696, 1) * 0.7 + 1;
            local v698 = v697 * Random_new_ret:NextNumber(0.9, 1.35);
            local v699 = v697 * Random_new_ret:NextNumber(0.9, 1.5);
            local v700 = v697 * Random_new_ret:NextNumber(0.8, 2);
            local Vector3_new_ret = Vector3.new(v698, v699, v700);
            u690.Size = u582[u690].Size * Vector3_new_ret;
            u691.Size = u582[u691].Size * Vector3_new_ret;
            u690.Color = Random_new_ret:NextInteger(1, 3) == 3 and Color3_fromRGB_ret or Color3_new_ret;
            u691.Material = Enum.Material.Neon;
            u691.Color = ({ Color3_fromRGB_ret, Color3_new_ret2, Color3_new_ret })[Random_new_ret:NextInteger(1, 3)];
            u691.Transparency = Random_new_ret:NextInteger(1, 6) == 1 and (Random_new_ret:NextNumber(0.4, 0.8) or 0) or 0;
            task.wait(Random_new_ret:NextNumber(0.008, 0.03));
        end;

        restore();
    end);
end;

local function jets(p701, p702, p703, p704) -- Line: 2543
    -- upvalues: pulse (copy), Awaken2 (copy), destroyIn (copy)
    for _, v in ipairs({ "Right", "Left" }) do
        local v705 = p701.char:FindFirstChild(v .. " Leg");
        local v706;

        if v705 then
            local v707 = Awaken2[p702 .. string.sub(v, 1, 1)];

            if v705 then
                v706 = v707:Clone();
                v706.Parent = v705;
                destroyIn(v706, p704);
            else
                v706 = nil;
            end;
        else
            v706 = v705;
        end;

        pulse(v706, p703);
    end;
end;

local function audio(p708, p709, p710) -- Line: 2550
    -- upvalues: u3 (copy), SoundService (copy)
    local shared_sfx_ret = shared.sfx({
        RollOffMinDistance = 17,
        RollOffMaxDistance = 2000,
        SoundId = "rbxassetid://" .. u3[p708][1],
        Volume = u3[p708][2] * (p710 or 1),
        Parent = p709 or SoundService,
        RollOffMode = Enum.RollOffMode.InverseTapered
    });
    shared_sfx_ret:Play();

    return shared_sfx_ret;
end;

local function theme(p711, p712) -- Line: 2563
    -- upvalues: audio (copy), CollectionService (copy)
    local v713 = audio("AwakenTheme", p711, p712);
    CollectionService:AddTag(v713, "UltimateMusic");

    return v713;
end;

local function rebase(p714, p715, p716) -- Line: 2569
    -- upvalues: u3 (copy), tween (copy)
    local Attribute = p714:GetAttribute("UltMusicBase");
    local v717 = Attribute and Attribute > 0 and (p714.Volume / Attribute or 1) or 1;
    local v718 = u3.AwakenTheme[2] * p715;
    p714:SetAttribute("UltMusicBase", v718);
    tween(p714, p716, "Sine", {
        Volume = v718 * v717
    });
end;

local function fadeAway(p719, p720) -- Line: 2577
    -- upvalues: tween (copy), destroyIn (copy)
    if p719.Parent then
        tween(p719, p720, "Sine", {
            Volume = 0
        });
        destroyIn(p719, p720 + 0.05);
    end;
end;

local function holdSong(u721, u722) -- Line: 2584
    -- upvalues: tween (copy), destroyIn (copy)
    local v723 = u722:FindFirstChildOfClass("Humanoid");
    local u724 = {};

    local function drop() -- Line: 2587
        -- upvalues: u724 (copy), u721 (copy), tween (ref), destroyIn (ref)
        for _, v in ipairs(u724) do
            v:Disconnect();
        end;

        local v725 = u721;

        if v725.Parent then
            tween(v725, 0.5, "Sine", {
                Volume = 0
            });
            destroyIn(v725, 0.55);
        end;
    end;

    if v723 then
        table.insert(u724, v723.Died:Connect(drop));
    end;

    table.insert(u724, u722.AncestryChanged:Connect(function() -- Line: 2596
        -- upvalues: u722 (copy), u724 (copy), u721 (copy), tween (ref), destroyIn (ref)
        if not u722:IsDescendantOf(workspace) then
            for _, v in ipairs(u724) do
                v:Disconnect();
            end;

            local v726 = u721;

            if v726.Parent then
                tween(v726, 0.5, "Sine", {
                    Volume = 0
                });
                destroyIn(v726, 0.55);
            end;
        end;
    end));
    u721.Destroying:Once(function() -- Line: 2601
        -- upvalues: u724 (copy)
        for _, v in ipairs(u724) do
            v:Disconnect();
        end;
    end);
end;

local function depthAt(p727) -- Line: 2608
    -- upvalues: u569 (copy)
    local v728 = u569[1];
    local v729 = u569[#u569];

    if p727 <= v728[1] then
        return v728[2];
    end;

    if v729[1] <= p727 then
        return v729[2];
    end;

    for i = 2, #u569 do
        local v730 = u569[i];

        if p727 <= v730[1] then
            local v731 = u569[i - 1];
            local v732 = (p727 - v731[1]) / (v730[1] - v731[1]);
            local v733 = {};

            for i2, v in pairs(v731[2]) do
                v733[i2] = v + (v730[2][i2] - v) * v732;
            end;

            return v733;
        end;

        local _ = i;
    end;

    return v729[2];
end;

local function playOn(p734, p735) -- Line: 2630
    local v736 = p734:FindFirstChildWhichIsA("Animator", true);
    local Animation = Instance.new("Animation");
    Animation.AnimationId = "rbxassetid://" .. p735;
    local v737 = v736:LoadAnimation(Animation);
    v737.Priority = Enum.AnimationPriority.Action4;
    v737.Looped = false;
    v737:Play(0);

    return v737;
end;

local function easeBack(u738, u739, u740, u741) -- Line: 2641
    -- upvalues: u576 (ref), RunService (copy)
    if u576 then
        u576();
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local os_clock_ret = os.clock();
    local CFrame2 = workspace_CurrentCamera.CFrame;

    local function stop() -- Line: 2649
        -- upvalues: RunService (ref), u576 (ref), stop (copy)
        RunService:UnbindFromRenderStep("VirusAwakenEaseA");
        RunService:UnbindFromRenderStep("VirusAwakenEaseB");

        if u576 == stop then
            u576 = nil;
        end;
    end;

    u576 = stop;
    RunService:BindToRenderStep("VirusAwakenEaseA", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 2657
        -- upvalues: workspace_CurrentCamera (copy), CFrame2 (ref)
        if workspace_CurrentCamera.CameraType == Enum.CameraType.Custom then
            workspace_CurrentCamera.CFrame = CFrame2;
        end;
    end);
    RunService:BindToRenderStep("VirusAwakenEaseB", Enum.RenderPriority.Camera.Value + 1, function() -- Line: 2662
        -- upvalues: os_clock_ret (copy), u741 (copy), workspace_CurrentCamera (copy), u740 (copy), RunService (ref), u576 (ref), stop (copy), CFrame2 (ref), u738 (copy), u739 (copy)
        local v742 = (os.clock() - os_clock_ret) / u741;

        if v742 >= 1 or workspace_CurrentCamera.CameraType ~= Enum.CameraType.Custom then
            workspace_CurrentCamera.FieldOfView = u740;
            RunService:UnbindFromRenderStep("VirusAwakenEaseA");
            RunService:UnbindFromRenderStep("VirusAwakenEaseB");

            if u576 == stop then
                u576 = nil;
            end;

            return;
        end;

        CFrame2 = workspace_CurrentCamera.CFrame;
        local v743 = v742 >= 1 and 1 or 1 - 2 ^ (-10 * v742);
        workspace_CurrentCamera.CFrame = u738:Lerp(CFrame2, v743);
        workspace_CurrentCamera.FieldOfView = u739 + (u740 - u739) * v743;
    end);
end;

local function sceneOn(u744) -- Line: 2676
    -- upvalues: u574 (ref), Camera (copy), cf (copy), LocalPlayer (copy), RunService (copy), u575 (ref), quiet (copy), easeBack (copy), depthAt (copy)
    if u574 then
        u574.stop("snap");
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local root = u744.root;
    local u745 = {
        jig = Vector3.new(0, 0, 0),
        cast = u744,
        glued = {},
        hidden = {},
        started = os.clock(),
        from = workspace_CurrentCamera.CFrame,
        fromFov = workspace_CurrentCamera.FieldOfView,
        view = workspace_CurrentCamera.CFrame,
        rig = Camera.CameraRig:Clone(),
        fov = Camera.FOVRig:Clone()
    };
    u745.rig.HumanoidRootPart.Anchored = true;
    u745.fov.HumanoidRootPart.Anchored = true;
    u745.rig.HumanoidRootPart.CFrame = root.CFrame * cf(0, 1.5, 0);
    u745.fov.HumanoidRootPart.CFrame = cf(99999, 0, 99999);
    u745.rig.Parent = workspace.Thrown;
    u745.fov.Parent = workspace.Thrown;
    u745.motor = u745.rig:FindFirstChildWhichIsA("Motor6D", true);
    u745.fovMotor = u745.fov:FindFirstChildWhichIsA("Motor6D", true);
    local v746 = u745.rig:FindFirstChildWhichIsA("Animator", true);
    local Animation = Instance.new("Animation");
    Animation.AnimationId = "rbxassetid://" .. 93179569660602;
    local v747 = v746:LoadAnimation(Animation);
    v747.Priority = Enum.AnimationPriority.Action4;
    v747.Looped = false;
    v747:Play(0);
    u745.track = v747;
    local v748 = u745.fov:FindFirstChildWhichIsA("Animator", true);
    local Animation2 = Instance.new("Animation");
    Animation2.AnimationId = "rbxassetid://" .. 122527332269417;
    local v749 = v748:LoadAnimation(Animation2);
    v749.Priority = Enum.AnimationPriority.Action4;
    v749.Looped = false;
    v749:Play(0);
    u745.fovTrack = v749;
    u745.depth = Instance.new("DepthOfFieldEffect");
    u745.depth.Parent = workspace_CurrentCamera;
    u745.mode = LocalPlayer:GetAttribute("cameramode");
    LocalPlayer:SetAttribute("cameramode", true);
    u574 = u745;

    function u745.stop(p750, p751) -- Line: 2702
        -- upvalues: u745 (copy), u574 (ref), RunService (ref), u575 (ref), LocalPlayer (ref), quiet (ref), u744 (copy), workspace_CurrentCamera (copy), easeBack (ref)
        if u745.done then
            return;
        end;

        u745.done = true;

        if u574 == u745 then
            u574 = nil;
        end;

        RunService:UnbindFromRenderStep("VirusAwakenCamera");

        if u745.head then
            u745.head();
        end;

        u745.rig:Destroy();
        u745.fov:Destroy();
        u745.depth:Destroy();

        if u575 then
            u575.stop();
        end;

        LocalPlayer:SetAttribute("cameramode", u745.mode);

        if not p751 then
            quiet(u744, "AwakenCutscene", 0.25);
            quiet(u744, "AwakenTheme", 0.25);
        end;

        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;

        if p751 then
            workspace_CurrentCamera.CFrame = p751;
        end;

        local v752 = LocalPlayer:GetAttribute("S_FOV") or 70;

        if p750 == "ease" then
            easeBack(u745.view, workspace_CurrentCamera.FieldOfView, v752, 1.3);

            return;
        end;

        workspace_CurrentCamera.FieldOfView = v752;
    end;

    function u745.step(p753) -- Line: 2737
        -- upvalues: u745 (copy), root (copy), u744 (copy), LocalPlayer (ref), cf (ref), workspace_CurrentCamera (copy), depthAt (ref)
        local v754 = os.clock() - u745.started;

        if not (root.Parent and (u745.motor and (v754 <= 13 and (u745.track.Length ~= 0 or v754 <= 1.5))) and (u745.track.Length <= 0 or u745.track.IsPlaying)) then
            u745.stop(u744.char == LocalPlayer.Character and "ease" or "snap");

            return;
        end;

        local v755 = root.CFrame * cf(0, 1.5, 0);
        u745.rig.HumanoidRootPart.CFrame = v755;
        local v756 = shared.shakes or { 0, 0, 0 };
        u745.jig = u745.jig:Lerp(Vector3.new(v756[1] or 0, v756[2] or 0, v756[3] or 0), 1 - 0.89 ^ (p753 * 60));
        local v757 = v755 * u745.motor.C0 * u745.motor.Transform * cf(u745.jig * 0.3);
        local v758 = u745.fovMotor and (u745.fovMotor.C0 * u745.fovMotor.Transform * u745.fovMotor.C1:Inverse()).Position.Y or 40;
        local v759 = v754 / 0.4;
        local v760 = v759 >= 1 and 1 or 1 - 2 ^ (-10 * v759);
        u745.view = u745.from:Lerp(v757, v760);
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        workspace_CurrentCamera.CFrame = u745.view;
        workspace_CurrentCamera.FieldOfView = u745.fromFov + (math.clamp(v758 < 1 and 40 or v758, 1, 120) - u745.fromFov) * v760;
        local v761 = depthAt(u745.track.TimePosition * 60);
        u745.depth.FocusDistance = math.max(v761.FocusDistance, 0);
        u745.depth.InFocusRadius = v761.InFocusRadius;
        u745.depth.FarIntensity = v761.FarIntensity;
        u745.depth.NearIntensity = v761.NearIntensity;

        for i, v in pairs(u745.glued) do
            if i.Parent then
                i.WorldCFrame = u745.view * v;
            else
                u745.glued[i] = nil;
            end;
        end;

        for i in pairs(u745.hidden) do
            i.LocalTransparencyModifier = 1;
        end;
    end;

    RunService:BindToRenderStep("VirusAwakenCamera", Enum.RenderPriority.Camera.Value + 1, u745.step);

    return u745;
end;

local function squashScale(p762) -- Line: 2780
    return p762 < 0 and 1 - p762 or 1 / (1 + p762);
end;

local function fitScreen(p763, p764) -- Line: 2784
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local ViewportSize = workspace_CurrentCamera.ViewportSize;

    if ViewportSize.Y < 1 then
        return;
    end;

    local v765 = ViewportSize.X / ViewportSize.Y / 1.7777777777777777;

    if v765 < 1.01 then
        return;
    end;

    local v766 = -p764.Position.Z;
    local v767 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
    local math_tan_ret = math.tan(v767);
    local v768 = v766 * math_tan_ret * 0.9;
    local v769 = v768 * 1.7777777777777777;
    local math_sqrt_ret = math.sqrt(v765);
    local v770 = p763.WorldCFrame * p764:Inverse();

    for _, descendant in ipairs(p763:GetDescendants()) do
        if descendant:IsA("Beam") and (descendant.FaceCamera and (descendant.LightEmission <= 0 and (descendant.Attachment0 and descendant.Attachment1))) then
            local v771 = v770:PointToObjectSpace(descendant.Attachment0.WorldPosition);
            local v772 = v770:PointToObjectSpace(descendant.Attachment1.WorldPosition);
            local v773 = -(v771.Z + v772.Z) / 2;

            if v773 > 0 and (math.abs(v772.X - v771.X) < math.abs(v772.Y - v771.Y) * 0.2 and math.min(descendant.Width0, descendant.Width1) >= 2 * v773 * math_tan_ret * 1.7777777777777777 * 0.9) then
                descendant.Width0 = descendant.Width0 * v765;
                descendant.Width1 = descendant.Width1 * v765;
            end;
        elseif v766 > 0.05 and (descendant:IsA("ParticleEmitter") and (descendant.Orientation == Enum.ParticleOrientation.FacingCamera and (descendant.LightEmission <= 0 and descendant.Rotation.Min == descendant.Rotation.Max))) then
            local math_rad_ret = math.rad(descendant.Rotation.Min);
            local math_cos_ret = math.cos(math_rad_ret);

            if math.abs(math_cos_ret) > 0.999 and (descendant.RotSpeed.Min == 0 and descendant.RotSpeed.Max == 0) then
                local v774 = descendant;
                local v775 = 0;

                for _, v in ipairs(descendant.Size.Keypoints) do
                    v775 = math.max(v775, v.Value);
                end;

                local Value = v774.Squash.Keypoints[1].Value;
                local v776 = Value < 0 and 1 - Value or 1 / (1 + Value);

                if v769 <= v775 * v776 and v768 <= v775 / v776 then
                    local v777 = {};
                    local v778 = {};

                    for _, v in ipairs(v774.Size.Keypoints) do
                        table.insert(v777, NumberSequenceKeypoint.new(v.Time, v.Value * math_sqrt_ret, v.Envelope * math_sqrt_ret));
                    end;

                    for _, v in ipairs(v774.Squash.Keypoints) do
                        local Value2 = v.Value;
                        local v779 = (Value2 < 0 and 1 - Value2 or 1 / (1 + Value2)) * math_sqrt_ret;
                        table.insert(v778, NumberSequenceKeypoint.new(v.Time, v779 >= 1 and 1 - v779 or 1 / v779 - 1, v.Envelope));
                    end;

                    v774.Size = NumberSequence.new(v777);
                    v774.Squash = NumberSequence.new(v778);
                end;
            end;
        end;
    end;
end;

local function glue(p780, p781, p782) -- Line: 2831
    -- upvalues: u574 (ref), fitScreen (copy), pulse (copy), emit (copy), destroyIn (copy)
    local v783 = u574;

    if v783 and p780 then
        local CFrame2 = p780.CFrame;
        local v784 = p780:Clone();
        v784.Parent = v783.rig:FindFirstChild("Camera") or v783.rig.HumanoidRootPart;
        v784.WorldCFrame = v783.view * CFrame2;
        v783.glued[v784] = CFrame2;
        fitScreen(v784, CFrame2);

        if p782 then
            pulse(v784, nil, true);
        else
            emit(v784);
        end;

        destroyIn(v784, p781);

        return v784;
    end;
end;

local function screenFx(p785, p786, p787) -- Line: 2851
    -- upvalues: u574 (ref), ScreenParticles (copy), cf (copy), fitScreen (copy), pulse (copy), emit (copy), destroyIn (copy)
    local v788 = u574;
    local v789 = ScreenParticles:FindFirstChild(p785);

    if not (v788 and v789) then
        return;
    end;

    local v790 = v789:GetAttribute("Offset") or cf(0, 0, -0.5);
    local v791 = v789:Clone();
    v791.Parent = v788.rig:FindFirstChild("Camera") or v788.rig.HumanoidRootPart;
    v791.WorldCFrame = v788.view * v790;
    v788.glued[v791] = v790;
    fitScreen(v791, v790);

    if p786 then
        pulse(v791, p786);
    else
        emit(v791);
    end;

    destroyIn(v791, p787 or 1);
end;

local function hideHead(p792) -- Line: 2871
    -- upvalues: u574 (ref), handles (copy)
    local u793 = u574;
    local Head = p792:FindFirstChild("Head");

    if not (u793 and (Head and not u793.head)) then
        return;
    end;

    local v794 = { Head };

    for _, child in ipairs(Head:GetChildren()) do
        if child:IsA("Decal") then
            table.insert(v794, child);
        end;
    end;

    for _, v in ipairs((handles(p792))) do
        if (v.Position - Head.Position).Magnitude < 3 then
            table.insert(v794, v);
        end;
    end;

    for _, v in ipairs(v794) do
        u793.hidden[v] = true;
        v.LocalTransparencyModifier = 1;
    end;

    function u793.head() -- Line: 2892
        -- upvalues: u793 (copy)
        u793.head = nil;

        for i in pairs(u793.hidden) do
            u793.hidden[i] = nil;

            if i.Parent then
                i.LocalTransparencyModifier = 0;
            end;
        end;
    end;
end;

local function auraOn(u795) -- Line: 2903
    -- upvalues: u577 (copy), Aura (copy), Random_new_ret (copy), u570 (copy), handles (copy), u578 (copy), AssetService (copy), auraOn (copy), RunService (copy), switch (copy), destroyIn (copy), tween (copy)
    local v796 = u577[u795];

    if v796 and not v796.fading then
        return;
    end;

    if v796 then
        v796.finish();
    end;

    local Torso = u795:FindFirstChild("Torso");

    if not (Torso and u795:IsDescendantOf(workspace)) then
        return;
    end;

    local u797 = {
        cons = {},
        hidden = {},
        mirrors = {},
        extras = {},
        textures = {},
        orbits = {}
    };
    u577[u795] = u797;
    local u798 = Aura.GlitchAura:Clone();
    local Body = u798.Body;
    local u799 = u798:FindFirstChildOfClass("Highlight");
    local Torso2 = Body:FindFirstChild("Torso");
    local u800 = 0;

    local function texture(p801) -- Line: 2922
        -- upvalues: Aura (ref), u800 (ref), u797 (copy), Random_new_ret (ref)
        for _, child in ipairs(Aura.Textures:GetChildren()) do
            local v802 = child:Clone();
            v802.OffsetStudsU = u800 + 2;
            v802.OffsetStudsV = u800;
            v802.Parent = p801;
            table.insert(u797.textures, v802);
        end;

        u800 = u800 + Random_new_ret:NextInteger(30, 90);
    end;

    local function weld(p803, p804, p805) -- Line: 2933
        local v806 = p805 or CFrame.identity;
        p803.Anchored = false;
        p803.CanCollide = false;
        p803.CanQuery = false;
        p803.CanTouch = false;
        p803.Massless = true;
        p803.CFrame = p804.CFrame * v806;
        local Weld = Instance.new("Weld");
        Weld.Part0 = p804;
        Weld.Part1 = p803;
        Weld.C0 = v806;
        Weld.Parent = p803;
    end;

    local function hide(u807) -- Line: 2948
        -- upvalues: u797 (copy)
        u797.hidden[u807] = true;
        u807.LocalTransparencyModifier = 1;
        local cons = u797.cons;
        local PropertyChangedSignal = u807:GetPropertyChangedSignal("LocalTransparencyModifier");
        table.insert(cons, PropertyChangedSignal:Connect(function() -- Line: 2951
            -- upvalues: u797 (ref), u807 (copy)
            if not u797.fading and u807.LocalTransparencyModifier ~= 1 then
                u807.LocalTransparencyModifier = 1;
            end;
        end));
    end;

    local function mirrorLook(u808, u809) -- Line: 2958
        -- upvalues: u797 (copy)
        local function sync() -- Line: 2959
            -- upvalues: u809 (copy), u808 (copy)
            local v810 = 0;

            for _, v in ipairs(u809) do
                v810 = math.max(v810, v.Transparency);
            end;

            u808.Transparency = v810;

            for _, child in ipairs(u808:GetChildren()) do
                if child:IsA("Texture") then
                    child.Transparency = v810;
                end;
            end;
        end;

        sync();

        for _, v in ipairs(u809) do
            local cons = u797.cons;
            local PropertyChangedSignal = v:GetPropertyChangedSignal("Transparency");
            table.insert(cons, PropertyChangedSignal:Connect(sync));
        end;
    end;

    for _, v in ipairs(u570) do
        local u811 = u795:FindFirstChild(v);
        local v812 = Body:FindFirstChild(v);

        if u811 and (u811:IsA("BasePart") and v812) then
            texture(v812);
            local v813 = nil or CFrame.identity;
            v812.Anchored = false;
            v812.CanCollide = false;
            v812.CanQuery = false;
            v812.CanTouch = false;
            v812.Massless = true;
            v812.CFrame = u811.CFrame * v813;
            local Weld = Instance.new("Weld");
            Weld.Part0 = u811;
            Weld.Part1 = v812;
            Weld.C0 = v813;
            Weld.Parent = v812;
            u797.hidden[u811] = true;
            u811.LocalTransparencyModifier = 1;
            local cons = u797.cons;
            local PropertyChangedSignal = u811:GetPropertyChangedSignal("LocalTransparencyModifier");
            table.insert(cons, PropertyChangedSignal:Connect(function() -- Line: 2951
                -- upvalues: u797 (copy), u811 (copy)
                if not u797.fading and u811.LocalTransparencyModifier ~= 1 then
                    u811.LocalTransparencyModifier = 1;
                end;
            end));
            mirrorLook(v812, { u811 });
        elseif v812 then
            v812:Destroy();
        end;
    end;

    local Head = u795:FindFirstChild("Head");

    if Head then
        Head = Head:FindFirstChild("face");
    end;

    if Head then
        u797.hidden[Head] = true;
        Head.LocalTransparencyModifier = 1;
        local cons = u797.cons;
        local PropertyChangedSignal = Head:GetPropertyChangedSignal("LocalTransparencyModifier");
        table.insert(cons, PropertyChangedSignal:Connect(function() -- Line: 2951
            -- upvalues: u797 (copy), Head (copy)
            if not u797.fading and Head.LocalTransparencyModifier ~= 1 then
                Head.LocalTransparencyModifier = 1;
            end;
        end));
    end;

    local function coat(p814, p815, p816) -- Line: 2994
        -- upvalues: Torso2 (copy), texture (copy), Body (copy), mirrorLook (copy), Torso (copy)
        p814.Name = p815.Parent.Name;
        p814.Color = Torso2.Color;
        p814.Material = Torso2.Material;
        p814.Reflectance = Torso2.Reflectance;
        p814.CastShadow = false;
        texture(p814);
        p814.Parent = Body;
        local v817 = p816 or CFrame.identity;
        p814.Anchored = false;
        p814.CanCollide = false;
        p814.CanQuery = false;
        p814.CanTouch = false;
        p814.Massless = true;
        p814.CFrame = p815.CFrame * v817;
        local Weld = Instance.new("Weld");
        Weld.Part0 = p815;
        Weld.Part1 = p814;
        Weld.C0 = v817;
        Weld.Parent = p814;
        mirrorLook(p814, { p815, Torso });
    end;

    for _, v in ipairs((handles(u795))) do
        local u818 = nil;
        local u819 = not v:IsA("MeshPart") and v:FindFirstChildOfClass("SpecialMesh");

        if v:IsA("MeshPart") then
            u818 = v:Clone();
            u818:ClearAllChildren();
            u818.TextureID = "";
        elseif u819 and u819.MeshId ~= "" then
            u818 = Instance.new("Part");
            u818.Size = v.Size;
            local v820 = u819:Clone();
            v820.TextureId = "";
            v820.Parent = u818;
        end;

        if u818 and Torso2 then
            coat(u818, v);
            u797.hidden[v] = true;
            v.LocalTransparencyModifier = 1;
            local cons = u797.cons;
            local PropertyChangedSignal = v:GetPropertyChangedSignal("LocalTransparencyModifier");
            table.insert(cons, PropertyChangedSignal:Connect(function() -- Line: 2951
                -- upvalues: u797 (copy), v (copy)
                if not u797.fading and v.LocalTransparencyModifier ~= 1 then
                    v.LocalTransparencyModifier = 1;
                end;
            end));
            local u821;

            if u819 then
                u821 = tonumber(u819.MeshId:match("%d+$"));
            else
                u821 = u819;
            end;

            if u821 then
                task.spawn(function() -- Line: 3025
                    -- upvalues: u821 (copy), u578 (ref), AssetService (ref), u577 (ref), u795 (copy), u797 (copy), u818 (ref), v (copy), u819 (copy), coat (copy)
                    local u822 = u821;
                    local v823 = u578[u822];
                    local v824, v825;

                    if not v823 then
                        local v826;
                        v826, v823 = pcall(function() -- Line: 2133
                            -- upvalues: AssetService (ref), u822 (copy)
                            return AssetService:CreateMeshPartAsync(Content.fromAssetId(u822), {
                                RenderFidelity = Enum.RenderFidelity.Precise,
                                CollisionFidelity = Enum.CollisionFidelity.Box
                            });
                        end);

                        if not (v826 and v823) then
                            v824 = nil;

                            if not v824 then
                                return;
                            end;

                            if u577[u795] ~= u797 or (u797.fading or not (u818.Parent and v.Parent)) then
                                v824:Destroy();

                                return;
                            end;

                            v824.Size = v824.Size * u819.Scale;
                            coat(v824, v, CFrame.new(u819.Offset));

                            for i = #u797.textures, 1, -1 do
                                if u797.textures[i].Parent == u818 then
                                    table.remove(u797.textures, i);
                                    v825 = i;
                                else
                                    v825 = i;
                                end;
                            end;

                            u818:Destroy();

                            return;
                        end;

                        u578[u822] = v823;
                    end;

                    v824 = v823:Clone();

                    if not v824 then
                        return;
                    end;

                    if u577[u795] ~= u797 or (u797.fading or not (u818.Parent and v.Parent)) then
                        v824:Destroy();

                        return;
                    end;

                    v824.Size = v824.Size * u819.Scale;
                    coat(v824, v, CFrame.new(u819.Offset));

                    for i = #u797.textures, 1, -1 do
                        if u797.textures[i].Parent == u818 then
                            table.remove(u797.textures, i);
                            v825 = i;
                        else
                            v825 = i;
                        end;
                    end;

                    u818:Destroy();
                end);
            end;
        end;
    end;

    u798.Parent = workspace.Thrown;
    u797.model = u798;

    for _, v in ipairs({ "Left Arm", "Right Arm" }) do
        local v827 = u795:FindFirstChild(v);
        local v828 = Aura.Particles:FindFirstChild(v);

        if v827 and v828 then
            local v829 = v828:Clone();
            v829.Parent = v827;
            table.insert(u797.extras, v829);
        end;
    end;

    local u830 = Aura.Particles.Torso:Clone();
    u830.Anchored = false;
    u830.CanCollide = false;
    u830.CanQuery = false;
    u830.CanTouch = false;
    u830.Massless = true;
    u830.CFrame = Torso.CFrame;
    u830.Attach.Part0 = Torso;
    u830.Attach.Part1 = u830;
    u830.Parent = workspace.Thrown;
    table.insert(u797.extras, u830);

    for _, child in ipairs(Aura.Numbers:GetChildren()) do
        local v831 = child:Clone();

        if v831:IsA("BasePart") then
            v831.Anchored = true;
            v831.CanCollide = false;
            v831.CanQuery = false;
            v831.CanTouch = false;
            v831.Parent = workspace.Thrown;
        else
            v831.Parent = workspace.Terrain;
        end;

        local v832 = Random_new_ret:NextNumber(2.5, 5);
        local orbits = u797.orbits;
        local v833 = {
            clock = 0,
            item = v831
        };
        local v834 = v831:IsA("BasePart") and v831.Size;
        v833.size = v834;
        v833.radius = v832;
        local v835 = Random_new_ret:NextNumber(90, 270);
        v833.speed = math.rad(v835) * 3 / v832 * (Random_new_ret:NextInteger(0, 1) == 0 and -1 or 1);
        v833.angle = Random_new_ret:NextNumber(0, 6.283185307179586);
        v833.height = Random_new_ret:NextNumber(-1, 2);
        v833.bob = Random_new_ret:NextNumber(0.3, 0.7);
        v833.rate = Random_new_ret:NextNumber(0.5, 1) * 3.141592653589793 * 2;
        v833.phase = Random_new_ret:NextNumber(0, 6.283185307179586);
        v833.axis = Random_new_ret:NextUnitVector();
        local v836 = Random_new_ret:NextNumber(90, 210);
        v833.spin = math.rad(v836);
        v833.chase = Random_new_ret:NextNumber(0.7, 1.3);
        v833.centre = Torso.Position;
        v833.turned = CFrame.identity;
        table.insert(orbits, v833);
    end;

    local function mirror(p837) -- Line: 3100
        -- upvalues: u795 (copy), u797 (copy), u798 (copy)
        if p837:IsA("Highlight") and (p837.Parent == u795 and (p837.Adornee == nil or p837.Adornee == u795)) and not u797.mirrors[p837] then
            local Highlight = Instance.new("Highlight");
            Highlight.Adornee = u798;
            Highlight.Parent = u798;
            u797.mirrors[p837] = Highlight;
        end;
    end;

    for _, child in ipairs(u795:GetChildren()) do
        mirror(child);
    end;

    local u838 = true;

    local function visibility() -- Line: 3113
        -- upvalues: Torso (copy), u838 (ref), u797 (copy), u830 (copy)
        local v839 = Torso.Transparency < 1;

        if v839 == u838 then
            return;
        end;

        u838 = v839;
        local table_clone_ret = table.clone(u797.extras);

        for _, v in ipairs(u797.orbits) do
            table.insert(table_clone_ret, v.item);
        end;

        for _, v in ipairs(table_clone_ret) do
            local v840 = v;

            for _, descendant in ipairs(v:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = v839;

                    if not v839 then
                        descendant:Clear();
                    end;
                elseif descendant:IsA("Beam") or descendant:IsA("Light") then
                    descendant.Enabled = v839;
                end;
            end;

            if v840:IsA("BasePart") and v840 ~= u830 then
                v840.LocalTransparencyModifier = v839 and 0 or 1;
            end;
        end;
    end;

    local u841 = false;

    local function changed(p842) -- Line: 3141
        -- upvalues: u841 (ref), u797 (copy), u577 (ref), u795 (copy), auraOn (ref)
        if u841 or (u797.fading or not (p842:IsA("Accessory") or (p842:IsA("CharacterMesh") or p842.Name == "Handle" and (p842.Parent and p842.Parent:IsA("Accessory"))))) then
            return;
        end;

        u841 = true;
        task.delay(0.15, function() -- Line: 3146
            -- upvalues: u577 (ref), u795 (ref), u797 (ref), auraOn (ref)
            if u577[u795] == u797 and not u797.fading then
                u797.finish();
                auraOn(u795);
            end;
        end);
    end;

    table.insert(u797.cons, u795.ChildAdded:Connect(function(p843) -- Line: 3153
        -- upvalues: mirror (copy)
        if p843:IsA("Highlight") then
            task.defer(mirror, p843);
        end;
    end));
    table.insert(u797.cons, u795.DescendantAdded:Connect(changed));
    table.insert(u797.cons, u795.DescendantRemoving:Connect(changed));
    table.insert(u797.cons, u795.AncestryChanged:Connect(function() -- Line: 3160
        -- upvalues: u795 (copy), u798 (copy), u797 (copy)
        if not u795:IsDescendantOf(workspace) then
            for _, descendant in ipairs(u798:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true;

                    for _, child in ipairs(descendant:GetChildren()) do
                        if child:IsA("JointInstance") then
                            child:Destroy();
                        end;
                    end;
                end;
            end;

            u797.off();
        end;
    end));
    u797.step = RunService.PreRender:Connect(function(p844) -- Line: 3176
        -- upvalues: u797 (copy), u795 (copy), u799 (copy), Torso (copy), visibility (copy), Random_new_ret (ref)
        local math_min_ret = math.min(p844, 0.03333333333333333);

        for _, v in ipairs(u797.textures) do
            v.OffsetStudsU = v.OffsetStudsU + 0.5 * math_min_ret;
            v.OffsetStudsV = v.OffsetStudsV + 0.15003750937734434 * math_min_ret;
        end;

        if not u797.fading then
            local v845 = false;

            for i, v in pairs(u797.mirrors) do
                if i.Parent == u795 then
                    v.Enabled = i.Enabled;
                    v.FillColor = i.FillColor;
                    v.FillTransparency = i.FillTransparency;
                    v.OutlineColor = i.OutlineColor;
                    v.OutlineTransparency = i.OutlineTransparency;
                    v.DepthMode = i.DepthMode;
                    v845 = v845 or i.Enabled;
                else
                    v:Destroy();
                    u797.mirrors[i] = nil;
                end;
            end;

            if u799 then
                u799.Enabled = not v845;
                local v846 = ((workspace.CurrentCamera.CFrame.Position - Torso.Position).Magnitude - 4) / 196;
                local math_clamp_ret = math.clamp(v846 >= 1 and 1 or 1 - 2 ^ (-10 * v846), 0.4, 1);
                u799.OutlineTransparency = math.sqrt(math_clamp_ret);
            end;

            visibility();
        end;

        local Position = Torso.Position;

        for _, v in ipairs(u797.orbits) do
            local v847 = Position - v.centre;
            local Magnitude = v847.Magnitude;

            if Magnitude > 40 then
                v.centre = Position;
            elseif Magnitude > 0.001 then
                v.centre = v.centre + v847.Unit * math.min((8 + 3 * Magnitude * Magnitude * v.chase) * math_min_ret, Magnitude);
                local v848 = Position - v.centre;

                if v848.Magnitude > 6 then
                    v.centre = Position - v848.Unit * 6;
                end;
            end;

            v.clock = v.clock + math_min_ret;
            v.angle = v.angle + v.speed * math_min_ret;
            v.turned = v.turned * CFrame.fromAxisAngle(v.axis, v.spin * math_min_ret);
            local v849 = v.turned + v.centre;
            local v850 = math.cos(v.angle) * v.radius;
            local v851 = v.height + math.sin(v.clock * v.rate + v.phase) * v.bob;
            local v852 = math.sin(v.angle) * v.radius;
            local v853 = v849 + Vector3.new(v850, v851, v852);

            if v.item:IsA("Attachment") then
                v.item.WorldCFrame = v853;
            elseif v.item.Parent then
                v.item.CFrame = v853;

                if not u797.fading then
                    v.item.Size = v.size * Random_new_ret:NextNumber(0.7, 1.3);
                end;
            end;
        end;
    end);

    local function giveBack() -- Line: 3233
        -- upvalues: u797 (copy)
        for _, v in ipairs(u797.cons) do
            v:Disconnect();
        end;

        table.clear(u797.cons);

        for i in pairs(u797.hidden) do
            if i.Parent then
                i.LocalTransparencyModifier = 0;
            end;
        end;

        table.clear(u797.hidden);
    end;

    function u797.finish() -- Line: 3246
        -- upvalues: u797 (copy), giveBack (copy), u798 (copy), switch (ref), destroyIn (ref), u577 (ref), u795 (copy)
        if u797.finished then
            return;
        end;

        u797.finished = true;
        u797.fading = true;
        giveBack();
        u797.step:Disconnect();
        u798:Destroy();

        for _, v in ipairs(u797.extras) do
            switch(v, false, "ParticleEmitter", "Beam", "Light");

            if v:IsA("BasePart") then
                v:Destroy();
            else
                destroyIn(v, 1);
            end;
        end;

        for _, v in ipairs(u797.orbits) do
            if v.item:IsA("BasePart") then
                v.item:Destroy();
            else
                switch(v.item, false, "ParticleEmitter");
                destroyIn(v.item, 1);
            end;
        end;

        if u577[u795] == u797 then
            u577[u795] = nil;
        end;
    end;

    function u797.off() -- Line: 3276
        -- upvalues: u797 (copy), giveBack (copy), u798 (copy), tween (ref)
        if u797.fading then
            return;
        end;

        u797.fading = true;
        giveBack();

        for _, descendant in ipairs(u798:GetDescendants()) do
            if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                tween(descendant, 0.5, "Sine", {
                    Transparency = 1
                });
            elseif descendant:IsA("Highlight") then
                tween(descendant, 0.5, "Sine", {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                });
            end;
        end;

        local table_clone_ret = table.clone(u797.extras);

        for _, v in ipairs(u797.orbits) do
            table.insert(table_clone_ret, v.item);

            if v.item:IsA("BasePart") then
                tween(v.item, 0.5, "Sine", {
                    Size = Vector3.new(0.01, 0.01, 0.01)
                });
            end;
        end;

        for _, v in ipairs(table_clone_ret) do
            for _, descendant in ipairs(v:GetDescendants()) do
                if descendant:IsA("Light") then
                    tween(descendant, 0.5, "Sine", {
                        Brightness = 0
                    });
                elseif descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                    descendant.Enabled = false;
                end;
            end;
        end;

        task.delay(0.5, u797.finish);
    end;
end;

u6["Awaken Cast"] = {
    last = 87,
    rows = {
        { 0, function(p854) -- Line: 3311
                -- upvalues: audio (copy), LocalPlayer (copy), bladeFlicker (copy)
                p854.sounds.AwakenInit = audio("AwakenInit", p854.root);
                local v855;

                if p854.char == LocalPlayer.Character then
                    v855 = nil;
                else
                    v855 = p854.root or nil;
                end;

                p854.sounds.AwakenInitMusic = audio("AwakenInitMusic", v855);
                bladeFlicker(p854.char, "Right");
            end },
        { 10, function(p856) -- Line: 3316
                -- upvalues: upright (copy), place (copy), AwakenInitial (copy), emit (copy), stick (copy), burst (copy), bodyFlicker (copy), inside (copy), lamp (copy), u567 (copy), LocalPlayer (copy), grade (copy), Color3_new_ret2 (copy)
                local v857 = upright(p856.root.CFrame);
                local v858 = place(AwakenInitial.WindUp, v857, 3);
                emit(v858);
                stick(v858, p856.root, 0.5);
                burst(AwakenInitial.Mesh, v858.Hold);
                bodyFlicker(p856.char);
                local v859 = AwakenInitial["#Glint"];
                local v860 = p856.char:FindFirstChild("#VIRABLADES");

                if v860 then
                    v860 = v860:FindFirstChild("Right");
                end;

                if v860 then
                    v860 = v860:FindFirstChild("Blade1");
                end;

                if v860 and v860.Transparency < 1 then
                    emit(inside(v859, v860, 0.7));
                end;

                lamp(p856.root, u567, 0.5, 3, 11, 7);

                if p856.char == LocalPlayer.Character then
                    grade(0.5, 0.05, Color3_new_ret2, -0.25, 0, 0.8);

                    if shared.addshake then
                        shared.addshake(2.6538108356290175);
                    end;
                end;
            end }
    }
};

u7["Awaken Whiff"] = function(p861, p862) -- Line: 3334
    -- upvalues: cf (copy), mapRay (copy), AwakenInitial (copy), emit (copy), ground (copy), destroyIn (copy), lamp (copy), u567 (copy), tween (copy), seq (copy), u571 (copy), spiral (copy), ring (copy), toss (copy), LocalPlayer (copy), push (copy), ahead (copy), grade (copy), Color3_fromRGB_ret3 (copy)
    local Char = p861.Char;
    local At = p861.At;

    if not At then
        return;
    end;

    local v863 = mapRay((At * cf(2.554, 0, -0.307)).Position, Vector3.new(0, -4, 0));
    local v864 = AwakenInitial.Slash:Clone();
    local GroundSlash = v864:FindFirstChild("GroundSlash");

    if GroundSlash and not v863 then
        GroundSlash:Destroy();
    end;

    v864:PivotTo(At);
    v864.Parent = workspace.Thrown;
    emit(v864, ground(At));
    destroyIn(v864, 3);
    lamp(v864.Main:FindFirstChild("Slash"), u567, 1, 11, 6, 7);
    local Hold = v864.Hold;
    local v865 = cf(0, 0, 0) * CFrame.Angles(-4.71238898038469, 0, 0);

    if Hold then
        tween(Hold, 1.5, "Quad", {
            CFrame = Hold.CFrame * v865
        });
    end;

    if typeof(Char) == "Instance" and Char.Parent then
        seq(Char, u571.A);
    end;

    spiral(AwakenInitial.Trail, v864.Main.CFrame * (cf(1, 1, -0.2) * CFrame.Angles(0, 0.17453292519943295, 2.0943951023931953)), {
        scale = 0.7,
        shrink = 0.001,
        amount = { 2, 5 },
        from = { 5, 9 },
        to = { 7, 8 },
        height = { 1, 2 },
        turns = { 0.33, 0.9 },
        time = { 0.34, 0.43 }
    });

    if v863 then
        ring(v863, 2, 1.1, 0.7);
        ring(v863, 3, 4, 0.825);
        toss(v863, 5, 0.6, 1.8, 15, 45, nil, 70);
    end;

    if p862 and p862.char == LocalPlayer.Character then
        push(p862, {
            speed = 60,
            last = 0,
            over = 1,
            time = 0.55,
            force = Vector3.new(75000, 0, 75000),
            way = ahead
        });
        grade(0, 0.4, Color3_fromRGB_ret3, -0.1, -0.1, 0.65);

        if shared.addshake then
            shared.addshake(3.6730945821854917);
        end;
    end;
end;

local function cutBeat(p866, p867, p868, p869, p870) -- Line: 3366
    -- upvalues: jets (copy), place (copy), upright (copy), emit (copy), burst (copy), seq (copy), u571 (copy), lamp (copy), u568 (copy), userFlash (copy), Color3_new_ret2 (copy), Color3_new_ret (copy)
    jets(p866, "Thruster", 0.6, 3);
    local v871 = place(p867.Cut, upright(p866.root.CFrame) * p868, 3);
    emit(v871);
    burst(p867.Mesh.Cut, v871.Hold);

    if p866.fly and p866.fly.Parent then
        burst(p867.Mesh.Fly, p866.fly);
    end;

    local Target = p866.data.Target;

    if typeof(Target) == "Instance" and Target.Parent then
        seq(Target, u571.C);
    end;

    local Target2 = p866.data.Target;
    local v872;

    if typeof(Target2) == "Instance" then
        v872 = Target2:FindFirstChild("Torso") or nil;
    else
        v872 = nil;
    end;

    lamp(v872, u568, 0.71, 25, 15, 15);
    userFlash(p866, p869 and Color3_new_ret2 or Color3_new_ret, p869 and 15 or 8, p869 and 4 or 3);
end;

u6["Awaken Grab"] = {
    last = 640,

    enter = function(u873) -- Line: 3380, Name: enter
        -- upvalues: quiet (copy), LocalPlayer (copy), sceneOn (copy), u574 (ref), audio (copy), CollectionService (copy)
        quiet(u873, "AwakenInit", 0.1);
        quiet(u873, "AwakenInitMusic", 0.1);
        local Target = u873.data.Target;
        local v874 = u873.char == LocalPlayer.Character;

        if not v874 then
            if Target == nil then
                v874 = false;
            else
                v874 = Target == LocalPlayer.Character;
            end;
        end;

        if not v874 then
            u873.sounds.AwakenCutscene = audio("AwakenCutscene", u873.root);
            local sounds = u873.sounds;
            local v875 = audio("AwakenTheme", u873.root, 1);
            CollectionService:AddTag(v875, "UltimateMusic");
            sounds.AwakenTheme = v875;

            return;
        end;

        local u876 = sceneOn(u873);
        u873.track = u876.track;

        function u873.clean.scene() -- Line: 3386
            -- upvalues: u574 (ref), u876 (copy), u873 (copy), LocalPlayer (ref)
            if u574 == u876 then
                u876.stop(u873.char == LocalPlayer.Character and "ease" or "snap");
            end;
        end;

        u873.sounds.AwakenCutscene = audio("AwakenCutscene");
        local sounds = u873.sounds;
        local v877 = audio("AwakenTheme", nil, 2.5);
        CollectionService:AddTag(v877, "UltimateMusic");
        sounds.AwakenTheme = v877;
    end,

    rows = {
        { 0, function(p878) -- Line: 3399
                -- upvalues: upright (copy), place (copy), Awaken2 (copy), emit (copy), ground (copy), lamp (copy), u567 (copy), cf (copy), tween (copy), seq (copy), u571 (copy), spiral (copy), LocalPlayer (copy), ambience (copy), Color3_fromRGB (copy), grade (copy), Color3_new_ret2 (copy), glue (copy)
                local v879 = upright(p878.root.CFrame);
                local v880 = place(Awaken2.Impale.Impale, v879, 3);
                emit(v880, ground(v879));
                lamp(v880.Main:FindFirstChild("Slash"), u567, 0.78, 11, 6, 7);
                local Hold = v880.Hold;
                local v881 = cf(0, 0, 0) * CFrame.Angles(-4.71238898038469, 0, 0);

                if Hold then
                    tween(Hold, 1.5, "Quad", {
                        CFrame = Hold.CFrame * v881
                    });
                end;

                local Target = p878.data.Target;

                if typeof(Target) == "Instance" and Target.Parent then
                    seq(Target, u571.A);
                end;

                spiral(Awaken2.Impale.Trail, v879 * (cf(1, 2, -2) * CFrame.Angles(0, 0, 1.5707963267948966)), {
                    scale = 0.7,
                    shrink = 0,
                    amount = { 1, 3 },
                    from = { 5, 9 },
                    to = { 5, 7 },
                    height = { 1, 2 },
                    turns = { 0.33, 0.7 },
                    time = { 0.34, 0.7 }
                });
                local Target2 = p878.data.Target;
                local v882 = p878.char == LocalPlayer.Character;

                if not v882 then
                    if Target2 == nil then
                        v882 = false;
                    else
                        v882 = Target2 == LocalPlayer.Character;
                    end;
                end;

                if v882 then
                    ambience(0.1, 0.5, 0.23, {
                        Brightness = 0.2,
                        ExposureCompensation = -0.5,
                        Ambient = Color3_fromRGB(17, 7, 7),
                        OutdoorAmbient = Color3_fromRGB(255, 231, 221),
                        ColorShift_Top = Color3_fromRGB(217, 77, 77),
                        ColorShift_Bottom = Color3_fromRGB(30, 20, 20)
                    });
                    grade(0.01, 1, Color3_new_ret2, 0.4, 0, 1.35);

                    if shared.addshake then
                        shared.addshake(4.6487603305785115);
                    end;

                    glue(Awaken2.Impale["#Cam"], 3);
                end;
            end },
        { 41, function(p883) -- Line: 3414
                -- upvalues: place (copy), Awaken2 (copy), upright (copy), emit (copy), soil (copy), burst (copy), lamp (copy), Color3_fromRGB (copy), inside (copy), seq (copy), u571 (copy), spiral (copy), cf (copy), LocalPlayer (copy), grade (copy), Color3_new_ret2 (copy), glue (copy), screenFx (copy), ambience (copy)
                local v884 = place(Awaken2.Slam.Slam, upright(p883.root.CFrame), 4);
                emit(v884, soil(v884, 2));
                burst(Awaken2.Slam.Mesh, v884.Main);
                lamp(v884.Main:FindFirstChild("Attachment") or v884.Main, Color3_fromRGB(255, 106, 92), 1.6, 25, 9, 4, true);
                local v885 = Awaken2.Slam["#Glint"];
                local v886 = p883.char:FindFirstChild("#VIRABLADES");

                if v886 then
                    v886 = v886:FindFirstChild("Left");
                end;

                if v886 then
                    v886 = v886:FindFirstChild("Blade1");
                end;

                if v886 and v886.Transparency < 1 then
                    emit(inside(v885, v886, 3));
                end;

                local Target = p883.data.Target;

                if typeof(Target) == "Instance" and Target.Parent then
                    seq(Target, u571.B);
                end;

                spiral(Awaken2.Slam.Trail, v884.Main.CFrame * cf(0, -3, 1), {
                    axis = "up",
                    scale = 0.5,
                    shrink = 0.001,
                    amount = { 3, 6 },
                    from = { 2, 3 },
                    to = { 4, 6 },
                    height = { 0.32, 9 },
                    turns = { -1.4, -0.8 },
                    time = { 0.45, 0.98 }
                });
                local Target2 = p883.data.Target;
                local v887 = p883.char == LocalPlayer.Character;

                if not v887 then
                    if Target2 == nil then
                        v887 = false;
                    else
                        v887 = Target2 == LocalPlayer.Character;
                    end;
                end;

                if v887 then
                    grade(0.01, 2, Color3_new_ret2, -0.15, 0, 1.35);
                    glue(Awaken2.Slam["#Cam"], 3);
                    screenFx("HardShockwave2");
                    ambience(0.3, 1.5, 0.3, {
                        Brightness = 0,
                        ExposureCompensation = -0.8,
                        Ambient = Color3_fromRGB(17, 7, 7),
                        OutdoorAmbient = Color3_fromRGB(255, 231, 221),
                        ColorShift_Top = Color3_fromRGB(217, 77, 77),
                        ColorShift_Bottom = Color3_fromRGB(30, 20, 20)
                    });

                    if shared.addshake then
                        shared.addshake(4.444444444444445);
                    end;
                end;
            end },
        { 107, function(p888) -- Line: 3430
                -- upvalues: place (copy), Awaken2 (copy), upright (copy), emit (copy), soil (copy), lamp (copy), Color3_fromRGB (copy), seq (copy), u571 (copy), LocalPlayer (copy), screenFx (copy), grade (copy), Color3_new_ret2 (copy)
                local v889 = place(Awaken2.Slam.Impale, upright(p888.root.CFrame), 4);
                emit(v889, soil(v889, 2));
                lamp(v889:FindFirstChild("Attachment") or v889, Color3_fromRGB(255, 44, 44), 0.5, 11, 6, 25);
                local Target = p888.data.Target;

                if typeof(Target) == "Instance" and Target.Parent then
                    seq(Target, u571.B);
                end;

                local Target2 = p888.data.Target;
                local v890 = p888.char == LocalPlayer.Character;

                if not v890 then
                    if Target2 == nil then
                        v890 = false;
                    else
                        v890 = Target2 == LocalPlayer.Character;
                    end;
                end;

                if v890 then
                    screenFx("Shockwave2");
                    grade(0.01, 1, Color3_new_ret2, 0.3, 0, 1.35);

                    if shared.addshake then
                        shared.addshake(4.444444444444445);
                    end;
                end;
            end },
        { 125, function(p891) -- Line: 3441
                -- upvalues: jets (copy)
                jets(p891, "StrongThruster", 1.46, 3);
            end },
        { 137, function(p892) -- Line: 3444
                -- upvalues: place (copy), Awaken2 (copy), upright (copy), emit (copy), soil (copy), burst (copy), cf (copy), tween (copy), beamSeq (copy), LocalPlayer (copy), glue (copy), screenFx (copy), grade (copy), Color3_new_ret2 (copy), ambience (copy), Color3_fromRGB (copy)
                local v893 = place(Awaken2.FlyUp.Up, upright(p892.root.CFrame), 4);
                emit(v893, soil(v893, 2));
                burst(Awaken2.FlyUp.Mesh, v893.Main);
                local WindBeam = v893.WindBeam;
                local v894 = cf(0, -62, 0) * CFrame.Angles(0, -4.014257279586958, 0);

                if WindBeam then
                    tween(WindBeam, 0.9, "Quad", {
                        CFrame = WindBeam.CFrame * v894
                    });
                end;

                beamSeq(v893.WindBeam, { { 0, 0.4, 5, 18, 4 }, { 0.63, 0.6, 3, 15, 3 }, { 1.5, 1, 0.43, 12, 3 } });
                local Target = p892.data.Target;
                local v895 = p892.char == LocalPlayer.Character;

                if not v895 then
                    if Target == nil then
                        v895 = false;
                    else
                        v895 = Target == LocalPlayer.Character;
                    end;
                end;

                if v895 then
                    glue(Awaken2.FlyUp["#CamFly"], 3);
                    screenFx("Shockwave3", 0.66, 1.5);
                    grade(0.6, 0.32, Color3_new_ret2, -0.2, 0, 1);
                    ambience(0.3, 0.8, 0.2, {
                        Brightness = 3,
                        ExposureCompensation = -1,
                        Ambient = Color3_fromRGB(84, 58, 37),
                        OutdoorAmbient = Color3_fromRGB(38, 38, 38),
                        ColorShift_Top = Color3_fromRGB(63, 48, 48),
                        ColorShift_Bottom = Color3_fromRGB(30, 20, 20)
                    });

                    if shared.addshake then
                        shared.addshake(4.857667584940312);
                    end;
                end;
            end },
        { 174, function(p896) -- Line: 3458
                -- upvalues: upright (copy), place (copy), Awaken2 (copy), cf (copy), emit (copy), burst (copy), pulse (copy), destroyIn (copy), glowRise (copy), spiral (copy), LocalPlayer (copy), glue (copy), beamSeq (copy), spotlight (copy), Color3_fromRGB (copy)
                local v897 = upright(p896.root.CFrame);
                local v898 = place(Awaken2.FlyUp.Air, v897 * (cf(2.677, 50.197, -3.064) * CFrame.Angles(-1.5707963267948966, 0, 1.5707963267948966)), 3);
                emit(v898);
                burst(Awaken2.FlyUp.Mesh2, v898);
                local Head = p896.char:FindFirstChild("Head");
                local v899;

                if Head then
                    local Eyes = Awaken2.FlyUp.Eyes;

                    if Head then
                        v899 = Eyes:Clone();
                        v899.Parent = Head;
                        destroyIn(v899, 2);
                    else
                        v899 = nil;
                    end;
                else
                    v899 = Head;
                end;

                pulse(v899, 0.5);
                glowRise(p896.char);
                spiral(Awaken2.FlyUp.Trail, v897 * cf(2, 40, -2), {
                    axis = "up",
                    scale = 1,
                    shrink = 0.001,
                    amount = { 2, 5 },
                    from = { 4, 5 },
                    to = { 5, 9 },
                    height = { 5, 23 },
                    turns = { 0.76, 1.34 },
                    time = { 0.3, 0.98 }
                });
                local Target = p896.data.Target;
                local v900 = p896.char == LocalPlayer.Character;

                if not v900 then
                    if Target == nil then
                        v900 = false;
                    else
                        v900 = Target == LocalPlayer.Character;
                    end;
                end;

                if v900 then
                    local v901 = glue(Awaken2.FlyUp["#Cam"], 3, true);

                    if v901 then
                        beamSeq(v901, { { 0, 1, 0 }, { 0.2, 0.5 }, { 0.6, 0.1 }, { 1, 1 } });
                        spotlight(v901:FindFirstChild("SpotLightPos"), Color3_fromRGB(255, 146, 74), 0.9, { 65, 23 }, { 13, 0 }, { 45, 120 }, "Top", true);
                    end;

                    if shared.addshake then
                        shared.addshake(4.444444444444445);
                    end;
                end;
            end },
        { 218, function(p902) -- Line: 3476
                -- upvalues: jets (copy), place (copy), Awaken2 (copy), upright (copy), cf (copy), emit (copy), burst (copy), anchorOn (copy), seq (copy), u571 (copy), lamp (copy), u568 (copy), userFlash (copy), Color3_new_ret (copy), LocalPlayer (copy), screenFx (copy), grade (copy), Color3_new_ret2 (copy), glue (copy)
                jets(p902, "StrongThruster", 0.6, 3);
                local v903 = place(Awaken2.Cut1.Cut, upright(p902.root.CFrame) * (cf(3.132, 48.563, -2.056) * CFrame.Angles(-1.5707963267948966, 0, 1.5707963267948966)), 3);
                emit(v903);
                burst(Awaken2.Cut1.Mesh.Cut, v903.Hold);
                p902.fly = anchorOn(p902.torso);
                burst(Awaken2.Cut1.Mesh.Fly, p902.fly);
                local Target = p902.data.Target;

                if typeof(Target) == "Instance" and Target.Parent then
                    seq(Target, u571.C);
                end;

                local Target2 = p902.data.Target;
                local v904;

                if typeof(Target2) == "Instance" then
                    v904 = Target2:FindFirstChild("Torso") or nil;
                else
                    v904 = nil;
                end;

                lamp(v904, u568, 0.71, 25, 15, 15);
                userFlash(p902, Color3_new_ret, 8, 3);
                local Target3 = p902.data.Target;
                local v905 = p902.char == LocalPlayer.Character;

                if not v905 then
                    if Target3 == nil then
                        v905 = false;
                    else
                        v905 = Target3 == LocalPlayer.Character;
                    end;
                end;

                if v905 then
                    screenFx("HardShockwave1");
                    grade(0, 1, Color3_new_ret2, -0.1, 0.1, 1.7);
                    glue(Awaken2.Cut1["#Cam"], 2);

                    if shared.addshake then
                        shared.addshake(10);
                    end;
                end;
            end },
        { 264, function(p906) -- Line: 3493
                -- upvalues: cutBeat (copy), Awaken2 (copy), cf (copy), LocalPlayer (copy), screenFx (copy), grade (copy), Color3_new_ret2 (copy), glue (copy)
                cutBeat(p906, Awaken2.Cut2, cf(2.25, 31.626, -0.929) * CFrame.Angles(1.5707963267948966, 0, -1.5707963267948966), false);
                local Target = p906.data.Target;
                local v907 = p906.char == LocalPlayer.Character;

                if not v907 then
                    if Target == nil then
                        v907 = false;
                    else
                        v907 = Target == LocalPlayer.Character;
                    end;
                end;

                if v907 then
                    screenFx("HardShockwave1");
                    grade(0, 1.35, Color3_new_ret2, -0.25, 0.05, 1.25);
                    glue(Awaken2.Cut2["#Cam"], 2);

                    if shared.addshake then
                        shared.addshake(6.694214876033059);
                    end;
                end;
            end },
        { 299, function(p908) -- Line: 3502
                -- upvalues: cutBeat (copy), Awaken2 (copy), cf (copy), LocalPlayer (copy), screenFx (copy), grade (copy), Color3_new_ret2 (copy), glue (copy)
                cutBeat(p908, Awaken2.Cut3, cf(2.032, 39.119, -1.21) * CFrame.Angles(-1.5707963267948966, -1.3962634015954636, 1.5707963267948966), true);
                local Target = p908.data.Target;
                local v909 = p908.char == LocalPlayer.Character;

                if not v909 then
                    if Target == nil then
                        v909 = false;
                    else
                        v909 = Target == LocalPlayer.Character;
                    end;
                end;

                if v909 then
                    screenFx("HardShockwave1");
                    grade(0, 1.35, Color3_new_ret2, -0.25, 0.05, 1.25);
                    glue(Awaken2.Cut3["#Cam"], 2);

                    if shared.addshake then
                        shared.addshake(6.694214876033059);
                    end;
                end;
            end },
        { 322, function(p910) -- Line: 3511
                -- upvalues: cutBeat (copy), Awaken2 (copy), cf (copy), LocalPlayer (copy), screenFx (copy), grade (copy), Color3_new_ret2 (copy), glue (copy), ambience (copy), Color3_fromRGB (copy)
                cutBeat(p910, Awaken2.Cut4, cf(8.48, 37.483, -1.267) * CFrame.Angles(2.7804840313521666, -0.2878047936538649, 2.896722959534989), true);
                local Target = p910.data.Target;
                local v911 = p910.char == LocalPlayer.Character;

                if not v911 then
                    if Target == nil then
                        v911 = false;
                    else
                        v911 = Target == LocalPlayer.Character;
                    end;
                end;

                if v911 then
                    screenFx("HardShockwave1");
                    grade(0, 1.35, Color3_new_ret2, -0.25, 0.05, 1.25);
                    glue(Awaken2.Cut3["#Cam"], 2);
                    ambience(0.3, 0.65, 0.3, {
                        Brightness = 3.5,
                        ExposureCompensation = -1,
                        Ambient = Color3_fromRGB(17, 7, 7),
                        OutdoorAmbient = Color3_fromRGB(255, 231, 221),
                        ColorShift_Top = Color3_fromRGB(100, 47, 47),
                        ColorShift_Bottom = Color3_fromRGB(30, 20, 20)
                    });

                    if shared.addshake then
                        shared.addshake(8.824609733700644);
                    end;
                end;
            end },
        { 335, function(p912) -- Line: 3521
                -- upvalues: jets (copy), place (copy), Awaken2 (copy), upright (copy), cf (copy), emit (copy), burst (copy), seq (copy), u571 (copy), lamp (copy), u568 (copy), LocalPlayer (copy), screenFx (copy), grade (copy), Color3_new_ret2 (copy), glue (copy)
                jets(p912, "Thruster", 1, 3.4);
                local v913 = place(Awaken2.SlashBarrage.Cut, upright(p912.root.CFrame) * cf(1.423, 38.307, -1.977), 4);
                emit(v913);
                burst(Awaken2.SlashBarrage.Mesh, v913.Hold);
                local Target = p912.data.Target;

                if typeof(Target) == "Instance" and Target.Parent then
                    seq(Target, u571.D);
                end;

                local Target2 = p912.data.Target;
                local v914;

                if typeof(Target2) == "Instance" then
                    v914 = Target2:FindFirstChild("Torso") or nil;
                else
                    v914 = nil;
                end;

                lamp(v914, u568, 1, 25, 15, 15);
                local char = p912.char;

                if typeof(char) == "Instance" and char.Parent then
                    seq(char, u571.E);
                end;

                local Target3 = p912.data.Target;
                local v915 = p912.char == LocalPlayer.Character;

                if not v915 then
                    if Target3 == nil then
                        v915 = false;
                    else
                        v915 = Target3 == LocalPlayer.Character;
                    end;
                end;

                if v915 then
                    screenFx("HardShockwave1");
                    grade(0, 1.35, Color3_new_ret2, -0.25, 0.1, 1.7);
                    glue(Awaken2.SlashBarrage["#Cam"], 3);

                    if shared.addshake then
                        shared.addshake(9.40312213039486);
                    end;
                end;
            end },
        { 388, function(p916) -- Line: 3536
                -- upvalues: jets (copy), LocalPlayer (copy), hideHead (copy), glue (copy), Awaken2 (copy), beamSeq (copy), grade (copy), Color3_new_ret2 (copy), ambience (copy), Color3_fromRGB (copy), whiteFlash (copy)
                jets(p916, "StrongThruster", 1, 3.4);
                local Target = p916.data.Target;
                local v917 = p916.char == LocalPlayer.Character;

                if not v917 then
                    if Target == nil then
                        v917 = false;
                    else
                        v917 = Target == LocalPlayer.Character;
                    end;
                end;

                if v917 then
                    hideHead(p916.char);
                    local v918 = glue(Awaken2.CameraHead["#Cam"], 3, true);

                    if v918 then
                        beamSeq(v918, { { 0, 0, 4 }, { 0.3, 0.1, 3 }, { 0.6, 0.7, 0.5 }, { 1, 1, 0 } });
                    end;

                    grade(0.8, 0.3, Color3_new_ret2, -0.4, 0, 1.43);
                    ambience(0.3, 0.65, 0.3, {
                        Brightness = 6.5,
                        ExposureCompensation = -0.5,
                        ShadowSoftness = 0.25,
                        EnvironmentDiffuseScale = 0.35,
                        EnvironmentSpecularScale = 0.65,
                        Ambient = Color3_fromRGB(45, 19, 19),
                        OutdoorAmbient = Color3_fromRGB(255, 125, 93),
                        ColorShift_Top = Color3_fromRGB(100, 47, 47),
                        ColorShift_Bottom = Color3_fromRGB(30, 20, 20)
                    });
                    whiteFlash(0.7);
                end;
            end },
        { 454, function(p919) -- Line: 3549
                -- upvalues: place (copy), Awaken2 (copy), upright (copy), cf (copy), emit (copy), burst (copy), seq (copy), u571 (copy), lamp (copy), Color3_fromRGB (copy), LocalPlayer (copy), u574 (ref), grade (copy), Color3_new_ret2 (copy), ambience (copy), Color3_new_ret (copy), glue (copy)
                local v920 = place(Awaken2.Backstab.First, upright(p919.root.CFrame) * cf(9.163, 32.541, -3.143), 3);
                emit(v920);
                burst(Awaken2.Backstab.ImpaleMesh, v920);
                local Target = p919.data.Target;

                if typeof(Target) == "Instance" and Target.Parent then
                    seq(Target, u571.C);
                end;

                local Target2 = p919.data.Target;
                local v921;

                if typeof(Target2) == "Instance" then
                    v921 = Target2:FindFirstChild("Torso") or nil;
                else
                    v921 = nil;
                end;

                lamp(v921, Color3_fromRGB(255, 141, 47), 0.6, 15, 5, 4);
                local Target3 = p919.data.Target;
                local v922 = p919.char == LocalPlayer.Character;

                if not v922 then
                    if Target3 == nil then
                        v922 = false;
                    else
                        v922 = Target3 == LocalPlayer.Character;
                    end;
                end;

                if v922 then
                    if u574 and u574.head then
                        u574.head();
                    end;

                    grade(0.1, 2, Color3_new_ret2, -0.1, 0, 0.8);
                    ambience(0.3, 0.5, 0.3, {
                        Brightness = 5.5,
                        ExposureCompensation = -0.5,
                        ShadowSoftness = 0.25,
                        EnvironmentDiffuseScale = 0.35,
                        EnvironmentSpecularScale = 0.65,
                        Ambient = Color3_fromRGB(53, 50, 44),
                        OutdoorAmbient = Color3_fromRGB(70, 62, 53),
                        ColorShift_Top = Color3_new_ret,
                        ColorShift_Bottom = Color3_fromRGB(30, 30, 30)
                    });
                    p919.backCam = glue(Awaken2.Backstab["#Cam"], 4, true);

                    if shared.addshake then
                        shared.addshake(6.694214876033059);
                    end;
                end;
            end },
        { 473, function(p923) -- Line: 3565
                -- upvalues: place (copy), Awaken2 (copy), upright (copy), cf (copy), emit (copy), burst (copy), anchorOn (copy), LocalPlayer (copy), beamSeq (copy), spotlight (copy), Color3_fromRGB (copy), grade (copy), Color3_new_ret2 (copy)
                emit((place(Awaken2.Backstab.Impale, upright(p923.root.CFrame) * cf(9.163, 32.541, -2.511), 4)));
                burst(Awaken2.Backstab.FlyMesh, (anchorOn(p923.torso)));
                local Target = p923.data.Target;
                local v924 = p923.char == LocalPlayer.Character;

                if not v924 then
                    if Target == nil then
                        v924 = false;
                    else
                        v924 = Target == LocalPlayer.Character;
                    end;
                end;

                if v924 then
                    local backCam = p923.backCam;

                    if backCam and backCam.Parent then
                        beamSeq(backCam, { { 0, 1, 0 }, { 0.2, 0.4 }, { 0.8, 0.4 }, { 1, 1 } });
                        spotlight(backCam:FindFirstChild("SpotLightPos"), Color3_fromRGB(255, 73, 37), 0.7, { 16, 25 }, { 555, 0 }, { 89, 90 }, "Front", true);
                        grade(0.013, 0.4, Color3_new_ret2, 0.65, 0.3, 0.4);
                    end;

                    if shared.addshake then
                        shared.addshake(10);
                    end;
                end;
            end },
        { 489, function(p925) -- Line: 3579
                -- upvalues: jets (copy)
                jets(p925, "StrongThruster", 0.5, 3);
            end },
        { 512, function(p926) -- Line: 3582
                -- upvalues: place (copy), Awaken2 (copy), upright (copy), cf (copy), emit (copy), slow (copy), burst (copy), spotlight (copy), Color3_fromRGB (copy), inside (copy), spiral (copy), LocalPlayer (copy), grade (copy), Color3_new_ret2 (copy), ambience (copy), glue (copy)
                local v927 = place(Awaken2.SlowmoEnd.Eff, upright(p926.root.CFrame) * cf(-1.19, 0, 0), 4);
                emit(v927);
                slow(v927, 0.1, 0.05, 1.2, 0.3);
                burst(Awaken2.SlowmoEnd.GlitchCube, v927.Hold);
                burst(Awaken2.SlowmoEnd.Mesh, v927.Main);
                spotlight(v927.Main:FindFirstChild("SpotlightPos"), Color3_fromRGB(255, 152, 34), 1.5, { 15, 35 }, { 0, 155 }, { 25, 98 }, "Bottom", true);
                local v928 = Awaken2.SlowmoEnd["#Glint"];
                local v929 = p926.char:FindFirstChild("#VIRABLADES");

                if v929 then
                    v929 = v929:FindFirstChild("Right");
                end;

                if v929 then
                    v929 = v929:FindFirstChild("Blade1");
                end;

                if v929 and v929.Transparency < 1 then
                    emit(inside(v928, v929, 3));
                end;

                local v930 = Awaken2.SlowmoEnd["#Glint"];
                local v931 = p926.char:FindFirstChild("#VIRABLADES");

                if v931 then
                    v931 = v931:FindFirstChild("Left");
                end;

                if v931 then
                    v931 = v931:FindFirstChild("Blade1");
                end;

                if v931 and v931.Transparency < 1 then
                    emit(inside(v930, v931, 3));
                end;

                spiral(Awaken2.SlowmoEnd.Trail, v927.Main.CFrame * cf(0, -3, 1), {
                    axis = "up",
                    scale = 0.5,
                    shrink = 0.001,
                    amount = { 3, 6 },
                    from = { 2, 3 },
                    to = { 11, 23 },
                    height = { 5.32, 35 },
                    turns = { -1.4, -0.8 },
                    time = { 1.5, 2.98 }
                });
                local Target = p926.data.Target;
                local v932 = p926.char == LocalPlayer.Character;

                if not v932 then
                    if Target == nil then
                        v932 = false;
                    else
                        v932 = Target == LocalPlayer.Character;
                    end;
                end;

                if v932 then
                    grade(0.01, 2, Color3_new_ret2, -0.15, 0, 1.35);
                    ambience(0.3, 1.3, 0.3, {
                        Brightness = 0,
                        ExposureCompensation = -1.5,
                        Ambient = Color3_fromRGB(17, 7, 7),
                        OutdoorAmbient = Color3_new_ret2,
                        ColorShift_Top = Color3_fromRGB(217, 217, 217),
                        ColorShift_Bottom = Color3_fromRGB(30, 20, 20)
                    });
                    glue(Awaken2.SlowmoEnd["#Cam"], 3);
                end;
            end }
    }
};

u7["Awaken Slash"] = function(p933, p934) -- Line: 3602
    -- upvalues: place (copy), EndDoubleSlash (copy), emit (copy), soil (copy), cf (copy), burst (copy), lamp (copy), Color3_fromRGB (copy), spiral (copy), tween (copy), seq (copy), u571 (copy), mapRay (copy), ring (copy), toss (copy), auraOn (copy), LocalPlayer (copy), SoundService (copy), destroyIn (copy), rebase (copy), holdSong (copy), whiteFlash (copy), u574 (ref), upright (copy), grade (copy)
    local Char = p933.Char;
    local Target = p933.Target;
    local At = p933.At;

    if not (At and Char) then
        return;
    end;

    local v935 = place(EndDoubleSlash.Impale, At, 7);
    emit(v935, soil(v935, 1.5));
    local v936 = place(EndDoubleSlash.Cuts, At * (cf(-2.297, 10.972, -2.056) * CFrame.Angles(-1.5707963267948966, -0.8726646259971648, 1.5707963267948966)), 3);
    emit(v936);
    burst(EndDoubleSlash.MeshMid, v935.Main);

    for _, v in ipairs({ "CutR", "CutL" }) do
        local v937 = v936:FindFirstChild(v);

        if v937 and v937:FindFirstChild("Hold") then
            burst(EndDoubleSlash.Mesh, v937.Hold);
        end;
    end;

    lamp(v935.Main, Color3_fromRGB(255, 32, 32), 1.32, 13, 32, 2);
    local SlashR = v935:FindFirstChild("SlashR");
    local SlashL = v935:FindFirstChild("SlashL");

    if SlashR then
        spiral(EndDoubleSlash.Trail, SlashR.CFrame * (cf(0, 0, 2) * CFrame.Angles(0, 0, 1.4835298641951802)), {
            scale = 0.7,
            shrink = 0.001,
            amount = { 2, 4 },
            from = { 12, 13 },
            to = { 14, 15 },
            height = { 1, 2 },
            turns = { 0.675, 1.23 },
            time = { 0.34, 0.7 }
        });
    end;

    if SlashL then
        spiral(EndDoubleSlash.Trail, SlashL.CFrame * (cf(0, 0, 2) * CFrame.Angles(0, 0, 1.4835298641951802)), {
            scale = 1,
            shrink = 0.001,
            amount = { 2, 4 },
            from = { 12, 13 },
            to = { 14, 15 },
            height = { 1, 2 },
            turns = { 0.675, 1.23 },
            time = { 0.4, 0.8 }
        });
    end;

    local v938 = cf(0, 0, 0) * CFrame.Angles(-4.71238898038469, 0, 0);

    if SlashR then
        tween(SlashR, 1.5, "Quad", {
            CFrame = SlashR.CFrame * v938
        });
    end;

    local v939 = cf(0, 0, 0) * CFrame.Angles(-4.71238898038469, 0, 0);

    if SlashL then
        tween(SlashL, 1.5, "Quad", {
            CFrame = SlashL.CFrame * v939
        });
    end;

    local v940 = At * cf(0, -2.3, 0);
    spiral(EndDoubleSlash.Trail, v940, {
        axis = "up",
        scale = 0.5,
        shrink = 0.001,
        amount = { 1, 3 },
        from = { 1, 5 },
        to = { 5, 36 },
        height = { 5.32, 35 },
        turns = { -1.4, -0.8 },
        time = { 1.5, 2.98 }
    });
    spiral(EndDoubleSlash.GlitchCubeTrail, v940, {
        axis = "up",
        scale = 2,
        shrink = 0.001,
        amount = { 1, 3 },
        from = { 5, 6 },
        to = { 5, 36 },
        height = { 5.32, 35 },
        turns = { -1.4, -0.8 },
        time = { 1.5, 2.98 }
    });

    if typeof(Target) == "Instance" and Target.Parent then
        seq(Target, u571.A);
    end;

    local v941 = mapRay(At.Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0));
    ring(v941, 3, 4, 0.9);
    ring(v941, 3, 5.6, 0.9900000000000001);
    ring(v941, 3, 7.839999999999999, 1.0890000000000002);
    ring(v941, 3, 10.975999999999997, 1.1979000000000004);
    ring(v941, 3, 15.366399999999997, 1.3176900000000005);
    ring(v941, 3, 21.512959999999993, 1.4494590000000005);
    toss(v941, 14, 1, 3, 30, 65, nil, 80);
    auraOn(Char);
    local Character = LocalPlayer.Character;

    if p934 then
        local AwakenCutscene = p934.sounds.AwakenCutscene;
        p934.sounds.AwakenCutscene = nil;

        if AwakenCutscene and (AwakenCutscene.Parent and AwakenCutscene.Parent ~= SoundService) then
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = workspace.Terrain;
            Attachment.WorldCFrame = At;
            AwakenCutscene.Parent = Attachment;
            destroyIn(Attachment, 6);
        end;

        local AwakenTheme = p934.sounds.AwakenTheme;
        p934.sounds.AwakenTheme = nil;

        if AwakenTheme and AwakenTheme.Parent then
            if Char == Character then
                rebase(AwakenTheme, 1, 0.5);
                holdSong(AwakenTheme, Char);
            elseif Target ~= nil and Target == Character then
                local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");

                if HumanoidRootPart then
                    AwakenTheme.Parent = HumanoidRootPart;
                    rebase(AwakenTheme, 1, 0.5);
                elseif AwakenTheme.Parent then
                    tween(AwakenTheme, 0.5, "Sine", {
                        Volume = 0
                    });
                    destroyIn(AwakenTheme, 0.55);
                end;
            end;
        end;
    end;

    if Character and (Char == Character or Target == Character) then
        local v942 = Character:FindFirstChildOfClass("Humanoid");
        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");

        if v942 then
            v942.CameraOffset = Vector3.new(0, Char == Character and 100 or 60, 0);
        end;

        whiteFlash(1);

        if u574 and u574.cast == p934 then
            local stop = u574.stop;

            if HumanoidRootPart then
                HumanoidRootPart = upright(HumanoidRootPart.CFrame) * CFrame.Angles(-0.39269908169872414, 0, 0);
            end;

            stop(Char == Character and "ease" or "snap", HumanoidRootPart);
        end;

        if shared.addshake then
            shared.addshake(10);
        end;

        local BlurEffect = Instance.new("BlurEffect");
        BlurEffect.Size = 45;
        BlurEffect.Parent = workspace.CurrentCamera;
        tween(BlurEffect, 2, "Exponential", {
            Size = 0
        });
        destroyIn(BlurEffect, 2.25);
        grade(0.1, 0, Color3_fromRGB(255, 46, 46), -0.87, 1.05, 5.25);
        grade(0.1, 1.5, Color3_fromRGB(255, 207, 207), 0.076, 0.05, 0.8);
    end;
end;

u7["Awaken End"] = function(p943) -- Line: 3689
    -- upvalues: u577 (copy)
    local v944 = u577[p943.Char];

    if v944 then
        v944.off();
    end;
end;

u7["Awaken Join"] = function(p945) -- Line: 3696
    -- upvalues: audio (copy), CollectionService (copy), auraOn (copy)
    local Char = p945.Char;
    local v946;

    if Char then
        v946 = Char:FindFirstChild("HumanoidRootPart");
    else
        v946 = Char;
    end;

    if not v946 then
        return;
    end;

    if p945.Since and p945.Since < 79.38 then
        local v947 = audio("AwakenTheme", v946, 1);
        CollectionService:AddTag(v947, "UltimateMusic");
        v947.TimePosition = p945.Since;
    end;

    if p945.Aura then
        auraOn(Char);
    end;
end;

local Color3_fromRGB2 = Color3.fromRGB;
local u948 = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" };

local function _(p949, p950, p951, p952, p953, p954) -- Line: 3717
    -- upvalues: cf (copy)
    local v955 = cf(p949, p950, p951);
    local math_rad_ret = math.rad(p952);
    local math_rad_ret2 = math.rad(p953);
    local math_rad_ret3 = math.rad(p954);

    return v955 * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3);
end;

local function _(p956) -- Line: 3721
    if shared.addshake then
        shared.addshake((math.min((p956 / 33) ^ 2 * 10, 10)));
    end;
end;

local function u962(p957, u958, p959) -- Line: 3727
    if not p957 then
        return;
    end;

    for _, descendant in ipairs(p957:GetDescendants()) do
        local u960 = descendant:IsA("ParticleEmitter");

        if (u960 or descendant:IsA("Beam") and not p959) and not descendant:HasTag("MatchGround") then
            task.delay(descendant:GetAttribute("EmitDelay") or 0, function() -- Line: 3734
                -- upvalues: descendant (copy), u960 (copy), u958 (copy)
                if not descendant.Parent then
                    return;
                end;

                local Attribute = descendant:GetAttribute("EmitCount");

                if u960 and Attribute then
                    descendant:Emit(Attribute);
                end;

                local v961 = u960 and u958 or descendant:GetAttribute("EmitDuration");

                if v961 and v961 > 0 then
                    descendant.Enabled = true;
                    task.delay(v961, function() -- Line: 3745
                        -- upvalues: descendant (ref)
                        descendant.Enabled = false;
                    end);
                end;
            end);
        end;
    end;
end;

local function _(p963, p964, p965) -- Line: 3754
    local v966 = p963:FindFirstChild("#VIRABLADES");

    if v966 then
        v966 = v966:FindFirstChild(p964);
    end;

    if v966 then
        v966 = v966:FindFirstChild(p965);
    end;

    return v966;
end;

local function _(p967, p968, p969, p970) -- Line: 3760
    -- upvalues: emit (copy), inside (copy)
    local v971 = p968:FindFirstChild("#VIRABLADES");

    if v971 then
        v971 = v971:FindFirstChild(p969);
    end;

    if v971 then
        v971 = v971:FindFirstChild("Blade1");
    end;

    if v971 and v971.Transparency < 1 then
        emit(inside(p967, v971, p970));
    end;
end;

local function u979(p972, p973, p974, p975, p976, p977, p978) -- Line: 3767
    -- upvalues: tween (copy), destroyIn (copy)
    if not p972 then
        return;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = p973;
    PointLight.Range = p975;
    PointLight.Brightness = math.min(p977, 40);
    PointLight.Shadows = p978 == true;
    PointLight.Parent = p972;
    tween(PointLight, p974, "Sine", {
        Brightness = 0,
        Range = p976
    });
    destroyIn(PointLight, p974);
end;

local function u983(p980) -- Line: 3781
    local v981 = {};

    for _, descendant in ipairs(p980:GetDescendants()) do
        local v982 = descendant:IsA("Accessory") and descendant:FindFirstChild("Handle");

        if v982 and v982:IsA("BasePart") then
            table.insert(v981, v982);
        end;
    end;

    return v981;
end;

local function _(p984, p985, p986) -- Line: 3792
    -- upvalues: tween (copy)
    if p984 then
        tween(p984, p986, "Quad", {
            CFrame = p984.CFrame * p985
        });
    end;
end;

local function u989(u987) -- Line: 3798
    -- upvalues: upright (copy), RunService (copy)
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.CFrame = upright(u987.CFrame);
    Part.Parent = workspace.Thrown;
    local u988 = RunService.Heartbeat:Connect(function() -- Line: 3808
        -- upvalues: u987 (copy), Part (copy), upright (ref)
        if u987.Parent then
            Part.CFrame = upright(u987.CFrame);
        end;
    end);
    task.delay(4, function() -- Line: 3813
        -- upvalues: u988 (copy), Part (copy)
        u988:Disconnect();
        Part:Destroy();
    end);

    return Part;
end;

local function u1007(u990, p991) -- Line: 3820
    -- upvalues: RunService (copy)
    if not u990 then
        return;
    end;

    local v992 = {};
    local u993 = {};

    for i, v in ipairs(p991) do
        local v994 = {
            time = v[1],
            tr = v[2],
            sp = v[3],
            w0 = v[4],
            w1 = v[5]
        };

        for i2, v2 in pairs(v992) do
            if v994[i2] == nil then
                v994[i2] = v2;
            end;
        end;

        u993[i] = v994;
        v992 = v994;
    end;

    local u995 = {};

    for _, descendant in ipairs(u990:GetDescendants()) do
        if descendant:IsA("Beam") then
            table.insert(u995, {
                beam = descendant,
                base = descendant.Transparency
            });
        end;
    end;

    local os_clock_ret = os.clock();
    local u996 = nil;

    local function v1006() -- Line: 3843
        -- upvalues: os_clock_ret (copy), u993 (copy), u995 (copy), u990 (copy), u996 (ref)
        local v997 = os.clock() - os_clock_ret;
        local u998 = u993[#u993];
        local u999 = u993[#u993];

        for i = 2, #u993 do
            if v997 < u993[i].time then
                u998 = u993[i - 1];
                u999 = u993[i];
                break;
            end;

            local _ = i;
        end;

        local u1000 = u998 == u999 and 1 or 1 - (1 - math.min((v997 - u998.time) / (u999.time - u998.time), 1)) ^ 2;

        local function _(p1001) -- Line: 3853
            -- upvalues: u998 (ref), u999 (ref), u1000 (copy)
            local v1002 = u998[p1001];
            local v1003 = u999[p1001];

            if v1002 == nil then
                return v1003;
            end;

            if v1003 == nil then
                return v1002;
            end;

            return v1002 + (v1003 - v1002) * u1000;
        end;

        local tr = u998.tr;
        local tr2 = u999.tr;

        if tr == nil then
            tr = tr2;
        elseif tr2 ~= nil then
            tr = tr + (tr2 - tr) * u1000;
        end;

        local sp = u998.sp;
        local sp2 = u999.sp;

        if sp == nil then
            sp = sp2;
        elseif sp2 ~= nil then
            sp = sp + (sp2 - sp) * u1000;
        end;

        local w0 = u998.w0;
        local w02 = u999.w0;

        if w0 == nil then
            w0 = w02;
        elseif w02 ~= nil then
            w0 = w0 + (w02 - w0) * u1000;
        end;

        local w1 = u998.w1;
        local w12 = u999.w1;

        if w1 == nil then
            w1 = w12;
        elseif w12 ~= nil then
            w1 = w1 + (w12 - w1) * u1000;
        end;

        for _, v in ipairs(u995) do
            if v.beam.Parent then
                local v1004;

                if tr then
                    v1004 = v;
                    local v1005 = {};

                    for _, v2 in ipairs(v.base.Keypoints) do
                        table.insert(v1005, NumberSequenceKeypoint.new(v2.Time, 1 - (1 - v2.Value) * (1 - tr)));
                    end;

                    v1004.beam.Transparency = NumberSequence.new(v1005);
                else
                    v1004 = v;
                end;

                v1004.beam.Enabled = true;

                if sp then
                    v1004.beam.TextureSpeed = sp;
                end;

                if w0 then
                    v1004.beam.Width0 = w0;
                end;

                if w1 then
                    v1004.beam.Width1 = w1;
                end;
            end;
        end;

        if u998 == u999 or not u990.Parent then
            u996:Disconnect();
        end;
    end;

    u996 = RunService.PreRender:Connect(v1006);
    v1006();
end;

local function u1014(p1008, p1009, p1010, p1011, p1012, p1013) -- Line: 3892
    -- upvalues: tween (copy), Color3_new_ret2 (copy), destroyIn (copy)
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Parent = workspace.CurrentCamera;
    local math_max_ret = math.max(p1008, 0.08);
    local math_max_ret2 = math.max(p1009, 0.15);
    tween(ColorCorrectionEffect, math_max_ret, "Sine", {
        TintColor = p1010,
        Brightness = math.clamp(p1011, -0.3, 0.3),
        Saturation = math.clamp(p1012, -1, 0.5),
        Contrast = math.min(p1013, 0.5)
    });
    task.delay(math_max_ret, function() -- Line: 3902
        -- upvalues: tween (ref), ColorCorrectionEffect (copy), math_max_ret2 (ref), Color3_new_ret2 (ref)
        tween(ColorCorrectionEffect, math_max_ret2, "Sine", {
            Brightness = 0,
            Saturation = 0,
            Contrast = 0,
            TintColor = Color3_new_ret2
        });
    end);
    destroyIn(ColorCorrectionEffect, math_max_ret + math_max_ret2 + 0.1);
end;

local u1015 = Color3_fromRGB2(255, 23, 23);
local u1016 = {
    A = {
        {
            0,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        },
        {
            0.2,
            Color3_new_ret,
            0.8,
            Color3_fromRGB_ret,
            0.8
        },
        {
            0.8,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            -1
        },
        {
            1,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        }
    },
    B = {
        {
            0,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        },
        {
            0.1,
            Color3_new_ret,
            0.8,
            Color3_fromRGB_ret,
            0.8
        },
        {
            0.25,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            -1
        },
        {
            0.75,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            -1
        },
        {
            0.85,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        }
    },
    C = {
        {
            0,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        },
        {
            0.1,
            Color3_new_ret,
            0.8,
            Color3_fromRGB_ret,
            0.8
        },
        {
            0.45,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            -1
        },
        {
            0.7,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        }
    },
    D = {
        {
            0,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        },
        {
            0.1,
            Color3_new_ret,
            0,
            Color3_fromRGB_ret,
            0
        },
        {
            0.6,
            Color3_new_ret,
            1,
            Color3_fromRGB_ret,
            1
        }
    }
};
local u1017 = {
    [35] = {
        0.05,
        0.2,
        Color3_fromRGB_ret3,
        0,
        0,
        0.2,
        20
    },
    [50] = {
        0.03,
        0.2,
        Color3_fromRGB_ret3,
        0,
        0,
        0.2,
        24
    },
    [91] = {
        0.1,
        0.4,
        Color3_fromRGB_ret3,
        -0.1,
        -0.1,
        0.65,
        24
    },
    [188] = {
        0,
        1.5,
        Color3_fromRGB2(255, 216, 216),
        0.15,
        0.1,
        0.65,
        24
    }
};

local function near(p1018, p1019, p1020) -- Line: 3922
    -- upvalues: shake (copy)
    shake(p1018, (math.min(p1019, 33) / 33) ^ 2 * 10, p1018.root.Position, p1020 or 0 or 0);
end;

local function crater(p1021, p1022, p1023, p1024, p1025) -- Line: 3926
    -- upvalues: ring (copy), mapRay (copy)
    ring(mapRay(p1021 + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0)), p1022, p1023, p1024, p1025);
end;

local function scatter(p1026, p1027, p1028, p1029, p1030) -- Line: 3930
    -- upvalues: toss (copy), mapRay (copy)
    local v1031 = mapRay(p1026 + Vector3.new(0, 0.1, 0), Vector3.new(0, -14, 0));
    local math_atan2_ret = math.atan2(20 * p1029, 30 * p1030);
    toss(v1031, p1027, p1028, 3 * p1028, 10 * p1029 + 10 * p1030, 50 * p1030, nil, math.deg(math_atan2_ret) * 2, 2);
end;

local function sparkOf(p1032) -- Line: 3934
    local Smoke = p1032:FindFirstChild("Smoke", true);

    if Smoke then
        for _, child in ipairs(Smoke:GetChildren()) do
            if child:IsA("Attachment") and child:FindFirstChild("sparks") then
                return child;
            end;
        end;

        return Smoke:FindFirstChildOfClass("Attachment");
    end;
end;

local function trackRoot(u1033, u1034, p1035, u1036) -- Line: 3947
    -- upvalues: RunService (copy), upright (copy)
    local u1038 = RunService.Heartbeat:Connect(function() -- Line: 3948
        -- upvalues: u1033 (copy), u1034 (copy), upright (ref), u1036 (copy)
        if u1033.Parent and u1034.Parent then
            local v1037 = upright(u1036 and u1034.CFrame * u1036 or u1034.CFrame);

            if u1033:IsA("Model") then
                u1033:PivotTo(v1037);

                return;
            end;

            u1033.CFrame = v1037;
        end;
    end);
    task.delay(p1035, function() -- Line: 3958
        -- upvalues: u1038 (copy)
        u1038:Disconnect();
    end);
end;

local function flatSound(p1039, p1040) -- Line: 3963
    -- upvalues: u3 (copy), SoundService (copy)
    local shared_sfx_ret = shared.sfx({
        SoundId = "rbxassetid://" .. u3[p1039][1],
        Volume = p1040,
        Parent = SoundService
    });
    shared_sfx_ret:Play();

    return shared_sfx_ret;
end;

local function ghost(p1041, u1042) -- Line: 3973
    -- upvalues: u948 (copy), u983 (copy), Color3_new_ret (copy), RunService (copy)
    local char = p1041.char;
    local root = p1041.root;
    local Model = Instance.new("Model");
    Model.Name = "VirusGhost";
    local v1043 = {};
    local u1044 = {};

    for _, v in ipairs(u948) do
        local v1045 = char:FindFirstChild(v);

        if v1045 and v1045:IsA("BasePart") then
            table.insert(v1043, v1045);
        end;
    end;

    for _, v in ipairs((u983(char))) do
        table.insert(v1043, v);
    end;

    for _, v in ipairs(v1043) do
        local v1046;

        if v:IsA("MeshPart") then
            v1046 = v:Clone();
            v1046:ClearAllChildren();
            v1046.TextureID = "";
        else
            v1046 = Instance.new("Part");
            v1046.Size = v.Size;
            local v1047 = v:FindFirstChildOfClass("SpecialMesh");

            if v1047 then
                local v1048 = v1047:Clone();
                v1048.TextureId = "";
                v1048.Parent = v1046;
            end;
        end;

        v1046.Anchored = true;
        v1046.CanCollide = false;
        v1046.CanQuery = false;
        v1046.CanTouch = false;
        v1046.CastShadow = false;
        v1046.Massless = true;
        v1046.Color = Color3_new_ret;
        v1046.Material = Enum.Material.Neon;
        v1046.Transparency = 1;
        v1046.CFrame = v.CFrame;
        v1046.Parent = Model;
        table.insert(u1044, { v1046, v });
    end;

    Model.Parent = workspace.Thrown;
    local os_clock_ret = os.clock();
    local u1049 = nil;
    u1049 = RunService.PreRender:Connect(function() -- Line: 4020
        -- upvalues: os_clock_ret (copy), root (copy), u1049 (ref), Model (copy), u1042 (copy), u1044 (copy)
        local v1050 = os.clock() - os_clock_ret;
        local math_min_ret = math.min(v1050, 0.6);

        if not root.Parent then
            u1049:Disconnect();
            Model:Destroy();

            return;
        end;

        local v1051 = CFrame.Angles(0, math.rad(math_min_ret * 50 + -60), 0) * -root.CFrame.LookVector;
        local v1052;

        if math_min_ret < 0.3 then
            v1052 = u1042 * math.sin(math_min_ret / 0.3 * 3.141592653589793 / 2);
        elseif math_min_ret < 0.39 then
            v1052 = u1042;
        else
            local v1053 = math.min((math_min_ret - 0.39) / 0.21, 1) * 3.141592653589793 / 2;
            v1052 = u1042 * (1 - math.sin(v1053));
        end;

        local v1054 = math.sin(math_min_ret / 0.6 * 3.141592653589793 / 2) * 0.1 + 0.9;

        for _, v in ipairs(u1044) do
            v[1].CFrame = v[2].CFrame + v1051 * v1052;
            v[1].Transparency = v1054;
        end;

        if math_min_ret >= 0.6 then
            u1049:Disconnect();
            Model:Destroy();
        end;
    end);
end;

local function chargeOn(p1055) -- Line: 4048
    -- upvalues: Kit (copy), upright (copy), place (copy), emit (copy), ground (copy), burst (copy), RunService (copy), inside (copy), u979 (copy), u1015 (copy), seq (copy), u1016 (copy), switch (copy), destroyIn (copy)
    local BigSlash = Kit.Cryptic.BigSlash;
    local v1056 = upright(p1055.root.CFrame);
    local root = p1055.root;
    local u1057 = place(BigSlash.Charge, v1056, 3);
    emit(u1057, ground(v1056));
    local u1058 = burst(BigSlash.Mesh.Charge, root, "auto");
    local u1059 = RunService.PreRender:Connect(function() -- Line: 4055
        -- upvalues: u1057 (copy), root (copy)
        if u1057.Parent and root.Parent then
            u1057:PivotTo(root.CFrame);
        end;
    end);
    local Glint = BigSlash.Glint;
    local v1060 = p1055.char:FindFirstChild("#VIRABLADES");

    if v1060 then
        v1060 = v1060:FindFirstChild("Right");
    end;

    if v1060 then
        v1060 = v1060:FindFirstChild("Blade1");
    end;

    if v1060 and v1060.Transparency < 1 then
        emit(inside(Glint, v1060, 1.5));
    end;

    u979(root, u1015, 0.6, 3, 11, 5);
    local u1061 = seq(p1055.char, u1016.B);

    function p1055.clean.charge() -- Line: 4063
        -- upvalues: u1059 (copy), u1058 (copy), switch (ref), u1057 (copy), destroyIn (ref), u1061 (copy)
        u1059:Disconnect();
        u1058();
        switch(u1057, false, "ParticleEmitter");
        destroyIn(u1057, 2);

        if u1061.Parent then
            u1061:Destroy();
        end;
    end;
end;

u6["Cryptic Rushdown"] = {
    last = 224,
    rows = {
        { 0, function(u1062) -- Line: 4076
                -- upvalues: Kit (copy), sound (copy), upright (copy), place (copy), emit (copy), ground (copy), RunService (copy), burst (copy), inside (copy), u979 (copy), u1015 (copy), seq (copy), u1016 (copy), ghost (copy), switch (copy), tween (copy), destroyIn (copy)
                local Cryptic = Kit.Cryptic;
                local root = u1062.root;
                u1062.sounds.CrypticRushdown = sound("CrypticRushdown", u1062.root);
                local v1063 = upright(u1062.root.CFrame);
                local u1064 = place(Cryptic.WindUp.Burst, v1063, 3);
                emit(u1064, ground(v1063));
                local u1065 = RunService.PreRender:Connect(function() -- Line: 4083
                    -- upvalues: u1064 (copy), root (copy)
                    if u1064.Parent and root.Parent then
                        u1064.CFrame = u1064.CFrame.Rotation + root.Position;
                    end;
                end);
                task.delay(1, function() -- Line: 4088
                    -- upvalues: u1065 (copy)
                    u1065:Disconnect();
                end);
                local u1066 = burst(Cryptic.WindUp.Mesh, root, "auto");
                local Glint = Cryptic.WindUp.Glint;
                local v1067 = u1062.char:FindFirstChild("#VIRABLADES");

                if v1067 then
                    v1067 = v1067:FindFirstChild("Right");
                end;

                if v1067 then
                    v1067 = v1067:FindFirstChild("Blade1");
                end;

                if v1067 and v1067.Transparency < 1 then
                    emit(inside(Glint, v1067, 1.5));
                end;

                u979(root, u1015, 0.9, 3, 11, 8);
                local u1068 = seq(u1062.char, u1016.A);
                ghost(u1062, 3);
                ghost(u1062, -3);

                function u1062.clean.windup() -- Line: 4097
                    -- upvalues: u1066 (copy), u1062 (copy), u1065 (copy), switch (ref), u1064 (copy), u1068 (copy), tween (ref), destroyIn (ref)
                    u1066();

                    if not u1062.cancelled then
                        return;
                    end;

                    u1065:Disconnect();
                    switch(u1064, false, "ParticleEmitter");

                    if u1068.Parent then
                        tween(u1068, 0.3, "Sine", {
                            FillTransparency = 1,
                            OutlineTransparency = 1
                        });
                        destroyIn(u1068, 0.3);
                    end;
                end;
            end },
        { 35, function(p1069) -- Line: 4110
                -- upvalues: Kit (copy), upright (copy), place (copy), cf (copy), colourUnder (copy), emit (copy), burst (copy), u979 (copy), u1015 (copy), sparkOf (copy), Color3_fromRGB2 (copy), inside (copy), spiral (copy), sound (copy), ring (copy), mapRay (copy), toss (copy), LocalPlayer (copy), push (copy), ahead (copy), u1014 (copy), Color3_fromRGB_ret3 (copy), shake (copy)
                local DoubleSlash = Kit.Cryptic.DoubleSlash;
                local v1070 = upright(p1069.root.CFrame);
                local v1071 = place(DoubleSlash.Slash, v1070 * cf(0, 0, -6.754), 4);
                local Pivot = v1071:GetPivot();
                local v1072 = colourUnder(Pivot.Position);
                emit(v1071, v1072);
                burst(DoubleSlash.Mesh.Slash, Pivot);
                burst(DoubleSlash.Mesh.Dash, Pivot);
                emit(place(DoubleSlash.Dash, v1070, 3), v1072);
                u979(p1069.torso, u1015, 0.6, 15, 8, 8);
                u979(sparkOf(v1071), Color3_fromRGB2(255, 98, 25), 0.4, 9, 4, 3);
                local Glint = DoubleSlash.Glint;
                local v1073 = p1069.char:FindFirstChild("#VIRABLADES");

                if v1073 then
                    v1073 = v1073:FindFirstChild("Left");
                end;

                if v1073 then
                    v1073 = v1073:FindFirstChild("Blade1");
                end;

                if v1073 and v1073.Transparency < 1 then
                    emit(inside(Glint, v1073, 1.5));
                end;

                local v1074 = Pivot * (cf(0, -1, -3) * CFrame.Angles(-0.3490658503988659, 0, -0.17453292519943295));
                spiral(Kit.Cryptic.Trail, v1074, {
                    height = 1,
                    scale = 0.7,
                    shrink = 0,
                    amount = { 2, 4 },
                    from = { 5, 9 },
                    to = { 11, 13 },
                    turns = { 0.5, 0.9 },
                    time = { 0.13, 0.43 }
                });
                spiral(Kit.Cryptic.GlitchPart, v1074, {
                    scale = 1,
                    shrink = 0,
                    glow = true,
                    amount = { 1, 3 },
                    from = { 5, 9 },
                    to = { 11, 13 },
                    height = { 1, 2 },
                    turns = { 0.33, 0.7 },
                    time = { 0.53, 0.9 }
                });
                local Position = (v1070 * cf(9.251, -0.848, -13.581)).Position;
                sound("CrypticRushdownCrater", Position);
                ring(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0)), 2, 1, 0.5, nil);
                toss(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -14, 0)), 3, 0.5, 1.5, 9, 30, nil, 36.86989764584402, 2);

                if p1069.char == LocalPlayer.Character then
                    push(p1069, {
                        speed = 77,
                        last = 0,
                        over = 1.1,
                        time = 1.1,
                        fly = true,
                        way = ahead,
                        force = Vector3.new(75000, 0, 75000)
                    });
                    u1014(0.05, 0.2, Color3_fromRGB_ret3, 0, 0, 0.2);
                end;

                shake(p1069, 3.6730945821854917, p1069.root.Position, 30);
            end },
        { 50, function(p1075) -- Line: 4136
                -- upvalues: Kit (copy), upright (copy), place (copy), cf (copy), emit (copy), ground (copy), burst (copy), u979 (copy), u1015 (copy), sparkOf (copy), Color3_fromRGB2 (copy), spiral (copy), sound (copy), ring (copy), mapRay (copy), toss (copy), chargeOn (copy), LocalPlayer (copy), push (copy), ahead (copy), u1014 (copy), Color3_fromRGB_ret3 (copy), shake (copy)
                local DoubleSlash = Kit.Cryptic.DoubleSlash;
                local v1076 = upright(p1075.root.CFrame);
                local v1077 = place(DoubleSlash.Slash2, v1076 * cf(0, 0, -2.642), 4);
                local Pivot = v1077:GetPivot();
                emit(v1077, ground(Pivot));
                burst(DoubleSlash.Mesh.Slash2, Pivot);
                u979(p1075.root, u1015, 0.6, 15, 8, 11);
                u979(sparkOf(v1077), Color3_fromRGB2(255, 136, 17), 0.4, 9, 4, 6);
                local v1078 = Pivot * (cf(0, -1, -1) * CFrame.Angles(-1.5707963267948966, 0.6981317007977318, 1.5707963267948966));
                spiral(Kit.Cryptic.Trail, v1078, {
                    height = 1,
                    scale = 0.7,
                    shrink = 0,
                    amount = { 2, 4 },
                    from = { 5, 9 },
                    to = { 11, 13 },
                    turns = { 0.55, 1.2 },
                    time = { 0.13, 0.43 }
                });
                spiral(Kit.Cryptic.GlitchPart, v1078, {
                    scale = 1,
                    shrink = 0,
                    glow = true,
                    amount = { 1, 3 },
                    from = { 5, 9 },
                    to = { 11, 13 },
                    height = { 1, 2 },
                    turns = { 0.33, 0.7 },
                    time = { 0.53, 0.9 }
                });
                local Position = (v1076 * cf(-2.612, -2.848, -13.859)).Position;
                sound("CrypticRushdownCrater", Position);
                ring(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0)), 3, 1.334, 0.5, nil);
                toss(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -14, 0)), 3, 0.5, 1.5, 9, 30, nil, 36.86989764584402, 2);
                chargeOn(p1075);

                if p1075.char == LocalPlayer.Character then
                    push(p1075, {
                        speed = 137,
                        last = 0,
                        over = 1.85,
                        time = 1.85,
                        fly = true,
                        way = ahead,
                        force = Vector3.new(75000, 0, 75000)
                    });
                    u1014(0.03, 0.2, Color3_fromRGB_ret3, 0, 0, 0.2);
                end;

                shake(p1075, 5.289256198347108, p1075.root.Position, 30);
            end },
        { 71, function(p1079) -- Line: 4159
                -- upvalues: LocalPlayer (copy), push (copy), ahead (copy)
                if p1079.char == LocalPlayer.Character then
                    push(p1079, {
                        speed = 33,
                        last = 44,
                        over = 0.7,
                        time = 0.7,
                        fly = true,
                        way = ahead,
                        force = Vector3.new(75000, 0, 75000)
                    });

                    if shared.addshake then
                        shared.addshake(1.322314049586777);
                    end;
                end;
            end },
        { 84, function(p1080) -- Line: 4165
                -- upvalues: upright (copy), cf (copy), emit (copy), place (copy), Kit (copy), ground (copy), u979 (copy), u1015 (copy)
                local v1081 = upright(p1080.root.CFrame) * cf(1.936, 0, 3.209);
                emit(place(Kit.Cryptic.BigSlash.Dash, v1081, 3), ground(v1081));
                u979(p1080.root, u1015, 0.32, 6, 9, 4);
            end },
        { 91, function(p1082) -- Line: 4170
                -- upvalues: Kit (copy), upright (copy), cf (copy), place (copy), emit (copy), ground (copy), burst (copy), u979 (copy), u1015 (copy), tween (copy), u1007 (copy), sound (copy), ring (copy), mapRay (copy), toss (copy), spiral (copy), LocalPlayer (copy), push (copy), ahead (copy), u1014 (copy), Color3_fromRGB_ret3 (copy), shake (copy)
                local charge2 = p1082.clean.charge;
                p1082.clean.charge = nil;

                if charge2 then
                    charge2();
                end;

                local BigSlash = Kit.Cryptic.BigSlash;
                local v1083 = upright(p1082.root.CFrame);
                local v1084 = v1083 * cf(0, 0, -3);
                local v1085 = place(BigSlash.Slash, v1084 * cf(0.911, 0, 1.089), 5);
                emit(v1085, ground(v1084));
                burst(BigSlash.Mesh.Slash, v1084);
                u979(v1085.Slash, u1015, 0.7, 32, 9, 6);
                local Hold = v1085.Hold;
                local CFrame_Angles_ret2 = CFrame.Angles(0, 2.2689280275926285, 0);

                if Hold then
                    tween(Hold, 2, "Quad", {
                        CFrame = Hold.CFrame * CFrame_Angles_ret2
                    });
                end;

                u1007(v1085.SlashBeam, { { 0, 0, -4, 32, 1 }, { 0.5, -0.2, -1, 0, 0 } });
                local Position = (v1083 * cf(0, 0, -12)).Position;
                sound("CrypticRushdownCrater", Position);
                ring(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0)), 7, 9.5, 1.4, true);
                ring(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0)), 4, 3, 0.925, nil);
                toss(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -14, 0)), 9, 0.85, 2.55, 20, 50, nil, 67.38013505195957, 2);
                local v1086 = v1085:GetPivot() * cf(0, -1, -1);
                spiral(Kit.Cryptic.Trail, v1086, {
                    height = 1,
                    scale = 1,
                    shrink = 0.001,
                    amount = { 2, 5 },
                    from = { 12, 15 },
                    to = { 16, 22 },
                    turns = { -1.2, -0.55 },
                    time = { 0.23, 0.54 }
                });
                spiral(Kit.Cryptic.GlitchPart, v1086, {
                    scale = 1,
                    shrink = 0,
                    glow = true,
                    amount = { 3, 6 },
                    from = { 13, 18 },
                    to = { 18, 34 },
                    height = { -3, 5 },
                    turns = { -0.7, -0.33 },
                    time = { 0.7, 1.6 }
                });

                if p1082.char == LocalPlayer.Character then
                    push(p1082, {
                        speed = 80,
                        last = 0,
                        over = 1.7,
                        time = 1.7,
                        fly = true,
                        way = ahead,
                        force = Vector3.new(75000, 0, 75000)
                    });
                    u1014(0.1, 0.4, Color3_fromRGB_ret3, -0.1, -0.1, 0.65);
                end;

                shake(p1082, 5.289256198347108, p1082.root.Position, 45);
            end },
        { 128, function(p1087) -- Line: 4195
                -- upvalues: Kit (copy), upright (copy), place (copy), emit (copy), ground (copy), trackRoot (copy), burst (copy), inside (copy), destroyIn (copy), u1007 (copy), u979 (copy), u1015 (copy), LocalPlayer (copy), push (copy), ahead (copy)
                local SpinSlash = Kit.Cryptic.SpinSlash;
                local root = p1087.root;
                local v1088 = upright(p1087.root.CFrame);
                local v1089 = place(SpinSlash.Dash, v1088, 3);
                emit(v1089, ground(v1088));
                trackRoot(v1089, root, 1.2);
                burst(SpinSlash.Mesh.Dash, root, "auto");
                burst(SpinSlash.Mesh.Character, p1087.torso, "auto");
                local v1090 = p1087.char:FindFirstChild("#VIRABLADES");

                if v1090 then
                    v1090 = v1090:FindFirstChild("Right");
                end;

                if v1090 then
                    v1090 = v1090:FindFirstChild("Blade1");
                end;

                if v1090 then
                    emit(inside(SpinSlash["#Glint"], v1090, 3));
                end;

                local v1091 = SpinSlash["#Spin"];
                local torso = p1087.torso;
                local v1092;

                if torso then
                    v1092 = v1091:Clone();
                    v1092.Parent = torso;
                    destroyIn(v1092, 3);
                else
                    v1092 = nil;
                end;

                emit(v1092);
                u1007(v1092, { { 0, 0, 4, 3, 3 }, { 0.45, 0, 3, 3, 3 }, { 0.66, 1, 0.5, 2, 2 } });
                u979(root, u1015, 0.55, 4, 11, 9);

                if p1087.char == LocalPlayer.Character then
                    push(p1087, {
                        speed = 170,
                        last = 0,
                        over = 2.5,
                        time = 2.5,
                        fly = true,
                        way = ahead,
                        force = Vector3.new(75000, 0, 75000)
                    });

                    if shared.addshake then
                        shared.addshake(5.289256198347108);
                    end;
                end;
            end },
        { 136, function(p1093) -- Line: 4217
                -- upvalues: upright (copy), place (copy), Kit (copy), emit (copy), ground (copy), trackRoot (copy), cf (copy), switch (copy), u979 (copy), Color3_fromRGB2 (copy), seq (copy), u1016 (copy)
                local v1094 = upright(p1093.root.CFrame);
                local u1095 = place(Kit.Cryptic.SpinSlash.GroundHit, v1094, 3);
                emit(u1095, ground(v1094));
                trackRoot(u1095, p1093.root, 0.35, cf(0, -2.5, 0));
                switch(u1095.GroundEnable, true, "ParticleEmitter");
                task.delay(0.35, function() -- Line: 4223
                    -- upvalues: switch (ref), u1095 (copy)
                    switch(u1095, false, "ParticleEmitter");
                end);
                u979(u1095, Color3_fromRGB2(255, 78, 19), 0.5, 9, 4, 9);
                seq(p1093.char, u1016.C);
            end },
        { 176, function(p1096) -- Line: 4229
                -- upvalues: Kit (copy), seq (copy), u1016 (copy), upright (copy), place (copy), emit (copy), ground (copy), trackRoot (copy), burst (copy), u979 (copy), u1015 (copy), cf (copy), sound (copy), ring (copy), mapRay (copy), toss (copy), tween (copy), spiral (copy), LocalPlayer (copy), push (copy), ahead (copy)
                local CorruptedSlash = Kit.Cryptic.CorruptedSlash;
                local root = p1096.root;
                seq(p1096.char, u1016.D);
                local v1097 = upright(p1096.root.CFrame);
                local v1098 = place(CorruptedSlash.Dash, v1097, 3);
                emit(v1098, ground(v1097));
                trackRoot(v1098, root, 1);
                burst(CorruptedSlash.Mesh.SlashesFast, root, "auto");
                u979(root, u1015, 0.8, 19, 11, 7);
                local v1099 = place(CorruptedSlash.SlashesFast, v1097, 3);
                emit(v1099, ground(v1097));
                trackRoot(v1099, root, 1);
                local Position = (v1097 * cf(0, 0, -8)).Position;
                sound("CrypticRushdownCrater", Position);
                ring(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0)), 4, 4.5, 1, true);
                ring(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0)), 3, 2, 0.7, nil);
                toss(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -14, 0)), 5, 0.6, 1.7999999999999998, 13, 35, nil, 59.48976259388444, 2);
                v1099.Hold.CFrame = v1097;
                local Hold = v1099.Hold;
                local CFrame_Angles_ret2 = CFrame.Angles(0, -1.1344640137963142, 0);

                if Hold then
                    tween(Hold, 1.2, "Quad", {
                        CFrame = Hold.CFrame * CFrame_Angles_ret2
                    });
                end;

                spiral(Kit.Cryptic.Trail, v1099.Hold, {
                    follow = true,
                    height = 1,
                    scale = 1,
                    shrink = 0.001,
                    amount = { 2, 5 },
                    from = { 8, 10 },
                    to = { 11, 13 },
                    turns = { 0.76, 1.76 },
                    time = { 0.23, 0.67 }
                });

                if p1096.char == LocalPlayer.Character then
                    push(p1096, {
                        speed = 125,
                        last = 0,
                        over = 1.3,
                        time = 0.75,
                        fly = true,
                        way = ahead,
                        force = Vector3.new(75000, 0, 75000)
                    });

                    if shared.addshake then
                        shared.addshake(5.289256198347108);
                    end;
                end;
            end },
        { 188, function(p1100) -- Line: 4255
                -- upvalues: Kit (copy), upright (copy), place (copy), emit (copy), ground (copy), trackRoot (copy), cf (copy), sound (copy), ring (copy), mapRay (copy), toss (copy), burst (copy), tween (copy), spiral (copy), u979 (copy), u1015 (copy), LocalPlayer (copy), u1014 (copy), Color3_fromRGB2 (copy), shake (copy)
                local CorruptedSlash = Kit.Cryptic.CorruptedSlash;
                local root = p1100.root;
                p1100.sounds.CrypticRushdown = nil;
                local v1101 = upright(p1100.root.CFrame);
                local v1102 = place(CorruptedSlash.LastSlash, v1101, 5);
                emit(v1102, ground(v1101));
                trackRoot(v1102, root, 0.5);
                local Position = (v1101 * cf(0.91, 0, -1.18)).Position;
                sound("CrypticRushdownCrater2", Position);
                ring(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0)), 8, 16, 1.8, true);
                ring(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0)), 6, 9.5, 1.4, nil);
                ring(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0)), 3, 3, 0.925, nil);
                toss(mapRay(Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -14, 0)), 10, 0.9, 2.7, 23, 60, nil, 62.85913122967703, 2);
                burst(CorruptedSlash.Mesh.LastSlash, root, "auto");
                v1102.Hold.CFrame = v1101;
                local Hold = v1102.Hold;
                local CFrame_Angles_ret2 = CFrame.Angles(0, -1.9373154697137058, 0);

                if Hold then
                    tween(Hold, 2.5, "Quad", {
                        CFrame = Hold.CFrame * CFrame_Angles_ret2
                    });
                end;

                spiral(Kit.Cryptic.GlitchPart, v1102.Hold, {
                    follow = true,
                    scale = 1,
                    shrink = 0.001,
                    amount = { 2, 5 },
                    from = { 13, 15 },
                    to = { 23, 30 },
                    height = { 1, 3 },
                    turns = { 0.34, 0.89 },
                    time = { 0.54, 2.34 }
                });
                spiral(CorruptedSlash.SlashTrail, v1102.Hold, {
                    follow = true,
                    height = 1,
                    scale = 1,
                    shrink = 0.001,
                    amount = { 2, 5 },
                    from = { 8, 10 },
                    to = { 11, 13 },
                    turns = { 0.76, 1.76 },
                    time = { 0.23, 0.67 }
                });
                spiral(CorruptedSlash.LastSlashTrail, v1102.Hold, {
                    follow = true,
                    scale = 1,
                    shrink = 0.001,
                    spin = 0,
                    amount = { 3, 6 },
                    from = { 18, 19 },
                    to = { 22, 29 },
                    height = { -2, 9 },
                    turns = { 0.23, 0.43 },
                    time = { 0.34, 0.98 }
                });
                u979(root, u1015, 1.5, 32, 5, 3);

                if p1100.char == LocalPlayer.Character then
                    u1014(0, 1.5, Color3_fromRGB2(255, 216, 216), 0.15, 0.1, 0.65);
                end;

                shake(p1100, 5.289256198347108, p1100.root.Position, 25);
            end }
    }
};

u7["Cryptic Hit"] = function(p1103) -- Line: 4285
    -- upvalues: blackened (copy), LocalPlayer (copy), Random_new_ret (copy), u3 (copy), SoundService (copy), sound (copy), u1017 (copy), u1014 (copy)
    blackened(p1103.Flash);
    local v1104 = p1103.Char == LocalPlayer.Character;

    for _, v in ipairs(p1103.Sound or {}) do
        if typeof(v) == "Instance" and v.Parent then
            local v1105 = "CrypticRushdownHit" .. Random_new_ret:NextInteger(1, 4);
            local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

            if v1104 then
                shared.sfx({
                    Volume = 5,
                    SoundId = "rbxassetid://" .. u3[v1105][1],
                    Parent = SoundService
                }):Play();
            elseif HumanoidRootPart then
                sound(v1105, HumanoidRootPart);
            end;

            local v1106;

            if v == LocalPlayer.Character then
                v1106 = u1017[p1103.Beat];
            else
                v1106 = false;
            end;

            if v1106 then
                u1014(v1106[1], v1106[2], v1106[3], v1106[4], v1106[5], v1106[6]);
                local v1107 = v1106[7];

                if shared.addshake then
                    shared.addshake((math.min((v1107 / 33) ^ 2 * 10, 10)));
                end;
            end;
        end;
    end;
end;

local u1108 = {};
local u1109 = Color3_fromRGB2(255, 66, 66);

local function drive(p1110, p1111, u1112, u1113) -- Line: 4309
    -- upvalues: LocalPlayer (copy), u192 (ref), RunService (copy)
    if p1110.char == LocalPlayer.Character then
        if u192 then
            u192.con:Disconnect();
            u192.body:Destroy();
            u192 = nil;
        end;

        local root = p1110.root;
        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.Name = "VirusPush";
        BodyVelocity.MaxForce = p1111;
        BodyVelocity.Velocity = u1112(0, root);
        BodyVelocity.Parent = root;
        local u1114 = {
            body = BodyVelocity
        };
        local u1115 = 0;
        u1114.con = RunService.PreSimulation:Connect(function(p1116) -- Line: 4322
            -- upvalues: u1115 (ref), u1113 (copy), root (copy), u192 (ref), u1114 (copy), BodyVelocity (copy), u1112 (copy)
            u1115 = u1115 + p1116;

            if u1113 > u1115 then
                local v1117 = root;

                if v1117.Parent and v1117.Parent:FindFirstChild("Ragdoll") == nil then
                    BodyVelocity.Velocity = u1112(u1115, root);

                    return;
                end;
            end;

            if u192 == u1114 then
                if u192 then
                    u192.con:Disconnect();
                    u192.body:Destroy();
                    u192 = nil;
                end;
            else
                u1114.con:Disconnect();
                BodyVelocity:Destroy();
            end;
        end);
        u192 = u1114;

        return u1114;
    end;
end;

local function surfaceAt(p1118, p1119, p1120) -- Line: 4339
    local v1121 = p1120:Dot(p1119);

    if math.abs(v1121) > 0.999 then
        p1120 = workspace.CurrentCamera.CFrame.RightVector;
    end;

    return CFrame.lookAlong(p1118, p1120 - p1119 * p1120:Dot(p1119), p1119);
end;

local function standingOn(p1122) -- Line: 4346
    -- upvalues: mapRay (copy)
    return mapRay(p1122.Position, Vector3.new(0, -4, 0)) ~= nil;
end;

local function markersOn(p1123) -- Line: 4350
    -- upvalues: LocalPlayer (copy), Kit (copy), tween (copy), RunService (copy), destroyIn (copy)
    if p1123.char ~= LocalPlayer.Character then
        return;
    end;

    local u1124 = {};

    for _, child in ipairs(workspace.Live:GetChildren()) do
        local v1125;

        if child == p1123.char then
            v1125 = false;
        else
            v1125 = child:FindFirstChild("HumanoidRootPart");
        end;

        if v1125 and child:FindFirstChildOfClass("Humanoid") then
            local v1126 = Kit.Viral.Tracker:Clone();
            v1126.Adornee = v1125;
            v1126.Parent = LocalPlayer.PlayerGui;
            local Glow = v1126.Glow;

            for _, v in ipairs({ Glow, Glow.Icon, Glow.Outline }) do
                tween(v, 0.5, "Exponential", {
                    ImageTransparency = 0
                });
            end;

            table.insert(u1124, v1126);
        end;
    end;

    local u1128 = RunService.PreRender:Connect(function(p1127) -- Line: 4368
        -- upvalues: u1124 (copy)
        for _, v in ipairs(u1124) do
            if v.Parent then
                local Glow = v.Glow;
                Glow.Rotation = Glow.Rotation + 350 * p1127;
            end;
        end;
    end);

    function p1123.clean.markers() -- Line: 4375
        -- upvalues: u1124 (copy), tween (ref), destroyIn (ref), u1128 (copy)
        for _, v in ipairs(u1124) do
            local Glow = v:FindFirstChild("Glow");
            local v1129;

            if Glow then
                v1129 = v;

                for _, v2 in ipairs({ Glow, Glow.Icon, Glow.Outline }) do
                    tween(v2, 0.5, "Exponential", {
                        ImageTransparency = 1
                    });
                end;
            else
                v1129 = v;
            end;

            destroyIn(v1129, 0.55);
        end;

        task.delay(0.55, function() -- Line: 4385
            -- upvalues: u1128 (ref)
            u1128:Disconnect();
        end);
    end;
end;

u6["Viral Cut"] = {
    last = 88,
    rows = {
        { 0, function(p1130) -- Line: 4393
                -- upvalues: Kit (copy), sound (copy), sendAim (copy), upright (copy), mapRay (copy), cf (copy), emit (copy), ground (copy), destroyIn (copy), burst (copy), u979 (copy), u1109 (copy), hurtFlash (copy), spiral (copy), RunService (copy), LocalPlayer (copy), push (copy), behind (copy)
                local Viral = Kit.Viral;
                local root = p1130.root;
                p1130.sounds.ViralCutUser = sound("ViralCutUser", p1130.root);
                sendAim(p1130);
                local v1131 = upright(p1130.root.CFrame);
                local v1132 = Viral.BackDash.Dash:Clone();

                if mapRay(v1131.Position, Vector3.new(0, -4, 0)) == nil then
                    v1132.g:Destroy();
                end;

                v1132:PivotTo(v1131 * (cf(0, 0, 0) * CFrame.Angles(0, 3.141592653589793, 0)));
                v1132.Parent = workspace.Thrown;
                emit(v1132, ground(v1131));
                destroyIn(v1132, 2.5);
                burst(Viral.BackDash.Mesh, root, "auto");
                u979(root, u1109, 0.5, 8, 2, 5);
                hurtFlash(p1130.char);
                local Attachment = Instance.new("Attachment");
                Attachment.CFrame = cf(0, -3, 0) * CFrame.Angles(-1.5707963267948966, 3.141592653589793, 0);
                Attachment.Parent = root;
                destroyIn(Attachment, 1);
                spiral(Viral.BackDash.TrailEnd, Attachment, {
                    follow = true,
                    time = 0.2,
                    scale = 0.05,
                    shrink = 0.001,
                    amount = { 1, 2 },
                    from = { 1, 2 },
                    to = { 1.5, 3 },
                    height = { 4, 10 },
                    turns = { -1.4, -0.8 }
                });
                local Attachment2 = Instance.new("Attachment");
                Attachment2.CFrame = cf(0, 0, 0) * CFrame.Angles(1.5707963267948966, 0, 0);
                Attachment2.Parent = root;
                local os_clock_ret = os.clock();
                local u1135 = RunService.PreRender:Connect(function() -- Line: 4419
                    -- upvalues: Attachment2 (copy), cf (ref), os_clock_ret (copy)
                    if Attachment2.Parent then
                        local v1133 = cf(0, 0, 0) * CFrame.Angles(1.5707963267948966, 0, 0);
                        local v1134 = 4 * (os.clock() - os_clock_ret);
                        Attachment2.CFrame = v1133 * CFrame.Angles(0, v1134, 0);
                    end;
                end);
                task.delay(1, function() -- Line: 4424
                    -- upvalues: u1135 (copy), Attachment2 (copy)
                    u1135:Disconnect();
                    Attachment2:Destroy();
                end);
                local u1136 = {
                    follow = true,
                    scale = 1.7,
                    shrink = 0.01,
                    spin = 25,
                    glow = true,
                    amount = { 2, 3 },
                    from = { 3.5, 4.5 },
                    to = { 3.5, 4.5 },
                    height = { -1, 1.5 },
                    turns = { 0.65, 0.9 },
                    time = { 0.4, 0.6 }
                };
                spiral(Viral.GlitchCubeTrail, Attachment2, u1136);
                task.delay(0.2, function() -- Line: 4430
                    -- upvalues: Attachment2 (copy), spiral (ref), Viral (copy), u1136 (copy)
                    if Attachment2.Parent then
                        spiral(Viral.GlitchCubeTrail, Attachment2, u1136);
                    end;
                end);

                if p1130.char == LocalPlayer.Character then
                    push(p1130, {
                        speed = 170,
                        last = 0,
                        over = 1,
                        time = 1,
                        fly = true,
                        way = behind,
                        force = Vector3.new(75000, 0, 75000)
                    });

                    if shared.addshake then
                        shared.addshake(2.6538108356290175);
                    end;
                end;
            end },
        { 14, function(p1137) -- Line: 4440
                -- upvalues: Kit (copy), upright (copy), mapRay (copy), cf (copy), emit (copy), ground (copy), destroyIn (copy), burst (copy), u989 (copy), u962 (copy), darkFlash (copy), spiral (copy), LocalPlayer (copy), drive (copy), lookFlat (copy), u1014 (copy), Color3_new_ret2 (copy), markersOn (copy)
                local Jump = Kit.Viral.Jump;
                local root = p1137.root;
                local v1138 = upright(p1137.root.CFrame);
                local v1139 = Jump.FlyingEmit:Clone();

                if mapRay(v1138.Position, Vector3.new(0, -4, 0)) == nil then
                    v1139.G:Destroy();
                end;

                v1139:PivotTo(v1138 * (cf(0, 0, 0) * CFrame.Angles(-0.6108652381980153, 3.141592653589793, 0)));
                v1139.Parent = workspace.Thrown;
                emit(v1139, ground(v1138));
                destroyIn(v1139, 2.5);
                burst(Jump.Mesh.Jump, v1138 * (cf(0, 0, 0) * CFrame.Angles(0.6108652381980153, 3.141592653589793, 0)));
                local v1140 = u989(root);
                destroyIn(v1140, 2);
                burst(Jump.Mesh.Aura, v1140, "auto");

                for _, v in ipairs({ "Aura", "End" }) do
                    local v1141 = Jump[v]:Clone();
                    v1141.Anchored = false;
                    v1141.Massless = true;
                    v1141.CanCollide = false;
                    v1141.Attach.Part0 = root;
                    v1141.Parent = workspace.Thrown;
                    destroyIn(v1141, 2.5);

                    if v == "Aura" then
                        u962(v1141, 0.3, true);
                    else
                        emit(v1141);
                    end;
                end;

                darkFlash(p1137.char);
                local v1142 = v1138 * cf(0, -3, 0);
                spiral(Jump.BezierParts.Trail, v1142 * (cf(0, 0, 0) * CFrame.Angles(0.6108652381980153, 3.141592653589793, 0)) * (cf(0, 0, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)), {
                    scale = 0.1,
                    shrink = 0.001,
                    amount = { 1, 2 },
                    from = { 1, 2 },
                    to = { 2, 8 },
                    height = { 18, 30 },
                    turns = { -1.4, -0.8 },
                    time = { 0.25, 0.6 }
                });
                spiral(Kit.Viral.GlitchCubeTrail, v1142 * (cf(0, 0, 0) * CFrame.Angles(-0.6108652381980153, 3.141592653589793, 0)) * (cf(0, 0, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)), {
                    scale = 2,
                    shrink = 0.001,
                    glow = true,
                    amount = { 1, 2 },
                    from = { 1, 2 },
                    to = { 2, 8 },
                    height = { 18, 30 },
                    turns = { -1.4, -0.8 },
                    time = { 0.5, 1 }
                });

                if p1137.char == LocalPlayer.Character then
                    p1137.jump = drive(p1137, Vector3.new(75000, 75000, 75000), function(p1143, p1144) -- Line: 4475
                        -- upvalues: lookFlat (ref)
                        local v1145 = -lookFlat(p1144.CFrame) * 140;
                        local v1146 = p1143 / 1.75;
                        local v1147 = 150 * (1 - (1 - (1 - math.min(p1143 / 0.8, 1)) ^ 2)) - 40 * p1143;

                        return v1145 * (1 - (v1146 >= 1 and 1 or 1 - 2 ^ (-10 * v1146))) + Vector3.new(0, v1147, 0);
                    end, 3);

                    if shared.addshake then
                        shared.addshake(3.6730945821854917);
                    end;

                    u1014(0.65, 0.25, Color3_new_ret2, -0.25, 0, 0.8);
                    markersOn(p1137);
                end;
            end },
        { 26, function(p1148) -- Line: 4483
                -- upvalues: LocalPlayer (copy), u192 (ref), aim (copy), RunService (copy), level (copy)
                if p1148.char ~= LocalPlayer.Character or (not p1148.jump or u192 ~= p1148.jump) then
                    return;
                end;

                aim(p1148, 0.35, {
                    steep = true
                });
                local jump = p1148.jump;
                local u1149 = nil;
                u1149 = RunService.PreRender:Connect(function() -- Line: 4490
                    -- upvalues: u192 (ref), jump (copy), u1149 (ref), level (ref)
                    if u192 ~= jump then
                        u1149:Disconnect();
                        level();
                    end;
                end);

                function p1148.clean.aim() -- Line: 4496
                    -- upvalues: u1149 (ref)
                    u1149:Disconnect();
                end;
            end },
        { 65, function(p1150) -- Line: 4500
                -- upvalues: LocalPlayer (copy), u1014 (copy), Color3_fromRGB_ret3 (copy), drive (copy)
                if p1150.char ~= LocalPlayer.Character then
                    return;
                end;

                u1014(0, 0.4, Color3_fromRGB_ret3, -0.1, -0.1, 0.65);

                if shared.addshake then
                    shared.addshake(2.6538108356290175);
                end;

                drive(p1150, Vector3.new(150000, 150000, 150000), function(p1151) -- Line: 4506
                    return -workspace.CurrentCamera.CFrame.LookVector * 170 * (1 - (p1151 >= 1 and 1 or 1 - 2 ^ (-10 * p1151))) + Vector3.new(0, -120 * p1151, 0);
                end, 0.4);
                local markers = p1150.clean.markers;
                p1150.clean.markers = nil;

                if markers then
                    markers();
                end;
            end }
    }
};

u7["Viral Shot"] = function(u1152) -- Line: 4515
    -- upvalues: Kit (copy), u1108 (copy), sound (copy), burst (copy), emit (copy), switch (copy), u979 (copy), Color3_fromRGB_ret4 (copy), RunService (copy), place (copy), spiral (copy), cf (copy), tween (copy), u1109 (copy), seq (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), Color3_fromRGB2 (copy)
    local SlashEnd = Kit.Viral.SlashEnd;
    local From = u1152.From;
    local To = u1152.To;
    local u1153 = (To - From).Magnitude > 0.01 and CFrame.lookAt(From, To).Rotation or CFrame.identity;
    local math_max_ret = math.max((To - From).Magnitude / 220 * 0.6, 0.016666666666666666);
    local u1154 = SlashEnd.Projectile:Clone();
    u1154.CFrame = u1153 + From;
    u1154.Parent = workspace.Thrown;
    local u1155 = {
        wave = u1154
    };
    u1108[u1152.Id] = u1155;
    u1155.sound = sound("ViralCutProjectile", u1154);
    u1155.sound.Looped = true;
    u1155.stop = burst(SlashEnd.Mesh.Projectile, u1154, "auto");
    emit(u1154);
    switch(u1154, true, "Beam");
    u979(u1154, Color3_fromRGB_ret4, 1, 11, 11, 5, true);
    local os_clock_ret = os.clock();
    u1155.con = RunService.PreRender:Connect(function() -- Line: 4532
        -- upvalues: os_clock_ret (copy), math_max_ret (copy), u1154 (copy), u1153 (copy), From (copy), To (copy), u1155 (copy)
        local v1156 = (os.clock() - os_clock_ret) / math_max_ret;
        u1154.CFrame = (u1153 + From):Lerp(u1153 + To, v1156);

        if v1156 >= 1 then
            u1155.con:Disconnect();
        end;
    end);
    task.delay(10, function() -- Line: 4539
        -- upvalues: u1108 (ref), u1152 (copy), u1155 (copy), u1154 (copy)
        if u1108[u1152.Id] == u1155 then
            u1108[u1152.Id] = nil;
            u1155.con:Disconnect();
            u1155.sound:Destroy();
            u1154:Destroy();
        end;
    end);
    local v1157 = u1153 + From;
    local v1158 = place(SlashEnd.Slash, v1157, 2.5);
    v1158.Hold.CFrame = v1157;
    emit(v1158);
    spiral(Kit.Viral.GlitchCubeTrail, v1157 * (cf(0, 0, 0) * CFrame.Angles(0, 0, -0.17453292519943295)), {
        scale = 1.7,
        shrink = 0.001,
        amount = { 1, 3 },
        from = { 7, 10 },
        to = { 10, 16 },
        height = { -2, 3 },
        turns = { 0.33, 0.7 },
        time = { 0.3, 1.3 }
    });
    local Hold = v1158.Hold;
    local CFrame_Angles_ret2 = CFrame.Angles(0, 0.6981317007977318, 0);

    if Hold then
        tween(Hold, 1.5, "Quad", {
            CFrame = Hold.CFrame * CFrame_Angles_ret2
        });
    end;

    local Char = u1152.Char;
    local v1159;

    if Char then
        v1159 = Char:FindFirstChild("HumanoidRootPart");
    else
        v1159 = Char;
    end;

    burst(SlashEnd.Mesh.Slash, v1159 or v1157, "auto");

    if v1159 then
        u979(Char:FindFirstChild("Torso") or v1159, u1109, 0.5, 8, 2, 5);
        seq(Char, {
            {
                0,
                Color3_new_ret,
                0,
                Color3_fromRGB_ret,
                0
            },
            {
                0.35,
                Color3_fromRGB2(255, 47, 47),
                1,
                Color3_new_ret,
                1
            }
        });
    end;
end;

u7["Viral Burst"] = function(p1160) -- Line: 4562
    -- upvalues: blackened (copy), u1108 (copy), Kit (copy), switch (copy), tween (copy), destroyIn (copy), surfaceAt (copy), emit (copy), burst (copy), u979 (copy), Color3_fromRGB2 (copy), spiral (copy), upright (copy), ring (copy), mapRay (copy), toss (copy), LocalPlayer (copy), sound (copy), u1014 (copy), Color3_new_ret2 (copy)
    blackened(p1160.Hits);
    local v1161 = u1108[p1160.Id];
    u1108[p1160.Id] = nil;

    if not v1161 then
        return;
    end;

    local SlashEnd = Kit.Viral.SlashEnd;
    local wave = v1161.wave;
    v1161.con:Disconnect();
    v1161.stop();
    v1161.sound:Destroy();
    switch(wave, false, "ParticleEmitter");

    for _, descendant in ipairs(wave:GetDescendants()) do
        if descendant:IsA("Beam") then
            tween(descendant, 0.2, "Quad", {
                Width0 = 0,
                Width1 = 0
            });
        end;
    end;

    destroyIn(wave, 3);
    local Position = p1160.Position;
    local Normal = p1160.Normal;
    local u1162 = wave.CFrame.Rotation + Position;
    local v1163 = SlashEnd.Hit:Clone();
    v1163:PivotTo(surfaceAt(Position + Normal * 3, Normal, u1162.LookVector));
    v1163.Parent = workspace.Thrown;
    emit(v1163);
    burst(SlashEnd.Mesh.Hit, v1163.Root, "auto");
    destroyIn(v1163, 10.5);
    u979(v1163.Root, Color3_fromRGB2(255, 14, 14), 1, 22, 13, 3);
    local v1164 = Normal:Dot(u1162.LookVector);
    local v1165 = math.abs(v1164) > 0.99 and u1162.UpVector or u1162.LookVector;
    local CFrame_lookAlong_ret = CFrame.lookAlong(Position, Normal, v1165);
    spiral(SlashEnd.Trail, CFrame_lookAlong_ret, {
        axis = "forward",
        scale = 0.5,
        shrink = 0.001,
        amount = { 1, 3 },
        from = { 1, 5 },
        to = { 5, 36 },
        height = { 5.32, 35 },
        turns = { -1.4, -0.8 },
        time = { 1.5, 2.98 }
    });
    spiral(Kit.Viral.GlitchCubeTrail, CFrame_lookAlong_ret, {
        axis = "forward",
        scale = 4,
        shrink = 0.001,
        amount = { 1, 3 },
        from = { 5, 6 },
        to = { 5, 36 },
        height = { 5.32, 35 },
        turns = { -1.4, -0.8 },
        time = { 1.5, 2.98 }
    });
    task.defer(function() -- Line: 4594
        -- upvalues: upright (ref), u1162 (copy), ring (ref), Position (copy), mapRay (ref), toss (ref)
        local RightVector = upright(u1162).RightVector;

        for _, v in ipairs({ -27.5, -20.5, -13.5, -6.5, 0.5, 7.5, 14.5, 21.5 }) do
            ring(mapRay(Position + RightVector * v + Vector3.new(0, 0.5, 0) + Vector3.new(0, 0.1, 0), Vector3.new(0, -8, 0)), 2, 5, 1.15, v == 0.5);
        end;

        toss(mapRay(Position + Vector3.new(0, 0.5, 0) + Vector3.new(0, 0.1, 0), Vector3.new(0, -14, 0)), 8, 0.9, 2.7, 15, 75, nil, 40, 2);
    end);
    local v1166 = p1160.Char == LocalPlayer.Character;
    sound("ViralCutExplosion", u1162, v1166);

    if v1166 or table.find(p1160.Hits or {}, LocalPlayer.Character) ~= nil then
        if shared.addshake then
            shared.addshake(8.264462809917354);
        end;

        u1014(0.05, 0.3, Color3_new_ret2, 0.016, 0.2, 0.75);

        return;
    end;

    local v1167 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
    local v1168 = v1167 and (v1167.Position - Position).Magnitude or (1 / 0);

    if v1168 <= 250 then
        local v1169 = 30 * (1 - v1168 / 250);

        if shared.addshake then
            shared.addshake((math.min((v1169 / 33) ^ 2 * 10, 10)));
        end;
    end;
end;

local u1170 = Color3_fromRGB2(255, 90, 30);
local u1171 = Color3_fromRGB2(255, 120, 30);
local u1172 = Color3_fromRGB2(255, 20, 20);
local u1173 = Color3_fromRGB2(138, 10, 10);
local u1174 = {
    Duration = 5,
    Lift = 106,
    Height = 1,
    Width = 0.6,
    Enter = 0.15,
    Exit = 0.3,
    StartHeight = 1.6,
    Settle = 0.35,
    Pulse = 0.24,
    PulseSpeed = 5,
    Jitter = 0.09,
    JitterSpeed = 30,
    Spin = 0
};
local u1175 = {
    Duration = 5,
    Lift = 88,
    Height = 1.5,
    Width = 0.75,
    Enter = 0.18,
    Exit = 0.3,
    StartHeight = 1.4,
    Settle = 0.4,
    Pulse = 0.18,
    PulseSpeed = 4,
    Jitter = 0.07,
    JitterSpeed = 26,
    Spin = -0.8
};
local u1176 = {
    duration = 5,
    rate = 18,
    spread = 0.1,
    life = { 0.3, 0.5 },
    radius = { 25, 32 },
    rise = { 140, 210 },
    turn = { 4, 6 },
    wobble = { 0.3, 0.8 },
    wobbleSpeed = { 3, 6 },
    width = { 3.6, 5.6 },
    length = { 22, 36 },
    colour = Color3_fromRGB2(255, 236, 150)
};
local u1177 = {
    duration = 5,
    rate = 22,
    spread = 0.5,
    life = { 0.7, 1.2 },
    radius = { 42, 78 },
    start = { 0, 170 },
    rise = { 50, 130 },
    turn = { 4, 6.5 },
    wobble = { 1, 3 },
    wobbleSpeed = { 1.5, 3 },
    width = { 3.2, 5 },
    length = { 16, 26 },
    colour = Color3_fromRGB2(255, 140, 57)
};
local u1178 = {
    duration = 5,
    rate = 7,
    spread = 0.25,
    fade = 0.23,
    life = { 0.9, 1.3 },
    radius = { 50, 62 },
    start = { 0, 110 },
    rise = { 60, 110 },
    turn = { 6, 7.5 },
    wobble = { 1, 2 },
    wobbleSpeed = { 2, 4 }
};
local u1179 = {
    rate = 35,
    spread = 1.4,
    life = { 0.3, 0.6 },
    radius = { 1.5, 7 },
    rise = { 4, 16 },
    turn = { 1, 3 },
    wobble = { 0.3, 1 },
    wobbleSpeed = { 2, 5 },
    width = { 0.6, 1 },
    length = { 1.8, 3 },
    colour = Color3_fromRGB2(255, 85, 33)
};
local u1180 = setmetatable({}, {
    __mode = "k"
});
local u1181 = setmetatable({}, {
    __mode = "k"
});
local u1182 = {};
local u1183 = {};
local u1184 = {};

local function ease(p1185, p1186, p1187) -- Line: 4631
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p1185, 0, 1), Enum.EasingStyle[p1186], Enum.EasingDirection[p1187]);
end;

local function bare(p1188) -- Line: 4635
    p1188.Anchored = true;
    p1188.CanCollide = false;
    p1188.CanQuery = false;
    p1188.CanTouch = false;
    p1188.CastShadow = false;
end;

local function lerpSequence(p1189, p1190, p1191) -- Line: 4643
    local v1192 = {};

    for _, v in ipairs(p1189.Keypoints) do
        table.insert(v1192, ColorSequenceKeypoint.new(v.Time, v.Value:Lerp(p1190, p1191)));
    end;

    return ColorSequence.new(v1192);
end;

local function view(p1193, p1194) -- Line: 4651
    -- upvalues: LocalPlayer (copy)
    if p1193 == LocalPlayer.Character then
        return 1, 1;
    end;

    local Magnitude = (workspace.CurrentCamera.CFrame.Position - p1194).Magnitude;
    local math_max_ret = math.max(1 - Magnitude / 240, 0);

    return math.sqrt(math_max_ret), math.max(1 - Magnitude / 120, 0);
end;

local function surface(p1195, p1196) -- Line: 4659
    -- upvalues: lookFlat (copy)
    local v1197 = (p1195 - p1196) * Vector3.new(1, 0, 1);

    if v1197.Magnitude < 0.01 then
        v1197 = lookFlat(workspace.CurrentCamera.CFrame);
    end;

    return CFrame.lookAlong(p1195, v1197.Unit);
end;

local function onGround(p1198, p1199, p1200) -- Line: 4667
    -- upvalues: place (copy), cf (copy), emit (copy), colourUnder (copy)
    local v1201 = place(p1198, p1199 * cf(0, 3.267, 0), p1200);
    emit(v1201, colourUnder(p1199.Position + Vector3.new(0, 2, 0)));

    return v1201;
end;

local function erect(p1202, p1203, p1204) -- Line: 4673
    -- upvalues: cf (copy)
    local v1205 = p1202:Clone();
    local v1206 = v1205[p1204];
    v1206.CFrame = p1203 * CFrame.Angles(0, 0, 1.5707963267948966) * cf(92.143, 0, 0);
    v1205.Parent = workspace.Thrown;

    return v1205, v1206;
end;

local function standUp(u1207) -- Line: 4681
    -- upvalues: u1180 (copy), RunService (copy)
    local v1208 = u1180[u1207];

    if v1208 then
        v1208.token = nil;

        return v1208;
    end;

    local v1209 = u1207:FindFirstChild("#VIRABLADES");

    if not v1209 then
        return;
    end;

    local u1210 = {
        copies = {},
        hidden = {}
    };

    for _, v in ipairs({ "Right", "Left" }) do
        local v1211 = v1209:FindFirstChild(v);
        local v1212;

        if v1211 then
            v1212 = v1211:FindFirstChild("Wrist1");
        else
            v1212 = v1211;
        end;

        if v1212 then
            local v1213 = v1211:Clone();

            for _, descendant in ipairs(v1213:GetDescendants()) do
                if descendant:IsA("JointInstance") or (descendant:IsA("WeldConstraint") or descendant:IsA("Highlight")) then
                    descendant:Destroy();
                elseif descendant:IsA("BasePart") then
                    descendant.Anchored = true;
                    descendant.CanCollide = false;
                    descendant.CanQuery = false;
                    descendant.CanTouch = false;
                    descendant.CastShadow = false;
                    descendant.Massless = true;
                end;
            end;

            for _, v2 in ipairs({ "Blade1", "Blade2" }) do
                local v1214 = v1213:FindFirstChild(v2);

                if v1214 then
                    v1214.Transparency = 0;
                end;
            end;

            v1213.Parent = workspace.Thrown;

            for _, descendant in ipairs(v1211:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    table.insert(u1210.hidden, { descendant, descendant.Transparency });
                    descendant.Transparency = 1;
                end;
            end;

            local v1215 = {};

            for _, v2 in ipairs({ "Blade1", "Blade2" }) do
                local v1216 = v1213:FindFirstChild(v2);

                if v1216 then
                    v1215[v2] = v1216.Size;
                end;
            end;

            local copies = u1210.copies;
            local v1217 = {
                copy = v1213,
                real = v1212,
                scale = v1213:GetScale(),
                sizes = v1215,
                colours = {}
            };
            table.insert(copies, v1217);
        end;
    end;

    if #u1210.copies ~= 0 then
        u1210.con = RunService.PreRender:Connect(function() -- Line: 4731
            -- upvalues: u1210 (ref)
            for _, v in ipairs(u1210.copies) do
                local Wrist1 = v.copy:FindFirstChild("Wrist1");

                if Wrist1 and (v.real.Parent and v.copy.Parent) then
                    v.copy:PivotTo(v.real.CFrame * Wrist1.CFrame:ToObjectSpace(v.copy:GetPivot()));
                end;
            end;
        end);

        function u1210.stop(p1218) -- Line: 4739
            -- upvalues: u1210 (ref), u1180 (ref), u1207 (copy)
            local u1219 = {};
            u1210.token = u1219;
            task.delay(p1218 or 0, function() -- Line: 4742
                -- upvalues: u1210 (ref), u1219 (copy), u1180 (ref), u1207 (ref)
                if u1210.token ~= u1219 then
                    return;
                end;

                if u1180[u1207] == u1210 then
                    u1180[u1207] = nil;
                end;

                u1210.con:Disconnect();

                for _, v in ipairs(u1210.hidden) do
                    local v1220 = v[1];

                    if v1220.Parent then
                        v1220.Transparency = v1220:GetAttribute("OG") or v[2];
                    end;
                end;

                for _, v in ipairs(u1210.copies) do
                    v.copy:Destroy();
                end;
            end);
        end;

        u1180[u1207] = u1210;

        return u1210;
    end;
end;

local function jitter(u1221) -- Line: 4765
    -- upvalues: Random_new_ret (copy)
    local os_clock_ret = os.clock();
    task.spawn(function() -- Line: 4767
        -- upvalues: os_clock_ret (copy), u1221 (copy), Random_new_ret (ref)
        while os.clock() - os_clock_ret < 0.9 and u1221.con.Connected do
            local v1222 = (os.clock() - os_clock_ret) / 0.7;
            local v1223 = math.min(v1222, 1) * 0.7 + 1;
            local v1224 = v1223 * Random_new_ret:NextNumber(0.9, 1.35);
            local v1225 = v1223 * Random_new_ret:NextNumber(0.9, 1.5);
            local v1226 = v1223 * Random_new_ret:NextNumber(0.8, 2);
            local Vector3_new_ret = Vector3.new(v1224, v1225, v1226);

            for _, v in ipairs(u1221.copies) do
                local v1227 = v.copy.Parent and (v.copy:GetScale() / v.scale or 1) or 1;
                local v1228 = v;

                for i, v2 in pairs(v.sizes) do
                    local v1229 = v1228.copy:FindFirstChild(i);

                    if v1229 then
                        v1229.Size = v2 * Vector3_new_ret * v1227;
                    end;
                end;
            end;

            task.wait(Random_new_ret:NextNumber(0.03, 0.05));
        end;

        for _, v in ipairs(u1221.copies) do
            local v1230 = v.copy.Parent and (v.copy:GetScale() / v.scale or 1) or 1;
            local v1231 = v;

            for i, v2 in pairs(v.sizes) do
                local v1232 = v1231.copy:FindFirstChild(i);

                if v1232 then
                    v1232.Size = v2 * v1230;
                end;
            end;
        end;
    end);
end;

local function bladeGlow(p1233, u1234, p1235) -- Line: 4794
    -- upvalues: RunService (copy), tween (copy), u1171 (copy)
    for _, v in ipairs(p1233.copies) do
        local copy = v.copy;

        if copy.Parent then
            local Scale = copy:GetScale();
            local u1236 = p1235 and v.scale or v.scale * 1.7;
            local os_clock_ret = os.clock();
            local u1237 = {};
            v.token = u1237;
            task.spawn(function() -- Line: 4803
                -- upvalues: copy (copy), v (copy), u1237 (copy), os_clock_ret (copy), u1234 (copy), Scale (copy), u1236 (copy), RunService (ref)
                while copy.Parent and v.token == u1237 do
                    local v1238 = (os.clock() - os_clock_ret) / u1234;
                    local math_min_ret = math.min(v1238, 1);
                    copy:ScaleTo(Scale + (u1236 - Scale) * (1 - (1 - math.min(math_min_ret, 1)) ^ 2));

                    if math_min_ret >= 1 then
                        break;
                    end;

                    RunService.PreRender:Wait();
                end;
            end);
            local v1239 = v;

            for _, v2 in ipairs({ "Blade2", "Wrist2" }) do
                local v1240 = copy:FindFirstChild(v2);

                if v1240 then
                    v1239.colours[v2] = v1239.colours[v2] or v1240.Color;
                    tween(v1240, u1234, "Quad", {
                        Color = p1235 and v1239.colours[v2] or u1171
                    });
                end;
            end;
        end;
    end;
end;

local function tips(p1241) -- Line: 4824
    -- upvalues: u1180 (copy), cf (copy), upright (copy)
    local v1242 = u1180[p1241.char];
    local v1243 = {};

    for _, v in ipairs(v1242 and v1242.copies or {}) do
        local Blade1 = v.copy:FindFirstChild("Blade1");
        local Wrist1 = v.copy:FindFirstChild("Wrist1");

        if Blade1 and (Wrist1 and v.copy.Parent) then
            local v1244 = Blade1.CFrame.UpVector * Blade1.Size.Y / 2;
            local v1245 = Blade1.Position + v1244;
            local v1246 = Blade1.Position - v1244;

            if (v1245 - Wrist1.Position).Magnitude > (v1246 - Wrist1.Position).Magnitude then
                v1246 = v1245 or v1246;
            end;

            table.insert(v1243, v1246);
        end;
    end;

    if #v1243 < 2 then
        return p1241.root.CFrame * cf(0, 1.5, -2.5);
    end;

    return upright(p1241.root.CFrame).Rotation + (v1243[1] + v1243[2]) / 2;
end;

local function orbit(u1247, p1248) -- Line: 4841
    -- upvalues: Random_new_ret (copy), RunService (copy), fadeTrails (copy), cf (copy)
    local u1249 = {};

    for _, child in ipairs(p1248:GetChildren()) do
        if child:IsA("BasePart") then
            local v1250 = child;

            for i = 1, 2 do
                local v1251 = v1250:Clone();
                v1251.Anchored = true;
                v1251.CanCollide = false;
                v1251.CanQuery = false;
                v1251.CanTouch = false;
                v1251.CastShadow = false;
                v1251.CFrame = u1247.CFrame;
                v1251.Parent = workspace.Thrown;
                local v1252 = {
                    part = v1251
                };
                local v1253 = Random_new_ret:NextNumber(-1, 1);
                local v1254 = Random_new_ret:NextNumber(0, 6.283185307179586);
                local v1255 = Random_new_ret:NextNumber(-1, 1);
                v1252.plane = CFrame.Angles(v1253, v1254, v1255);
                v1252.phase = Random_new_ret:NextNumber(0, 6.283185307179586);
                v1252.speed = Random_new_ret:NextNumber(17, 25) * (Random_new_ret:NextInteger(0, 1) * 2 - 1);
                v1252.radius = Random_new_ret:NextNumber(2.5, 4.5);
                v1252.height = Random_new_ret:NextNumber(-2, 2.5);
                v1252.wobble = Random_new_ret:NextNumber(0.8, 1.8);
                v1252.wobbleSpeed = Random_new_ret:NextNumber(9, 14);
                table.insert(u1249, v1252);
                local _ = i;
            end;
        end;
    end;

    local os_clock_ret = os.clock();
    local u1256 = nil;
    u1256 = RunService.PreRender:Connect(function() -- Line: 4865
        -- upvalues: os_clock_ret (copy), u1247 (copy), u1256 (ref), u1249 (copy), fadeTrails (ref), cf (ref)
        local v1257 = os.clock() - os_clock_ret;

        if v1257 >= 0.35 or not u1247.Parent then
            u1256:Disconnect();

            for _, v in ipairs(u1249) do
                fadeTrails(v.part, 0.4);
            end;

            return;
        end;

        local v1258 = v1257 / 0.35;
        local v1259 = math.sin(v1258 * 3.141592653589793 / 2) * 0.55 + 0.45;

        for _, v in ipairs(u1249) do
            local v1260 = v.phase + v.speed * v1257;
            local v1261 = v.radius * v1259 + v.wobble * math.sin(v1257 * v.wobbleSpeed + v.phase);
            local v1262 = CFrame.new(u1247.Position) * v.plane;
            local v1263 = (v1262 * cf(math.cos(v1260) * v1261, 0, math.sin(v1260) * v1261)).Position + Vector3.new(0, 1, 0) * (v.height + 4 * v1258);
            local v1264 = -math.sin(v1260);
            local math_cos_ret = math.cos(v1260);
            local v1265 = v1262:VectorToWorldSpace((Vector3.new(v1264, 0, math_cos_ret))) * math.sign(v.speed);
            v.part.CFrame = CFrame.lookAlong(v1263, v1265, v1262.UpVector);
        end;
    end);
end;

local function inward(u1266, u1267) -- Line: 4887
    -- upvalues: Random_new_ret (copy), RunService (copy), destroyIn (copy)
    local function one() -- Line: 4888
        -- upvalues: Random_new_ret (ref), u1266 (copy), u1267 (copy), RunService (ref), destroyIn (ref)
        local v1268 = Random_new_ret:NextUnitVector();
        local LookVector = u1266.CFrame.LookVector;
        local v1269 = LookVector - v1268 * LookVector:Dot(v1268);

        if v1269.Magnitude < 0.01 then
            v1269 = v1268:Cross(Vector3.new(1, 0, 0));
        end;

        local u1270 = u1266.CFrame:ToObjectSpace(CFrame.fromMatrix(u1266.Position, v1269.Unit:Cross(v1268), v1268));
        local u1271 = Random_new_ret:NextNumber(8, 16);
        local u1272 = Random_new_ret:NextNumber(-3, 3);
        local u1273 = Random_new_ret:NextNumber(0.6, 1.1) * 3.141592653589793 * 2;
        local u1274 = Random_new_ret:NextNumber(0.18, 0.3);
        local u1275 = u1267:Clone();
        u1275.Anchored = true;
        u1275.CanCollide = false;
        u1275.CanQuery = false;
        u1275.CanTouch = false;
        u1275.CastShadow = false;
        u1275.Massless = true;
        local Size = u1275.Size;
        local os_clock_ret = os.clock();
        local u1276 = nil;

        local function u1285() -- Line: 4906
            -- upvalues: os_clock_ret (copy), u1274 (copy), u1266 (ref), u1270 (copy), u1275 (copy), u1273 (copy), u1271 (copy), u1272 (copy), u1276 (ref), Size (copy)
            local v1277 = (os.clock() - os_clock_ret) / u1274;
            local math_min_ret = math.min(v1277, 1);
            local v1278 = 1 - (1 - math.min(math_min_ret, 1)) ^ 2;
            local v1279 = u1266.Parent and u1266.CFrame * u1270 or CFrame.new(u1275.Position);
            local v1280 = u1273 * v1278;
            local v1281 = u1271 * (1 - v1278);
            local v1282 = v1279.Position + v1279.RightVector * math.cos(v1280) * v1281 + v1279.UpVector * (u1272 * (1 - v1278)) - v1279.LookVector * math.sin(v1280) * v1281;
            local v1283 = u1276 and (v1282 - u1276).Magnitude > 0.001 and CFrame.lookAlong(Vector3.new(0, 0, 0), v1282 - u1276) or v1279.Rotation;
            u1276 = v1282;
            local v1284 = 35 * (os.clock() - os_clock_ret);
            local math_rad_ret = math.rad(v1284);
            u1275.CFrame = v1283 * CFrame.Angles(0, math_rad_ret, 0) + v1282;
            u1275.Size = Size * (1 - math_min_ret * 0.8);

            return math_min_ret >= 1;
        end;

        u1285();
        u1275.Parent = workspace.Thrown;
        local u1286 = nil;
        u1286 = RunService.PreRender:Connect(function() -- Line: 4921
            -- upvalues: u1285 (copy), u1286 (ref), destroyIn (ref), u1275 (copy)
            if u1285() then
                u1286:Disconnect();
                destroyIn(u1275, 0.5);
            end;
        end);
    end;

    task.spawn(function() -- Line: 4928
        -- upvalues: u1266 (copy), one (copy)
        local os_clock_ret = os.clock();

        while os.clock() - os_clock_ret < 0.567 and u1266.Parent do
            one();
            task.wait(0.14285714285714285);
        end;
    end);
end;

local function embers(u1287, p1288, u1289) -- Line: 4937
    -- upvalues: cf (copy), Color3_new_ret (copy), Random_new_ret (copy), RunService (copy), fadeTrails (copy)
    local u1290 = {
        clock = 0,
        scale = 1,
        carry = 0,
        duration = u1289.duration,
        template = p1288,
        colour = u1289.colour,
        list = {}
    };

    local function holderFor(p1291) -- Line: 4940
        -- upvalues: u1290 (copy)
        local v1292 = p1291:FindFirstChildOfClass("Highlight");

        if not v1292 then
            return workspace.Thrown;
        end;

        if not u1290.holders then
            u1290.holders = {};
        end;

        if not u1290.holders[p1291] then
            local Model = Instance.new("Model");
            v1292:Clone().Parent = Model;
            Model.Parent = workspace.Thrown;
            u1290.holders[p1291] = Model;
        end;

        return u1290.holders[p1291];
    end;

    local function where(p1293, p1294) -- Line: 4956
        -- upvalues: u1289 (copy), cf (ref)
        local v1295 = p1294 / p1293.life;
        local v1296 = p1293.phase + p1293.turn * p1294;
        local v1297 = p1293.radius * (1 + u1289.spread * v1295) + p1293.wobble * math.sin(p1294 * p1293.wobbleSpeed + p1293.phase);

        return (p1293.base * cf(math.cos(v1296) * v1297, p1293.start + p1293.rise * v1295 ^ 0.9, math.sin(v1296) * v1297)).Position;
    end;

    local function paint(p1298) -- Line: 4962
        -- upvalues: u1290 (copy), Color3_new_ret (ref)
        if p1298.trails then
            for _, v in ipairs(p1298.trails) do
                if u1290.tc then
                    local v1299 = {};

                    for _, v2 in ipairs(v[2].Keypoints) do
                        local Value = v2.Value;
                        local math_max_ret = math.max(Value.R, Value.G, Value.B);
                        local ColorSequenceKeypoint_new = ColorSequenceKeypoint.new;
                        local Time = v2.Time;
                        local v1300 = u1290.tc:Lerp(Color3_new_ret, 1 - math_max_ret);
                        table.insert(v1299, ColorSequenceKeypoint_new(Time, Value:Lerp(v1300, u1290.ta)));
                    end;

                    v[1].Color = ColorSequence.new(v1299);
                end;
            end;

            return;
        end;

        p1298.part.Color = u1290.tc and p1298.colour:Lerp(u1290.tc, u1290.ta) or p1298.colour;
    end;

    local function spawnOne() -- Line: 4979
        -- upvalues: u1287 (copy), u1290 (copy), u1289 (copy), Random_new_ret (ref), where (copy), paint (copy), holderFor (copy)
        local v1301 = typeof(u1287) == "function" and u1287() or u1287;

        if not v1301 then
            return;
        end;

        local template = u1290.template;
        local v1302 = template:Clone();

        for _, child in ipairs(v1302:GetChildren()) do
            if child:IsA("Highlight") then
                child:Destroy();
            end;
        end;

        v1302.Anchored = true;
        v1302.CanCollide = false;
        v1302.CanQuery = false;
        v1302.CanTouch = false;
        v1302.CastShadow = false;
        local v1303 = {
            age = 0,
            part = v1302,
            base = v1301
        };
        local life = u1289.life;

        if type(life) == "table" then
            life = Random_new_ret:NextNumber(life[1], life[2]) or life;
        end;

        v1303.life = life;
        v1303.phase = Random_new_ret:NextNumber(0, 6.283185307179586);
        local radius = u1289.radius;

        if type(radius) == "table" then
            radius = Random_new_ret:NextNumber(radius[1], radius[2]) or radius;
        end;

        v1303.radius = radius;
        local v1304;

        if u1289.start then
            local start = u1289.start;

            if type(start) == "table" then
                start = Random_new_ret:NextNumber(start[1], start[2]) or start;
            end;

            v1304 = start or 0;
        else
            v1304 = 0;
        end;

        v1303.start = v1304;
        local rise = u1289.rise;

        if type(rise) == "table" then
            rise = Random_new_ret:NextNumber(rise[1], rise[2]) or rise;
        end;

        v1303.rise = rise;
        local turn2 = u1289.turn;

        if type(turn2) == "table" then
            turn2 = Random_new_ret:NextNumber(turn2[1], turn2[2]) or turn2;
        end;

        v1303.turn = turn2;
        local wobble = u1289.wobble;

        if type(wobble) == "table" then
            wobble = Random_new_ret:NextNumber(wobble[1], wobble[2]) or wobble;
        end;

        v1303.wobble = wobble;
        local wobbleSpeed = u1289.wobbleSpeed;

        if type(wobbleSpeed) == "table" then
            wobbleSpeed = Random_new_ret:NextNumber(wobbleSpeed[1], wobbleSpeed[2]) or wobbleSpeed;
        end;

        v1303.wobbleSpeed = wobbleSpeed;
        local width = u1289.width;

        if width then
            width = u1289.width;

            if type(width) == "table" then
                width = Random_new_ret:NextNumber(width[1], width[2]) or width;
            end;
        end;

        v1303.width = width;
        local length = u1289.length;

        if length then
            length = u1289.length;

            if type(length) == "table" then
                length = Random_new_ret:NextNumber(length[1], length[2]) or length;
            end;
        end;

        v1303.length = length;
        v1303.colour = u1290.colour or template.Color;
        local v1305 = {};

        for _, descendant in ipairs(v1302:GetDescendants()) do
            if descendant:IsA("Trail") then
                table.insert(v1305, { descendant, descendant.Color });
            end;
        end;

        if #v1305 > 0 then
            v1303.trails = v1305;
            v1302.Transparency = 1;
        else
            v1302.Transparency = 1;
        end;

        local v1306 = where(v1303, 0);
        v1302.CFrame = CFrame.lookAt(v1306, (where(v1303, 0.03333333333333333)));
        paint(v1303);
        v1302.Parent = holderFor(template);

        for _, v in ipairs(v1305) do
            v[1]:Clear();
            v[1].Enabled = true;
        end;

        table.insert(u1290.list, v1303);
    end;

    u1290.con = RunService.PreRender:Connect(function(p1307) -- Line: 5030
        -- upvalues: u1290 (copy), u1289 (copy), spawnOne (copy), fadeTrails (ref), where (copy)
        local v1308 = p1307 * math.max(u1290.scale, 0);
        local v1309 = u1290;
        v1309.clock = v1309.clock + v1308;

        if not u1290.finished and u1290.clock < u1290.duration then
            local v1310 = u1290;
            v1310.carry = v1310.carry + u1289.rate * v1308;

            while u1290.carry >= 1 do
                local v1311 = u1290;
                v1311.carry = v1311.carry - 1;
                spawnOne();
            end;
        end;

        for i = #u1290.list, 1, -1 do
            local v1312 = u1290.list[i];
            v1312.age = v1312.age + v1308;
            local v1313;

            if v1312.age >= v1312.life or not v1312.part.Parent then
                table.remove(u1290.list, i);

                if v1312.trails then
                    fadeTrails(v1312.part, u1289.fade or 0.25);
                    v1313 = i;
                else
                    v1312.part:Destroy();
                    v1313 = i;
                end;
            else
                local v1314 = where(v1312, v1312.age);
                local v1315 = where(v1312, v1312.age + 0.03333333333333333);

                if (v1315 - v1314).Magnitude > 0.001 then
                    v1312.part.CFrame = CFrame.lookAt(v1314, v1315);
                else
                    v1312.part.Position = v1314;
                end;

                if v1312.trails then
                    v1313 = i;
                else
                    local v1316 = v1312.age / v1312.life;
                    local math_max_ret = math.max(v1312.width * (1 - v1316 * v1316), 0.001);
                    v1312.part.Size = Vector3.new(math_max_ret, math_max_ret, v1312.length);
                    v1312.part.Transparency = v1316 < 0.12 and 1 - v1316 / 0.12 or 0;
                    v1313 = i;
                end;
            end;
        end;

        if (u1290.finished or u1290.clock >= u1290.duration) and #u1290.list == 0 then
            u1290.con:Disconnect();

            for _, v in pairs(u1290.holders or {}) do
                v:Destroy();
            end;
        end;
    end);

    function u1290.finish() -- Line: 5073
        -- upvalues: u1290 (copy)
        u1290.finished = true;
    end;

    function u1290.extend(p1317) -- Line: 5076
        -- upvalues: u1290 (copy)
        local v1318 = u1290;
        v1318.duration = v1318.duration + p1317;
    end;

    function u1290.swap(p1319) -- Line: 5079
        -- upvalues: u1290 (copy)
        u1290.template = p1319;
        local v1320;

        if p1319:IsA("BasePart") and not p1319:FindFirstChildWhichIsA("Trail", true) then
            v1320 = p1319.Color or nil;
        else
            v1320 = nil;
        end;

        u1290.colour = v1320;
        u1290.tc = nil;
        u1290.ta = nil;
    end;

    function u1290.tint(p1321, p1322) -- Line: 5084
        -- upvalues: u1290 (copy), paint (copy)
        u1290.tc = p1321;
        u1290.ta = p1322;

        for _, v in ipairs(u1290.list) do
            paint(v);
        end;
    end;

    return u1290;
end;

local function column(u1323, p1324, u1325) -- Line: 5093
    -- upvalues: Random_new_ret (copy), Color3_new_ret2 (copy), TweenService (copy), cf (copy), RunService (copy), tween (copy), destroyIn (copy)
    local u1326 = {
        clock = 0,
        scale = 1,
        duration = u1325.Duration,
        theta = Random_new_ret:NextNumber(0, 6.283185307179586),
        seed = Random_new_ret:NextNumber(0, 100)
    };

    local function make(p1327) -- Line: 5095
        -- upvalues: Color3_new_ret2 (ref)
        local v1328 = p1327.Start:Clone();
        v1328.Anchored = true;
        v1328.CanCollide = false;
        v1328.CanQuery = false;
        v1328.CanTouch = false;
        v1328.CastShadow = false;
        local v1329 = v1328:FindFirstChildOfClass("SpecialMesh");
        local v1330 = v1328:FindFirstChildOfClass("Decal");
        local Flipbook = p1327:FindFirstChild("Flipbook");

        return {
            part = v1328,
            mesh = v1329,
            decal = v1330,
            frames = Flipbook and require(Flipbook) or {},
            sc = v1329.Scale,
            target = p1327:GetAttribute("Transparency") or 0,
            colour = v1330 and v1330.Color3 or Color3_new_ret2
        };
    end;

    u1326.cur = make(p1324);

    if u1326.cur.decal then
        u1326.cur.decal.Transparency = u1326.cur.target;
    end;

    local function shape(p1331, p1332) -- Line: 5106
        -- upvalues: u1325 (copy), TweenService (ref), u1326 (copy), u1323 (copy), cf (ref)
        local Value = TweenService:GetValue(math.clamp(p1332 / u1325.Enter, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out);
        local Value2 = TweenService:GetValue(math.clamp((p1332 - u1326.duration + u1325.Exit) / u1325.Exit, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        local v1333 = 1 + u1325.Pulse * math.noise(p1332 * u1325.PulseSpeed, u1326.seed) + u1325.Jitter * math.noise(p1332 * u1325.JitterSpeed, u1326.seed + 37);
        local v1334 = u1325.StartHeight - 1;
        local math_min_ret = math.min(p1332 / u1325.Settle, 1);
        local v1335 = 1 + v1334 * (1 - (1 - (1 - math.min(math_min_ret, 1)) ^ 2));
        local v1336 = u1325.Width * Value * (1 - Value2) * v1333;
        p1331.mesh.Scale = Vector3.new(p1331.sc.X * v1336, p1331.sc.Y * u1325.Height * v1335, p1331.sc.Z * v1336);
        p1331.part.CFrame = u1323 * cf(0, u1325.Lift * u1325.Height * v1335, 0) * CFrame.Angles(0, u1326.theta, 0);

        if p1331.decal and #p1331.frames > 0 then
            p1331.decal.Texture = p1331.frames[math.floor(p1332 * 60) % #p1331.frames + 1];
        end;
    end;

    u1326.cur.mesh.Scale = Vector3.new(0, u1326.cur.sc.Y * u1325.Height * u1325.StartHeight, 0);
    u1326.cur.part.CFrame = u1323 * cf(0, u1325.Lift * u1325.Height * u1325.StartHeight, 0);
    u1326.cur.part.Parent = workspace.Thrown;
    u1326.con = RunService.PreRender:Connect(function(p1337) -- Line: 5121
        -- upvalues: u1326 (copy), u1325 (copy), shape (copy)
        local v1338 = p1337 * math.max(u1326.scale, 0);
        local v1339 = u1326;
        v1339.clock = v1339.clock + v1338;
        local v1340 = u1326;
        v1340.theta = v1340.theta + u1325.Spin * v1338;

        if u1326.clock < u1326.duration then
            shape(u1326.cur, u1326.clock);

            return;
        end;

        u1326.con:Disconnect();
        u1326.cur.part:Destroy();
    end);

    function u1326.swap(p1341, p1342) -- Line: 5132
        -- upvalues: u1326 (copy), make (copy), tween (ref), shape (copy), destroyIn (ref)
        local cur = u1326.cur;
        local v1343 = make(p1341);

        if v1343.decal then
            v1343.decal.Transparency = 1;
            tween(v1343.decal, p1342, "Linear", {
                Transparency = v1343.target
            });
        end;

        u1326.tc = nil;
        u1326.ta = nil;
        shape(v1343, u1326.clock);
        v1343.part.Parent = workspace.Thrown;
        u1326.cur = v1343;

        if cur.decal then
            tween(cur.decal, p1342, "Linear", {
                Transparency = 1
            });
        end;

        destroyIn(cur.part, p1342);
    end;

    function u1326.extend(p1344) -- Line: 5148
        -- upvalues: u1326 (copy)
        local v1345 = u1326;
        v1345.duration = v1345.duration + p1344;
    end;

    function u1326.tint(p1346, p1347) -- Line: 5151
        -- upvalues: u1326 (copy)
        u1326.tc = p1346;
        u1326.ta = p1347;

        if u1326.cur.decal then
            u1326.cur.decal.Color3 = u1326.cur.colour:Lerp(p1346, p1347);
        end;
    end;

    return u1326;
end;

local function twisters(u1348, p1349) -- Line: 5160
    -- upvalues: Random_new_ret (copy), RunService (copy), TweenService (copy), cf (copy)
    local u1350 = {
        clock = 0,
        scale = 1,
        duration = 5,
        list = {}
    };

    for _, child in ipairs(p1349:GetChildren()) do
        if child:IsA("BasePart") then
            local v1351 = child:Clone();
            v1351.Anchored = true;
            v1351.CanCollide = false;
            v1351.CanQuery = false;
            v1351.CanTouch = false;
            v1351.CastShadow = false;
            v1351.Transparency = 0;
            v1351.Size = child.Size * 0.15;
            v1351.CFrame = u1348;
            v1351.Parent = workspace.Thrown;
            local list = u1350.list;
            local v1352 = {
                part = v1351,
                size = child.Size,
                rotation = child.CFrame.Rotation,
                colour = child.Color,
                angle = Random_new_ret:NextNumber(0, 6.283185307179586),
                spin = Random_new_ret:NextNumber(7, 9)
            };
            table.insert(list, v1352);
        end;
    end;

    u1350.con = RunService.PreRender:Connect(function(p1353) -- Line: 5173
        -- upvalues: u1350 (copy), TweenService (ref), u1348 (copy), cf (ref)
        local v1354 = p1353 * math.max(u1350.scale, 0);
        local v1355 = u1350;
        v1355.clock = v1355.clock + v1354;
        local clock = u1350.clock;

        if u1350.duration <= clock then
            u1350.con:Disconnect();

            for _, v in ipairs(u1350.list) do
                v.part:Destroy();
            end;

            return;
        end;

        local math_min_ret = math.min(clock / 0.15, 1);
        local Value = TweenService:GetValue(math.clamp(math_min_ret, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out);
        local Value2 = TweenService:GetValue(math.clamp((clock - u1350.duration + 0.2) / 0.2, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        local v1356 = 0.15 + 0.85 * Value + 0.35 * Value2;
        local v1357 = (0.7 + 0.3 * Value) * (1 - Value2);
        local v1358 = 1 + 1.5 * (1 - math_min_ret + Value2);
        local v1359 = math.sin(2.5 * clock) * 2.29;
        local math_rad_ret = math.rad(v1359);
        local v1360 = math.cos(2.5 * clock) * 2.29;
        local math_rad_ret2 = math.rad(v1360);
        local CFrame_Angles_ret2 = CFrame.Angles(math_rad_ret, 0, math_rad_ret2);

        for _, v in ipairs(u1350.list) do
            v.angle = v.angle + v.spin * v1358 * v1354;
            v.part.Size = Vector3.new(v.size.X * v1357, v.size.Y * v1356, v.size.Z * v1357);
            v.part.CFrame = u1348 * CFrame_Angles_ret2 * cf(0, v.size.Y * v1356 / 2 - 8, 0) * CFrame.Angles(0, -v.angle, 0) * v.rotation;
        end;
    end);

    function u1350.finish() -- Line: 5197
        -- upvalues: u1350 (copy)
        u1350.duration = math.min(u1350.duration, u1350.clock + 0.2);
    end;

    function u1350.tint(p1361, p1362) -- Line: 5200
        -- upvalues: u1350 (copy)
        for _, v in ipairs(u1350.list) do
            v.part.Color = v.colour:Lerp(p1361, p1362);
        end;
    end;

    return u1350;
end;

local function risingRocks(u1363) -- Line: 5208
    -- upvalues: mapRay (copy), groundColour (copy), Color3_fromRGB2 (copy), Random_new_ret (copy), cf (copy), RunService (copy), u1171 (copy)
    local v1364 = mapRay(u1363.Position + Vector3.new(0, 3, 0), Vector3.new(0, -12, 0));
    local v1365 = v1364 and (v1364.Material ~= Enum.Material.Grass and not v1364.Instance:IsA("Terrain")) and v1364.Material or Enum.Material.Slate;
    local u1366 = v1364 and groundColour(v1364).Keypoints[1].Value or Color3_fromRGB2(136, 120, 98);
    local u1367 = {};

    for i = 1, 8 do
        local v1368 = Random_new_ret:NextNumber(4, 9);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Material = v1365;
        Part.Color = u1366;
        local v1369 = Random_new_ret:NextNumber(0.7, 1.3);
        local v1370 = Random_new_ret:NextNumber(0.6, 1.1);
        Part.Size = v1368 * Vector3.new(v1369, v1370, Random_new_ret:NextNumber(0.7, 1.3));
        local v1371 = {
            part = Part,
            size = Part.Size,
            angle = Random_new_ret:NextNumber(0, 6.283185307179586),
            radius = Random_new_ret:NextNumber(4, 16),
            height = Part.Size.Y / 2
        };
        local v1372 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local v1373 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local v1374 = Random_new_ret:NextNumber(0, 6.283185307179586);
        v1371.rotation = CFrame.Angles(v1372, v1373, v1374);
        v1371.rise = Random_new_ret:NextNumber(25, 150);
        v1371.float = Random_new_ret:NextNumber(2, 5);
        v1371.out = Random_new_ret:NextNumber(90, 200);
        v1371.drift = Random_new_ret:NextNumber(8, 16);
        v1371.lift = Random_new_ret:NextNumber(120, 300);
        v1371.delay = Random_new_ret:NextNumber(0, 0.15);
        v1371.burn = Random_new_ret:NextNumber(90, 230);
        local v1375 = Random_new_ret:NextNumber(-1, 1);
        local v1376 = Random_new_ret:NextNumber(-1, 1);
        v1371.axis = Vector3.new(v1375, v1376, Random_new_ret:NextNumber(-1, 1)) * 4;
        Part.CFrame = u1363 * cf(math.cos(v1371.angle) * v1371.radius, v1371.height, math.sin(v1371.angle) * v1371.radius) * v1371.rotation;
        Part.Parent = workspace.Thrown;
        table.insert(u1367, v1371);
        local _ = i;
    end;

    local os_clock_ret = os.clock();
    local u1377 = nil;
    u1377 = RunService.PreRender:Connect(function(p1378) -- Line: 5245
        -- upvalues: os_clock_ret (copy), u1367 (copy), u1366 (copy), u1171 (ref), Color3_fromRGB2 (ref), u1363 (copy), cf (ref), u1377 (ref)
        local v1379 = os.clock() - os_clock_ret;
        local v1380 = 0;

        for _, v in ipairs(u1367) do
            if v.part.Parent then
                v1380 = v1380 + 1;
                local math_clamp_ret = math.clamp((v1379 - 0.8 - v.delay) / 0.25, 0, 1);

                if math_clamp_ret > 0 then
                    v.part.Material = Enum.Material.Neon;

                    if not v.gone then
                        v.part.Color = u1366:Lerp(u1171, math_clamp_ret);
                    end;

                    v.rise = v.rise + v.lift * p1378;
                    v.angle = v.angle + math_clamp_ret * 3 * p1378;
                else
                    v.rise = v.float + (v.rise - v.float) * math.exp(-2.5 * p1378);
                end;

                v.out = v.drift + (v.out - v.drift) * math.exp(-2.5 * p1378);
                v.radius = v.radius + v.out * p1378;
                v.height = v.height + v.rise * p1378;
                local v1381 = v.axis * p1378 * (math_clamp_ret + 1);
                v.rotation = CFrame.Angles(v1381.X, v1381.Y, v1381.Z) * v.rotation;

                if not (v.gone or v.height < v.burn and v1379 < 5.8) then
                    v.gone = os.clock();
                end;

                local size = v.size;

                if v.gone then
                    local v1382 = (os.clock() - v.gone) / 0.3;
                    local math_min_ret = math.min(v1382, 1);
                    size = v.size * (1 - math_min_ret);
                    v.part.Color = u1171:Lerp(Color3_fromRGB2(255, 225, 150), math_min_ret);

                    if math_min_ret >= 1 then
                        v.part:Destroy();
                    end;
                end;

                if v.part.Parent then
                    v.part.Size = size;
                    v.part.CFrame = u1363 * cf(math.cos(v.angle) * v.radius, v.height, math.sin(v.angle) * v.radius) * v.rotation;
                end;
            end;
        end;

        if v1380 == 0 then
            u1377:Disconnect();
        end;
    end);
end;

local function cubeModel(p1383) -- Line: 5291
    local Model = Instance.new("Model");
    Model.Name = "VirusCubes";
    local v1384 = p1383:FindFirstChildOfClass("Highlight");

    if v1384 then
        v1384:Clone().Parent = Model;
    end;

    Model.Parent = workspace.Thrown;

    return Model;
end;

local function cube(p1385, p1386, p1387) -- Line: 5302
    -- upvalues: u1172 (copy), tween (copy)
    local v1388 = p1386.Cube:Clone();
    v1388.Anchored = true;
    v1388.CanCollide = false;
    v1388.CanQuery = false;
    v1388.CanTouch = false;
    v1388.CastShadow = false;
    v1388.Size = Vector3.new(1, 1, 1) * p1387 * 0.01;
    v1388.Color = u1172;
    v1388.Parent = p1385;
    tween(v1388, 0.15, "Linear", {
        Color = p1386.Cube.Color
    });

    return v1388;
end;

local function veins(u1389, u1390, u1391) -- Line: 5312
    -- upvalues: Random_new_ret (copy), RunService (copy), cube (copy), tween (copy), cf (copy)
    local Model = Instance.new("Model");
    Model.Name = "VirusCubes";
    local v1392 = u1390:FindFirstChildOfClass("Highlight");

    if v1392 then
        v1392:Clone().Parent = Model;
    end;

    Model.Parent = workspace.Thrown;
    local v1393 = {};
    local v1394 = {};

    for i = 0, 59 do
        local v1395 = i / 60 * 3.141592653589793 * 2;
        local v1396 = math.cos(v1395) * 30 / 13;
        local math_round_ret = math.round(v1396);
        local v1397 = math.sin(v1395) * 30 / 13;
        local math_round_ret2 = math.round(v1397);
        local v1398 = math_round_ret .. "," .. math_round_ret2;
        local v1399;

        if v1393[v1398] then
            v1399 = i;
        else
            v1393[v1398] = true;
            table.insert(v1394, { math_round_ret, math_round_ret2 });
            v1399 = i;
        end;
    end;

    local v1400 = #v1394;
    local v1401 = Random_new_ret:NextInteger(0, v1400 - 1);
    local v1402 = {};
    local u1403 = {};
    local v1404 = {};

    for i = 0, 2 do
        local v1405 = {
            row = 0,
            main = true,
            index = (v1401 + math.floor(i * v1400 / 3)) % v1400
        };
        local v1406 = 20 * Random_new_ret:NextNumber(0.6, 1);
        v1405.top = math.floor(v1406);
        v1405.dir = Random_new_ret:NextInteger(0, 1) * 2 - 1;
        table.insert(v1402, v1405);
        local _ = i;
    end;

    local v1407 = 1;

    while v1407 <= #v1402 and #u1403 < 90 do
        local v1408 = v1402[v1407];
        local v1409 = 0;

        while v1408.row < v1408.top and (#u1403 < 90 and v1409 < 300) do
            v1409 = v1409 + 1;
            local v1410 = v1408.index .. ":" .. v1408.row;

            if not v1404[v1410] then
                v1404[v1410] = true;
                local v1411 = v1394[v1408.index + 1];
                local v1412 = {
                    x = v1411[1],
                    z = v1411[2],
                    row = v1408.row,
                    big = Random_new_ret:NextNumber() < 0.1,
                    order = v1408.row * 13 + Random_new_ret:NextNumber(0, 13)
                };
                table.insert(u1403, v1412);
            end;

            if v1408.main and Random_new_ret:NextNumber() < 0.06 then
                local v1413 = {
                    main = false,
                    index = v1408.index,
                    row = v1408.row
                };
                local row = v1408.row;
                local v1414 = (v1408.top - v1408.row) * Random_new_ret:NextNumber(0.3, 0.7);
                local math_floor_ret = math.floor(v1414);
                v1413.top = row + math.max(1, math_floor_ret);
                v1413.dir = -v1408.dir;
                table.insert(v1402, v1413);
            end;

            if Random_new_ret:NextNumber() < 0.65 then
                v1408.row = v1408.row + 1;
            else
                v1408.index = (v1408.index + v1408.dir) % v1400;
            end;
        end;

        v1407 = v1407 + 1;
    end;

    table.sort(u1403, function(p1415, p1416) -- Line: 5355
        return p1415.order < p1416.order;
    end);
    local os_clock_ret = os.clock();
    local u1417 = 0;
    local u1418 = {};
    local u1419 = 0;
    local u1420 = nil;
    u1420 = RunService.PreRender:Connect(function(p1421) -- Line: 5363
        -- upvalues: u1417 (ref), u1391 (copy), os_clock_ret (copy), u1420 (ref), Model (copy), u1419 (ref), u1403 (copy), cube (ref), u1390 (copy), tween (ref), u1389 (copy), cf (ref), Random_new_ret (ref), u1418 (copy)
        u1417 = u1417 + p1421 * (u1391 and math.max(u1391.scale, 0) or 1);

        if os.clock() - os_clock_ret > 6 then
            u1420:Disconnect();
            Model:Destroy();

            return;
        end;

        while u1419 < #u1403 and u1417 >= u1419 / #u1403 * 0.6 do
            u1419 = u1419 + 1;
            local v1422 = u1403[u1419];
            local v1423 = v1422.big and 19.5 or 13;
            local v1424 = cube(Model, u1390, v1423);
            tween(v1424, 0.12, "Back", {
                Size = Vector3.new(1, 1, 1) * v1423
            });
            v1422.part = v1424;
            v1422.home = u1389 * cf(v1422.x * 13, (v1422.row + 0.5) * 13, v1422.z * 13);
            v1422.ends = 0.75 + Random_new_ret:NextNumber(0.15, 0.6);
            v1422.size = v1423;
            v1422.next = 0;
            v1424.CFrame = v1422.home;
            table.insert(u1418, v1422);
        end;

        for i = #u1418, 1, -1 do
            local v1425 = u1418[i];
            local v1426 = v1425.ends - u1417;
            local v1427;

            if v1426 <= 0 then
                v1425.part:Destroy();
                table.remove(u1418, i);
                v1427 = i;
            else
                if u1417 >= v1425.next then
                    v1425.next = u1417 + Random_new_ret:NextNumber(0.04, 0.1);

                    if Random_new_ret:NextNumber() < 0.03 then
                        local v1428 = ({ Vector3.new(1, 0, 0), Vector3.new(0, 1, 0), Vector3.new(0, 0, 1) })[Random_new_ret:NextInteger(1, 3)] * 13 * (Random_new_ret:NextInteger(0, 1) * 2 - 1);
                        v1425.part.CFrame = v1425.home * cf(v1428);
                    else
                        v1425.part.CFrame = v1425.home;
                    end;
                end;

                if v1426 < 0.12 then
                    local v1429 = v1426 / 0.12;
                    v1425.part.Size = Vector3.new(1, 1, 1) * v1425.size * v1429 * v1429;
                    v1427 = i;
                else
                    v1427 = i;
                end;
            end;
        end;

        if u1419 >= #u1403 and #u1418 == 0 then
            u1420:Disconnect();
            Model:Destroy();
        end;
    end);
end;

local function cubeTrails(u1430, u1431, u1432) -- Line: 5413
    -- upvalues: RunService (copy), Random_new_ret (copy), cf (copy), cube (copy), tween (copy), destroyIn (copy)
    local Model = Instance.new("Model");
    Model.Name = "VirusCubes";
    local v1433 = u1431:FindFirstChildOfClass("Highlight");

    if v1433 then
        v1433:Clone().Parent = Model;
    end;

    Model.Parent = workspace.Thrown;
    local u1434 = {};
    local os_clock_ret = os.clock();
    local u1435 = 0;
    local u1436 = nil;
    u1436 = RunService.PreRender:Connect(function(p1437) -- Line: 5419
        -- upvalues: os_clock_ret (copy), u1432 (copy), u1435 (ref), u1434 (copy), Random_new_ret (ref), u1430 (copy), cf (ref), cube (ref), Model (copy), u1431 (copy), tween (ref), destroyIn (ref), u1436 (ref)
        local v1438 = os.clock() - os_clock_ret;

        if v1438 < u1432 then
            u1435 = u1435 + 5 * p1437;

            while u1435 >= 1 do
                u1435 = u1435 - 1;
                local v1439 = {
                    born = v1438,
                    life = Random_new_ret:NextNumber(1.2, 2),
                    radius = Random_new_ret:NextNumber(34, 46),
                    start = Random_new_ret:NextNumber(0, 80),
                    climb = Random_new_ret:NextNumber(50, 120),
                    speed = Random_new_ret:NextNumber(0.5, 1),
                    phase = Random_new_ret:NextNumber(0, 6.283185307179586)
                };
                table.insert(u1434, v1439);
            end;
        end;

        for i = #u1434, 1, -1 do
            local v1440 = u1434[i];
            local v1441 = v1438 - v1440.born;
            local v1442;

            if v1440.life <= v1441 then
                table.remove(u1434, i);
                v1442 = i;
            else
                local v1443 = v1440.phase + v1440.speed * v1441;
                local Position = (u1430 * cf(math.cos(v1443) * v1440.radius, v1440.start + v1440.climb * v1441 / v1440.life, math.sin(v1443) * v1440.radius)).Position;

                if v1440.last and (Position - v1440.last).Magnitude < 7 then
                    v1442 = i;
                else
                    v1440.last = Position;
                    local v1444 = math.round(Position.X / 2) * 2;
                    local v1445 = math.round(Position.Y / 2) * 2;
                    local v1446 = math.round(Position.Z / 2) * 2;
                    local Vector3_new_ret = Vector3.new(v1444, v1445, v1446);
                    local v1447 = Random_new_ret:NextNumber(3, 6) * (1 - 0.4 * v1441 / v1440.life);
                    local u1448 = cube(Model, u1431, v1447);
                    u1448.Size = Vector3.new(1, 1, 1) * v1447;
                    u1448.CFrame = CFrame.new(Vector3_new_ret);
                    local v1449 = Random_new_ret:NextNumber(0.25, 0.45);
                    task.delay(math.max(v1449 - 0.2, 0), function() -- Line: 5444
                        -- upvalues: u1448 (copy), tween (ref)
                        if u1448.Parent then
                            tween(u1448, 0.2, "Quad", {
                                Size = Vector3.new(0.01, 0.01, 0.01)
                            }, "In");
                        end;
                    end);
                    destroyIn(u1448, v1449);
                    v1442 = i;
                end;
            end;
        end;

        if u1432 <= v1438 and #u1434 == 0 then
            u1436:Disconnect();
            destroyIn(Model, 0.5);
        end;
    end);
end;

local function endCharge(p1450, p1451) -- Line: 5460
    -- upvalues: u1181 (copy), u1180 (copy), bladeGlow (copy), switch (copy)
    local v1452 = u1181[p1450];

    if not v1452 or v1452.ended then
        return;
    end;

    v1452.ended = true;
    v1452.follow:Disconnect();
    v1452.charging = false;
    local v1453 = u1180[p1450];

    if v1453 then
        bladeGlow(v1453, 0.25, true);
        v1453.stop(0.3);
    end;

    if not p1451 then
        switch(v1452.model, false, "ParticleEmitter");
    end;
end;

local function u1480(u1454) -- Line: 5478
    -- upvalues: Kit (copy), endCharge (copy), tips (copy), u1181 (copy), RunService (copy), Random_new_ret (copy), destroyIn (copy), emit (copy), place (copy), u1180 (copy), bladeGlow (copy), burst (copy)
    local Charge = Kit.Infernal.Charge;
    endCharge(u1454.char);
    local u1455 = Charge.Fireball:Clone();
    u1455:ScaleTo(0.1);
    u1455:PivotTo((tips(u1454)));
    u1455.Parent = workspace.Thrown;
    local u1456 = {
        charging = true,
        model = u1455,
        started = os.clock()
    };
    u1181[u1454.char] = u1456;
    task.delay(4, function() -- Line: 5487
        -- upvalues: u1456 (copy), u1455 (copy)
        if not u1456.thrown then
            u1455:Destroy();
        end;
    end);
    u1456.follow = RunService.PreRender:Connect(function() -- Line: 5492
        -- upvalues: u1456 (copy), endCharge (ref), u1454 (copy), u1455 (copy), tips (ref)
        local v1457 = os.clock() - u1456.started;

        if v1457 >= 1 then
            endCharge(u1454.char);

            return;
        end;

        if u1455.Parent then
            local math_min_ret = math.min(v1457 / 0.567, 1);
            u1455:ScaleTo(0.1 + 0.9 * (1 - (1 - math.min(math_min_ret, 1)) ^ 2));
            u1455:PivotTo((tips(u1454)));
        end;
    end);
    local Ball = u1455.Ball;
    local ChargeTrail = Charge.ChargeTrail;

    local function u1477() -- Line: 4888
        -- upvalues: Random_new_ret (ref), Ball (copy), ChargeTrail (copy), RunService (ref), destroyIn (ref)
        local v1458 = Random_new_ret:NextUnitVector();
        local LookVector = Ball.CFrame.LookVector;
        local v1459 = LookVector - v1458 * LookVector:Dot(v1458);

        if v1459.Magnitude < 0.01 then
            v1459 = v1458:Cross(Vector3.new(1, 0, 0));
        end;

        local u1460 = Ball.CFrame:ToObjectSpace(CFrame.fromMatrix(Ball.Position, v1459.Unit:Cross(v1458), v1458));
        local u1461 = Random_new_ret:NextNumber(8, 16);
        local u1462 = Random_new_ret:NextNumber(-3, 3);
        local u1463 = Random_new_ret:NextNumber(0.6, 1.1) * 3.141592653589793 * 2;
        local u1464 = Random_new_ret:NextNumber(0.18, 0.3);
        local u1465 = ChargeTrail:Clone();
        u1465.Anchored = true;
        u1465.CanCollide = false;
        u1465.CanQuery = false;
        u1465.CanTouch = false;
        u1465.CastShadow = false;
        u1465.Massless = true;
        local Size = u1465.Size;
        local os_clock_ret = os.clock();
        local u1466 = nil;

        local function u1475() -- Line: 4906
            -- upvalues: os_clock_ret (copy), u1464 (copy), Ball (ref), u1460 (copy), u1465 (copy), u1463 (copy), u1461 (copy), u1462 (copy), u1466 (ref), Size (copy)
            local v1467 = (os.clock() - os_clock_ret) / u1464;
            local math_min_ret = math.min(v1467, 1);
            local v1468 = 1 - (1 - math.min(math_min_ret, 1)) ^ 2;
            local v1469 = Ball.Parent and Ball.CFrame * u1460 or CFrame.new(u1465.Position);
            local v1470 = u1463 * v1468;
            local v1471 = u1461 * (1 - v1468);
            local v1472 = v1469.Position + v1469.RightVector * math.cos(v1470) * v1471 + v1469.UpVector * (u1462 * (1 - v1468)) - v1469.LookVector * math.sin(v1470) * v1471;
            local v1473 = u1466 and (v1472 - u1466).Magnitude > 0.001 and CFrame.lookAlong(Vector3.new(0, 0, 0), v1472 - u1466) or v1469.Rotation;
            u1466 = v1472;
            local v1474 = 35 * (os.clock() - os_clock_ret);
            local math_rad_ret = math.rad(v1474);
            u1465.CFrame = v1473 * CFrame.Angles(0, math_rad_ret, 0) + v1472;
            u1465.Size = Size * (1 - math_min_ret * 0.8);

            return math_min_ret >= 1;
        end;

        u1475();
        u1465.Parent = workspace.Thrown;
        local u1476 = nil;
        u1476 = RunService.PreRender:Connect(function() -- Line: 4921
            -- upvalues: u1475 (copy), u1476 (ref), destroyIn (ref), u1465 (copy)
            if u1475() then
                u1476:Disconnect();
                destroyIn(u1465, 0.5);
            end;
        end);
    end;

    task.spawn(function() -- Line: 4928
        -- upvalues: Ball (copy), u1477 (copy)
        local os_clock_ret = os.clock();

        while os.clock() - os_clock_ret < 0.567 and Ball.Parent do
            u1477();
            task.wait(0.14285714285714285);
        end;
    end);
    emit(place(Charge.Summon, u1455:GetPivot(), 3));
    local v1478 = u1180[u1454.char];

    if v1478 then
        bladeGlow(v1478, 0.567, false);
    end;

    task.spawn(function() -- Line: 5509
        -- upvalues: u1456 (copy), u1455 (copy), Charge (copy), burst (ref)
        while u1456.charging and u1455.Parent do
            local Folder = Instance.new("Folder");

            for _, child in ipairs(Charge.Mesh:GetChildren()) do
                local v1479 = child:Clone();

                if v1479:IsA("Model") then
                    v1479:ScaleTo(u1455:GetScale());
                end;

                v1479.Parent = Folder;
            end;

            burst(Folder, u1455.Ball, "auto");
            task.delay(5, function() -- Line: 5520
                -- upvalues: Folder (copy)
                Folder:Destroy();
            end);
            task.wait(0.45);
        end;
    end);

    function u1454.clean.charge() -- Line: 5526
        -- upvalues: endCharge (ref), u1454 (copy)
        endCharge(u1454.char);
    end;
end;

u6["Infernal Blades"] = {
    last = 108,
    rows = {
        { 0, function(u1481) -- Line: 5533
                -- upvalues: Kit (copy), sound (copy), darkFlash (copy), standUp (copy), Random_new_ret (copy), upright (copy), place (copy), emit (copy), trackRoot (copy), burst (copy), u979 (copy), Color3_fromRGB2 (copy), LocalPlayer (copy), aim (copy), lookFlat (copy), u1014 (copy), Color3_fromRGB_ret3 (copy), sendAim (copy)
                local WindUp = Kit.Infernal.WindUp;
                local root = u1481.root;
                u1481.sounds.FlamePillarUser = sound("FlamePillarUser", u1481.root);
                darkFlash(u1481.char);
                local u1482 = standUp(u1481.char);

                if u1482 then
                    u1482.char = u1481.char;
                    local os_clock_ret = os.clock();
                    task.spawn(function() -- Line: 4767
                        -- upvalues: os_clock_ret (copy), u1482 (copy), Random_new_ret (ref)
                        while os.clock() - os_clock_ret < 0.9 and u1482.con.Connected do
                            local v1483 = (os.clock() - os_clock_ret) / 0.7;
                            local v1484 = math.min(v1483, 1) * 0.7 + 1;
                            local v1485 = v1484 * Random_new_ret:NextNumber(0.9, 1.35);
                            local v1486 = v1484 * Random_new_ret:NextNumber(0.9, 1.5);
                            local v1487 = v1484 * Random_new_ret:NextNumber(0.8, 2);
                            local Vector3_new_ret = Vector3.new(v1485, v1486, v1487);

                            for _, v in ipairs(u1482.copies) do
                                local v1488 = v.copy.Parent and (v.copy:GetScale() / v.scale or 1) or 1;
                                local v1489 = v;

                                for i, v2 in pairs(v.sizes) do
                                    local v1490 = v1489.copy:FindFirstChild(i);

                                    if v1490 then
                                        v1490.Size = v2 * Vector3_new_ret * v1488;
                                    end;
                                end;
                            end;

                            task.wait(Random_new_ret:NextNumber(0.03, 0.05));
                        end;

                        for _, v in ipairs(u1482.copies) do
                            local v1491 = v.copy.Parent and (v.copy:GetScale() / v.scale or 1) or 1;
                            local v1492 = v;

                            for i, v2 in pairs(v.sizes) do
                                local v1493 = v1492.copy:FindFirstChild(i);

                                if v1493 then
                                    v1493.Size = v2 * v1491;
                                end;
                            end;
                        end;
                    end);

                    function u1481.clean.stand() -- Line: 5542
                        -- upvalues: u1481 (copy), u1482 (copy)
                        if u1481.cancelled then
                            u1482.stop(0.3);
                        end;
                    end;
                end;

                local v1494 = upright(u1481.root.CFrame);
                local v1495 = place(WindUp.WindUp, v1494, 2.5);
                emit(v1495);
                trackRoot(v1495, root, 2.5);
                burst(WindUp.Mesh, v1495.Main, "auto");
                u979(v1495.Main, Color3_fromRGB2(255, 28, 28), 0.6, 11, 11, 9);

                if u1481.char == LocalPlayer.Character then
                    if shared.addshake then
                        shared.addshake(2.350780532598715);
                    end;

                    aim(u1481, 0.35, {
                        look = function() -- Line: 5556, Name: look
                            -- upvalues: lookFlat (ref)
                            return CFrame.lookAlong(Vector3.new(0, 0, 0), lookFlat(workspace.CurrentCamera.CFrame));
                        end
                    });
                    u1014(0, 0.4, Color3_fromRGB_ret3, -0.1, -0.1, 0.65);
                    sendAim(u1481);
                end;
            end },
        { 26, function(p1496) -- Line: 5563
                -- upvalues: Kit (copy), upright (copy), mapRay (copy), emit (copy), ground (copy), destroyIn (copy), u979 (copy), Color3_fromRGB2 (copy), trackRoot (copy), u962 (copy), burst (copy), orbit (copy), seq (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), LocalPlayer (copy), u1014 (copy), drive (copy), lookFlat (copy)
                local Jump = Kit.Infernal.Jump;
                local root = p1496.root;
                local v1497 = upright(p1496.root.CFrame);
                local v1498 = Jump.First:Clone();
                local Fly = v1498.Fly;
                Fly.Parent = nil;

                if not mapRay(root.Position, Vector3.new(0, -4, 0)) then
                    v1498.G:Destroy();
                end;

                v1498:PivotTo(v1497);
                v1498.Parent = workspace.Thrown;
                emit(v1498, ground(root.CFrame));
                destroyIn(v1498, 3);
                u979(v1498.Root, Color3_fromRGB2(255, 28, 28), 0.5, 11, 5, 7);
                Fly.CFrame = upright(root.CFrame);
                Fly.Parent = workspace.Thrown;
                trackRoot(Fly, root, 2);
                u962(Fly, 0.4, true);
                burst(Jump.Mesh, Fly, "auto");
                destroyIn(Fly, 2);
                orbit(root, Jump.Trails);
                seq(p1496.char, {
                    {
                        0,
                        Color3_new_ret,
                        1,
                        Color3_fromRGB_ret,
                        1
                    },
                    {
                        0.08,
                        Color3_new_ret,
                        0,
                        Color3_fromRGB_ret,
                        0
                    },
                    {
                        0.28,
                        Color3_new_ret,
                        1,
                        Color3_fromRGB_ret,
                        1
                    }
                });

                if p1496.char == LocalPlayer.Character then
                    if shared.addshake then
                        shared.addshake(3.6730945821854917);
                    end;

                    u1014(0.05, 0.45, Color3_fromRGB2(255, 242, 238), 0, 0.05, 0.5);
                    drive(p1496, Vector3.new(75000, 75000, 75000), function(p1499, p1500) -- Line: 5589
                        -- upvalues: lookFlat (ref)
                        local v1501 = lookFlat(p1500.CFrame) * 100 * (1 - (1 - (1 - math.min(p1499 / 1.05, 1)) ^ 2));
                        local v1502 = 260 * (1 - (1 - (1 - math.min(p1499 / 0.6, 1)) ^ 2)) - 20 * p1499;

                        return v1501 + Vector3.new(0, v1502, 0);
                    end, 1.2);
                end;
            end },
        { 44, function(p1503) -- Line: 5594
                -- upvalues: u1480 (copy), LocalPlayer (copy), u1014 (copy), Color3_fromRGB2 (copy)
                u1480(p1503);

                if p1503.char == LocalPlayer.Character then
                    u1014(0.3, 0.5, Color3_fromRGB2(255, 247, 240), 0.02, 0.1, 0.45);
                end;
            end },
        { 85, function(p1504) -- Line: 5600
                -- upvalues: LocalPlayer (copy), level (copy), drive (copy)
                if p1504.char ~= LocalPlayer.Character then
                    return;
                end;

                level();
                drive(p1504, Vector3.new(95000, 95000, 95000), function(p1505) -- Line: 5605
                    return -workspace.CurrentCamera.CFrame.LookVector * 140 * (1 - (1 - (1 - math.min(p1505 / 0.9, 1)) ^ 2));
                end, 0.8);

                if shared.addshake then
                    shared.addshake(8.264462809917354);
                end;
            end },
        { 107, function(p1506) -- Line: 5610
                -- upvalues: u1180 (copy), LocalPlayer (copy), u192 (ref)
                local v1507 = u1180[p1506.char];

                if v1507 then
                    v1507.stop(0);
                end;

                if p1506.char == LocalPlayer.Character and u192 then
                    u192.con:Disconnect();
                    u192.body:Destroy();
                    u192 = nil;
                end;
            end }
    }
};

u7["Infernal Throw"] = function(p1508) -- Line: 5623
    -- upvalues: LocalPlayer (copy), level (copy), u1181 (copy), endCharge (copy), u1180 (copy), bladeGlow (copy), u1014 (copy), Color3_new_ret2 (copy), Kit (copy), emit (copy), place (copy), u1170 (copy), burst (copy), embers (copy), cf (copy), u1179 (copy), RunService (copy), switch (copy), destroyIn (copy)
    local Char = p1508.Char;

    if Char == LocalPlayer.Character then
        level();
    end;

    local u1509 = u1181[Char];

    if not (u1509 and (not u1509.thrown and (u1509.model.Parent and u1509.charging))) then
        endCharge(Char);

        return;
    end;

    local v1510 = u1181[Char];

    if v1510 and not v1510.ended then
        v1510.ended = true;
        v1510.follow:Disconnect();
        v1510.charging = false;
        local v1511 = u1180[Char];

        if v1511 then
            bladeGlow(v1511, 0.25, true);
            v1511.stop(0.3);
        end;
    end;

    u1509.thrown = true;
    u1509.id = p1508.Id;

    if Char == LocalPlayer.Character then
        u1014(0.05, 0.3, Color3_new_ret2, 0.016, 0.2, 0.75);
    end;

    local Charge = Kit.Infernal.Charge;
    local model = u1509.model;
    local Position = model:GetPivot().Position;
    local To = p1508.To;
    local u1512 = (To - Position).Magnitude > 0.01 and CFrame.lookAt(Position, To).Rotation or CFrame.identity;
    local math_max_ret = math.max((To - p1508.From).Magnitude / 250, 0.016666666666666666);
    emit(place(Charge.ThrowFX, u1512 + Position, 3));
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u1170;
    PointLight.Range = 18;
    PointLight.Brightness = 4;
    PointLight.Parent = model.Ball;
    local u1513 = burst(Charge.ThrowMesh, model.Ball, "auto");
    local u1515 = embers(function() -- Line: 5652
        -- upvalues: model (copy), u1512 (copy), cf (ref)
        local v1514 = model.Parent and CFrame.new(model.Ball.Position) * u1512 * (cf(0, 0, 0) * CFrame.Angles(1.5707963267948966, 0, 0));

        return v1514;
    end, Kit.Infernal.Pillar.Specs, (setmetatable({
        duration = math_max_ret
    }, {
        __index = u1179
    })));
    local os_clock_ret = os.clock();
    local u1518 = RunService.PreRender:Connect(function() -- Line: 5656
        -- upvalues: os_clock_ret (copy), model (copy), u1512 (copy), Position (copy), To (copy), math_max_ret (copy)
        local v1516 = os.clock() - os_clock_ret;

        if model.Parent then
            local v1517 = (u1512 + Position):Lerp(u1512 + To, (math.min(v1516 / math_max_ret, 1)));
            local math_rad_ret = math.rad(1080 * v1516);
            model:PivotTo(v1517 * CFrame.Angles(0, 0, math_rad_ret));
        end;
    end);

    function u1509.land() -- Line: 5662
        -- upvalues: u1518 (copy), u1513 (copy), u1515 (copy), switch (ref), model (copy), destroyIn (ref)
        u1518:Disconnect();
        u1513();
        u1515.finish();
        switch(model, false, "ParticleEmitter");
        destroyIn(model, 3);
    end;

    task.delay(6, function() -- Line: 5669
        -- upvalues: u1181 (ref), Char (copy), u1509 (copy)
        if u1181[Char] == u1509 and u1509.land then
            u1509.land();
            u1509.land = nil;
        end;
    end);
end;

u7["Infernal Impact"] = function(u1519) -- Line: 5677
    -- upvalues: Kit (copy), u1181 (copy), lookFlat (copy), LocalPlayer (copy), mapRay (copy), ring (copy), place (copy), cf (copy), emit (copy), colourUnder (copy), u979 (copy), u1170 (copy), risingRocks (copy), RunService (copy), tween (copy), destroyIn (copy), u3 (copy), u1182 (copy), u1014 (copy), Color3_new_ret2 (copy), Color3_fromRGB2 (copy), Color3_new_ret (copy)
    local Impact = Kit.Infernal.Impact;
    local Char = u1519.Char;
    local v1520 = u1181[Char];

    if v1520 and (v1520.id == u1519.Id and v1520.land) then
        v1520.land();
        v1520.land = nil;
    end;

    local Position = u1519.Position;
    local v1521 = (Position - u1519.From) * Vector3.new(1, 0, 1);

    if v1521.Magnitude < 0.01 then
        v1521 = lookFlat(workspace.CurrentCamera.CFrame);
    end;

    local CFrame_lookAlong_ret = CFrame.lookAlong(Position, v1521.Unit);
    local v1522, v1523;

    if Char == LocalPlayer.Character then
        v1522 = 1;
        v1523 = 1;
    else
        local Magnitude = (workspace.CurrentCamera.CFrame.Position - Position).Magnitude;
        local math_max_ret = math.max(1 - Magnitude / 240, 0);
        v1522 = math.sqrt(math_max_ret);
        v1523 = math.max(1 - Magnitude / 120, 0);
    end;

    local v1524 = 42 * v1522;

    if shared.addshake then
        shared.addshake((math.min((v1524 / 33) ^ 2 * 10, 10)));
    end;

    local v1525 = 12 * v1523;

    if shared.addshake then
        shared.addshake((math.min((v1525 / 33) ^ 2 * 10, 10)));
    end;

    ring(mapRay(Position + Vector3.new(0, 0.5, 0) + Vector3.new(0, 0.1, 0), Vector3.new(0, -8, 0)), 4, 15, 2.5, true);
    local v1526 = place(Impact.FirstImpactFX, CFrame_lookAlong_ret * cf(0, 3.267, 0), 4);
    emit(v1526, colourUnder(CFrame_lookAlong_ret.Position + Vector3.new(0, 2, 0)));
    u979(v1526.Center, u1170, 0.7, 70, 20, 14);
    risingRocks(CFrame_lookAlong_ret);
    local u1527 = place(Impact.OrbExploding, CFrame_lookAlong_ret, 3);
    emit(u1527, colourUnder(Position + Vector3.new(0, 2, 0)));
    local os_clock_ret = os.clock();
    local u1528 = nil;
    u1528 = RunService.PreRender:Connect(function() -- Line: 5699
        -- upvalues: os_clock_ret (copy), u1527 (copy), u1528 (ref), CFrame_lookAlong_ret (copy), cf (ref)
        local v1529 = os.clock() - os_clock_ret;

        if not u1527.Parent then
            u1528:Disconnect();

            return;
        end;

        local math_min_ret = math.min(v1529 / 0.8, 1);
        u1527:PivotTo(CFrame_lookAlong_ret * cf(0, 30 * (1 - (1 - math.min(math_min_ret, 1)) ^ 2), 0));
    end);
    task.delay(0.9, function() -- Line: 5707
        -- upvalues: u1527 (copy), tween (ref)
        local Decal = u1527:FindFirstChild("Decal", true);

        if Decal then
            tween(Decal, 0.58, "Exponential", {
                Transparency = 1
            });
        end;
    end);
    local Part = Instance.new("Part");
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.CFrame = CFrame_lookAlong_ret * cf(0, 1.5, 0);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u1170;
    PointLight.Range = 4;
    PointLight.Brightness = 0;
    PointLight.Parent = Part;
    Part.Parent = workspace.Thrown;
    tween(PointLight, 0.8, "Quad", {
        Range = 60,
        Brightness = 2.5
    }, "In");
    task.delay(0.8, function() -- Line: 5725
        -- upvalues: tween (ref), PointLight (copy)
        tween(PointLight, 0.6, "Quad", {
            Brightness = 0
        });
    end);
    destroyIn(Part, 1.4);
    local shared_sfx_ret = shared.sfx({
        RollOffMinDistance = 50,
        SoundId = "rbxassetid://" .. u3.FlamePillarExplosion[1],
        Volume = u3.FlamePillarExplosion[2],
        CFrame = CFrame.new(Position)
    });
    shared_sfx_ret:Play();
    u1182[u1519.Id] = {
        sound = shared_sfx_ret,
        position = Position
    };
    task.delay(13, function() -- Line: 5737
        -- upvalues: u1182 (ref), u1519 (copy)
        u1182[u1519.Id] = nil;
    end);

    if Char == LocalPlayer.Character then
        u1014(0.05, 0.3, Color3_new_ret2, 0.016, 0.2, 0.75);
    elseif v1522 > 0 then
        u1014(0, 0.6, Color3_fromRGB2(255, 226, 212), 0.02, -0.05, 0.25);
    end;

    for _, v in ipairs(u1519.Hits or {}) do
        if typeof(v) == "Instance" and v.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.Adornee = v;
            Highlight.FillColor = Color3_new_ret;
            Highlight.FillTransparency = 0;
            Highlight.OutlineColor = Color3_new_ret;
            Highlight.OutlineTransparency = 0;
            Highlight.Parent = v;
            local u1530 = 0.2;
            local u1531 = nil;
            local u1532 = 0.3;
            task.delay(0.15, function() -- Line: 333
                -- upvalues: tween (ref), Highlight (copy), u1530 (copy), u1531 (copy), u1532 (copy), destroyIn (ref)
                tween(Highlight, u1530, "Sine", {
                    FillTransparency = 1
                }, u1531);
                tween(Highlight, u1532, "Sine", {
                    OutlineTransparency = 1
                }, u1531);
                destroyIn(Highlight, u1532 + 0.05);
            end);
        end;
    end;
end;

local function heldFade(p1533, p1534) -- Line: 5752
    -- upvalues: u1184 (copy), tween (copy), destroyIn (copy)
    local v1535 = u1184[p1533];
    local v1536;

    if v1535 then
        v1536 = v1535[p1534];
    else
        v1536 = v1535;
    end;

    if not v1536 then
        return;
    end;

    v1535[p1534] = nil;
    v1536.token = nil;

    if v1536.glow.Parent then
        tween(v1536.glow, 0.6, "Quad", {
            FillTransparency = 1,
            OutlineTransparency = 1
        });
        destroyIn(v1536.glow, 0.7);
    end;
end;

u7["Infernal Held"] = function(u1537) -- Line: 5766
    -- upvalues: u1184 (copy), u1172 (copy), Color3_fromRGB2 (copy), Color3_new_ret (copy), tween (copy), heldFade (copy)
    local Hit = u1537.Hit;

    if typeof(Hit) ~= "Instance" or not Hit.Parent then
        return;
    end;

    u1184[u1537.Id] = u1184[u1537.Id] or {};
    local v1538 = u1184[u1537.Id];
    local v1539 = u1537.Infected and u1172 or Color3_fromRGB2(255, 139, 23);
    local u1540 = v1538[Hit];

    if u1540 and u1540.glow.Parent then
        tween(u1540.glow, 0.15, "Quad", {
            OutlineColor = v1539
        });
    else
        local Highlight = Instance.new("Highlight");
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.Adornee = Hit;
        Highlight.FillColor = Color3_new_ret;
        Highlight.FillTransparency = 0.5;
        Highlight.OutlineColor = v1539;
        Highlight.OutlineTransparency = 0;
        Highlight.Parent = Hit;
        u1540 = {
            glow = Highlight
        };
        v1538[Hit] = u1540;
        tween(Highlight, 0.15, "Quad", {
            FillTransparency = 0.15,
            OutlineTransparency = 0
        });
    end;

    local u1541 = {};
    u1540.token = u1541;
    task.delay((u1537.Time or 0) + 0.5, function() -- Line: 5785
        -- upvalues: u1540 (ref), u1541 (copy), heldFade (ref), u1537 (copy), Hit (copy)
        if u1540.token == u1541 then
            heldFade(u1537.Id, Hit);
        end;
    end);
end;

u7["Infernal Release"] = function(p1542) -- Line: 5792
    -- upvalues: heldFade (copy)
    heldFade(p1542.Id, p1542.Hit);
end;

local function setScale(p1543, p1544) -- Line: 5796
    p1543.scale = p1544;

    for _, v in ipairs(p1543.clocks) do
        v.scale = p1544;
    end;

    local math_clamp_ret = math.clamp(p1544, 0, 1);

    for _, v in ipairs(p1543.emitters) do
        if v[1].Parent then
            v[1].TimeScale = math_clamp_ret;
        end;
    end;
end;

local function tintAll(p1545, p1546, p1547) -- Line: 5809
    -- upvalues: lerpSequence (copy), u1170 (copy)
    for _, v in ipairs(p1545.clocks) do
        if v.tint then
            v.tint(p1546, p1547);
        end;
    end;

    for _, v in ipairs(p1545.emitters) do
        if v[1].Parent then
            v[1].Color = lerpSequence(v[2], p1546, p1547);
        end;
    end;

    p1545.light.Color = u1170:Lerp(p1546, p1547);
end;

local function collect(p1548, p1549) -- Line: 5823
    for _, descendant in ipairs(p1549:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            table.insert(p1548.emitters, { descendant, descendant.Color });
        end;
    end;
end;

local function pillarEnd(p1550) -- Line: 5831
    -- upvalues: tween (copy), destroyIn (copy), Color3_new_ret2 (copy)
    if p1550.over then
        return;
    end;

    p1550.over = true;
    p1550.con:Disconnect();
    tween(p1550.light, 0.6, "Quad", {
        Brightness = 0
    });
    destroyIn(p1550.bulb, 0.65);

    if p1550.grade then
        tween(p1550.grade, 0.6, "Quad", {
            Brightness = 0,
            Saturation = 0,
            Contrast = 0,
            TintColor = Color3_new_ret2
        });
        destroyIn(p1550.grade, 0.7);
    end;
end;

u7["Infernal Pillar"] = function(u1551) -- Line: 5845
    -- upvalues: Kit (copy), lookFlat (copy), LocalPlayer (copy), Random_new_ret (copy), u1183 (copy), u1014 (copy), Color3_fromRGB2 (copy), tween (copy), Color3_new_ret2 (copy), mapRay (copy), ring (copy), place (copy), cf (copy), emit (copy), colourUnder (copy), collect (copy), destroyIn (copy), switch (copy), burst (copy), embers (copy), u1176 (copy), u1177 (copy), u1178 (copy), twisters (copy), column (copy), u1174 (copy), u1175 (copy), u1170 (copy), RunService (copy), TweenService (copy), setScale (copy), pillarEnd (copy)
    local Pillar = Kit.Infernal.Pillar;
    local Char = u1551.Char;
    local Position = u1551.Position;
    local v1552 = (Position - u1551.From) * Vector3.new(1, 0, 1);

    if v1552.Magnitude < 0.01 then
        v1552 = lookFlat(workspace.CurrentCamera.CFrame);
    end;

    local CFrame_lookAlong_ret = CFrame.lookAlong(Position, v1552.Unit);
    local v1553 = Char == LocalPlayer.Character;
    local v1554;

    if Char == LocalPlayer.Character then
        v1554 = 1;
    else
        local Magnitude = (workspace.CurrentCamera.CFrame.Position - Position).Magnitude;
        local math_max_ret = math.max(1 - Magnitude / 240, 0);
        v1554 = math.sqrt(math_max_ret);
        math.max(1 - Magnitude / 120, 0);
    end;

    local u1555 = {
        scale = 1,
        k = 0,
        at = CFrame_lookAlong_ret,
        ends = os.clock() + 5,
        clocks = {},
        emitters = {},
        seed = Random_new_ret:NextNumber(0, 100),
        s = v1554,
        own = v1553
    };
    u1183[u1551.Id] = u1555;
    local v1556 = 48 * v1554;

    if shared.addshake then
        shared.addshake((math.min((v1556 / 33) ^ 2 * 10, 10)));
    end;

    local v1557 = 14 * v1554;

    if shared.addshake then
        shared.addshake((math.min((v1557 / 33) ^ 2 * 10, 10)));
    end;

    if v1553 or v1554 > 0 then
        u1014(0, 0.6, Color3_fromRGB2(255, 244, 232), 0.2, 0, 0.1);
    end;

    if v1553 then
        v1554 = math.max(v1554, 0.6) or v1554;
    end;

    if v1554 > 0 then
        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
        ColorCorrectionEffect.Parent = workspace.CurrentCamera;
        tween(ColorCorrectionEffect, 0.2, "Sine", {
            TintColor = Color3_new_ret2:Lerp(Color3_fromRGB2(255, 238, 226), v1554),
            Brightness = -0.03 * v1554,
            Saturation = 0.05 * v1554,
            Contrast = math.min(0.3 * v1554, 0.5)
        });
        u1555.grade = ColorCorrectionEffect;
        u1555.g = v1554;
    end;

    ring(mapRay(Position + Vector3.new(0, 0.5, 0) + Vector3.new(0, 0.1, 0), Vector3.new(0, -8, 0)), 6, 40, 3.5, true);
    emit(place(Pillar.AppearFX, CFrame_lookAlong_ret * cf(0, 3.267, 0), 3), colourUnder(CFrame_lookAlong_ret.Position + Vector3.new(0, 2, 0)));
    local u1558 = Pillar.PillarFX:Clone();
    local FirePillar = u1558.FirePillar;
    FirePillar.CFrame = CFrame_lookAlong_ret * CFrame.Angles(0, 0, 1.5707963267948966) * cf(92.143, 0, 0);
    u1558.Parent = workspace.Thrown;
    u1555.fx = u1558;
    collect(u1555, u1558);
    destroyIn(u1558, 8);
    task.delay(5, function() -- Line: 5879
        -- upvalues: switch (ref), u1558 (copy)
        switch(u1558, false, "ParticleEmitter");
    end);
    u1555.mesh = burst(Pillar.Mesh, FirePillar, "auto");
    local clocks = u1555.clocks;
    local v1559 = embers(CFrame_lookAlong_ret, Pillar.Specs, u1176);
    table.insert(clocks, v1559);
    local clocks2 = u1555.clocks;
    local v1560 = embers(CFrame_lookAlong_ret, Pillar.Specs, u1177);
    table.insert(clocks2, v1560);
    local clocks3 = u1555.clocks;
    local v1561 = embers(CFrame_lookAlong_ret, Pillar.Trail, u1178);
    table.insert(clocks3, v1561);
    local v1562 = u1555.clocks[2];
    local v1563 = u1555.clocks[3];
    u1555.inner = u1555.clocks[1];
    u1555.outer = v1562;
    u1555.trail = v1563;
    u1555.twist = twisters(CFrame_lookAlong_ret, Pillar.Spirals);
    table.insert(u1555.clocks, u1555.twist);
    u1555.columns = {};

    for _, child in ipairs(Pillar.Core:GetChildren()) do
        local v1564 = column(CFrame_lookAlong_ret, child, u1174);
        table.insert(u1555.columns, v1564);
        table.insert(u1555.clocks, v1564);
    end;

    u1555.shell = column(CFrame_lookAlong_ret, Pillar.Outer, u1175);
    table.insert(u1555.clocks, u1555.shell);
    local Part = Instance.new("Part");
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.CFrame = CFrame_lookAlong_ret * cf(0, 25, 0);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u1170;
    PointLight.Range = 70;
    PointLight.Brightness = 3;
    PointLight.Parent = Part;
    Part.Parent = workspace.Thrown;
    u1555.bulb = Part;
    u1555.light = PointLight;
    u1555.con = RunService.PreRender:Connect(function(p1565) -- Line: 5909
        -- upvalues: u1555 (copy), TweenService (ref), Random_new_ret (ref), setScale (ref), PointLight (copy), pillarEnd (ref)
        local os_clock_ret = os.clock();

        if u1555.warp then
            local v1566 = os_clock_ret - u1555.warp;
            local v1567;

            if v1566 < 0.45 then
                v1567 = 1 - TweenService:GetValue(math.clamp(v1566 / 0.45, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
            elseif v1566 < 0.75 then
                if not u1555.nextTwitch then
                    u1555.nextTwitch = os_clock_ret + Random_new_ret:NextNumber(0.08, 0.18);
                end;

                if u1555.nextTwitch <= os_clock_ret then
                    u1555.twitchUntil = os_clock_ret + 0.04;
                    u1555.twitchK = Random_new_ret:NextNumber(-1.5, 2.5);
                    u1555.nextTwitch = os_clock_ret + 0.04 + Random_new_ret:NextNumber(0.08, 0.18);
                end;

                v1567 = u1555.twitchUntil and os_clock_ret < u1555.twitchUntil and (u1555.twitchK or 0) or 0;
            elseif v1566 < 1.35 then
                v1567 = TweenService:GetValue(math.clamp((v1566 - 0.75) / 0.6, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            else
                u1555.warp = nil;
                v1567 = 1;
            end;

            local v1568 = u1555;
            v1568.ends = v1568.ends + p1565 * (1 - v1567);
            setScale(u1555, v1567);
        end;

        local v1569 = u1555;
        v1569.k = v1569.k + p1565 * u1555.scale;
        PointLight.Brightness = 3 * (1 + 0.35 * math.noise(u1555.k * 9, u1555.seed));

        if u1555.ends <= os_clock_ret then
            pillarEnd(u1555);
        end;
    end);
    task.delay(12, function() -- Line: 5941
        -- upvalues: u1183 (ref), u1551 (copy), u1555 (copy)
        if u1183[u1551.Id] == u1555 then
            u1183[u1551.Id] = nil;
        end;
    end);
end;

u7["Infernal Infect"] = function(p1570) -- Line: 5948
    -- upvalues: Kit (copy), u1183 (copy), u1182 (copy), tween (copy), destroyIn (copy), u3 (copy), u1172 (copy), Color3_fromRGB2 (copy), tintAll (copy), veins (copy), emit (copy), place (copy), u1173 (copy), cf (copy), colourUnder (copy), Color3_new_ret2 (copy), switch (copy), collect (copy), cubeTrails (copy)
    local Infection = Kit.Infernal.Infection;
    local u1571 = u1183[p1570.Id];
    local v1572 = u1182[p1570.Id];
    local v1573 = v1572 and v1572.position or p1570.Position;

    if v1572 and v1572.sound.Parent then
        tween(v1572.sound, 0.25, "Sine", {
            Volume = 0
        });
        destroyIn(v1572.sound, 0.3);
    end;

    local shared_sfx_ret = shared.sfx({
        RollOffMinDistance = 50,
        SoundId = "rbxassetid://" .. u3.FlamePillarInfection[1],
        Volume = u3.FlamePillarInfection[2],
        CFrame = CFrame.new(v1573)
    });
    shared_sfx_ret.TimePosition = 0.35;
    shared_sfx_ret:Play();

    if not u1571 or (u1571.over or (u1571.infected or u1571.ends - os.clock() <= 0.05)) then
        return;
    end;

    u1571.infected = true;
    local at = u1571.at;
    local v1574 = os.clock() + 3.5;
    local u1575 = v1574 - u1571.ends;
    u1571.ends = v1574;
    local v1576 = 32 * u1571.s;

    if shared.addshake then
        shared.addshake((math.min((v1576 / 33) ^ 2 * 10, 10)));
    end;

    if u1571.mesh then
        u1571.mesh();
    end;

    u1571.warp = os.clock();
    local os_clock_ret = os.clock();
    task.spawn(function() -- Line: 5979
        -- upvalues: os_clock_ret (copy), u1571 (copy), u1172 (ref), Color3_fromRGB2 (ref), tintAll (ref)
        while os.clock() - os_clock_ret < 0.75 and not u1571.over do
            local v1577 = os.clock() - os_clock_ret;
            tintAll(u1571, u1172:Lerp(Color3_fromRGB2(20, 0, 0), math.sin(v1577 * 6) * 0.5 + 0.5), (v1577 / 0.75) ^ 2);
            task.wait(0.06);
        end;
    end);
    veins(at, Infection.Cubes, u1571);
    task.delay(0.45, function() -- Line: 5988
        -- upvalues: emit (ref), place (ref), Infection (copy), at (copy)
        emit(place(Infection.TransformFX, at, 3));
    end);
    task.delay(0.75, function() -- Line: 5991
        -- upvalues: u1571 (copy), tintAll (ref), u1173 (ref), Infection (copy), at (copy), place (ref), cf (ref), emit (ref), colourUnder (ref), tween (ref), Color3_new_ret2 (ref), Color3_fromRGB2 (ref), u1575 (copy), switch (ref), collect (ref), destroyIn (ref), cubeTrails (ref)
        if u1571.over then
            return;
        end;

        tintAll(u1571, u1173, 1);
        local v1578 = u1571.ends - os.clock() + 0.4;
        local v1579 = 48 * u1571.s;

        if shared.addshake then
            shared.addshake((math.min((v1579 / 33) ^ 2 * 10, 10)));
        end;

        local v1580 = 20 * u1571.s;

        if shared.addshake then
            shared.addshake((math.min((v1580 / 33) ^ 2 * 10, 10)));
        end;

        local v1581 = at;
        emit(place(Infection.AppearFX, v1581 * cf(0, 3.267, 0), 3), colourUnder(v1581.Position + Vector3.new(0, 2, 0)));

        if u1571.grade then
            tween(u1571.grade, 0.6, "Sine", {
                TintColor = Color3_new_ret2:Lerp(Color3_fromRGB2(210, 190, 190), u1571.g),
                Brightness = -0.04 * u1571.g,
                Saturation = -0.1 * u1571.g,
                Contrast = 0.2 * u1571.g
            }, "InOut");
        end;

        local Children = Infection.Core:GetChildren();

        for _, v in ipairs(u1571.columns) do
            v.swap(Children[1], 0.6);
            v.extend(u1575);
        end;

        u1571.shell.swap(Infection.Outer, 0.6);
        u1571.shell.extend(u1575);
        switch(u1571.fx, false, "ParticleEmitter");
        local u1582 = Infection.PillarFX:Clone();
        u1582.VirusPillar.CFrame = at * CFrame.Angles(0, 0, 1.5707963267948966) * cf(92.143, 0, 0);
        u1582.Parent = workspace.Thrown;
        collect(u1571, u1582);

        for _, descendant in ipairs(u1582:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.TimeScale = math.clamp(u1571.scale, 0, 1);
            end;
        end;

        task.delay(v1578, function() -- Line: 6023
            -- upvalues: switch (ref), u1582 (copy)
            switch(u1582, false, "ParticleEmitter");
        end);
        destroyIn(u1582, v1578 + 3);
        u1571.twist.finish();
        u1571.inner.swap(Infection.Specs);
        u1571.outer.swap(Infection.Specs);
        u1571.trail.swap(Infection.Trail);

        for _, v in ipairs({ u1571.inner, u1571.outer, u1571.trail }) do
            v.extend(u1575);
        end;

        cubeTrails(at, Infection.Cubes, v1578);
    end);
end;

local u1583 = {};

local function bladeTrail(p1584, p1585) -- Line: 6041
    -- upvalues: u1583 (copy), Kit (copy)
    for i in pairs(u1583) do
        if not i.Parent then
            u1583[i] = nil;
        end;
    end;

    local v1586;

    if p1584 then
        v1586 = p1584:FindFirstChild("#VIRABLADES");
    else
        v1586 = p1584;
    end;

    if not v1586 then
        return;
    end;

    local u1587 = u1583[p1584];

    if not u1587 or u1587.blades ~= v1586 then
        local BladeTrail = Kit.M1.BladeTrail;
        u1587 = {
            blades = v1586,
            trails = {}
        };

        for _, v in ipairs({ "Right", "Left" }) do
            local v1588 = v1586:FindFirstChild(v) and v1586[v]:FindFirstChild("Blade1");

            if v1588 then
                local v1589 = BladeTrail["1"]:Clone();
                local v1590 = BladeTrail["2"]:Clone();
                v1589.Name = "VirusTrail1";
                v1590.Name = "VirusTrail2";
                v1589.Parent = v1588;
                v1590.Parent = v1588;

                for _, child in ipairs(BladeTrail:GetChildren()) do
                    if child:IsA("Trail") then
                        local v1591 = child:Clone();
                        v1591.Enabled = false;
                        v1591.Attachment0 = v1589;
                        v1591.Attachment1 = v1590;
                        v1591.Parent = v1588;
                        table.insert(u1587.trails, {
                            trail = v1591,
                            blade = v1588
                        });
                    end;
                end;
            end;
        end;

        u1583[p1584] = u1587;
    end;

    local u1592 = os.clock() + p1585;
    u1587.till = u1592;

    for _, v in ipairs(u1587.trails) do
        local v1593;

        if p1585 > 0 then
            v1593 = v.blade.Transparency < 1;
        else
            v1593 = false;
        end;

        v.trail.Enabled = v1593;
    end;

    if p1585 > 0 then
        task.delay(p1585, function() -- Line: 6080
            -- upvalues: u1587 (ref), u1592 (copy)
            if u1587.till == u1592 then
                for _, v in ipairs(u1587.trails) do
                    v.trail.Enabled = false;
                end;
            end;
        end);
    end;
end;

local function _(p1594) -- Line: 6097
    local v1595 = tonumber(p1594.Combo) or 1;
    local math_clamp_ret = math.clamp(v1595, 1, 4);

    return math_clamp_ret, tostring(math_clamp_ret);
end;

function u7.M1Swing(p1596) -- Line: 6102
    -- upvalues: sound (copy), bladeTrail (copy)
    local v1597 = p1596.Char and p1596.Char:FindFirstChild("HumanoidRootPart");

    if v1597 then
        local v1598 = tonumber(p1596.Combo) or 1;
        local math_clamp_ret = math.clamp(v1598, 1, 4);
        tostring(math_clamp_ret);
        sound("M1Swing" .. math_clamp_ret, v1597);
        bladeTrail(p1596.Char, 0.6);
    end;
end;

function u7.M1Slash(p1599) -- Line: 6110
    -- upvalues: emit (copy), inside (copy), Kit (copy), bladeTrail (copy)
    local v1600 = p1599.Char and p1599.Char:FindFirstChild("HumanoidRootPart");

    if v1600 then
        local v1601 = tonumber(p1599.Combo) or 1;
        local math_clamp_ret = math.clamp(v1601, 1, 4);
        local v1602 = tostring(math_clamp_ret);
        emit(inside(Kit.M1.Swing[v1602], v1600, 0.5));
        bladeTrail(p1599.Char, 0.2);
    end;
end;

function u7.M1Hit(p1603) -- Line: 6119
    -- upvalues: sound (copy), Kit (copy), destroyIn (copy), cf (copy), upright (copy), emit (copy), Color3_new_ret2 (copy), tween (copy)
    local Hit = p1603.Hit;
    local v1604;

    if Hit then
        v1604 = Hit:FindFirstChild("HumanoidRootPart");
    else
        v1604 = Hit;
    end;

    if not v1604 then
        return;
    end;

    local v1605 = tonumber(p1603.Combo) or 1;
    local math_clamp_ret = math.clamp(v1605, 1, 4);
    local v1606 = tostring(math_clamp_ret);
    sound("M1Hit" .. math_clamp_ret, v1604);
    local v1607 = Kit.M1.Hit[v1606];
    local v1608 = p1603.Char and p1603.Char:FindFirstChild("HumanoidRootPart");
    local workspace_Terrain = workspace.Terrain;
    local v1609;

    if workspace_Terrain then
        v1609 = v1607:Clone();
        v1609.Parent = workspace_Terrain;
        destroyIn(v1609, 1.5);
    else
        v1609 = nil;
    end;

    if v1608 then
        v1609.WorldCFrame = cf(v1604.Position) * upright(v1608.CFrame).Rotation * CFrame.Angles(0, 3.141592653589793, 0);
        v1609.Orientation = v1609.Orientation + v1607.Orientation;
    else
        v1609.WorldCFrame = v1604.CFrame;
    end;

    emit(v1609);
    local Highlight = Instance.new("Highlight");
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = Hit;
    Highlight.FillColor = Color3_new_ret2;
    Highlight.FillTransparency = 0.3;
    Highlight.OutlineColor = Color3_new_ret2;
    Highlight.OutlineTransparency = 1;
    Highlight.Parent = Hit;
    tween(Highlight, 0.25, "Quad", {
        FillTransparency = 1
    });
    destroyIn(Highlight, 0.25);
end;

local u1610 = {};
local u1611 = nil;

local function meterSeen(p1612) -- Line: 6146
    -- upvalues: LocalPlayer (copy)
    local HumanoidRootPart = p1612.target:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return false;
    end;

    local v1613 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");

    if v1613 then
        v1613 = (v1613.Position - HumanoidRootPart.Position).Magnitude <= 50;
    end;

    return v1613 or (workspace.CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude <= 100;
end;

local function dropMeter(p1614) -- Line: 6156
    -- upvalues: u1610 (copy), u1611 (ref)
    local v1615 = u1610[p1614];
    u1610[p1614] = nil;

    if v1615 then
        v1615.gui:Destroy();
        v1615.level:Destroy();
    end;

    if not next(u1610) and u1611 then
        u1611:Disconnect();
        u1611 = nil;
    end;
end;

local function watchMeters() -- Line: 6169
    -- upvalues: u1611 (ref), RunService (copy), u1610 (copy), meterSeen (copy)
    if u1611 then
        return;
    end;

    u1611 = RunService.Heartbeat:Connect(function() -- Line: 6173
        -- upvalues: u1610 (ref), u1611 (ref), meterSeen (ref)
        for i, v in pairs(u1610) do
            if i:IsDescendantOf(workspace) then
                v.gui.Enabled = meterSeen(v);
            else
                local v1616 = u1610[i];
                u1610[i] = nil;

                if v1616 then
                    v1616.gui:Destroy();
                    v1616.level:Destroy();
                end;

                if not next(u1610) and u1611 then
                    u1611:Disconnect();
                    u1611 = nil;
                end;
            end;
        end;
    end);
end;

local function meterState(p1617) -- Line: 6184
    return p1617 <= 0 and 0 or (p1617 >= 1 and 2 or 1);
end;

local function fadeMeter(p1618, p1619) -- Line: 6188
    -- upvalues: tween (copy)
    for _, v in ipairs(p1618.parts) do
        local v1620 = 1;

        if p1619 == 2 then
            v1620 = v.full;
        elseif p1619 == 1 then
            v1620 = v.partial;
        end;

        tween(v.object, 0.162, "Linear", {
            [v.key] = v1620
        });
    end;
end;

local function fillMeter(p1621, p1622) -- Line: 6200
    if p1622 <= 0 then
        p1621.Transparency = NumberSequence.new(1);

        return;
    end;

    if p1622 >= 0.999 then
        p1621.Transparency = NumberSequence.new(0);

        return;
    end;

    p1621.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(p1622, 0),
        NumberSequenceKeypoint.new(p1622 + 0.001, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
end;

local function makeMeter(p1623, p1624) -- Line: 6215
    -- upvalues: Kit (copy), fillMeter (copy), LocalPlayer (copy), u1610 (copy), u1611 (ref), RunService (copy), meterSeen (copy)
    local v1625 = Kit.Meters:Clone();
    v1625.Name = "VirusMeter";
    v1625.ResetOnSpawn = false;
    v1625.Adornee = p1624;
    local v1626 = {};

    for _, descendant in ipairs(v1625:GetDescendants()) do
        local Attribute = descendant:GetAttribute("Old");

        if Attribute ~= nil then
            local v1627 = descendant:IsA("ImageLabel") and "ImageTransparency" or (descendant:IsA("GuiObject") and "BackgroundTransparency" or "Transparency");
            local Attribute2 = descendant:GetAttribute("Old2");
            table.insert(v1626, {
                object = descendant,
                key = v1627,
                full = Attribute,
                partial = Attribute2 == nil and Attribute and Attribute or Attribute2
            });
        end;
    end;

    local Gradient = v1625:FindFirstChild("Gradient", true);
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Changed:Connect(function(p1628) -- Line: 6231
        -- upvalues: fillMeter (ref), Gradient (copy)
        fillMeter(Gradient, p1628);
    end);
    Gradient.Transparency = NumberSequence.new(1);
    v1625.Parent = LocalPlayer.PlayerGui;
    local v1629 = {
        value = 0,
        state = 0,
        gui = v1625,
        parts = v1626,
        level = NumberValue,
        target = p1623
    };
    u1610[p1623] = v1629;

    if u1611 then
        return v1629;
    end;

    u1611 = RunService.Heartbeat:Connect(function() -- Line: 6173
        -- upvalues: u1610 (ref), u1611 (ref), meterSeen (ref)
        for i, v in pairs(u1610) do
            if i:IsDescendantOf(workspace) then
                v.gui.Enabled = meterSeen(v);
            else
                local v1630 = u1610[i];
                u1610[i] = nil;

                if v1630 then
                    v1630.gui:Destroy();
                    v1630.level:Destroy();
                end;

                if not next(u1610) and u1611 then
                    u1611:Disconnect();
                    u1611 = nil;
                end;
            end;
        end;
    end);

    return v1629;
end;

local function tickAt(p1631) -- Line: 6242
    -- upvalues: emit (copy), inside (copy), Kit (copy), sound (copy)
    local v1632 = p1631:FindFirstChild("Torso") or (p1631:FindFirstChild("UpperTorso") or p1631:FindFirstChild("HumanoidRootPart"));

    if not v1632 then
        return;
    end;

    emit(inside(Kit.Tick, v1632, 1.5));
    sound("MeterTick", v1632).PlaybackSpeed = 1.25;
end;

function u7.Meter(p1633) -- Line: 6252
    -- upvalues: u1610 (copy), makeMeter (copy), fadeMeter (copy), tween (copy), u1611 (ref), meterSeen (copy), tickAt (copy)
    local Hit = p1633.Hit;
    local v1634;

    if Hit then
        v1634 = Hit:FindFirstChild("HumanoidRootPart");
    else
        v1634 = Hit;
    end;

    if not v1634 then
        return;
    end;

    local u1635 = u1610[Hit];

    if p1633.Value > 0 and not u1635 then
        u1635 = makeMeter(Hit, v1634);
    end;

    if not u1635 then
        return;
    end;

    local v1636 = p1633.Value > 0;
    local Value = p1633.Value;
    local v1637 = Value <= 0 and 0 or (Value >= 1 and 2 or 1);

    if v1637 ~= u1635.state then
        u1635.state = v1637;
        fadeMeter(u1635, v1637);
    end;

    u1635.value = p1633.Value;
    u1635.stamp = os.clock();
    tween(u1635.level, 0.75, "Quad", {
        Value = p1633.Value
    });

    if not v1636 then
        local stamp = u1635.stamp;
        task.delay(0.75, function() -- Line: 6276
            -- upvalues: u1610 (ref), Hit (copy), u1635 (ref), stamp (copy), u1611 (ref)
            if u1610[Hit] == u1635 and u1635.stamp == stamp then
                local v1638 = Hit;
                local v1639 = u1610[v1638];
                u1610[v1638] = nil;

                if v1639 then
                    v1639.gui:Destroy();
                    v1639.level:Destroy();
                end;

                if not next(u1610) and u1611 then
                    u1611:Disconnect();
                    u1611 = nil;
                end;
            end;
        end);
    end;

    if p1633.Tick and meterSeen(u1635) then
        tickAt(Hit);
    end;
end;

local u1640 = setmetatable({}, {
    __mode = "k"
});

local function packSound(p1641, p1642) -- Line: 6289
    -- upvalues: Kit (copy), cf (copy)
    local v1643 = Kit.Dash.Sounds[p1641];
    local v1644 = {
        SoundId = v1643.SoundId,
        Volume = v1643.Volume,
        PlaybackSpeed = v1643.PlaybackSpeed,
        RollOffMode = v1643.RollOffMode,
        RollOffMinDistance = v1643.RollOffMinDistance,
        RollOffMaxDistance = v1643.RollOffMaxDistance
    };

    if typeof(p1642) == "Instance" then
        v1644.Parent = p1642;
    else
        v1644.CFrame = cf(p1642);
    end;

    local shared_sfx_ret = shared.sfx(v1644);
    shared_sfx_ret:Play();

    return shared_sfx_ret;
end;

local function tint(p1645, p1646) -- Line: 6309
    for _, descendant in ipairs(p1645:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Color = p1646;
        end;
    end;
end;

local function fadeSequences(u1647, u1648) -- Line: 6317
    -- upvalues: RunService (copy)
    local u1649 = {};

    for i, v in ipairs(u1647) do
        u1649[i] = v.Transparency;
    end;

    local os_clock_ret = os.clock();
    local u1650 = nil;
    u1650 = RunService.PreRender:Connect(function() -- Line: 6324
        -- upvalues: os_clock_ret (copy), u1648 (copy), u1647 (copy), u1649 (copy), u1650 (ref)
        local v1651 = (os.clock() - os_clock_ret) / u1648;
        local math_min_ret = math.min(v1651, 1);
        local math_sin_ret = math.sin(math_min_ret * 3.141592653589793 / 2);

        for i, v in ipairs(u1647) do
            local v1652 = {};

            for _, v2 in ipairs(u1649[i].Keypoints) do
                table.insert(v1652, NumberSequenceKeypoint.new(v2.Time, v2.Value + (1 - v2.Value) * math_sin_ret));
            end;

            v.Transparency = NumberSequence.new(v1652);
        end;

        if math_min_ret >= 1 then
            u1650:Disconnect();
        end;
    end);
end;

local function stopDash(p1653) -- Line: 6340
    -- upvalues: u1640 (copy), fadeSequences (copy), destroyIn (copy)
    if p1653 then
        p1653 = u1640[p1653];
    end;

    if not p1653 or p1653.stopped then
        return p1653;
    end;

    p1653.stopped = true;
    p1653.con:Disconnect();
    fadeSequences(p1653.trails, 0.45);

    for _, v in ipairs(p1653.parts) do
        destroyIn(v, 0.5);
    end;

    return p1653;
end;

local function dashDust(u1654, u1655) -- Line: 6354
    -- upvalues: RunService (copy), mapRay (copy), Kit (copy), tint (copy), groundColour (copy), emit (copy), destroyIn (copy), ring (copy), toss (copy)
    local u1656 = 0.0625;
    local u1657 = 0;
    local u1658 = 0;
    u1654.con = RunService.PreRender:Connect(function(p1659) -- Line: 6356
        -- upvalues: u1655 (copy), u1654 (copy), u1656 (ref), u1657 (ref), u1658 (ref), mapRay (ref), Kit (ref), tint (ref), groundColour (ref), emit (ref), destroyIn (ref), ring (ref), toss (ref)
        if not u1655.Parent then
            u1654.con:Disconnect();

            return;
        end;

        u1656 = u1656 + p1659;
        u1657 = u1657 + p1659;
        u1658 = u1658 + p1659;
        local v1660 = mapRay(u1655.Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -5, 0));

        if not v1660 then
            return;
        end;

        local Normal = v1660.Normal;
        local LookVector = u1655.CFrame.LookVector;
        local v1661 = LookVector - Normal * LookVector:Dot(Normal);
        local v1662 = v1661.Magnitude > 0.001 and v1661.Unit or Vector3.new(-0, -0, -1);
        local CFrame_lookAt_ret = CFrame.lookAt(v1660.Position, v1660.Position + v1662, Normal);

        if u1656 >= 0.0625 then
            u1656 = u1656 % 0.0625;
            local v1663 = Kit.Dash.VFX.GroundSmoke:Clone();
            tint(v1663.Smoke, groundColour(v1660));
            v1663.Parent = workspace.Terrain;
            v1663.WorldCFrame = CFrame_lookAt_ret + Normal * 0.6;
            emit(v1663);
            destroyIn(v1663, 3);
        end;

        if u1657 >= 0.1 then
            u1657 = u1657 % 0.1;
            ring(v1660, 3, 1.6, 0.25);
        end;

        if u1658 >= 0.16666666666666666 then
            u1658 = u1658 % 0.16666666666666666;
            toss(v1660, 2, 0.25, 0.8, 22, 45, (Normal * 2 - v1662).Unit, 65, 1);
        end;
    end);
end;

function u7.DashStart(p1664) -- Line: 6393
    -- upvalues: stopDash (copy), Kit (copy), upright (copy), CFrame_new_ret2 (copy), packSound (copy), mapRay (copy), tint (copy), groundColour (copy), LocalPlayer (copy), ring (copy), toss (copy), emit (copy), destroyIn (copy), burst (copy), u1 (copy), RunService (copy), bladeTrail (copy), u1640 (copy)
    local Char = p1664.Char;
    local u1665;

    if Char then
        u1665 = Char:FindFirstChild("HumanoidRootPart");
    else
        u1665 = Char;
    end;

    if not u1665 then
        return;
    end;

    stopDash(Char);
    local Dash = Kit.Dash;
    local v1666 = upright(u1665.CFrame);
    local v1667 = v1666 * CFrame_new_ret2;
    packSound("Start2", v1666.Position);
    local u1668 = {
        sounds = {},
        trails = {},
        parts = {}
    };

    for _, v in ipairs({ "Start1", "Start3", "Start4" }) do
        local sounds = u1668.sounds;
        local v1669 = packSound(v, u1665);
        table.insert(sounds, v1669);
    end;

    local v1670 = Dash.VFX.DashBurst:Clone();
    local Smoke = v1670.Main.Smoke;
    local v1671 = mapRay(v1667.Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -6, 0));

    if v1671 then
        tint(Smoke, groundColour(v1671));

        if Char == LocalPlayer.Character and (v1671.Material == Enum.Material.Grass or v1671.Material == Enum.Material.Fabric) then
            Smoke.A:Destroy();
        end;

        ring(v1671, 4, 1, 0.5);
        toss(v1671, 3, 0.3, 0.5, 8, 14, nil, 120, 1);
    else
        Smoke:Destroy();
    end;

    v1670.Parent = workspace.Terrain;
    v1670.WorldCFrame = v1667;
    emit(v1670);
    destroyIn(v1670, 3);
    burst(Dash.VFX.DashMesh, v1667);

    if Char == LocalPlayer.Character and shared.addshake then
        shared.addshake(5.289256198347108);
    end;

    for _, v in ipairs(u1) do
        local v1672 = Char:FindFirstChild(v);

        if v1672 then
            for _, child in ipairs(Dash.VFX.LimbTrails:Clone():GetChildren()) do
                child.Parent = v1672;
                table.insert(u1668.parts, child);

                if child:IsA("Trail") then
                    table.insert(u1668.trails, child);
                end;
            end;
        end;
    end;

    local u1673 = 0.0625;
    local u1674 = 0;
    local u1675 = 0;
    u1668.con = RunService.PreRender:Connect(function(p1676) -- Line: 6356
        -- upvalues: u1665 (copy), u1668 (copy), u1673 (ref), u1674 (ref), u1675 (ref), mapRay (ref), Kit (ref), tint (ref), groundColour (ref), emit (ref), destroyIn (ref), ring (ref), toss (ref)
        if not u1665.Parent then
            u1668.con:Disconnect();

            return;
        end;

        u1673 = u1673 + p1676;
        u1674 = u1674 + p1676;
        u1675 = u1675 + p1676;
        local v1677 = mapRay(u1665.Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -5, 0));

        if not v1677 then
            return;
        end;

        local Normal = v1677.Normal;
        local LookVector = u1665.CFrame.LookVector;
        local v1678 = LookVector - Normal * LookVector:Dot(Normal);
        local v1679 = v1678.Magnitude > 0.001 and v1678.Unit or Vector3.new(-0, -0, -1);
        local CFrame_lookAt_ret = CFrame.lookAt(v1677.Position, v1677.Position + v1679, Normal);

        if u1673 >= 0.0625 then
            u1673 = u1673 % 0.0625;
            local v1680 = Kit.Dash.VFX.GroundSmoke:Clone();
            tint(v1680.Smoke, groundColour(v1677));
            v1680.Parent = workspace.Terrain;
            v1680.WorldCFrame = CFrame_lookAt_ret + Normal * 0.6;
            emit(v1680);
            destroyIn(v1680, 3);
        end;

        if u1674 >= 0.1 then
            u1674 = u1674 % 0.1;
            ring(v1677, 3, 1.6, 0.25);
        end;

        if u1675 >= 0.16666666666666666 then
            u1675 = u1675 % 0.16666666666666666;
            toss(v1677, 2, 0.25, 0.8, 22, 45, (Normal * 2 - v1679).Unit, 65, 1);
        end;
    end);
    bladeTrail(Char, 1);
    u1640[Char] = u1668;
    task.delay(0.55, function() -- Line: 6442
        -- upvalues: u1640 (ref), Char (copy), u1668 (copy), stopDash (ref)
        if u1640[Char] == u1668 then
            stopDash(Char);
        end;
    end);
end;

function u7.DashSwing(p1681) -- Line: 6449
    -- upvalues: packSound (copy), stopDash (copy)
    local v1682 = p1681.Char and p1681.Char:FindFirstChild("HumanoidRootPart");

    if v1682 then
        packSound(p1681.Twin and "SwingTwin" or "SwingSingle", v1682);
    end;

    stopDash(p1681.Char);
end;

function u7.DashSlash(u1683) -- Line: 6457
    -- upvalues: bladeTrail (copy), upright (copy), Kit (copy), colourUnder (copy), destroyIn (copy), emit (copy)
    local u1684 = u1683.Char and u1683.Char:FindFirstChild("HumanoidRootPart");

    if not u1684 then
        return;
    end;

    bladeTrail(u1683.Char, 0.2 + (u1683.Twin and 0.035 or 0));

    local function slash() -- Line: 6463
        -- upvalues: u1684 (copy), upright (ref), u1683 (copy), Kit (ref), colourUnder (ref), destroyIn (ref), emit (ref)
        if not u1684.Parent then
            return;
        end;

        local v1685 = upright(u1684.CFrame);
        local v1686 = u1683.Twin and Kit.Dash.VFX.SlashTwin or Kit.Dash.VFX.SlashSingle;
        local v1687 = colourUnder(v1685.Position);
        local workspace_Terrain = workspace.Terrain;
        local v1688;

        if workspace_Terrain then
            v1688 = v1686:Clone();
            v1688.Parent = workspace_Terrain;
            destroyIn(v1688, 1.8);
        else
            v1688 = nil;
        end;

        v1688.WorldCFrame = v1685;
        emit(v1688, v1687);
    end;

    if u1683.Twin then
        task.delay(0.035, slash);

        return;
    end;

    if not u1684.Parent then
        return;
    end;

    local v1689 = upright(u1684.CFrame);
    local v1690 = u1683.Twin and Kit.Dash.VFX.SlashTwin or Kit.Dash.VFX.SlashSingle;
    local v1691 = colourUnder(v1689.Position);
    local workspace_Terrain = workspace.Terrain;
    local v1692;

    if workspace_Terrain then
        v1692 = v1690:Clone();
        v1692.Parent = workspace_Terrain;
        destroyIn(v1692, 1.8);
    else
        v1692 = nil;
    end;

    v1692.WorldCFrame = v1689;
    emit(v1692, v1691);
end;

function u7.DashHit(p1693) -- Line: 6477
    -- upvalues: LocalPlayer (copy), packSound (copy), Kit (copy), cf (copy), upright (copy), destroyIn (copy), emit (copy), CFrame_Angles_ret (copy), tween (copy)
    local v1694 = p1693.Char and p1693.Char:FindFirstChild("HumanoidRootPart");
    local v1695 = p1693.Hit and p1693.Hit:FindFirstChild("HumanoidRootPart");

    if not (v1694 and v1695) then
        return;
    end;

    if p1693.Char == LocalPlayer.Character and shared.addshake then
        shared.addshake(5.289256198347108);
    end;

    if p1693.Hit == LocalPlayer.Character and shared.addshake then
        shared.addshake(5.289256198347108);
    end;

    packSound("Hit", v1695);
    local v1696 = p1693.Twin and Kit.Dash.VFX.HitTwin or Kit.Dash.VFX.HitSingle;
    local v1697 = cf(v1695.Position) * upright(v1694.CFrame).Rotation;
    local workspace_Terrain = workspace.Terrain;
    local v1698;

    if workspace_Terrain then
        v1698 = v1696:Clone();
        v1698.Parent = workspace_Terrain;
        destroyIn(v1698, 1.6);
    else
        v1698 = nil;
    end;

    v1698.WorldCFrame = v1697;
    emit(v1698, nil);

    if p1693.Rolled then
        local v1699 = Kit.Dash.VFX.Ring:Clone();
        v1699.Size = Vector3.new(1, 3, 1);
        v1699.CFrame = v1695.CFrame * CFrame_Angles_ret;
        v1699.Parent = workspace.Thrown;
        tween(v1699, 0.35, "Sine", {
            Size = Vector3.new(11.25, 0, 11.25),
            Transparency = 1
        });
        destroyIn(v1699, 0.35);
    end;
end;

function u7.DashCancel(p1700) -- Line: 6497
    -- upvalues: bladeTrail (copy), stopDash (copy), tween (copy), destroyIn (copy)
    bladeTrail(p1700.Char, 0);
    local v1701 = stopDash(p1700.Char);

    for _, v in ipairs(v1701 and v1701.sounds or {}) do
        if v.Parent then
            tween(v, 0.2, "Sine", {
                Volume = 0
            });
            destroyIn(v, 0.2);
        end;
    end;
end;

local function close(p1702, p1703) -- Line: 6508
    -- upvalues: u5 (copy), LocalPlayer (copy), u192 (ref), level (copy), quiet (copy)
    if not p1702.alive then
        return;
    end;

    p1702.alive = false;
    p1702.cancelled = p1703;
    p1702.con:Disconnect();

    if u5[p1702.char] == p1702 then
        u5[p1702.char] = nil;
    end;

    for i in pairs(p1702.clean) do
        local v1704 = p1702.clean[i];
        p1702.clean[i] = nil;

        if v1704 then
            v1704();
        end;
    end;

    if p1702.track then
        p1702.track.Priority = Enum.AnimationPriority.Movement;
    end;

    if p1702.char == LocalPlayer.Character then
        if u192 and (p1703 or not u192.free) and u192 then
            u192.con:Disconnect();
            u192.body:Destroy();
            u192 = nil;
        end;

        if not u192 then
            level(p1702.move.freeTurn);
        end;
    end;

    if p1703 then
        for i in pairs(p1702.sounds) do
            quiet(p1702, i, 0.225);
        end;
    end;
end;

local function runTo(p1705, p1706) -- Line: 6539
    local rows = p1705.move.rows;

    while p1705.alive and (rows[p1705.index] and rows[p1705.index][1] <= p1706) do
        local v1707 = rows[p1705.index];
        p1705.index = p1705.index + 1;
        local success, result = pcall(v1707[2], p1705);

        if not success then
            warn("[Virus Overlord] " .. p1705.name .. " frame " .. v1707[1] .. ": " .. tostring(result));
        end;
    end;
end;

local function findTrack(p1708) -- Line: 6551
    local v1709 = p1708.char:FindFirstChildOfClass("Humanoid");

    if v1709 then
        v1709 = v1709:FindFirstChildOfClass("Animator");
    end;

    local v1710 = nil;

    for _, v in ipairs(v1709 and v1709:GetPlayingAnimationTracks() or {}) do
        local Animation = v.Animation;

        if Animation and (string.find(Animation.AnimationId, p1708.id, 1, true) and (not v1710 or v.TimePosition < v1710.TimePosition)) then
            v1710 = v;
        end;
    end;

    return v1710;
end;

local function follow(p1711, p1712) -- Line: 6564
    -- upvalues: close (copy), findTrack (copy), runTo (copy)
    if not (p1711.char:IsDescendantOf(workspace) and (p1711.root.Parent and p1711.torso.Parent)) then
        close(p1711, true);

        return;
    end;

    if p1711.bind.Parent then
        p1711.track = p1711.track or findTrack(p1711);

        if p1711.track and p1711.track.IsPlaying then
            p1711.frame = math.max(p1711.frame, p1711.track.TimePosition * 60);
        elseif os.clock() - p1711.started > 0.4 then
            p1711.frame = p1711.frame + p1712 * 60;
        end;

        runTo(p1711, p1711.frame);

        if p1711.alive and p1711.frame >= p1711.move.last then
            close(p1711, false);
        end;

        return;
    end;

    local v1713 = not p1711.bind:GetAttribute("Done") and p1711.frame < p1711.move.last - 20;
    close(p1711, v1713);
end;

local function play(p1714, p1715) -- Line: 6584
    -- upvalues: u6 (copy), u2 (copy), runTo (copy)
    p1714.name = p1715.Move;
    p1714.move = u6[p1715.Move];
    p1714.data = p1715;
    p1714.id = tostring(u2[p1715.Move]);
    p1714.track = nil;
    p1714.frame = 0;
    p1714.index = 1;
    p1714.started = os.clock();

    if p1714.move.enter then
        p1714.move.enter(p1714);
    end;

    runTo(p1714, 0);
end;

local function begin(p1716) -- Line: 6599
    -- upvalues: u6 (copy), u5 (copy), play (copy), close (copy), RunService (copy), follow (copy)
    local Char = p1716.Char;
    local Bind = p1716.Bind;
    local v1717;

    if Char then
        v1717 = Char:FindFirstChild("HumanoidRootPart");
    else
        v1717 = Char;
    end;

    local v1718;

    if Char then
        v1718 = Char:FindFirstChild("Torso");
    else
        v1718 = Char;
    end;

    if not (v1717 and (v1718 and (Bind and u6[p1716.Move]))) then
        return;
    end;

    local v1719 = u5[Char];

    if v1719 and v1719.bind == Bind then
        play(v1719, p1716);

        return;
    end;

    if v1719 then
        close(v1719, true);
    end;

    local u1720 = {
        alive = true,
        char = Char,
        root = v1717,
        torso = v1718,
        bind = Bind,
        sounds = {},
        clean = {}
    };
    u5[Char] = u1720;
    u1720.con = RunService.PreRender:Connect(function(p1721) -- Line: 6615
        -- upvalues: follow (ref), u1720 (copy)
        follow(u1720, p1721);
    end);
    play(u1720, p1716);
end;

local u1722 = {
    audio = {
        skyAt = 1.2,
        skyTime = 1.2,
        skyHeight = 125,
        skyLimit = 10,
        cut = 0.3,
        late = 0.15,
        startUntil = 1,
        loopIn = 0.5,
        loopOut = 0.25,
        grabUntil = 8,
        grabOpen = 4,
        grabOpenUntil = 1.05
    }
};

function u1722.sound(p1723, p1724, u1725, p1726) -- Line: 6623
    -- upvalues: Kit (copy), u1722 (copy)
    local v1727 = Kit.GlitchCube.Sounds[p1723];
    local v1728 = {
        Name = "Glitch" .. p1723,
        SoundId = v1727.SoundId,
        Volume = p1726 or v1727.Volume,
        PlaybackSpeed = v1727.PlaybackSpeed,
        Looped = v1727.Looped,
        RollOffMode = v1727.RollOffMode,
        RollOffMinDistance = v1727.RollOffMinDistance,
        RollOffMaxDistance = v1727.RollOffMaxDistance
    };

    if typeof(p1724) == "Instance" then
        v1728.Parent = p1724;
    else
        v1728.CFrame = p1724;
    end;

    local shared_sfx_ret, v1729 = shared.sfx(v1728);

    if u1725 then
        local function seek() -- Line: 6642
            -- upvalues: u1725 (copy), u1722 (ref), shared_sfx_ret (copy)
            local v1730 = workspace:GetServerTimeNow() - u1725;

            if u1722.audio.late < v1730 then
                shared_sfx_ret.TimePosition = v1730;
            end;
        end;

        if shared_sfx_ret.IsLoaded then
            local v1731 = workspace:GetServerTimeNow() - u1725;

            if u1722.audio.late < v1731 then
                shared_sfx_ret.TimePosition = v1731;
            end;
        else
            shared_sfx_ret.Loaded:Once(seek);
        end;
    end;

    shared_sfx_ret:Play();

    return shared_sfx_ret, v1729;
end;

function u1722.event(u1732, u1733, u1734) -- Line: 6658
    -- upvalues: u1722 (copy), Kit (copy), SoundService (copy), cf (copy), RunService (copy)
    local audio2 = u1722.audio;
    local Volume = Kit.GlitchCube.Sounds.EventStart.Volume;
    local u1735 = u1722.sound("EventStart", SoundService, u1733);
    local u1736, u1737 = u1722.sound("EventStart", cf(u1732.Position + Vector3.new(0, 1, 0) * audio2.skyHeight), u1733, 0);
    local u1738 = 1;
    local u1739 = nil;
    u1739 = RunService.PreRender:Connect(function(p1740) -- Line: 6665
        -- upvalues: u1738 (ref), u1734 (copy), u1732 (copy), audio2 (copy), u1733 (copy), u1735 (copy), Volume (copy), u1736 (copy), u1739 (ref), u1737 (copy)
        local ServerTimeNow = workspace:GetServerTimeNow();

        if u1738 < 1 or ServerTimeNow < u1734 and not u1732:IsDescendantOf(workspace) then
            u1738 = math.max(u1738 - p1740 / audio2.cut, 0);
        end;

        local math_clamp_ret = math.clamp((ServerTimeNow - u1733 - audio2.skyAt) / audio2.skyTime, 0, 1);
        u1735.Volume = Volume * (1 - math_clamp_ret) * u1738;
        u1736.Volume = Volume * math_clamp_ret * u1738;

        if u1738 <= 0 or (not u1736.Parent or ServerTimeNow - u1733 > audio2.skyLimit) then
            u1739:Disconnect();
            u1735:Destroy();
            u1736:Destroy();
            u1737:Destroy();
        end;
    end);
end;

function u1722.hud(u1741, p1742) -- Line: 6682
    -- upvalues: LocalPlayer (copy)
    local v1743 = p1742 - workspace:GetServerTimeNow();

    if v1743 <= 0 then
        return;
    end;

    local Accessory = Instance.new("Accessory");
    Accessory.Name = "HideUlt";
    Accessory:SetAttribute("Force", true);
    Accessory.Parent = u1741;

    if shared.BackpackVisibility then
        shared.BackpackVisibility(false);
    end;

    local u1744 = nil;
    local u1745 = false;

    local function show() -- Line: 6696
        -- upvalues: u1745 (ref), u1744 (ref), Accessory (copy), u1741 (copy), LocalPlayer (ref)
        if u1745 then
            return;
        end;

        u1745 = true;

        if u1744 then
            u1744:Disconnect();
        end;

        Accessory:Destroy();

        if u1741 == LocalPlayer.Character and shared.BackpackVisibility then
            shared.BackpackVisibility(true);
        end;
    end;

    local v1746 = u1741:FindFirstChildOfClass("Humanoid");

    if v1746 then
        u1744 = v1746.Died:Connect(show);
    end;

    task.delay(v1743, show);
end;

function u1722.grab(p1747, p1748, p1749) -- Line: 6716
    -- upvalues: u1722 (copy), Kit (copy), tween (copy), destroyIn (copy)
    local audio2 = u1722.audio;

    if workspace:GetServerTimeNow() - p1749 > audio2.grabUntil then
        return;
    end;

    local Volume = Kit.GlitchCube.Sounds.CubeGrab.Volume;
    local u1750 = u1722.sound("CubeGrab", p1748, p1749, Volume * audio2.grabOpen);
    local u1751 = p1747:FindFirstChildOfClass("Humanoid");
    local task_delay = task.delay;
    local v1752 = p1749 + audio2.grabOpenUntil - workspace:GetServerTimeNow();
    task_delay(math.max(v1752, 0), function() -- Line: 6724
        -- upvalues: u1750 (copy), u1751 (copy), Volume (copy)
        if u1750.Parent and (u1751 and u1751.Health > 0) then
            u1750.Volume = Volume;
        end;
    end);

    if u1751 then
        local u1753 = u1751.Died:Connect(function() -- Line: 6730
            -- upvalues: tween (ref), u1750 (copy), audio2 (copy), destroyIn (ref)
            tween(u1750, audio2.cut, "Sine", {
                Volume = 0
            });
            destroyIn(u1750, audio2.cut + 0.05);
        end);
        u1750.Destroying:Once(function() -- Line: 6734
            -- upvalues: u1753 (copy)
            u1753:Disconnect();
        end);
    end;
end;

local Vector2_new_ret = Vector2.new(1920, 1080);
local u1754 = { 4, 10 };
local u1755 = { 55, 65 };
local u1756 = { 115, 135 };
local u1757 = { 150, 165 };
local u1758 = { 0.9, 1.3 };
local u1759 = { 0.4, 0.9 };
local u1760 = { 0.3, 0.45 };
local u1761 = { 0.05, 0.45 };
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 95, 95);
local u1762 = { 2, 9 };
local u1763 = { 50, 230 };
local u1764 = { 30, 230 };
local u1765 = { 0.02, 0.07 };
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 20, 20);
local u1766 = { "Density", "Offset", "Color", "Decay", "Glare", "Haze" };
local GlitchCube = Kit.GlitchCube;
local FX = GlitchCube.FX;
local u1767 = {};
local u1768 = nil;
local os_clock_ret = os.clock();
LocalPlayer.CharacterAdded:Connect(function() -- Line: 6815
    -- upvalues: os_clock_ret (ref)
    os_clock_ret = os.clock();
end);

local function blendable(p1769) -- Line: 6819
    local v1770 = typeof(p1769);

    return (v1770 == "number" or v1770 == "Color3") and true or v1770 == "Vector3";
end;

local function read(u1771, u1772) -- Line: 6824
    local success, result = pcall(function() -- Line: 6825
        -- upvalues: u1771 (copy), u1772 (copy)
        return u1771[u1772];
    end);

    if success then
        return result;
    end;

    return nil;
end;

local function write(u1773, u1774, u1775) -- Line: 6834
    pcall(function() -- Line: 6835
        -- upvalues: u1773 (copy), u1774 (copy), u1775 (copy)
        u1773[u1774] = u1775;
    end);
end;

local function base(u1776, u1777) -- Line: 6840
    -- upvalues: Lighting (copy)
    local shared_oglightning = shared.oglightning;

    if type(shared_oglightning) == "table" then
        if u1776 == Lighting then
            if shared_oglightning.props and shared_oglightning.props[u1777] ~= nil then
                return shared_oglightning.props[u1777];
            end;
        else
            local v1778 = shared_oglightning.children and shared_oglightning.children[u1776];

            if v1778 and (v1778.props and (v1778.props.tween and v1778.props.tween[u1777] ~= nil)) then
                return v1778.props.tween[u1777];
            end;
        end;
    end;

    local success, result = pcall(function() -- Line: 6825
        -- upvalues: u1776 (copy), u1777 (copy)
        return u1776[u1777];
    end);

    if success then
        return result;
    end;

    return nil;
end;

local function u1781(p1779, p1780) -- Line: 6857
    if typeof(p1779) ~= typeof(p1780) then
        return false;
    end;

    if type(p1779) == "number" then
        return math.abs(p1779 - p1780) < 0.01;
    end;

    if typeof(p1779) == "Color3" then
        return math.abs(p1779.R - p1780.R) + math.abs(p1779.G - p1780.G) + math.abs(p1779.B - p1780.B) < 0.02;
    end;

    return p1779 == p1780;
end;

local function blend(p1782, p1783) -- Line: 6868
    -- upvalues: TweenService (copy)
    local v1784 = {};

    for _, v in ipairs(p1782) do
        v1784[v[1]] = v1784[v[1]] or {};
        v1784[v[1]][v[2]] = v[3];

        if p1783 <= 0 then
            local u1785 = v[1];
            local u1786 = v[2];
            local u1787 = v[3];
            pcall(function() -- Line: 6835
                -- upvalues: u1785 (copy), u1786 (copy), u1787 (copy)
                u1785[u1786] = u1787;
            end);
        end;
    end;

    for i, v in pairs(v1784) do
        TweenService:Create(i, TweenInfo.new(math.max(p1783, 0.05), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), v):Play();
    end;
end;

local function drifted(p1788) -- Line: 6882
    -- upvalues: Lighting (copy)
    local v1789 = 0;

    for _, v in ipairs(p1788.tracks) do
        if v[1] == Lighting then
            local u1790 = Lighting;
            local u1791 = v[2];
            local success, result = pcall(function() -- Line: 6825
                -- upvalues: u1790 (copy), u1791 (copy)
                return u1790[u1791];
            end);

            if not success then
                result = nil;
            end;

            if type(result) == "number" then
                v1789 = v1789 + math.abs(result - v[3]);
            elseif typeof(result) == "Color3" then
                v1789 = v1789 + (math.abs(result.R - v[3].R) + math.abs(result.G - v[3].G) + math.abs(result.B - v[3].B));
            end;
        end;
    end;

    local v1792;

    if p1788.far + 0.01 < v1789 then
        v1792 = true;
    elseif os.clock() > p1788.at + 0.1 then
        v1792 = v1789 > 0.05;
    else
        v1792 = false;
    end;

    p1788.far = v1789;

    return v1792;
end;

local function restored(p1793) -- Line: 6899
    -- upvalues: Lighting (copy), base (copy), u1781 (copy)
    local v1794 = false;

    for _, v in ipairs(p1793.tracks) do
        local v1795;

        if v[1] == Lighting then
            v1795 = base(Lighting, v[2]);
        else
            v1795 = false;
        end;

        if v1795 and not u1781(v1795, v[3]) then
            local u1796 = Lighting;
            local u1797 = v[2];
            local success, result = pcall(function() -- Line: 6825
                -- upvalues: u1796 (copy), u1797 (copy)
                return u1796[u1797];
            end);

            if not success then
                result = nil;
            end;

            if not u1781(result, v1795) then
                return false;
            end;

            v1794 = true;
        end;
    end;

    return v1794;
end;

local function lightIn(p1798, p1799) -- Line: 6913
    -- upvalues: GlitchCube (copy), LocalPlayer (copy), base (copy), Lighting (copy), u1766 (copy), u1768 (ref), blend (copy)
    local Cutscene = GlitchCube:FindFirstChild("Cutscene");

    if not Cutscene then
        return nil;
    end;

    local v1800 = LocalPlayer:GetAttribute("S_DayNight") and not workspace:GetAttribute("FixedLighting");
    local u1801 = {};
    local u1802 = {};

    local function track(u1803, u1804, u1805) -- Line: 6920
        -- upvalues: u1802 (copy), base (ref), u1801 (copy)
        local success, result = pcall(function() -- Line: 6825
            -- upvalues: u1803 (copy), u1804 (copy)
            return u1803[u1804];
        end);

        if not success then
            result = nil;
        end;

        if result == nil or u1805 == nil then
            return;
        end;

        local v1806 = { u1803, u1804, (base(u1803, u1804)) };
        table.insert(u1802, v1806);
        local v1807 = typeof(result);

        if (v1807 == "number" or v1807 == "Color3") and true or v1807 == "Vector3" then
            local v1808 = typeof(u1805);

            if (v1808 == "number" or v1808 == "Color3") and true or v1808 == "Vector3" then
                table.insert(u1801, { u1803, u1804, u1805 });

                return;
            end;
        end;

        pcall(function() -- Line: 6835
            -- upvalues: u1803 (copy), u1804 (copy), u1805 (copy)
            u1803[u1804] = u1805;
        end);
    end;

    for i, v in pairs(Cutscene:GetAttributes()) do
        if i ~= "TimeOfDay" and (not v1800 or i ~= "ClockTime") then
            track(Lighting, i, v);
        end;
    end;

    local v1809 = Lighting:FindFirstChildOfClass("Atmosphere");
    local u1810 = Cutscene:FindFirstChildOfClass("Atmosphere");

    if v1809 and u1810 then
        for _, v in ipairs(u1766) do
            local success, result = pcall(function() -- Line: 6825
                -- upvalues: u1810 (copy), v (copy)
                return u1810[v];
            end);

            if not success then
                result = nil;
            end;

            track(v1809, v, result);
        end;
    end;

    u1768 = p1798;
    blend(u1801, p1799);

    return {
        far = (1 / 0),
        saved = u1802,
        tracks = u1801,
        at = os.clock() + p1799
    };
end;

local function lightOut(p1811, p1812, p1813) -- Line: 6949
    -- upvalues: u1768 (ref), blend (copy)
    if u1768 ~= p1811 or not p1812 then
        return;
    end;

    local v1814 = {};

    for _, v in ipairs(p1812.saved) do
        local u1815 = v[1];
        local u1816 = v[2];
        local success, result = pcall(function() -- Line: 6825
            -- upvalues: u1815 (copy), u1816 (copy)
            return u1815[u1816];
        end);

        if not success then
            result = nil;
        end;

        if result ~= nil and (v[3] ~= nil and v[1].Parent) then
            local v1817 = typeof(result);
            local u1818, u1819, u1820;

            if (v1817 == "number" or v1817 == "Color3") and true or v1817 == "Vector3" then
                local v1821 = typeof(v[3]);

                if (v1821 == "number" or v1821 == "Color3") and true or v1821 == "Vector3" then
                    table.insert(v1814, { v[1], v[2], v[3] });
                else
                    u1818 = v[1];
                    u1819 = v[2];
                    u1820 = v[3];
                    pcall(function() -- Line: 6835
                        -- upvalues: u1818 (copy), u1819 (copy), u1820 (copy)
                        u1818[u1819] = u1820;
                    end);
                end;
            else
                u1818 = v[1];
                u1819 = v[2];
                u1820 = v[3];
                pcall(function() -- Line: 6835
                    -- upvalues: u1818 (copy), u1819 (copy), u1820 (copy)
                    u1818[u1819] = u1820;
                end);
            end;
        end;
    end;

    u1768 = nil;
    blend(v1814, p1813);
end;

local function _(p1822) -- Line: 6968
    return p1822 < 0 and 1 - p1822 or 1 / (1 + p1822);
end;

local function fitBorder(u1823) -- Line: 6972
    -- upvalues: Vector2_new_ret (copy)
    local Overlay = u1823:FindFirstChild("Overlay");

    if Overlay then
        Overlay = Overlay:FindFirstChildWhichIsA("ParticleEmitter2D");
    end;

    if not Overlay then
        return;
    end;

    local Value = Overlay.Size.Keypoints[1].Value;
    local Value2 = Overlay.Squash.Keypoints[1].Value;
    local v1824 = Value2 < 0 and 1 - Value2 or 1 / (1 + Value2);
    local u1825 = 2 * Value * v1824 / Vector2_new_ret.X;
    local u1826 = 2 * Value / v1824 / Vector2_new_ret.Y;

    local function fit() -- Line: 6982
        -- upvalues: u1823 (copy), u1825 (copy), u1826 (copy), Overlay (copy)
        local AbsoluteSize = u1823.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        local v1827 = AbsoluteSize.X * u1825;
        local v1828 = AbsoluteSize.Y * u1826;
        local math_sqrt_ret = math.sqrt(v1827 / v1828);
        Overlay.Size = NumberSequence.new(math.sqrt(v1827 * v1828) / 2);
        Overlay.Squash = NumberSequence.new(math_sqrt_ret >= 1 and 1 - math_sqrt_ret or 1 / math_sqrt_ret - 1);
    end;

    fit();
    u1823:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit);
end;

local function fitWaves(u1829) -- Line: 6996
    -- upvalues: Vector2_new_ret (copy)
    local u1830 = {};

    for _, descendant in ipairs(u1829:GetDescendants()) do
        if descendant.ClassName == "ParticleEmitter2D" then
            local v1831 = descendant:GetAttribute("EmitCount") or 0;
            local Size = descendant.Size;
            local Speed = descendant.Speed;
            local Acceleration = descendant.Acceleration;
            descendant.Rate = descendant.Rate / 4;
            local v1832 = descendant;

            for i = 0, 3 do
                local v1833 = i == 0 and v1832 and v1832 or v1832:Clone();
                local math_ceil_ret = math.ceil((v1831 - i) / 4);
                v1833:SetAttribute("EmitCount", math_ceil_ret > 0 and math_ceil_ret and math_ceil_ret or nil);
                v1833.Parent = v1832.Parent;
                u1830[v1833] = {
                    size = Size,
                    speed = Speed,
                    push = Acceleration,
                    turn = i % 2 * 180 + i // 2 * 90,
                    across = i >= 2
                };
                local _ = i;
            end;
        end;
    end;

    local function v1843() -- Line: 7012
        -- upvalues: u1829 (copy), Vector2_new_ret (ref), u1830 (copy)
        local AbsoluteSize = u1829.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        local v1834 = AbsoluteSize.Y / Vector2_new_ret.Y;
        local v1835 = AbsoluteSize.X / Vector2_new_ret.X / v1834;
        local math_sqrt_ret = math.sqrt(v1835);
        local v1836 = v1834 * math_sqrt_ret * 1.3;
        local v1837 = 1 - (math.max(v1835, 1 / v1835) - 1) / 0.25;
        local v1838 = math.clamp(v1837, 0, 1) * 45;

        for i, v in pairs(u1830) do
            local v1839 = i;
            local v1840 = v;
            local v1841 = {};

            for i2, v2 in ipairs(v.size.Keypoints) do
                v1841[i2] = NumberSequenceKeypoint.new(v2.Time, v2.Value * v1836, v2.Envelope * v1836);
            end;

            local v1842;

            if v1840.across then
                v1842 = 1 / math_sqrt_ret or math_sqrt_ret;
            else
                v1842 = math_sqrt_ret;
            end;

            v1839.Size = NumberSequence.new(v1841);
            v1839.Squash = NumberSequence.new(v1842 >= 1 and 1 - v1842 or 1 / v1842 - 1);
            v1839.Rotation = NumberRange.new(v1840.turn - v1838, v1840.turn + v1838);
            v1839.Speed = NumberRange.new(v1840.speed.Min * v1834, v1840.speed.Max * v1834);
            v1839.Acceleration = v1840.push * v1834;
        end;
    end;

    v1843();
    u1829:GetPropertyChangedSignal("AbsoluteSize"):Connect(v1843);
end;

local function showOverlay(p1844, p1845) -- Line: 7039
    -- upvalues: GlitchCube (copy), LocalPlayer (copy), TweenService (copy), fitBorder (copy), fitWaves (copy)
    local v1846 = p1845 or "Overlay";
    local v1847 = GlitchCube:FindFirstChild(v1846);
    local v1848 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not (v1847 and v1848) then
        return nil;
    end;

    local v1849 = v1848:FindFirstChild("GlitchCutscene" .. v1846);

    if v1849 then
        v1849:Destroy();
    end;

    local v1850 = v1847:Clone();
    v1850.Name = "GlitchCutscene" .. v1846;
    v1850.ScreenInsets = Enum.ScreenInsets.None;
    v1850.Enabled = true;
    v1850.ResetOnSpawn = false;

    for _, descendant in ipairs(v1850:GetDescendants()) do
        if descendant:IsA("GuiObject") and descendant.BackgroundTransparency < 1 then
            local BackgroundTransparency = descendant.BackgroundTransparency;
            descendant:SetAttribute("Goal", BackgroundTransparency);
            descendant.BackgroundTransparency = 1;
            TweenService:Create(descendant, TweenInfo.new(p1844, Enum.EasingStyle.Sine), {
                BackgroundTransparency = BackgroundTransparency
            }):Play();
        end;
    end;

    v1850.Parent = v1848;

    if v1846 == "Overlay" then
        fitBorder(v1850);
    else
        fitWaves(v1850);
    end;

    for _, descendant in ipairs(v1850:GetDescendants()) do
        if descendant.ClassName == "ParticleEmitter2D" then
            local Attribute = descendant:GetAttribute("EmitCount");
            descendant.Enabled = true;
            local TimeScale = descendant.TimeScale;
            descendant.TimeScale = 1;
            TweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                TimeScale = TimeScale
            }):Play();

            if Attribute then
                local v1851 = descendant:GetAttribute("EmitDelay") or 0;
                local v1852 = descendant:GetAttribute("EmitDuration") or 0;
                local u1853 = descendant;

                for i = 1, Attribute do
                    task.delay(v1851 + (Attribute > 1 and (v1852 * (i - 1) / (Attribute - 1) or 0) or 0), function() -- Line: 7080
                        -- upvalues: u1853 (copy)
                        if u1853.Parent then
                            u1853:Emit(1);
                        end;
                    end);
                    local _ = i;
                end;
            end;
        end;
    end;

    return v1850;
end;

local function hideOverlay(p1854, p1855) -- Line: 7092
    -- upvalues: TweenService (copy)
    p1854.Name = p1854.Name .. "Leaving";

    for _, descendant in ipairs(p1854:GetDescendants()) do
        if descendant.ClassName == "ParticleEmitter2D" then
            descendant.Enabled = false;
        elseif descendant:IsA("GuiObject") and descendant:GetAttribute("Goal") then
            TweenService:Create(descendant, TweenInfo.new(p1855, Enum.EasingStyle.Sine), {
                BackgroundTransparency = 1
            }):Play();
        end;
    end;

    task.delay(p1855 + 1, p1854.Destroy, p1854);
end;

u1722.show = showOverlay;
u1722.hide = hideOverlay;

local function skyBlock(p1856, p1857) -- Line: 7107
    -- upvalues: FX (copy)
    local v1858 = FX.Cube:Clone();
    v1858.Anchored = true;
    v1858.CanCollide = false;
    v1858.CanQuery = false;
    v1858.CanTouch = false;
    v1858.CastShadow = false;
    v1858.Size = Vector3.new(1, 1, 1) * p1857;
    v1858.Parent = p1856;

    return v1858;
end;

local function skyGroup(p1859, p1860, p1861) -- Line: 7119
    -- upvalues: FX (copy)
    local Model = Instance.new("Model");
    Model.Name = p1859;

    if p1861 then
        FX.Highlight:Clone().Parent = Model;
    end;

    Model.Parent = p1860;

    return Model;
end;

local function skyShake(p1862) -- Line: 7129
    -- upvalues: shake (copy)
    shake({
        char = false
    }, 4.5, p1862, 500);
end;

local function grown(p1863, p1864) -- Line: 7133
    local v1865 = {};

    for i, v in ipairs(p1863.Keypoints) do
        v1865[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p1864, v.Envelope * p1864);
    end;

    return NumberSequence.new(v1865);
end;

local function skyHole(p1866, p1867) -- Line: 7141
    -- upvalues: FX (copy), grown (copy), RunService (copy), TweenService (copy)
    local Blackhole = FX.Blackhole;
    local u1868 = {};
    local u1869 = {};
    local u1870 = {};
    local BlackHole = Blackhole:FindFirstChild("BlackHole");
    local u1871;

    if BlackHole then
        local v1872 = BlackHole:Clone();
        v1872.Parent = p1867;
        table.insert(u1868, v1872);
        local Pivot = v1872:GetPivot();
        u1871 = CFrame.new(p1866) * Pivot.Rotation;

        for _, descendant in ipairs(v1872:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true;
                descendant.CanCollide = false;
                descendant.CanQuery = false;
                descendant.CanTouch = false;
                descendant.Transparency = 0;
                local v1873 = {
                    part = descendant,
                    size = descendant.Size,
                    offset = Pivot:ToObjectSpace(descendant.CFrame)
                };
                table.insert(u1869, v1873);
            end;
        end;
    else
        u1871 = nil;
    end;

    for _, v in ipairs({ "BlackholeAura", "Init" }) do
        local v1874 = Blackhole:FindFirstChild(v);

        if v1874 then
            local v1875 = v1874:Clone();
            v1875.Anchored = true;
            v1875.CanCollide = false;
            v1875.CanQuery = false;
            v1875.CanTouch = false;
            v1875.CFrame = CFrame.new(p1866) * v1874.CFrame.Rotation;
            v1875.Parent = p1867;
            table.insert(u1868, v1875);
        end;
    end;

    for _, v in ipairs(u1868) do
        local v1876 = v;

        for _, descendant in ipairs(v:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Size = grown(descendant.Size, 25.2);
                u1870[descendant] = descendant.Size;

                if v1876.Name == "Init" then
                    descendant:Emit(descendant:GetAttribute("EmitCount") or 10);
                else
                    descendant.Enabled = true;
                end;
            end;
        end;
    end;

    local os_clock_ret2 = os.clock();
    local u1877 = nil;
    u1877 = RunService.Heartbeat:Connect(function() -- Line: 7187
        -- upvalues: os_clock_ret2 (copy), TweenService (ref), u1871 (ref), u1869 (copy), u1870 (copy), grown (ref), u1877 (ref), u1868 (copy)
        local v1878 = os.clock() - os_clock_ret2;
        local v1879, v1880;

        if v1878 < 0.22 then
            v1879 = TweenService:GetValue(v1878 / 0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out);

            if v1879 > 1 then
                v1879 = 1 + (v1879 - 1) * 3;
            end;

            v1880 = math.min(v1878 / 0.22, 1);
        else
            local math_min_ret = math.min((v1878 - 0.22) / 0.2, 1);
            local Value = TweenService:GetValue(math_min_ret, Enum.EasingStyle.Back, Enum.EasingDirection.In);

            if Value < 0 then
                Value = Value * 3;
            end;

            v1879 = 1 - Value;
            v1880 = 1 - math_min_ret;
        end;

        local math_max_ret = math.max(v1879, 0.02);

        if u1871 then
            local v1881 = u1871 * CFrame.Angles(0, v1878 * -10, 0);

            for _, v in ipairs(u1869) do
                if v.part.Parent then
                    v.part.Size = v.size * math_max_ret * 25.2;
                    v.part.CFrame = v1881 * CFrame.new(v.offset.Position * math_max_ret * 25.2) * v.offset.Rotation;
                end;
            end;
        end;

        local math_max_ret2 = math.max(v1880, 0.01);

        for i, v in pairs(u1870) do
            if i.Parent then
                i.Size = grown(v, math_max_ret2);
            end;
        end;

        if v1878 >= 0.42000000000000004 then
            u1877:Disconnect();

            for i in pairs(u1870) do
                i.Enabled = false;
            end;

            for _, v in ipairs(u1869) do
                v.part.Transparency = 1;
            end;

            for _, v in ipairs(u1868) do
                task.delay(3, v.Destroy, v);
            end;
        end;
    end);
end;

local function skyAmbient(p1882, u1883, u1884, p1885) -- Line: 7235
    -- upvalues: FX (copy), Random_new_ret (copy), u1762 (copy), u1763 (copy), u1764 (copy), u1765 (copy), RunService (copy), TweenService (copy)
    local Model = Instance.new("Model");
    Model.Name = "GlitchSkyAmbient";
    FX.Highlight:Clone().Parent = Model;
    Model.Parent = p1882;
    local u1886 = {};

    for i = 1, 40 do
        local v1887 = Random_new_ret:NextInteger(0, 1) * 2 - 1;
        local v1888 = {};
        local v1889 = FX.Cube:Clone();
        v1889.Anchored = true;
        v1889.CanCollide = false;
        v1889.CanQuery = false;
        v1889.CanTouch = false;
        v1889.CastShadow = false;
        v1889.Size = Vector3.new(0.01, 0.01, 0.01);
        v1889.Parent = Model;
        v1888.part = v1889;
        v1888.size = Random_new_ret:NextNumber(u1762[1], u1762[2]);
        v1888.radius = Random_new_ret:NextNumber(u1763[1], u1763[2]);
        v1888.height = Random_new_ret:NextNumber(u1764[1], u1764[2]);
        v1888.angle = Random_new_ret:NextNumber(0, 6.283185307179586);
        v1888.drift = Random_new_ret:NextNumber(u1765[1], u1765[2]) * v1887;
        v1888.at = Random_new_ret:NextNumber(0, 1.2);
        v1888.seed = Random_new_ret:NextNumber(0, 1000);
        v1888.tumble = Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(0.2, 0.7);
        table.insert(u1886, v1888);
        local _ = i;
    end;

    local u1890 = p1885;
    local u1891 = nil;
    local u1892 = nil;
    local u1893 = nil;
    u1893 = RunService.Heartbeat:Connect(function(p1894) -- Line: 7254
        -- upvalues: Model (copy), u1893 (ref), u1890 (ref), u1891 (ref), u1883 (copy), u1892 (ref), u1886 (copy), TweenService (ref), u1884 (copy)
        if not Model.Parent then
            u1893:Disconnect();

            return;
        end;

        u1890 = u1890 + p1894;

        if not u1891 and u1883:GetAttribute("HolePos") then
            u1891 = u1890;
            u1892 = u1883:GetAttribute("HolePos");

            for _, v in ipairs(u1886) do
                v.from = v.part.Position;
            end;
        end;

        if u1891 and u1890 - u1891 >= 0.4 then
            u1893:Disconnect();
            Model:Destroy();

            return;
        end;

        local v1895 = u1891 and math.min((u1890 - u1891) / 0.4, 1) or 0;

        for _, v in ipairs(u1886) do
            local v1896 = TweenService:GetValue(math.clamp((u1890 - v.at) / 0.5, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out) * (1 - TweenService:GetValue(v1895, Enum.EasingStyle.Quad, Enum.EasingDirection.In)) * (1 + 0.12 * math.noise(u1890 * 0.8, v.seed));
            local v1897 = v.angle + v.drift * u1890;
            local v1898 = v.height + math.sin(u1890 * 0.9 + v.seed) * 4;
            local v1899 = math.cos(v1897) * v.radius;
            local v1900 = math.sin(v1897) * v.radius;
            local v1901 = u1884 + Vector3.new(v1899, v1898, v1900);
            local math_noise_ret = math.noise(u1890 * 0.3, v.seed, 1);
            local math_noise_ret2 = math.noise(u1890 * 0.3, v.seed, 2);
            local v1902 = v1901 + Vector3.new(math_noise_ret, math_noise_ret2, math.noise(u1890 * 0.3, v.seed, 3)) * 3;

            if u1892 and v.from then
                local Value = TweenService:GetValue(v1895, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                v1902 = u1892 + CFrame.Angles(0, Value * 2.5 * (v.drift > 0 and 1 or -1), 0) * (v.from - u1892) * (1 - Value);
            end;

            local v1903 = v.tumble * u1890 + v.tumble * v1895 * 12;
            v.part.CFrame = CFrame.new(v1902) * CFrame.Angles(v1903.X, v1903.Y, v1903.Z);
            v.part.Size = Vector3.new(1, 1, 1) * math.max(v.size * v1896, 0.01);
        end;
    end);
end;

local function face(p1904, p1905) -- Line: 7292
    local v1906 = p1904.CFrame:VectorToObjectSpace(p1905 - p1904.Position);
    local v1907 = p1904.Size / 2;
    local X = v1907.X;
    local math_abs_ret = math.abs(v1906.X);
    local v1908 = X / math.max(math_abs_ret, 0.0001);
    local Y = v1907.Y;
    local math_abs_ret2 = math.abs(v1906.Y);
    local v1909 = Y / math.max(math_abs_ret2, 0.0001);
    local Z = v1907.Z;
    local math_abs_ret3 = math.abs(v1906.Z);
    local v1910 = Z / math.max(math_abs_ret3, 0.0001);
    local math_min_ret = math.min(v1908, v1909, v1910);

    return p1904.CFrame:PointToWorldSpace(v1906 * math.min(math_min_ret, 1));
end;

local function skyRun(p1911, u1912, u1913) -- Line: 7299
    -- upvalues: FX (copy), Random_new_ret (copy), Color3_fromRGB_ret7 (copy), u1760 (copy), face (copy), u1755 (copy), u1754 (copy), u1756 (copy), u1757 (copy), u1761 (copy), u1758 (copy), skyAmbient (copy), skyShake (copy), RunService (copy), skyHole (copy), shake (copy), TweenService (copy), u1759 (copy), Color3_fromRGB_ret8 (copy)
    local Model = Instance.new("Model");
    Model.Name = "GlitchSkyCubes";
    FX.Highlight:Clone().Parent = Model;
    Model.Parent = u1912;
    local Model2 = Instance.new("Model");
    Model2.Name = "GlitchSkyAfterimages";
    Model2.Parent = Model;
    local Color = FX.Cube.Color;
    local Position = p1911.Position;
    local CFrame_new_ret3 = CFrame.new(Position);
    local u1914 = {};
    local u1915 = nil;

    local function strike(p1916, p1917) -- Line: 7307
        -- upvalues: Random_new_ret (ref), Color3_fromRGB_ret7 (ref), Model2 (copy), u1914 (copy), u1760 (ref)
        local v1918 = {};

        for _, v in ipairs(p1917) do
            if v ~= p1916 and v.part.Size.X > 0.5 then
                table.insert(v1918, { v, (v.part.Position - p1916.part.Position).Magnitude });
            end;
        end;

        if #v1918 == 0 then
            return;
        end;

        table.sort(v1918, function(p1919, p1920) -- Line: 7317
            return p1919[2] < p1920[2];
        end);
        local v1921 = v1918[Random_new_ret:NextInteger(1, (math.min(3, #v1918)))][1];
        local v1922 = {};

        for i = 1, 4 do
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Neon;
            Part.Color = Color3_fromRGB_ret7;
            Part.Size = Vector3.new(0.01, 0.01, 0.01);
            Part.Parent = Model2;
            v1922[i] = Part;
            local _ = i;
        end;

        local v1923 = {
            next = 0,
            a = p1916.part,
            b = v1921.part,
            segs = v1922,
            born = os.clock(),
            life = Random_new_ret:NextNumber(u1760[1], u1760[2]),
            jit = {}
        };
        table.insert(u1914, v1923);
    end;

    local function updateBolts() -- Line: 7334
        -- upvalues: u1914 (copy), u1915 (ref), face (ref), Random_new_ret (ref)
        local os_clock_ret2 = os.clock();

        for i = #u1914, 1, -1 do
            local v1924 = u1914[i];
            local v1925 = (os_clock_ret2 - v1924.born) / v1924.life;
            local v1926;

            if v1925 >= 1 or not (v1924.a.Parent and v1924.b.Parent) then
                v1926 = i;

                for _, v in ipairs(v1924.segs) do
                    v:Destroy();
                end;

                table.remove(u1914, v1926);
            else
                local v1927 = nil;
                local v1928, v1929;

                if u1915 then
                    local v1930 = v1924.a.Position - u1915;
                    local v1931 = v1924.b.Position - u1915;
                    local v1932 = v1930.Magnitude > 0.1 and v1930.Unit or Vector3.new(0, 1, 0);
                    local v1933 = v1931.Magnitude > 0.1 and v1931.Unit or Vector3.new(0, 1, 0);
                    v1928 = face(v1924.a, v1924.a.Position + v1932 * 1000);
                    v1929 = face(v1924.b, v1924.b.Position + v1933 * 1000);
                    local v1934 = (v1929 - v1928).Magnitude * 0.3 + 9;
                    v1927 = {
                        v1928,
                        v1928 + v1932 * v1934,
                        v1929 + v1933 * v1934,
                        v1929
                    };
                else
                    v1928 = face(v1924.a, v1924.b.Position);
                    v1929 = face(v1924.b, v1924.a.Position);
                end;

                local v1935 = #v1924.segs;

                if v1924.next <= os_clock_ret2 then
                    v1924.next = os_clock_ret2 + 0.03;
                    v1926 = i;

                    for i2 = 1, v1935 - 1 do
                        v1924.jit[i2] = Vector2.new(Random_new_ret:NextNumber(-1, 1), Random_new_ret:NextNumber(-1, 1));
                        local _ = i2;
                    end;
                else
                    v1926 = i;
                end;

                local v1936 = v1929 - v1928;
                local Magnitude = v1936.Magnitude;
                local v1937 = Magnitude > 0.001 and (v1936.Unit or Vector3.new(0, 0, 1)) or Vector3.new(0, 0, 1);
                local v1938 = math.abs(v1937.Y) < 0.99 and (v1937:Cross(Vector3.new(0, 1, 0)).Unit or Vector3.new(1, 0, 0)) or Vector3.new(1, 0, 0);
                local v1939 = v1937:Cross(v1938);
                local math_min_ret = math.min(v1925 / 0.25, 1);
                local v1940 = (1 - math.max(v1925 - 0.6, 0) / 0.4) * 9;
                local v1941 = v1928;

                for i2 = 1, v1935 do
                    local v1942 = i2 / v1935 * math_min_ret;
                    local v1943 = v1941 + v1936 * v1942;
                    local v1944;

                    if v1927 then
                        local v1945 = { (v1927[2] - v1927[1]).Magnitude };
                        local v1946 = 0 + v1945[1];
                        v1945[2] = (v1927[3] - v1927[2]).Magnitude;
                        local v1947 = v1946 + v1945[2];
                        v1945[3] = (v1927[4] - v1927[3]).Magnitude;
                        local v1948 = v1942 * (v1947 + v1945[3]);
                        v1944 = i2;

                        for i3 = 1, 3 do
                            if v1948 <= v1945[i3] or i3 == 3 then
                                v1943 = v1927[i3]:Lerp(v1927[i3 + 1], v1945[i3] > 0 and math.min(v1948 / v1945[i3], 1) or 1);
                                break;
                            end;

                            v1948 = v1948 - v1945[i3];
                            local _ = i3;
                        end;
                    else
                        v1944 = i2;
                    end;

                    local v1949 = v1924.jit[v1944];

                    if v1944 < v1935 and v1949 then
                        v1943 = v1943 + (v1938 * v1949.X + v1939 * v1949.Y) * Magnitude * 0.05;
                    end;

                    local v1950 = v1924.segs[v1944];
                    local Magnitude2 = (v1943 - v1928).Magnitude;

                    if Magnitude2 > 0.01 and v1940 > 0.01 then
                        v1950.Size = Vector3.new(v1940, v1940, Magnitude2);
                        v1950.CFrame = CFrame.lookAt((v1928 + v1943) / 2, v1943);
                    else
                        v1950.Size = Vector3.new(0.01, 0.01, 0.01);
                    end;

                    v1928 = v1943;
                end;
            end;
        end;
    end;

    local v1951 = {};

    for i = -1, 1, 2 do
        local Vector3_new_ret = Vector3.new(i, -1, -1);
        table.insert(v1951, Vector3_new_ret);
        local Vector3_new_ret2 = Vector3.new(i, -1, 1);
        table.insert(v1951, Vector3_new_ret2);
        local Vector3_new_ret3 = Vector3.new(i, 1, -1);
        table.insert(v1951, Vector3_new_ret3);
        local Vector3_new_ret4 = Vector3.new(i, 1, 1);
        table.insert(v1951, Vector3_new_ret4);
        local _ = i;
    end;

    for _, v in ipairs({ Vector3.new(1, 0, 0), Vector3.new(-1, -0, -0), Vector3.new(0, 1, 0), Vector3.new(-0, -1, -0), Vector3.new(0, 0, 1), Vector3.new(-0, -0, -1) }) do
        table.insert(v1951, v);
    end;

    local u1952 = {};

    for i = 1, 14 do
        local v1953 = (i - 1) / 14 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.25, 0.25);
        local v1954 = Random_new_ret:NextNumber(u1755[1], u1755[2]);
        local v1955 = FX.Cube:Clone();
        v1955.Anchored = true;
        v1955.CanCollide = false;
        v1955.CanQuery = false;
        v1955.CanTouch = false;
        v1955.CastShadow = false;
        v1955.Size = Vector3.new(0.01, 0.01, 0.01);
        v1955.Parent = Model;
        v1955.CFrame = CFrame_new_ret3;
        local v1956 = {
            snap = Vector3.new(0, 0, 0),
            snapUntil = 0,
            part = v1955,
            size = Random_new_ret:NextNumber(u1754[1], u1754[2])
        };
        local v1957 = math.cos(v1953) * v1954;
        local v1958 = Random_new_ret:NextNumber(u1756[1], u1756[2]);
        local v1959 = math.sin(v1953) * v1954;
        v1956.goal = Position + Vector3.new(v1957, v1958, v1959);
        local math_cos_ret = math.cos(v1953);
        local math_sin_ret = math.sin(v1953);
        v1956.dir = Vector3.new(math_cos_ret, 0, math_sin_ret);
        v1956.spread = Random_new_ret:NextNumber(u1757[1], u1757[2]);
        v1956.orbit = Random_new_ret:NextNumber(u1761[1], u1761[2]);
        v1956.slot = v1951[(i - 1) % #v1951 + 1];
        v1956.at = Random_new_ret:NextNumber(0, 0.3);
        v1956.fly = Random_new_ret:NextNumber(u1758[1], u1758[2]);
        v1956.seed = Random_new_ret:NextNumber(0, 1000);
        v1956.spin = Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(4, 9);
        v1956.ghosts = {};
        table.insert(u1952, v1956);
        local _ = i;
    end;

    local v1960 = workspace:GetServerTimeNow() - u1913 - 0.6;
    local math_max_ret = math.max(v1960, 0);
    local u1961 = nil;
    local u1962 = nil;
    local CFrame_identity = CFrame.identity;
    local u1963 = 1;
    local u1964 = 0;
    local u1965 = 0;
    local u1966 = false;
    skyAmbient(u1912, Model, Position, math_max_ret);

    if math_max_ret < 0.15 then
        task.delay(0.15 - math_max_ret, skyShake, Position);
    end;

    local u1967 = 0.3 + u1758[2] + 0.7;
    local u1968 = nil;
    u1968 = RunService.Heartbeat:Connect(function(p1969) -- Line: 7455
        -- upvalues: Model (copy), u1968 (ref), math_max_ret (ref), u1913 (copy), u1961 (ref), u1962 (ref), u1915 (ref), u1952 (copy), skyHole (ref), u1912 (copy), Position (copy), shake (ref), u1967 (copy), u1965 (ref), TweenService (ref), CFrame_new_ret3 (copy), u1964 (ref), Random_new_ret (ref), CFrame_identity (ref), u1963 (ref), u1966 (ref), u1759 (ref), strike (copy), Model2 (copy), FX (ref), Color3_fromRGB_ret8 (ref), Color (copy), updateBolts (copy)
        if not Model.Parent then
            u1968:Disconnect();

            return;
        end;

        math_max_ret = math_max_ret + p1969;
        local v1970 = workspace:GetServerTimeNow() >= u1913 + 4.816666666666666;

        if u1961 and not (u1962 or (not v1970 or math_max_ret - u1961 < 0.9)) then
            u1962 = math_max_ret;
            u1915 = nil;
            local v1971 = Vector3.new(0, 0, 0);

            for _, v in ipairs(u1952) do
                v1971 = v1971 + v.part.Position;
            end;

            skyHole(v1971 / #u1952, u1912);
            Model:SetAttribute("HolePos", v1971 / #u1952);
            shake({
                char = false
            }, 4.5, Position, 500);
        end;

        if not (u1961 or not v1970 and u1967 > math_max_ret) then
            u1961 = math_max_ret;
            local v1972 = 0;

            for _, v in ipairs(u1952) do
                v1972 = v1972 + v.part.Position.Y;
            end;

            u1965 = v1972 / #u1952 - Position.Y;
        end;

        local Value = TweenService:GetValue(u1961 and math.min((math_max_ret - u1961) / 0.9, 1) or 0, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut);
        local v1973 = CFrame_new_ret3 + Vector3.new(0, u1965, 0);
        local v1974 = u1961 and math_max_ret - u1961 or 0;
        local v1975 = v1974 + (1 - math.exp(-2 * v1974)) * 2.5;

        if u1964 <= math_max_ret then
            u1964 = math_max_ret + Random_new_ret:NextNumber(0.04, 0.1);
            local v1976 = math.noise(math_max_ret * 0.8, 77) > 0.15;
            local v1977;

            if v1976 and Random_new_ret:NextNumber() < 0.5 then
                local v1978 = Random_new_ret:NextNumber(-0.3, 0.3);
                local v1979 = Random_new_ret:NextNumber(-0.3, 0.3);
                local v1980 = Random_new_ret:NextNumber(-0.3, 0.3);
                v1977 = CFrame.Angles(v1978, v1979, v1980) or CFrame.identity;
            else
                v1977 = CFrame.identity;
            end;

            CFrame_identity = v1977;

            if v1976 and Random_new_ret:NextNumber() < 0.45 then
                u1963 = Random_new_ret:NextNumber() < 0.75 and Random_new_ret:NextNumber(0.25, 0.6) or Random_new_ret:NextNumber(1.2, 1.6);
            else
                u1963 = 1;
            end;
        end;

        local v1981 = v1973 * CFrame.new(0, math.sin(math_max_ret * 1.7) * 3, 0) * CFrame.Angles(v1975 * 0.44999998807907104, v1975 * 0.800000011920929, v1975 * 0.30000001192092896) * CFrame_identity;

        if u1961 and (not u1966 and v1974 >= 0.9) then
            u1966 = true;
            shake({
                char = false
            }, 4.5, Position, 500);
        end;

        local v1982;

        if u1962 or (not u1961 or v1974 < 0.54) then
            v1982 = nil;
        else
            v1982 = v1981.Position or nil;
        end;

        u1915 = v1982;
        local v1983 = u1962 and TweenService:GetValue(math.min((math_max_ret - u1962) / 0.35, 1), Enum.EasingStyle.Back, Enum.EasingDirection.In) or 0;

        for _, v in ipairs(u1952) do
            local math_clamp_ret = math.clamp((math_max_ret - v.at) / v.fly, 0, 1);
            local Value2 = TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
            local v1984 = math_max_ret * 0.9;
            local seed = v.seed;
            local v1985 = math.noise(v1984, seed, 0) + 0.5 * math.noise(v1984 * 2.3, seed, 5);
            local v1986 = math.noise(v1984, seed, 10) + 0.5 * math.noise(v1984 * 2.3, seed, 15);
            local v1987 = math.noise(v1984, seed, 20) + 0.5 * math.noise(v1984 * 2.3, seed, 25);
            local Vector3_new_ret = Vector3.new(v1985, v1986, v1987);
            local math_noise_ret = math.noise(v1984 * 0.7, seed, 30);
            local math_noise_ret2 = math.noise(v1984 * 0.7, seed, 40);
            local v1988 = Vector3.new(math_noise_ret, math_noise_ret2, math.noise(v1984 * 0.7, seed, 50)) * 0.5 * 2;

            if math_max_ret > v.snapUntil and Random_new_ret:NextNumber() < 0.04 then
                v.snap = Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(0.6, 1.8);
                v.snapUntil = math_max_ret + Random_new_ret:NextNumber(0.04, 0.1);
            elseif math_max_ret > v.snapUntil then
                v.snap = Vector3.new(0, 0, 0);
            end;

            local v1989 = (Position + Vector3.new(0, 70, 0) + (v.goal - Position) * Vector3.new(1, 0, 1) * 0.8):Lerp(v.goal, Value2);
            local v1990 = v1989 + v.dir * v.spread * math.max(v1989.Y - Position.Y, 0) / 300;
            local v1991 = Position + CFrame.Angles(0, v.orbit * math_max_ret * -1, 0) * (v1990 - Position);
            local v1992 = math.max(v1991.Y - Position.Y, 0) * 5 / 300 + 1;
            local v1993 = v.spin * (1 - math_clamp_ret) ^ 2 + v1988;
            v.part.CFrame = CFrame.new(v1991 + (Vector3_new_ret * 1.6 + v.snap) * Value2 * v1992) * CFrame.Angles(v1993.X, v1993.Y, v1993.Z);
            local v1994 = math_max_ret < v.at and 0 or 0.15 + 0.85 * TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Back, Enum.EasingDirection.Out);

            if math_clamp_ret >= 1 and (not u1962 and Random_new_ret:NextNumber() < 0.45 * p1969) then
                local v1995 = Random_new_ret:NextNumber(u1759[1], u1759[2]);
                v.popAt = math_max_ret;
                v.pop = v1995;
            end;

            if math_max_ret >= v.at + 0.1 and (not u1962 and Random_new_ret:NextNumber() < 1.2 * p1969) then
                strike(v, u1952);
                local v1996 = Random_new_ret:NextNumber(u1759[1], u1759[2]);
                v.popAt = math_max_ret;
                v.pop = v1996;
            end;

            local v1997 = 0;

            if v.popAt then
                local v1998 = (math_max_ret - v.popAt) / 0.35;

                if v1998 >= 1 then
                    v.popAt = nil;
                else
                    v1997 = v.pop * (v1998 < 0.15 and v1998 / 0.15 or (1 - (v1998 - 0.15) / 0.85) ^ 2);
                end;
            end;

            local v1999 = v1994 * (1 + 0.18 * math.noise(v1984 * 1.7, seed, 60) * 2 + v1997) * v1992;
            v.part.Size = Vector3.new(1, 1, 1) * math.max(v.size * v1999, 0.01);

            if u1961 then
                local v2000 = CFrame.new(v1981.Position + v1981:VectorToWorldSpace(v.slot * 14 + v.snap) * Vector3.new(1, u1963, 1)) * v1981.Rotation;
                v.part.CFrame = v.part.CFrame:Lerp(v2000, Value);
                local Size = v.part.Size;
                v.part.Size = Vector3.new(Size.X, Size.Y * (1 + (u1963 - 1) * Value), Size.Z) * math.max(1 - v1983, 0.01);
            end;

            if math_max_ret >= v.at and math_max_ret >= (v.nextGhost or 0) then
                v.nextGhost = math_max_ret + 0.06;

                if #v.ghosts >= 5 then
                    table.remove(v.ghosts, 1).part:Destroy();
                end;

                local v2001 = FX.Cube:Clone();
                v2001.Anchored = true;
                v2001.CanCollide = false;
                v2001.CanQuery = false;
                v2001.CanTouch = false;
                v2001.CastShadow = false;
                v2001.Size = Vector3.new(0.01, 0.01, 0.01);
                v2001.Parent = Model2;
                v2001.Material = Enum.Material.Neon;
                v2001.Color = Color3_fromRGB_ret8;
                v2001.Size = v.part.Size;
                v2001.CFrame = v.part.CFrame;
                table.insert(v.ghosts, {
                    part = v2001,
                    born = math_max_ret,
                    size = v.part.Size
                });
            end;

            local v2002 = v;

            for i = #v.ghosts, 1, -1 do
                local v2003 = v2002.ghosts[i];
                local v2004 = (math_max_ret - v2003.born) / 0.3;
                local v2005;

                if v2004 >= 1 then
                    v2003.part:Destroy();
                    table.remove(v2002.ghosts, i);
                    v2005 = i;
                else
                    v2003.part.Color = Color3_fromRGB_ret8:Lerp(Color, (math.min(v2004 * 2, 1)));
                    v2003.part.Transparency = math.clamp((v2004 - 0.4) / 0.6, 0, 1);
                    v2003.part.Size = v2003.size * (1 - 0.3 * v2004);
                    v2005 = i;
                end;
            end;
        end;

        updateBolts();

        if u1962 and math_max_ret - u1962 >= 0.35 then
            u1968:Disconnect();
            Model:Destroy();
        end;
    end);
end;

function u1722.picked(p2006, p2007) -- Line: 7587
    local Attribute = p2006:GetAttribute("Absorbed");
    local v2008;

    if p2006:GetAttribute("Gone") == nil then
        if type(Attribute) == "number" then
            v2008 = Attribute <= p2007;
        else
            v2008 = false;
        end;
    else
        v2008 = true;
    end;

    return v2008;
end;

function u1722.start(u2009) -- Line: 7594
    -- upvalues: u1767 (copy), lightIn (copy), u1722 (copy), hideOverlay (copy), showOverlay (copy), skyRun (copy), RunService (copy), lightOut (copy), u1768 (ref), drifted (copy), os_clock_ret (ref), restored (copy)
    local Attribute = u2009:GetAttribute("Scene");

    if u1767[u2009] or type(Attribute) ~= "number" then
        return;
    end;

    local v2010 = workspace:GetServerTimeNow() - Attribute;
    local ServerTimeNow = workspace:GetServerTimeNow();
    local Attribute2 = u2009:GetAttribute("Absorbed");
    local v2011;

    if u2009:GetAttribute("Gone") == nil then
        if type(Attribute2) == "number" then
            v2011 = Attribute2 <= ServerTimeNow;
        else
            v2011 = false;
        end;
    else
        v2011 = true;
    end;

    if v2011 then
        return;
    end;

    local u2012 = {};
    u1767[u2009] = u2012;
    local Folder = Instance.new("Folder");
    Folder.Name = "GlitchSkyScene";
    Folder.Parent = workspace.Thrown;
    local u2013 = lightIn(u2012, (math.max(0.6 - v2010, 0)));
    local u2014 = Attribute + 5.286666666666666;

    if v2010 < 5.286666666666666 then
        u1722.event(u2009, Attribute, u2014);
    end;

    local u2015 = nil;

    local function _() -- Line: 7614
        -- upvalues: u2015 (ref), hideOverlay (ref)
        if u2015 then
            local v2016 = u2015;
            u2015 = nil;
            hideOverlay(v2016, 0.6);
        end;
    end;

    if v2010 < 5.286666666666666 then
        task.delay(math.max(0.3 - v2010, 0), function() -- Line: 7622
            -- upvalues: u1767 (ref), u2009 (copy), u2012 (copy), u2014 (copy), u2015 (ref), showOverlay (ref)
            if u1767[u2009] == u2012 and workspace:GetServerTimeNow() < u2014 then
                u2015 = showOverlay(0.6);
            end;
        end);
    end;

    if v2010 < 4.816666666666666 then
        task.delay(math.max(0.6 - v2010, 0), function() -- Line: 7629
            -- upvalues: u1767 (ref), u2009 (copy), u2012 (copy), skyRun (ref), Folder (copy), Attribute (copy)
            if u1767[u2009] == u2012 and u2009:IsDescendantOf(workspace) then
                skyRun(u2009, Folder, Attribute);
            end;
        end);
    end;

    local u2017 = nil;
    u2017 = RunService.PreRender:Connect(function() -- Line: 7636
        -- upvalues: u2009 (copy), u2015 (ref), u2014 (copy), hideOverlay (ref), u2017 (ref), u1767 (ref), lightOut (ref), u2012 (copy), u2013 (ref), Folder (copy), u1768 (ref), drifted (ref), os_clock_ret (ref), restored (ref), lightIn (ref)
        local ServerTimeNow2 = workspace:GetServerTimeNow();
        local v2018 = not u2009:IsDescendantOf(workspace);

        if u2015 and (v2018 or u2014 <= ServerTimeNow2) and u2015 then
            local v2019 = u2015;
            u2015 = nil;
            hideOverlay(v2019, 0.6);
        end;

        if not v2018 then
            local v2020 = u2009;
            local Attribute3 = v2020:GetAttribute("Absorbed");
            local v2021;

            if v2020:GetAttribute("Gone") == nil then
                if type(Attribute3) == "number" then
                    v2021 = Attribute3 <= ServerTimeNow2;
                else
                    v2021 = false;
                end;
            else
                v2021 = true;
            end;

            if not v2021 then
                if u2013 and (u1768 == u2012 and drifted(u2013)) then
                    local v2022 = os.clock() - os_clock_ret < 2;

                    if v2022 or restored(u2013) then
                        local v2023;

                        if v2022 then
                            local v2024 = u2013.at - os.clock();
                            v2023 = math.max(v2024, 0) or 0.6;
                        else
                            v2023 = 0.6;
                        end;

                        u2013 = lightIn(u2012, v2023);
                    end;
                end;

                return;
            end;
        end;

        u2017:Disconnect();
        u1767[u2009] = nil;
        lightOut(u2012, u2013, 0.6);

        if v2018 and ServerTimeNow2 < u2014 then
            Folder:Destroy();

            return;
        end;

        task.delay(4, Folder.Destroy, Folder);
    end);
end;

local Color3_fromRGB_ret9 = Color3.fromRGB(255, 20, 20);
local Infection = Kit.Infernal.Infection;
local GlitchCube2 = Kit.GlitchCube;
local FX2 = GlitchCube2.FX;
local CFrame2 = GlitchCube2.MATarget.CFrame;
local u2025 = { 0.8, 3.6 };
local Color3_fromRGB_ret10 = Color3.fromRGB(255, 30, 30);
local u2026 = { 1.6, 2.8 };
local u2027 = { 0.25, 0.55 };
local u2028 = { 5, 9 };
local u2029 = { -2.5, 0.5 };
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 40, 40);
local Color3_fromRGB_ret12 = Color3.fromRGB(255, 20, 20);
local u2030 = {};
local u2031 = { Vector3.new(1, 0, 0), Vector3.new(0, 1, 0), Vector3.new(0, 0, 1) };
local u2032 = nil;

local function sign() -- Line: 7728
    -- upvalues: Random_new_ret (copy)
    return Random_new_ret:NextInteger(0, 1) * 2 - 1;
end;

local function pickSize() -- Line: 7732
    -- upvalues: Random_new_ret (copy)
    local v2033 = Random_new_ret:NextNumber();

    if v2033 < 0.55 then
        return Random_new_ret:NextNumber(0.35, 0.8);
    end;

    if v2033 < 0.9 then
        return Random_new_ret:NextNumber(0.8, 1.3);
    end;

    return Random_new_ret:NextNumber(1.4, 2);
end;

local function pickSpot(p2034) -- Line: 7742
    -- upvalues: Random_new_ret (copy)
    local math_max_ret = math.max(1.7 - p2034 / 2, 0);
    local v2035 = { Random_new_ret:NextNumber(-math_max_ret, math_max_ret), Random_new_ret:NextNumber(-math_max_ret, math_max_ret), Random_new_ret:NextNumber(-math_max_ret, math_max_ret) };

    if Random_new_ret:NextNumber() < 0.65 then
        v2035[Random_new_ret:NextInteger(1, 3)] = (Random_new_ret:NextInteger(0, 1) * 2 - 1) * (1.7 - p2034 / 2 * Random_new_ret:NextNumber(0.2, 1));
    end;

    return Vector3.new(v2035[1], v2035[2], v2035[3]);
end;

local function group(p2036) -- Line: 7752
    -- upvalues: Infection (copy)
    local Model = Instance.new("Model");
    Model.Name = p2036;
    Infection.Cubes.Highlight:Clone().Parent = Model;
    Model.Parent = workspace.Thrown;

    return Model;
end;

local function block(p2037, p2038) -- Line: 7760
    -- upvalues: Infection (copy)
    local v2039 = Infection.Cubes.Cube:Clone();
    v2039.Anchored = true;
    v2039.CanCollide = false;
    v2039.CanQuery = false;
    v2039.CanTouch = false;
    v2039.CastShadow = false;
    v2039.Size = Vector3.new(1, 1, 1) * p2038;
    v2039.Parent = p2037;

    return v2039;
end;

local function cubeGroup(p2040, p2041, p2042) -- Line: 7772
    -- upvalues: FX2 (copy)
    local Model = Instance.new("Model");
    Model.Name = p2040;

    if p2042 then
        FX2.Highlight:Clone().Parent = Model;
    end;

    Model.Parent = p2041;

    return Model;
end;

local function cubeBlock(p2043, p2044) -- Line: 7782
    -- upvalues: FX2 (copy)
    local v2045 = FX2.Cube:Clone();
    v2045.Anchored = true;
    v2045.CanCollide = false;
    v2045.CanQuery = false;
    v2045.CanTouch = false;
    v2045.CastShadow = false;
    v2045.Size = Vector3.new(1, 1, 1) * p2044;
    v2045.Parent = p2043;

    return v2045;
end;

local function jump() -- Line: 7794
    -- upvalues: u2031 (copy), Random_new_ret (copy)
    return u2031[Random_new_ret:NextInteger(1, 3)] * Random_new_ret:NextNumber(0.4, 1.1) * (Random_new_ret:NextInteger(0, 1) * 2 - 1);
end;

local function snap(p2046) -- Line: 7798
    return CFrame.new(math.round(p2046.X / 0.2) * 0.2, math.round(p2046.Y / 0.2) * 0.2, math.round(p2046.Z / 0.2) * 0.2);
end;

local function bodyScale(p2047) -- Line: 7802
    -- upvalues: TweenService (copy)
    return p2047 < 0.35 and 0 or (p2047 >= 0.6499999999999999 and 1 or TweenService:GetValue((p2047 - 0.35) / 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out));
end;

local function fade(p2048, p2049, p2050) -- Line: 7811
    -- upvalues: Color3_fromRGB_ret9 (copy)
    if not p2048.dark then
        p2048.dark = p2049 >= 0.15;
        p2048.part.Color = Color3_fromRGB_ret9:Lerp(p2050, (math.min(p2049 / 0.15, 1)));
    end;
end;

local function cubeFlash(p2051, p2052) -- Line: 7818
    -- upvalues: Color3_fromRGB_ret11 (copy)
    if p2051.flashing ~= p2052 then
        p2051.flashing = p2052;

        if p2052 then
            p2051.baseMaterial = p2051.baseMaterial or p2051.part.Material;
            p2051.part.Material = Enum.Material.Neon;
        else
            p2051.part.Material = p2051.baseMaterial or p2051.part.Material;
            p2051.dark = false;
        end;
    end;

    if p2052 then
        p2051.part.Color = Color3_fromRGB_ret11;
    end;
end;

local function shrink(p2053, p2054) -- Line: 7834
    local v2055 = {};

    for _, v in ipairs(p2053.Size.Keypoints) do
        table.insert(v2055, NumberSequenceKeypoint.new(v.Time, v.Value * p2054, v.Envelope * p2054));
    end;

    p2053.Size = NumberSequence.new(v2055);
    p2053.Speed = NumberRange.new(p2053.Speed.Min * p2054, p2053.Speed.Max * p2054);
    p2053.Acceleration = p2053.Acceleration * p2054;
    p2053.ZOffset = p2053.ZOffset * p2054;
end;

local function scaled(p2056, p2057) -- Line: 7845
    local v2058 = {};

    for i, v in ipairs(p2056.Keypoints) do
        v2058[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p2057, v.Envelope * p2057);
    end;

    return NumberSequence.new(v2058);
end;

local function emitAll(p2059) -- Line: 7853
    for _, descendant in ipairs(p2059:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local u2060 = descendant:GetAttribute("EmitCount") or 10;
            local v2061 = descendant:GetAttribute("EmitDelay") or 0;

            if v2061 > 0 then
                task.delay(v2061, function() -- Line: 7859
                    -- upvalues: descendant (copy), u2060 (copy)
                    if descendant.Parent then
                        descendant:Emit(u2060);
                    end;
                end);
            else
                descendant:Emit(u2060);
            end;
        end;
    end;
end;

local function setOn(p2062, p2063) -- Line: 7871
    for _, descendant in ipairs(p2062:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
            descendant.Enabled = p2063;
        end;
    end;
end;

local function glitchPlace(p2064, p2065, p2066) -- Line: 7879
    -- upvalues: CFrame2 (copy)
    local v2067 = p2064:Clone();
    local v2068 = p2066 * CFrame2:Inverse();
    local v2069 = v2067:IsA("Model");

    if v2069 then
        v2067:PivotTo(v2068 * v2067:GetPivot());
    end;

    local Descendants = v2067:GetDescendants();
    table.insert(Descendants, v2067);

    for _, v in ipairs(Descendants) do
        if v:IsA("BasePart") then
            if not v2069 then
                v.CFrame = v2068 * v.CFrame;
            end;

            v.Anchored = true;
            v.CanCollide = false;
            v.CanQuery = false;
            v.CanTouch = false;
        end;
    end;

    v2067.Parent = p2065;

    return v2067;
end;

local function getIcles() -- Line: 7901
    -- upvalues: u2032 (ref)
    if u2032 == nil then
        u2032 = false;
        local Emotes = game:GetService("ReplicatedStorage"):FindFirstChild("Emotes");

        for _, v in ipairs({ "VFX", "VfxMods", "OverHeaven", "Part_Icles" }) do
            Emotes = Emotes;

            if Emotes then
                Emotes = Emotes:FindFirstChild(v);
            end;
        end;

        local success, result = pcall(function() -- Line: 7908
            -- upvalues: Emotes (ref)
            local v2070 = Emotes and require(Emotes);

            return v2070;
        end);

        if success and result then
            result.SkipServicePreload = true;
            u2032 = result;
        end;
    end;

    if u2032 then
        pcall(u2032.Activate, u2032);
    end;

    return u2032;
end;

local function fireLightning(p2071, p2072, p2073) -- Line: 7922
    -- upvalues: getIcles (copy), FX2 (copy), CFrame2 (copy), shake (copy), glitchPlace (copy), emitAll (copy), RunService (copy), Color3_new_ret (copy), Color3_fromRGB_ret12 (copy)
    local v2074 = getIcles();
    local Folder = Instance.new("Folder");
    Folder.Name = "GlitchLightning";
    Folder.Parent = workspace.Thrown;
    task.delay(6, Folder.Destroy, Folder);
    local Position = p2071.Position;
    local u2075 = {
        emitters = {},
        rocks = {}
    };

    for _, child in ipairs((p2073 and p2073.source or FX2.Lightning):GetChildren()) do
        local Attribute = child:GetAttribute("Transformed");
        local v2076, v2077, v2078, v2079, v2080;

        if p2073 then
            if child.Name ~= "CameraShake" and not child:GetAttribute("IsRocks") then
                if p2073.bolts or not string.find(child.Name, "Lightning", 1, true) then
                    if child.Name == "CameraShake" then
                        v2076 = (p2071 * CFrame2:Inverse() * child.CFrame).Position;
                        v2077 = task.delay;
                        v2078 = (child:GetAttribute("EmitDelay") or 0) - p2072;
                        v2077(math.max(v2078, 0), shake, {
                            char = false
                        }, 4.5, v2076, 30);
                    elseif Attribute and v2074 then
                        v2079 = glitchPlace(child, Folder, p2071);

                        if child.Name == "Debris" then
                            Position = v2079.Position;
                        end;

                        pcall(v2074.EnableEmit, v2074, v2079);
                    elseif not Attribute and child:FindFirstChildWhichIsA("ParticleEmitter", true) then
                        v2080 = glitchPlace(child, Folder, p2071);

                        for _, descendant in ipairs(v2080:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                u2075.emitters[descendant] = descendant.Size;
                            end;
                        end;

                        emitAll(v2080);
                    end;
                end;
            end;
        elseif child.Name == "CameraShake" then
            v2076 = (p2071 * CFrame2:Inverse() * child.CFrame).Position;
            v2077 = task.delay;
            v2078 = (child:GetAttribute("EmitDelay") or 0) - p2072;
            v2077(math.max(v2078, 0), shake, {
                char = false
            }, 4.5, v2076, 30);
        elseif Attribute and v2074 then
            v2079 = glitchPlace(child, Folder, p2071);

            if child.Name == "Debris" then
                Position = v2079.Position;
            end;

            pcall(v2074.EnableEmit, v2074, v2079);
        elseif not Attribute and child:FindFirstChildWhichIsA("ParticleEmitter", true) then
            v2080 = glitchPlace(child, Folder, p2071);

            for _, descendant in ipairs(v2080:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    u2075.emitters[descendant] = descendant.Size;
                end;
            end;

            emitAll(v2080);
        end;
    end;

    if not v2074 then
        return u2075;
    end;

    local os_clock_ret2 = os.clock();
    local u2081 = nil;
    u2081 = RunService.Heartbeat:Connect(function() -- Line: 7958
        -- upvalues: os_clock_ret2 (copy), u2081 (ref), u2075 (copy), Position (ref), Color3_new_ret (ref), Color3_fromRGB_ret12 (ref)
        if os.clock() - os_clock_ret2 > 1.5 then
            u2081:Disconnect();

            return;
        end;

        local v2082 = workspace.CurrentCamera and workspace.CurrentCamera:FindFirstChild("EmittedPartsUsingPart_icle");

        if not v2082 then
            return;
        end;

        for _, child in ipairs(v2082:GetChildren()) do
            if child.Name == "RockBurst" and (not u2075.rocks[child] and (child:GetPivot().Position - Position).Magnitude < 40) then
                u2075.rocks[child] = true;
            elseif child.Name == "LightningBolt" and not child:FindFirstChild("BoltOutline") then
                local Seg1 = child:FindFirstChild("Seg1");

                if Seg1 then
                    Seg1 = Seg1.Color;
                end;

                if Seg1 and (Seg1.R < 0.05 and (Seg1.G < 0.05 and Seg1.B < 0.05)) then
                    local Highlight = Instance.new("Highlight");
                    Highlight.Name = "BoltOutline";
                    Highlight.FillColor = Color3_new_ret;
                    Highlight.FillTransparency = 0;
                    Highlight.OutlineColor = Color3_fromRGB_ret12;
                    Highlight.OutlineTransparency = 0;
                    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                    Highlight.Parent = child;
                end;
            end;
        end;
    end);

    return u2075;
end;

local function suckLightning(p2083, p2084, p2085, p2086) -- Line: 7989
    -- upvalues: Random_new_ret (copy), scaled (copy), TweenService (copy)
    if not p2083.started then
        p2083.started = true;

        for i in pairs(p2083.emitters) do
            if i.Parent then
                local v2087 = p2085 - (i.Parent:IsA("Attachment") and i.Parent.WorldPosition or i.Parent.Position);
                i.Drag = 8;
                i.Acceleration = v2087.Magnitude > 0.1 and v2087.Unit * 150 or Vector3.new(0, 0, 0);
            end;
        end;

        p2083.chunks = {};

        for i in pairs(p2083.rocks) do
            for _, descendant in ipairs(i:GetDescendants()) do
                if descendant:IsA("BasePart") and descendant.Position.Magnitude < 100000000 then
                    local Archivable = descendant.Archivable;
                    descendant.Archivable = true;
                    local v2088 = descendant:Clone();
                    descendant.Archivable = Archivable;
                    v2088.Archivable = false;
                    v2088.Anchored = true;
                    v2088.CanCollide = false;
                    v2088.CanQuery = false;
                    v2088.CanTouch = false;
                    v2088.Parent = p2086;
                    descendant.LocalTransparencyModifier = 1;
                    task.delay(6, function() -- Line: 8013
                        -- upvalues: descendant (copy)
                        if descendant.Parent then
                            descendant.LocalTransparencyModifier = 0;
                        end;
                    end);
                    local chunks = p2083.chunks;
                    local v2089 = {
                        part = v2088,
                        from = descendant.CFrame,
                        size = descendant.Size,
                        spin = Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(6, 14)
                    };
                    table.insert(chunks, v2089);
                end;
            end;
        end;
    end;

    local math_max_ret = math.max(1 - p2084, 0.01);

    for i, v in pairs(p2083.emitters) do
        if i.Parent then
            i.Size = scaled(v, math_max_ret);
        end;
    end;

    local Value = TweenService:GetValue(p2084, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

    for _, v in ipairs(p2083.chunks) do
        if v.part.Parent then
            local v2090 = v.from.Position:Lerp(p2085, Value);
            local v2091 = v.spin * p2084;
            v.part.CFrame = CFrame.new(v2090) * CFrame.Angles(v2091.X, v2091.Y, v2091.Z) * v.from.Rotation;
            v.part.Size = v.size * math.max(1 - Value, 0.02);

            if p2084 >= 1 then
                v.part:Destroy();
            end;
        end;
    end;
end;

local function makeHole(p2092, p2093) -- Line: 8043
    -- upvalues: FX2 (copy), glitchPlace (copy), scaled (copy), setOn (copy), emitAll (copy)
    local Blackhole = FX2.Blackhole;
    local v2094 = {
        shake = Vector3.new(0, 0, 0),
        shakeNext = 0,
        particles = {},
        rest = {},
        spheres = {},
        init = glitchPlace(Blackhole.Init, p2093, p2092),
        floor = glitchPlace(Blackhole.BlackholeFloor, p2093, p2092),
        aura = glitchPlace(Blackhole.BlackholeAura, p2093, p2092),
        model = glitchPlace(Blackhole.BlackHole, p2093, p2092)
    };

    for _, v in ipairs({ v2094.model, v2094.aura, v2094.floor }) do
        for _, descendant in ipairs(v:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Size = scaled(descendant.Size, 1.4);
                v2094.particles[descendant] = descendant.Size;
            end;
        end;
    end;

    for _, v in ipairs({ v2094.aura, v2094.init }) do
        v2094.rest[v] = v.CFrame;
    end;

    setOn(v2094.floor, true);
    emitAll(v2094.init);
    setOn(v2094.aura, true);
    v2094.pivot = v2094.model:GetPivot();

    for _, descendant in ipairs(v2094.model:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Transparency = 0;
            local spheres = v2094.spheres;
            local v2095 = {
                part = descendant,
                size = descendant.Size,
                offset = v2094.pivot:ToObjectSpace(descendant.CFrame)
            };
            table.insert(spheres, v2095);
        end;
    end;

    setOn(v2094.model, true);

    return v2094;
end;

local function stepHole(p2096, p2097, p2098) -- Line: 8075
    -- upvalues: emitAll (copy), shake (copy), setOn (copy), Random_new_ret (copy), TweenService (copy), scaled (copy)
    local v2099 = p2097 - p2096.t0;

    if not p2096.ending and p2096.implodeAt <= p2097 then
        p2096.ending = p2097;

        if p2096.outro then
            task.delay(0.2, emitAll, p2096.init);
            task.delay(0.2, shake, {
                char = false
            }, 4.5, p2098.Position, 30);
        end;

        for _, v in ipairs({ p2096.floor, p2096.aura, p2096.model }) do
            setOn(v, false);
        end;

        local u2100 = {
            p2096.init,
            p2096.floor,
            p2096.aura,
            p2096.model
        };
        task.delay(3, function() -- Line: 8087
            -- upvalues: u2100 (copy)
            for _, v in ipairs(u2100) do
                v:Destroy();
            end;
        end);
    end;

    if p2096.shakeNext <= v2099 then
        p2096.shakeNext = v2099 + 0.03;
        p2096.shake = Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(0, 0.15);
    end;

    local v2101 = CFrame.new(p2096.shake) * CFrame.Angles(0, v2099 * -10, 0);

    for i, v in pairs(p2096.rest) do
        if i.Parent then
            i.CFrame = CFrame.new(v.Position) * v2101 * v.Rotation;
        end;
    end;

    if p2096.model.Parent then
        local v2102, v2103;

        if p2096.ending then
            local math_clamp_ret = math.clamp((p2097 - p2096.ending) / 0.2, 0, 1);
            v2102 = 1 - math_clamp_ret;

            if math_clamp_ret >= 1 and not p2096.doneAt then
                p2096.doneAt = p2097;
            end;

            local Value = TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Back, Enum.EasingDirection.In);

            if Value < 0 then
                Value = Value * 3;
            end;

            v2103 = 1 - Value;
        else
            v2102 = math.clamp(v2099 / 0.225, 0, 1);
            local Value = TweenService:GetValue(v2102, Enum.EasingStyle.Back, Enum.EasingDirection.Out);

            if Value > 1 then
                Value = 1 + (Value - 1) * 3;
            end;

            v2103 = 0.2 + 0.8 * Value;
        end;

        local math_max_ret = math.max(v2103, 0.05);

        if p2096.ending or not p2096.grown then
            local math_max_ret2 = math.max(v2102, 0.01);

            if not p2096.ending and v2102 >= 1 then
                p2096.grown = true;
            end;

            for i, v in pairs(p2096.particles) do
                if i.Parent then
                    i.Size = scaled(v, math_max_ret2);
                end;
            end;
        end;

        local v2104 = CFrame.new(p2096.pivot.Position) * v2101 * p2096.pivot.Rotation;

        for _, v in ipairs(p2096.spheres) do
            v.part.Size = v.size * math_max_ret * 1.4;
            v.part.CFrame = v2104 * CFrame.new(v.offset.Position * math_max_ret * 1.4) * v.offset.Rotation;

            if p2096.ending then
                v.part.Transparency = math.clamp((0.25 - v2102) / 0.25, 0, 1);
            end;
        end;
    end;
end;

local u2105 = {};

local function glitchCube(u2106) -- Line: 8162
    -- upvalues: u2030 (copy), u2105 (copy), u1722 (copy), glitchCube (copy), fireLightning (copy), FX2 (copy), shrink (copy), Color3_fromRGB_ret9 (copy), glitchPlace (copy), setOn (copy), Random_new_ret (copy), RunService (copy), tween (copy), GlitchCube2 (copy), makeHole (copy), TweenService (copy), stepHole (copy), suckLightning (copy), cf (copy), emitAll (copy), shake (copy), pickSpot (copy), u2031 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret10 (copy), u2027 (copy), u2026 (copy), u2028 (copy), u2029 (copy), u2025 (copy)
    if u2030[u2106] or (u2105[u2106] or not (u2106:IsA("BasePart") and u2106:IsDescendantOf(workspace))) then
        return;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local Attribute = u2106:GetAttribute("Gone");

    if Attribute and ServerTimeNow - Attribute > 1 then
        return;
    end;

    local Attribute2 = u2106:GetAttribute("Absorbed");

    if Attribute2 and ServerTimeNow - Attribute2 > 1 then
        return;
    end;

    u1722.start(u2106);
    local Attribute3 = u2106:GetAttribute("Born");

    if Attribute3 and ServerTimeNow < Attribute3 then
        u2105[u2106] = true;
        task.delay(Attribute3 - ServerTimeNow, function() -- Line: 8179
            -- upvalues: u2105 (ref), u2106 (copy), glitchCube (ref)
            u2105[u2106] = nil;
            glitchCube(u2106);
        end);

        return;
    end;

    local v2107 = Attribute3 and (math.max(ServerTimeNow - Attribute3, 0) or (1 / 0)) or (1 / 0);
    local CFrame3 = u2106.CFrame;
    local Folder = Instance.new("Folder");
    Folder.Name = "GlitchCubeRun";
    Folder.Parent = workspace.Thrown;
    local u2108 = {
        run = Folder
    };
    u2030[u2106] = u2108;
    local u2109 = v2107 - 0.7999999999999999;
    local u2110;

    if v2107 < 0.3 then
        u2110 = fireLightning(CFrame3, v2107) or nil;
    else
        u2110 = nil;
    end;

    if v2107 < u1722.audio.startUntil then
        u1722.sound("CubeStart", CFrame3, Attribute3);
    end;

    local Color = FX2.Cube.Color;
    local u2111 = {};
    local u2112 = (1 / 0);
    local u2113 = nil;

    for i = 1, 6 do
        local Model = Instance.new("Model");
        Model.Name = "GlitchCube";
        FX2.Highlight:Clone().Parent = Model;
        Model.Parent = Folder;
        u2111[i] = Model;
        local _ = i;
    end;

    local Model = Instance.new("Model");
    Model.Name = "GlitchTrails";
    FX2.Highlight:Clone().Parent = Model;
    Model.Parent = Folder;
    local Model2 = Instance.new("Model");
    Model2.Name = "GlitchAfterimages";
    Model2.Parent = Folder;
    local Model3 = Instance.new("Model");
    Model3.Name = "GlitchBacking";
    Model3.Parent = Folder;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(3.4, 3.4, 3.4);
    Part.Name = "GlitchCubeParticles";
    local u2114 = {};

    for _, v in ipairs({ "cube1", "cube2" }) do
        local v2115 = FX2[v]:Clone();
        shrink(v2115, 0.05);
        v2115.Rate = 8;
        v2115.Enabled = false;
        v2115.Parent = Part;
        table.insert(u2114, v2115);
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret9;
    PointLight.Range = 9;
    PointLight.Brightness = 0;
    PointLight.Parent = Part;
    Part.CFrame = CFrame3;
    Part.Parent = Folder;
    local v2116 = u2109 >= 0.6499999999999999;
    local u2117 = v2116;
    local u2118 = v2116;
    local u2119 = v2116;
    local u2120 = u2109 >= 0.35;
    local u2121;

    if v2116 then
        u2121 = glitchPlace(FX2.Aura, Folder, CFrame3);
        setOn(u2121, true);

        for _, v in ipairs(u2114) do
            v.Enabled = true;
        end;
    else
        u2121 = nil;
    end;

    local u2122 = {};
    local u2123 = {};
    local u2124 = {};
    local u2125 = {};
    local u2126 = v2116 and 16 or 0;
    local u2127 = 0;
    local u2128 = 0;
    local u2129 = 0;
    local u2130 = 0;
    local CFrame_identity = CFrame.identity;
    local u2131 = 1;
    local u2132 = v2116 and (u2109 + Random_new_ret:NextNumber(2.5, 5) or 1.25) or 1.25;
    local u2133 = 0;
    local u2134 = Random_new_ret:NextNumber(0, 100);
    local u2135 = false;
    local u2136 = false;
    local u2137 = false;
    u2108.con = RunService.PreRender:Connect(function(p2138) -- Line: 8248
        -- upvalues: u2106 (copy), u2030 (ref), u2109 (ref), u2108 (copy), u1722 (ref), tween (ref), CFrame3 (copy), u2135 (ref), Folder (copy), u2112 (ref), u2137 (ref), GlitchCube2 (ref), u2136 (ref), u2121 (ref), setOn (ref), u2113 (ref), makeHole (ref), u2125 (copy), Random_new_ret (ref), u2114 (copy), u2120 (ref), u2132 (ref), u2133 (ref), u2130 (ref), CFrame_identity (ref), u2131 (ref), TweenService (ref), stepHole (ref), u2110 (copy), suckLightning (ref), cf (ref), u2118 (ref), u2117 (ref), glitchPlace (ref), FX2 (ref), u2126 (ref), u2119 (ref), emitAll (ref), shake (ref), u2129 (ref), u2122 (copy), u2111 (copy), pickSpot (ref), u2031 (ref), Color (copy), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret11 (ref), Model3 (copy), Color3_fromRGB_ret10 (ref), Part (copy), PointLight (copy), u2134 (copy), u2127 (ref), u2123 (copy), u2128 (ref), Model (copy), u2027 (ref), u2026 (ref), u2028 (ref), u2029 (ref), u2025 (ref), Model2 (copy), u2124 (copy)
        if not u2106:IsDescendantOf(workspace) then
            local v2139 = u2106;
            local v2140 = u2030[v2139];

            if not v2140 then
                return;
            end;

            u2030[v2139] = nil;
            v2140.con:Disconnect();
            v2140.run:Destroy();

            if v2140.hum then
                v2140.hum:Destroy();
            end;

            return;
        end;

        u2109 = u2109 + p2138;

        if not u2108.taken and u1722.picked(u2106, workspace:GetServerTimeNow()) then
            u2108.taken = true;

            if u2108.hum then
                tween(u2108.hum, u1722.audio.loopOut, "Sine", {
                    Volume = 0
                });
            end;

            u1722.sound("CubeEnd", CFrame3);
        end;

        local v2141 = (workspace.CurrentCamera.CFrame.Position - u2106.Position).Magnitude > 400;

        if v2141 ~= u2135 then
            u2135 = v2141;
            local v2142;

            if v2141 then
                v2142 = nil;
            else
                v2142 = workspace.Thrown or nil;
            end;

            Folder.Parent = v2142;
        end;

        if v2141 then
            return;
        end;

        if u2112 == (1 / 0) and u2106:GetAttribute("Gone") then
            u2112 = u2109;
        end;

        local Attribute4 = u2106:GetAttribute("Absorbed");

        if u2112 == (1 / 0) and (Attribute4 and Attribute4 <= workspace:GetServerTimeNow()) then
            u2112 = u2109;
            u2137 = true;
        end;

        local v2143 = u2109 < u2112;

        if v2143 and (not u2108.hum and u2109 >= 0.35) then
            u2108.hum = u1722.sound("CubeLoop", u2106, nil, 0);
            tween(u2108.hum, u1722.audio.loopIn, "Sine", {
                Volume = GlitchCube2.Sounds.CubeLoop.Volume
            });
        end;

        if not (v2143 or u2136) then
            u2136 = true;

            if u2121 then
                setOn(u2121, false);
            end;

            local v2144 = u2109 + 0.3;

            if not u2137 then
                u2113 = makeHole(CFrame3, Folder);
                u2113.outro = true;
                u2113.t0 = u2109;
                u2113.implodeAt = u2109 + 0.225 + 0.4;
                v2144 = u2113.implodeAt + 0.2;
            end;

            for _, v in ipairs(u2125) do
                local ends = v.ends;
                local v2145 = u2109 + Random_new_ret:NextNumber(0.1, v2144 - u2109);
                v.ends = math.min(ends, v2145);
            end;

            for _, v in ipairs(u2114) do
                v.Enabled = false;
            end;
        end;

        if not u2120 and u2109 >= -0.6499999999999999 then
            u2120 = true;
            u2113 = makeHole(CFrame3, Folder);
            u2113.t0 = -0.6499999999999999;
            u2113.implodeAt = 0.14999999999999997;
        end;

        if u2132 <= u2109 then
            u2133 = u2109 + 0.35;
            u2132 = u2109 + Random_new_ret:NextNumber(2.5, 5);
        end;

        local v2146;

        if u2109 < u2133 then
            v2146 = true;
        elseif u2109 >= 0.35 then
            v2146 = u2109 < 0.6499999999999999;
        else
            v2146 = false;
        end;

        if u2130 <= u2109 then
            u2130 = u2109 + Random_new_ret:NextNumber(0.04, 0.1);
            local v2147;

            if v2146 and Random_new_ret:NextNumber() < 0.5 then
                local v2148 = Random_new_ret:NextNumber(-0.3, 0.3);
                local v2149 = Random_new_ret:NextNumber(-0.3, 0.3);
                local v2150 = Random_new_ret:NextNumber(-0.3, 0.3);
                v2147 = CFrame.Angles(v2148, v2149, v2150) or CFrame.identity;
            else
                v2147 = CFrame.identity;
            end;

            CFrame_identity = v2147;

            if v2146 and Random_new_ret:NextNumber() < 0.45 then
                u2131 = Random_new_ret:NextNumber() < 0.75 and Random_new_ret:NextNumber(0.25, 0.6) or Random_new_ret:NextNumber(1.2, 1.6);
            else
                u2131 = 1;
            end;
        end;

        local v2151 = u2109;
        local v2152 = v2151 < 0.35 and 0 or (v2151 >= 0.6499999999999999 and 1 or TweenService:GetValue((v2151 - 0.35) / 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out));

        if u2113 and u2113.outro then
            v2152 = v2152 * (1 - TweenService:GetValue(math.clamp((u2109 - u2113.t0) / (u2113.implodeAt + 0.2 - u2113.t0), 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.In));
        elseif u2137 then
            v2152 = v2152 * (1 - TweenService:GetValue(math.clamp((u2109 - u2112) / 0.3, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.In));
        end;

        if u2113 then
            stepHole(u2113, u2109, CFrame3);
        end;

        if u2110 and (u2113 and not (u2113.outro or u2110.done)) then
            local v2153 = u2113.implodeAt - 0.25;

            if v2153 <= u2109 then
                local math_clamp_ret = math.clamp((u2109 - v2153) / 0.45, 0, 1);
                suckLightning(u2110, math_clamp_ret, u2113.pivot.Position, Folder);

                if math_clamp_ret >= 1 then
                    u2110.done = true;
                end;
            end;
        end;

        local math_max_ret = math.max(u2109, 0);
        local v2154 = math_max_ret + (1 - math.exp(math_max_ret * -2)) * 2.5;
        local v2155 = u2106.CFrame * cf(0, math.sin(u2109 * 1.7) * 0.3, 0);
        local v2156 = v2155 * CFrame.Angles(v2154 * 0.44999998807907104, v2154 * 0.800000011920929, v2154 * 0.30000001192092896) * CFrame_identity;

        if v2143 and (not u2118 and u2109 >= 0.35) then
            u2118 = true;

            for _, v in ipairs(u2114) do
                v.Enabled = true;
            end;
        end;

        if not u2117 and u2109 >= 0.6499999999999999 then
            u2117 = true;

            if v2143 then
                u2121 = glitchPlace(FX2.Aura, Folder, CFrame3);
                setOn(u2121, true);
            end;

            for _, v in ipairs(u2114) do
                v:Emit(12);
            end;
        end;

        local v2157;

        if v2143 then
            local v2158;

            if v2152 > 0 then
                local math_min_ret = math.min(v2152, 1);
                v2158 = math.max(math_min_ret, 0.8) or 0;
            else
                v2158 = 0;
            end;

            v2157 = p2138 * 16 * v2158 or 0;
        else
            v2157 = 0;
        end;

        u2126 = u2126 + v2157;

        if v2143 and (not u2119 and u2109 >= 0.35) then
            u2119 = true;

            if u2113 and not u2113.outro then
                emitAll(u2113.init);
            end;

            shake({
                char = false
            }, 4.5, CFrame3.Position, 30);
            u2126 = u2126 + 6;
        end;

        while u2126 >= 1 do
            u2126 = u2126 - 1;
            local v2159 = Random_new_ret:NextNumber();
            local v2160;

            if v2159 < 0.55 then
                v2160 = Random_new_ret:NextNumber(0.35, 0.8);
            elseif v2159 < 0.9 then
                v2160 = Random_new_ret:NextNumber(0.8, 1.3);
            else
                v2160 = Random_new_ret:NextNumber(1.4, 2);
            end;

            u2129 = u2129 % 6 + 1;
            local v2161 = {
                next = 0,
                off = Vector3.new(0, 0, 0)
            };
            local v2162 = u2111[u2129];
            local v2163 = FX2.Cube:Clone();
            v2163.Anchored = true;
            v2163.CanCollide = false;
            v2163.CanQuery = false;
            v2163.CanTouch = false;
            v2163.CastShadow = false;
            v2163.Size = Vector3.new(1, 1, 1) * (v2160 * 0.01);
            v2163.Parent = v2162;
            v2161.part = v2163;
            v2161.slot = pickSpot(v2160);
            v2161.size = v2160;
            v2161.born = u2109;
            v2161.ends = u2109 + 0.75 + Random_new_ret:NextNumber(0.15, 0.6);
            table.insert(u2122, v2161);
        end;

        for i = #u2122, 1, -1 do
            local v2164 = u2122[i];
            local v2165 = v2164.ends - u2109;
            local v2166;

            if v2165 <= 0 then
                v2164.part:Destroy();

                if v2164.back then
                    v2164.back:Destroy();
                end;

                table.remove(u2122, i);
                v2166 = i;
            else
                local v2167 = u2109 - v2164.born;

                if u2109 >= v2164.next then
                    v2164.next = u2109 + Random_new_ret:NextNumber(0.04, 0.1);
                    v2164.off = Random_new_ret:NextNumber() < (v2146 and 0.35 or 0.03) and u2031[Random_new_ret:NextInteger(1, 3)] * Random_new_ret:NextNumber(0.4, 1.1) * (Random_new_ret:NextInteger(0, 1) * 2 - 1) or Vector3.new(0, 0, 0);
                end;

                local v2168 = v2167 < 0.12 and (TweenService:GetValue(v2167 / 0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out) or 1) or 1;

                if v2165 < 0.12 then
                    v2168 = (v2165 / 0.12) ^ 2;
                end;

                local math_max_ret2 = math.max(v2164.size * v2168 * v2152, 0.01);
                local part = v2164.part;
                local math_max_ret3 = math.max(math_max_ret2 * u2131, 0.01);
                part.Size = Vector3.new(math_max_ret2, math_max_ret3, math_max_ret2);
                local v2169 = Color;

                if not v2164.dark then
                    v2164.dark = v2167 >= 0.15;
                    v2164.part.Color = Color3_fromRGB_ret9:Lerp(v2169, (math.min(v2167 / 0.15, 1)));
                end;

                local v2170 = v2167 < 0.1 and true or v2165 < 0.1;

                if v2164.flashing ~= v2170 then
                    v2164.flashing = v2170;

                    if v2170 then
                        v2164.baseMaterial = v2164.baseMaterial or v2164.part.Material;
                        v2164.part.Material = Enum.Material.Neon;
                    else
                        v2164.part.Material = v2164.baseMaterial or v2164.part.Material;
                        v2164.dark = false;
                    end;
                end;

                if v2170 then
                    v2164.part.Color = Color3_fromRGB_ret11;
                end;

                v2164.part.CFrame = CFrame.new(v2156.Position + v2156:VectorToWorldSpace((v2164.slot + v2164.off) * v2152) * Vector3.new(1, u2131, 1)) * v2156.Rotation;
                local v2171 = v2164.part.Position - workspace.CurrentCamera.CFrame.Position;
                local v2172 = v2164.part.Position + (v2171.Magnitude > 0.01 and v2171.Unit or Vector3.new(0, 0, 0)) * 0.35;
                local v2173 = v2164.part.Size * 1.12;

                if not v2164.back then
                    local v2174 = FX2.Cube:Clone();
                    v2174.Anchored = true;
                    v2174.CanCollide = false;
                    v2174.CanQuery = false;
                    v2174.CanTouch = false;
                    v2174.CastShadow = false;
                    v2174.Size = Vector3.new(0.01, 0.01, 0.01);
                    v2174.Parent = Model3;
                    v2164.back = v2174;
                    v2164.back.Material = Enum.Material.Neon;
                    v2164.back.Color = Color3_fromRGB_ret10;
                    v2164.backPos = v2172;
                    v2164.backSize = Vector3.new(0.01, 0.01, 0.01);
                end;

                local v2175 = 1 - math.exp(-9 * p2138);
                v2164.backPos = v2164.backPos:Lerp(v2172, v2175);
                v2164.backSize = v2164.backSize:Lerp(v2173, v2175);
                v2164.back.Size = v2164.backSize;
                v2164.back.CFrame = CFrame.new(v2164.backPos) * v2156.Rotation;
                v2164.back.Transparency = v2164.part.Transparency;
                v2166 = i;
            end;
        end;

        Part.CFrame = v2156;

        if u2121 then
            u2121.CFrame = v2155;
        end;

        local v2176 = u2109 - 0.35;
        local v2177 = v2176 >= 0 and (v2176 < 0.6 and 2.2 * (1 - v2176 / 0.6) ^ 2) or 0;
        local v2178 = v2143 and 1 or math.max(1 - (u2109 - u2112) / 0.4, 0);
        PointLight.Brightness = (math.min(v2152, 1) * 0.8 * (1 + 0.3 * math.noise(u2109 * 3, u2134)) + 1.4 * v2177) * v2178;
        PointLight.Range = 9 + 3 * v2177;
        u2127 = u2127 + (u2117 and v2143 and (p2138 * 3 or 0) or 0);

        while u2127 >= 1 do
            u2127 = u2127 - 1;
            local v2179 = {
                born = u2109,
                life = Random_new_ret:NextNumber(1.2, 2),
                radius = Random_new_ret:NextNumber(2.6, 3.6),
                start = Random_new_ret:NextNumber(-2, 0),
                climb = Random_new_ret:NextNumber(4, 7),
                speed = Random_new_ret:NextNumber(0.5, 1),
                phase = Random_new_ret:NextNumber(0, 6.283185307179586)
            };
            table.insert(u2123, v2179);
        end;

        u2128 = u2128 + (u2117 and (v2143 and p2138 * 4.9) or 0);

        while u2128 >= 1 do
            u2128 = u2128 - 1;
            local v2180 = {
                nextGhost = 0
            };
            local v2181 = FX2.Cube:Clone();
            v2181.Anchored = true;
            v2181.CanCollide = false;
            v2181.CanQuery = false;
            v2181.CanTouch = false;
            v2181.CastShadow = false;
            v2181.Size = Vector3.new(0.01, 0.01, 0.01);
            v2181.Parent = Model;
            v2180.part = v2181;
            v2180.size = Random_new_ret:NextNumber(u2027[1], u2027[2]);
            v2180.born = u2109;
            v2180.ends = u2109 + Random_new_ret:NextNumber(u2026[1], u2026[2]);
            v2180.radius = Random_new_ret:NextNumber(u2028[1], u2028[2]);
            v2180.height = Random_new_ret:NextNumber(u2029[1], u2029[2]) + 1;
            v2180.angle = Random_new_ret:NextNumber(0, 6.283185307179586);
            v2180.speed = Random_new_ret:NextNumber(u2025[1], u2025[2]) * -1;
            v2180.bob = Random_new_ret:NextNumber(0, 6.283185307179586);
            v2180.surge = Random_new_ret:NextNumber(0.8, 2.2);
            v2180.burst = Random_new_ret:NextNumber() < 0.35;
            v2180.tumble = Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(2, 5);
            v2180.ghosts = {};
            table.insert(u2125, v2180);
        end;

        for i = #u2125, 1, -1 do
            local v2182 = u2125[i];
            local v2183 = v2182.ends - u2109;
            local v2184;

            if v2183 <= 0 then
                v2182.part:Destroy();
                v2184 = i;

                for _, v in ipairs(v2182.ghosts) do
                    v.part:Destroy();
                end;

                table.remove(u2125, v2184);
            else
                local v2185 = u2109 - v2182.born;
                local v2186 = v2182.angle + v2182.speed * v2185 + -0.6 / v2182.surge * (1 - math.cos(v2185 * v2182.surge + v2182.bob));
                local v2187 = v2182.height + math.sin(v2185 * 2.2 + v2182.bob) * 0.4;
                local math_min_ret = math.min(0.6, (v2182.ends - v2182.born) * 0.5);
                local v2188 = v2183 < math_min_ret and (TweenService:GetValue(1 - v2183 / math_min_ret, Enum.EasingStyle.Quad, Enum.EasingDirection.In) or 0) or 0;

                if v2182.burst and v2185 < 0.35 then
                    local v2189 = 1 - TweenService:GetValue(v2185 / 0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
                    v2188 = math.max(v2188, v2189);
                end;

                local v2190 = v2182.radius * (1 - v2188);
                local Position = v2155.Position;
                local v2191 = math.cos(v2186) * v2190;
                local v2192 = math.sin(v2186) * v2190;
                local v2193 = Position + Vector3.new(v2191, v2187 * (1 - v2188), v2192);
                local v2194 = v2182.tumble * v2185;
                v2182.part.CFrame = CFrame.new(v2193) * CFrame.Angles(v2194.X, v2194.Y, v2194.Z);
                local v2195 = v2185 < 0.12 and (TweenService:GetValue(v2185 / 0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out) or 1) or 1;

                if v2183 < 0.15 then
                    v2195 = (v2183 / 0.15) ^ 2;
                end;

                v2182.part.Size = Vector3.new(1, 1, 1) * math.max(v2182.size * v2195, 0.01);
                local v2196 = Color;

                if not v2182.dark then
                    v2182.dark = v2185 >= 0.15;
                    v2182.part.Color = Color3_fromRGB_ret9:Lerp(v2196, (math.min(v2185 / 0.15, 1)));
                end;

                local v2197 = v2185 < 0.1 and true or v2183 < 0.1;

                if v2182.flashing ~= v2197 then
                    v2182.flashing = v2197;

                    if v2197 then
                        v2182.baseMaterial = v2182.baseMaterial or v2182.part.Material;
                        v2182.part.Material = Enum.Material.Neon;
                    else
                        v2182.part.Material = v2182.baseMaterial or v2182.part.Material;
                        v2182.dark = false;
                    end;
                end;

                if v2197 then
                    v2182.part.Color = Color3_fromRGB_ret11;
                end;

                if u2109 >= v2182.nextGhost then
                    v2182.nextGhost = u2109 + 0.04;

                    if #v2182.ghosts >= 5 then
                        table.remove(v2182.ghosts, 1).part:Destroy();
                    end;

                    local v2198 = FX2.Cube:Clone();
                    v2198.Anchored = true;
                    v2198.CanCollide = false;
                    v2198.CanQuery = false;
                    v2198.CanTouch = false;
                    v2198.CastShadow = false;
                    v2198.Size = Vector3.new(0.01, 0.01, 0.01);
                    v2198.Parent = Model2;
                    v2198.Size = v2182.part.Size;
                    v2198.CFrame = v2182.part.CFrame;
                    v2198.Color = Color3_fromRGB_ret9;
                    table.insert(v2182.ghosts, {
                        part = v2198,
                        born = u2109,
                        size = v2182.part.Size
                    });
                end;

                v2184 = i;

                for i2 = #v2182.ghosts, 1, -1 do
                    local v2199 = v2182.ghosts[i2];
                    local v2200 = (u2109 - v2199.born) / 0.2;
                    local v2201;

                    if v2200 >= 1 then
                        v2199.part:Destroy();
                        table.remove(v2182.ghosts, i2);
                        v2201 = i2;
                    else
                        v2199.part.Color = Color3_fromRGB_ret9:Lerp(Color, (math.min(v2200 * 2, 1)));
                        v2199.part.Transparency = math.clamp((v2200 - 0.4) / 0.6, 0, 1);
                        v2199.part.Size = v2199.size * (1 - 0.3 * v2200);
                        v2201 = i2;
                    end;
                end;
            end;
        end;

        for i = #u2123, 1, -1 do
            local v2202 = u2123[i];
            local v2203 = u2109 - v2202.born;
            local v2204;

            if v2202.life <= v2203 then
                table.remove(u2123, i);
                v2204 = i;
            else
                local v2205 = v2202.phase + v2202.speed * v2203;
                local Position = (v2155 * cf(math.cos(v2205) * v2202.radius, v2202.start + v2202.climb * v2203 / v2202.life, math.sin(v2205) * v2202.radius)).Position;

                if v2202.last and (Position - v2202.last).Magnitude < 0.8 then
                    v2204 = i;
                else
                    v2202.last = Position;
                    local v2206 = Random_new_ret:NextNumber(0.25, 0.5) * (1 - 0.4 * v2203 / v2202.life);
                    local v2207 = FX2.Cube:Clone();
                    v2207.Anchored = true;
                    v2207.CanCollide = false;
                    v2207.CanQuery = false;
                    v2207.CanTouch = false;
                    v2207.CastShadow = false;
                    v2207.Size = Vector3.new(1, 1, 1) * v2206;
                    v2207.Parent = Model;
                    v2207.CFrame = CFrame.new(math.round(Position.X / 0.2) * 0.2, math.round(Position.Y / 0.2) * 0.2, math.round(Position.Z / 0.2) * 0.2);
                    local v2208 = {
                        part = v2207,
                        size = v2206,
                        born = u2109,
                        life = Random_new_ret:NextNumber(0.25, 0.45)
                    };
                    table.insert(u2124, v2208);
                    v2204 = i;
                end;
            end;
        end;

        for i = #u2124, 1, -1 do
            local v2209 = u2124[i];
            local v2210 = v2209.born + v2209.life - u2109;
            local v2211;

            if v2210 <= 0 then
                v2209.part:Destroy();
                table.remove(u2124, i);
                v2211 = i;
            else
                local v2212 = u2109 - v2209.born;
                local v2213 = Color;

                if not v2209.dark then
                    v2209.dark = v2212 >= 0.15;
                    v2209.part.Color = Color3_fromRGB_ret9:Lerp(v2213, (math.min(v2212 / 0.15, 1)));
                end;

                local v2214 = u2109 - v2209.born < 0.1 and true or v2210 < 0.1;

                if v2209.flashing ~= v2214 then
                    v2209.flashing = v2214;

                    if v2214 then
                        v2209.baseMaterial = v2209.baseMaterial or v2209.part.Material;
                        v2209.part.Material = Enum.Material.Neon;
                    else
                        v2209.part.Material = v2209.baseMaterial or v2209.part.Material;
                        v2209.dark = false;
                    end;
                end;

                if v2214 then
                    v2209.part.Color = Color3_fromRGB_ret11;
                end;

                if v2210 < 0.2 then
                    local v2215 = 1 - v2210 / 0.2;
                    v2209.part.Size = Vector3.new(1, 1, 1) * math.max(v2209.size * (1 - v2215 * v2215), 0.01);
                    v2211 = i;
                else
                    v2211 = i;
                end;
            end;
        end;

        if u2136 and (#u2122 == 0 and (#u2124 == 0 and (#u2123 == 0 and (#u2125 == 0 and (u2109 > u2112 + 0.5 and (u2137 or u2113.doneAt and u2109 > u2113.doneAt + 1.5)))))) then
            local v2216 = u2106;
            local v2217 = u2030[v2216];

            if not v2217 then
                return;
            end;

            u2030[v2216] = nil;
            v2217.con:Disconnect();
            v2217.run:Destroy();

            if v2217.hum then
                v2217.hum:Destroy();
            end;
        end;
    end);
end;

local u2218 = { { 7, 6.5, 1.25, true }, { 4, 2.75, 0.9 } };
local u2219 = { {
        name = "Left Arm",
        axis = "Y",
        from = -1,
        to = 1,
        start = 0.3,
        finish = 1
    }, {
        name = "Torso",
        axis = "X",
        from = -1,
        to = 1,
        start = 0.85,
        finish = 1.45
    }, {
        name = "Head",
        axis = "Y",
        from = -1,
        to = 1,
        start = 1.15,
        finish = 1.6,
        box = Vector3.new(1.5, 1.6, 1.5),
        shift = Vector3.new(0, 0.15, 0)
    }, {
        name = "Left Leg",
        axis = "Y",
        from = 1,
        to = -1,
        start = 1.2,
        finish = 1.8
    }, {
        name = "Right Arm",
        axis = "Y",
        from = 1,
        to = -1,
        start = 1.35,
        finish = 1.85
    }, {
        name = "Right Leg",
        axis = "Y",
        from = 1,
        to = -1,
        start = 1.4,
        finish = 1.95
    } };
local u2220 = {
    X = Vector3.new(1, 0, 0),
    Y = Vector3.new(0, 1, 0),
    Z = Vector3.new(0, 0, 1)
};
local u2221 = { { "X", 1 }, { "X", -1 }, { "Y", 1 }, { "Y", -1 }, { "Z", 1 }, { "Z", -1 } };

local function along(p2222, p2223) -- Line: 8569
    return p2223 == "X" and p2222.X or (p2223 == "Y" and p2222.Y or p2222.Z);
end;

local function onSurface(p2224, p2225, p2226, p2227) -- Line: 8573
    -- upvalues: u2221 (copy), Random_new_ret (copy)
    local v2228 = {
        X = p2224.X,
        Y = p2224.Y,
        Z = p2224.Z
    };
    local v2229 = {};
    local v2230 = 0;

    for i, v in ipairs(u2221) do
        local v2231 = v;
        local v2232 = 1;

        for i2, v2 in pairs(v2228) do
            if i2 ~= v2231[1] then
                v2232 = v2232 * v2;
            end;
        end;

        v2229[i] = v2232;
        v2230 = v2230 + v2232;
    end;

    for i = 1, 8 do
        local v2233 = Random_new_ret:NextNumber(0, v2230);
        local v2234 = u2221[#u2221];
        local _ = i;

        for i2, v in ipairs(v2229) do
            v2233 = v2233 - v;

            if v2233 <= 0 then
                v2234 = u2221[i2];
                break;
            end;
        end;

        local v2235 = {};

        for i2, v in pairs(v2228) do
            if i2 == v2234[1] then
                v2235[i2] = v2234[2] * v / 2;
            elseif i2 == p2225 then
                v2235[i2] = Random_new_ret:NextNumber(p2226, p2227) * v / 2;
            else
                v2235[i2] = Random_new_ret:NextNumber(-v / 2, v / 2);
            end;
        end;

        local v2236 = v2235[p2225] / (v2228[p2225] / 2);

        if p2226 - 0.001 <= v2236 and v2236 <= p2227 + 0.001 then
            local Vector3_new_ret = Vector3.new(v2234[1] == "X" and (v2234[2] or 0) or 0, v2234[1] == "Y" and (v2234[2] or 0) or 0, v2234[1] == "Z" and (v2234[2] or 0) or 0);

            return Vector3.new(v2235.X, v2235.Y, v2235.Z), Vector3_new_ret;
        end;
    end;
end;

local u2237 = {
    bigChance = 0.15,
    sink = 0.35,
    neon = 0.22,
    red = 0.2,
    glitch = 0.3,
    small = { 0.18, 0.4 },
    big = { 0.4, 0.6 }
};
local u2238 = {
    count = 26,
    time = 0.9,
    curve = 5,
    ghosts = 5,
    ghostLife = 0.22,
    life = { 0.4, 0.7 },
    size = { 0.35, 0.7 }
};
local u2239 = {
    cues = {
        shine = 80,
        ghosts = 120,
        strike = 137,
        touch = 138,
        waves = 150,
        orbit = 195,
        aura = 287,
        auraEnd = 450,
        arm = 494
    },
    shake = {
        touch = 4,
        body = 0.6,
        flame = 1.5,
        gap = 0.03,
        crater = 6,
        sword = 8,
        range = 30
    }
};
local u2240 = (u2239.cues.auraEnd - u2239.cues.aura) / 60;
local u2241 = {
    TIME = 3.6666666666666665,
    RATE = 7,
    RADIUS = { 2.2, 4 },
    HEIGHT = { -2.2, 2.2 },
    SPEED = { 4, 7.5 },
    SURGE = 1.2,
    LIFE = { 0.9, 1.6 },
    SIZE = { 0.18, 0.38 },
    BURST_CHANCE = 0.35,
    BURST = 0.25,
    DIVE = 0.35,
    GHOSTS = 5,
    GHOST_LIFE = 0.15,
    TILT = { 0.4, 1.2 },
    PRECESS = { 1.5, 3.5 }
};
local u2242 = {
    TRANSPARENCY = 0.35,
    DIST = 3.2,
    BACK = 1.5,
    OUT = 0.15,
    HOLD = 3,
    RETURN = 0.12,
    GLITCH = { 0.04, 0.09 },
    START = 0.12,
    PULSES = 2.5,
    PULSE_CURVE = 1.4,
    JUMP = 0.9,
    BIG_JUMP = { 1.4, 2.6 },
    BIG_CHANCE = 0.18,
    TEAR_CHANCE = 0.45,
    TEAR = { 0.3, 0.9 },
    LIMB_CHANCE = 0.3,
    PARTS = 60,
    RED = Color3.fromRGB(255, 40, 40)
};
u2242.COLORS = {
    u2242.RED,
    u2242.RED,
    u2242.RED,
    Color3.fromRGB(10, 10, 10)
};
local u2243 = { 0.7, 1.9 };

local function faded(p2244, p2245) -- Line: 8670
    local v2246 = {};

    for i, v in ipairs(p2244.Keypoints) do
        v2246[i] = NumberSequenceKeypoint.new(v.Time, v.Value + (1 - v.Value) * p2245, v.Envelope * (1 - p2245));
    end;

    return NumberSequence.new(v2246);
end;

local function spray(u2247, p2248) -- Line: 8678
    local v2249 = u2247:GetAttribute("EmitDelay") or 0;
    local v2250 = u2247:GetAttribute("EmitDuration") or 0;

    for i = 1, p2248 do
        task.delay(v2249 + (p2248 > 1 and (v2250 * (i - 1) / (p2248 - 1) or 0) or 0), function() -- Line: 8682
            -- upvalues: u2247 (copy)
            if u2247.Parent then
                u2247:Emit(1);
            end;
        end);
        local _ = i;
    end;
end;

function u2239.afterimage(p2251, p2252, p2253, p2254, p2255) -- Line: 8690
    -- upvalues: FX2 (copy), Color3_fromRGB_ret9 (copy)
    if p2254 <= #p2253 then
        table.remove(p2253, 1).part:Destroy();
    end;

    local v2256 = FX2.Cube:Clone();
    v2256.Anchored = true;
    v2256.CanCollide = false;
    v2256.CanQuery = false;
    v2256.CanTouch = false;
    v2256.CastShadow = false;
    v2256.Size = Vector3.new(0.01, 0.01, 0.01);
    v2256.Parent = p2251;
    v2256.Material = Enum.Material.Neon;
    v2256.Color = Color3_fromRGB_ret9;
    v2256.Size = p2252.Size;
    v2256.CFrame = p2252.CFrame;
    table.insert(p2253, {
        part = v2256,
        born = p2255,
        size = p2252.Size
    });
end;

function u2239.fadeImages(p2257, p2258, p2259, p2260) -- Line: 8702
    -- upvalues: Color3_fromRGB_ret9 (copy)
    for i = #p2257, 1, -1 do
        local v2261 = p2257[i];
        local v2262 = (p2259 - v2261.born) / p2258;
        local v2263;

        if v2262 >= 1 then
            v2261.part:Destroy();
            table.remove(p2257, i);
            v2263 = i;
        else
            v2261.part.Color = Color3_fromRGB_ret9:Lerp(p2260, (math.min(v2262 * 2, 1)));
            v2261.part.Transparency = math.clamp((v2262 - 0.4) / 0.6, 0, 1);
            v2261.part.Size = v2261.size * (1 - 0.3 * v2262);
            v2263 = i;
        end;
    end;
end;

function u2239.overlay(u2264, p2265, p2266) -- Line: 8717
    -- upvalues: u1722 (copy)
    local u2267 = u1722.show(0.6, p2265);

    if not u2267 then
        return;
    end;

    u2264[u2267] = true;
    task.delay(p2266, function() -- Line: 8723
        -- upvalues: u2264 (copy), u2267 (copy), u1722 (ref)
        if u2264[u2267] then
            u2264[u2267] = nil;
            u1722.hide(u2267, 0.6);
        end;
    end);
end;

function u2239.waves(p2268) -- Line: 8731
    -- upvalues: u2239 (copy)
    u2239.overlay(p2268, "Overlay2", 2.3333333333333335);
end;

function u2239.tint(p2269) -- Line: 8735
    -- upvalues: u2239 (copy), u2240 (copy)
    u2239.overlay(p2269, "Overlay", u2240);
end;

function u2239.shine(p2270, p2271) -- Line: 8739
    -- upvalues: glitchPlace (copy), FX2 (copy), RunService (copy), TweenService (copy), scaled (copy), Color3_new_ret2 (copy), faded (copy)
    local u2272 = glitchPlace(FX2.Shine, p2270, p2271);
    local Attachment = u2272:FindFirstChild("Attachment");
    local u2273 = {};

    for _, descendant in ipairs(u2272:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v2274 = {
                e = descendant,
                size = descendant.Size,
                clear = descendant.Transparency,
                color = descendant.Color
            };
            local v2275 = Attachment and descendant:IsDescendantOf(Attachment) and descendant.Brightness;
            v2274.bright = v2275;
            table.insert(u2273, v2274);
            descendant.Enabled = true;
        end;
    end;

    local u2276 = 0;
    local u2277 = nil;
    u2277 = RunService.PreRender:Connect(function(p2278) -- Line: 8752
        -- upvalues: u2272 (copy), u2277 (ref), u2276 (ref), TweenService (ref), u2273 (copy), scaled (ref), Color3_new_ret2 (ref), faded (ref)
        if not u2272.Parent then
            u2277:Disconnect();

            return;
        end;

        u2276 = u2276 + p2278;
        local v2279;

        if u2276 < 0.6666666666666666 then
            v2279 = 1 + 1 * TweenService:GetValue(u2276 / 0.6666666666666666, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        else
            v2279 = 2 * (1 + TweenService:GetValue(math.min((u2276 - 0.6666666666666666) / 0.4166666666666667, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
        end;

        local v2280 = math.clamp((v2279 - 1) / 3, 0, 1) * 0.35;
        local math_clamp_ret = math.clamp((u2276 - 1.0833333333333333) / 0.7, 0, 1);

        for _, v in ipairs(u2273) do
            v.e.Size = scaled(v.size, v2279);
            local v2281;

            if v.bright then
                v.e.Brightness = v.bright * (1 + (v2279 - 1) * 0.4);
                v2281 = v;
                local v2282 = {};

                for i, v2 in ipairs(v.color.Keypoints) do
                    v2282[i] = ColorSequenceKeypoint.new(v2.Time, v2.Value:Lerp(Color3_new_ret2, v2280));
                end;

                v2281.e.Color = ColorSequence.new(v2282);
            else
                v2281 = v;
            end;

            if math_clamp_ret > 0 then
                v2281.e.Transparency = faded(v2281.clear, math_clamp_ret);
            end;
        end;

        if math_clamp_ret >= 1 then
            u2277:Disconnect();

            for _, v in ipairs(u2273) do
                v.e.Enabled = false;
            end;

            task.delay(1, u2272.Destroy, u2272);
        end;
    end);
end;

local function rubble(p2283) -- Line: 8790
    -- upvalues: LocalPlayer (copy), toss (copy), u2243 (copy), Random_new_ret (copy)
    local v2284 = (LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode")) and 5 or 9;
    toss(p2283, 9, u2243[1], u2243[2], 25, 75, nil, 30, 3);

    for i = 1, v2284 do
        local v2285 = (i + Random_new_ret:NextNumber(-0.3, 0.3)) / v2284 * 3.141592653589793 * 2;
        local v2286 = u2243[1];
        local v2287 = u2243[2];
        local math_cos_ret = math.cos(v2285);
        local math_sin_ret = math.sin(v2285);
        toss(p2283, 1, v2286, v2287, 25, 55, (Vector3.new(math_cos_ret, 0, math_sin_ret) + p2283.Normal).Unit, 15, 3);
        local _ = i;
    end;
end;

local function impact(p2288, p2289) -- Line: 8799
    -- upvalues: groundColour (copy), Color3_new_ret (copy), rubble (copy)
    if p2289 then
        local Value = groundColour(p2289).Keypoints[1].Value;

        for i in pairs(p2288.emitters) do
            if i.Name == "Rocks" then
                i.Color = ColorSequence.new(Value, Value:Lerp(Color3_new_ret, 0.6));
                i.Brightness = 1;
                i.LightInfluence = 1;
            end;
        end;
    end;

    if p2289 then
        task.delay(0.15, rubble, p2289);
    end;
end;

function u2239.strike(p2290, p2291) -- Line: 8815
    -- upvalues: mapRay (copy), impact (copy), fireLightning (copy), CFrame2 (copy)
    local v2292 = mapRay(p2290.Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0));
    impact(fireLightning(CFrame2 + ((v2292 and v2292.Position or p2290.Position - Vector3.new(0, 3, 0)) - p2291.Debris.Position), 0, {
        source = p2291
    }), v2292);
end;

function u2239.cubeStrike(p2293) -- Line: 8821
    -- upvalues: impact (copy), fireLightning (copy), below (copy)
    impact(fireLightning(p2293, 0, {
        bolts = true
    }), below(p2293.Position, 20));
end;

function u2239.aura(p2294, u2295) -- Line: 8825
    -- upvalues: glitchPlace (copy), FX2 (copy), CFrame2 (copy), cf (copy), setOn (copy), RunService (copy), u2240 (copy), spray (copy), faded (copy)
    local u2296 = glitchPlace(FX2.PlayerAura.AoeAura, p2294, CFrame2);
    local Rotation = u2296.CFrame.Rotation;
    local Position = u2295.Position;
    u2296.CFrame = cf(Position) * Rotation;
    setOn(u2296, true);
    local u2297 = u2296:FindFirstChild("Main") and u2296.Main:FindFirstChild("fire");
    local u2298 = nil;
    local u2299 = 0;
    local u2300 = nil;
    u2300 = RunService.PreRender:Connect(function(p2301) -- Line: 8835
        -- upvalues: u2296 (copy), u2300 (ref), u2299 (ref), u2295 (copy), Position (ref), cf (ref), Rotation (copy), u2240 (ref), u2298 (ref), spray (ref), u2297 (copy), faded (ref)
        if not u2296.Parent then
            u2300:Disconnect();

            return;
        end;

        u2299 = u2299 + p2301;

        if u2295.Parent then
            Position = Position:Lerp(u2295.Position, 1 - math.exp(-6 * p2301));
            u2296.CFrame = cf(Position) * Rotation;
        end;

        local math_clamp_ret = math.clamp((u2299 - u2240) / 0.6, 0, 1);

        if u2299 < u2240 then
            return;
        end;

        if not u2298 then
            u2298 = {};

            for _, descendant in ipairs(u2296:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    local Attribute = descendant:GetAttribute("EmitCount");

                    if Attribute then
                        spray(descendant, Attribute);
                    end;

                    if u2297 and descendant:IsDescendantOf(u2297) then
                        u2298[descendant] = descendant.Transparency;
                    else
                        descendant.Enabled = false;
                    end;
                elseif descendant:IsA("Beam") or descendant:IsA("Trail") then
                    descendant.Enabled = false;
                end;
            end;
        end;

        for i, v in pairs(u2298) do
            i.Transparency = faded(v, math_clamp_ret);
        end;

        if math_clamp_ret >= 1 then
            u2300:Disconnect();

            for i in pairs(u2298) do
                i.Enabled = false;
            end;

            task.delay(3, u2296.Destroy, u2296);
        end;
    end);
end;

function u2239.orbit(p2302, u2303) -- Line: 8880
    -- upvalues: FX2 (copy), RunService (copy), u2241 (copy), Random_new_ret (copy), TweenService (copy), cf (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret11 (copy), u2239 (copy)
    local Color = FX2.Cube.Color;
    local Model = Instance.new("Model");
    Model.Name = "GlitchPlayerOrbit";
    FX2.Highlight:Clone().Parent = Model;
    Model.Parent = p2302;
    local Model2 = Instance.new("Model");
    Model2.Name = "GlitchOrbitAfterimages";
    Model2.Parent = p2302;
    local u2304 = {};
    local u2305 = 0;
    local u2306 = 0;
    local u2307 = nil;
    u2307 = RunService.PreRender:Connect(function(p2308) -- Line: 8886
        -- upvalues: Model (copy), u2303 (copy), u2307 (ref), Model2 (copy), u2306 (ref), u2241 (ref), u2305 (ref), u2304 (copy), FX2 (ref), Random_new_ret (ref), TweenService (ref), cf (ref), Color (copy), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret11 (ref), u2239 (ref)
        if not (Model.Parent and u2303.Parent) then
            u2307:Disconnect();
            Model:Destroy();
            Model2:Destroy();

            return;
        end;

        u2306 = u2306 + p2308;
        local v2309 = u2306 < u2241.TIME;
        u2305 = u2305 + (v2309 and p2308 * u2241.RATE or 0);

        while u2305 >= 1 do
            u2305 = u2305 - 1;
            local v2310 = {
                nextImage = 0
            };
            local v2311 = FX2.Cube:Clone();
            v2311.Anchored = true;
            v2311.CanCollide = false;
            v2311.CanQuery = false;
            v2311.CanTouch = false;
            v2311.CastShadow = false;
            v2311.Size = Vector3.new(0.01, 0.01, 0.01);
            v2311.Parent = Model;
            v2310.part = v2311;
            local SIZE = u2241.SIZE;

            if type(SIZE) == "table" then
                SIZE = Random_new_ret:NextNumber(SIZE[1], SIZE[2]) or SIZE;
            end;

            v2310.size = SIZE;
            v2310.born = u2306;
            local LIFE = u2241.LIFE;

            if type(LIFE) == "table" then
                LIFE = Random_new_ret:NextNumber(LIFE[1], LIFE[2]) or LIFE;
            end;

            v2310.ends = u2306 + LIFE;
            local RADIUS = u2241.RADIUS;

            if type(RADIUS) == "table" then
                RADIUS = Random_new_ret:NextNumber(RADIUS[1], RADIUS[2]) or RADIUS;
            end;

            v2310.radius = RADIUS;
            local HEIGHT = u2241.HEIGHT;

            if type(HEIGHT) == "table" then
                HEIGHT = Random_new_ret:NextNumber(HEIGHT[1], HEIGHT[2]) or HEIGHT;
            end;

            v2310.height = HEIGHT;
            v2310.angle = Random_new_ret:NextNumber(0, 6.283185307179586);
            local SPEED = u2241.SPEED;

            if type(SPEED) == "table" then
                SPEED = Random_new_ret:NextNumber(SPEED[1], SPEED[2]) or SPEED;
            end;

            v2310.speed = SPEED;
            v2310.surge = Random_new_ret:NextNumber(2, 4);
            v2310.phase = Random_new_ret:NextNumber(0, 6.283185307179586);
            v2310.burst = Random_new_ret:NextNumber() < u2241.BURST_CHANCE;
            v2310.tumble = Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(4, 9);
            v2310.images = {};
            local v2312 = Random_new_ret:NextNumber(0, 6.283185307179586);
            v2310.tiltAxis = CFrame.Angles(0, v2312, 0).LookVector;
            local TILT = u2241.TILT;

            if type(TILT) == "table" then
                TILT = Random_new_ret:NextNumber(TILT[1], TILT[2]) or TILT;
            end;

            v2310.tilt = TILT * (Random_new_ret:NextInteger(0, 1) * 2 - 1);
            local PRECESS = u2241.PRECESS;

            if type(PRECESS) == "table" then
                PRECESS = Random_new_ret:NextNumber(PRECESS[1], PRECESS[2]) or PRECESS;
            end;

            v2310.precess = PRECESS * (Random_new_ret:NextInteger(0, 1) * 2 - 1);
            table.insert(u2304, v2310);
        end;

        local Position = u2303.Position;

        for i = #u2304, 1, -1 do
            local v2313 = u2304[i];

            if not (v2309 or v2313.cut) then
                v2313.cut = true;
                local ends = v2313.ends;
                local v2314 = u2306 + Random_new_ret:NextNumber(0.15, u2241.DIVE + 0.1);
                v2313.ends = math.min(ends, v2314);
            end;

            local v2315 = v2313.ends - u2306;
            local v2316;

            if v2315 <= 0 then
                v2313.part:Destroy();
                v2316 = i;

                for _, v in ipairs(v2313.images) do
                    v.part:Destroy();
                end;

                table.remove(u2304, v2316);
            else
                local v2317 = u2306 - v2313.born;
                local v2318 = v2313.angle + (v2313.speed * v2317 + u2241.SURGE / v2313.surge * (1 - math.cos(v2317 * v2313.surge + v2313.phase))) * -1;
                local math_min_ret = math.min(u2241.DIVE, (v2313.ends - v2313.born) * 0.5);
                local v2319 = v2315 < math_min_ret and (TweenService:GetValue(1 - v2315 / math_min_ret, Enum.EasingStyle.Quad, Enum.EasingDirection.In) or 0) or 0;

                if v2313.burst and v2317 < u2241.BURST then
                    local v2320 = 1 - TweenService:GetValue(v2317 / u2241.BURST, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
                    v2319 = math.max(v2319, v2320);
                end;

                local v2321 = v2313.radius * (1 - v2319);
                local v2322 = math.cos(v2318) * v2321;
                local v2323 = math.sin(v2317 * 3 + v2313.phase) * 0.25;
                local v2324 = math.sin(v2318) * v2321;
                local Vector3_new_ret = Vector3.new(v2322, v2323, v2324);
                local v2325 = CFrame.Angles(0, v2313.precess * v2317, 0) * CFrame.fromAxisAngle(v2313.tiltAxis, v2313.tilt + math.sin(v2317 * 2 + v2313.phase) * 0.3);
                local v2326 = v2313.tumble * v2317;
                v2313.part.CFrame = cf(Position + Vector3.new(0, v2313.height * 0.5 * (1 - v2319), 0) + v2325:VectorToWorldSpace(Vector3_new_ret)) * CFrame.Angles(v2326.X, v2326.Y, v2326.Z);
                local v2327 = v2317 < 0.1 and (TweenService:GetValue(v2317 / 0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out) or 1) or 1;

                if v2315 < 0.12 then
                    v2327 = (v2315 / 0.12) ^ 2;
                end;

                v2313.part.Size = Vector3.new(1, 1, 1) * math.max(v2313.size * v2327, 0.01);
                local v2328 = Color;

                if not v2313.dark then
                    v2313.dark = v2317 >= 0.15;
                    v2313.part.Color = Color3_fromRGB_ret9:Lerp(v2328, (math.min(v2317 / 0.15, 1)));
                end;

                local v2329 = v2317 < 0.1 and true or v2315 < 0.1;

                if v2313.flashing ~= v2329 then
                    v2313.flashing = v2329;

                    if v2329 then
                        v2313.baseMaterial = v2313.baseMaterial or v2313.part.Material;
                        v2313.part.Material = Enum.Material.Neon;
                    else
                        v2313.part.Material = v2313.baseMaterial or v2313.part.Material;
                        v2313.dark = false;
                    end;
                end;

                if v2329 then
                    v2313.part.Color = Color3_fromRGB_ret11;
                end;

                if u2306 >= v2313.nextImage then
                    v2313.nextImage = u2306 + u2241.GHOST_LIFE / u2241.GHOSTS;
                    u2239.afterimage(Model2, v2313.part, v2313.images, u2241.GHOSTS, u2306);
                end;

                u2239.fadeImages(v2313.images, u2241.GHOST_LIFE, u2306, Color);
                v2316 = i;
            end;
        end;

        if not v2309 and #u2304 == 0 then
            u2307:Disconnect();
            Model:Destroy();
            Model2:Destroy();
        end;
    end);
end;

local function ghostParts(p2330, p2331) -- Line: 8967
    -- upvalues: u2242 (copy)
    local v2332 = {};

    for i, v in ipairs(p2330) do
        local Archivable = v.Archivable;
        v.Archivable = true;
        local v2333 = v:Clone();
        v.Archivable = Archivable;

        for _, child in ipairs(v2333:GetChildren()) do
            if child:IsA("SpecialMesh") then
                child:ClearAllChildren();
                child.TextureId = "";
                child.VertexColor = Vector3.new(1, 1, 1);
            elseif not child:IsA("DataModelMesh") then
                child:Destroy();
            end;
        end;

        for _, v2 in ipairs(v2333:GetTags()) do
            v2333:RemoveTag(v2);
        end;

        if v2333:IsA("MeshPart") then
            v2333.TextureID = "";
        end;

        v2333.Anchored = true;
        v2333.CanCollide = false;
        v2333.CanQuery = false;
        v2333.CanTouch = false;
        v2333.CastShadow = false;
        v2333.Material = Enum.Material.Neon;
        v2333.Color = u2242.RED;
        v2333.Transparency = 1;
        v2333.Parent = p2331;
        v2332[i] = v2333;
    end;

    return v2332;
end;

function u2239.ghosts(p2334, u2335, u2336) -- Line: 9003
    -- upvalues: u2242 (copy), ghostParts (copy), RunService (copy), TweenService (copy), Random_new_ret (copy), cf (copy)
    local u2337 = {};

    for _, descendant in ipairs(u2335:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Transparency < 1 and #u2337 < u2242.PARTS) then
            table.insert(u2337, descendant);
        end;
    end;

    if #u2337 == 0 then
        return;
    end;

    local CFrame3 = u2336.CFrame;
    local Folder = Instance.new("Folder");
    Folder.Name = "GlitchGhosts";
    local u2338 = {};

    for _, v in ipairs({ -1, 1 }) do
        local Model = Instance.new("Model");
        Model.Name = "GlitchGhost";
        local v2339 = {
            jump = Vector3.new(0, 0, 0),
            next = 0,
            spot = CFrame3 + CFrame3.RightVector * v * u2242.DIST - CFrame3.LookVector * u2242.BACK,
            parts = ghostParts(u2337, Model),
            frames = {},
            limbs = {}
        };

        for i, v2 in ipairs(u2337) do
            v2339.frames[i] = v2.CFrame;
        end;

        Model.Parent = Folder;
        table.insert(u2338, v2339);
    end;

    Folder.Parent = p2334;
    local u2340 = {};
    local u2341 = 0;
    local u2342 = nil;
    u2342 = RunService.PreRender:Connect(function(p2343) -- Line: 9031
        -- upvalues: Folder (copy), u2336 (copy), u2342 (ref), u2341 (ref), u2242 (ref), TweenService (ref), u2337 (copy), u2340 (copy), u2335 (copy), u2338 (copy), Random_new_ret (ref), CFrame3 (copy), cf (ref)
        if not (Folder.Parent and u2336.Parent) then
            u2342:Disconnect();
            Folder:Destroy();

            return;
        end;

        u2341 = u2341 + p2343;

        if u2341 >= u2242.HOLD + u2242.RETURN then
            u2342:Disconnect();
            Folder:Destroy();

            return;
        end;

        local math_clamp_ret = math.clamp(u2341 / u2242.HOLD, 0, 1);
        local v2344 = math_clamp_ret * 0.75 + 0.25;
        local v2345;

        if u2341 < u2242.OUT then
            v2345 = u2242.START * TweenService:GetValue(u2341 / u2242.OUT, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
        elseif u2341 < u2242.HOLD then
            local v2346 = math.cos(6.283185307179586 * u2242.PULSES * ((u2341 - u2242.OUT) / (u2242.HOLD - u2242.OUT)) ^ u2242.PULSE_CURVE) * 0.5 + 0.5;
            v2345 = (u2242.START + (1 - u2242.START) * math_clamp_ret) * v2346;
        else
            v2345 = 1 - TweenService:GetValue(math.min((u2341 - u2242.HOLD) / u2242.RETURN, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        end;

        local v2347 = {};

        for i, v in ipairs(u2337) do
            if not u2340[i] then
                if v:IsDescendantOf(u2335) then
                    v2347[i] = u2336.CFrame:ToObjectSpace(v.CFrame);
                else
                    u2340[i] = true;
                    local v2348 = i;

                    for _, v2 in ipairs(u2338) do
                        v2.parts[v2348].Transparency = 1;
                    end;
                end;
            end;
        end;

        for _, v in ipairs(u2338) do
            local v2349;

            if u2341 >= v.next then
                local GLITCH = u2242.GLITCH;

                if type(GLITCH) == "table" then
                    GLITCH = Random_new_ret:NextNumber(GLITCH[1], GLITCH[2]) or GLITCH;
                end;

                v.next = u2341 + GLITCH / (v2344 * 0.8 + 0.6);
                local v2350 = Random_new_ret:NextNumber();
                local v2351 = Random_new_ret:NextNumber(0, 6.283185307179586);
                local math_cos_ret = math.cos(v2351);
                local math_sin_ret = math.sin(v2351);
                local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
                local v2352;

                if v2350 < u2242.BIG_CHANCE * v2344 then
                    local BIG_JUMP = u2242.BIG_JUMP;

                    if type(BIG_JUMP) == "table" then
                        BIG_JUMP = Random_new_ret:NextNumber(BIG_JUMP[1], BIG_JUMP[2]) or BIG_JUMP;
                    end;

                    v2352 = Vector3_new_ret * BIG_JUMP or (v2350 < 0.6 and (Vector3_new_ret * Random_new_ret:NextNumber(0.2, u2242.JUMP) * v2344 or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0));
                else
                    v2352 = v2350 < 0.6 and (Vector3_new_ret * Random_new_ret:NextNumber(0.2, u2242.JUMP) * v2344 or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
                end;

                v.jump = v2352;
                v.tear = nil;

                if Random_new_ret:NextNumber() < u2242.TEAR_CHANCE * v2344 then
                    local v2353 = Random_new_ret:NextNumber(-2.5, 2);
                    local v2354 = {
                        lo = v2353 - Random_new_ret:NextNumber(0.3, 0.9),
                        hi = v2353 + Random_new_ret:NextNumber(0.3, 0.9)
                    };
                    local RightVector = v.spot.RightVector;
                    local TEAR = u2242.TEAR;

                    if type(TEAR) == "table" then
                        TEAR = Random_new_ret:NextNumber(TEAR[1], TEAR[2]) or TEAR;
                    end;

                    v2354.off = RightVector * TEAR * (Random_new_ret:NextInteger(0, 1) * 2 - 1);
                    v.tear = v2354;
                end;

                v.limbs = {};

                if Random_new_ret:NextNumber() < u2242.LIMB_CHANCE * v2344 then
                    v2349 = v;

                    for i = 1, Random_new_ret:NextInteger(1, 3) do
                        local limbs = v2349.limbs;
                        local v2355 = Random_new_ret:NextInteger(1, #u2337);
                        local v2356 = Random_new_ret:NextNumber(-0.6, 0.6);
                        local v2357 = Random_new_ret:NextNumber(-0.3, 0.3);
                        limbs[v2355] = Vector3.new(v2356, v2357, Random_new_ret:NextNumber(-0.6, 0.6));
                        local _ = i;
                    end;
                else
                    v2349 = v;
                end;

                local v2358 = u2242.COLORS[Random_new_ret:NextInteger(1, #u2242.COLORS)];

                if v2358 ~= v2349.colour then
                    v2349.colour = v2358;

                    for _, v2 in ipairs(v2349.parts) do
                        v2.Color = v2358;
                    end;
                end;
            else
                v2349 = v;
            end;

            local v2359 = u2336.Position:Lerp(v2349.spot.Position, (math.clamp(v2345, 0, 1.2))) + v2349.jump * v2345;
            local v2360 = v2349.spot.Position.Y + (u2336.Position.Y - CFrame3.Position.Y) * (1 - math.clamp(v2345, 0, 1));
            local v2361 = cf(v2359.X, v2360, v2359.Z) * v2349.spot.Rotation;

            for i, v2 in pairs(v2347) do
                local v2362 = v2361 * v2;

                if v2349.tear and (v2.Position.Y >= v2349.tear.lo and v2.Position.Y <= v2349.tear.hi) then
                    v2362 = v2362 + v2349.tear.off * v2345;
                end;

                if v2349.limbs[i] then
                    v2362 = v2362 + v2349.limbs[i] * v2345;
                end;

                v2349.frames[i] = v2362;
            end;

            workspace:BulkMoveTo(v2349.parts, v2349.frames, Enum.BulkMoveMode.FireCFrameChanged);
            local v2363 = v2345 <= 0.02 and true or Random_new_ret:NextNumber() < 0.1;

            if v2349.hidden ~= v2363 then
                v2349.hidden = v2363;

                for i, v2 in ipairs(v2349.parts) do
                    v2.Transparency = (v2363 or u2340[i]) and 1 or u2242.TRANSPARENCY;
                end;
            end;
        end;
    end);
end;

function u2239.arm(p2364, p2365, p2366) -- Line: 9118
    -- upvalues: u2239 (copy), FX2 (copy), glitchPlace (copy), CFrame2 (copy), spray (copy), RunService (copy)
    u2239.strike(p2366, FX2.PlayerAura.End);
    local u2367 = p2365:FindFirstChild("Right Arm");

    if not u2367 then
        return;
    end;

    local u2368 = glitchPlace(FX2.PlayerAura["Right Arm"], p2364, CFrame2);
    u2368.CFrame = u2367.CFrame;

    for _, descendant in ipairs(u2368:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            spray(descendant, descendant:GetAttribute("EmitCount") or 1);
        end;
    end;

    local u2369 = RunService.PreRender:Connect(function() -- Line: 9131
        -- upvalues: u2367 (copy), u2368 (copy)
        if u2367.Parent and u2368.Parent then
            u2368.CFrame = u2367.CFrame;
        end;
    end);
    task.delay(4, function() -- Line: 9136
        -- upvalues: u2369 (copy), u2368 (copy)
        u2369:Disconnect();
        u2368:Destroy();
    end);
end;

function u7.Takeover(u2370) -- Line: 9143
    -- upvalues: u1722 (copy), LocalPlayer (copy), Infection (copy), u2219 (copy), u2238 (copy), shake (copy), u2239 (copy), mapRay (copy), u2218 (copy), ring (copy), FX2 (copy), Random_new_ret (copy), onSurface (copy), cf (copy), RunService (copy), u2220 (copy), u2237 (copy), Color3_fromRGB_ret9 (copy), u2031 (copy), TweenService (copy), tween (copy), destroyIn (copy), Color3_fromRGB_ret11 (copy)
    local Char = u2370.Char;
    local u2371;

    if Char then
        u2371 = Char:FindFirstChild("HumanoidRootPart");
    else
        u2371 = Char;
    end;

    if u2371 and u2370.Born then
        u1722.grab(Char, u2371, u2370.Born);

        if Char == LocalPlayer.Character and u2370.Sword then
            u1722.hud(Char, u2370.Born + u2370.Sword);
        end;
    end;

    if not u2371 or (workspace.CurrentCamera.CFrame.Position - u2371.Position).Magnitude > 300 then
        return;
    end;

    local u2372 = u2370.Start or 0;
    local u2373 = (u2370.Snap or u2372 + 1.95) - u2372;
    local u2374 = (u2370.Sword or u2372 + 3.3) - u2372;
    local u2375 = u2373 + 0.9;
    local u2376 = u2374 - 0.9;
    local u2377 = u2376 + 0.7;
    local u2378 = math.max(u2374, u2375 + 0.6) + 0.5;
    local u2379 = (u2370.Born and (workspace:GetServerTimeNow() - u2370.Born or 0) or 0) - u2372;

    if u2378 <= u2379 then
        return;
    end;

    local Color = Infection.Cubes.Cube.Color;
    local u2380 = {};
    local Model = Instance.new("Model");
    Model.Name = "GlitchTakeover";
    Infection.Cubes.Highlight:Clone().Parent = Model;
    Model.Parent = workspace.Thrown;
    u2380[1] = Model;
    local Model2 = Instance.new("Model");
    Model2.Name = "GlitchTakeover";
    Infection.Cubes.Highlight:Clone().Parent = Model2;
    Model2.Parent = workspace.Thrown;
    u2380[2] = Model2;
    local Model3 = Instance.new("Model");
    Model3.Name = "GlitchTakeover";
    Infection.Cubes.Highlight:Clone().Parent = Model3;
    Model3.Parent = workspace.Thrown;
    u2380[3] = Model3;
    local Model4 = Instance.new("Model");
    Model4.Name = "GlitchTakeover";
    Infection.Cubes.Highlight:Clone().Parent = Model4;
    Model4.Parent = workspace.Thrown;
    u2380[4] = Model4;
    local Model5 = Instance.new("Model");
    Model5.Name = "GlitchTakeover";
    Infection.Cubes.Highlight:Clone().Parent = Model5;
    Model5.Parent = workspace.Thrown;
    u2380[5] = Model5;
    local Model6 = Instance.new("Model");
    Model6.Name = "GlitchTakeover";
    Infection.Cubes.Highlight:Clone().Parent = Model6;
    Model6.Parent = workspace.Thrown;
    u2380[6] = Model6;
    local Model7 = Instance.new("Model");
    Model7.Name = "GlitchTakeoverBits";
    Infection.Cubes.Highlight:Clone().Parent = Model7;
    Model7.Parent = workspace.Thrown;
    local u2381 = {};
    local u2382 = {};

    for _, v in ipairs(u2219) do
        local v2383 = Char:FindFirstChild(v.name);
        u2381[v.name] = v2383;

        if v2383 then
            local v2384 = v.box or v2383.Size;
            local v2385 = {
                carry = 0,
                s = v,
                part = v2383,
                box = v2384,
                shift = v.shift or Vector3.new(0, 0, 0)
            };
            local axis = v.axis;
            v2385.half = (axis == "X" and v2384.X or (axis == "Y" and v2384.Y or v2384.Z)) / 2;
            v2385.area = 2 * (v2384.X * v2384.Y + v2384.Y * v2384.Z + v2384.X * v2384.Z);
            table.insert(u2382, v2385);
        end;
    end;

    local u2386 = u2381["Left Arm"];
    local u2387 = nil;
    local u2388 = nil;
    local u2389 = {};
    local u2390 = {};
    local u2391 = {};
    local u2392 = {};
    local u2393 = {};
    local u2394 = 0;
    local u2395 = u2379 > 1 and u2238.count or 0;
    local u2396 = 0;
    local u2397 = 0;
    local u2398 = 0;
    local u2399 = false;
    local u2400 = false;
    local u2401 = u2373 + 0.2 < u2379;
    local u2402 = nil;
    local Folder = Instance.new("Folder");
    Folder.Name = "GlitchTakeoverFx";
    Folder.Parent = workspace.Thrown;
    local Model8 = Instance.new("Model");
    Model8.Name = "GlitchTakeoverAfterimages";
    Model8.Parent = Folder;
    local u2403 = {};
    local u2404 = {};
    local u2405 = 0;
    local u2406 = Char:FindFirstChildOfClass("Humanoid");
    local u2407 = u2381.Torso or u2371;

    local function cue(p2408, p2409) -- Line: 9198
        -- upvalues: u2372 (copy), u2379 (ref), u2404 (copy)
        local v2410 = p2408 / 60 - u2372;

        if u2379 <= v2410 + 0.25 then
            table.insert(u2404, {
                at = v2410,
                play = p2409
            });
        end;
    end;

    local function bump(p2411) -- Line: 9205
        -- upvalues: shake (ref), Char (copy), u2371 (copy), u2239 (ref)
        shake({
            char = Char
        }, p2411, u2371.Position, u2239.shake.range);
    end;

    local function clearFx() -- Line: 9209
        -- upvalues: u2404 (copy), u2395 (ref), u2238 (ref), u2403 (copy), u1722 (ref), u2393 (copy), Folder (copy)
        table.clear(u2404);
        u2395 = u2238.count;

        for i in pairs(u2403) do
            u1722.hide(i, 0.2);
        end;

        table.clear(u2403);

        for _, v in ipairs(u2393) do
            v.part:Destroy();
        end;

        table.clear(u2393);
        Folder:Destroy();
    end;

    local function findBlade() -- Line: 9223
        -- upvalues: u2388 (ref), Char (copy), u2387 (ref)
        if not (u2388 and u2388.Parent) then
            local v2412 = Char:FindFirstChild("#VIRABLADES");

            if v2412 then
                v2412 = v2412:FindFirstChild("Right");
            end;

            u2387 = v2412;
            local v2413 = u2387 and u2387:FindFirstChild("Blade1");
            u2388 = v2413;
        end;

        return u2388;
    end;

    local function cubeAt() -- Line: 9232
        -- upvalues: u2370 (copy), u2371 (copy)
        local Cube = u2370.Cube;

        if typeof(Cube) == "Instance" and Cube.Parent then
            return Cube.CFrame;
        end;

        return typeof(u2370.From) == "CFrame" and u2370.From or u2371.CFrame;
    end;

    local function u2415() -- Line: 9240
        -- upvalues: Char (copy), u2371 (copy), mapRay (ref), u2218 (ref), ring (ref), u2239 (ref), shake (ref)
        local v2414 = mapRay((Char:FindFirstChild("Torso") or u2371).Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -20, 0));

        for _, v in ipairs(u2218) do
            ring(v2414, v[1], v[2], v[3], v[4]);
        end;

        shake({
            char = Char
        }, u2239.shake.crater, u2371.Position, u2239.shake.range);
    end;

    local function finish() -- Line: 9249
        -- upvalues: u2402 (ref), u2380 (copy), Model7 (copy), Folder (copy)
        u2402:Disconnect();

        for _, v in ipairs(u2380) do
            v:Destroy();
        end;

        Model7:Destroy();
        task.delay(6, Folder.Destroy, Folder);
    end;

    local function v2417() -- Line: 9258
        -- upvalues: u2239 (ref), Folder (copy), u2370 (copy), u2371 (copy)
        local shine = u2239.shine;
        local Cube = u2370.Cube;
        local v2416;

        if typeof(Cube) == "Instance" and Cube.Parent then
            v2416 = Cube.CFrame;
        else
            v2416 = typeof(u2370.From) == "CFrame" and u2370.From or u2371.CFrame;
        end;

        shine(Folder, v2416);
    end;

    local v2418 = u2239.cues.shine / 60 - u2372;

    if u2379 <= v2418 + 0.25 then
        table.insert(u2404, {
            at = v2418,
            play = v2417
        });
    end;

    local function v2419() -- Line: 9261
        -- upvalues: u2239 (ref), Folder (copy), Char (copy), u2371 (copy)
        u2239.ghosts(Folder, Char, u2371);
    end;

    local v2420 = u2239.cues.ghosts / 60 - u2372;

    if u2379 <= v2420 + 0.25 then
        table.insert(u2404, {
            at = v2420,
            play = v2419
        });
    end;

    local function v2422() -- Line: 9264
        -- upvalues: u2239 (ref), u2370 (copy), u2371 (copy)
        local cubeStrike = u2239.cubeStrike;
        local Cube = u2370.Cube;
        local v2421;

        if typeof(Cube) == "Instance" and Cube.Parent then
            v2421 = Cube.CFrame;
        else
            v2421 = typeof(u2370.From) == "CFrame" and u2370.From or u2371.CFrame;
        end;

        cubeStrike(v2421);
    end;

    local v2423 = u2239.cues.strike / 60 - u2372;

    if u2379 <= v2423 + 0.25 then
        table.insert(u2404, {
            at = v2423,
            play = v2422
        });
    end;

    local function v2424() -- Line: 9267
        -- upvalues: u2239 (ref), shake (ref), Char (copy), u2371 (copy)
        shake({
            char = Char
        }, u2239.shake.touch, u2371.Position, u2239.shake.range);
    end;

    local v2425 = u2239.cues.touch / 60 - u2372;

    if u2379 <= v2425 + 0.25 then
        table.insert(u2404, {
            at = v2425,
            play = v2424
        });
    end;

    local function v2426() -- Line: 9270
        -- upvalues: u2239 (ref), Folder (copy), u2407 (copy)
        u2239.orbit(Folder, u2407);
    end;

    local v2427 = u2239.cues.orbit / 60 - u2372;

    if u2379 <= v2427 + 0.25 then
        table.insert(u2404, {
            at = v2427,
            play = v2426
        });
    end;

    local function v2428() -- Line: 9273
        -- upvalues: u2239 (ref), u2371 (copy), FX2 (ref), Folder (copy), u2407 (copy)
        u2239.strike(u2371, FX2.Lightning);
        u2239.aura(Folder, u2407);
    end;

    local v2429 = u2239.cues.aura / 60 - u2372;

    if u2379 <= v2429 + 0.25 then
        table.insert(u2404, {
            at = v2429,
            play = v2428
        });
    end;

    local function v2430() -- Line: 9277
        -- upvalues: u2239 (ref), shake (ref), Char (copy), u2371 (copy), Folder (copy)
        shake({
            char = Char
        }, u2239.shake.sword, u2371.Position, u2239.shake.range);
        u2239.arm(Folder, Char, u2371);
    end;

    local v2431 = u2239.cues.arm / 60 - u2372;

    if u2379 <= v2431 + 0.25 then
        table.insert(u2404, {
            at = v2431,
            play = v2430
        });
    end;

    if Char == LocalPlayer.Character then
        local function v2432() -- Line: 9282
            -- upvalues: u2239 (ref), u2403 (copy)
            u2239.waves(u2403);
        end;

        local v2433 = u2239.cues.waves / 60 - u2372;

        if u2379 <= v2433 + 0.25 then
            table.insert(u2404, {
                at = v2433,
                play = v2432
            });
        end;

        local function v2434() -- Line: 9285
            -- upvalues: u2239 (ref), u2403 (copy)
            u2239.tint(u2403);
        end;

        local v2435 = u2239.cues.aura / 60 - u2372;

        if u2379 <= v2435 + 0.25 then
            table.insert(u2404, {
                at = v2435,
                play = v2434
            });
        end;
    end;

    local function nextGroup() -- Line: 9290
        -- upvalues: u2396 (ref), u2380 (copy)
        u2396 = u2396 % 6 + 1;

        return u2380[u2396];
    end;

    local function absorb() -- Line: 9295
        -- upvalues: u2400 (ref), u2379 (ref), u2386 (copy), u2370 (copy), u2371 (copy), Random_new_ret (ref), onSurface (ref), cf (ref), Model7 (copy), Infection (ref), u2390 (copy)
        u2400 = true;

        if u2379 >= 0.3 or not u2386 then
            return;
        end;

        local Cube = u2370.Cube;
        local v2436;

        if typeof(Cube) == "Instance" and Cube.Parent then
            v2436 = Cube.CFrame;
        else
            v2436 = typeof(u2370.From) == "CFrame" and u2370.From or u2371.CFrame;
        end;

        for i = 1, 18 do
            local v2437 = Random_new_ret:NextNumber(0.35, 0.8);
            local v2438 = onSurface(u2386.Size, "Y", -1, -0.4) or Vector3.new(0, -1, 0);
            local Position = (v2436 * cf(Random_new_ret:NextNumber(-1.7, 1.7), Random_new_ret:NextNumber(-1.7, 1.7), Random_new_ret:NextNumber(-1.7, 1.7))).Position;
            local v2439 = Infection.Cubes.Cube:Clone();
            v2439.Anchored = true;
            v2439.CanCollide = false;
            v2439.CanQuery = false;
            v2439.CanTouch = false;
            v2439.CastShadow = false;
            v2439.Size = Vector3.new(1, 1, 1) * v2437;
            v2439.Parent = Model7;
            v2439.CFrame = CFrame.new(math.round(Position.X / 0.2) * 0.2, math.round(Position.Y / 0.2) * 0.2, math.round(Position.Z / 0.2) * 0.2);
            local v2440 = {
                next = 0,
                absorb = true,
                part = v2439,
                size = v2437,
                start = Position,
                body = u2386,
                spot = v2438,
                born = u2379 + Random_new_ret:NextNumber(0, 0.12),
                life = Random_new_ret:NextNumber(0.25, 0.45)
            };
            table.insert(u2390, v2440);
            local _ = i;
        end;
    end;

    u2402 = RunService.PreRender:Connect(function(p2441) -- Line: 9311
        -- upvalues: Char (copy), u2371 (copy), u2389 (copy), u2390 (copy), u2391 (copy), u2392 (copy), clearFx (copy), finish (copy), u2379 (ref), Folder (copy), u2406 (copy), u2404 (copy), u2400 (ref), absorb (copy), u2401 (ref), u2373 (copy), u2415 (copy), u2376 (copy), u2374 (copy), u2375 (copy), u2372 (copy), u2239 (ref), u2405 (ref), shake (ref), u2382 (copy), Model7 (copy), Infection (ref), u2220 (ref), cf (ref), Random_new_ret (ref), onSurface (ref), u2237 (ref), u2396 (ref), u2380 (copy), Color3_fromRGB_ret9 (ref), u2377 (copy), u2388 (ref), u2387 (ref), u2397 (ref), u2398 (ref), u2381 (copy), u2031 (ref), TweenService (ref), Color (copy), u2399 (ref), tween (ref), destroyIn (ref), u2395 (ref), u2238 (ref), u2394 (ref), u2393 (copy), u2370 (copy), Color3_fromRGB_ret11 (ref), Model8 (copy), u2378 (copy)
        if not (Char.Parent and u2371.Parent) then
            for _, v in ipairs({
                u2389,
                u2390,
                u2391,
                u2392
            }) do
                for _, v2 in ipairs(v) do
                    v2.part:Destroy();
                end;
            end;

            clearFx();
            finish();

            return;
        end;

        u2379 = u2379 + p2441;

        if Folder.Parent and (u2406 and u2406.Health <= 0) then
            clearFx();
        end;

        for i = #u2404, 1, -1 do
            local v2442;

            if u2379 >= u2404[i].at then
                task.spawn(table.remove(u2404, i).play);
                v2442 = i;
            else
                v2442 = i;
            end;
        end;

        if not u2400 and u2379 >= 0 then
            absorb();
        end;

        if not u2401 and u2373 <= u2379 then
            u2401 = true;
            u2415();
        end;

        local spawner = Char:FindFirstChild("spawner");

        if spawner and (spawner:IsA("Highlight") and spawner.Enabled) then
            spawner.Enabled = false;
        end;

        local v2443;

        if u2376 <= u2379 then
            v2443 = u2379 < u2374;
        else
            v2443 = false;
        end;

        local math_clamp_ret = math.clamp((u2379 - u2375) / 0.6, 0, 1);
        local v2444 = (u2379 + u2372 - u2239.cues.aura / 60) / ((u2239.cues.auraEnd - u2239.cues.aura) / 60);

        if u2405 <= u2379 and (v2444 < 1 and Folder.Parent) then
            u2405 = u2379 + u2239.shake.gap;
            shake({
                char = Char
            }, u2239.shake.body + (u2239.shake.flame - u2239.shake.body) * math.max(v2444, 0), u2371.Position, u2239.shake.range);
        end;

        for _, v in ipairs(u2382) do
            local s = v.s;
            local math_clamp_ret2 = math.clamp((u2379 - s.start) / (s.finish - s.start), 0, 1);
            local v2445 = s.from + (s.to - s.from) * math_clamp_ret2;
            local v2446 = s.from + (s.to - s.from) * math_clamp_ret;
            local math_min_ret = math.min(v2446, v2445);
            local math_max_ret = math.max(v2446, v2445);

            if math_clamp_ret2 > 0 and (math_clamp_ret < 1 and (math_min_ret < math_max_ret and v.part.Parent)) then
                local shell = v.shell;

                if not shell then
                    shell = Infection.Cubes.Cube:Clone();
                    shell.Anchored = true;
                    shell.CanCollide = false;
                    shell.CanQuery = false;
                    shell.CanTouch = false;
                    shell.CastShadow = false;
                    shell.Size = Vector3.new(0.01, 0.01, 0.01);
                    shell.Parent = Model7;
                end;

                v.shell = shell;
                local v2447 = u2220[s.axis];
                local box = v.box;
                local axis = s.axis;
                v.shell.Size = v.box + v2447 * ((math_max_ret - math_min_ret) * v.half - (axis == "X" and box.X or (axis == "Y" and box.Y or box.Z))) + Vector3.new(0.06, 0.06, 0.06);
                v.shell.CFrame = v.part.CFrame * cf(v.shift + v2447 * ((math_min_ret + math_max_ret) / 2 * v.half));
                v.carry = v.carry + p2441 * 4.5 * v.area * math.max(math_clamp_ret2, 0.3);
                local v2448 = (s.to - s.from) * 0.2;
                local math_min_ret2 = math.min(v2445 - v2448, v2445);
                local math_max_ret2 = math.max(v2445 - v2448, v2445);
                local v2449 = v;

                while v2449.carry >= 1 do
                    v2449.carry = v2449.carry - 1;
                    local v2450;

                    if math_clamp_ret2 < 1 then
                        v2450 = Random_new_ret:NextNumber() < 0.35;
                    else
                        v2450 = false;
                    end;

                    local box2 = v2449.box;
                    local axis2 = s.axis;
                    local v2451;

                    if v2450 then
                        v2451 = math.max(math_min_ret2, math_min_ret) or math_min_ret;
                    else
                        v2451 = math_min_ret;
                    end;

                    local v2452;

                    if v2450 then
                        v2452 = math.min(math_max_ret2, math_max_ret) or math_max_ret;
                    else
                        v2452 = math_max_ret;
                    end;

                    local v2453, v2454 = onSurface(box2, axis2, v2451, v2452);

                    if v2453 then
                        local axis3 = s.axis;
                        local v2455 = ((axis3 == "X" and v2453.X or (axis3 == "Y" and v2453.Y or v2453.Z)) / v2449.half - s.from) / (s.to - s.from);
                        local v2456 = Random_new_ret:NextNumber() < u2237.bigChance and u2237.big or u2237.small;

                        if type(v2456) == "table" then
                            v2456 = Random_new_ret:NextNumber(v2456[1], v2456[2]) or v2456;
                        end;

                        local v2457 = u2375 + v2455 * 0.6 + Random_new_ret:NextNumber(0, 0.1);
                        local v2458 = Random_new_ret:NextNumber();
                        local v2459 = v2458 < u2237.red;
                        u2396 = u2396 % 6 + 1;
                        local v2460 = u2380[u2396];
                        local v2461 = Infection.Cubes.Cube:Clone();
                        v2461.Anchored = true;
                        v2461.CanCollide = false;
                        v2461.CanQuery = false;
                        v2461.CanTouch = false;
                        v2461.CastShadow = false;
                        v2461.Size = Vector3.new(1, 1, 1) * (v2456 * 0.01);
                        v2461.Parent = v2460;

                        if v2458 < u2237.red + u2237.neon then
                            v2461.Material = Enum.Material.Neon;
                        end;

                        if v2459 then
                            v2461.Color = Color3_fromRGB_ret9;
                        end;

                        local v2462 = {
                            flick = 1,
                            squish = 1,
                            next = 0,
                            off = Vector3.new(0, 0, 0),
                            part = v2461,
                            red = v2459,
                            wild = Random_new_ret:NextNumber() < u2237.glitch,
                            body = v2449.part,
                            spot = v2449.shift + v2453 + v2454 * v2456 * (0.5 - u2237.sink - Random_new_ret:NextNumber(0, 0.1)),
                            size = v2456,
                            born = u2379
                        };
                        local v2463 = u2379 + Random_new_ret:NextNumber(0.5, 0.9);
                        v2462.ends = math.min(v2463, v2457);
                        v2462.side = s.name;
                        table.insert(u2389, v2462);
                    end;
                end;
            elseif v.shell and (math_clamp_ret >= 1 or not v.part.Parent) then
                v.shell:Destroy();
                v.shell = nil;
            end;
        end;

        if v2443 and u2379 < u2377 then
            if not (u2388 and u2388.Parent) then
                local v2464 = Char:FindFirstChild("#VIRABLADES");

                if v2464 then
                    v2464 = v2464:FindFirstChild("Right");
                end;

                u2387 = v2464;
                local v2465 = u2387 and u2387:FindFirstChild("Blade1");
                u2388 = v2465;
            end;

            if u2388 then
                u2397 = u2397 + p2441 * 40 / 0.7;

                while u2397 >= 1 and u2398 < 40 do
                    u2397 = u2397 - 1;
                    u2398 = u2398 + 1;
                    local v2466 = Random_new_ret:NextNumber(-0.35, 0.35);
                    local v2467 = 1.6 - u2398 / 40 * 3.9 + Random_new_ret:NextNumber(-0.15, 0.15);
                    local Vector3_new_ret = Vector3.new(v2466, v2467, Random_new_ret:NextNumber(-0.08, 0.08));
                    local v2468 = nil;

                    for i = #u2389, 1, -1 do
                        if u2389[i].side == "Right Arm" and u2379 - u2389[i].born > 0.12 then
                            v2468 = table.remove(u2389, i);
                            break;
                        end;

                        local _ = i;
                    end;

                    local v2469 = Random_new_ret:NextNumber(0.25, 0.5);
                    local v2470, v2471;

                    if v2468 then
                        v2470 = v2468.part;
                        v2471 = v2470.Position;
                    else
                        local v2472 = u2381["Right Arm"];
                        v2471 = v2472 and (v2472.CFrame * cf(onSurface(v2472.Size, "Y", -1, 1) or Vector3.new(0, 0, 0))).Position or u2388.Position;
                        u2396 = u2396 % 6 + 1;
                        local v2473 = u2380[u2396];
                        v2470 = Infection.Cubes.Cube:Clone();
                        v2470.Anchored = true;
                        v2470.CanCollide = false;
                        v2470.CanQuery = false;
                        v2470.CanTouch = false;
                        v2470.CastShadow = false;
                        v2470.Size = Vector3.new(1, 1, 1) * v2469;
                        v2470.Parent = v2473;
                    end;

                    local v2474 = {
                        next = 0,
                        forge = true,
                        dark = true,
                        part = v2470,
                        size = v2469,
                        from = v2470.Size.X,
                        start = v2471,
                        body = u2388,
                        spot = Vector3_new_ret,
                        born = u2379,
                        life = Random_new_ret:NextNumber(0.2, 0.3)
                    };
                    table.insert(u2390, v2474);
                end;
            end;
        end;

        for i = #u2389, 1, -1 do
            local v2475 = u2389[i];
            local v2476 = v2475.ends - u2379;
            local v2477;

            if v2476 <= 0 or not v2475.body.Parent then
                v2475.part:Destroy();
                table.remove(u2389, i);
                v2477 = i;
            else
                local v2478 = u2379 - v2475.born;

                if u2379 >= v2475.next then
                    v2475.next = u2379 + Random_new_ret:NextNumber(0.04, 0.1);
                    v2475.off = Random_new_ret:NextNumber() < (v2475.wild and 0.4 or (v2443 and 0.15 or 0.04)) and (u2031[Random_new_ret:NextInteger(1, 3)] * Random_new_ret:NextNumber(0.4, 1.1) * (Random_new_ret:NextInteger(0, 1) * 2 - 1) * (v2475.wild and 0.3 or 0.15) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);

                    if v2475.wild then
                        v2475.flick = Random_new_ret:NextNumber() < 0.3 and Random_new_ret:NextNumber(0.4, 1.6) or 1;
                        v2475.squish = Random_new_ret:NextNumber() < 0.3 and Random_new_ret:NextNumber(0.3, 1.8) or 1;
                    end;
                end;

                local v2479 = v2478 < 0.12 and (TweenService:GetValue(v2478 / 0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out) or 1) or 1;

                if v2476 < 0.12 then
                    v2479 = (v2476 / 0.12) ^ 2;
                end;

                local math_max_ret = math.max(v2475.size * v2479 * v2475.flick, 0.01);
                local part = v2475.part;
                local math_max_ret2 = math.max(math_max_ret * v2475.squish, 0.01);
                part.Size = Vector3.new(math_max_ret, math_max_ret2, math_max_ret);

                if not v2475.red then
                    local v2480 = Color;

                    if not v2475.dark then
                        v2475.dark = v2478 >= 0.15;
                        v2475.part.Color = Color3_fromRGB_ret9:Lerp(v2480, (math.min(v2478 / 0.15, 1)));
                    end;
                end;

                v2475.part.CFrame = v2475.body.CFrame * cf(v2475.spot + v2475.off);
                v2477 = i;
            end;
        end;

        for i = #u2390, 1, -1 do
            local v2481 = u2390[i];
            local v2482 = (u2379 - v2481.born) / v2481.life;
            local v2483;

            if v2482 >= 1 or not v2481.body.Parent then
                table.remove(u2390, i);

                if v2481.forge and (v2481.body.Parent and not u2399) then
                    v2481.part.Size = Vector3.new(1, 1, 1) * v2481.size;
                    table.insert(u2392, {
                        next = 0,
                        off = Vector3.new(0, 0, 0),
                        part = v2481.part,
                        body = v2481.body,
                        spot = v2481.spot,
                        size = v2481.size
                    });
                    v2483 = i;
                else
                    v2481.part:Destroy();
                    v2483 = i;
                end;
            elseif v2482 >= 0 and u2379 >= v2481.next then
                v2481.next = u2379 + Random_new_ret:NextNumber(0.03, 0.05);
                local Position = (v2481.body.CFrame * cf(v2481.spot)).Position;
                local v2484 = v2481.absorb and v2482 * v2482 or TweenService:GetValue(v2482, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                local v2485 = v2481.start:Lerp(Position, v2484);

                if v2481.last and (v2485 - v2481.last).Magnitude >= 0.5 then
                    local v2486 = Random_new_ret:NextNumber(0.2, 0.35);
                    local v2487 = Infection.Cubes.Cube:Clone();
                    v2487.Anchored = true;
                    v2487.CanCollide = false;
                    v2487.CanQuery = false;
                    v2487.CanTouch = false;
                    v2487.CastShadow = false;
                    v2487.Size = Vector3.new(1, 1, 1) * v2486;
                    v2487.Parent = Model7;
                    local last = v2481.last;
                    v2487.CFrame = CFrame.new(math.round(last.X / 0.2) * 0.2, math.round(last.Y / 0.2) * 0.2, math.round(last.Z / 0.2) * 0.2);
                    local v2488 = {
                        part = v2487,
                        size = v2486,
                        born = u2379,
                        life = Random_new_ret:NextNumber(0.15, 0.3)
                    };
                    table.insert(u2391, v2488);
                end;

                v2481.last = v2485;
                v2481.part.CFrame = CFrame.new(math.round(v2485.X / 0.2) * 0.2, math.round(v2485.Y / 0.2) * 0.2, math.round(v2485.Z / 0.2) * 0.2);
                v2481.part.Size = Vector3.new(1, 1, 1) * math.max(v2481.forge and v2481.from + (v2481.size - v2481.from) * v2484 or v2481.size * (1 - 0.5 * v2482), 0.01);

                if v2481.absorb then
                    local v2489 = u2379 - v2481.born;
                    local v2490 = Color;

                    if v2481.dark then
                        v2483 = i;
                    else
                        v2481.dark = v2489 >= 0.15;
                        v2481.part.Color = Color3_fromRGB_ret9:Lerp(v2490, (math.min(v2489 / 0.15, 1)));
                        v2483 = i;
                    end;
                else
                    v2483 = i;
                end;
            else
                v2483 = i;
            end;
        end;

        if not u2399 and u2374 <= u2379 then
            u2399 = true;

            for _, v in ipairs(u2392) do
                v.pop = u2379;
            end;

            if not (u2388 and u2388.Parent) then
                local v2491 = Char:FindFirstChild("#VIRABLADES");

                if v2491 then
                    v2491 = v2491:FindFirstChild("Right");
                end;

                u2387 = v2491;
                local v2492 = u2387 and u2387:FindFirstChild("Blade1");
                u2388 = v2492;
            end;

            if u2388 and u2387.Parent then
                local v2493 = u2387;
                local Highlight = Instance.new("Highlight");
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.Adornee = v2493;
                Highlight.FillColor = Color3_fromRGB_ret9;
                Highlight.FillTransparency = 0.35;
                Highlight.OutlineColor = Color3_fromRGB_ret9;
                Highlight.OutlineTransparency = 0;
                Highlight.Parent = v2493;
                tween(Highlight, 0.4, "Quad", {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                });
                destroyIn(Highlight, 0.45);
            end;
        end;

        for i = #u2392, 1, -1 do
            local v2494 = u2392[i];
            local v2495 = v2494.pop and ((u2379 - v2494.pop) / 0.15 or 0) or 0;
            local v2496;

            if v2495 >= 1 or not v2494.body.Parent then
                v2494.part:Destroy();
                table.remove(u2392, i);
                v2496 = i;
            else
                if u2379 >= v2494.next then
                    v2494.next = u2379 + Random_new_ret:NextNumber(0.04, 0.1);
                    v2494.off = Random_new_ret:NextNumber() < 0.1 and u2031[Random_new_ret:NextInteger(1, 3)] * Random_new_ret:NextNumber(0.4, 1.1) * (Random_new_ret:NextInteger(0, 1) * 2 - 1) * 0.2 or Vector3.new(0, 0, 0);
                end;

                v2494.part.Size = Vector3.new(1, 1, 1) * math.max(v2494.size * (1 - v2495 * v2495), 0.01);
                v2494.part.CFrame = v2494.body.CFrame * cf(v2494.spot + v2494.off);
                v2496 = i;
            end;
        end;

        for i = #u2391, 1, -1 do
            local v2497 = u2391[i];
            local v2498 = v2497.born + v2497.life - u2379;
            local v2499;

            if v2498 <= 0 then
                v2497.part:Destroy();
                table.remove(u2391, i);
                v2499 = i;
            else
                local v2500 = u2379 - v2497.born;
                local v2501 = Color;

                if not v2497.dark then
                    v2497.dark = v2500 >= 0.15;
                    v2497.part.Color = Color3_fromRGB_ret9:Lerp(v2501, (math.min(v2500 / 0.15, 1)));
                end;

                if v2498 < 0.15 then
                    local v2502 = 1 - v2498 / 0.15;
                    v2497.part.Size = Vector3.new(1, 1, 1) * math.max(v2497.size * (1 - v2502 * v2502), 0.01);
                    v2499 = i;
                else
                    v2499 = i;
                end;
            end;
        end;

        if u2379 >= 0 and (u2395 < u2238.count and #u2382 > 0) then
            u2394 = u2394 + p2441 * u2238.count / u2238.time;

            while u2394 >= 1 and u2395 < u2238.count do
                u2394 = u2394 - 1;
                u2395 = u2395 + 1;
                local part = u2382[Random_new_ret:NextInteger(1, #u2382)].part;
                local v2503 = {
                    nextImage = 0
                };
                local v2504 = Infection.Cubes.Cube:Clone();
                v2504.Anchored = true;
                v2504.CanCollide = false;
                v2504.CanQuery = false;
                v2504.CanTouch = false;
                v2504.CastShadow = false;
                v2504.Size = Vector3.new(0.01, 0.01, 0.01);
                v2504.Parent = Model7;
                v2503.part = v2504;
                local size = u2238.size;

                if type(size) == "table" then
                    size = Random_new_ret:NextNumber(size[1], size[2]) or size;
                end;

                v2503.size = size;
                local Cube = u2370.Cube;
                local v2505;

                if typeof(Cube) == "Instance" and Cube.Parent then
                    v2505 = Cube.CFrame;
                else
                    v2505 = typeof(u2370.From) == "CFrame" and u2370.From or u2371.CFrame;
                end;

                v2503.start = (v2505 * cf(Random_new_ret:NextNumber(-1.7, 1.7), Random_new_ret:NextNumber(-1.7, 1.7), Random_new_ret:NextNumber(-1.7, 1.7))).Position;
                v2503.body = part;
                v2503.spot = onSurface(part.Size, "Y", -1, 1) or Vector3.new(0, 0, 0);
                local v2506 = Random_new_ret:NextUnitVector() * u2238.curve;
                local v2507 = Random_new_ret:NextNumber(1, 3);
                v2503.bend = v2506 + Vector3.new(0, v2507, 0);
                v2503.spin = Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(6, 12);
                v2503.born = u2379;
                local life = u2238.life;

                if type(life) == "table" then
                    life = Random_new_ret:NextNumber(life[1], life[2]) or life;
                end;

                v2503.life = life;
                v2503.images = {};
                table.insert(u2393, v2503);
            end;
        end;

        for i = #u2393, 1, -1 do
            local v2508 = u2393[i];
            local v2509 = (u2379 - v2508.born) / v2508.life;

            if not (v2508.landed or v2509 < 1 and v2508.body.Parent) then
                v2508.landed = true;
                v2508.part:Destroy();
            end;

            if not v2508.landed then
                local Position = (v2508.body.CFrame * cf(v2508.spot)).Position;
                local Value = TweenService:GetValue(v2509, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                local v2510 = (v2508.start + Position) / 2 + v2508.bend;
                local v2511 = v2508.spin * (u2379 - v2508.born);
                v2508.part.CFrame = cf(v2508.start:Lerp(v2510, Value):Lerp(v2510:Lerp(Position, Value), Value)) * CFrame.Angles(v2511.X, v2511.Y, v2511.Z);
                v2508.part.Size = Vector3.new(1, 1, 1) * math.max(v2508.size * (1 - 0.4 * v2509), 0.01);
                local v2512 = v2509 < 0.15 and true or v2509 > 0.85;

                if v2508.flashing ~= v2512 then
                    v2508.flashing = v2512;

                    if v2512 then
                        v2508.baseMaterial = v2508.baseMaterial or v2508.part.Material;
                        v2508.part.Material = Enum.Material.Neon;
                    else
                        v2508.part.Material = v2508.baseMaterial or v2508.part.Material;
                        v2508.dark = false;
                    end;
                end;

                if v2512 then
                    v2508.part.Color = Color3_fromRGB_ret11;
                end;

                if u2379 >= v2508.nextImage then
                    v2508.nextImage = u2379 + u2238.ghostLife / u2238.ghosts;
                    u2239.afterimage(Model8, v2508.part, v2508.images, u2238.ghosts, u2379);
                end;
            end;

            u2239.fadeImages(v2508.images, u2238.ghostLife, u2379, Color);
            local v2513;

            if v2508.landed and #v2508.images == 0 then
                table.remove(u2393, i);
                v2513 = i;
            else
                v2513 = i;
            end;
        end;

        if u2378 <= u2379 and (#u2389 == 0 and (#u2390 == 0 and (#u2392 == 0 and (#u2391 == 0 and #u2393 == 0)))) then
            finish();
        end;
    end);
end;

local function v2516(p2514) -- Line: 8147
    -- upvalues: u2030 (copy)
    local v2515 = u2030[p2514];

    if not v2515 then
        return;
    end;

    u2030[p2514] = nil;
    v2515.con:Disconnect();
    v2515.run:Destroy();

    if v2515.hum then
        v2515.hum:Destroy();
    end;
end;

for _, v in ipairs(CollectionService:GetTagged("VirusGlitchCube")) do
    glitchCube(v);
end;

CollectionService:GetInstanceAddedSignal("VirusGlitchCube"):Connect(glitchCube);
CollectionService:GetInstanceRemovedSignal("VirusGlitchCube"):Connect(v2516);

local function warm() -- Line: 9574
    -- upvalues: Kit (copy), RunService (copy), cf (copy)
    local Attachment = Instance.new("Attachment");
    local Attachment2 = Instance.new("Attachment");
    local v2517 = {};

    for _, descendant in ipairs(Kit:GetDescendants()) do
        if descendant:IsA("Beam") and not v2517[descendant.Texture] then
            v2517[descendant.Texture] = true;
            local Beam = Instance.new("Beam");
            Beam.Texture = descendant.Texture;
            Beam.Width0 = 0.05;
            Beam.Width1 = 0.05;
            Beam.FaceCamera = true;
            Beam.Transparency = NumberSequence.new(0.99);
            Beam.Attachment0 = Attachment;
            Beam.Attachment1 = Attachment2;
            Beam.Parent = Attachment;
        end;
    end;

    Attachment.Parent = workspace.Terrain;
    Attachment2.Parent = workspace.Terrain;
    local u2519 = RunService.PreRender:Connect(function() -- Line: 9594
        -- upvalues: cf (ref), Attachment (copy), Attachment2 (copy)
        local v2518 = workspace.CurrentCamera.CFrame * cf(0, 0, -6);
        Attachment.WorldCFrame = v2518;
        Attachment2.WorldCFrame = v2518 * cf(0.05, 0, 0);
    end);
    task.delay(3, function() -- Line: 9599
        -- upvalues: u2519 (copy), Attachment (copy), Attachment2 (copy)
        u2519:Disconnect();
        Attachment:Destroy();
        Attachment2:Destroy();
    end);
end;

local u2520 = false;

local function load() -- Line: 9607
    -- upvalues: u2520 (ref), warm (copy), Kit (copy), u2 (copy), ContentProvider (copy)
    if u2520 then
        return;
    end;

    u2520 = true;
    warm();
    local v2521 = { Kit };
    local v2522 = { 93179569660602, 122527332269417 };

    for _, v in pairs(u2) do
        table.insert(v2522, v);
    end;

    for _, v in ipairs(v2522) do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. v;
        table.insert(v2521, Animation);
    end;

    ContentProvider:PreloadAsync(v2521);
end;

function u4.run(p2523, p2524) -- Line: 9626
    -- upvalues: u9 (ref), load (copy), u4 (copy), begin (copy), tools (copy), u7 (copy), u5 (copy)
    u9 = u9 or p2524;
    task.spawn(load);

    if p2523.Request then
        u4.kernel = u4.kernel or require(script:WaitForChild("KernelPanic"));
        u4.kernel.run(p2523, p2524);

        return;
    end;

    if p2523.Move == "Awaken Cast" and not u4.kernel then
        task.spawn(function() -- Line: 9635
            -- upvalues: u4 (ref)
            u4.kernel = require(script:WaitForChild("KernelPanic"));
            u4.kernel.load();
        end);
    end;

    if p2523.Phase == "Cast" then
        begin(p2523);

        return;
    end;

    if p2523.Phase == "Landing" then
        if u4.kernel then
            u4.kernel.landed(p2523.Hit);
        end;

        tools.landing(p2523, p2524);

        return;
    end;

    if p2523.Phase == "Watch Landing" then
        tools.watchLanding(p2523, p2524);

        return;
    end;

    if u7[p2523.Phase] then
        u7[p2523.Phase](p2523, u5[p2523.Char]);
    end;
end;

return u4;