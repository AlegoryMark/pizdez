-- ModuleScript: Settings
-- Path: ReplicatedStorage/Resources/LegacyReplication/WindShake/Settings

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local u2 = {
    WindPower = "number",
    WindSpeed = "number",
    WindDirection = "Vector3",
    PivotOffset = "CFrame"
};

local function setField(p3: any, p4: string, p5: any) -- Line: 38
    if p5 ~= nil or p3[p4] ~= nil then
        p3[p4] = p5;
    end;
end;

local function readNumber(p6: userdata, p7: string) -- Line: 44
    -- upvalues: u2 (copy)
    local Attribute = p6:GetAttribute(p7);

    if typeof(Attribute) == u2[p7] then
        return Attribute;
    end;

    return nil;
end;

local function readDirection(p8: userdata) -- Line: 49
    local Attribute = p8:GetAttribute("WindDirection");

    if typeof(Attribute) == "Vector3" then
        return Attribute.Magnitude <= 0 and Vector3.new(0, 0, 0) or Attribute.Unit;
    end;

    return nil;
end;

local function isIdentity(p9) -- Line: 58
    local Components, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20 = p9:GetComponents();
    local v21;

    if Components == 0 and (v10 == 0 and (v11 == 0 and (v12 == 1 and (v13 == 0 and (v14 == 0 and (v15 == 0 and (v16 == 1 and (v17 == 0 and (v18 == 0 and v19 == 0))))))))) then
        v21 = v20 == 1;
    else
        v21 = false;
    end;

    return v21;
end;

local function applyPivot(p22: any, p23: userdata) -- Line: 66
    local PivotOffset = p23.PivotOffset;
    local Components, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34 = PivotOffset:GetComponents();
    local v35;

    if Components == 0 and (v24 == 0 and (v25 == 0 and (v26 == 1 and (v27 == 0 and (v28 == 0 and (v29 == 0 and (v30 == 1 and (v31 == 0 and (v32 == 0 and v33 == 0))))))))) then
        v35 = v34 == 1;
    else
        v35 = false;
    end;

    if v35 then
        if p22.PivotOffset ~= nil then
            p22.PivotOffset = nil;
        end;

        if p22.PivotOffsetInverse ~= nil then
            p22.PivotOffsetInverse = nil;
        end;
    else
        p22.PivotOffset = PivotOffset;
        p22.PivotOffsetInverse = PivotOffset:Inverse();
    end;
end;

local function applySetting(p36: any, p37: userdata, p38: string?) -- Line: 78
    -- upvalues: u2 (copy)
    if p38 == "WindPower" then
        local Attribute = p37:GetAttribute("WindPower");

        if typeof(Attribute) ~= u2.WindPower then
            Attribute = nil;
        end;

        if Attribute ~= nil or p36.WindPower ~= nil then
            p36.WindPower = Attribute;
        end;
    elseif p38 == "WindSpeed" then
        local Attribute = p37:GetAttribute("WindSpeed");

        if typeof(Attribute) ~= u2.WindSpeed then
            Attribute = nil;
        end;

        if Attribute ~= nil or p36.WindSpeed ~= nil then
            p36.WindSpeed = Attribute;
        end;
    elseif p38 == "WindDirection" then
        local Attribute = p37:GetAttribute("WindDirection");
        local v39;

        if typeof(Attribute) == u2.WindDirection then
            v39 = Attribute.Magnitude <= 0 and Vector3.new(0, 0, 0) or Attribute.Unit;
        else
            v39 = nil;
        end;

        if v39 ~= nil or p36.WindDirection ~= nil then
            p36.WindDirection = v39;
        end;
    elseif p38 == nil then
        local PivotOffset = p37.PivotOffset;
        local Components, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50 = PivotOffset:GetComponents();
        local v51;

        if Components == 0 and (v40 == 0 and (v41 == 0 and (v42 == 1 and (v43 == 0 and (v44 == 0 and (v45 == 0 and (v46 == 1 and (v47 == 0 and (v48 == 0 and v49 == 0))))))))) then
            v51 = v50 == 1;
        else
            v51 = false;
        end;

        if v51 then
            if p36.PivotOffset ~= nil then
                p36.PivotOffset = nil;
            end;

            if p36.PivotOffsetInverse ~= nil then
                p36.PivotOffsetInverse = nil;
            end;
        else
            p36.PivotOffset = PivotOffset;
            p36.PivotOffsetInverse = PivotOffset:Inverse();
        end;
    end;
end;

function u1.refresh(p52: any, p53: userdata) -- Line: 92
    -- upvalues: u2 (copy)
    local Attribute = p53:GetAttribute("WindPower");

    if typeof(Attribute) ~= u2.WindPower then
        Attribute = nil;
    end;

    if Attribute ~= nil or p52.WindPower ~= nil then
        p52.WindPower = Attribute;
    end;

    local Attribute2 = p53:GetAttribute("WindSpeed");

    if typeof(Attribute2) ~= u2.WindSpeed then
        Attribute2 = nil;
    end;

    if Attribute2 ~= nil or p52.WindSpeed ~= nil then
        p52.WindSpeed = Attribute2;
    end;

    local Attribute3 = p53:GetAttribute("WindDirection");
    local v54;

    if typeof(Attribute3) == u2.WindDirection then
        v54 = Attribute3.Magnitude <= 0 and Vector3.new(0, 0, 0) or Attribute3.Unit;
    else
        v54 = nil;
    end;

    if v54 ~= nil or p52.WindDirection ~= nil then
        p52.WindDirection = v54;
    end;
end;

function u1.bind(u55: any, u56: userdata, p57: boolean?) -- Line: 98
    -- upvalues: u1 (copy), applySetting (copy)
    u1.refresh(u55, u56);

    if u56:IsA("BasePart") then
        local PivotOffset = u56.PivotOffset;
        local Components, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68 = PivotOffset:GetComponents();
        local v69;

        if Components == 0 and (v58 == 0 and (v59 == 0 and (v60 == 1 and (v61 == 0 and (v62 == 0 and (v63 == 0 and (v64 == 1 and (v65 == 0 and (v66 == 0 and v67 == 0))))))))) then
            v69 = v68 == 1;
        else
            v69 = false;
        end;

        if v69 then
            if u55.PivotOffset ~= nil then
                u55.PivotOffset = nil;
            end;

            if u55.PivotOffsetInverse ~= nil then
                u55.PivotOffsetInverse = nil;
            end;
        else
            u55.PivotOffset = PivotOffset;
            u55.PivotOffsetInverse = PivotOffset:Inverse();
        end;
    end;

    if not (p57 or (u55.WindPower ~= nil or (u55.WindSpeed ~= nil or u55.WindDirection ~= nil))) then
        return u55;
    end;

    u55._attributeConnection = u56.AttributeChanged:Connect(function(p70: string?) -- Line: 113, Name: onChanged
        -- upvalues: applySetting (ref), u55 (copy), u56 (copy)
        applySetting(u55, u56, p70);
    end);

    return u55;
end;

function u1.unbind(p71) -- Line: 125
    local _attributeConnection = p71._attributeConnection;

    if _attributeConnection then
        _attributeConnection:Disconnect();
        p71._attributeConnection = false;
    end;

    local _pivotConnection = p71._pivotConnection;

    if _pivotConnection then
        _pivotConnection:Disconnect();
        p71._pivotConnection = false;
    end;
end;

function u1.new(p72: userdata) -- Line: 139
    -- upvalues: u1 (copy)
    return u1.bind(setmetatable({}, u1), p72, true);
end;

function u1.Destroy(p73) -- Line: 144
    -- upvalues: u1 (copy)
    u1.unbind(p73);
    table.clear(p73);
end;

return u1;