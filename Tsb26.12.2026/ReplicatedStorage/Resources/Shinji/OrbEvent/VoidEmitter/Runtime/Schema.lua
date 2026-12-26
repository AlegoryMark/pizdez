-- ModuleScript: Schema
-- Path: ReplicatedStorage/Resources/Shinji/OrbEvent/VoidEmitter/Runtime/Schema

-- Decompiled with Potassium's decompiler.

local u1 = {
    Version = 2,
    Defaults = {
        Count = 16,
        Lifetime = 1.2,
        Delay = 0,
        Duration = 0,
        Rate = 12,
        Speed = 8,
        Spread = 55,
        Gravity = -8,
        Spin = 90,
        Follow = false,
        Width = 0.7,
        Brightness = 3,
        Range = 18,
        SurfaceGradient = false,
        GradientAxis = "Y",
        Segments = 16,
        Jaggedness = 1.5,
        Flicker = 14,
        Tint = Color3.fromRGB(191, 163, 255),
        ColorOverLife = ColorSequence.new(Color3.new(1, 1, 1)),
        SurfaceColors = ColorSequence.new(Color3.fromRGB(86, 219, 255), Color3.fromRGB(231, 103, 255)),
        Scale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(0.18, 1), NumberSequenceKeypoint.new(1, 0) }),
        Fade = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.65, 0.2), NumberSequenceKeypoint.new(1, 1) })
    },
    Limits = {},
    Kinds = {
        Part = true,
        Particle = true,
        Beam = true,
        Light = true,
        Lightning = true
    }
};

function u1.IsEffect(p2) -- Line: 19
    -- upvalues: u1 (copy)
    local v3 = p2:IsA("Model") and u1.Kinds[p2:GetAttribute("FXKind")] == true;

    return v3;
end;

function u1.Validate(p4, p5) -- Line: 23
    -- upvalues: u1 (copy)
    local v6 = u1.Defaults[p4];
    local v7 = "Unknown setting: " .. tostring(p4);
    assert(v6 ~= nil, v7);
    local v8 = typeof(p5) == typeof(v6);
    assert(v8, "Invalid type for " .. p4);

    if p4 == "GradientAxis" then
        assert((p5 == "X" or p5 == "Y") and true or p5 == "Z", "Choose X, Y or Z");
    end;

    if typeof(p5) == "number" then
        local v9;

        if p5 == p5 then
            v9 = math.abs(p5) < (1 / 0);
        else
            v9 = false;
        end;

        assert(v9, p4 .. " must be finite");

        if p4 == "Count" or p4 == "Segments" then
            p5 = math.floor(p5);
        end;
    end;

    return p5;
end;

local function legacySettings(p10) -- Line: 36
    local Settings = p10:FindFirstChild("Settings");

    if not (Settings and (Settings:IsA("Configuration") and Settings)) then
        Settings = nil;
    end;

    return Settings;
end;

function u1.NeedsMigration(p11) -- Line: 41
    -- upvalues: u1 (copy)
    local Attribute = p11:GetAttribute("FXVersion");
    local v12 = u1.IsEffect(p11) and (typeof(Attribute) ~= "number" and true or Attribute < u1.Version);

    return v12;
end;

function u1.Read(p13) -- Line: 46
    -- upvalues: u1 (copy)
    local v14 = u1.NeedsMigration(p13);

    if v14 then
        v14 = p13:FindFirstChild("Settings");

        if not (v14 and (v14:IsA("Configuration") and v14)) then
            v14 = nil;
        end;
    end;

    local v15 = {};

    for i, v in u1.Defaults do
        local v16;

        if v14 then
            v16 = v14:GetAttribute(i);
        else
            v16 = nil;
        end;

        if v16 == nil then
            v16 = p13:GetAttribute("FX_" .. i);
        end;

        if v16 == nil then
            v16 = v;
        end;

        local success, result = pcall(u1.Validate, i, v16);
        local v17;

        if success then
            v17 = result or v;
        else
            v17 = v;
        end;

        v15[i] = v17;
    end;

    return v15;
end;

function u1.Migrate(p18) -- Line: 60
    -- upvalues: u1 (copy)
    local v19 = u1.IsEffect(p18);
    assert(v19, "Select an effect model");
    local Attribute = p18:GetAttribute("FXVersion");
    local v20 = typeof(Attribute) ~= "number" and true or Attribute <= u1.Version;
    assert(v20, "Needs a newer VoidEmitter");

    for i, v in u1.Read(p18) do
        p18:SetAttribute("FX_" .. i, v);
    end;

    p18:SetAttribute("FXVersion", u1.Version);
    p18:SetAttribute("FXBaked", nil);
    local Settings = p18:FindFirstChild("Settings");

    if not (Settings and (Settings:IsA("Configuration") and Settings)) then
        Settings = nil;
    end;

    if Settings then
        for i in u1.Defaults do
            Settings:SetAttribute(i, nil);
        end;

        if next(Settings:GetAttributes()) == nil and #Settings:GetChildren() == 0 then
            Settings:Destroy();
        end;
    end;

    return p18;
end;

function u1.Write(p21, p22, p23) -- Line: 77
    -- upvalues: u1 (copy)
    local v24 = u1.Validate(p22, p23);
    local v25 = u1.IsEffect(p21);
    assert(v25, "Select an effect model");
    local Attribute = p21:GetAttribute("FXVersion");
    local v26 = typeof(Attribute) ~= "number" and true or Attribute <= u1.Version;
    assert(v26, "Needs a newer VoidEmitter");

    if u1.NeedsMigration(p21) then
        u1.Migrate(p21);
    end;

    p21:SetAttribute("FX_" .. p22, v24);
end;

function u1.Initialize(p27, p28, p29) -- Line: 86
    -- upvalues: u1 (copy)
    assert(u1.Kinds[p28], "Unsupported effect type");
    local table_clone_ret = table.clone(u1.Defaults);

    for i, v in p29 or {} do
        table_clone_ret[i] = u1.Validate(i, v);
    end;

    for i, v in table_clone_ret do
        p27:SetAttribute("FX_" .. i, v);
    end;

    p27:SetAttribute("FXKind", p28);
    p27:SetAttribute("FXVersion", u1.Version);
end;

u1.Bake = u1.Migrate;
u1.Unbake = u1.Migrate;

function u1.Sample(p30, p31) -- Line: 99
    local Keypoints = p30.Keypoints;
    local math_clamp_ret = math.clamp(p31, 0, 1);

    for i = 2, #Keypoints do
        local v32 = Keypoints[i - 1];
        local v33 = Keypoints[i];

        if math_clamp_ret <= v33.Time then
            return v32.Value + (v33.Value - v32.Value) * ((math_clamp_ret - v32.Time) / (v33.Time - v32.Time));
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value;
end;

function u1.ParseCurve(p34, p35) -- Line: 109
    local v36 = {};

    for i in string.gmatch(p34, "[^,]+") do
        local string_match_ret, v37 = string.match(i, "^%s*([%d%.%-]+)%s*:%s*([%d%.%-]+)%s*$");
        local v38 = tonumber(string_match_ret);
        local v39 = tonumber(v37);
        local v40;

        if v38 then
            if v39 then
                if v38 == v38 then
                    v40 = v39 == v39;
                else
                    v40 = false;
                end;
            else
                v40 = v39;
            end;
        else
            v40 = v38;
        end;

        assert(v40, "Use time:value, e.g. 0:0, 0.2:1, 1:0");
        local v41;

        if v38 >= 0 and (v38 <= 1 and v39 >= 0) then
            v41 = v39 <= p35;
        else
            v41 = false;
        end;

        assert(v41, "Curve value out of range");
        table.insert(v36, NumberSequenceKeypoint.new(v38, v39));
    end;

    local v42;

    if #v36 >= 2 then
        v42 = #v36 <= 20;
    else
        v42 = false;
    end;

    assert(v42, "Use 2–20 points");
    table.sort(v36, function(p43, p44) -- Line: 119
        return p43.Time < p44.Time;
    end);
    local v45;

    if v36[1].Time == 0 then
        v45 = v36[#v36].Time == 1;
    else
        v45 = false;
    end;

    assert(v45, "Curve must go from 0 to 1");

    for i = 2, #v36 do
        assert(v36[i].Time > v36[i - 1].Time, "Point times must differ");
        local _ = i;
    end;

    return NumberSequence.new(v36);
end;

function u1.FormatCurve(p46) -- Line: 125
    local v47 = {};

    for _, v in p46.Keypoints do
        table.insert(v47, string.format("%.3g:%.3g", v.Time, v.Value));
    end;

    return table.concat(v47, ", ");
end;

function u1.ColorAt(p48, p49) -- Line: 131
    local Keypoints = p48.Keypoints;

    for i = 2, #Keypoints do
        local v50 = Keypoints[i - 1];
        local v51 = Keypoints[i];

        if p49 <= v51.Time then
            return v50.Value:Lerp(v51.Value, (math.clamp((p49 - v50.Time) / (v51.Time - v50.Time), 0, 1)));
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value;
end;

function u1.ParseColors(p52) -- Line: 140
    local v53 = {};

    for i in string.gmatch(p52, "[^,]+") do
        local string_match_ret, v54 = string.match(i, "^%s*([%d%.]+)%s*:%s*#?(%x%x%x%x%x%x)%s*$");
        local v55 = tonumber(string_match_ret);
        local v56;

        if v55 then
            if v55 >= 0 then
                if v55 <= 1 then
                    v56 = v54;
                else
                    v56 = false;
                end;
            else
                v56 = false;
            end;
        else
            v56 = v55;
        end;

        assert(v56, "Use time:HEX, e.g. 0:55DDFF, 1:EE66FF");
        table.insert(v53, ColorSequenceKeypoint.new(v55, Color3.fromHex(v54)));
    end;

    local v57;

    if #v53 >= 2 then
        v57 = #v53 <= 20;
    else
        v57 = false;
    end;

    assert(v57, "Use 2–20 stops");
    table.sort(v53, function(p58, p59) -- Line: 149
        return p58.Time < p59.Time;
    end);
    local v60;

    if v53[1].Time == 0 then
        v60 = v53[#v53].Time == 1;
    else
        v60 = false;
    end;

    assert(v60, "Stops must go from 0 to 1");

    for i = 2, #v53 do
        assert(v53[i].Time > v53[i - 1].Time, "Stop times must differ");
        local _ = i;
    end;

    return ColorSequence.new(v53);
end;

function u1.FormatColors(p61) -- Line: 155
    local v62 = {};

    for _, v in p61.Keypoints do
        table.insert(v62, string.format("%.3g:%s", v.Time, v.Value:ToHex()));
    end;

    return table.concat(v62, ", ");
end;

u1.SkipTag = nil;

function u1.Skipped(p63) -- Line: 167
    -- upvalues: u1 (copy)
    local SkipTag = u1.SkipTag;
    local v64;

    if SkipTag == nil then
        v64 = false;
    else
        v64 = p63:HasTag(SkipTag);
    end;

    return v64;
end;

function u1.Descendants(p65) -- Line: 173
    -- upvalues: u1 (copy)
    return u1.Skipped(p65) and {} or p65:GetDescendants();
end;

function u1.Collect(p66) -- Line: 180
    -- upvalues: u1 (copy)
    local u67 = {};
    local u68 = {};

    local function visit(p69) -- Line: 182
        -- upvalues: u68 (copy), u1 (ref), u67 (copy), visit (copy)
        if u68[p69] or (p69:IsA("LuaSourceContainer") or p69:GetAttribute("VoidEmitterBlackList") == true) then
            return;
        end;

        u68[p69] = true;
        local v70 = u1.IsEffect(p69);

        if v70 then
            table.insert(u67, p69);
        end;

        for _, child in p69:GetChildren() do
            if not (v70 and (child.Name == "Origin" or (child.Name == "Template" or child.Name == "Settings"))) then
                visit(child);
            end;
        end;
    end;

    for _, v in p66 do
        if not u1.Skipped(v) then
            local v71 = v;
            local v72 = v71;
            local v73 = v71;
            v71 = v72;
            v73 = v72;

            while true do
                if not v72 or v72 == game then
                    v72 = v71;
                    break;
                end;

                if u1.IsEffect(v72) then
                    break;
                end;

                v72 = v72.Parent;
            end;

            if v72 ~= workspace and v72 ~= game then
                visit(v72);
            end;
        end;
    end;

    return u67;
end;

return u1;