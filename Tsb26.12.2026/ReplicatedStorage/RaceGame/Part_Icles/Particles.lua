-- ModuleScript: Particles
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Particles

-- Decompiled with Potassium's decompiler.

local Range = require(script.Parent.Range);
local EngineAttr = require(script.Parent.EngineAttr);
local EmitterBursts = require(script.Parent.EmitterBursts);
local RollLock = require(script.Parent.RollLock);
local u1 = {};

local function parseDuration(p2) -- Line: 21
    -- upvalues: Range (copy)
    if p2 == nil then
        return nil;
    end;

    if typeof(p2) == "number" then
        return p2;
    end;

    local v3 = {};

    for i in tostring(p2):gmatch("[^,]+") do
        local v4 = tonumber(i:match("^%s*(.-)%s*$"));

        if v4 then
            table.insert(v3, v4);
        end;
    end;

    if #v3 == 0 then
        return nil;
    end;

    if #v3 == 1 then
        return v3[1];
    end;

    local math_min_ret = math.min(v3[1], v3[2]);
    local math_max_ret = math.max(v3[1], v3[2]);

    return Range.RandomValueFromRange(NumberRange.new(math_min_ret, math_max_ret));
end;

u1.parseDuration = parseDuration;

local function _hasTransformedAncestor(p5, p6) -- Line: 34
    local Parent = p5.Parent;

    while Parent and Parent ~= p6 do
        if Parent:GetAttribute("Transformed") then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function _alive(p7) -- Line: 43
    return not p7 or p7();
end;

local function _bumpCancelGen(p8) -- Line: 53
    -- upvalues: EngineAttr (copy)
    local v9 = (p8:GetAttribute("_PartIcleNativeEmitGen") or 0) + 1;
    EngineAttr.write(p8, "_PartIcleNativeEmitGen", v9);

    return v9;
end;

local function _readDurationGen(p10) -- Line: 62
    return p10:GetAttribute("_PartIcleNativeDurationGen") or 0;
end;

local function _bumpDurationGen(p11) -- Line: 65
    -- upvalues: EngineAttr (copy)
    local v12 = (p11:GetAttribute("_PartIcleNativeDurationGen") or 0) + 1;
    EngineAttr.write(p11, "_PartIcleNativeDurationGen", v12);

    return v12;
end;

local function _durationGenStillCurrent(p13, p14) -- Line: 70
    local v15;

    if p13.Parent == nil then
        v15 = false;
    else
        v15 = (p13:GetAttribute("_PartIcleNativeDurationGen") or 0) == p14;
    end;

    return v15;
end;

function u1.SetEnabledForDuration(u16, p17) -- Line: 74
    -- upvalues: EngineAttr (copy)
    local u18 = (u16:GetAttribute("_PartIcleNativeDurationGen") or 0) + 1;
    EngineAttr.write(u16, "_PartIcleNativeDurationGen", u18);
    EngineAttr.writeProp(u16, "Enabled", true);
    task.delay(p17, function() -- Line: 77
        -- upvalues: u16 (copy), u18 (copy), EngineAttr (ref)
        local v19 = u16;
        local v20 = u18;
        local v21;

        if v19.Parent == nil then
            v21 = false;
        else
            v21 = (v19:GetAttribute("_PartIcleNativeDurationGen") or 0) == v20;
        end;

        if v21 then
            EngineAttr.writeProp(u16, "Enabled", false);
        end;
    end);
end;

function u1.ReadNativeGen(p22) -- Line: 50
    return p22:GetAttribute("_PartIcleNativeEmitGen") or 0;
end;

function u1.IsNativeGenCurrent(p23, p24) -- Line: 58
    local v25;

    if p23.Parent == nil then
        v25 = false;
    else
        v25 = (p23:GetAttribute("_PartIcleNativeEmitGen") or 0) == p24;
    end;

    return v25;
end;

function u1.CancelNative(u26) -- Line: 85
    -- upvalues: EngineAttr (copy)
    local v27 = (u26:GetAttribute("_PartIcleNativeEmitGen") or 0) + 1;
    EngineAttr.write(u26, "_PartIcleNativeEmitGen", v27);
    local v28 = (u26:GetAttribute("_PartIcleNativeDurationGen") or 0) + 1;
    EngineAttr.write(u26, "_PartIcleNativeDurationGen", v28);
    pcall(function() -- Line: 88
        -- upvalues: EngineAttr (ref), u26 (copy)
        EngineAttr.writeProp(u26, "Enabled", false);
    end);
end;

function u1.fireEmitter(u29, u30) -- Line: 91
    -- upvalues: RollLock (copy), EngineAttr (copy), EmitterBursts (copy), u1 (copy)
    local u31 = tonumber(u29:GetAttribute("EmitCount")) or 1;
    local v32 = tonumber(u29:GetAttribute("EmitDelay")) or 0;
    local u33 = tonumber(u29:GetAttribute("EmitDuration")) or 0;
    local u34 = u29:GetAttribute("EmitMode") == "Burst";

    if u31 <= 0 and (u34 or u33 <= 0) then
        return;
    end;

    local u35 = u29:GetAttribute("_PartIcleNativeEmitGen") or 0;
    local u36 = RollLock.applies(u29);
    local u37 = u36 and RollLock.emit or nil;

    local function start() -- Line: 100
        -- upvalues: u30 (copy), u29 (copy), u35 (copy), u34 (copy), u36 (copy), u33 (copy), EngineAttr (ref), EmitterBursts (ref), u31 (copy), u37 (copy), RollLock (ref), u1 (ref)
        local v38 = u30;

        if not v38 or v38() then
            local v39 = u29;
            local v40 = u35;
            local v41;

            if v39.Parent == nil then
                v41 = false;
            else
                v41 = (v39:GetAttribute("_PartIcleNativeEmitGen") or 0) == v40;
            end;

            if v41 then
                if not (u34 or u36 and u33 > 0) then
                    if u31 > 0 then
                        if u36 then
                            RollLock.emit(u29, u31);
                        else
                            u29:Emit(u31);
                        end;
                    end;

                    if u33 > 0 then
                        u1.SetEnabledForDuration(u29, u33);
                    end;

                    return;
                end;

                local v42 = u29;
                local u43 = (v42:GetAttribute("_PartIcleNativeDurationGen") or 0) + 1;
                EngineAttr.write(v42, "_PartIcleNativeDurationGen", u43);

                if u29.Enabled then
                    EngineAttr.writeProp(u29, "Enabled", false);
                end;

                local function stillCurrent() -- Line: 105
                    -- upvalues: u30 (ref), u29 (ref), u43 (copy)
                    local v44 = u30;
                    local v45 = not v44 or v44();

                    if v45 then
                        local v46 = u29;
                        local v47 = u43;

                        if v46.Parent == nil then
                            v45 = false;
                        else
                            v45 = (v46:GetAttribute("_PartIcleNativeDurationGen") or 0) == v47;
                        end;
                    end;

                    return v45;
                end;

                if u34 then
                    EmitterBursts.start(u29, u31, u33, stillCurrent, u37);

                    return;
                end;

                if u31 > 0 then
                    RollLock.emit(u29, u31);
                end;

                EmitterBursts.start(u29, 1, u33, stillCurrent, u37, true);
            end;
        end;
    end;

    if v32 > 0 then
        task.delay(v32, start);

        return;
    end;

    start();
end;

function u1.EnableEmit(p48, u49) -- Line: 124
    -- upvalues: _hasTransformedAncestor (copy), u1 (copy), parseDuration (copy), EngineAttr (copy)
    for _, descendant in p48:GetDescendants() do
        if not _hasTransformedAncestor(descendant, p48) then
            if descendant:IsA("ParticleEmitter") then
                u1.fireEmitter(descendant, u49);
            end;

            if descendant:IsA("Trail") and not descendant:GetAttribute("Transformed") then
                local u50 = parseDuration(descendant:GetAttribute("EmitDuration"));

                if u50 and u50 > 0 then
                    local u51 = descendant:GetAttribute("_PartIcleNativeEmitGen") or 0;
                    task.delay(tonumber(descendant:GetAttribute("EmitDelay")) or 0.001, function() -- Line: 134
                        -- upvalues: u49 (copy), descendant (copy), u51 (copy), EngineAttr (ref), u50 (copy)
                        local v52 = u49;

                        if not v52 or v52() then
                            local v53 = descendant;
                            local v54 = u51;
                            local v55;

                            if v53.Parent == nil then
                                v55 = false;
                            else
                                v55 = (v53:GetAttribute("_PartIcleNativeEmitGen") or 0) == v54;
                            end;

                            if v55 then
                                local v56 = descendant;
                                local u57 = (v56:GetAttribute("_PartIcleNativeDurationGen") or 0) + 1;
                                EngineAttr.write(v56, "_PartIcleNativeDurationGen", u57);
                                EngineAttr.writeProp(descendant, "Enabled", true);
                                task.delay(u50, function() -- Line: 138
                                    -- upvalues: descendant (ref), u57 (copy), EngineAttr (ref)
                                    local v58 = descendant;
                                    local v59 = u57;
                                    local v60;

                                    if v58.Parent == nil then
                                        v60 = false;
                                    else
                                        v60 = (v58:GetAttribute("_PartIcleNativeDurationGen") or 0) == v59;
                                    end;

                                    if v60 then
                                        EngineAttr.writeProp(descendant, "Enabled", false);
                                    end;
                                end);
                            end;
                        end;
                    end);
                end;
            end;

            if descendant:IsA("Beam") and not descendant:GetAttribute("Transformed") then
                local u61 = tonumber(descendant:GetAttribute("EmitDuration")) or 0;
                local v62 = tonumber(descendant:GetAttribute("EmitDelay")) or 0;

                if u61 > 0 then
                    local u63 = descendant:GetAttribute("_PartIcleNativeEmitGen") or 0;

                    local function doEmit() -- Line: 149
                        -- upvalues: u49 (copy), descendant (copy), u63 (copy), EngineAttr (ref), u61 (copy)
                        local v64 = u49;

                        if not v64 or v64() then
                            local v65 = descendant;
                            local v66 = u63;
                            local v67;

                            if v65.Parent == nil then
                                v67 = false;
                            else
                                v67 = (v65:GetAttribute("_PartIcleNativeEmitGen") or 0) == v66;
                            end;

                            if v67 then
                                local v68 = descendant;
                                local u69 = (v68:GetAttribute("_PartIcleNativeDurationGen") or 0) + 1;
                                EngineAttr.write(v68, "_PartIcleNativeDurationGen", u69);
                                EngineAttr.writeProp(descendant, "Enabled", true);
                                task.delay(u61, function() -- Line: 153
                                    -- upvalues: descendant (ref), u69 (copy), EngineAttr (ref)
                                    local v70 = descendant;
                                    local v71 = u69;
                                    local v72;

                                    if v70.Parent == nil then
                                        v72 = false;
                                    else
                                        v72 = (v70:GetAttribute("_PartIcleNativeDurationGen") or 0) == v71;
                                    end;

                                    if v72 then
                                        EngineAttr.writeProp(descendant, "Enabled", false);
                                    end;
                                end);
                            end;
                        end;
                    end;

                    if v62 > 0 then
                        task.delay(v62, doEmit);
                    else
                        doEmit();
                    end;
                end;
            end;
        end;
    end;
end;

function u1.EnableEmitSingle(u73: userdata, u74: any) -- Line: 163
    -- upvalues: parseDuration (copy), EngineAttr (copy), u1 (copy)
    if u73:GetAttribute("Transformed") then
        return;
    end;

    if u73:IsA("Trail") then
        local u75 = parseDuration(u73:GetAttribute("EmitDuration"));

        if u75 and u75 > 0 then
            local u76 = u73:GetAttribute("_PartIcleNativeEmitGen") or 0;
            local v77 = tonumber(u73:GetAttribute("EmitDelay")) or 0;

            local function doEnable() -- Line: 170
                -- upvalues: u74 (copy), u73 (copy), u76 (copy), EngineAttr (ref), u75 (copy)
                local v78 = u74;

                if not v78 or v78() then
                    local v79 = u73;
                    local v80 = u76;
                    local v81;

                    if v79.Parent == nil then
                        v81 = false;
                    else
                        v81 = (v79:GetAttribute("_PartIcleNativeEmitGen") or 0) == v80;
                    end;

                    if v81 then
                        local v82 = u73;
                        local u83 = (v82:GetAttribute("_PartIcleNativeDurationGen") or 0) + 1;
                        EngineAttr.write(v82, "_PartIcleNativeDurationGen", u83);
                        EngineAttr.writeProp(u73, "Enabled", true);
                        task.delay(u75, function() -- Line: 174
                            -- upvalues: u73 (ref), u83 (copy), EngineAttr (ref)
                            local v84 = u73;
                            local v85 = u83;
                            local v86;

                            if v84.Parent == nil then
                                v86 = false;
                            else
                                v86 = (v84:GetAttribute("_PartIcleNativeDurationGen") or 0) == v85;
                            end;

                            if v86 then
                                EngineAttr.writeProp(u73, "Enabled", false);
                            end;
                        end);
                    end;
                end;
            end;

            if v77 > 0 then
                task.delay(v77, doEnable);
            else
                doEnable();
            end;
        end;
    end;

    if u73:IsA("ParticleEmitter") then
        u1.fireEmitter(u73, u74);
    end;
end;

function u1.EnableEmitChildrenAndRepeatForAttachments(p87, p88) -- Line: 186
    -- upvalues: u1 (copy)
    for _, child in p87:GetChildren() do
        u1.EnableEmitSingle(child, p88);

        if child:IsA("Attachment") and not child:GetAttribute("Transformed") then
            u1.EnableEmitChildrenAndRepeatForAttachments(child, p88);
        end;
    end;
end;

return u1;