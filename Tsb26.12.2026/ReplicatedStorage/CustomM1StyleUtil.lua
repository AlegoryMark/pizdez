-- ModuleScript: CustomM1StyleUtil
-- Path: ReplicatedStorage/CustomM1StyleUtil

-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local u1 = {
    animation = true,
    label = true,
    m1hitreg = true,
    m1end = true
};
local u2 = { "Damage", "Hitbox", "SideHitbox", "Offset", "Knockback", "Stun", "KnockbackUp", "RagdollTime", "Speed" };
local u3 = {
    Damage = { 0, 15 },
    Hitbox = { 1, 14 },
    SideHitbox = { 0, 14 },
    Offset = { -8, 4 },
    Knockback = { 0, 80 },
    Stun = { 0, 1.5 },
    KnockbackUp = { 0, 40 },
    RagdollTime = { 0, 3 },
    Speed = { 0.6, 2 },
    LoopDuration = { 0.05, 5 },
    LoopInterval = { 0.05, 5 }
};
local u4 = {
    m1Cooldown = { 0.02, 1 },
    endlag = { 0.4, 2 },
    downslamWindow = { 0, 1.5 }
};
local u5 = {};

local function trimString(p6) -- Line: 48
    if type(p6) ~= "string" then
        return nil;
    end;

    local v7 = p6:gsub("^%s+", ""):gsub("%s+$", "");

    if v7 == "" then
        return nil;
    end;

    return v7;
end;

function u5.trimString(p8) -- Line: 59
    if type(p8) ~= "string" then
        return nil;
    end;

    local v9 = p8:gsub("^%s+", ""):gsub("%s+$", "");

    if v9 == "" then
        return nil;
    end;

    return v9;
end;

function u5.decodeStyleValue(p10) -- Line: 63
    local v11;

    if type(p10) == "string" then
        v11 = p10:gsub("^%s+", ""):gsub("%s+$", "");

        if v11 == "" then
            v11 = nil;
        end;
    else
        v11 = nil;
    end;

    if not v11 then
        return nil;
    end;

    local string_lower_ret = string.lower(v11);

    if string.sub(string_lower_ret, 1, 4) ~= "m1::" then
        return nil;
    end;

    local string_sub_ret = string.sub(v11, 5);

    if type(string_sub_ret) ~= "string" then
        return nil;
    end;

    local v12 = string_sub_ret:gsub("^%s+", ""):gsub("%s+$", "");

    if v12 == "" then
        return nil;
    end;

    return v12;
end;

function u5.encodeStyleValue(p13) -- Line: 75
    -- upvalues: u5 (copy)
    local v14;

    if type(p13) == "string" then
        v14 = p13:gsub("^%s+", ""):gsub("%s+$", "");

        if v14 == "" then
            v14 = nil;
        end;
    else
        v14 = nil;
    end;

    if not v14 then
        return nil;
    end;

    local v15 = u5.decodeStyleValue(v14);

    if v15 then
        return "m1::" .. v15;
    end;

    return "m1::" .. v14;
end;

local function sanitizeAnimationId(p16) -- Line: 87
    -- upvalues: sanitizeAnimationId (copy)
    local v17 = nil;

    if type(p16) == "number" then
        v17 = math.floor(p16 + 0.5);
    elseif type(p16) == "string" then
        local v18 = p16:match("%d+");

        if v18 then
            v17 = tonumber(v18);

            if type(v17) == "number" then
                v17 = math.floor(v17 + 0.5);
            end;
        end;
    elseif type(p16) == "table" then
        v17 = sanitizeAnimationId(p16.AnimationId or p16.animationId);
    end;

    if type(v17) == "number" and v17 > 0 then
        return v17;
    end;

    return nil;
end;

local function normalizeSlotToken(p19, p20) -- Line: 109
    if p19 == nil then
        return nil;
    end;

    local v21 = tostring(p19):lower():gsub("^%s+", ""):gsub("%s+$", "");

    if v21 == "" then
        return nil;
    end;

    local v22 = v21:gsub("[%s_%-]", "");

    if v22 == "uppercut" then
        return "uppercut";
    end;

    if v22 == "downslam" or v22 == "slam" then
        return "downslam";
    end;

    local v23 = tonumber(v22:match("^air(%d+)$")) or (tonumber(v22:match("^airm1(%d+)$")) or tonumber(v22:match("^airhit(%d+)$")));

    if v23 then
        if v23 < 1 or math.min(p20, 4) < v23 then
            return nil;
        end;

        return "air" .. tostring(v23);
    end;

    local v24 = tonumber(v22:match("^m1(%d+)$")) or tonumber(v22:match("^m(%d+)$")) or (tonumber(v22:match("^hit(%d+)$")) or tonumber(v22));

    if type(v24) ~= "number" then
        return nil;
    end;

    local math_floor_ret = math.floor(v24);

    if math_floor_ret < 1 or p20 < math_floor_ret then
        return nil;
    end;

    return math_floor_ret;
end;

local function normalizeSlotMode(p25) -- Line: 153
    return string.lower((tostring(p25 or ""))):gsub("^%s+", ""):gsub("%s+$", "") == "custom" and "Custom" or "Traditional";
end;

local function sanitizeNumberish(p26) -- Line: 161
    local v27 = tonumber(p26);

    if type(v27) == "number" and v27 == v27 then
        return v27;
    end;

    return nil;
end;

local function clampHitregValue(p28, p29) -- Line: 169
    -- upvalues: u3 (copy)
    local v30 = u3[p28];

    if v30 then
        return math.clamp(p29, v30[1], v30[2]);
    end;

    return p29;
end;

local function isAirSlot(p31) -- Line: 177
    local v32;

    if type(p31) == "string" then
        v32 = string.sub(p31, 1, 3) == "air";
    else
        v32 = false;
    end;

    return v32;
end;

local function sanitizeRuntimeEventType(p33) -- Line: 181
    -- upvalues: u1 (copy)
    local v34;

    if type(p33) == "string" then
        v34 = p33:gsub("^%s+", ""):gsub("%s+$", "");

        if v34 == "" then
            v34 = nil;
        end;
    else
        v34 = nil;
    end;

    if not v34 then
        return nil;
    end;

    local string_lower_ret = string.lower(v34);

    if u1[string_lower_ret] then
        return nil;
    end;

    return string_lower_ret == "damage" and "Damage" or (string_lower_ret == "sound" and "Sound" or v34);
end;

local function sanitizeRuntimePropValue(p35, p36) -- Line: 199
    -- upvalues: sanitizeRuntimePropValue (copy)
    local v37 = p36 or 0;

    if v37 > 6 then
        return nil;
    end;

    local v38 = type(p35);

    if v38 == "boolean" then
        return p35;
    end;

    if v38 == "number" then
        local v39 = tonumber(p35);

        if type(v39) == "number" and (v39 == v39 and (v39 ~= (1 / 0) and v39 ~= (-1 / 0))) then
            return v39;
        end;

        return nil;
    end;

    if v38 == "string" then
        return p35;
    end;

    if v38 ~= "table" then
        return nil;
    end;

    local v40 = 0;
    local v41 = 0;
    local v42 = true;

    for i in pairs(p35) do
        v40 = v40 + 1;

        if type(i) ~= "number" or (i < 1 or i % 1 ~= 0) then
            v42 = false;
            break;
        end;

        if v41 < i then
            v41 = i;
        end;
    end;

    if v42 and (v40 > 0 and v41 == v40) then
        local v43 = {};
        local v44 = false;

        for i = 1, v41 do
            local v45 = sanitizeRuntimePropValue(p35[i], v37 + 1);
            local v46;

            if v45 == nil then
                v46 = i;
            else
                v43[i] = v45;
                v46 = i;
                v44 = true;
            end;
        end;

        if v44 then
            return v43;
        end;

        return nil;
    end;

    local v47 = {};
    local v48 = false;

    for i, v in pairs(p35) do
        local v49 = nil;

        if type(i) == "string" then
            if type(i) == "string" then
                v49 = i:gsub("^%s+", ""):gsub("%s+$", "");

                if v49 == "" then
                    v49 = nil;
                end;
            else
                v49 = nil;
            end;
        elseif type(i) == "number" and i == i then
            v49 = tostring(i);
        end;

        if v49 then
            local v50 = sanitizeRuntimePropValue(v, v37 + 1);

            if v50 ~= nil then
                v47[v49] = v50;
                v48 = true;
            end;
        end;
    end;

    if v48 then
        return v47;
    end;

    return nil;
end;

local function sanitizeRuntimeEventProps(p51, p52) -- Line: 275
    -- upvalues: sanitizeRuntimePropValue (copy), u3 (copy)
    if type(p52) ~= "table" then
        return nil;
    end;

    local v53 = sanitizeRuntimePropValue(p52, 0);

    if type(v53) ~= "table" then
        return nil;
    end;

    if p51 == "Damage" then
        for _, v in ipairs({ "Damage", "Hitbox", "SideHitbox", "Offset", "Knockback", "Stun", "KnockbackUp", "RagdollTime", "LoopDuration", "LoopInterval" }) do
            local v54 = tonumber(v53[v]);

            if type(v54) ~= "number" or v54 ~= v54 then
                v54 = nil;
            end;

            if type(v54) == "number" then
                local v55 = u3[v];

                if v55 then
                    v54 = math.clamp(v54, v55[1], v55[2]);
                end;

                v53[v] = v54;
            end;
        end;

        if type(v53.Offset) ~= "number" then
            local v56 = tonumber(v53.RayOffset);

            if type(v56) ~= "number" or v56 ~= v56 then
                v56 = nil;
            end;

            if type(v56) == "number" then
                local Offset = u3.Offset;

                if Offset then
                    v56 = math.clamp(v56, Offset[1], Offset[2]);
                end;

                v53.Offset = v56;
            end;
        end;

        v53.RayOffset = nil;

        for _, v in ipairs({ "Bypass", "UseChargeMultiplier", "VictimTarget", "AllVictims", "IsLooped", "AllowRagdoll" }) do
            if v53[v] == true then
                v53[v] = true;
            elseif v53[v] == false then
                v53[v] = false;
            end;
        end;

        if v53.AllowRagdoll == true and type(v53.RagdollTime) ~= "number" then
            v53.RagdollTime = 1;
        end;

        v53.AllowRagdoll = nil;
    elseif p51 == "Sound" then
        for _, v in ipairs({ "SoundName", "CustomSoundId", "AnchorAttachment" }) do
            local v57 = v53[v];
            local v58;

            if type(v57) == "string" then
                v58 = v57:gsub("^%s+", ""):gsub("%s+$", "");

                if v58 == "" then
                    v58 = nil;
                end;
            else
                v58 = nil;
            end;

            if v58 then
                v53[v] = v58;
            end;
        end;

        for _, v in ipairs({ "Volume", "PlaybackSpeed", "FadeInTime", "FadeOutTime", "SkipBeginningSecs", "SkipEndSecs" }) do
            local v59 = tonumber(v53[v]);

            if type(v59) ~= "number" or v59 ~= v59 then
                v59 = nil;
            end;

            if type(v59) == "number" then
                v53[v] = v59;
            end;
        end;

        for _, v in ipairs({ "Global", "VictimTarget", "AllVictims", "Cancellable", "Looped", "DontMove" }) do
            if v53[v] == true then
                v53[v] = true;
            elseif v53[v] == false then
                v53[v] = false;
            end;
        end;
    end;

    if next(v53) == nil then
        return nil;
    end;

    return v53;
end;

local function sanitizeRuntimeEvents(p60) -- Line: 353
    -- upvalues: u1 (copy), sanitizeRuntimeEventProps (copy)
    if type(p60) ~= "table" then
        return nil;
    end;

    local v61 = {};

    for _, v in ipairs(p60) do
        if #v61 >= 32 then
            break;
        end;

        if type(v) == "table" then
            local v62 = v.type or v.Type;
            local v63;

            if type(v62) == "string" then
                v63 = v62:gsub("^%s+", ""):gsub("%s+$", "");

                if v63 == "" then
                    v63 = nil;
                end;
            else
                v63 = nil;
            end;

            local v64;

            if v63 then
                local string_lower_ret = string.lower(v63);

                if u1[string_lower_ret] then
                    v64 = nil;
                else
                    v64 = string_lower_ret == "damage" and "Damage" or (string_lower_ret == "sound" and "Sound" or v63);
                end;
            else
                v64 = nil;
            end;

            if v64 then
                local v65 = tonumber(v.offset or v.Offset);

                if type(v65) ~= "number" or v65 ~= v65 then
                    v65 = nil;
                end;

                if type(v65) == "number" and v65 >= 0 then
                    local v66 = {
                        type = v64,
                        offset = math.min(v65, 10)
                    };
                    local v67 = v.category or v.Category;
                    local v68;

                    if type(v67) == "string" then
                        v68 = v67:gsub("^%s+", ""):gsub("%s+$", "");

                        if v68 == "" then
                            v68 = nil;
                        end;
                    else
                        v68 = nil;
                    end;

                    if v68 then
                        v66.category = v68;
                    end;

                    local v69 = v.branch or v.Branch;
                    local v70;

                    if type(v69) == "string" then
                        v70 = v69:gsub("^%s+", ""):gsub("%s+$", "");

                        if v70 == "" then
                            v70 = nil;
                        end;
                    else
                        v70 = nil;
                    end;

                    if v70 then
                        v66.branch = v70;
                    end;

                    local v71 = sanitizeRuntimeEventProps(v64, v.props or v.Properties);

                    if v71 then
                        v66.props = v71;
                    end;

                    table.insert(v61, v66);
                end;
            end;
        end;
    end;

    if #v61 == 0 then
        return nil;
    end;

    table.sort(v61, function(p72, p73) -- Line: 391
        local v74;

        if p72 then
            v74 = p72.offset;
        else
            v74 = p72;
        end;

        local v75 = tonumber(v74) or 0;
        local v76;

        if p73 then
            v76 = p73.offset;
        else
            v76 = p73;
        end;

        local v77 = tonumber(v76) or 0;

        if v75 == v77 then
            return tostring(p72 and p72.type or "") < tostring(p73 and p73.type or "");
        end;

        return v75 < v77;
    end);

    return v61;
end;

local function decodeSlotMetadataContext(u78, p79) -- Line: 402
    -- upvalues: HttpService (copy), normalizeSlotToken (copy)
    if type(u78) ~= "string" or u78 == "" then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 406
        -- upvalues: HttpService (ref), u78 (copy)
        return HttpService:JSONDecode(u78);
    end);

    if not (success and (type(result) == "table" and type(result.Slots) == "table")) then
        return nil;
    end;

    local v80 = {};
    local v81 = {};
    local v82 = {};

    for i, v in ipairs(result.Slots) do
        if type(v) == "table" then
            local v83 = normalizeSlotToken(v.slot or v.Slot, p79);

            if v83 ~= nil then
                v82[i] = v83;
                local v84 = v.branch or v.Branch;
                local v85;

                if type(v84) == "string" then
                    v85 = v84:gsub("^%s+", ""):gsub("%s+$", "");

                    if v85 == "" then
                        v85 = nil;
                    end;
                else
                    v85 = nil;
                end;

                if v85 then
                    v80[string.lower(v85)] = v83;
                end;

                if type(v83) == "number" then
                    v83 = tostring(v83);
                end;

                v81[v83] = string.lower((tostring(v.mode or v.Mode or ""))):gsub("^%s+", ""):gsub("%s+$", "") == "custom" and "Custom" or "Traditional";
            end;
        end;
    end;

    if next(v81) == nil and (next(v82) == nil and next(v80) == nil) then
        return nil;
    end;

    local v86 = {};

    if next(v81) == nil or not v81 then
        v81 = nil;
    end;

    v86.slotModes = v81;

    if next(v82) == nil or not v82 then
        v82 = nil;
    end;

    v86.slotByLayer = v82;

    if next(v80) == nil or not v80 then
        v80 = nil;
    end;

    v86.slotByBranchLower = v80;

    return v86;
end;

local function decodeSlotModesFromSlotsMetadata(p87, p88) -- Line: 441
    -- upvalues: decodeSlotMetadataContext (copy)
    local v89 = decodeSlotMetadataContext(p87, p88);

    if type(v89) == "table" then
        return v89.slotModes;
    end;

    return nil;
end;

local function mergeStyleSlotModes(p90, p91) -- Line: 449
    if type(p90) ~= "table" or type(p91) ~= "table" then
        return p90;
    end;

    local v92 = {};
    local v93;

    if type(p90.slotModes) == "table" then
        v93 = p90.slotModes or nil;
    else
        v93 = nil;
    end;

    if type(v93) == "table" then
        for i, v in pairs(v93) do
            v92[i] = string.lower((tostring(v or ""))):gsub("^%s+", ""):gsub("%s+$", "") == "custom" and "Custom" or "Traditional";
        end;
    end;

    for i, v in pairs(p91) do
        v92[i] = string.lower((tostring(v or ""))):gsub("^%s+", ""):gsub("%s+$", "") == "custom" and "Custom" or "Traditional";
    end;

    if next(v92) ~= nil then
        p90.slotModes = v92;
    end;

    return p90;
end;

local function styleDefinitionLooksIncomplete(p94) -- Line: 469
    if type(p94) ~= "table" then
        return true;
    end;

    local slotModes = p94.slotModes;

    if type(slotModes) ~= "table" or next(slotModes) == nil then
        return true;
    end;

    local v95 = false;

    for _, v in pairs(slotModes) do
        if (string.lower((tostring(v or ""))):gsub("^%s+", ""):gsub("%s+$", "") == "custom" and "Custom" or "Traditional") == "Custom" then
            v95 = true;
            break;
        end;
    end;

    if v95 then
        local custom = p94.custom;

        if type(custom) ~= "table" then
            return true;
        end;

        for i, v in pairs(slotModes) do
            if (string.lower((tostring(v or ""))):gsub("^%s+", ""):gsub("%s+$", "") == "custom" and "Custom" or "Traditional") == "Custom" and type(custom[i]) ~= "table" then
                return true;
            end;
        end;
    end;

    return false;
end;

local function normalizeBranch(p96) -- Line: 498
    if type(p96) ~= "string" then
        return nil;
    end;

    local v97 = p96:gsub("^%s+", ""):gsub("%s+$", "");

    if v97 == "" then
        return nil;
    end;

    return v97;
end;

local function slotKeyForStorage(p98) -- Line: 509
    if type(p98) == "number" then
        return tostring(p98);
    end;

    if type(p98) == "string" then
        return p98;
    end;

    return nil;
end;

local function countMapEntries(p99) -- Line: 519
    if type(p99) ~= "table" then
        return 0;
    end;

    local v100 = 0;

    for _ in pairs(p99) do
        v100 = v100 + 1;
    end;

    return v100;
end;

local function sanitizeHitregPayload(p101) -- Line: 530
    -- upvalues: u2 (copy), u3 (copy)
    if type(p101) ~= "table" then
        return nil;
    end;

    local v102 = {};
    local v103 = false;

    for _, v in ipairs(u2) do
        local v104 = tonumber(p101[v]);

        if type(v104) ~= "number" or v104 ~= v104 then
            v104 = nil;
        end;

        if type(v104) == "number" then
            local v105 = u3[v];

            if v105 then
                v104 = math.clamp(v104, v105[1], v105[2]);
            end;

            v102[v] = v104;
            v103 = true;
        end;
    end;

    if type(v102.Offset) ~= "number" then
        local v106 = tonumber(p101.RayOffset);

        if type(v106) ~= "number" or v106 ~= v106 then
            v106 = nil;
        end;

        if type(v106) == "number" then
            local Offset = u3.Offset;

            if Offset then
                v106 = math.clamp(v106, Offset[1], Offset[2]);
            end;

            v102.Offset = v106;
            v103 = true;
        end;
    end;

    if p101.AllowRagdoll == true and type(v102.RagdollTime) ~= "number" then
        v102.RagdollTime = 1;
        v103 = true;
    end;

    local HitBranch = p101.HitBranch;
    local v107;

    if type(HitBranch) == "string" then
        v107 = HitBranch:gsub("^%s+", ""):gsub("%s+$", "");

        if v107 == "" then
            v107 = nil;
        end;
    else
        v107 = nil;
    end;

    if v107 then
        v102.HitBranch = v107;
        v103 = true;
    end;

    local MissBranch = p101.MissBranch;
    local v108;

    if type(MissBranch) == "string" then
        v108 = MissBranch:gsub("^%s+", ""):gsub("%s+$", "");

        if v108 == "" then
            v108 = nil;
        end;
    else
        v108 = nil;
    end;

    if v108 then
        v102.MissBranch = v108;
        v103 = true;
    end;

    if v103 then
        return v102;
    end;

    return nil;
end;

local function cloneShallowTable(p109) -- Line: 570
    if type(p109) ~= "table" then
        return nil;
    end;

    local v110 = {};

    for i, v in pairs(p109) do
        v110[i] = v;
    end;

    return v110;
end;

local function collectTimelineContext(p111, u112, u113) -- Line: 581
    -- upvalues: normalizeSlotToken (copy), sanitizeAnimationId (copy), u1 (copy)
    if type(p111) ~= "table" then
        return nil;
    end;

    local function resolveSlotToken(p114, p115, p116) -- Line: 590
        -- upvalues: normalizeSlotToken (ref), u112 (copy), u113 (copy)
        if p114 then
            p114 = p114.M1Slot or p114.Slot or (p114.EventSlot or p114.Name);
        end;

        local v117 = normalizeSlotToken(p114, u112);

        if v117 ~= nil then
            return v117;
        end;

        local v118;

        if type(u113) == "table" then
            v118 = u113.slotByBranchLower or nil;
        else
            v118 = nil;
        end;

        if type(v118) == "table" and p115 then
            local v119 = v118[string.lower(p115)];

            if v119 ~= nil then
                return v119;
            end;
        end;

        local v120;

        if type(u113) == "table" then
            v120 = u113.slotByLayer or nil;
        else
            v120 = nil;
        end;

        if type(v120) == "table" then
            local v121 = v120[p116];

            if v121 ~= nil then
                return v121;
            end;
        end;

        return normalizeSlotToken(p115, u112);
    end;

    local v122 = {};
    local v123 = {};
    local v124 = {};
    local v125 = {};
    local v126 = {};

    for _, v in ipairs(p111) do
        if type(v) == "table" then
            local EventType = v.EventType;
            local v127 = type(v.Properties) == "table" and (v.Properties or {}) or {};
            local v128 = tonumber(v.Layer) or 0;
            local v129 = tonumber(v.Time) or 0;
            local _branch = v127._branch;
            local v130;

            if type(_branch) == "string" then
                v130 = _branch:gsub("^%s+", ""):gsub("%s+$", "");

                if v130 == "" then
                    v130 = nil;
                end;
            else
                v130 = nil;
            end;

            local v131 = resolveSlotToken(v127, v130, v128);
            local v132;

            if type(v131) == "number" then
                v132 = tostring(v131);
            elseif type(v131) == "string" then
                v132 = v131;
            else
                v132 = nil;
            end;

            if EventType == "Animation" then
                if sanitizeAnimationId(v127.AnimationId) then
                    local v133 = {
                        time = v129,
                        layer = v128,
                        slot = v131,
                        slotKey = v132,
                        branch = v130,
                        editorUid = tonumber(v127.__EditorUid)
                    };
                    table.insert(v123, v133);
                end;
            elseif EventType == "M1Hitreg" or EventType == "M1End" then
                local v134 = {
                    eventType = EventType,
                    time = v129,
                    layer = v128,
                    branch = v130,
                    ownerUid = tonumber(v127.__M1TraditionalOwnerUid),
                    props = v127
                };
                table.insert(v124, v134);
            else
                local v135;

                if type(EventType) == "string" then
                    v135 = EventType:gsub("^%s+", ""):gsub("%s+$", "");

                    if v135 == "" then
                        v135 = nil;
                    end;
                else
                    v135 = nil;
                end;

                local v136;

                if v135 then
                    local string_lower_ret = string.lower(v135);

                    if u1[string_lower_ret] then
                        v136 = nil;
                    else
                        v136 = string_lower_ret == "damage" and "Damage" or (string_lower_ret == "sound" and "Sound" or v135);
                    end;
                else
                    v136 = nil;
                end;

                if v136 then
                    local v137 = {
                        eventType = v136
                    };
                    local EventCategory = v.EventCategory;
                    local v138;

                    if type(EventCategory) == "string" then
                        v138 = EventCategory:gsub("^%s+", ""):gsub("%s+$", "");

                        if v138 == "" then
                            v138 = nil;
                        end;
                    else
                        v138 = nil;
                    end;

                    v137.eventCategory = v138;
                    v137.time = v129;
                    v137.layer = v128;
                    v137.branch = v130;
                    v137.slot = v131;
                    v137.props = v127;

                    if v130 then
                        v122[v130] = v122[v130] or {};
                        table.insert(v122[v130], v137);
                    end;

                    v125[v128] = v125[v128] or {};
                    table.insert(v125[v128], v137);

                    if type(v132) == "string" and v132 ~= "" then
                        v126[v132] = v126[v132] or {};
                        table.insert(v126[v132], v137);
                    end;
                end;
            end;
        end;
    end;

    if #v123 == 0 then
        return nil;
    end;

    table.sort(v123, function(p139, p140) -- Line: 675
        if p139.time == p140.time then
            return p139.layer < p140.layer;
        end;

        return p139.time < p140.time;
    end);
    local v141 = {};
    local v142 = 1;

    for _, v in ipairs(v123) do
        if type(v.slot) == "number" then
            v141[v.slot] = true;
        end;
    end;

    for _, v in ipairs(v123) do
        local v143;

        if v.slot == nil then
            v143 = v;

            while v142 <= u112 and v141[v142] do
                v142 = v142 + 1;
            end;

            if v142 <= u112 then
                v143.slot = v142;
                v143.slotKey = tostring(v142);
                v141[v142] = true;
                v142 = v142 + 1;
            end;
        else
            v143 = v;
        end;

        if type(v143.slotKey) ~= "string" or v143.slotKey == "" then
            local slot = v143.slot;

            if type(slot) == "number" then
                slot = tostring(slot);
            elseif type(slot) ~= "string" then
                slot = nil;
            end;

            v143.slotKey = slot;
        end;
    end;

    return {
        animations = v123,
        companions = v124,
        otherByBranch = v122,
        otherByLayer = v125,
        otherBySlot = v126
    };
end;

local function findTraditionalCompanion(p144, p145, p146) -- Line: 715
    if type(p144) ~= "table" or type(p146) ~= "table" then
        return nil;
    end;

    if type(p144.editorUid) == "number" then
        for _, v in ipairs(p146) do
            if v.eventType == p145 and v.ownerUid == p144.editorUid then
                return v;
            end;
        end;
    end;

    local branch = p144.branch;

    if type(branch) ~= "string" or branch == "" then
        return nil;
    end;

    local v147 = (1 / 0);
    local v148 = nil;

    for _, v in ipairs(p146) do
        if v.eventType == p145 and v.branch == branch then
            local v149 = (tonumber(v.time) or 0) - (tonumber(p144.time) or 0);
            local math_abs_ret = math.abs(v149);

            if math_abs_ret < v147 then
                v148 = v;
                v147 = math_abs_ret;
            end;
        end;
    end;

    return v148;
end;

local function findOwnerAnimationForSlot(p150, p151) -- Line: 744
    if type(p151) ~= "table" then
        return nil;
    end;

    local v152 = tonumber(p150);

    if type(v152) ~= "number" then
        local v153;

        if type(p150) == "string" then
            v153 = string.sub(p150, 1, 3) == "air";
        else
            v153 = false;
        end;

        if v153 then
            for _, v in ipairs(p151) do
                if v.slotKey == p150 then
                    return v;
                end;
            end;
        end;

        return nil;
    end;

    local math_floor_ret = math.floor(v152 + 0.5);

    for _, v in ipairs(p151) do
        if v.slot == math_floor_ret then
            return v;
        end;
    end;

    local v154 = {};

    for _, v in ipairs(p151) do
        if type(v.slot) == "number" then
            table.insert(v154, v);
        end;
    end;

    table.sort(v154, function(p155, p156) -- Line: 762
        if p155.time == p156.time then
            return p155.layer < p156.layer;
        end;

        return p155.time < p156.time;
    end);

    return v154[math_floor_ret];
end;

local function findNextAnimationTime(p157, p158) -- Line: 780
    if type(p157) ~= "table" or type(p158) ~= "table" then
        return nil;
    end;

    local branch = p157.branch;
    local slotKey = p157.slotKey;

    if not slotKey then
        slotKey = p157.slot;

        if type(slotKey) == "number" then
            slotKey = tostring(slotKey);
        elseif type(slotKey) ~= "string" then
            slotKey = nil;
        end;
    end;

    if not (type(branch) == "string" and branch ~= "" or type(slotKey) == "string" and slotKey ~= "") then
        return nil;
    end;

    local v159 = tonumber(p157.time) or 0;
    local v160 = tonumber(p157.layer) or 0;
    local v161 = nil;

    for _, v in ipairs(p158) do
        local v162;

        if type(branch) == "string" and (branch ~= "" and v ~= p157) then
            v162 = v.branch == branch;
        else
            v162 = false;
        end;

        local v163 = not v162;

        if v163 then
            if type(slotKey) == "string" and (slotKey ~= "" and v ~= p157) then
                local slotKey2 = v.slotKey;

                if not slotKey2 then
                    slotKey2 = v.slot;

                    if type(slotKey2) == "number" then
                        slotKey2 = tostring(slotKey2);
                    elseif type(slotKey2) ~= "string" then
                        slotKey2 = nil;
                    end;
                end;

                v163 = slotKey2 == slotKey;
            else
                v163 = false;
            end;
        end;

        if v162 or v163 then
            local v164 = tonumber(v.time) or 0;

            if (v159 < v164 or v164 == v159 and v160 < (tonumber(v.layer) or 0)) and (v161 == nil or v164 < v161) then
                v161 = v164;
            end;
        end;
    end;

    return v161;
end;

local function collectCustomEventsForOwner(p165, p166) -- Line: 808
    -- upvalues: findNextAnimationTime (copy), u1 (copy), sanitizeRuntimeEventProps (copy)
    if type(p165) ~= "table" or type(p166) ~= "table" then
        return nil;
    end;

    local v167 = {};
    local v168 = {};

    if type(p165.branch) == "string" and p165.branch ~= "" then
        local v169 = p166.otherByBranch and p166.otherByBranch[p165.branch];

        if type(v169) == "table" then
            for _, v in ipairs(v169) do
                if not v168[v] then
                    v168[v] = true;
                    table.insert(v167, v);
                end;
            end;
        end;
    end;

    local v170 = p166.otherByLayer and p166.otherByLayer[tonumber(p165.layer) or 0];

    if type(v170) == "table" then
        for _, v in ipairs(v170) do
            if not v168[v] then
                v168[v] = true;
                table.insert(v167, v);
            end;
        end;
    end;

    local slotKey = p165.slotKey;

    if not slotKey then
        slotKey = p165.slot;

        if type(slotKey) == "number" then
            slotKey = tostring(slotKey);
        elseif type(slotKey) ~= "string" then
            slotKey = nil;
        end;
    end;

    local v171;

    if type(slotKey) == "string" and (slotKey ~= "" and p166.otherBySlot) then
        v171 = p166.otherBySlot[slotKey] or nil;
    else
        v171 = nil;
    end;

    if type(v171) == "table" then
        for _, v in ipairs(v171) do
            if not v168[v] then
                v168[v] = true;
                table.insert(v167, v);
            end;
        end;
    end;

    if #v167 == 0 then
        return nil;
    end;

    local v172 = tonumber(p165.time) or 0;
    local v173 = findNextAnimationTime(p165, p166.animations);
    local v174 = {};

    for _, v in ipairs(v167) do
        local v175;

        if v then
            v175 = v.eventType;
        else
            v175 = v;
        end;

        local v176;

        if type(v175) == "string" then
            v176 = v175:gsub("^%s+", ""):gsub("%s+$", "");

            if v176 == "" then
                v176 = nil;
            end;
        else
            v176 = nil;
        end;

        local v177;

        if v176 then
            local string_lower_ret = string.lower(v176);

            if u1[string_lower_ret] then
                v177 = nil;
            else
                v177 = string_lower_ret == "damage" and "Damage" or (string_lower_ret == "sound" and "Sound" or v176);
            end;
        else
            v177 = nil;
        end;

        local v178;

        if v then
            v178 = v.time;
        else
            v178 = v;
        end;

        local v179 = tonumber(v178) or 0;

        if v177 and (v179 >= v172 and (type(v173) ~= "number" or v173 > v179)) then
            local v180 = {
                type = v177,
                offset = v179 - v172
            };
            local v181;

            if v then
                v181 = v.eventCategory;
            else
                v181 = v;
            end;

            local v182;

            if type(v181) == "string" then
                v182 = v181:gsub("^%s+", ""):gsub("%s+$", "");

                if v182 == "" then
                    v182 = nil;
                end;
            else
                v182 = nil;
            end;

            if v182 then
                v180.category = v182;
            end;

            local v183;

            if v then
                v183 = v.branch;
            else
                v183 = v;
            end;

            local v184;

            if type(v183) == "string" then
                v184 = v183:gsub("^%s+", ""):gsub("%s+$", "");

                if v184 == "" then
                    v184 = nil;
                end;
            else
                v184 = nil;
            end;

            if v184 then
                v180.branch = v184;
            end;

            local v185;

            if v then
                v185 = v.props;
            else
                v185 = v;
            end;

            local v186 = sanitizeRuntimeEventProps(v177, v185);

            if v186 then
                v180.props = v186;
            end;

            table.insert(v174, v180);
        end;
    end;

    if #v174 == 0 then
        return nil;
    end;

    table.sort(v174, function(p187, p188) -- Line: 887
        local v189;

        if p187 then
            v189 = p187.offset;
        else
            v189 = p187;
        end;

        local v190 = tonumber(v189) or 0;
        local v191;

        if p188 then
            v191 = p188.offset;
        else
            v191 = p188;
        end;

        local v192 = tonumber(v191) or 0;

        if v190 == v192 then
            return tostring(p187 and p187.type or "") < tostring(p188 and p188.type or "");
        end;

        return v190 < v192;
    end);

    return v174;
end;

local function enrichCustomSlotsFromTimeline(p193, p194, p195, p196) -- Line: 898
    -- upvalues: collectTimelineContext (copy), findOwnerAnimationForSlot (copy), collectCustomEventsForOwner (copy), findTraditionalCompanion (copy), sanitizeHitregPayload (copy), u2 (copy), u3 (copy)
    if type(p193) ~= "table" then
        return p193;
    end;

    local v197;

    if type(p193.slotModes) == "table" then
        v197 = p193.slotModes or nil;
    else
        v197 = nil;
    end;

    if type(v197) ~= "table" then
        return p193;
    end;

    local v198 = collectTimelineContext(p194, p195, p196);

    if type(v198) ~= "table" then
        return p193;
    end;

    local v199;

    if type(p193.custom) == "table" then
        local custom = p193.custom;

        if type(custom) == "table" then
            v199 = {};

            for i, v in pairs(custom) do
                v199[i] = v;
            end;
        else
            v199 = nil;
        end;

        if not v199 then
            v199 = {};
        end;
    else
        v199 = {};
    end;

    local v200 = 0;
    local v201 = 0;

    for i, v in pairs(v197) do
        if (string.lower((tostring(v or ""))):gsub("^%s+", ""):gsub("%s+$", "") == "custom" and "Custom" or "Traditional") == "Custom" then
            v200 = v200 + 1;
            local v202 = findOwnerAnimationForSlot(i, v198.animations);

            if type(v202) == "table" then
                local v203, v204;
                local v205 = 0;

                while true do
                    if v205 == 0 then
                        v205 = -1;

                        if type(v199[i]) == "table" then
                            local v206 = v199[i];

                            if type(v206) == "table" then
                                v204 = i;
                                v203 = {};

                                for i2, v2 in pairs(v206) do
                                    v203[i2] = v2;
                                end;
                            else
                                v204 = i;
                                v203 = nil;
                            end;

                            if v203 then
                                v205 = 1;
                                continue;
                            end;
                        else
                            v204 = i;
                        end;

                        v203 = {};
                        v205 = 1;
                        continue;
                    elseif v205 == 1 then
                        v205 = -1;
                        local v207 = collectCustomEventsForOwner(v202, v198);

                        if v207 and type(v203.events) ~= "table" then
                            v203.events = v207;
                        end;

                        if type(v203.hitreg) ~= "table" then
                            local v208 = findTraditionalCompanion(v202, "M1Hitreg", v198.companions);

                            if v208 then
                                local v209 = sanitizeHitregPayload(v208.props) or {};
                                v209.offset = (tonumber(v208.time) or 0) - (tonumber(v202.time) or 0);
                                v203.hitreg = v209;
                            elseif type(v203.events) == "table" then
                                for _, v2 in ipairs(v203.events) do
                                    if v2.type == "Damage" then
                                        local v210 = type(v2.props) == "table" and (v2.props or {}) or {};
                                        local v211 = {};

                                        for _, v3 in ipairs(u2) do
                                            local v212 = tonumber(v210[v3]);

                                            if type(v212) ~= "number" or v212 ~= v212 then
                                                v212 = nil;
                                            end;

                                            if type(v212) == "number" then
                                                local v213 = u3[v3];

                                                if v213 then
                                                    v212 = math.clamp(v212, v213[1], v213[2]);
                                                end;

                                                v211[v3] = v212;
                                            end;
                                        end;

                                        if type(v211.Offset) ~= "number" then
                                            local v214 = tonumber(v210.RayOffset);

                                            if type(v214) ~= "number" or v214 ~= v214 then
                                                v214 = nil;
                                            end;

                                            if type(v214) == "number" then
                                                local Offset = u3.Offset;

                                                if Offset then
                                                    v214 = math.clamp(v214, Offset[1], Offset[2]);
                                                end;

                                                v211.Offset = v214;
                                            end;
                                        end;

                                        local v215 = tonumber(v2.offset);

                                        if type(v215) ~= "number" or v215 ~= v215 then
                                            v215 = nil;
                                        end;

                                        v211.offset = v215 or 0;

                                        if v210.AllowRagdoll == true and type(v211.RagdollTime) ~= "number" then
                                            v211.RagdollTime = 1;
                                        end;

                                        if next(v211) ~= nil then
                                            v203.hitreg = v211;
                                        end;

                                        break;
                                    end;
                                end;
                            end;
                        end;

                        local v216 = type(v203["end"]) ~= "table" and findTraditionalCompanion(v202, "M1End", v198.companions);

                        if v216 then
                            local v217 = {
                                offset = (tonumber(v216.time) or 0) - (tonumber(v202.time) or 0)
                            };
                            local v218 = tonumber(v216.props and v216.props.EndBuffer);

                            if type(v218) ~= "number" or v218 ~= v218 then
                                v218 = nil;
                            end;

                            v217.buffer = v218 or 0;
                            v203["end"] = v217;
                        end;

                        if next(v203) ~= nil then
                            v199[v204] = v203;
                            v201 = v201 + 1;
                        end;

                        break;
                    else
                        break;
                    end;
                end;
            else
                warn(string.format("[CustomM1PersistDiag][Server] stage=enrich_slot_owner_missing slot=%s mode=%s", tostring(i), (tostring(v))));
            end;
        end;
    end;

    if next(v199) ~= nil then
        p193.custom = v199;
    end;

    if v200 > 0 then
        local l_warn = warn;
        local string_format = string.format;
        local v219 = tonumber(v200) or 0;
        local v220 = tonumber(v201) or 0;
        local custom = p193.custom;
        local v221;

        if type(custom) == "table" then
            v221 = 0;

            for _ in pairs(custom) do
                v221 = v221 + 1;
            end;
        else
            v221 = 0;
        end;

        l_warn(string_format("[CustomM1PersistDiag][Server] stage=enrich_custom_from_timeline customSlots=%d filledSlots=%d customCount=%d", v219, v220, tonumber(v221) or 0));
    end;

    return p193;
end;

local function sanitizeStyleDefinition(p222, p223) -- Line: 1004
    -- upvalues: sanitizeAnimationId (copy), normalizeSlotToken (copy), u4 (copy), u2 (copy), u3 (copy), sanitizeRuntimeEvents (copy)
    if type(p222) ~= "table" then
        return nil;
    end;

    local u224 = {};
    local u225 = {};
    local u226 = nil;
    local u227 = nil;
    local v228 = p222.comboLength or (p222.ComboLength or p222.length);

    local function assignSlot(p229, p230) -- Line: 1015
        -- upvalues: sanitizeAnimationId (ref), u226 (ref), u227 (ref), u224 (copy), u225 (copy)
        local v231 = sanitizeAnimationId(p230);

        if not v231 then
            return;
        end;

        if p229 == "uppercut" then
            if not u226 then
                u226 = v231;
            end;
        elseif p229 == "downslam" then
            if not u227 then
                u227 = v231;
            end;
        elseif type(p229) == "number" then
            if not u224[p229] then
                u224[p229] = v231;
            end;
        else
            local v232;

            if type(p229) == "string" then
                v232 = string.sub(p229, 1, 3) == "air";
            else
                v232 = false;
            end;

            if v232 and not u225[p229] then
                u225[p229] = v231;
            end;
        end;
    end;

    local v233 = p222.hits or p222.Hits;

    if type(v233) == "table" then
        for i, v in pairs(v233) do
            local v234 = normalizeSlotToken(i, p223);

            if type(v234) ~= "number" then
                local v235;

                if type(v) == "table" then
                    v235 = v.slot;
                else
                    v235 = false;
                end;

                v234 = normalizeSlotToken(v235, p223);
            end;

            if type(v234) ~= "number" then
                v234 = tonumber(i);
            end;

            assignSlot(v234, v);
        end;
    end;

    for i, v in pairs(p222) do
        local v236 = normalizeSlotToken(i, p223);

        if v236 then
            assignSlot(v236, v);
        end;
    end;

    local v237 = sanitizeAnimationId(p222.uppercut or p222.Uppercut);

    if v237 and not u226 then
        u226 = v237;
    end;

    local v238 = sanitizeAnimationId(p222.downslam or p222.Downslam);

    if v238 and not u227 then
        u227 = v238;
    end;

    local v239 = p222.air or (p222.Air or p222.airHits);

    if type(v239) == "table" then
        for i, v in pairs(v239) do
            local v240 = normalizeSlotToken(i, p223);

            if type(v240) == "number" then
                v240 = normalizeSlotToken("air" .. tostring(v240), p223);
            end;

            local v241;

            if type(v240) == "string" then
                v241 = string.sub(v240, 1, 3) == "air";
            else
                v241 = false;
            end;

            if v241 then
                assignSlot(v240, v);
            end;
        end;
    end;

    local v242 = 0;

    for i = 1, p223 do
        local v243;

        if u224[i] then
            v242 = i;
            v243 = v242;
            local v244 = v242;
            v242 = v243;
            v244 = v243;
        else
            v243 = i;
        end;
    end;

    local v245 = tonumber(v228);
    local v246;

    if type(v245) == "number" then
        v246 = math.floor(v245 + 0.5);
    else
        v246 = v242;
    end;

    if v246 >= v242 then
        v242 = v246;
    end;

    if v242 < 1 then
        return nil;
    end;

    local math_clamp_ret = math.clamp(v242, 1, p223);
    local v247 = nil;

    for i = 1, p223 do
        if u224[i] then
            v247 = u224[i];
            break;
        end;

        local _ = i;
    end;

    if not v247 then
        return nil;
    end;

    local v248 = {};

    for i = 1, math_clamp_ret do
        v248[i] = u224[i] or v247;
        local _ = i;
    end;

    local v249 = {
        comboLength = math_clamp_ret,
        hits = v248,
        uppercut = u226,
        downslam = u227
    };

    if next(u225) ~= nil then
        v249.air = u225;
    end;

    for i, v in pairs(u4) do
        local v250 = tonumber(p222[i]);

        if type(v250) ~= "number" or v250 ~= v250 then
            v250 = nil;
        end;

        if type(v250) == "number" then
            v249[i] = math.clamp(v250, v[1], v[2]);
        end;
    end;

    local v251 = {};
    local v252 = p222.slotModes or p222.SlotModes;

    if type(v252) == "table" then
        for i, v in pairs(v252) do
            local v253 = normalizeSlotToken(i, p223);

            if v253 ~= nil then
                if type(v253) == "number" then
                    v253 = tostring(v253);
                end;

                v251[v253] = string.lower((tostring(v or ""))):gsub("^%s+", ""):gsub("%s+$", "") == "custom" and "Custom" or "Traditional";
            end;
        end;
    end;

    if next(v251) ~= nil then
        v249.slotModes = v251;
    end;

    local v254 = {};
    local v255 = p222.traditional or p222.Traditional;

    if type(v255) == "table" then
        for i, v in pairs(v255) do
            local v256 = normalizeSlotToken(i, p223);

            if v256 ~= nil and type(v) == "table" then
                if type(v256) == "number" then
                    v256 = tostring(v256);
                end;

                local v257 = {};
                local v258 = v.hitreg or v.Hitreg;
                local v259;

                if type(v258) == "table" then
                    v259 = v;
                    local v260 = {};

                    for _, v2 in ipairs(u2) do
                        local v261 = tonumber(v258[v2]);

                        if type(v261) ~= "number" or v261 ~= v261 then
                            v261 = nil;
                        end;

                        if type(v261) == "number" then
                            local v262 = u3[v2];

                            if v262 then
                                v261 = math.clamp(v261, v262[1], v262[2]);
                            end;

                            v260[v2] = v261;
                        end;
                    end;

                    if type(v260.Offset) ~= "number" then
                        local v263 = tonumber(v258.RayOffset);

                        if type(v263) ~= "number" or v263 ~= v263 then
                            v263 = nil;
                        end;

                        if type(v263) == "number" then
                            local Offset = u3.Offset;

                            if Offset then
                                v263 = math.clamp(v263, Offset[1], Offset[2]);
                            end;

                            v260.Offset = v263;
                        end;
                    end;

                    local v264 = tonumber(v258.offset or v258.Offset);

                    if type(v264) ~= "number" or v264 ~= v264 then
                        v264 = nil;
                    end;

                    if type(v264) == "number" then
                        v260.offset = math.clamp(v264, 0, 10);
                    end;

                    if v258.AllowRagdoll == true and type(v260.RagdollTime) ~= "number" then
                        v260.RagdollTime = 1;
                    end;

                    local HitBranch = v258.HitBranch;
                    local v265;

                    if type(HitBranch) == "string" then
                        v265 = HitBranch:gsub("^%s+", ""):gsub("%s+$", "");

                        if v265 == "" then
                            v265 = nil;
                        end;
                    else
                        v265 = nil;
                    end;

                    if v265 then
                        v260.HitBranch = v265;
                    end;

                    local MissBranch = v258.MissBranch;
                    local v266;

                    if type(MissBranch) == "string" then
                        v266 = MissBranch:gsub("^%s+", ""):gsub("%s+$", "");

                        if v266 == "" then
                            v266 = nil;
                        end;
                    else
                        v266 = nil;
                    end;

                    if v266 then
                        v260.MissBranch = v266;
                    end;

                    if next(v260) ~= nil then
                        v257.hitreg = v260;
                    end;
                else
                    v259 = v;
                end;

                local v267 = v259["end"] or v259.End;

                if type(v267) == "table" then
                    local v268 = {};
                    local v269 = tonumber(v267.offset or v267.Offset);

                    if type(v269) ~= "number" or v269 ~= v269 then
                        v269 = nil;
                    end;

                    if type(v269) == "number" then
                        v268.offset = math.clamp(v269, 0, 10);
                    end;

                    local v270 = tonumber(v267.buffer or v267.EndBuffer);

                    if type(v270) ~= "number" or v270 ~= v270 then
                        v270 = nil;
                    end;

                    if type(v270) == "number" then
                        v268.buffer = math.clamp(v270, -2, 2);
                    end;

                    if next(v268) ~= nil then
                        v257["end"] = v268;
                    end;
                end;

                local v271 = sanitizeRuntimeEvents(v259.events or v259.Events);

                if v271 then
                    v257.events = v271;
                end;

                if next(v257) ~= nil then
                    v254[v256] = v257;
                end;
            end;
        end;
    end;

    if next(v254) ~= nil then
        v249.traditional = v254;
    end;

    local v272 = {};
    local v273 = p222.custom or p222.Custom;

    if type(v273) == "table" then
        for i, v in pairs(v273) do
            local v274 = normalizeSlotToken(i, p223);

            if v274 ~= nil and type(v) == "table" then
                if type(v274) == "number" then
                    v274 = tostring(v274);
                end;

                local v275 = {};
                local v276 = v.hitreg or v.Hitreg;
                local v277;

                if type(v276) == "table" then
                    v277 = v;
                    local v278 = {};

                    for _, v2 in ipairs(u2) do
                        local v279 = tonumber(v276[v2]);

                        if type(v279) ~= "number" or v279 ~= v279 then
                            v279 = nil;
                        end;

                        if type(v279) == "number" then
                            local v280 = u3[v2];

                            if v280 then
                                v279 = math.clamp(v279, v280[1], v280[2]);
                            end;

                            v278[v2] = v279;
                        end;
                    end;

                    if type(v278.Offset) ~= "number" then
                        local v281 = tonumber(v276.RayOffset);

                        if type(v281) ~= "number" or v281 ~= v281 then
                            v281 = nil;
                        end;

                        if type(v281) == "number" then
                            local Offset = u3.Offset;

                            if Offset then
                                v281 = math.clamp(v281, Offset[1], Offset[2]);
                            end;

                            v278.Offset = v281;
                        end;
                    end;

                    local v282 = tonumber(v276.offset or v276.Offset);

                    if type(v282) ~= "number" or v282 ~= v282 then
                        v282 = nil;
                    end;

                    if type(v282) == "number" then
                        v278.offset = math.clamp(v282, 0, 10);
                    end;

                    if v276.AllowRagdoll == true and type(v278.RagdollTime) ~= "number" then
                        v278.RagdollTime = 1;
                    end;

                    local HitBranch = v276.HitBranch;
                    local v283;

                    if type(HitBranch) == "string" then
                        v283 = HitBranch:gsub("^%s+", ""):gsub("%s+$", "");

                        if v283 == "" then
                            v283 = nil;
                        end;
                    else
                        v283 = nil;
                    end;

                    if v283 then
                        v278.HitBranch = v283;
                    end;

                    local MissBranch = v276.MissBranch;
                    local v284;

                    if type(MissBranch) == "string" then
                        v284 = MissBranch:gsub("^%s+", ""):gsub("%s+$", "");

                        if v284 == "" then
                            v284 = nil;
                        end;
                    else
                        v284 = nil;
                    end;

                    if v284 then
                        v278.MissBranch = v284;
                    end;

                    if next(v278) ~= nil then
                        v275.hitreg = v278;
                    end;
                else
                    v277 = v;
                end;

                local v285 = v277["end"] or v277.End;

                if type(v285) == "table" then
                    local v286 = {};
                    local v287 = tonumber(v285.offset or v285.Offset);

                    if type(v287) ~= "number" or v287 ~= v287 then
                        v287 = nil;
                    end;

                    if type(v287) == "number" then
                        v286.offset = math.clamp(v287, 0, 10);
                    end;

                    local v288 = tonumber(v285.buffer or v285.EndBuffer);

                    if type(v288) ~= "number" or v288 ~= v288 then
                        v288 = nil;
                    end;

                    if type(v288) == "number" then
                        v286.buffer = math.clamp(v288, -2, 2);
                    end;

                    if next(v286) ~= nil then
                        v275["end"] = v286;
                    end;
                end;

                local v289 = sanitizeRuntimeEvents(v277.events or v277.Events);

                if v289 then
                    v275.events = v289;
                end;

                if next(v275) ~= nil then
                    v272[v274] = v275;
                end;
            end;
        end;
    end;

    if next(v272) ~= nil then
        v249.custom = v272;
    end;

    return v249;
end;

function u5.sanitizeStyleDefinition(p290, p291) -- Line: 1307
    -- upvalues: sanitizeStyleDefinition (copy)
    return sanitizeStyleDefinition(p290, p291 or 8);
end;

function u5.decodeStyleMetadata(u292, p293) -- Line: 1311
    -- upvalues: HttpService (copy), sanitizeStyleDefinition (copy)
    if type(u292) ~= "string" or u292 == "" then
        return nil;
    end;

    if #u292 > 4096 then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 1319
        -- upvalues: HttpService (ref), u292 (copy)
        return HttpService:JSONDecode(u292);
    end);

    if success then
        return sanitizeStyleDefinition(result, p293 or 8);
    end;

    return nil;
end;

function u5.inferStyleDefinitionFromMoveData(p294, p295, p296) -- Line: 1329
    -- upvalues: sanitizeAnimationId (copy), normalizeSlotToken (copy), sanitizeStyleDefinition (copy), enrichCustomSlotsFromTimeline (copy)
    local v297 = p295 or 8;

    if type(p294) ~= "table" then
        return nil;
    end;

    local v298 = {};

    for _, v in ipairs(p294) do
        if type(v) == "table" and v.EventType == "Animation" then
            local v299 = type(v.Properties) == "table" and (v.Properties or {}) or {};
            local v300 = sanitizeAnimationId(v299.AnimationId);

            if v300 then
                local _branch = v299._branch;
                local v301;

                if type(_branch) == "string" then
                    v301 = _branch:gsub("^%s+", ""):gsub("%s+$", "");

                    if v301 == "" then
                        v301 = nil;
                    end;
                else
                    v301 = nil;
                end;

                local v302 = tonumber(v.Layer) or 0;
                local v303 = normalizeSlotToken(v299.M1Slot or v299.Slot or (v299.EventSlot or v299.Name), v297);

                if v303 == nil then
                    local v304;

                    if type(p296) == "table" then
                        v304 = p296.slotByBranchLower or nil;
                    else
                        v304 = nil;
                    end;

                    if type(v304) == "table" and v301 then
                        v303 = v304[string.lower(v301)];
                    end;
                end;

                if v303 == nil then
                    local v305;

                    if type(p296) == "table" then
                        v305 = p296.slotByLayer or nil;
                    else
                        v305 = nil;
                    end;

                    if type(v305) == "table" then
                        v303 = v305[v302];
                    end;
                end;

                if v303 == nil then
                    v303 = normalizeSlotToken(v301, v297);
                end;

                local v306 = {
                    time = tonumber(v.Time) or 0,
                    layer = v302,
                    animId = v300,
                    slot = v303,
                    mode = string.lower((tostring(v299.M1Mode or ""))):gsub("^%s+", ""):gsub("%s+$", "") == "custom" and "Custom" or "Traditional"
                };
                table.insert(v298, v306);
            end;
        end;
    end;

    if #v298 == 0 then
        return nil;
    end;

    table.sort(v298, function(p307, p308) -- Line: 1381
        if p307.time == p308.time then
            return p307.layer < p308.layer;
        end;

        return p307.time < p308.time;
    end);
    local v309 = {
        hits = {},
        slotModes = {}
    };
    local v310 = 1;

    for _, v in ipairs(v298) do
        local slot = v.slot;
        local v311 = nil;
        local v312;

        if slot == "uppercut" then
            if v309.uppercut == nil then
                v309.uppercut = v.animId;
                v312 = v;
                slot = "uppercut";
            else
                v312 = v;
                slot = "uppercut";
            end;
        elseif slot == "downslam" then
            if v309.downslam == nil then
                v309.downslam = v.animId;
                v312 = v;
                slot = "downslam";
            else
                v312 = v;
                slot = "downslam";
            end;
        elseif type(slot) == "number" then
            if v309.hits[slot] == nil then
                v309.hits[slot] = v.animId;
            end;

            slot = tostring(slot);
            v312 = v;
        else
            local v313;

            if type(slot) == "string" then
                v313 = string.sub(slot, 1, 3) == "air";
            else
                v313 = false;
            end;

            if v313 then
                v309.air = v309.air or {};

                if v309.air[slot] == nil then
                    v309.air[slot] = v.animId;
                    v312 = v;
                else
                    v312 = v;
                end;
            else
                v312 = v;

                while v310 <= v297 and v309.hits[v310] ~= nil do
                    v310 = v310 + 1;
                end;

                if v310 <= v297 then
                    v309.hits[v310] = v312.animId;
                    slot = tostring(v310);
                    v310 = v310 + 1;
                elseif v309.uppercut == nil then
                    v309.uppercut = v312.animId;
                    slot = "uppercut";
                elseif v309.downslam == nil then
                    v309.downslam = v312.animId;
                    slot = "downslam";
                else
                    slot = v311;
                end;
            end;
        end;

        if type(slot) == "string" and slot ~= "" then
            local v314;

            if type(p296) == "table" and type(p296.slotModes) == "table" then
                v314 = p296.slotModes[slot];
            else
                v314 = nil;
            end;

            v309.slotModes[slot] = string.lower((tostring(v312.mode or v314 or ""))):gsub("^%s+", ""):gsub("%s+$", "") == "custom" and "Custom" or "Traditional";
        end;
    end;

    local v315 = sanitizeStyleDefinition(v309, v297);

    if type(v315) == "table" then
        local v316 = enrichCustomSlotsFromTimeline(v315, p294, v297, p296) or v315;
        v315 = sanitizeStyleDefinition(v316, v297) or v316;
    end;

    return v315;
end;

function u5.decodeStyleDefinitionFromEncodedMove(u317, u318, p319) -- Line: 1451
    -- upvalues: decodeSlotMetadataContext (copy), u5 (copy), mergeStyleSlotModes (copy), enrichCustomSlotsFromTimeline (copy), sanitizeStyleDefinition (copy), styleDefinitionLooksIncomplete (copy)
    if typeof(u317) ~= "buffer" then
        return nil;
    end;

    if type(u318) ~= "table" or type(u318.decode) ~= "function" then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 1459
        -- upvalues: u318 (copy), u317 (copy)
        return u318:decode(u317);
    end);

    if not (success and (type(result) == "table" and type(result[1]) == "table")) then
        return nil;
    end;

    local u320 = result[1];
    local Metadata = u320.Metadata;
    local u321 = p319 or 8;
    local u322, u323;

    if type(Metadata) == "table" then
        u322 = decodeSlotMetadataContext(Metadata.M1StyleSlotsV1, u321);

        if u322 then
            u323 = u322.slotModes or nil;
        else
            u323 = nil;
        end;

        if type(u323) == "table" then
            local l_warn = warn;
            local string_format = string.format;
            local v324;

            if type(u323) == "table" then
                v324 = 0;

                for _ in pairs(u323) do
                    v324 = v324 + 1;
                end;
            else
                v324 = 0;
            end;

            l_warn(string_format("[CustomM1PersistDiag][Server] stage=decode_slot_modes slots=%d", tonumber(v324) or 0));
        end;
    else
        u322 = nil;
        u323 = nil;
    end;

    local function buildInferredFromTimeline() -- Line: 1482
        -- upvalues: u5 (ref), u320 (copy), u321 (copy), u322 (ref), mergeStyleSlotModes (ref), u323 (ref), enrichCustomSlotsFromTimeline (ref), sanitizeStyleDefinition (ref)
        local v325 = u5.inferStyleDefinitionFromMoveData(u320.Data, u321, u322);

        if type(v325) ~= "table" then
            return nil;
        end;

        local v326 = mergeStyleSlotModes(v325, u323);
        local v327 = enrichCustomSlotsFromTimeline(v326, u320.Data, u321, u322) or v326;

        return sanitizeStyleDefinition(v327, u321) or v327;
    end;

    if type(Metadata) == "table" then
        local v328 = u5.decodeStyleMetadata(Metadata.M1StyleData, p319);

        if v328 then
            local v329 = mergeStyleSlotModes(v328, u323);
            local v330 = enrichCustomSlotsFromTimeline(v329, u320.Data, u321, u322) or v329;
            local v331 = sanitizeStyleDefinition(v330, u321) or v330;

            if styleDefinitionLooksIncomplete(v331) then
                local v332 = buildInferredFromTimeline();

                if type(v332) == "table" then
                    local l_warn = warn;
                    local string_format = string.format;
                    local v333 = tostring(v332.comboLength);
                    local slotModes = v332.slotModes;
                    local v334;

                    if type(slotModes) == "table" then
                        v334 = 0;

                        for _ in pairs(slotModes) do
                            v334 = v334 + 1;
                        end;
                    else
                        v334 = 0;
                    end;

                    local v335 = tonumber(v334) or 0;
                    local traditional = v332.traditional;
                    local v336;

                    if type(traditional) == "table" then
                        v336 = 0;

                        for _ in pairs(traditional) do
                            v336 = v336 + 1;
                        end;
                    else
                        v336 = 0;
                    end;

                    local v337 = tonumber(v336) or 0;
                    local custom = v332.custom;
                    local v338;

                    if type(custom) == "table" then
                        v338 = 0;

                        for _ in pairs(custom) do
                            v338 = v338 + 1;
                        end;
                    else
                        v338 = 0;
                    end;

                    l_warn(string_format("[CustomM1PersistDiag][Server] stage=decode_style_recovered_from_timeline comboLength=%s slotModes=%d traditional=%d custom=%d", v333, v335, v337, tonumber(v338) or 0));

                    return v332;
                end;
            end;

            return v331;
        end;

        warn("[CustomM1PersistDiag][Server] stage=decode_style_metadata_missing_fallback");
    end;

    return buildInferredFromTimeline();
end;

function u5.resolveStyleDefinitionFromMoveEditor(p339, p340, p341, p342) -- Line: 1520
    -- upvalues: u5 (copy)
    local v343;

    if type(p340) == "string" then
        v343 = p340:gsub("^%s+", ""):gsub("%s+$", "");

        if v343 == "" then
            v343 = nil;
        end;
    else
        v343 = nil;
    end;

    if not v343 then
        return nil;
    end;

    if not (p339 and p339.Parent) then
        return nil;
    end;

    if type(p341) ~= "table" then
        return nil;
    end;

    local v344 = nil;

    if type(p341.getMoveData) == "function" then
        for i = 1, 8 do
            local success, result = pcall(p341.getMoveData, p339.UserId, v343);

            if success and typeof(result) == "buffer" then
                v344 = result;
                break;
            end;

            if not p339.Parent then
                break;
            end;

            task.wait(0.05);
            local _ = i;
        end;
    end;

    if v344 == nil and type(p341.getLoadedMoves) == "function" then
        for i = 1, 8 do
            local success, result = pcall(p341.getLoadedMoves, p339);

            if success and (type(result) == "table" and typeof(result[v343]) == "buffer") then
                v344 = result[v343];
                break;
            end;

            if not p339.Parent then
                break;
            end;

            task.wait(0.05);
            local _ = i;
        end;
    end;

    if v344 == nil then
        return nil;
    end;

    local Schemas = require(game.ReplicatedStorage:WaitForChild("Schemas"));

    if Schemas then
        Schemas = Schemas.moveDataSchema;
    end;

    return u5.decodeStyleDefinitionFromEncodedMove(v344, Schemas, p342);
end;

return u5;