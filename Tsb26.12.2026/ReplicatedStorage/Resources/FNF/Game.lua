-- ModuleScript: Game
-- Path: ReplicatedStorage/Resources/FNF/Game

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local ContentProvider = game:GetService("ContentProvider");
local TweenService = game:GetService("TweenService");
local SoundService = game:GetService("SoundService");
local Assets = require(script.Parent:WaitForChild("Assets"));
local Songs = script.Parent:WaitForChild("Songs");
local LocalPlayer = Players.LocalPlayer;
local u1 = { "Left", "Down", "Up", "Right" };
local u2 = {
    [Enum.KeyCode.Left] = 1,
    [Enum.KeyCode.Down] = 2,
    [Enum.KeyCode.Up] = 3,
    [Enum.KeyCode.Right] = 4,
    [Enum.KeyCode.A] = 1,
    [Enum.KeyCode.S] = 2,
    [Enum.KeyCode.W] = 3,
    [Enum.KeyCode.D] = 4,
    [Enum.KeyCode.ButtonX] = 1,
    [Enum.KeyCode.ButtonA] = 2,
    [Enum.KeyCode.ButtonY] = 3,
    [Enum.KeyCode.ButtonB] = 4
};
local u3 = { Enum.KeyCode.DPadDown };
local u4 = { Enum.KeyCode.DPadLeft, Enum.KeyCode.DPadUp, Enum.KeyCode.DPadRight };
local u5 = {
    Enum.KeyCode.ButtonX,
    Enum.KeyCode.ButtonA,
    Enum.KeyCode.ButtonY,
    Enum.KeyCode.ButtonB
};
local u6 = {
    Enum.KeyCode.Left,
    Enum.KeyCode.Down,
    Enum.KeyCode.Up,
    Enum.KeyCode.Right
};
local Keybinds = require(script.Parent:WaitForChild("Keybinds"));

local function applyBinds(p7) -- Line: 24
    -- upvalues: Keybinds (copy), LocalPlayer (copy), u2 (copy), u6 (copy), u5 (copy)
    local v8 = Keybinds.forPlayer(LocalPlayer, p7);
    table.clear(u2);

    for i, v in ipairs(u6) do
        u2[v] = i;
    end;

    for _, v in ipairs(Keybinds.KINDS) do
        for i, v2 in ipairs(v8[v]) do
            u2[Enum.KeyCode[v2]] = i;
        end;
    end;

    for i, v in ipairs(v8.Gamepad) do
        u5[i] = Enum.KeyCode[v];
    end;
end;

local u9 = { { 0.045, "sick", 350 }, { 0.09, "good", 200 }, { 0.135, "bad", 100 }, { 0.16, "meh", 50 } };
local u10 = {
    sick = "sick",
    good = "good",
    bad = "bad",
    meh = "bad"
};
local u11 = { 0.25, 0.4 };
local u12 = Enum.ContextActionPriority.High.Value + 100;
local Color3_fromRGB_ret = Color3.fromRGB(255, 120, 120);
local Arcade = Enum.Font.Arcade;
local u13 = {
    Color3.fromRGB(194, 75, 153),
    Color3.fromRGB(0, 255, 255),
    Color3.fromRGB(18, 250, 5),
    Color3.fromRGB(249, 57, 63)
};
local u14 = {};
local u15 = nil;

local function sprite(p16, p17, p18) -- Line: 97
    -- upvalues: Assets (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = Assets.Atlas;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.ZIndex = p18 or 1;
    local v19 = Assets.Sprites[p16];
    ImageLabel.ImageRectOffset = Vector2.new(v19[1], v19[2]);
    ImageLabel.ImageRectSize = Vector2.new(v19[3], v19[4]);
    ImageLabel.Parent = p17;

    return {
        img = ImageLabel,
        name = p16
    };
end;

local function setSprite(p20, p21, p22) -- Line: 110
    -- upvalues: Assets (copy)
    local v23 = Assets.Sprites[p21];

    if p20.name ~= p21 then
        p20.img.ImageRectOffset = Vector2.new(v23[1], v23[2]);
        p20.img.ImageRectSize = Vector2.new(v23[3], v23[4]);
        p20.name = p21;
    end;

    if p22 then
        p20.img.Size = UDim2.fromOffset(v23[3] * p22, v23[4] * p22);
    end;
end;

local function newSound(p24, p25, p26) -- Line: 122
    -- upvalues: SoundService (copy)
    local Sound = Instance.new("Sound");
    Sound.SoundId = p24;
    Sound.Volume = p26 or 1;
    Sound.SoundGroup = p25 and SoundService:FindFirstChild(p25) or nil;
    Sound.Parent = SoundService;

    return Sound;
end;

local function oneShot(p27, p28) -- Line: 131
    -- upvalues: SoundService (copy)
    local u29 = p27:Clone();
    u29.Volume = p28 or p27.Volume;
    u29.Parent = SoundService;
    u29.Ended:Once(function() -- Line: 135
        -- upvalues: u29 (copy)
        u29:Destroy();
    end);
    u29:Play();
    game:GetService("Debris"):AddItem(u29, 5);
end;

local function label(p30, p31) -- Line: 142
    -- upvalues: Arcade (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Font = Arcade;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = p31 or 6;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 2;
    UIStroke.Color = Color3.new(0, 0, 0);
    UIStroke.Parent = TextLabel;
    TextLabel.Parent = p30;

    return TextLabel;
end;

local u32 = {};
local u33 = {};

local function charDef(p34) -- Line: 160
    -- upvalues: u32 (ref), Assets (copy)
    return u32[p34] or Assets.Characters[p34];
end;

local function charState(p35, p36) -- Line: 164
    -- upvalues: u32 (ref), Assets (copy), LocalPlayer (copy)
    local v37;

    if p35 then
        v37 = p35:FindFirstChildOfClass("Humanoid");
    else
        v37 = p35;
    end;

    if not v37 then
        return nil;
    end;

    local u38 = v37:FindFirstChildOfClass("Animator");

    if not u38 then
        u38 = Instance.new("Animator");
        u38.Parent = v37;
    end;

    local v39 = u32[p36] or Assets.Characters[p36];

    local function load(p40, p41, p42) -- Line: 175
        -- upvalues: u38 (ref)
        local Animation = Instance.new("Animation");
        Animation.AnimationId = p40;
        local v43 = u38:LoadAnimation(Animation);
        v43.Looped = p41;
        v43.Priority = p42;

        return v43;
    end;

    local v44 = {
        token = 0,
        char = p35,
        side = p36,
        sing = {}
    };
    local Idle = v39.Idle;
    local Action3 = Enum.AnimationPriority.Action3;
    local Animation = Instance.new("Animation");
    Animation.AnimationId = Idle;
    local v45 = u38:LoadAnimation(Animation);
    v45.Looped = true;
    v45.Priority = Action3;
    v44.idle = v45;

    if v39.IntroIdle then
        local IntroIdle = v39.IntroIdle;
        local Action32 = Enum.AnimationPriority.Action3;
        local Animation2 = Instance.new("Animation");
        Animation2.AnimationId = IntroIdle;
        local v46 = u38:LoadAnimation(Animation2);
        v46.Looped = true;
        v46.Priority = Action32;
        v44.intro = v46;
    end;

    if p35 ~= LocalPlayer.Character and v37.DisplayDistanceType ~= Enum.HumanoidDisplayDistanceType.None then
        local DisplayDistanceType = v37.DisplayDistanceType;
        v44.nameHum = v37;
        v44.nameType = DisplayDistanceType;
        v37.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
    end;

    for i, v in ipairs(v39.Sing) do
        local sing = v44.sing;
        local Action4 = Enum.AnimationPriority.Action4;
        local Animation2 = Instance.new("Animation");
        Animation2.AnimationId = v;
        local v47 = u38:LoadAnimation(Animation2);
        v47.Looped = false;
        v47.Priority = Action4;
        sing[i] = v47;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = Color3.fromRGB(95, 45, 170);
    Highlight.OutlineTransparency = 1;
    Highlight.FillTransparency = 1;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = p35;
    Highlight.Parent = p35;
    Highlight.Enabled = false;
    v44.flash = Highlight;

    return v44;
end;

local function crowdState(p48, p49) -- Line: 207
    local v50;

    if p48 then
        v50 = p48:FindFirstChildOfClass("Humanoid");
    else
        v50 = p48;
    end;

    if v50 then
        v50 = v50:FindFirstChildOfClass("Animator");
    end;

    if not v50 then
        return nil;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = p49.Anim;
    local v51 = v50:LoadAnimation(Animation);
    v51.Looped = true;
    v51.Priority = Enum.AnimationPriority.Action3;
    local v52 = require(script.Parent:WaitForChild("Stage")).gfBops(v50, p49, Enum.AnimationPriority.Action4);

    return {
        token = 0,
        char = p48,
        idle = v51,
        sing = {},
        beats = p49.Beats,
        bops = v52
    };
end;

local function missFlash(u53) -- Line: 222
    -- upvalues: TweenService (copy)
    if not (u53 and u53.flash) then
        return;
    end;

    if u53.flashTween then
        u53.flashTween:Cancel();
    end;

    u53.flash.FillTransparency = 0.45;
    u53.flash.Enabled = true;
    local u54 = TweenService:Create(u53.flash, TweenInfo.new(0.35), {
        FillTransparency = 1
    });
    u53.flashTween = u54;
    u54.Completed:Connect(function(p55) -- Line: 233
        -- upvalues: u53 (copy), u54 (copy)
        if p55 == Enum.PlaybackState.Completed and u53.flashTween == u54 then
            u53.flash.Enabled = false;
        end;
    end);
    u54:Play();
end;

local function sing(p56, p57, p58, p59, p60) -- Line: 241
    -- upvalues: missFlash (copy)
    if not p57 then
        return;
    end;

    p57.token = p57.token + 1;

    for i, v in ipairs(p57.sing) do
        if i ~= p58 and v.IsPlaying then
            v:Stop(0);
        end;
    end;

    local v61 = p57.sing[p58];
    v61:Play(0, 1, 1);
    v61.TimePosition = 0;
    p57.lane = p58;
    p57.frozen = false;
    p57.started = os.clock();
    p57.untilT = p59 + p56.beat * 4;
    p57.poseNote = nil;

    if p60 then
        missFlash(p57);
    end;
end;

local function muteTrack(p62, p63, p64) -- Line: 264
    if p64 ~= p63.idle and (p64 ~= p63.intro and (p64 ~= p63.result and (not table.find(p63.sing, p64) and p64.WeightTarget > 0.001))) then
        local v65 = p64.Animation and p64.Animation.AnimationId:match("%d+");

        if v65 and p62.fnfIds[v65] then
            p64:AdjustWeight(0.0001, 0);
            p62.muted[p64] = true;
        end;
    end;
end;

local function remoteAnimator(p66) -- Line: 274
    local v67 = p66 and p66.char and p66.char:FindFirstChildOfClass("Humanoid");

    if v67 then
        v67 = v67:FindFirstChildOfClass("Animator");
    end;

    return v67;
end;

local function muteRemote(p68) -- Line: 279
    -- upvalues: muteTrack (copy)
    for i in pairs(p68.remoteSides) do
        local v69 = p68.chars[i];
        local v70 = v69 and v69.char and v69.char:FindFirstChildOfClass("Humanoid");

        if v70 then
            v70 = v70:FindFirstChildOfClass("Animator");
        end;

        if v70 then
            for _, v in ipairs(v70:GetPlayingAnimationTracks()) do
                muteTrack(p68, v69, v);
            end;
        end;
    end;
end;

local function updateChar(p71, p72, p73, p74) -- Line: 291
    if not p72 then
        return;
    end;

    local idle = p72.idle;

    if p72.intro then
        if not p72.introUntil then
            p72.introUntil = 0;

            for i, v in ipairs(p71.camEvents) do
                if (v[2] == 0 and "bf" or "pico") == p72.side then
                    local v75 = v[1] / 1000;
                    local v76 = p71.camEvents[i + 1] and (p71.camEvents[i + 1][1] / 1000 or (1 / 0)) or (1 / 0);
                    local v77 = nil;

                    for _, v2 in ipairs(p71.notes) do
                        if v2.side == p72.side and (v75 <= v2.t and v2.t < v76) then
                            v77 = math.max(v77 or 0, v2.t + v2.l);
                        end;
                    end;

                    if v77 then
                        p72.introUntil = v77;
                        break;
                    end;
                end;
            end;
        end;

        if p73 < p72.introUntil then
            idle = p72.intro;

            if p72.idle.IsPlaying then
                p72.idle:Stop(0.2);
            end;
        elseif p72.intro.IsPlaying then
            p72.intro:Stop(0.25);
        end;
    end;

    if p72.bops then
        if not idle.IsPlaying then
            idle:Play(0.2, 1, 0);
        end;

        require(script.Parent:WaitForChild("Stage")).gfBopStep(p72.bops, p73, p71.beat);
    elseif idle.Length > 0 then
        local beat = p71.beat;
        local v78;

        if idle == p72.intro then
            local math_floor_ret = math.floor(idle.Length / p71.beat + 0.5);
            v78 = math.max(1, math_floor_ret) or (p72.beats or 2);
        else
            v78 = p72.beats or 2;
        end;

        local v79 = beat * v78;

        if not idle.IsPlaying then
            idle:Play(0.2);
        end;

        if math.abs(idle.Speed - idle.Length / v79) > 0.001 then
            idle:AdjustSpeed(idle.Length / v79);
        end;

        local v80 = p73 % v79 / v79 * idle.Length;
        local math_abs_ret = math.abs(idle.TimePosition - v80);

        if math_abs_ret > 0.08 and math_abs_ret < idle.Length - 0.08 then
            idle.TimePosition = v80;
        end;
    end;

    local lane = p72.lane;

    if not lane then
        return;
    end;

    local v81 = p72.sing[lane];
    local v82 = v81.Length > 0 and (v81.Length or 0.1) or 0.1;

    if not p72.frozen and os.clock() - p72.started >= v82 * 0.85 then
        p72.frozen = true;
        v81:AdjustSpeed(0);
    end;

    if p72.frozen and not v81.IsPlaying then
        v81:Play(0, 1, 0);
        v81.TimePosition = v82 * 0.95;
    end;

    if p74 then
        p72.untilT = math.max(p72.untilT, p73 + 0.05);
    end;

    if p72.untilT < p73 then
        v81:Stop(0.08);
        p72.lane = nil;
    end;
end;

local function cpuRating() -- Line: 367
    local math_random_ret = math.random();

    return math_random_ret < 0.7 and "sick" or (math_random_ret < 0.9 and "good" or (math_random_ret < 0.98 and "bad" or "meh"));
end;

local function judge(p83) -- Line: 379
    -- upvalues: u9 (copy)
    local math_abs_ret = math.abs(p83);

    for _, v in ipairs(u9) do
        if math_abs_ret <= v[1] then
            return v[2], v[3];
        end;
    end;
end;

local function popup(p84, p85, p86, p87) -- Line: 388
    -- upvalues: u10 (copy), sprite (copy), setSprite (copy), TweenService (copy)
    local v88 = p84.vp.X / 2 + p84.dir[p87] * 320 * p84.k;
    local v89 = p84.vp.Y * 0.47;
    local v90 = p84.k * (p87 == "other" and not p84.crowd and 0.85 or 1);
    local v91 = {};
    local v92 = u10[p85] or "bad";
    local v93 = sprite(v92, p84.gui, 8);
    setSprite(v93, v92, v90);
    v93.img.Position = UDim2.fromOffset(v88, v89);
    table.insert(v91, v93.img);

    if p86 >= 10 then
        local string_format_ret = string.format("%03d", p86);
        local v94 = 0;
        local v95 = {};

        for i = 1, #string_format_ret do
            local v96 = sprite("num" .. string_format_ret:sub(i, i), p84.gui, 8);
            setSprite(v96, "num" .. string_format_ret:sub(i, i), v90 * 0.9);
            table.insert(v95, v96.img);
            table.insert(v91, v96.img);
            v94 = v94 + v96.img.Size.X.Offset;
            local _ = i;
        end;

        local v97 = v88 - v94 / 2;

        for _, v in ipairs(v95) do
            local v98 = v97 + v.Size.X.Offset / 2;
            v.Position = UDim2.fromOffset(v98, v89 + 70 * v90);
            v97 = v98 + v.Size.X.Offset / 2;
        end;
    end;

    for _, v in ipairs(v91) do
        TweenService:Create(v, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = v.Position - UDim2.fromOffset(0, 18 * v90)
        }):Play();
        TweenService:Create(v, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false, 0.3), {
            ImageTransparency = 1
        }):Play();
        game:GetService("Debris"):AddItem(v, 0.6);
    end;
end;

local function strumConfirm(p99, p100) -- Line: 427
    p99.state = "confirm";
    p99.at = os.clock();
    p99.sustain = p100;
end;

local function setVocals(p101, p102, p103) -- Line: 433
    local v104 = p101.voices[p102];

    if v104 then
        v104.Volume = p103 and (p101.songVolume or 1) or 0;
    end;
end;

local function hitNote(p105, p106, p107, p108, p109) -- Line: 440
    -- upvalues: u9 (copy), sing (copy), popup (copy)
    local v110 = p106.mine and "mine" or "other";
    local v111 = "sick";
    local v112 = 350;

    if p109 then
        for _, v in ipairs(u9) do
            if v[2] == p109 then
                v111 = v[2];
                v112 = v[3];
            end;
        end;
    elseif p106.mine then
        local math_abs_ret = math.abs(p108);

        for _, v in ipairs(u9) do
            if math_abs_ret <= v[1] then
                v111 = v[2];
                v112 = v[3];
                break;
            end;
        end;

        v111 = nil;
        v112 = nil;
    end;

    p106.hit = true;

    if p106.mine then
        p105.lastHit = p107;
    end;

    if p106.head then
        p106.head.img:Destroy();
        p106.head = nil;
    end;

    p106.holding = p106.l > 0;

    if not p106.holding then
        p106.done = true;
    end;

    local score = p105.score;
    score[v110] = score[v110] + v112 * (p105.factor and (p105.factor[p106.side] or 1) or 1);
    local combo = p105.combo;
    combo[v110] = combo[v110] + 1;
    local v113 = p105.voices[p106.side];

    if v113 then
        v113.Volume = p105.songVolume or 1;
    end;

    local v114 = p105.strums[v110][p106.lane];
    local holding = p106.holding;
    v114.state = "confirm";
    v114.at = os.clock();
    v114.sustain = holding;
    local v115 = p105.chars[p106.side];

    if v115 then
        v115.missStreak = nil;
    end;

    if not p106.sang then
        sing(p105, v115, p106.lane, p107, false);
    end;

    popup(p105, v111, p105.combo[v110], v110);

    if p106.mine and p105.opts.onJudge then
        task.spawn(p105.opts.onJudge, p106.idx, v111, (math.floor(p108 * 1000 + 0.5)));
    end;
end;

local function missNote(p116, p117, p118, p119) -- Line: 481
    -- upvalues: oneShot (copy), u11 (copy), sing (copy), missFlash (copy)
    local v120 = p117.mine and "mine" or "other";
    p117.missed = true;
    p117.done = true;
    p116.score[v120] = math.max(0, p116.score[v120] + (p119 or -10));
    p116.combo[v120] = 0;
    local misses = p116.misses;
    misses[v120] = misses[v120] + 1;
    local v121 = p116.voices[p117.side];

    if v121 then
        v121.Volume = 0;
    end;

    if p117.mine and not p116.crowd then
        oneShot(p116.missSounds[math.random(1, #p116.missSounds)], u11[1] + math.random() * (u11[2] - u11[1]));
    end;

    local v122 = p116.chars[p117.side];

    if p119 then
        sing(p116, v122, p117.lane, p118, true);
    elseif v122 then
        v122.missStreak = true;

        if v122.poseNote == p117 then
            v122.untilT = p118;
        end;

        missFlash(v122);
    end;

    if p117.mine and p116.opts.onJudge then
        task.spawn(p116.opts.onJudge, p117.idx, "miss", 0);
    end;
end;

local function armed(p123, p124) -- Line: 507
    if p124 - (p123.lastHit or (-1 / 0)) < p123.beat then
        return true;
    end;

    for i = 1, 4 do
        local v125 = p123.queue.mine[i];
        local _ = i;

        for i2 = p123.qi.mine[i], #v125 do
            local v126 = v125[i2];

            if not (v126.done or v126.hit) then
                if math.abs(p124 - v126.t) <= 0.16 then
                    return true;
                end;

                break;
            end;

            local _ = i2;
        end;
    end;

    return false;
end;

local function press(p127, p128) -- Line: 526
    -- upvalues: hitNote (copy), armed (copy), missNote (copy)
    if p127.finished or p127.crowd then
        return;
    end;

    p127.held[p128] = true;
    local v129 = p127.clock();
    local v130 = p127.queue.mine[p128];
    local v131 = nil;

    for i = p127.qi.mine[p128], #v130 do
        local v132 = v130[i];
        local v133;

        if v132.done or v132.hit then
            v133 = i;
        else
            local v134 = v129 - v132.t;

            if v134 < -0.16 then
                break;
            end;

            if v134 <= 0.16 then
                v131 = v132;
                break;
            end;

            v133 = i;
        end;
    end;

    if v131 then
        hitNote(p127, v131, v129, v129 - v131.t);

        return;
    end;

    local v135 = p127.strums.mine[p128];

    if v135.state ~= "confirm" then
        v135.state = "press";
    end;

    if armed(p127, v129) then
        missNote(p127, {
            mine = true,
            side = p127.side,
            lane = p128,
            idx = -(p128 + (p127.side == "pico" and 4 or 0))
        }, v129, -200);
    end;
end;

local function release(p136, p137) -- Line: 560
    p136.held[p137] = false;
    local v138 = p136.strums.mine[p137];

    if v138.state == "press" or v138.state == "confirm" and v138.sustain then
        v138.state = "static";
        v138.sustain = false;
    end;
end;

local function nameOf(p139) -- Line: 569
    return p139 and p139.Name or "?";
end;

local function makeIcon(p140, p141, p142, u143) -- Line: 573
    -- upvalues: u32 (ref), Assets (copy), sprite (copy), Players (copy)
    local u144 = sprite((u32[p142] or Assets.Characters[p142]).Icon, p140.gui, 4);
    u144.side = p142;
    p140.icons[p141] = u144;

    if u143 then
        u143 = Players:GetPlayerFromCharacter(u143);
    end;

    if u143 then
        task.spawn(function() -- Line: 580
            -- upvalues: Players (ref), u143 (copy), u144 (copy)
            local success, result = pcall(Players.GetUserThumbnailAsync, Players, u143.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150);

            if success and (result and u144.img.Parent) then
                u144.thumb = true;
                u144.img.Image = result;
                u144.img.ImageRectOffset = Vector2.zero;
                u144.img.ImageRectSize = Vector2.zero;
            end;
        end);
    end;
end;

local function drawIcon(p145, p146, p147) -- Line: 592
    -- upvalues: Color3_fromRGB_ret (copy), u32 (ref), Assets (copy), setSprite (copy)
    if p145.thumb then
        p145.img.Size = UDim2.fromOffset(103 * p147, 103 * p147);
        p145.img.ImageColor3 = p146 and Color3_fromRGB_ret or Color3.new(1, 1, 1);

        return;
    end;

    local side = p145.side;
    local v148 = u32[side] or Assets.Characters[side];
    setSprite(p145, p146 and v148.IconLose or v148.Icon, p147);
end;

local function hideHud(p149) -- Line: 602
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    local Accessory = Instance.new("Accessory");
    Accessory.Name = "HideUlt";
    Accessory:SetAttribute("Force", true);
    Accessory.Parent = Character;
    p149.hud = Accessory;

    if shared.BackpackVisibility then
        shared.BackpackVisibility(false);
    end;
end;

local function showHud(p150) -- Line: 617
    if p150.hud then
        p150.hud:Destroy();
        p150.hud = nil;

        if shared.BackpackVisibility then
            shared.BackpackVisibility(true);
        end;
    end;
end;

local function padGlow(p151, p152, p153) -- Line: 627
    -- upvalues: TweenService (copy)
    local v154 = p151.pads and p151.pads[p152];

    if not v154 then
        return;
    end;

    TweenService:Create(v154.glow, TweenInfo.new(p153 and 0.05 or 0.2), {
        BackgroundTransparency = p153 and 0.9 or 1
    }):Play();
    v154.icon.img.ImageTransparency = p153 and 0.1 or 0.55;
end;

local function buildUi(u155) -- Line: 636
    -- upvalues: sprite (copy), u1 (copy), u32 (ref), Assets (copy), makeIcon (copy), label (copy), Arcade (copy), UserInputService (copy), u14 (copy), LocalPlayer (copy), u13 (copy), press (copy), padGlow (copy), u2 (copy), u3 (copy), u5 (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "FNF";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 60;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    u155.gui = ScreenGui;
    u155.strums = {
        mine = {},
        other = {}
    };

    for _, v in ipairs({ "mine", "other" }) do
        local v156 = v;

        for i = 1, 4 do
            local v157 = sprite("static" .. u1[i], ScreenGui, 2);
            v157.state = "static";
            v157.at = 0;
            u155.strums[v156][i] = v157;
            local _ = i;
        end;
    end;

    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    local otherSide = u155.otherSide;
    Frame.BackgroundColor3 = (u32[otherSide] or Assets.Characters[otherSide]).Color;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 3;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 3;
    UIStroke.Color = Color3.new(0, 0, 0);
    UIStroke.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.AnchorPoint = Vector2.new(u155.dir.mine > 0 and 1 or 0, 0);
    Frame2.Position = UDim2.fromScale(u155.dir.mine > 0 and 1 or 0, 0);
    local side = u155.side;
    Frame2.BackgroundColor3 = (u32[side] or Assets.Characters[side]).Color;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 3;
    Frame2.Parent = Frame;
    Frame.Parent = ScreenGui;
    u155.bar = Frame;
    u155.fill = Frame2;
    u155.icons = {};
    makeIcon(u155, "mine", u155.side, u155.opts[u155.side]);
    makeIcon(u155, "other", u155.otherSide, u155.opts[u155.otherSide]);
    local v158 = {};
    local v159 = u155.opts[u155.side];
    v158.mine = v159 and v159.Name or "?";
    local v160 = u155.opts[u155.otherSide];
    v158.other = v160 and v160.Name or "?";
    u155.names = v158;
    u155.scoreMine = label(ScreenGui);
    u155.scoreMine.TextXAlignment = Enum.TextXAlignment.Right;
    u155.scoreOther = label(ScreenGui);
    u155.scoreOther.TextXAlignment = Enum.TextXAlignment.Left;
    local _ = u155.crowd;
    u155.hint = label(ScreenGui);
    u155.hint.TextTransparency = 0.3;
    u155.hint.Font = Arcade;

    if UserInputService.TouchEnabled then
        u155.hint.Text = "";
        local TextButton = Instance.new("TextButton");
        TextButton.AnchorPoint = Vector2.new(1, 0);
        TextButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20);
        TextButton.BackgroundTransparency = 0.35;
        TextButton.Font = Arcade;
        TextButton.Text = "LEAVE";
        TextButton.TextColor3 = Color3.new(1, 1, 1);
        TextButton.ZIndex = 9;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0.3, 0);
        UICorner.Parent = TextButton;
        TextButton.Parent = ScreenGui;
        TextButton.Activated:Connect(function() -- Line: 703
            -- upvalues: u14 (ref)
            u14.quit();
        end);
        u155.leave = TextButton;
        local v161 = LocalPlayer.Character and (LocalPlayer.Character:FindFirstChild("NoCancel") or LocalPlayer.Character:GetAttribute("CircusSpectator"));
        TextButton.Visible = not v161;
        u155.pads = {};

        for i = 1, u155.crowd and 0 or 4 do
            local TextButton2 = Instance.new("TextButton");
            TextButton2.Text = "";
            TextButton2.AutoButtonColor = false;
            TextButton2.BackgroundTransparency = 1;
            TextButton2.ZIndex = 1;
            TextButton2.Parent = ScreenGui;
            local v162 = sprite("note" .. u1[i], TextButton2, 1);
            v162.img.ImageTransparency = 0.55;
            local Frame3 = Instance.new("Frame");
            Frame3.Size = UDim2.fromScale(1, 1);
            Frame3.BackgroundColor3 = u13[i];
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.ZIndex = 0;
            Frame3.Parent = TextButton2;
            u155.pads[i] = {
                button = TextButton2,
                icon = v162,
                glow = Frame3
            };
            TextButton2.InputBegan:Connect(function(p163) -- Line: 726
                -- upvalues: u155 (copy), i (copy), press (ref), padGlow (ref)
                if p163.UserInputType == Enum.UserInputType.Touch then
                    u155.touches[p163] = i;
                    press(u155, i);
                    padGlow(u155, i, true);
                end;
            end);
            local _ = i;
        end;

        table.insert(u155.cons, UserInputService.TouchEnded:Connect(function(p164) -- Line: 734
            -- upvalues: u155 (copy), u2 (ref), padGlow (ref)
            local v165 = u155.touches[p164];

            if v165 then
                u155.touches[p164] = nil;
                local v166 = false;

                for _, v in pairs(u155.touches) do
                    if v == v165 then
                        v166 = true;
                    end;
                end;

                for i in pairs(u155.keysDown) do
                    if u2[i] == v165 then
                        v166 = true;
                    end;
                end;

                if not v166 then
                    local v167 = u155;
                    v167.held[v165] = false;
                    local v168 = v167.strums.mine[v165];

                    if v168.state == "press" or v168.state == "confirm" and v168.sustain then
                        v168.state = "static";
                        v168.sustain = false;
                    end;

                    padGlow(u155, v165, false);
                end;
            end;
        end));
    else
        u155.hint.Text = "";
    end;

    u155.padUi = {};

    if not u155.crowd then
        u155.glyphs = {};

        for i = 1, 4 do
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.AnchorPoint = Vector2.new(0.5, 1);
            ImageLabel.ZIndex = 3;
            ImageLabel.Parent = ScreenGui;
            u155.glyphs[i] = ImageLabel;
            table.insert(u155.padUi, ImageLabel);
            local _ = i;
        end;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.BackgroundTransparency = 1;
    Frame3.AnchorPoint = Vector2.new(0.5, 0);
    Frame3.ZIndex = 6;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = Frame3;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.LayoutOrder = 1;
    ImageLabel.ZIndex = 6;
    ImageLabel.Parent = Frame3;
    local v169 = label(Frame3);
    v169.LayoutOrder = 2;
    v169.Text = "LEAVE";
    v169.AutomaticSize = Enum.AutomaticSize.X;
    Frame3.Parent = ScreenGui;
    u155.padQuit = {
        frame = Frame3,
        glyph = ImageLabel,
        text = v169
    };
    table.insert(u155.padUi, Frame3);

    local function showPad() -- Line: 794
        -- upvalues: UserInputService (ref), ImageLabel (copy), u3 (ref), u155 (copy), u5 (ref), LocalPlayer (ref), Frame3 (copy)
        local Name = UserInputService:GetLastInputType().Name;
        local v170;

        if string.sub(Name, 1, 7) == "Gamepad" then
            v170 = true;
        else
            v170 = UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled and not UserInputService.TouchEnabled;
        end;

        if v170 then
            ImageLabel.Image = UserInputService:GetImageForKeyCode(u3[1]);

            if u155.glyphs then
                for i, v in ipairs(u155.glyphs) do
                    v.Image = UserInputService:GetImageForKeyCode(u5[i]);
                end;
            end;
        end;

        for _, v in ipairs(u155.padUi) do
            v.Visible = v170;
        end;

        if LocalPlayer.Character and (LocalPlayer.Character:FindFirstChild("NoCancel") or LocalPlayer.Character:GetAttribute("CircusSpectator")) then
            Frame3.Visible = false;
        end;
    end;

    showPad();
    table.insert(u155.cons, UserInputService.LastInputTypeChanged:Connect(showPad));
    table.insert(u155.cons, UserInputService.InputBegan:Connect(function(p171, p172) -- Line: 814
        -- upvalues: u14 (ref)
        if not p172 and p171.UserInputType == Enum.UserInputType.MouseButton1 then
            u14.quit();
        end;
    end));
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
end;

local function layout(p173) -- Line: 822
    -- upvalues: setSprite (copy), u1 (copy)
    local ViewportSize = workspace.CurrentCamera.ViewportSize;

    if p173.vp == ViewportSize then
        return;
    end;

    p173.vp = ViewportSize;
    local v174 = ViewportSize.Y / 720;
    p173.k = v174;
    p173.noteScale = v174 * 1;
    p173.strumY = 115 * v174;
    p173.laneX = {
        mine = {},
        other = {}
    };

    for i = 1, 4 do
        p173.laneX.mine[i] = ViewportSize.X / 2 + p173.dir.mine * 320 * v174 + (i - 2.5) * 112 * v174;
        p173.laneX.other[i] = ViewportSize.X / 2 + p173.dir.other * 320 * v174 + (i - 2.5) * 112 * v174;
        local _ = i;
    end;

    p173.pxPerSec = 450 * p173.speed * v174;
    p173.ahead = (ViewportSize.Y - p173.strumY + 80 * v174) / p173.pxPerSec;
    p173.bar.Size = UDim2.fromOffset(600 * v174, 18 * v174);
    p173.bar.Position = UDim2.fromOffset(ViewportSize.X / 2, ViewportSize.Y - 72 * v174);

    for i, v in pairs({
        mine = p173.scoreMine,
        other = p173.scoreOther
    }) do
        local v175 = p173.dir[i] > 0;
        v.Size = UDim2.fromOffset(300 * v174, 26 * v174);
        v.AnchorPoint = Vector2.new(v175 and 1 or 0, 0);
        v.TextXAlignment = v175 and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left;
        v.Position = UDim2.fromOffset(ViewportSize.X / 2 + p173.dir[i] * 300 * v174, ViewportSize.Y - 52 * v174);
        v.TextSize = 20 * v174;
    end;

    p173.hint.Size = UDim2.fromOffset(300 * v174, 20 * v174);
    p173.hint.AnchorPoint = Vector2.new(0.5, 0);
    p173.hint.Position = UDim2.fromOffset(ViewportSize.X / 2, ViewportSize.Y - 24 * v174);
    p173.hint.TextSize = 14 * v174;

    if p173.leave then
        p173.leave.Size = UDim2.fromOffset(110 * v174, 44 * v174);
        p173.leave.Position = UDim2.fromOffset(ViewportSize.X - 16 * v174, 16 * v174);
        p173.leave.TextSize = 20 * v174;
    end;

    if p173.pads and p173.pads[1] then
        for i = 1, 4 do
            local v176 = p173.pads[i];
            v176.button.Position = UDim2.fromOffset((i - 1) * ViewportSize.X / 4, 0);
            v176.button.Size = UDim2.fromOffset(ViewportSize.X / 4, ViewportSize.Y);
            setSprite(v176.icon, "note" .. u1[i], v174 * 1.2);
            v176.icon.img.Position = UDim2.new(0.5, 0, 1, -160 * v174);
            local _ = i;
        end;
    end;

    p173.padQuit.frame.Size = UDim2.fromOffset(300 * v174, 26 * v174);
    p173.padQuit.glyph.Size = UDim2.fromOffset(26 * v174, 26 * v174);
    p173.padQuit.text.Size = UDim2.fromOffset(0, 26 * v174);
    p173.padQuit.text.TextSize = 18 * v174;

    if p173.glyphs then
        for _, v in ipairs(p173.glyphs) do
            v.Size = UDim2.fromOffset(30 * v174, 30 * v174);
        end;
    end;
end;

local function spawnVisual(p177, p178, p179) -- Line: 878
    -- upvalues: sprite (copy), u1 (copy)
    local v180 = p178.mine and "mine" or "other";

    if p177.crowd and p178.t + p178.l < p179 - 0.3 then
        p178.who = v180;
        p178.done = true;

        return;
    end;

    if p178.l > 0 then
        p178.body = sprite("hold" .. u1[p178.lane], p177.gui, 1);
        p178.body.img.AnchorPoint = Vector2.new(0.5, 0);
        p178.tail = sprite("end" .. u1[p178.lane], p177.gui, 1);
        p178.tail.img.AnchorPoint = Vector2.new(0.5, 1);
    end;

    p178.head = sprite("note" .. u1[p178.lane], p177.gui, 2);
    p178.who = v180;
    table.insert(p177.live, p178);
end;

local function removeVisual(p181) -- Line: 896
    for _, v in ipairs({ "head", "body", "tail" }) do
        if p181[v] then
            p181[v].img:Destroy();
            p181[v] = nil;
        end;
    end;
end;

local function drawNote(p182, p183, p184) -- Line: 905
    -- upvalues: setSprite (copy), Assets (copy)
    local v185 = p182.laneX[p183.who][p183.lane];
    local v186 = p182.strumY + (p182.topShift or 0);
    local v187 = v186 + (p183.t - p184) * p182.pxPerSec;
    local noteScale = p182.noteScale;

    if p183.head then
        setSprite(p183.head, p183.head.name, noteScale);
        p183.head.img.Position = UDim2.fromOffset(v185, v187);

        if p183.missed then
            p183.head.img.ImageTransparency = 0.6;
        end;
    end;

    if not p183.body then
        return v187;
    end;

    local v188 = v186 + (p183.t + p183.l - p184) * p182.pxPerSec;
    local v189 = (p183.hit and p183.holding or p183.ghost) and v186 and v186 or v187;
    local v190 = Assets.Sprites[p183.tail.name];
    local v191 = v190[4] * noteScale;
    local v192 = v188 - v191 - v189;

    if v188 <= v189 or p183.hit and not p183.holding then
        p183.body.img.Visible = false;
        p183.tail.img.Visible = false;

        return v188;
    end;

    p183.body.img.Visible = v192 > 0;
    local body = p183.body;
    local name = p183.body.name;
    local v193 = Assets.Sprites[name];

    if body.name ~= name then
        body.img.ImageRectOffset = Vector2.new(v193[1], v193[2]);
        body.img.ImageRectSize = Vector2.new(v193[3], v193[4]);
        body.name = name;
    end;

    p183.body.img.Size = UDim2.fromOffset(v190[3] * noteScale, (math.max(v192, 0)));
    p183.body.img.Position = UDim2.fromOffset(v185, v189);
    p183.tail.img.Visible = true;
    setSprite(p183.tail, p183.tail.name, noteScale);
    local math_max_ret = math.max(v188 - v191, v189);
    p183.tail.img.Size = UDim2.fromOffset(v190[3] * noteScale, v188 - math_max_ret);
    p183.tail.img.Position = UDim2.fromOffset(v185, v188);
    local v194 = p183.missed and 0.6 or 0;
    p183.body.img.ImageTransparency = v194;
    p183.tail.img.ImageTransparency = v194;

    return v188;
end;

local function slideAmount(p195, p196) -- Line: 945
    local os_clock_ret = os.clock();
    local v197 = (1 - math.clamp((os_clock_ret - p195.shownAt - p196) / 0.55, 0, 1)) ^ 3;

    if p195.hideAt then
        local math_clamp_ret = math.clamp((os_clock_ret - p195.hideAt) / 0.35, 0, 1);
        v197 = math.max(v197, math_clamp_ret * math_clamp_ret);
    end;

    return v197;
end;

local function strumY(p198, p199, p200) -- Line: 956
    local strumY = p198.strumY;
    local v201 = 230 * p198.k;
    local v202 = ((p198.dir[p199] < 0 and 0 or 4) + p200 - 1) * 0.05;
    local os_clock_ret = os.clock();
    local v203 = (1 - math.clamp((os_clock_ret - p198.shownAt - v202) / 0.55, 0, 1)) ^ 3;

    if p198.hideAt then
        local math_clamp_ret = math.clamp((os_clock_ret - p198.hideAt) / 0.35, 0, 1);
        v203 = math.max(v203, math_clamp_ret * math_clamp_ret);
    end;

    return strumY - v201 * v203;
end;

local function placeHud(p204) -- Line: 960
    -- upvalues: Assets (copy), u1 (copy)
    local vp = p204.vp;
    local k = p204.k;
    local botShift = p204.botShift;
    p204.bar.Position = UDim2.fromOffset(vp.X / 2, vp.Y - 72 * k + botShift);
    p204.scoreMine.Position = UDim2.fromOffset(vp.X / 2 + p204.dir.mine * 300 * k, vp.Y - 52 * k + botShift);
    p204.scoreOther.Position = UDim2.fromOffset(vp.X / 2 + p204.dir.other * 300 * k, vp.Y - 52 * k + botShift);
    p204.hint.Position = UDim2.fromOffset(vp.X / 2, vp.Y - 24 * k + botShift);

    if p204.leave then
        p204.leave.Position = UDim2.fromOffset(vp.X - 16 * k, 16 * k + p204.topShift);
    end;

    if p204.pads then
        for _, v in ipairs(p204.pads) do
            v.icon.img.Position = UDim2.new(0.5, 0, 1, -160 * k + botShift);
        end;
    end;

    p204.padQuit.frame.Position = UDim2.fromOffset(vp.X / 2, vp.Y - 30 * k + botShift);

    if p204.glyphs then
        for i, v in ipairs(p204.glyphs) do
            local v205 = Assets.Sprites["note" .. u1[i]];
            local UDim2_fromOffset = UDim2.fromOffset;
            local v206 = p204.laneX.mine[i];
            local strumY2 = p204.strumY;
            local v207 = 230 * p204.k;
            local v208 = ((p204.dir.mine < 0 and 0 or 4) + i - 1) * 0.05;
            local os_clock_ret = os.clock();
            local v209 = (1 - math.clamp((os_clock_ret - p204.shownAt - v208) / 0.55, 0, 1)) ^ 3;

            if p204.hideAt then
                local math_clamp_ret = math.clamp((os_clock_ret - p204.hideAt) / 0.35, 0, 1);
                v209 = math.max(v209, math_clamp_ret * math_clamp_ret);
            end;

            v.Position = UDim2_fromOffset(v206, strumY2 - v207 * v209 - v205[4] * p204.noteScale * 0.5 - 4 * k);
        end;
    end;

    if p204.lastSplitX then
        local v210 = 28.84 * k;
        local v211 = vp.Y - 72 * k + botShift;
        p204.icons.mine.img.Position = UDim2.fromOffset(p204.lastSplitX + p204.dir.mine * v210, v211);
        p204.icons.other.img.Position = UDim2.fromOffset(p204.lastSplitX + p204.dir.other * v210, v211);
    end;
end;

local function bumpSpeakers(p212, p213) -- Line: 989
    -- upvalues: TweenService (copy)
    if not p212.speakers then
        return;
    end;

    local v214 = -5 * p212.beat > p213 and 1 or 1 + 0.06 * (1 - p213 % p212.beat / p212.beat) ^ 3;
    local os_clock_ret = os.clock();

    for i, v in ipairs(p212.speakers) do
        if v.model.Parent then
            local v215 = v.landed and 1 or math.clamp((os_clock_ret - p212.shownAt - (i - 1) * 0.3) / 0.35, 0, 1);
            local v216 = 45 * (1 - TweenService:GetValue(v215, Enum.EasingStyle.Quad, Enum.EasingDirection.In));

            if not (v.hit or (v215 <= 0 or v216 >= 0.05)) then
                v.hit = true;
                p212.zoomBump = math.max(p212.zoomBump, i == 1 and 2.5 or 1.2);
                p212.shake = math.max(p212.shake or 0, i == 1 and 0.35 or 0.18);
            end;

            local FNFRider = v.model:FindFirstChild("FNFRider");

            if FNFRider then
                FNFRider = FNFRider.Value;
            end;

            local v217 = v215 >= 1 and (FNFRider or not v.model:GetAttribute("FNFSeated")) and v214 and v214 or 1;
            local v218 = v.base + v.base.UpVector * (v.drop * (v217 - 1) + v216);
            v.model:ScaleTo(v.scale * v217);
            v.model:PivotTo(v218);

            if FNFRider and FNFRider.Parent then
                v.rider = FNFRider;
                v.riderRel = v.riderRel or v.base:ToObjectSpace(FNFRider.CFrame);
                FNFRider.CFrame = v218 * CFrame.new(v.riderRel.Position * v217) * v.riderRel.Rotation;
            end;
        end;
    end;
end;

local function duetSpans(p219) -- Line: 1024
    local v220 = {};
    local v221 = {};

    for _, v in ipairs(p219) do
        table.insert(v.side == "bf" and v221 and v221 or v220, v);
    end;

    local v222 = {};

    for _, v in ipairs(v221) do
        local v223 = v;

        for _, v2 in ipairs(v220) do
            if v223.t <= v2.t + math.max(v2.l or 0, 0) + 0.15 and v2.t <= v223.t + math.max(v223.l or 0, 0) + 0.15 then
                local math_min_ret = math.min(v223.t, v2.t);
                table.insert(v222, math_min_ret);
                break;
            end;
        end;
    end;

    table.sort(v222);
    local v224 = nil;
    local v225 = {};

    for _, v in ipairs(v222) do
        if v224 and v - v224[2] <= 1.5 then
            v224[2] = v;
            v224[3] = v224[3] + 1;
        else
            v224 = { v, v, 1 };
            table.insert(v225, v224);
        end;
    end;

    local v226 = {};

    for _, v in ipairs(v225) do
        if v[3] >= 5 then
            table.insert(v226, { v[1] - 0.5, v[2] + 0.4 });
        end;
    end;

    return v226;
end;

local function inDuet(p227, p228) -- Line: 1058
    for _, v in ipairs(p227.duets or {}) do
        if v[1] <= p228 and p228 <= v[2] then
            return true;
        end;
    end;

    return false;
end;

local function updateCamera(p229, p230, p231) -- Line: 1067
    -- upvalues: inDuet (copy), u33 (ref), TweenService (copy)
    if not p229.stage then
        return;
    end;

    local v232 = 0;

    for _, v in ipairs(p229.camEvents) do
        if v[1] / 1000 > p230 then
            break;
        end;

        v232 = v[2] == 0 and -1 or (v[2] == 2 and 0 or 1);
    end;

    local v233 = inDuet(p229, p230) and 0 or v232;

    if u33.Shots then
        if not p229.shotEnd then
            local v234 = 0;

            for _, v in ipairs(p229.notes) do
                v234 = math.max(v234, v.t + (v.l or 0));
            end;

            p229.shotEnd = v234;
        end;

        if p229.shotEnd + (u33.After or 0.3) < p230 then
            v233 = 0;
        end;
    end;

    p229.camX = p229.camX + (v233 * (u33.Shift or 3) - p229.camX) * (1 - math.exp(-p231 * 3));

    if p230 >= 0 then
        local v235 = 4;
        local v236 = 1;

        for _, v in ipairs(p229.camBops or {}) do
            if v[1] / 1000 > p230 then
                break;
            end;

            v235 = v[2];
            v236 = v[3];
        end;

        local math_floor_ret = math.floor(p230 / p229.beat);

        if math_floor_ret ~= p229.lastBopBeat then
            p229.lastBopBeat = math_floor_ret;

            if v235 > 0 and math_floor_ret % v235 == 0 then
                p229.zoomBump = v236;
            end;
        end;
    end;

    p229.zoomBump = p229.zoomBump * math.exp(-p231 * 5);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    local v237 = p229.stage * Vector3.new(p229.camX * 0.6, u33.Height or 2.5, -(u33.Dist or 18));
    local v238 = p229.stage * Vector3.new(p229.camX, u33.LookY or 1, 0);
    local CFrame_lookAt_ret = CFrame.lookAt(v237, v238);
    local v239 = (u33.Fov or 50) * (1 - 0.03 * p229.zoomBump);
    local Shots = u33.Shots;

    if Shots and (#Shots > 0 and p230 >= 0) then
        local v240 = u33.Early or 0.5;
        local v241 = 0;
        local v242 = nil;
        local v243 = 0;

        for i, v in ipairs(p229.camEvents) do
            if v[1] / 1000 > p230 + v240 then
                break;
            end;

            v242 = v[2];
            v241 = i;
        end;

        if not p229.shotSings then
            p229.shotSings = {};

            for i, v in ipairs(p229.camEvents) do
                local v244 = v[2] == 0 and "bf" or "pico";
                local v245 = v[1] / 1000;
                local v246 = p229.camEvents[i + 1] and (p229.camEvents[i + 1][1] / 1000 or (1 / 0)) or (1 / 0);
                p229.shotSings[i] = false;
                local v247 = i;

                for _, v2 in ipairs(p229.notes) do
                    if v2.side == v244 and (v245 <= v2.t and v2.t < v246) then
                        p229.shotSings[v247] = v2.t;
                        break;
                    end;
                end;
            end;
        end;

        for i = 1, v241 do
            local v248;

            if p229.camEvents[i][2] == v242 and p229.shotSings[i] then
                v243 = v243 + 1;
                v248 = i;
            else
                v248 = i;
            end;
        end;

        local v249 = v243 > 0 and Shots[(v243 - 1) % #Shots + 1] or nil;
        local v250 = (v242 == nil or v242 == 0) and "bf" or "pico";
        local v251 = p229.chars[v250];
        local v252;

        if type(v251) == "table" then
            v252 = v251.char and v251.char:FindFirstChild("Head");
        else
            v252 = false;
        end;

        local v253;

        if v241 > 0 then
            v253 = p229.shotSings[v241] or nil;
        else
            v253 = nil;
        end;

        p229.shotSing = v253;
        local v254;

        if p229.shotEnd == nil then
            v254 = false;
        else
            v254 = p229.shotEnd + (u33.After or 0.3) < p230;
        end;

        local v255 = not v254;

        if v255 then
            if p229.shotSing == nil then
                v255 = false;
            else
                v255 = p229.shotSing - v240 <= p230;
            end;
        end;

        local v256 = inDuet(p229, p230 + v240);
        local v257 = v254 and "end" or v241 .. (v255 and "c" or "w") .. (v256 and "d" or "");
        local v258 = v257 ~= p229.shotKey;

        if v258 then
            p229.shotKey = v257;
            p229.shotT0 = os.clock();
            p229.shotFrom = workspace_CurrentCamera.CFrame;
            p229.shotFromFov = workspace_CurrentCamera.FieldOfView;
        end;

        if v255 and (v249 and (v249.Kind ~= "Wide" and (v242 ~= 2 and (not v256 and v252)))) then
            local v259 = p229.stage.XVector * (v250 == "bf" and 1 or -1);
            local v260 = -p229.stage.ZVector;
            local Position = v252.Position;
            local v261 = 1;

            for _, v in ipairs(game:GetService("CollectionService"):GetTagged("FNFCompanion")) do
                local Owner = v:FindFirstChild("Owner");

                if Owner then
                    if Owner.Value == v251.char then
                        Owner = v:FindFirstChild("Head");
                    else
                        Owner = false;
                    end;
                end;

                if Owner then
                    Position = (Position + Owner.Position) / 2;
                    v261 = u33.DuoReach or 1.4;
                    break;
                end;
            end;

            if v258 or not p229.shotFocus then
                p229.shotFocus = Position;
            else
                p229.shotFocus = p229.shotFocus:Lerp(Position, 1 - math.exp(-p231 * (u33.Follow or 2)));
            end;

            local shotFocus = p229.shotFocus;
            CFrame_lookAt_ret = CFrame.lookAt(shotFocus + v260 * v249.Dist * v261 + v259 * (v249.Lead or 0) + Vector3.new(0, 1, 0) * (v249.Up or 0), shotFocus + Vector3.new(0, 1, 0) * (v249.Aim or 0));
            v239 = (v249.Fov or (u33.Fov or 50)) * (1 - 0.03 * p229.zoomBump);
        end;

        local v262 = u33.Ease or 0;
        local v263;

        if v262 > 0 and p229.shotT0 then
            local v264 = (os.clock() - p229.shotT0) / v262;
            v263 = math.clamp(v264, 0, 1) or 1;
        else
            v263 = 1;
        end;

        if v263 < 1 and p229.shotFrom then
            local Value = TweenService:GetValue(v263, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
            CFrame_lookAt_ret = p229.shotFrom:Lerp(CFrame_lookAt_ret, Value);
            v239 = p229.shotFromFov + (v239 - p229.shotFromFov) * Value;
        end;
    end;

    local v265 = (os.clock() - p229.camIn0) / 0.9;
    local Value = TweenService:GetValue(math.clamp(v265, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);

    if Value < 1 and p229.camFrom then
        CFrame_lookAt_ret = p229.camFrom:Lerp(CFrame_lookAt_ret, Value);
        v239 = p229.savedCam.fov + (v239 - p229.savedCam.fov) * Value;
    end;

    p229.shake = (p229.shake or 0) * math.exp(-p231 * 7);

    if p229.shake > 0.002 then
        local v266 = os.clock() * 28;
        local math_noise_ret = math.noise(v266, 0.3);
        local math_noise_ret2 = math.noise(0.7, v266);
        local v267 = Vector3.new(math_noise_ret, math_noise_ret2, 0) * p229.shake * 2;
        CFrame_lookAt_ret = CFrame_lookAt_ret * CFrame.new(v267) * CFrame.Angles(0, 0, math.noise(v266, 1.7) * p229.shake * 0.08);
    end;

    workspace_CurrentCamera.CFrame = CFrame_lookAt_ret;
    workspace_CurrentCamera.FieldOfView = v239;
end;

local function syncMusic(p268, p269, p270) -- Line: 1214
    local v271 = p268.music[1];

    if not p268.audioGo then
        p268.audioWait = p268.audioWait or os.clock();
        local v272 = true;

        for _, v in ipairs(p268.music) do
            if not v.IsLoaded then
                v272 = false;
            end;
        end;

        if not v272 and os.clock() - p268.audioWait < 2 then
            return;
        end;

        p268.audioGo = true;
    end;

    if v271.IsPlaying then
        p269 = v271.TimePosition or p269;
    end;

    for _, v in ipairs(p268.music) do
        if v.IsLoaded and (not v.IsPlaying and p269 < v.TimeLength - 0.05) then
            v.PlaybackSpeed = 1;
            v.TimePosition = p269;
            v:Play();
        end;
    end;

    if not v271.IsPlaying then
        return;
    end;

    local v273 = v271.TimePosition - p268.serverT();

    if math.abs(v273 - p268.aOff) > 0.35 then
        if os.clock() - p268.lastSync > 3 then
            p268.lastSync = os.clock();
            local v274 = p268.serverT() + p268.aOff;

            for _, v in ipairs(p268.music) do
                if v.IsPlaying then
                    v.TimePosition = v274;
                end;
            end;
        end;
    else
        p268.aOff = p268.aOff + (v273 - p268.aOff) * math.min(1, p270 * 2);
    end;

    for i = 2, #p268.music do
        local v275 = p268.music[i];
        local v276;

        if v275.IsPlaying then
            local v277 = v275.TimePosition - v271.TimePosition;
            v275.PlaybackSpeed = math.abs(v277) < 0.015 and 1 or math.clamp(1 - v277 * 0.4, 0.97, 1.03);
            v276 = i;
        else
            v276 = i;
        end;
    end;
end;

local function hideWeapons(u278) -- Line: 1263
    -- upvalues: Players (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret - (u278.weaponScan or 0) > 0.5 then
        u278.weaponScan = os_clock_ret;
        u278.weaponParts = u278.weaponParts or {};

        local function add(p279) -- Line: 1268
            -- upvalues: u278 (copy)
            for _, descendant in ipairs(p279:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    u278.weaponParts[descendant] = true;
                end;
            end;
        end;

        for _, v in ipairs({ "bf", "pico" }) do
            local v280 = u278.opts[v];

            if typeof(v280) == "Instance" then
                local PlayerFromCharacter = Players:GetPlayerFromCharacter(v280);

                if PlayerFromCharacter then
                    for _, v2 in ipairs(game:GetService("CollectionService"):GetTagged("WeaponModel" .. PlayerFromCharacter.Name)) do
                        if v2:IsDescendantOf(v280) then
                            add(v2);
                        end;
                    end;
                end;

                for _, child in ipairs(v280:GetChildren()) do
                    if child:IsA("Model") and child:GetAttribute("ZombieWeapon") then
                        add(child);
                    end;
                end;
            end;
        end;
    end;

    for i in pairs(u278.weaponParts or {}) do
        if i.LocalTransparencyModifier ~= 1 then
            i.LocalTransparencyModifier = 1;
        end;
    end;
end;

local function update(p281, p282) -- Line: 1301
    -- upvalues: layout (copy), hideWeapons (copy), placeHud (copy), drawNote (copy), u15 (ref), u14 (copy), LocalPlayer (copy), oneShot (copy), sprite (copy), setSprite (copy), TweenService (copy), syncMusic (copy), spawnVisual (copy), hitNote (copy), missNote (copy), sing (copy), removeVisual (copy), u1 (copy), updateCamera (copy), bumpSpeakers (copy), updateChar (copy), drawIcon (copy)
    layout(p281);
    hideWeapons(p281);
    local k = p281.k;
    local os_clock_ret = os.clock();
    local v283 = (1 - math.clamp((os_clock_ret - p281.shownAt - 0) / 0.55, 0, 1)) ^ 3;

    if p281.hideAt then
        local math_clamp_ret = math.clamp((os_clock_ret - p281.hideAt) / 0.35, 0, 1);
        v283 = math.max(v283, math_clamp_ret * math_clamp_ret);
    end;

    p281.topShift = -230 * k * v283;
    local os_clock_ret2 = os.clock();
    local v284 = (1 - math.clamp((os_clock_ret2 - p281.shownAt - 0.12) / 0.55, 0, 1)) ^ 3;

    if p281.hideAt then
        local math_clamp_ret = math.clamp((os_clock_ret2 - p281.hideAt) / 0.35, 0, 1);
        v284 = math.max(v284, math_clamp_ret * math_clamp_ret);
    end;

    p281.botShift = 170 * k * v284;
    placeHud(p281);

    if p281.finished then
        for _, v in ipairs(p281.live) do
            drawNote(p281, v, p281.endT or 0);
        end;

        for _, v in ipairs({ "mine", "other" }) do
            local v285 = v;

            for i = 1, 4 do
                local img = p281.strums[v285][i].img;
                local UDim2_fromOffset = UDim2.fromOffset;
                local v286 = p281.laneX[v285][i];
                local strumY2 = p281.strumY;
                local v287 = 230 * p281.k;
                local v288 = ((p281.dir[v285] < 0 and 0 or 4) + i - 1) * 0.05;
                local os_clock_ret3 = os.clock();
                local v289 = (1 - math.clamp((os_clock_ret3 - p281.shownAt - v288) / 0.55, 0, 1)) ^ 3;

                if p281.hideAt then
                    local math_clamp_ret = math.clamp((os_clock_ret3 - p281.hideAt) / 0.35, 0, 1);
                    v289 = math.max(v289, math_clamp_ret * math_clamp_ret);
                end;

                img.Position = UDim2_fromOffset(v286, strumY2 - v287 * v289);
                local _ = i;
            end;
        end;

        return;
    end;

    local speakers = p281.opts.speakers;

    if type(speakers) == "table" and (#speakers > 0 and p281 == u15) then
        local v290 = false;

        for _, v in ipairs(speakers) do
            if typeof(v) == "Instance" and v.Parent then
                v290 = true;
                break;
            end;
        end;

        if not v290 then
            u14.cancel();

            return;
        end;
    end;

    if p281.opts.session ~= nil and (not p281.circus and p281 == u15) then
        local Character = LocalPlayer.Character;
        local v291;

        if Character then
            v291 = Character:IsDescendantOf(workspace);
        else
            v291 = Character;
        end;

        local v292 = not v291;

        if not v292 then
            if p281.crowd and p281.chars.crowd == nil then
                v292 = false;
            else
                v292 = not Character:FindFirstChild("DoingEmote");
            end;
        end;

        for _, v in ipairs({ "bf", "pico" }) do
            local v293 = p281.opts[v];

            if typeof(v293) == "Instance" and not v293:IsDescendantOf(workspace) then
                v292 = true;
            end;
        end;

        if v292 then
            if p281.lostAt then
                if os.clock() - p281.lostAt > 1.5 then
                    u14.cancel();

                    return;
                end;
            else
                p281.lostAt = os.clock();
            end;
        else
            p281.lostAt = nil;
        end;
    end;

    local v294 = p281.clock();

    if v294 < 0 then
        local math_floor_ret = math.floor((v294 + 5 * p281.beat) / p281.beat);

        if math_floor_ret ~= p281.countTick and (math_floor_ret >= 0 and math_floor_ret <= 3) then
            p281.countTick = math_floor_ret;
            oneShot(p281.countSounds[math_floor_ret + 1], 0.8);
            local v295 = ({ nil, "ready", "set", "go" })[math_floor_ret + 1];

            if v295 then
                local v296 = sprite(v295, p281.gui, 9);
                setSprite(v296, v295, k);
                v296.img.Position = UDim2.fromOffset(p281.vp.X / 2, p281.vp.Y * 0.42);
                TweenService:Create(v296.img, TweenInfo.new(p281.beat, Enum.EasingStyle.Cubic, Enum.EasingDirection.In), {
                    ImageTransparency = 1
                }):Play();
                game:GetService("Debris"):AddItem(v296.img, p281.beat + 0.1);
            end;
        end;
    else
        syncMusic(p281, v294, p282);
    end;

    while p281.nextSpawn <= #p281.notes and p281.notes[p281.nextSpawn].t - v294 < p281.ahead do
        spawnVisual(p281, p281.notes[p281.nextSpawn], v294);
        p281.nextSpawn = p281.nextSpawn + 1;
    end;

    for i = 1, 4 do
        local v297 = p281.queue.mine[i];
        local v298 = p281.qi.mine[i];
        local v299 = i;

        while v298 <= #v297 and (v297[v298].done or v297[v298].hit) do
            v298 = v298 + 1;
        end;

        p281.qi.mine[v299] = v298;
        local v300 = v297[v298];

        if p281.cpu == "both" or p281.crowd and p281.cpu == p281.side then
            if v300 and v300.t <= v294 then
                local math_random_ret = math.random();
                hitNote(p281, v300, v294, 0, math_random_ret < 0.7 and "sick" or (math_random_ret < 0.9 and "good" or (math_random_ret < 0.98 and "bad" or "meh")));
            end;
        elseif v300 and (not p281.crowd and v294 - v300.t > 0.16) then
            missNote(p281, v300, v294);
        end;

        if p281.cpu and (p281.cpu == "both" or p281.cpu ~= p281.side) then
            local v301 = p281.queue.other[v299];
            local v302 = p281.qi.other[v299];

            while v302 <= #v301 and (v301[v302].done or v301[v302].hit) do
                v302 = v302 + 1;
            end;

            p281.qi.other[v299] = v302;
            local v303 = v301[v302];

            if v303 and v303.t <= v294 then
                local math_random_ret = math.random();
                hitNote(p281, v303, v294, 0, math_random_ret < 0.7 and "sick" or (math_random_ret < 0.9 and "good" or (math_random_ret < 0.98 and "bad" or "meh")));
            end;
        end;
    end;

    local v304 = {};

    for i = #p281.live, 1, -1 do
        local v305 = p281.live[i];

        if (p281.pvp and not v305.mine or p281.crowd) and not (v305.hit or (v305.done or (not v305.head or v305.t > v294))) then
            v305.ghost = true;
            v305.head.img:Destroy();
            v305.head = nil;
        end;

        if p281.remoteSides[v305.side] and not (v305.sang or (v305.hit or (v305.done or (v305.t > v294 or p281.chars[v305.side] and p281.chars[v305.side].missStreak)))) then
            v305.sang = true;
            local v306 = p281.chars[v305.side];
            sing(p281, v306, v305.lane, v294, false);

            if v306 then
                v306.poseNote = v305;

                if v305.l > 0 then
                    v306.untilT = math.max(v306.untilT, v305.t + v305.l);
                end;
            end;
        end;

        if v305.holding then
            local v307 = v305.t + v305.l;
            local v308 = 250 * (p281.factor and (p281.factor[v305.side] or 1) or 1);

            if v305.mine and not p281.crowd then
                if p281.held[v305.lane] then
                    v305.earned = (v305.earned or 0) + v308 * p282;
                    local score = p281.score;
                    score.mine = score.mine + v308 * p282;
                    v304[v305.side] = true;

                    if v307 <= v294 then
                        v305.holding = false;
                        v305.done = true;
                        local score2 = p281.score;
                        score2.mine = score2.mine + (v308 * v305.l - v305.earned);
                    end;
                elseif v294 < v307 - 0.12 then
                    v305.holding = false;
                    v305.done = true;
                    v305.dropped = true;
                    local v309 = p281.voices[v305.side];

                    if v309 then
                        v309.Volume = 0;
                    end;

                    if p281.opts.onJudge then
                        task.spawn(p281.opts.onJudge, v305.idx, "drop", 0);
                    end;
                else
                    v305.holding = false;
                    v305.done = true;
                    local score = p281.score;
                    score.mine = score.mine + (v308 * v305.l - (v305.earned or 0));
                end;
            else
                v304[v305.side] = true;
                v305.earned = (v305.earned or 0) + v308 * p282;
                local score = p281.score;
                local who = v305.who;
                score[who] = score[who] + v308 * p282;

                if v307 <= v294 then
                    v305.holding = false;
                    v305.done = true;
                    local score2 = p281.score;
                    local who2 = v305.who;
                    score2[who2] = score2[who2] + (v308 * v305.l - v305.earned);
                    p281.strums[v305.who][v305.lane].sustain = false;
                end;
            end;
        end;

        local v310 = drawNote(p281, v305, v294);
        local v311;

        if (not v305.done or v305.missed) and v310 >= -120 * k or v305.holding then
            v311 = i;
        else
            removeVisual(v305);
            table.remove(p281.live, i);
            v311 = i;
        end;
    end;

    for _, v in ipairs({ "mine", "other" }) do
        local v312 = v;

        for i = 1, 4 do
            local v313 = p281.strums[v312][i];
            local v314 = "static";
            local v315;

            if v313.state == "confirm" then
                v315 = os.clock() - v313.at < 0.05 and "confirm" or "confirmB";
                local sustain = v313.sustain;

                if not sustain then
                    if v312 == "mine" then
                        sustain = p281.held[i];
                    else
                        sustain = false;
                    end;
                end;

                if not sustain and os.clock() - v313.at > 0.15 then
                    v313.state = v312 == "mine" and p281.held[i] and "press" or "static";
                end;
            else
                v315 = v313.state == "press" and "press" or v314;
            end;

            setSprite(v313, (v313.state == "static" and "static" or v315) .. u1[i], p281.noteScale);
            local img = v313.img;
            local UDim2_fromOffset = UDim2.fromOffset;
            local v316 = p281.laneX[v312][i];
            local strumY2 = p281.strumY;
            local v317 = 230 * p281.k;
            local v318 = ((p281.dir[v312] < 0 and 0 or 4) + i - 1) * 0.05;
            local os_clock_ret3 = os.clock();
            local v319 = (1 - math.clamp((os_clock_ret3 - p281.shownAt - v318) / 0.55, 0, 1)) ^ 3;

            if p281.hideAt then
                local math_clamp_ret = math.clamp((os_clock_ret3 - p281.hideAt) / 0.35, 0, 1);
                v319 = math.max(v319, math_clamp_ret * math_clamp_ret);
            end;

            img.Position = UDim2_fromOffset(v316, strumY2 - v317 * v319);
            local _ = i;
        end;
    end;

    updateCamera(p281, v294, p282);
    bumpSpeakers(p281, v294);

    for i, v in pairs(p281.chars) do
        updateChar(p281, v, v294, v304[i]);
    end;

    local v320 = math.clamp((p281.score.mine - p281.score.other) / 8000, -0.5, 0.5) + 0.5;
    p281.shareShown = p281.shareShown + (v320 - p281.shareShown) * math.min(1, p282 * 8);
    p281.fill.Size = UDim2.fromScale(p281.shareShown, 1);
    local math_floor_ret = math.floor(v294 / p281.beat);

    if math_floor_ret ~= p281.lastBeat then
        p281.lastBeat = math_floor_ret;
        p281.bounce = 1.2;
    end;

    p281.bounce = p281.bounce + (1 - p281.bounce) * math.min(1, p282 * 9);
    local v321 = p281.vp.X / 2 + p281.dir.mine * (300 * k - p281.shareShown * 600 * k);
    local v322 = p281.vp.Y - 72 * k + p281.botShift;
    p281.lastSplitX = v321;
    local v323 = k * p281.bounce * 0.7;
    local v324 = p281.shareShown > 0.8;
    drawIcon(p281.icons.mine, p281.shareShown < 0.2, v323);
    drawIcon(p281.icons.other, v324, v323);
    local v325 = 28.84 * k;
    p281.icons.mine.img.Position = UDim2.fromOffset(v321 + p281.dir.mine * v325, v322);
    p281.icons.other.img.Position = UDim2.fromOffset(v321 + p281.dir.other * v325, v322);
    p281.scoreMine.Text = ("%s  %d"):format(p281.names.mine, (math.floor(p281.score.mine + 0.5)));
    p281.scoreOther.Text = ("%s  %d"):format(p281.names.other, (math.floor(p281.score.other + 0.5)));
    local v326 = not p281.finalSent and (p281.myEnd or 0) + 0.05 <= v294;

    if p281.opts.onScore and (v326 or os.clock() - (p281.lastScoreSent or 0) >= 1) then
        if v326 then
            p281.finalSent = true;
        end;

        p281.lastScoreSent = os.clock();
        task.spawn(p281.opts.onScore, (math.floor(p281.score.mine + 0.5)));
    end;

    if p281.finishAt <= v294 then
        u14.finish();
    end;
end;

local function cleanup(p327, u328) -- Line: 1526
    -- upvalues: u15 (ref), RunService (copy), ContextActionService (copy), showHud (copy), LocalPlayer (copy), TweenService (copy), u14 (copy)
    if p327.cleaned then
        return;
    end;

    p327.cleaned = true;

    if u15 == p327 then
        u15 = nil;
    end;

    RunService:UnbindFromRenderStep("FNFGame");
    ContextActionService:UnbindAction("FNFLanes");
    ContextActionService:UnbindAction("FNFQuit");

    for _, v in ipairs(p327.cons) do
        v:Disconnect();
    end;

    if p327.gui then
        p327.gui:Destroy();
    end;

    pcall(showHud, p327);

    for i in pairs(p327.weaponParts or {}) do
        i.LocalTransparencyModifier = 0;
    end;

    if p327.savedCam then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local CFrame2 = workspace_CurrentCamera.CFrame;
        local FieldOfView = workspace_CurrentCamera.FieldOfView;
        local fov = p327.savedCam.fov;
        workspace_CurrentCamera.CFrame = p327.camFrom or CFrame2;
        workspace_CurrentCamera.CameraType = p327.savedCam.type == Enum.CameraType.Scriptable and Enum.CameraType.Custom or p327.savedCam.type;
        local v329 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

        if v329 and workspace_CurrentCamera.CameraType == Enum.CameraType.Custom then
            workspace_CurrentCamera.CameraSubject = v329;
        end;

        RunService:UnbindFromRenderStep("FNFCamOut");
        RunService:UnbindFromRenderStep("FNFCamOutUndo");

        if u328 then
            workspace_CurrentCamera.FieldOfView = fov;
        else
            local os_clock_ret = os.clock();
            local u330 = nil;
            RunService:BindToRenderStep("FNFCamOutUndo", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 1564
                -- upvalues: u330 (ref), workspace_CurrentCamera (copy)
                if u330 then
                    workspace_CurrentCamera.CFrame = u330;
                end;
            end);
            RunService:BindToRenderStep("FNFCamOut", Enum.RenderPriority.Camera.Value + 1, function() -- Line: 1569
                -- upvalues: u330 (ref), workspace_CurrentCamera (copy), TweenService (ref), os_clock_ret (copy), CFrame2 (copy), FieldOfView (copy), fov (copy), RunService (ref)
                u330 = workspace_CurrentCamera.CFrame;
                local v331 = (os.clock() - os_clock_ret) / 0.8;
                local Value = TweenService:GetValue(math.clamp(v331, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
                workspace_CurrentCamera.CFrame = CFrame2:Lerp(u330, Value);
                workspace_CurrentCamera.FieldOfView = FieldOfView + (fov - FieldOfView) * Value;

                if Value >= 1 then
                    RunService:UnbindFromRenderStep("FNFCamOut");
                    RunService:UnbindFromRenderStep("FNFCamOutUndo");
                end;
            end);
        end;
    end;

    if p327.myHum and p327.myHum.Parent then
        p327.myHum.AutoRotate = p327.savedAutoRotate;
    end;

    for _, v in ipairs(p327.speakers or {}) do
        pcall(function() -- Line: 1585
            -- upvalues: v (copy)
            if v.model.Parent then
                v.model:ScaleTo(v.scale);
                v.model:PivotTo(v.base);
            end;

            if v.rider and (v.riderRel and v.rider.Parent) then
                v.rider.CFrame = v.base * v.riderRel;
            end;
        end);
    end;

    for _, v in ipairs(p327.sounds) do
        v:Destroy();
    end;

    local u332 = p327.muted or {};
    task.delay(1, function() -- Line: 1599
        -- upvalues: u332 (copy)
        for i in pairs(u332) do
            if i.IsPlaying and i.WeightTarget < 0.001 then
                i:AdjustWeight(1, 0.15);
            end;
        end;
    end);

    for _, v in pairs(p327.chars) do
        if v then
            pcall(function() -- Line: 1608
                -- upvalues: v (copy), u328 (copy)
                v.idle:Stop(u328 and 0 or 0.25);

                if v.nameHum and (v.nameHum.Parent and v.nameHum.DisplayDistanceType == Enum.HumanoidDisplayDistanceType.None) then
                    v.nameHum.DisplayDistanceType = v.nameType;
                end;

                if v.intro then
                    local intro = v.intro;
                    intro:Stop(u328 and 0 or 0.25);
                    task.delay(0.3, function() -- Line: 1616
                        -- upvalues: intro (copy)
                        intro:Destroy();
                    end);
                end;

                if v.result then
                    v.result:Stop(u328 and 0 or 0.25);
                end;

                if v.bops then
                    require(script.Parent:WaitForChild("Stage")).gfBopsStop(v.bops, u328 and 0 or 0.25);
                end;

                for _, v2 in ipairs(v.sing) do
                    v2:Stop(u328 and 0 or 0.1);
                end;

                local idle = v.idle;
                local sing2 = v.sing;
                local result = v.result;
                task.delay(0.3, function() -- Line: 1630
                    -- upvalues: idle (copy), sing2 (copy), result (copy)
                    idle:Destroy();

                    for _, v2 in ipairs(sing2) do
                        v2:Destroy();
                    end;

                    if result then
                        result:Destroy();
                    end;
                end);

                if v.flash then
                    v.flash:Destroy();
                end;
            end);
        end;
    end;

    if p327.crowd and (p327.cancelled and p327.opts) then
        local opts = p327.opts;
        task.defer(function() -- Line: 1647
            -- upvalues: u14 (ref), opts (copy)
            u14.audience({
                session = opts.session,
                song = opts.song,
                difficulty = opts.difficulty,
                startAt = opts.startAt,
                speakers = opts.speakers,
                bf = opts.bf,
                pico = opts.pico
            });
        end);
    end;
end;

function u14.preload() -- Line: 1653
    -- upvalues: Assets (copy), ContentProvider (copy)
    local u333 = {};
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Image = Assets.Atlas;
    table.insert(u333, ImageLabel);

    for _, v in ipairs(Assets.Miss) do
        local Sound = Instance.new("Sound");
        Sound.SoundId = v;
        table.insert(u333, Sound);
    end;

    task.spawn(function() -- Line: 1663
        -- upvalues: ContentProvider (ref), u333 (copy)
        pcall(ContentProvider.PreloadAsync, ContentProvider, u333);
    end);
end;

local function circusDuel(p334) -- Line: 1668
    -- upvalues: LocalPlayer (copy)
    for _, v in ipairs({ "bf", "pico" }) do
        local v335 = p334[v];

        if typeof(v335) == "Instance" and v335:FindFirstChild("NoCancel") then
            return true;
        end;
    end;

    local v336;

    if LocalPlayer.Character == nil then
        v336 = false;
    else
        v336 = LocalPlayer.Character:GetAttribute("CircusSpectator") ~= nil;
    end;

    return v336;
end;

local function finishTime(p337, p338) -- Line: 1678
    -- upvalues: Assets (copy)
    local v339 = 0;

    for _, v in ipairs(p337.Notes[p338]) do
        v339 = math.max(v339, (v[1] + v[3]) / 1000);
    end;

    return v339 + Assets.Result.Delay;
end;

function u14.start(p340) -- Line: 1686
    -- upvalues: u15 (ref), cleanup (copy), Songs (copy), applyBinds (copy), u32 (ref), u33 (ref), circusDuel (copy), finishTime (copy), u9 (copy), SoundService (copy), Assets (copy), charState (copy), LocalPlayer (copy), Players (copy), muteTrack (copy), RunService (copy), muteRemote (copy), crowdState (copy), buildUi (copy), layout (copy), duetSpans (copy), ContextActionService (copy), u2 (copy), press (copy), padGlow (copy), u12 (copy), u4 (copy), UserInputService (copy), u14 (copy), u3 (copy), update (copy)
    if u15 then
        cleanup(u15, true);
    end;

    local v341 = require(Songs:WaitForChild(p340.song or "Blammed"));
    applyBinds(v341.Binds or "Blammed");
    u32 = v341.Cast or {};
    u33 = circusDuel(p340) and (v341.Framing or {}) or {};
    local v342 = p340.difficulty or "hard";
    local u343 = {
        shareShown = 0.5,
        bounce = 1,
        lastSync = 0,
        nextSpawn = 1,
        opts = p340,
        side = p340.side or "bf",
        cpu = p340.cpu,
        crowd = p340.mode == "crowd"
    };
    u343.pvp = not p340.cpu and p340.mode ~= "crowd";
    u343.circus = circusDuel(p340);
    u343.beat = 60 / v341.Bpm;
    u343.length = v341.Length;
    u343.finishAt = circusDuel(p340) and v341.Length + 0.5 or finishTime(v341, v342);
    u343.speed = v341.ScrollSpeed[v342] or 2;
    u343.notes = {};
    u343.live = {};
    u343.queue = {
        mine = { {}, {}, {}, {} },
        other = { {}, {}, {}, {} }
    };
    u343.qi = {
        mine = { 1, 1, 1, 1 },
        other = { 1, 1, 1, 1 }
    };
    u343.held = { false, false, false, false };
    u343.touches = {};
    u343.keysDown = {};
    u343.camBops = v341.CameraBop;
    u343.score = {
        mine = 0,
        other = 0
    };
    u343.combo = {
        mine = 0,
        other = 0
    };
    u343.misses = {
        mine = 0,
        other = 0
    };
    u343.cons = {};
    u343.sounds = {};
    u343.music = {};
    u343.voices = {};
    u343.chars = {};
    u343.otherSide = u343.side == "bf" and "pico" or "bf";
    local v344;

    if u343.side == "pico" then
        v344 = not u343.crowd;
    else
        v344 = false;
    end;

    u343.dir = {
        mine = v344 and -1 or 1,
        other = v344 and 1 or -1
    };
    local startAt = p340.startAt;
    u343.aOff = 0;

    function u343.serverT() -- Line: 1732
        -- upvalues: startAt (copy)
        return workspace:GetServerTimeNow() - startAt;
    end;

    function u343.clock() -- Line: 1735
        -- upvalues: startAt (copy), u343 (copy)
        return workspace:GetServerTimeNow() - startAt + u343.aOff;
    end;

    for i, v in ipairs(v341.Notes[v342]) do
        local v345 = v[2];
        local v346 = {
            idx = i,
            t = v[1] / 1000,
            l = v[3] / 1000,
            lane = v345 % 4 + 1,
            side = v345 < 4 and "bf" or "pico"
        };
        v346.mine = v346.side == u343.side;
        table.insert(u343.notes, v346);
        table.insert(u343.queue[v346.mine and "mine" or "other"][v346.lane], v346);
    end;

    u343.myEnd = 0;
    local v347 = {
        bf = 0,
        pico = 0
    };

    for _, v in ipairs(u343.notes) do
        local side = v.side;
        v347[side] = v347[side] + (u9[1][3] + math.max(v.l, 0) * 250);

        if v.mine then
            local myEnd = u343.myEnd;
            local v348 = v.t + math.max(v.l, 0);
            u343.myEnd = math.max(myEnd, v348);
        end;
    end;

    local math_max_ret = math.max(v347.bf, v347.pico);
    u343.factor = {
        bf = v347.bf > 0 and (math_max_ret / v347.bf or 1) or 1,
        pico = v347.pico > 0 and math_max_ret / v347.pico or 1
    };
    local v349 = u343.serverT();

    if v349 > 0 and not u343.crowd then
        for _, v in ipairs(u343.notes) do
            if v.t < v349 then
                v.done = true;
            end;
        end;

        while u343.nextSpawn <= #u343.notes and u343.notes[u343.nextSpawn].done do
            u343.nextSpawn = u343.nextSpawn + 1;
        end;
    end;

    u343.songVolume = (v341.Volume or 1) * (u343.circus and 1.15 or 1);
    local Inst = v341.Inst;
    local songVolume = u343.songVolume;
    local Sound = Instance.new("Sound");
    Sound.SoundId = Inst;
    Sound.Volume = songVolume or 1;
    Sound.SoundGroup = nil;
    Sound.Parent = SoundService;
    table.insert(u343.music, Sound);

    for i, v in pairs(v341.Voices) do
        local songVolume2 = u343.songVolume;
        local Sound2 = Instance.new("Sound");
        Sound2.SoundId = v;
        Sound2.Volume = songVolume2 or 1;
        Sound2.SoundGroup = nil;
        Sound2.Parent = SoundService;
        u343.voices[i] = Sound2;
        table.insert(u343.music, Sound2);
    end;

    for _, v in ipairs(u343.music) do
        table.insert(u343.sounds, v);
    end;

    u343.missSounds = {};

    for _, v in ipairs(Assets.Miss) do
        local Sound2 = Instance.new("Sound");
        Sound2.SoundId = v;
        Sound2.Volume = 0.3;
        Sound2.SoundGroup = SoundService:FindFirstChild("Sounds") or nil;
        Sound2.Parent = SoundService;
        table.insert(u343.missSounds, Sound2);
        table.insert(u343.sounds, Sound2);
    end;

    u343.countSounds = {};

    for _, v in ipairs(Assets.Countdown) do
        local Sound2 = Instance.new("Sound");
        Sound2.SoundId = v;
        Sound2.Volume = 0.8;
        Sound2.SoundGroup = SoundService:FindFirstChild("Sounds") or nil;
        Sound2.Parent = SoundService;
        table.insert(u343.countSounds, Sound2);
        table.insert(u343.sounds, Sound2);
    end;

    if u343.cpu == "both" then
        u343.chars.bf = charState(p340.bf, "bf");
        u343.chars.pico = charState(p340.pico, "pico");
    else
        if not u343.crowd then
            u343.chars[u343.side] = charState(p340[u343.side], u343.side);
        end;

        if u343.cpu then
            u343.chars[u343.cpu] = charState(p340[u343.cpu], u343.cpu);
        end;
    end;

    u343.muted = {};
    u343.remoteSides = {};
    u343.fnfIds = {};

    for _, v in pairs({
        Assets.Characters.bf,
        Assets.Characters.pico,
        u32.bf or Assets.Characters.bf,
        u32.pico or Assets.Characters.pico
    }) do
        u343.fnfIds[tostring(v.Idle):match("%d+") or ""] = true;
        local v350 = v;

        for _, v2 in ipairs(v.Sing) do
            u343.fnfIds[tostring(v2):match("%d+") or ""] = true;
        end;

        for _, v2 in ipairs({ "Win", "Lose", "IntroIdle" }) do
            if v350[v2] then
                u343.fnfIds[tostring(v350[v2]):match("%d+") or ""] = true;
            end;
        end;
    end;

    if u343.cpu ~= "both" then
        for _, v in ipairs({ "bf", "pico" }) do
            local v351 = p340[v];

            if not (u343.chars[v] or (v == u343.cpu or (typeof(v351) ~= "Instance" or (v351 == LocalPlayer.Character or not Players:GetPlayerFromCharacter(v351))))) then
                u343.chars[v] = charState(v351, v);

                if u343.chars[v] then
                    u343.remoteSides[v] = true;
                end;
            end;
        end;
    end;

    for i in pairs(u343.remoteSides) do
        local u352 = u343.chars[i];
        local v353 = u352 and u352.char and u352.char:FindFirstChildOfClass("Humanoid");

        if v353 then
            v353 = v353:FindFirstChildOfClass("Animator");
        end;

        if v353 then
            table.insert(u343.cons, v353.AnimationPlayed:Connect(function(p354) -- Line: 1832
                -- upvalues: muteTrack (ref), u343 (copy), u352 (copy)
                muteTrack(u343, u352, p354);
            end));
        end;
    end;

    if next(u343.remoteSides) then
        table.insert(u343.cons, RunService.PreAnimation:Connect(function() -- Line: 1838
            -- upvalues: muteRemote (ref), u343 (copy)
            muteRemote(u343);
        end));
    end;

    local v355 = u343.crowd and (p340.role and Assets.Crowd) and Assets.Crowd[p340.role];

    if v355 then
        u343.chars.crowd = crowdState(LocalPlayer.Character, v355);
    end;

    buildUi(u343);
    layout(u343);
    local Character = LocalPlayer.Character;

    if Character then
        local Accessory = Instance.new("Accessory");
        Accessory.Name = "HideUlt";
        Accessory:SetAttribute("Force", true);
        Accessory.Parent = Character;
        u343.hud = Accessory;

        if shared.BackpackVisibility then
            shared.BackpackVisibility(false);
        end;
    end;

    local v356 = p340.bf and p340.bf:FindFirstChild("HumanoidRootPart");
    local v357 = p340.pico and p340.pico:FindFirstChild("HumanoidRootPart");
    u343.camEvents = v341.Camera or {};
    u343.duets = duetSpans(u343.notes);
    u343.camX = 0;
    u343.zoomBump = 0;

    if v356 and v357 then
        u343.stage = p340.stage or require(script.Parent:WaitForChild("Stage")).frame(v356.Position, v357.Position);
        local workspace_CurrentCamera = workspace.CurrentCamera;
        u343.savedCam = {
            type = workspace_CurrentCamera.CameraType,
            fov = workspace_CurrentCamera.FieldOfView
        };
        u343.camFrom = workspace_CurrentCamera.CFrame;
        u343.camIn0 = os.clock();
    end;

    if type(p340.speakers) == "table" then
        u343.speakers = {};

        for _, v in ipairs(p340.speakers) do
            if typeof(v) == "Instance" and v:IsA("Model") then
                local Pivot = v:GetPivot();
                local BoundingBox, v358 = v:GetBoundingBox();
                local speakers = u343.speakers;
                local v359 = {
                    model = v,
                    base = Pivot,
                    scale = v:GetScale(),
                    size = v358.Magnitude,
                    drop = Pivot.Position.Y - (BoundingBox.Position.Y - v358.Y / 2)
                };
                table.insert(speakers, v359);
            end;
        end;

        table.sort(u343.speakers, function(p360, p361) -- Line: 1871
            return p360.size > p361.size;
        end);

        for _, v in ipairs(u343.speakers) do
            v.landed = u343.chars.crowd ~= nil;
            v.hit = v.landed;

            if not v.landed then
                v.model:PivotTo(v.base + v.base.UpVector * 45);
            end;
        end;
    end;

    u343.shownAt = os.clock();
    u343.topShift = 0;
    u343.botShift = 0;
    local v362 = p340[u343.side];
    local v363;

    if v362 then
        v363 = v362:FindFirstChildOfClass("Humanoid");
    else
        v363 = v362;
    end;

    local v364;

    if v362 then
        v364 = v362:FindFirstChild("HumanoidRootPart");
    else
        v364 = v362;
    end;

    local v365 = p340[u343.otherSide];

    if v365 then
        v365 = v365:FindFirstChild("HumanoidRootPart");
    end;

    if v362 == LocalPlayer.Character and (v363 and v364) then
        u343.myHum = v363;
        u343.savedAutoRotate = v363.AutoRotate;
        v363.AutoRotate = false;

        if v365 then
            v364.CFrame = CFrame.lookAt(v364.Position, (Vector3.new(v365.Position.X, v364.Position.Y, v365.Position.Z)));
        end;
    end;

    u15 = u343;

    local function v373(p366, p367, p368) -- Line: 1899
        -- upvalues: u2 (ref), u343 (copy), press (ref), padGlow (ref)
        local v369 = u2[p368.KeyCode];

        if v369 then
            if p367 == Enum.UserInputState.Begin then
                u343.keysDown[p368.KeyCode] = true;
                press(u343, v369);
            elseif p367 == Enum.UserInputState.End or p367 == Enum.UserInputState.Cancel then
                u343.keysDown[p368.KeyCode] = nil;
                local v370 = false;

                for i in pairs(u343.keysDown) do
                    if u2[i] == v369 then
                        v370 = true;
                    end;
                end;

                for _, v in pairs(u343.touches) do
                    if v == v369 then
                        v370 = true;
                    end;
                end;

                if not v370 then
                    local v371 = u343;
                    v371.held[v369] = false;
                    local v372 = v371.strums.mine[v369];

                    if v372.state == "press" or v372.state == "confirm" and v372.sustain then
                        v372.state = "static";
                        v372.sustain = false;
                    end;

                    padGlow(u343, v369, false);
                end;
            end;
        end;

        return Enum.ContextActionResult.Sink;
    end;

    local v374 = {};

    for _, v in ipairs(u4) do
        if not u2[v] then
            table.insert(v374, v);
        end;
    end;

    for i in pairs(u2) do
        table.insert(v374, i);
    end;

    ContextActionService:BindActionAtPriority("FNFLanes", v373, false, u12, table.unpack(v374));

    for _, v in ipairs({ UserInputService.WindowFocusReleased, game:GetService("GuiService").MenuOpened }) do
        table.insert(u343.cons, v:Connect(function() -- Line: 1938
            -- upvalues: u343 (copy)
            table.clear(u343.keysDown);

            for i = 1, 4 do
                local v375;

                if u343.held[i] then
                    local v376 = u343;
                    v376.held[i] = false;
                    local v377 = v376.strums.mine[i];

                    if v377.state == "press" or v377.state == "confirm" and v377.sustain then
                        v377.state = "static";
                        v377.sustain = false;
                        v375 = i;
                    else
                        v375 = i;
                    end;
                else
                    v375 = i;
                end;
            end;
        end));
    end;

    ContextActionService:BindActionAtPriority("FNFQuit", function(p378, p379) -- Line: 1947
        -- upvalues: LocalPlayer (ref), u14 (ref)
        if LocalPlayer.Character and LocalPlayer.Character:GetAttribute("CircusSpectator") then
            return Enum.ContextActionResult.Pass;
        end;

        if p379 == Enum.UserInputState.Begin then
            u14.quit();
        end;

        return Enum.ContextActionResult.Sink;
    end, false, u12, table.unpack(u3));
    RunService:BindToRenderStep("FNFGame", Enum.RenderPriority.Last.Value, function(p380) -- Line: 1956
        -- upvalues: update (ref), u343 (copy)
        update(u343, p380);
    end);

    return u343;
end;

function u14.remoteResult(p381, p382) -- Line: 1962
    -- upvalues: u15 (ref), missNote (copy), hitNote (copy)
    local v383 = u15;

    if not v383 or v383.cpu == "both" then
        return;
    end;

    if type(p381) == "number" and p381 < 0 then
        local v384 = -p381 - 1;
        local v385 = v384 < 4 and "bf" or "pico";

        if p382 == "miss" and (v384 % 1 == 0 and (v384 <= 7 and (v383.crowd or v385 ~= v383.side))) then
            missNote(v383, {
                mine = v385 == v383.side,
                side = v385,
                lane = v384 % 4 + 1
            }, v383.clock(), -200);
        end;

        return;
    end;

    local v386 = v383.notes[p381];

    if not v386 or (v386.done or v386.mine and not v383.crowd) or v386.side == v383.cpu then
        return;
    end;

    local v387 = v383.clock();

    if p382 == "miss" or p382 == "drop" then
        if p382 == "miss" then
            missNote(v383, v386, v387);

            return;
        end;

        v386.holding = false;
        v386.done = true;
        local v388 = v383.voices[v386.side];

        if v388 then
            v388.Volume = 0;
        end;

        local v389 = v383.chars[v386.side];

        if v389 and (v389.lane == v386.lane and v389.untilT) then
            local untilT = v389.untilT;
            local math_max_ret = math.max(v386.t + v383.beat * 4, v387 + 0.05);
            v389.untilT = math.min(untilT, math_max_ret);
        end;
    else
        hitNote(v383, v386, v387, 0, p382);
    end;
end;

function u14.setScores(p390, p391) -- Line: 1997
    -- upvalues: u15 (ref)
    local v392 = u15;

    if v392 then
        v392.score.mine = math.max(0, p390 or v392.score.mine);
        v392.score.other = math.max(0, p391 or v392.score.other);
    end;
end;

local function playResult(p393, p394, p395) -- Line: 2005
    -- upvalues: RunService (copy)
    local v396 = p394 and (p395 and p394.char) and p394.char:FindFirstChildOfClass("Humanoid");

    if v396 then
        v396 = v396:FindFirstChildOfClass("Animator");
    end;

    if not v396 then
        return;
    end;

    for _, v in ipairs(p394.sing) do
        if v.IsPlaying then
            v:Stop(0.1);
        end;
    end;

    p394.lane = nil;
    local Animation = Instance.new("Animation");
    Animation.AnimationId = p395;
    local u397 = v396:LoadAnimation(Animation);
    u397.Looped = false;
    u397.Priority = Enum.AnimationPriority.Action4;
    p394.result = u397;
    u397:Play(0.1);
    local u398 = nil;
    u398 = RunService.Heartbeat:Connect(function() -- Line: 2025
        -- upvalues: u397 (copy), u398 (ref)
        if u397.IsPlaying then
            if u397.Length > 0 and u397.TimePosition >= u397.Length - 0.05 then
                u397:AdjustSpeed(0);
                u398:Disconnect();
            end;

            return;
        end;

        u398:Disconnect();
    end);
    table.insert(p393.cons, u398);
end;

function u14.finish() -- Line: 2036
    -- upvalues: u15 (ref), Assets (copy), playResult (copy), u32 (ref), SoundService (copy), TweenService (copy), cleanup (copy)
    local u399 = u15;

    if not u399 or u399.finished then
        return;
    end;

    u399.finished = true;
    u399.endT = u399.clock();
    local math_floor_ret = math.floor(u399.score.mine + 0.5);
    local math_floor_ret2 = math.floor(u399.score.other + 0.5);
    local v400 = math_floor_ret2 < math_floor_ret and u399.side;

    if not v400 then
        if math_floor_ret < math_floor_ret2 then
            v400 = u399.otherSide or nil;
        else
            v400 = nil;
        end;
    end;

    local v401 = v400 or (math.floor((u399.opts.startAt or 0) * 1000) % 2 == 0 and "bf" or "pico");

    for i, v in pairs(u399.chars) do
        if type(v) == "table" and (typeof(v.char) == "Instance" and v.char:GetAttribute("FNFWinner")) then
            v401 = i;
        end;
    end;

    local v402;

    if v401 then
        v402 = Assets.Characters[v401].WinSound;
    else
        v402 = v401;
    end;

    if v401 then
        local v403 = v401 == "bf" and "pico" or "bf";
        playResult(u399, u399.chars[v401], (u32[v401] or Assets.Characters[v401]).Win);
        local v404 = u399.chars[v403];

        if not (v404 and (v404.char and v404.char:GetAttribute("FNFLoser"))) then
            playResult(u399, v404, (u32[v403] or Assets.Characters[v403]).Lose);
        end;

        if v402 then
            local Sound = Instance.new("Sound");
            Sound.SoundId = v402;
            Sound.Volume = 1;
            Sound.SoundGroup = nil;
            Sound.Parent = SoundService;
            Sound.Ended:Once(function() -- Line: 2063
                -- upvalues: Sound (copy)
                Sound:Destroy();
            end);
            Sound:Play();
        end;
    end;

    for _, v in ipairs(u399.music) do
        if v402 then
            v:Stop();
        else
            TweenService:Create(v, TweenInfo.new(Assets.Result.Release), {
                Volume = 0
            }):Play();
        end;
    end;

    if u399.opts.onFinish then
        task.spawn(u399.opts.onFinish, math_floor_ret, math_floor_ret2);
    end;

    task.delay(Assets.Result.Release - 0.7, function() -- Line: 2079
        -- upvalues: u399 (copy)
        u399.hideAt = u399.hideAt or os.clock();
    end);
    task.delay(Assets.Result.Release + 0.5, function() -- Line: 2082
        -- upvalues: cleanup (ref), u399 (copy)
        cleanup(u399);
    end);
end;

local function cancelSession(p405, p406) -- Line: 2087
    -- upvalues: cleanup (copy)
    if p405.cancelled then
        return;
    end;

    local finished = p405.finished;
    p405.cancelled = true;
    p405.finished = true;

    if p406 and p405.opts.onQuit then
        task.spawn(p405.opts.onQuit);
    end;

    cleanup(p405, not finished);
end;

function u14.quit() -- Line: 2100
    -- upvalues: LocalPlayer (copy), u15 (ref), cleanup (copy)
    if LocalPlayer.Character and (LocalPlayer.Character:FindFirstChild("NoCancel") or LocalPlayer.Character:GetAttribute("CircusSpectator")) then
        return;
    end;

    if u15 then
        local v407 = u15;

        if v407.cancelled then
            return;
        end;

        local finished = v407.finished;
        v407.cancelled = true;
        v407.finished = true;

        if v407.opts.onQuit then
            task.spawn(v407.opts.onQuit);
        end;

        cleanup(v407, not finished);
    end;
end;

function u14.cancel() -- Line: 2109
    -- upvalues: u15 (ref), cleanup (copy)
    if u15 then
        local v408 = u15;

        if v408.cancelled then
            return;
        end;

        local finished = v408.finished;
        v408.cancelled = true;
        v408.finished = true;
        cleanup(v408, not finished);
    end;
end;

function u14.input(p409, p410) -- Line: 2115
    -- upvalues: u15 (ref), press (copy)
    local v411 = u15;

    if not (v411 and (p409 and (p409 >= 1 and p409 <= 4))) then
        return;
    end;

    if p410 then
        press(v411, p409);

        return;
    end;

    v411.held[p409] = false;
    local v412 = v411.strums.mine[p409];

    if v412.state == "press" or v412.state == "confirm" and v412.sustain then
        v412.state = "static";
        v412.sustain = false;
    end;
end;

local u413 = {};

function u14.audience(u414) -- Line: 2128
    -- upvalues: u413 (copy), Songs (copy), circusDuel (copy), finishTime (copy), Assets (copy), u15 (ref), TweenService (copy)
    if type(u414) ~= "table" or (type(u414.startAt) ~= "number" or type(u414.speakers) ~= "table") then
        return;
    end;

    if u414.session ~= nil and u413[u414.session] then
        return;
    end;

    local u415 = require(Songs:WaitForChild(u414.song or "Blammed"));
    local u416 = circusDuel(u414) and u415.Length or finishTime(u415, u414.difficulty or "hard");
    local u417 = nil;

    for _, v in ipairs(u414.speakers) do
        if typeof(v) == "Instance" and (v:IsA("Model") and v.Name == Assets.Crowd.Gf.Speaker) then
            u417 = v;
        end;
    end;

    local v418;

    if u417 then
        v418 = u417:FindFirstChild(Assets.Crowd.Gf.Seat, true) or u417.PrimaryPart;
    end;

    if not v418 then
        return;
    end;

    local function bodyOf(p419) -- Line: 2147
        local v420;

        if typeof(p419) == "Instance" then
            v420 = p419:FindFirstChild("Torso") or p419:FindFirstChild("HumanoidRootPart") or nil;
        else
            v420 = nil;
        end;

        return v420;
    end;

    local u421 = {};

    local function v426(p422, p423, p424, p425) -- Line: 2151
        -- upvalues: u415 (copy), u421 (copy)
        if not (p422 and p423) then
            return;
        end;

        local Sound = Instance.new("Sound");
        Sound.Name = "FNFAudience";
        Sound.SoundId = p422;
        Sound.Volume = (u415.Volume or 1) * 0.4;
        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
        Sound.RollOffMinDistance = p424;
        Sound.RollOffMaxDistance = p425;
        Sound.Parent = p423;
        game:GetService("CollectionService"):AddTag(Sound, "EmoteMusic");
        table.insert(u421, Sound);
    end;

    v426(u415.Inst, v418, 25, 180);
    local bf = u415.Voices.bf;
    local bf2 = u414.bf;
    local v427;

    if typeof(bf2) == "Instance" then
        v427 = bf2:FindFirstChild("Torso") or (bf2:FindFirstChild("HumanoidRootPart") or nil);
    else
        v427 = nil;
    end;

    v426(bf, v427, 15, 140);
    local pico = u415.Voices.pico;
    local pico2 = u414.pico;
    local v428;

    if typeof(pico2) == "Instance" then
        v428 = pico2:FindFirstChild("Torso") or (pico2:FindFirstChild("HumanoidRootPart") or nil);
    else
        v428 = nil;
    end;

    v426(pico, v428, 15, 140);
    local u429 = {};
    local u430 = false;

    for _, v in ipairs({ "bf", "pico" }) do
        local u431 = u414[v];
        local v432 = u415.Cast and u415.Cast[v] or Assets.Characters[v];
        local u433 = Assets.Characters[v] and Assets.Characters[v].WinSound;
        local v434;

        if typeof(u431) == "Instance" then
            v434 = u431:FindFirstChildOfClass("Humanoid");
        else
            v434 = false;
        end;

        if v434 then
            v434 = v434:FindFirstChildOfClass("Animator");
        end;

        if v434 and (v432 and (v432.Win and u433)) then
            local u435 = tostring(v432.Win):match("%d+");
            table.insert(u429, v434.AnimationPlayed:Connect(function(p436) -- Line: 2179
                -- upvalues: u430 (ref), u15 (ref), u417 (ref), u435 (copy), u414 (copy), u416 (copy), u421 (copy), u431 (copy), u433 (copy)
                if u430 or (u15 or not u417.Parent) then
                    return;
                end;

                if tostring(p436.Animation and p436.Animation.AnimationId or ""):match("%d+") ~= u435 then
                    return;
                end;

                if workspace:GetServerTimeNow() - u414.startAt < u416 - 1 then
                    return;
                end;

                u430 = true;

                for _, v2 in ipairs(u421) do
                    v2:Stop();
                end;

                local v437 = u431;
                local v438;

                if typeof(v437) == "Instance" then
                    v438 = v437:FindFirstChild("Torso") or v437:FindFirstChild("HumanoidRootPart") or nil;
                else
                    v438 = nil;
                end;

                if v438 then
                    local Sound = Instance.new("Sound");
                    Sound.Name = "FNFAudience";
                    Sound.SoundId = u433;
                    Sound.Volume = 1;
                    Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
                    Sound.RollOffMinDistance = 25;
                    Sound.RollOffMaxDistance = 180;
                    Sound.Parent = v438;
                    game:GetService("CollectionService"):AddTag(Sound, "EmoteMusic");
                    Sound.Ended:Once(function() -- Line: 2204
                        -- upvalues: Sound (copy)
                        Sound:Destroy();
                    end);
                    Sound:Play();
                end;
            end));
        end;
    end;

    if u414.session ~= nil then
        u413[u414.session] = true;
    end;

    task.spawn(function() -- Line: 2215
        -- upvalues: u417 (ref), u415 (copy), u414 (copy), u416 (copy), Assets (ref), u430 (ref), u421 (copy), TweenService (ref), u15 (ref), u429 (copy), u413 (ref)
        local os_clock_ret = os.clock();
        local v439 = false;
        local v440 = false;
        local v441 = 0;

        while u417.Parent and os.clock() - os_clock_ret < u415.Length + 15 do
            local v442 = workspace:GetServerTimeNow() - u414.startAt;

            if u416 + Assets.Result.Release <= v442 then
                break;
            end;

            if u416 <= v442 and not (v439 or u430) then
                v439 = true;

                for _, v in ipairs(u421) do
                    TweenService:Create(v, TweenInfo.new(Assets.Result.Release), {
                        Volume = 0
                    }):Play();
                end;
            end;

            if u15 ~= nil then
                if not v440 then
                    v440 = true;

                    for _, v in ipairs(u421) do
                        v:Pause();
                    end;
                end;
            elseif v442 >= 0 and not u430 then
                for _, v in ipairs(u421) do
                    if v.Parent and (v.IsLoaded and (v440 or not v.IsPlaying)) and v442 < v.TimeLength - 0.05 then
                        v.TimePosition = v442;
                        v:Play();
                    end;
                end;

                v440 = false;
                local v443 = u421[1];

                if v443 and (v443.IsPlaying and (math.abs(v443.TimePosition - v442) > 0.35 and os.clock() - v441 > 3)) then
                    v441 = os.clock();

                    for _, v in ipairs(u421) do
                        if v.IsPlaying then
                            v.TimePosition = v442;
                        end;
                    end;
                end;
            end;

            task.wait(0.25);
        end;

        for _, v in ipairs(u421) do
            v:Destroy();
        end;

        for _, v in ipairs(u429) do
            v:Disconnect();
        end;

        if u414.session ~= nil then
            u413[u414.session] = nil;
        end;
    end);
end;

function u14.active() -- Line: 2271
    -- upvalues: u15 (ref)
    return u15;
end;

return u14;