-- ModuleScript: MoonFade
-- Path: ReplicatedStorage/Resources/Zombie/SixFeetVFX/MoonFade

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {
    Settings = {
        Model = "Moon",
        Fps = 60,
        StartFrame = 310,
        FadeInFrames = 8,
        FadeOutFrom = 370,
        SkyFadeFrom = 425,
        GoneFrame = 433,
        FadeOutCurve = 2,
        WarmTime = 2,
        MaxWarmTime = 15,
        Prewarm = 0.5,
        MaxPrewarm = 150
    }
};

local function kindOf(p2) -- Line: 44
    return p2:IsA("ParticleEmitter") and "emitter" or ((p2:IsA("Beam") or p2:IsA("Trail")) and "beam" or (p2:IsA("Decal") and "decal" or (p2:IsA("Light") and "light" or (p2:IsA("BasePart") and "part" or nil))));
end;

local function remember(p3, p4) -- Line: 59
    if p4 == "light" then
        p3:SetAttribute("FullBrightness", p3.Brightness);
        p3:SetAttribute("FullEnabled", p3.Enabled);

        return;
    end;

    p3:SetAttribute("FullTransparency", p3.Transparency);

    if p4 == "emitter" or p4 == "beam" then
        p3:SetAttribute("FullEnabled", p3.Enabled);
    end;
end;

local function remembered(p5, p6) -- Line: 71
    local Attribute = p5:GetAttribute(p6 == "light" and "FullBrightness" or "FullTransparency");

    if p6 == "emitter" or p6 == "beam" then
        return typeof(Attribute) == "NumberSequence";
    end;

    return typeof(Attribute) == "number";
end;

local function collect(p7, p8) -- Line: 80
    -- upvalues: kindOf (copy), remember (copy)
    local v9 = {};

    for _, descendant in p7:GetDescendants() do
        local v10 = kindOf(descendant);

        if v10 ~= nil then
            local Attribute = descendant:GetAttribute(v10 == "light" and "FullBrightness" or "FullTransparency");
            local v11;

            if v10 == "emitter" or v10 == "beam" then
                v11 = typeof(Attribute) == "NumberSequence";
            else
                v11 = typeof(Attribute) == "number";
            end;

            if v10 ~= "part" or (v11 or descendant.Transparency < 1) then
                local v12;
                local v13 = 0;

                while true do
                    if v13 == 0 then
                        v13 = -1;

                        if p8 or not v11 then
                            remember(descendant, v10);
                        end;

                        v12 = {
                            Instance = descendant,
                            Kind = v10,
                            On = descendant:GetAttribute("FullEnabled") ~= false
                        };

                        if v10 == "light" then
                            v12.Full = descendant:GetAttribute("FullBrightness");
                            v13 = 2;
                            continue;
                        end;

                        v12.Full = descendant:GetAttribute("FullTransparency");

                        if v10 == "emitter" or v10 == "beam" then
                            local v14 = {};

                            for i, v in v12.Full.Keypoints do
                                v14[i] = { v.Time, v.Value, v.Envelope };
                            end;

                            v12.Points = v14;
                            v13 = 2;
                            continue;
                        end;

                        if v10 ~= "part" then
                            v13 = 2;
                            continue;
                        end;

                        if v12.Full < 1 then
                            v13 = 1;
                            continue;
                        end;

                        v13 = 3;
                        continue;
                    elseif v13 == 1 then
                        v13 = -1;
                        v12.Snap = descendant.Material == Enum.Material.Glass;
                        v12.Sky = not v12.Snap and v12.Full <= 0;
                        v13 = 2;
                        continue;
                    elseif v13 == 2 then
                        v13 = -1;
                        table.insert(v9, v12);
                        v13 = 3;
                        continue;
                    elseif v13 == 3 then
                        v13 = -1;
                        break;
                    else
                        break;
                    end;
                end;
            end;
        end;
    end;

    return v9;
end;

local function fadedSequence(p15, p16) -- Line: 118
    local table_create_ret = table.create(#p15);

    for i, v in p15 do
        table_create_ret[i] = NumberSequenceKeypoint.new(v[1], 1 - (1 - v[2]) * p16, v[3] * p16);
    end;

    return NumberSequence.new(table_create_ret);
end;

local function fadedTransparency(p17, p18) -- Line: 128
    if p17 < 0 then
        return 1 - p18 ^ 4;
    end;

    return 1 - (1 - p17) * p18;
end;

local function apply(p19, p20, p21, p22) -- Line: 137
    -- upvalues: fadedSequence (copy)
    for _, v in p19 do
        local Instance = v.Instance;

        if Instance.Parent ~= nil then
            local Kind = v.Kind;
            local v23;

            if v.Sky then
                v23 = p21;
            else
                v23 = p20;
            end;

            if Kind == "emitter" or Kind == "beam" then
                if v23 >= 1 then
                    Instance.Transparency = v.Full;
                    Instance.Enabled = v.On;
                else
                    Instance.Transparency = fadedSequence(v.Points, v23);
                    local On = v.On;

                    if On then
                        if v23 > 0 then
                            On = true;
                        elseif p22 == true then
                            On = Kind == "emitter";
                        else
                            On = false;
                        end;
                    end;

                    Instance.Enabled = On;
                end;
            elseif Kind == "light" then
                Instance.Brightness = v.Full * v23;
                Instance.Enabled = v.On and v23 > 0;
            elseif v.Snap then
                Instance.Transparency = v23 <= 0 and 1 or v.Full;
            else
                local v24;

                if v23 >= 1 then
                    v24 = v.Full;
                else
                    local Full = v.Full;

                    if Full < 0 then
                        v24 = 1 - v23 ^ 4;
                    else
                        v24 = 1 - (1 - Full) * v23;
                    end;
                end;

                Instance.Transparency = v24;
            end;
        end;
    end;
end;

local function clear(p25) -- Line: 164
    for _, v in p25 do
        if v.Kind == "emitter" and v.Instance.Parent then
            v.Instance:Clear();
        end;
    end;
end;

local function burst(p26, p27, p28) -- Line: 172
    if p27 <= 0 then
        return;
    end;

    for _, v in p26 do
        local Instance = v.Instance;

        if v.Kind == "emitter" and (v.On and Instance.Parent) then
            local math_floor_ret = math.floor(Instance.Rate * (Instance.Lifetime.Min + Instance.Lifetime.Max) / 2 * p27);
            local math_min_ret = math.min(math_floor_ret, p28);

            if math_min_ret > 0 then
                Instance:Emit(math_min_ret);
            end;
        end;
    end;
end;

local function stop() -- Line: 188
    -- upvalues: u1 (copy)
    local Run = u1.Run;
    u1.Run = nil;

    if Run and Run.Connection then
        Run.Connection:Disconnect();
    end;
end;

local function begin() -- Line: 196
    -- upvalues: u1 (copy), collect (copy)
    local v29 = u1.Settings.Root or workspace:FindFirstChild(u1.Settings.Model);

    if v29 == nil then
        warn("MoonFade: workspace." .. u1.Settings.Model .. " not found");

        return nil, nil;
    end;

    local Run = u1.Run;
    u1.Run = nil;

    if Run and Run.Connection then
        Run.Connection:Disconnect();
    end;

    local Attribute = v29:GetAttribute("FadeState");

    return v29, collect(v29, Attribute == nil and true or Attribute == "shown");
end;

local function smooth(p30) -- Line: 207
    local math_clamp_ret = math.clamp(p30, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

function u1.Visibility(p31) -- Line: 213
    -- upvalues: u1 (copy)
    local Settings = u1.Settings;

    if p31 < Settings.StartFrame or Settings.GoneFrame <= p31 then
        return 0, 0;
    end;

    local v32 = Settings.FadeInFrames / 2;
    local v33;

    if v32 > 0 then
        local math_clamp_ret = math.clamp((p31 - Settings.StartFrame) / v32, 0, 1);
        v33 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
    else
        v33 = 1;
    end;

    local v34;

    if v32 > 0 then
        local math_clamp_ret = math.clamp((p31 - Settings.StartFrame - v32) / v32, 0, 1);
        v34 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
    else
        v34 = 1;
    end;

    if Settings.FadeOutFrom < p31 then
        local v35 = (p31 - Settings.FadeOutFrom) / math.max(Settings.SkyFadeFrom - Settings.FadeOutFrom, 1);
        local v36 = 1 - math.clamp(v35, 0, 1) ^ (Settings.FadeOutCurve or 1);
        v34 = math.min(v34, v36);
    end;

    if Settings.SkyFadeFrom < p31 then
        local v37 = (p31 - Settings.SkyFadeFrom) / math.max(Settings.GoneFrame - Settings.SkyFadeFrom, 1);
        local math_clamp_ret = math.clamp(v37, 0, 1);
        local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
        v33 = math.min(v33, 1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
        v34 = 0;
    end;

    return v34, v33;
end;

function u1.Prepare() -- Line: 233
    -- upvalues: begin (copy), apply (copy), clear (copy), u1 (copy)
    local u38, u39 = begin();

    if u38 == nil then
        return;
    end;

    apply(u39, 0, 0, true);
    clear(u39);
    u38:SetAttribute("FadeState", "warming");
    local os_clock_ret = os.clock();
    u1.WarmStart = os_clock_ret;
    task.delay(u1.Settings.MaxWarmTime, function() -- Line: 243
        -- upvalues: u1 (ref), os_clock_ret (copy), u38 (copy), apply (ref), u39 (copy), clear (ref)
        if u1.WarmStart == os_clock_ret and u38:GetAttribute("FadeState") == "warming" then
            apply(u39, 0, 0, false);
            clear(u39);
            u38:SetAttribute("FadeState", "hidden");
        end;
    end);
end;

function u1.Play() -- Line: 252
    -- upvalues: u1 (copy), begin (copy), apply (copy), RunService (copy), clear (copy), burst (copy)
    local Settings = u1.Settings;
    local u40, u41 = begin();

    if u40 == nil then
        return nil;
    end;

    local WarmStart = u1.WarmStart;
    local v42 = (u40:GetAttribute("FadeState") ~= "warming" or not WarmStart) and 0 or os.clock() - WarmStart;
    u1.WarmStart = nil;
    u40:SetAttribute("FadeState", "fading");
    apply(u41, 0, 0, true);
    local u43 = v42 < Settings.WarmTime;
    local u44 = {
        Elapsed = 0,
        Speed = 1,
        Model = u40,
        Frame = Settings.StartFrame
    };
    u1.Run = u44;
    local u45 = 0;
    local u46 = 0;
    u44.Connection = RunService.Heartbeat:Connect(function(p47) -- Line: 268
        -- upvalues: u1 (ref), u44 (copy), Settings (copy), apply (ref), u41 (copy), clear (ref), u40 (copy), u45 (ref), u46 (ref), u43 (ref), burst (ref)
        if u1.Run ~= u44 then
            u44.Connection:Disconnect();

            return;
        end;

        local v48 = u44;
        v48.Elapsed = v48.Elapsed + p47 * u44.Speed;
        local v49 = Settings.StartFrame + u44.Elapsed * Settings.Fps;
        u44.Frame = v49;

        if Settings.GoneFrame > v49 then
            local v50, v51 = u1.Visibility(v49);

            if math.abs(v50 - u45) >= 0.002 and true or math.abs(v51 - u46) >= 0.002 or v50 >= 1 and u45 < 1 or (v51 >= 1 and u46 < 1 or v50 <= 0 and u45 > 0) then
                u45 = v50;
                u46 = v51;
                apply(u41, v50, v51, v49 < Settings.FadeOutFrom);

                if u43 and v50 > 0 then
                    u43 = false;
                    burst(u41, Settings.Prewarm, Settings.MaxPrewarm);
                end;
            end;

            return;
        end;

        apply(u41, 0, 0, false);
        clear(u41);
        u40:SetAttribute("FadeState", "hidden");
        u1.Run = nil;
        u44.Connection:Disconnect();
    end);

    return u44;
end;

function u1.Hide() -- Line: 298
    -- upvalues: begin (copy), u1 (copy), apply (copy), clear (copy)
    local v52, v53 = begin();

    if v52 == nil then
        return;
    end;

    u1.WarmStart = nil;
    apply(v53, 0, 0, false);
    clear(v53);
    v52:SetAttribute("FadeState", "hidden");
end;

function u1.Show() -- Line: 309
    -- upvalues: begin (copy), u1 (copy), apply (copy)
    local v54, v55 = begin();

    if v54 == nil then
        return;
    end;

    u1.WarmStart = nil;
    apply(v55, 1, 1, false);
    v54:SetAttribute("FadeState", "shown");
end;

function u1.ShowFrame(p56) -- Line: 320
    -- upvalues: begin (copy), u1 (copy), apply (copy), clear (copy)
    local v57, v58 = begin();

    if v57 == nil then
        return;
    end;

    u1.WarmStart = nil;
    local v59, v60 = u1.Visibility(p56);
    apply(v58, v59, v60, false);

    if v59 <= 0 and v60 <= 0 then
        clear(v58);
    end;

    v57:SetAttribute("FadeState", v59 >= 1 and v60 >= 1 and "shown" or (v59 <= 0 and v60 <= 0 and "hidden" or "fading"));
end;

return u1;