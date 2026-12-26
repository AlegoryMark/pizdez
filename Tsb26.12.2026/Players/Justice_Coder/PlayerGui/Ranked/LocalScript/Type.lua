-- ModuleScript: Type
-- Path: Players/Justice_Coder/PlayerGui/Ranked/LocalScript/Type

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local v1 = {};

local function randf(p2, p3) -- Line: 23
    return p2 + (p3 - p2) * math.random();
end;

local function pickSoundId(p4) -- Line: 28
    if not p4 then
        return nil;
    end;

    if type(p4) ~= "table" then
        return p4;
    end;

    if #p4 == 0 then
        return nil;
    end;

    return p4[math.random(1, #p4)];
end;

local function makeSound(p5, p6, p7, p8) -- Line: 38
    local Sound = Instance.new("Sound");
    Sound.SoundId = p6;
    Sound.Volume = p7 or 0.5;
    Sound.PlayOnRemove = false;
    Sound.RollOffMaxDistance = 100;
    Sound.Parent = p5;

    if p8 and Sound:IsA("Sound") then
        Sound.PlaybackSpeed = p8;
    end;

    return Sound;
end;

local function buildRichVisible(p9, p10) -- Line: 59
    if #p9 <= p10 then
        return p9;
    end;

    local v11 = 1;
    local v12 = {};

    while v11 <= p10 do
        local string_find_ret = string.find(p9, "<", v11, true);

        if not string_find_ret or p10 < string_find_ret then
            break;
        end;

        local string_find_ret2 = string.find(p9, ">", string_find_ret + 1, true);

        if not string_find_ret2 or p10 < string_find_ret2 then
            break;
        end;

        local string_sub_ret = string.sub(p9, string_find_ret + 1, string_find_ret2 - 1);
        v11 = string_find_ret2 + 1;
        local string_gsub_ret = string.gsub(string_sub_ret, "^%s+", "");
        local v13 = string.sub(string_gsub_ret, 1, 1) == "/";
        local v14 = string.sub(string_gsub_ret, -1) == "/";
        local v15;

        if v13 then
            v15 = string.match(string_gsub_ret, "^/%s*([%w]+)");
        else
            v15 = string.match(string_gsub_ret, "^([%w]+)");
        end;

        if v15 then
            local string_lower_ret = string.lower(v15);

            if v13 then
                if v12[#v12] == string_lower_ret then
                    table.remove(v12, #v12);
                else
                    for i = #v12, 1, -1 do
                        if v12[i] == string_lower_ret then
                            table.remove(v12, i);
                            break;
                        end;

                        local _ = i;
                    end;
                end;
            elseif not v14 then
                table.insert(v12, string_lower_ret);
            end;
        end;
    end;

    local string_sub_ret = string.sub(p9, 1, p10);

    if #v12 == 0 then
        return string_sub_ret;
    end;

    local v16 = {};

    for i = #v12, 1, -1 do
        v16[#v16 + 1] = ("</%s>"):format(v12[i]);
        local _ = i;
    end;

    return string_sub_ret .. table.concat(v16);
end;

local function isAudibleChar(p17, p18) -- Line: 126
    return p18 and true or not string.match(p17, "%s");
end;

local u19 = {};
u19.__index = u19;

function u19.isBusy(p20) -- Line: 135
    return p20._alive;
end;

function u19.skip(p21) -- Line: 139
    if not p21._alive then
        return;
    end;

    p21._index = #p21._raw;
    p21:_renderCurrent();
    p21:_finish();
end;

function u19.stop(p22) -- Line: 146
    if not p22._alive then
        return;
    end;

    p22._alive = false;

    if p22._conn then
        p22._conn:Disconnect();
        p22._conn = nil;
    end;
end;

function u19._renderCurrent(p23, p24) -- Line: 153
    -- upvalues: buildRichVisible (copy)
    if p23._useRich then
        p23._target.Text = buildRichVisible(p23._raw, p23._index);
    else
        p23._target.Text = string.sub(p23._raw, 1, p23._index);
    end;

    if not p24 then
        game:GetService("SoundService"):PlayLocalSound(script.Click);
    end;
end;

function u19._finish(p25) -- Line: 167
    p25._alive = false;

    if p25._conn then
        p25._conn:Disconnect();
        p25._conn = nil;
    end;

    if p25._onComplete then
        task.defer(p25._onComplete);
    end;
end;

function v1.play(u26, p27, p28) -- Line: 176
    -- upvalues: u19 (copy), RunService (copy)
    local v29 = u26 and u26:IsA("TextLabel") or u26:IsA("TextBox");
    assert(v29, "Typewriter.play expects a TextLabel or TextBox");
    local v30 = type(p27) == "string";
    assert(v30, "Typewriter.play expects a string as text");

    if u26.Text ~= p27 then
        local v31 = p28 or {};
        local u32 = tonumber(v31.cps) or 30;
        local soundId = v31.soundId;
        local u33 = v31.volume == nil and 0.5 or (v31.volume or 0.5);
        local u34 = v31.pitchRange or { 1, 1 };
        local u35 = v31.playOnWhitespace == true;
        local u36 = v31.punctuationPauses or {
            ["."] = 8,
            [","] = 3,
            ["!"] = 8,
            ["?"] = 8,
            [":"] = 4,
            [";"] = 4
        };
        local v37 = v31.richText ~= nil and v31.richText or u26.RichText;
        local NoSound = v31.NoSound;
        u26.RichText = v37;
        local u38 = setmetatable({
            _index = 0,
            _alive = true,
            _conn = nil,
            _target = u26,
            _raw = p27,
            _useRich = v37,
            _onChar = v31.onChar,
            _onComplete = v31.onComplete
        }, u19);
        local u39 = 0;
        local u40 = 0;
        local u41 = nil;
        u38._conn = RunService.Heartbeat:Connect(function(p42) -- Line: 217
            -- upvalues: u38 (copy), u26 (copy), u39 (ref), u32 (copy), NoSound (copy), soundId (copy), u35 (copy), u41 (ref), u26 (copy), u33 (copy), u34 (copy), u36 (copy), u40 (ref)
            if not u38._alive then
                return;
            end;

            if not u26.Parent then
                u38:stop();

                return;
            end;

            u39 = u39 + p42 * u32;
            local math_floor_ret = math.floor(u39);

            if math_floor_ret <= 0 then
                return;
            end;

            u39 = u39 - math_floor_ret;

            for i = 1, math_floor_ret do
                if u38._index >= #u38._raw then
                    u38:_finish();

                    return;
                end;

                local v43 = u38;
                v43._index = v43._index + 1;
                u38:_renderCurrent(NoSound);
                local string_sub_ret = string.sub(u38._raw, u38._index, u38._index);

                if soundId and (u35 or not string.match(string_sub_ret, "%s")) then
                    local v44 = soundId;

                    if v44 then
                        if type(v44) == "table" then
                            if #v44 == 0 then
                                v44 = nil;
                            else
                                v44 = v44[math.random(1, #v44)];
                            end;
                        end;
                    else
                        v44 = nil;
                    end;

                    if v44 then
                        if u41 and u41.Parent then
                            u41.SoundId = v44;
                            u41.Volume = u33;
                            local v45 = u34[1];
                            u41.PlaybackSpeed = v45 + (u34[2] - v45) * math.random();
                        else
                            local v46 = u34[1];
                            local v47 = v46 + (u34[2] - v46) * math.random();
                            local Sound = Instance.new("Sound");
                            Sound.SoundId = v44;
                            Sound.Volume = u33 or 0.5;
                            Sound.PlayOnRemove = false;
                            Sound.RollOffMaxDistance = 100;
                            Sound.Parent = u26;

                            if v47 and Sound:IsA("Sound") then
                                Sound.PlaybackSpeed = v47;
                            end;

                            u41 = Sound;
                        end;

                        u41:Play();
                        print("PLAYING");
                    end;
                end;

                if u38._onChar then
                    task.defer(u38._onChar, string_sub_ret, u38._index);
                end;

                local v48 = u36[string_sub_ret];
                local v49;

                if v48 and v48 > 0 then
                    u40 = v48 / math.max(1, u32);
                    v49 = i;
                else
                    v49 = i;
                end;
            end;
        end);

        return u38;
    end;
end;

return v1;