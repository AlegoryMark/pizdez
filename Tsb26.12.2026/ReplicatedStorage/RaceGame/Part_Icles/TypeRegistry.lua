-- ModuleScript: TypeRegistry
-- Path: ReplicatedStorage/RaceGame/Part_Icles/TypeRegistry

-- Decompiled with Potassium's decompiler.

local u1 = {
    CONFIG_NAME = "PartIcleProperties",
    Types = require(script.TypeData).Types
};

function u1.getTypeFor(p2) -- Line: 32
    -- upvalues: u1 (copy)
    for i, v in pairs(u1.Types) do
        if v.classCheck(p2) then
            return v, i;
        end;
    end;

    return nil, nil;
end;

function u1.getTypeName(p3) -- Line: 41
    -- upvalues: u1 (copy)
    local _, v4 = u1.getTypeFor(p3);

    return v4;
end;

function u1.getConfig(p5) -- Line: 46
    -- upvalues: u1 (copy)
    return p5:FindFirstChild(u1.CONFIG_NAME);
end;

function u1.getAttrName(p6, p7) -- Line: 50
    local v8 = p6.properties[p7];

    if v8 and v8.attrName then
        return v8.attrName;
    end;

    return p7;
end;

local function promoteScalar(p9, p10) -- Line: 58
    if type(p10) ~= "number" then
        return p10;
    end;

    if p9.type == "NumberSequence" then
        return NumberSequence.new(p10);
    end;

    if p9.type == "NumberRange" then
        return NumberRange.new(p10);
    end;

    return p10;
end;

function u1.read(u11, u12) -- Line: 65
    -- upvalues: u1 (copy)
    local TypeFor = u1.getTypeFor(u11);

    if not TypeFor then
        return nil;
    end;

    local u13 = TypeFor.properties[u12];

    if not u13 then
        return nil;
    end;

    if TypeFor.directAccess then
        if u13.attribute then
            local Attribute = u11:GetAttribute(u13.attrName or u12);

            if Attribute == nil then
                return u13.default;
            end;

            return Attribute;
        end;

        local success, result = pcall(function() -- Line: 78
            -- upvalues: u11 (copy), u12 (copy)
            return u11[u12];
        end);

        if success and result ~= nil then
            return result;
        end;

        return u13.default;
    end;

    local Config = u1.getConfig(u11);

    if not Config then
        return nil;
    end;

    local Attribute = Config:GetAttribute((u1.getAttrName(TypeFor, u12)));

    if Attribute == nil then
        return u13.default;
    end;

    local v14 = Attribute;

    if type(v14) == "number" then
        if u13.type == "NumberSequence" then
            v14 = NumberSequence.new(v14);
        elseif u13.type == "NumberRange" then
            v14 = NumberRange.new(v14);
        end;
    end;

    local u15 = v14;

    if u13.type ~= "enum" or type(u15) ~= "string" then
        return u15;
    end;

    local success, result = pcall(function() -- Line: 93
        -- upvalues: u13 (copy), u15 (ref)
        return Enum[u13.enumType][u15];
    end);

    return success and result and result or u13.default;
end;

local function _bumpPoolGen(p16) -- Line: 101
    local RenderTemplate = p16:FindFirstChild("RenderTemplate");

    if not RenderTemplate then
        return;
    end;

    local u17 = RenderTemplate:GetAttribute("_PoolGen") or 0;
    pcall(function() -- Line: 105
        -- upvalues: RenderTemplate (copy), u17 (copy)
        RenderTemplate:SetAttribute("_PoolGen", u17 + 1);
    end);
end;

function u1.bumpPoolGen(p18) -- Line: 108
    if not p18 then
        return;
    end;

    local RenderTemplate = p18:FindFirstChild("RenderTemplate");

    if not RenderTemplate then
        return;
    end;

    local u19 = RenderTemplate:GetAttribute("_PoolGen") or 0;
    pcall(function() -- Line: 105
        -- upvalues: RenderTemplate (copy), u19 (copy)
        RenderTemplate:SetAttribute("_PoolGen", u19 + 1);
    end);
end;

local function _clampNonNegativeSeq(p20) -- Line: 113
    if typeof(p20) ~= "NumberSequence" then
        return p20;
    end;

    local Keypoints = p20.Keypoints;
    local v21 = false;

    for _, v in ipairs(Keypoints) do
        if v.Value < 0 or v.Envelope > v.Value then
            v21 = true;
            break;
        end;
    end;

    if not v21 then
        return p20;
    end;

    local v22 = {};

    for _, v in ipairs(Keypoints) do
        local math_max_ret = math.max(0, v.Value);
        local math_min_ret = math.min(v.Envelope, math_max_ret);
        local math_max_ret2 = math.max(0, math_min_ret);
        table.insert(v22, NumberSequenceKeypoint.new(v.Time, math_max_ret, math_max_ret2));
    end;

    return NumberSequence.new(v22);
end;

local function _isInvalidNumber(p23) -- Line: 130
    local v24;

    if type(p23) == "number" then
        v24 = (p23 ~= p23 or p23 == (1 / 0)) and true or p23 == (-1 / 0);
    else
        v24 = false;
    end;

    return v24;
end;

local function _isInvalidValue(p25) -- Line: 133
    if type(p25) == "number" then
        local v26;

        if type(p25) == "number" then
            v26 = (p25 ~= p25 or p25 == (1 / 0)) and true or p25 == (-1 / 0);
        else
            v26 = false;
        end;

        return v26;
    end;

    if typeof(p25) == "NumberRange" then
        local Min = p25.Min;
        local v27;

        if type(Min) == "number" then
            v27 = (Min ~= Min or Min == (1 / 0)) and true or Min == (-1 / 0);
        else
            v27 = false;
        end;

        if not v27 then
            local Max = p25.Max;

            if type(Max) == "number" then
                v27 = (Max ~= Max or Max == (1 / 0)) and true or Max == (-1 / 0);
            else
                v27 = false;
            end;
        end;

        return v27;
    end;

    if typeof(p25) ~= "NumberSequence" then
        return false;
    end;

    for _, v in ipairs(p25.Keypoints) do
        local Time = v.Time;
        local v28;

        if type(Time) == "number" then
            v28 = (Time ~= Time or Time == (1 / 0)) and true or Time == (-1 / 0);
        else
            v28 = false;
        end;

        if v28 then
            return true;
        end;

        local Value = v.Value;
        local v29;

        if type(Value) == "number" then
            v29 = (Value ~= Value or Value == (1 / 0)) and true or Value == (-1 / 0);
        else
            v29 = false;
        end;

        if v29 then
            return true;
        end;

        local Envelope = v.Envelope;
        local v30;

        if type(Envelope) == "number" then
            v30 = (Envelope ~= Envelope or Envelope == (1 / 0)) and true or Envelope == (-1 / 0);
        else
            v30 = false;
        end;

        if v30 then
            return true;
        end;

        if v.Time < 0 or v.Time > 1 then
            return true;
        end;
    end;

    return false;
end;

function u1.write(u31, u32, u33) -- Line: 147
    -- upvalues: _isInvalidValue (copy), u1 (copy), _clampNonNegativeSeq (copy)
    if _isInvalidValue(u33) then
        warn("[Part-Icles] TypeRegistry.write rejected invalid value for " .. tostring(u32));

        return;
    end;

    local TypeFor = u1.getTypeFor(u31);

    if not TypeFor then
        return;
    end;

    local v34 = TypeFor.properties[u32];

    if not v34 then
        return;
    end;

    if TypeFor.directAccess then
        if v34.nonNegative then
            u33 = _clampNonNegativeSeq(u33);
        end;

        if v34.attribute then
            u31:SetAttribute(v34.attrName or u32, u33);
        else
            pcall(function() -- Line: 165
                -- upvalues: u31 (copy), u32 (copy), u33 (ref)
                u31[u32] = u33;
            end);
        end;

        local RenderTemplate = u31:FindFirstChild("RenderTemplate");

        if RenderTemplate then
            local u35 = RenderTemplate:GetAttribute("_PoolGen") or 0;
            pcall(function() -- Line: 105
                -- upvalues: RenderTemplate (copy), u35 (copy)
                RenderTemplate:SetAttribute("_PoolGen", u35 + 1);
            end);
        end;

        return;
    end;

    local Config = u1.getConfig(u31);

    if not Config then
        return;
    end;

    local AttrName = u1.getAttrName(TypeFor, u32);

    if v34.type == "enum" then
        if typeof(u33) == "EnumItem" then
            Config:SetAttribute(AttrName, u33.Name);
        else
            Config:SetAttribute(AttrName, (tostring(u33)));
        end;
    else
        if v34.nonNegative and typeof(u33) == "NumberSequence" then
            local Keypoints = u33.Keypoints;
            local v36 = false;

            for _, v in ipairs(Keypoints) do
                if v.Value < 0 or v.Envelope > v.Value then
                    v36 = true;
                    break;
                end;
            end;

            if v36 then
                local v37 = {};

                for _, v in ipairs(Keypoints) do
                    local math_max_ret = math.max(0, v.Value);
                    local math_min_ret = math.min(v.Envelope, math_max_ret);
                    local math_max_ret2 = math.max(0, math_min_ret);
                    table.insert(v37, NumberSequenceKeypoint.new(v.Time, math_max_ret, math_max_ret2));
                end;

                u33 = NumberSequence.new(v37);
            end;
        end;

        Config:SetAttribute(AttrName, u33);
    end;

    local RenderTemplate = u31:FindFirstChild("RenderTemplate");

    if RenderTemplate then
        local u38 = RenderTemplate:GetAttribute("_PoolGen") or 0;
        pcall(function() -- Line: 105
            -- upvalues: RenderTemplate (copy), u38 (copy)
            RenderTemplate:SetAttribute("_PoolGen", u38 + 1);
        end);
    end;
end;

function u1.readAll(p39) -- Line: 204
    -- upvalues: u1 (copy)
    local TypeFor = u1.getTypeFor(p39);

    if not TypeFor then
        return nil;
    end;

    local Config = u1.getConfig(p39);

    if not Config then
        return nil;
    end;

    local v40 = {};

    for i, v in pairs(TypeFor.properties) do
        local Attribute = Config:GetAttribute((u1.getAttrName(TypeFor, i)));

        if Attribute == nil then
            v40[i] = v.default;
        elseif v.type == "enum" and type(Attribute) == "string" then
            v40[i] = Enum[v.enumType][Attribute];
        else
            if type(Attribute) == "number" then
                if v.type == "NumberSequence" then
                    Attribute = NumberSequence.new(Attribute);
                elseif v.type == "NumberRange" then
                    Attribute = NumberRange.new(Attribute);
                end;
            end;

            v40[i] = Attribute;
        end;
    end;

    return v40;
end;

function u1.writeDefaults(p41, p42) -- Line: 225
    for i, v in pairs(p42.properties) do
        if not v.optional then
            local v43 = v.attrName or i;
            local default = v.default;

            if v.type == "enum" then
                p41:SetAttribute(v43, default.Name);
            else
                p41:SetAttribute(v43, default);
            end;
        end;
    end;
end;

function u1.createConfig(p44, p45) -- Line: 240
    -- upvalues: u1 (copy)
    local Configuration = Instance.new("Configuration");
    Configuration.Name = u1.CONFIG_NAME;
    u1.writeDefaults(Configuration, p45);
    Configuration.Parent = p44;

    return Configuration;
end;

function u1.isGraph(p46) -- Line: 248
    return p46.type == "NumberSequence" and true or p46.type == "ColorSequence";
end;

function u1.isNonNegative(p47) -- Line: 252
    return p47.nonNegative == true;
end;

function u1.getPropDef(p48, p49) -- Line: 256
    -- upvalues: u1 (copy)
    local v50 = u1.Types[p48];

    if v50 then
        return v50.properties[p49];
    end;

    return nil;
end;

function u1.getDefault(p51, p52) -- Line: 262
    -- upvalues: u1 (copy)
    local v53 = u1.Types[p51];

    if not v53 then
        return nil;
    end;

    local v54 = v53.properties[p52];

    if v54 then
        return v54.default;
    end;

    return nil;
end;

function u1.isInsideRenderTemplate(p55, p56) -- Line: 270
    local Parent = p55.Parent;

    while Parent and Parent ~= p56 do
        if Parent.Name == "RenderTemplate" then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

return u1;