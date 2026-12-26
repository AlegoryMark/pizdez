-- ModuleScript: Themes
-- Path: ReplicatedStorage/Icon/Features/Themes

-- Decompiled with Potassium's decompiler.

local u1 = {};
local Utility = require(script.Parent.Parent.Utility);
local script_Default = require(script.Default);
local u2 = {};

local function readProperty(p3, p4) -- Line: 16
    return p3[p4];
end;

local function writeProperty(p5, p6, p7) -- Line: 19
    p5[p6] = p7;
end;

function u1.getThemeValue(p8, p9, p10, p11) -- Line: 26
    if p8 then
        for _, v in pairs(p8) do
            local v12, v13, v14 = unpack(v);

            if p9 == v12 and p10 == v13 then
                return v14;
            end;
        end;
    end;

    return nil;
end;

function u1.getInstanceValue(p15, p16) -- Line: 38
    -- upvalues: u2 (copy), readProperty (copy)
    local v17 = p15.ClassName .. "-" .. p16;

    if u2[v17] then
        return p15:GetAttribute(p16);
    end;

    local success, result = pcall(readProperty, p15, p16);

    if not success then
        if type(result) == "string" and string.find(result, "is not a valid member", 1, true) then
            u2[v17] = true;
        end;

        result = p15:GetAttribute(p16);
    end;

    return result;
end;

function u1.getRealInstance(p18) -- Line: 53
    if not p18:GetAttribute("IsAClippedClone") then
        return;
    end;

    local OriginalInstance = p18:FindFirstChild("OriginalInstance");

    if OriginalInstance then
        return OriginalInstance.Value;
    end;
end;

function u1.getClippedClone(p19) -- Line: 64
    if not p19:GetAttribute("HasAClippedClone") then
        return;
    end;

    local ClippedClone = p19:FindFirstChild("ClippedClone");

    if ClippedClone then
        return ClippedClone.Value;
    end;
end;

function u1.refresh(p20, p21, p22) -- Line: 75
    -- upvalues: u1 (copy)
    if p22 then
        local StateGroup = p20:getStateGroup();
        local v23 = u1.getThemeValue(StateGroup, p21.Name, p22) or u1.getInstanceValue(p21, p22);
        u1.apply(p20, p21, p22, v23, true);

        return;
    end;

    local StateGroup = p20:getStateGroup();

    if not StateGroup then
        return;
    end;

    local v24 = {
        [p21.Name] = p21
    };

    for _, descendant in pairs(p21:GetDescendants()) do
        local Attribute = descendant:GetAttribute("Collective");

        if Attribute then
            v24[Attribute] = descendant;
        end;

        v24[descendant.Name] = descendant;
    end;

    for _, v in pairs(StateGroup) do
        local v25, v26, v27 = unpack(v);
        local v28 = v24[v25];

        if v28 then
            u1.apply(p20, v28.Name, v26, v27, true);
        end;
    end;
end;

function u1.apply(p29, p30, p31, p32, p33) -- Line: 108
    -- upvalues: u1 (copy), u2 (copy), writeProperty (copy)
    if p29.isDestroyed then
        return;
    end;

    local v34;

    if typeof(p30) == "Instance" then
        p30 = p30.Name;
        v34 = { p30 };
    else
        v34 = p29:getInstanceOrCollective(p30);
    end;

    local v35 = p29.customBehaviours[p30 .. "-" .. p31];

    for _, v in pairs(v34) do
        local ClippedClone = u1.getClippedClone(v);

        if ClippedClone then
            table.insert(v34, ClippedClone);
        end;
    end;

    for _, v in pairs(v34) do
        if p31 ~= "Position" or not u1.getClippedClone(v) then
            if (p31 ~= "Size" or not u1.getRealInstance(v)) and (p33 or p32 ~= u1.getInstanceValue(v, p31)) then
                local v36;

                if v35 then
                    v36 = v35(p32, v, p31);

                    if v36 == nil then
                        v36 = p32;
                    end;
                else
                    v36 = p32;
                end;

                local v37 = v.ClassName .. "-" .. p31;

                if u2[v37] then
                    v:SetAttribute(p31, v36);
                    p32 = v36;
                else
                    local success, result = pcall(writeProperty, v, p31, v36);

                    if success then
                        p32 = v36;
                    else
                        if type(result) == "string" and string.find(result, "is not a valid member", 1, true) then
                            u2[v37] = true;
                        end;

                        v:SetAttribute(p31, v36);
                        p32 = v36;
                    end;
                end;
            end;
        end;
    end;
end;

function u1.getModifications(p38) -- Line: 174
    return typeof(p38[1]) ~= "table" and { p38 } or p38;
end;

function u1.merge(p39, p40, p41) -- Line: 183
    -- upvalues: u1 (copy)
    local table_unpack_ret, v42, v43, v44 = table.unpack(p40);
    local table_unpack_ret2, v45, _, v46 = table.unpack(p39);

    if table_unpack_ret ~= table_unpack_ret2 or (v42 ~= v45 or not u1.statesMatch(v44, v46)) then
        return false;
    end;

    p39[3] = v43;

    if p41 then
        p41(p39);
    end;

    return true;
end;

function u1.modify(u47, p48, p49) -- Line: 196
    -- upvalues: Utility (copy), u1 (copy)
    local u50 = p49 or Utility.generateUID();
    local Modifications = u1.getModifications(p48);
    local success, result = pcall(function() -- Line: 208
        -- upvalues: Modifications (ref), u1 (ref), u47 (copy), u50 (ref), Utility (ref)
        for _, v in pairs(Modifications) do
            local table_unpack_ret, u51, u52, v53 = table.unpack(v);

            if v53 == nil then
                u1.modify(u47, {
                    table_unpack_ret,
                    u51,
                    u52,
                    "Selected"
                }, u50);
                u1.modify(u47, {
                    table_unpack_ret,
                    u51,
                    u52,
                    "Viewing"
                }, u50);
            end;

            local u54 = Utility.formatStateName(v53 or "Deselected");
            local StateGroup = u47:getStateGroup(u54);

            local function nowSetIt() -- Line: 218
                -- upvalues: u54 (copy), u47 (ref), u1 (ref), table_unpack_ret (copy), u51 (copy), u52 (copy)
                if u54 == u47.activeState then
                    u1.apply(u47, table_unpack_ret, u51, u52);
                end;
            end;

            local function onMerged(p55) -- Line: 223
                -- upvalues: u50 (ref), u54 (copy), u47 (ref), u1 (ref), table_unpack_ret (copy), u51 (copy), u52 (copy)
                p55[5] = u50;

                if u54 == u47.activeState then
                    u1.apply(u47, table_unpack_ret, u51, u52);
                end;
            end;

            (function() -- Line: 227, Name: updateRecord
                -- upvalues: StateGroup (copy), u1 (ref), v (copy), onMerged (copy), table_unpack_ret (copy), u51 (copy), u52 (copy), u54 (copy), u50 (ref), u47 (ref)
                for _, v2 in pairs(StateGroup) do
                    if u1.merge(v2, v, onMerged) then
                        return;
                    end;
                end;

                table.insert(StateGroup, {
                    table_unpack_ret,
                    u51,
                    u52,
                    u54,
                    u50
                });

                if u54 == u47.activeState then
                    u1.apply(u47, table_unpack_ret, u51, u52);
                end;
            end)();
        end;
    end);

    if not success then
        warn("TopbarPlus modifyTheme error: " .. tostring(result));
    end;

    return u50;
end;

function u1.remove(p56, p57) -- Line: 247
    -- upvalues: u1 (copy)
    for _, v in pairs(p56.appearance) do
        local v58 = v;

        for i = #v, 1, -1 do
            local v59;

            if v58[i][5] == p57 then
                table.remove(v58, i);
                v59 = i;
            else
                v59 = i;
            end;
        end;
    end;

    u1.rebuild(p56);
end;

function u1.removeWith(p60, p61, p62, p63) -- Line: 260
    -- upvalues: u1 (copy)
    for i, v in pairs(p60.appearance) do
        if p63 == i or not p63 then
            local v64 = v;

            for i2 = #v, 1, -1 do
                local v65 = v64[i2];
                local v66;

                if v65[1] == p61 and v65[2] == p62 then
                    table.remove(v64, i2);
                    v66 = i2;
                else
                    v66 = i2;
                end;
            end;
        end;
    end;

    u1.rebuild(p60);
end;

function u1.change(p67) -- Line: 276
    -- upvalues: u1 (copy)
    local StateGroup = p67:getStateGroup();

    for _, v in pairs(StateGroup) do
        local v68, v69, v70 = unpack(v);
        u1.apply(p67, v68, v69, v70);
    end;
end;

function u1.set(u71, p72) -- Line: 286
    -- upvalues: u1 (copy)
    local themesJanitor = u71.themesJanitor;
    themesJanitor:clean();
    themesJanitor:add(u71.stateChanged:Connect(function() -- Line: 292
        -- upvalues: u1 (ref), u71 (copy)
        u1.change(u71);
    end));

    if typeof(p72) == "Instance" and p72:IsA("ModuleScript") then
        p72 = require(p72);
    end;

    u71.appliedTheme = p72;
    u1.rebuild(u71);
end;

function u1.statesMatch(p73, p74) -- Line: 302
    local v75;

    if p73 then
        v75 = string.lower(p73);
    else
        v75 = p73;
    end;

    local v76;

    if p74 then
        v76 = string.lower(p74);
    else
        v76 = p74;
    end;

    return v75 == v76 and true or not (p73 and p74);
end;

function u1.rebuild(u77) -- Line: 309
    -- upvalues: u1 (copy), Utility (copy), script_Default (copy)
    local appliedTheme = u77.appliedTheme;
    local u78 = { "Deselected", "Selected", "Viewing" };
    (function() -- Line: 316, Name: generateTheme
        -- upvalues: u78 (copy), u1 (ref), Utility (ref), script_Default (ref), appliedTheme (copy), u77 (copy)
        for _, v in pairs(u78) do
            local u79 = {};

            local function updateDetails(p80, p81) -- Line: 322
                -- upvalues: u1 (ref), Utility (ref), u79 (copy)
                if not p80 then
                    return;
                end;

                for _, v2 in pairs(p80) do
                    local v82 = v2[5];

                    if u1.statesMatch(p81, v2[4]) then
                        local v83 = v2[1] .. "-" .. v2[2];
                        local v84 = Utility.copyTable(v2);
                        v84[5] = v82;
                        u79[v83] = v84;
                    end;
                end;
            end;

            if v == "Selected" then
                updateDetails(script_Default, "Deselected");
            end;

            updateDetails(script_Default, "Empty");
            updateDetails(script_Default, v);

            if appliedTheme ~= script_Default then
                if v == "Selected" then
                    updateDetails(appliedTheme, "Deselected");
                end;

                updateDetails(script_Default, "Empty");
                updateDetails(appliedTheme, v);
            end;

            local v85 = {};
            local v86 = u77.appearance[v];
            local v87;

            if v86 then
                v87 = v;

                for _, v2 in pairs(v86) do
                    local v88 = v2[5];

                    if v88 ~= nil then
                        table.insert(v85, {
                            v2[1],
                            v2[2],
                            v2[3],
                            v87,
                            v88
                        });
                    end;
                end;
            else
                v87 = v;
            end;

            updateDetails(v85, v87);
            local v89 = {};

            for _, v2 in pairs(u79) do
                table.insert(v89, v2);
            end;

            u77.appearance[v87] = v89;
        end;

        u1.change(u77);
    end)();
end;

return u1;