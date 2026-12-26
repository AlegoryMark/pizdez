-- ModuleScript: Quicktime
-- Path: Teams/Quicktime

-- Decompiled with Potassium's decompiler.

local v1 = {};
local Players = game:GetService("Players");
local Workspace = game:GetService("Workspace");
local HttpService = game:GetService("HttpService");
v1.Name = script.Name;
v1.BackgroundColor = Color3.fromRGB(186, 128, 66);
v1.Category = script.Parent.Name;
v1.Description = "Runtime quick-time key sequence check with success/fail branches.";
v1.Gated = true;
v1.Properties = {
    Sequence = "string",
    TimeLimit = "number",
    KeyWindow = "number",
    MobileButtonCount = "number",
    OnSuccess = "string",
    OnFailed = "string",
    OnTimedOut = "string",
    OnWrongKey = "string"
};
v1.PropertyDefaults = {
    Sequence = "A > E > F",
    TimeLimit = 2.5,
    KeyWindow = 0.85,
    MobileButtonCount = 3,
    OnSuccess = "",
    OnFailed = "",
    OnTimedOut = "",
    OnWrongKey = ""
};
v1.PropertyOrder = { "Sequence", "TimeLimit", "KeyWindow", "MobileButtonCount", "OnSuccess", "OnFailed", "OnTimedOut", "OnWrongKey" };
local u2 = {
    SPACEBAR = "Space",
    SPACE = "Space",
    ENTER = "Return",
    RETURN = "Return",
    ESC = "Escape",
    UPARROW = "Up",
    DOWNARROW = "Down",
    LEFTARROW = "Left",
    RIGHTARROW = "Right",
    LSHIFT = "LeftShift",
    RSHIFT = "RightShift",
    LCTRL = "LeftControl",
    RCTRL = "RightControl",
    LALT = "LeftAlt",
    RALT = "RightAlt",
    BACKSPACE = "Backspace",
    TAB = "Tab",
    BUTTONA = "Space",
    BUTTONX = "F",
    BUTTONY = "Q",
    DPADUP = "G"
};
local u3 = {
    Return = "Enter",
    Space = "Space"
};
local u4 = {
    B = true
};
local u5 = {};

local function trim(p6) -- Line: 96
    return type(p6) ~= "string" and "" or p6:gsub("^%s+", ""):gsub("%s+$", "");
end;

local function normalizeBranchName(p7) -- Line: 103
    -- upvalues: trim (copy)
    return trim(p7);
end;

local function normalizeKeyName(p8) -- Line: 107
    -- upvalues: u2 (copy), u4 (copy), u5 (copy), u3 (copy)
    local v9 = type(p8) ~= "string" and "" or p8:gsub("^%s+", ""):gsub("%s+$", "");

    if v9 == "" then
        return nil, nil;
    end;

    local v10 = v9:gsub("%s+", "");
    local string_upper_ret = string.upper(v10);

    if (#string_upper_ret ~= 1 or not string_upper_ret:match("[%a]")) and (#string_upper_ret == 1 and string_upper_ret:match("%d")) then
        string_upper_ret = ({
            ["0"] = "Zero",
            ["1"] = "One",
            ["2"] = "Two",
            ["3"] = "Three",
            ["4"] = "Four",
            ["5"] = "Five",
            ["6"] = "Six",
            ["7"] = "Seven",
            ["8"] = "Eight",
            ["9"] = "Nine"
        })[string_upper_ret] or string_upper_ret;
    end;

    local v11 = u2[string_upper_ret];

    if v11 then
        string_upper_ret = v11;
    elseif #string_upper_ret > 1 then
        string_upper_ret = string_upper_ret:sub(1, 1) .. string_upper_ret:sub(2):lower();
    end;

    if Enum.KeyCode[string_upper_ret] == nil then
        return nil, nil;
    end;

    if not u4[string_upper_ret] then
        return string_upper_ret, u3[string_upper_ret] or string_upper_ret;
    end;

    if u5[string_upper_ret] ~= true then
        u5[string_upper_ret] = true;
        warn(string.format("[QuickTime] blocked key in sequence ignored: %s", string_upper_ret));
    end;

    return nil, nil;
end;

local function parseSequence(p12) -- Line: 156
    -- upvalues: normalizeKeyName (copy)
    local v13 = tostring(p12 or ""):gsub(",", ">"):gsub("|", ">");
    local v14 = {};
    local v15 = {};

    for i in string.gmatch(v13, "[^>]+") do
        local v16, v17 = normalizeKeyName(i);

        if v16 ~= nil and v17 ~= nil then
            table.insert(v14, {
                KeyName = v16,
                Display = v17
            });
            table.insert(v15, v17);
        end;
    end;

    return v14, table.concat(v15, " > ");
end;

local function getContextStore() -- Line: 178
    if type(shared) ~= "table" then
        return {};
    end;

    local v18 = rawget(shared, "_MoveEditorQuickTimeContexts");

    if type(v18) == "table" then
        return v18;
    end;

    local v19 = setmetatable({}, {
        __mode = "k"
    });
    rawset(shared, "_MoveEditorQuickTimeContexts", v19);

    return v19;
end;

local function setQuickTimeUiAttributes(p20: userdata, p21: any, p22: any) -- Line: 191
    if not (p20 and p20.Parent) then
        return;
    end;

    p20:SetAttribute("__MEQT_Active", true);
    p20:SetAttribute("__MEQT_Token", p21.Token);
    p20:SetAttribute("__MEQT_DisplaySequence", p21.DisplaySequence);
    p20:SetAttribute("__MEQT_CurrentIndex", p21.CurrentIndex);
    p20:SetAttribute("__MEQT_TotalSteps", #p21.Sequence);
    p20:SetAttribute("__MEQT_ExpectedKey", p21.Sequence[p21.CurrentIndex] and (p21.Sequence[p21.CurrentIndex].KeyName or "") or "");
    p20:SetAttribute("__MEQT_EndsAt", p21.EndsAt);
    p20:SetAttribute("__MEQT_ShowMobileButtons", true);
    p20:SetAttribute("__MEQT_MobileButtonCount", p21.MobileButtonCount);
end;

local function updateQuickTimeUiStep(p23: userdata, p24: any) -- Line: 206
    if not (p23 and p23.Parent) then
        return;
    end;

    local v25 = p24.Sequence[p24.CurrentIndex];
    p23:SetAttribute("__MEQT_CurrentIndex", p24.CurrentIndex);
    p23:SetAttribute("__MEQT_ExpectedKey", v25 and v25.KeyName or "");
end;

local function clearQuickTimeUiAttributes(p26: userdata) -- Line: 215
    if not p26 then
        return;
    end;

    p26:SetAttribute("__MEQT_Active", false);
    p26:SetAttribute("__MEQT_Token", nil);
    p26:SetAttribute("__MEQT_DisplaySequence", nil);
    p26:SetAttribute("__MEQT_CurrentIndex", nil);
    p26:SetAttribute("__MEQT_TotalSteps", nil);
    p26:SetAttribute("__MEQT_ExpectedKey", nil);
    p26:SetAttribute("__MEQT_EndsAt", nil);
    p26:SetAttribute("__MEQT_ShowMobileButtons", nil);
    p26:SetAttribute("__MEQT_MobileButtonCount", nil);
end;

local function resolveBranchForOutcome(p27: any, p28: string) -- Line: 230
    local v29;

    if p27 then
        v29 = p27.OnSuccess;
    else
        v29 = p27;
    end;

    local v30 = type(v29) ~= "string" and "" or v29:gsub("^%s+", ""):gsub("%s+$", "");
    local v31;

    if p27 then
        v31 = p27.OnFailed;
    else
        v31 = p27;
    end;

    local v32 = type(v31) ~= "string" and "" or v31:gsub("^%s+", ""):gsub("%s+$", "");
    local v33;

    if p27 then
        v33 = p27.OnTimedOut;
    else
        v33 = p27;
    end;

    local v34 = type(v33) ~= "string" and "" or v33:gsub("^%s+", ""):gsub("%s+$", "");

    if p27 then
        p27 = p27.OnWrongKey;
    end;

    local v35 = type(p27) ~= "string" and "" or p27:gsub("^%s+", ""):gsub("%s+$", "");

    if p28 == "success" then
        return v30;
    end;

    if p28 == "timeout" then
        if v34 == "" then
            return v32;
        end;

        return v34;
    end;

    if p28 ~= "wrong_key" then
        return v32;
    end;

    if v35 == "" then
        return v32;
    end;

    return v35;
end;

local function isMoveInterrupted(p36) -- Line: 254
    if type(p36) == "table" then
        return p36.Cancelled == true and true or (p36.Intcheck and p36.Intcheck.interrupted == true and true or false);
    end;

    return false;
end;

local function clampNumber(p37, p38, p39, p40) -- Line: 267
    local v41 = tonumber(p37);

    if type(v41) == "number" and v41 == v41 then
        p40 = v41;
    end;

    return math.clamp(p40, p38, p39);
end;

local function runQuickTime(p42: userdata, p43: any, p44: any) -- Line: 276
    -- upvalues: parseSequence (copy), Players (copy), Workspace (copy), HttpService (copy), getContextStore (copy), setQuickTimeUiAttributes (copy), clearQuickTimeUiAttributes (copy)
    local v45;

    if p43 then
        v45 = p43.Sequence;
    else
        v45 = p43;
    end;

    local v46, v47 = parseSequence(v45);

    if #v46 <= 0 then
        warn("[QuickTime] sequence is empty or invalid; resolving as failed.");

        return "failed";
    end;

    if Players:GetPlayerFromCharacter(p42) == nil then
        warn("[QuickTime] character has no owning player; resolving as failed.");

        return "failed";
    end;

    local ServerTimeNow = Workspace:GetServerTimeNow();
    local v48;

    if p43 then
        v48 = p43.TimeLimit;
    else
        v48 = p43;
    end;

    local v49 = tonumber(v48);
    local v50 = (type(v49) ~= "number" or v49 ~= v49) and 2.5 or v49;
    local math_clamp_ret = math.clamp(v50, 0.1, 60);
    local v51;

    if p43 then
        v51 = p43.KeyWindow;
    else
        v51 = p43;
    end;

    local v52 = tonumber(v51);
    local v53 = (type(v52) ~= "number" or v52 ~= v52) and 0.85 or v52;
    local math_clamp_ret2 = math.clamp(v53, 0, 30);
    p43 = p43;
    local v54;

    if p43 then
        v54 = p43.MobileButtonCount;
    else
        v54 = p43;
    end;

    local v55 = tonumber(v54);
    local v56 = (type(v55) ~= "number" or v55 ~= v55) and 3 or v55;
    local math_clamp_ret3 = math.clamp(v56, 1, 6);
    local math_floor_ret = math.floor(math_clamp_ret3);
    local v57 = {
        Active = true,
        CurrentIndex = 1,
        Token = "qte_" .. HttpService:GenerateGUID(false),
        Sequence = v46,
        DisplaySequence = v47,
        KeyQueue = {},
        StartAt = ServerTimeNow,
        EndsAt = ServerTimeNow + math_clamp_ret,
        LastSuccessAt = ServerTimeNow,
        KeyWindow = math_clamp_ret2,
        MobileButtonCount = math_floor_ret
    };
    local v58 = ServerTimeNow + 0.12;
    local v59 = getContextStore();
    v59[p42] = v57;
    setQuickTimeUiAttributes(p42, v57, p43);
    local u60 = "failed";
    local u61 = false;

    local function finish(p62: string) -- Line: 316
        -- upvalues: u61 (ref), u60 (ref)
        if u61 then
            return;
        end;

        u61 = true;
        u60 = p62;
    end;

    while not u61 do
        if v59[p42] ~= v57 then
            if not u61 then
                u61 = true;
                u60 = "failed";
            end;
        end;

        if not (p42 and p42.Parent) then
            if not u61 then
                u61 = true;
                u60 = "failed";
            end;
        end;

        local v63;

        if type(p44) == "table" then
            v63 = p44.Cancelled == true and true or (p44.Intcheck and p44.Intcheck.interrupted == true and true or false);
        else
            v63 = false;
        end;

        if v63 then
            if not u61 then
                u61 = true;
                u60 = "failed";
            end;
        end;

        local ServerTimeNow2 = Workspace:GetServerTimeNow();
        local EndsAt = v57.EndsAt;

        if v57.KeyWindow > 0 then
            EndsAt = math.min(EndsAt, v57.LastSuccessAt + v57.KeyWindow);
        end;

        if EndsAt <= ServerTimeNow2 then
            if not u61 then
                u61 = true;
                u60 = "timeout";
            end;
        end;

        while #v57.KeyQueue > 0 do
            local table_remove_ret = table.remove(v57.KeyQueue, 1);

            if type(table_remove_ret) == "table" then
                local v64 = tonumber(table_remove_ret.Time) or ServerTimeNow2;

                if v64 < v58 then
                    warn(string.format("[QuickTimeDiag] startup_input_discard token=%s key=%s payloadT=%.3f startAt=%.3f grace=%.3f", tostring(v57.Token), tostring(table_remove_ret.KeyName), v64, ServerTimeNow, 0.12));
                else
                    local KeyName = table_remove_ret.KeyName;
                    local v65 = type(KeyName) ~= "string" and "" or KeyName:gsub("^%s+", ""):gsub("%s+$", "");
                    local v66 = v57.Sequence[v57.CurrentIndex];
                    local v67 = v66 and v66.KeyName or nil;

                    if v67 == nil then
                        if not u61 then
                            u61 = true;
                            u60 = "success";
                        end;

                        break;
                    end;

                    if v65 ~= v67 then
                        warn(string.format("[QuickTimeDiag] wrong_key token=%s got=%s expected=%s step=%d/%d t=%.3f", tostring(v57.Token), tostring(v65), tostring(v67), tonumber(v57.CurrentIndex) or -1, #v57.Sequence, v64));

                        if not u61 then
                            u61 = true;
                            u60 = "wrong_key";
                        end;

                        break;
                    end;

                    v57.CurrentIndex = v57.CurrentIndex + 1;
                    v57.LastSuccessAt = v64;

                    if v57.CurrentIndex > #v57.Sequence then
                        if not u61 then
                            u61 = true;
                            u60 = "success";
                        end;

                        break;
                    end;

                    if p42 and p42.Parent then
                        local v68 = v57.Sequence[v57.CurrentIndex];
                        p42:SetAttribute("__MEQT_CurrentIndex", v57.CurrentIndex);
                        p42:SetAttribute("__MEQT_ExpectedKey", v68 and v68.KeyName or "");
                    end;
                end;
            end;
        end;

        if not u61 then
            task.wait();
        end;
    end;

    if v59[p42] == v57 then
        v59[p42] = nil;
    end;

    v57.Active = false;
    clearQuickTimeUiAttributes(p42);
    local v69 = Workspace:GetServerTimeNow() - ServerTimeNow;

    if u60 ~= "success" and v69 <= 0.32 then
        warn(string.format("[QuickTimeDiag] fast_fail token=%s outcome=%s elapsed=%.3f sequence=%s", tostring(v57.Token), tostring(u60), tonumber(v69) or -1, (tostring(v57.DisplaySequence))));
    end;

    return u60;
end;

function v1.Summary(p70) -- Line: 422
    -- upvalues: parseSequence (copy)
    local v71;

    if p70 then
        v71 = p70.Sequence;
    else
        v71 = p70;
    end;

    local v72, v73 = parseSequence(v71);

    if p70 then
        p70 = p70.TimeLimit;
    end;

    local v74 = tonumber(p70);
    local v75 = (type(v74) ~= "number" or v74 ~= v74) and 2.5 or v74;
    local math_clamp_ret = math.clamp(v75, 0.1, 60);

    if #v72 <= 0 then
        return ("Invalid sequence (%.2fs)"):format(math_clamp_ret);
    end;

    return ("%s (%.2fs)"):format(v73, math_clamp_ret);
end;

function v1.onEventPlay(p76, p77) -- Line: 431
end;

function v1.onEventScrub(p78, p79) -- Line: 434
end;

function v1.onEventEnd(p80) -- Line: 437
end;

function v1.onEventCancel(p81) -- Line: 440
end;

function v1.getDuration(p82) -- Line: 443
    local v83 = tonumber((p82 and (p82.Data and p82.Data.Properties) or {}).TimeLimit);
    local v84 = (type(v83) ~= "number" or v83 ~= v83) and 2.5 or v83;

    return math.clamp(v84, 0.1, 60);
end;

function v1.onLivePlay(p85: userdata, p86: any, p87: any) -- Line: 448
    -- upvalues: runQuickTime (copy), resolveBranchForOutcome (copy)
    local v88 = p86 and p86.Properties or {};
    local v89 = runQuickTime(p85, v88, p87);
    local v90;

    if type(p87) == "table" then
        v90 = p87.Cancelled == true and true or (p87.Intcheck and p87.Intcheck.interrupted == true and true or false);
    else
        v90 = false;
    end;

    if v90 then
        return true;
    end;

    local v91 = resolveBranchForOutcome(v88, v89);

    if v91 ~= "" and type(p87) == "table" then
        p87.JumpLabel = v91;
    end;

    return true;
end;

return v1;