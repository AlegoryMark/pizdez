-- ModuleScript: UtilityOps
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/UtilityOps

-- Decompiled with Potassium's decompiler.

local Schema = require(script.Parent.Runtime.Schema);
local NativeData = require(script.Parent.NativeData);
local LiveSource = require(script.Parent.Runtime.LiveSource);
local u1 = {};
local u2 = {
    ColorOverLife = "Color",
    Scale = "Size",
    Fade = "Transparency"
};

function u1.Fields(p3, p4) -- Line: 9
    -- upvalues: u2 (copy), Schema (copy), NativeData (copy)
    local u5 = {};
    local u6 = {};

    local function add(p7, p8, p9) -- Line: 11
        -- upvalues: u2 (ref), u5 (copy), u6 (copy)
        local v10 = p9 and (u2[p8.Key] or p8.Key) or (p8.Key == "Color3" and "Color" or p8.Key);
        local v11 = v10 .. "/" .. (p8.Container or "");

        if not u5[v11] then
            u5[v11] = {
                Id = v11,
                Key = v10,
                Label = p8.Label or v10,
                Bindings = {}
            };
        end;

        u6[p7] = u6[p7] or {};
        local v12 = p8.Key .. (p8.Particles and "/Particles" or (p8.Property and "/Property" or "/Attribute"));

        if u6[p7][v12] then
            return;
        end;

        u6[p7][v12] = true;
        table.insert(u5[v11].Bindings, {
            Object = p7,
            Field = p8,
            Owned = p9
        });
    end;

    for _, v in p3.Owned do
        local v13 = v;

        for i, v2 in Schema.Defaults do
            add(v13, {
                Key = i,
                Label = u2[i] or i,
                Type = typeof(v2)
            }, true);
        end;
    end;

    for _, v in p4 do
        local v14 = v;

        for _, v2 in NativeData.Groups({ v }, "") do
            for _, v3 in v2.Fields do
                if v3.Flipbooks then
                    local table_clone_ret = table.clone(v3);
                    table_clone_ret.Flipbooks = nil;

                    for _, v4 in NativeData.StartFlipbooks(v14) do
                        add(v4, table_clone_ret, false);
                    end;
                else
                    add(v14, v3, false);
                end;
            end;
        end;
    end;

    for _, v in p3.Native do
        local Descendants = v:GetDescendants();
        table.insert(Descendants, v);

        for _, v2 in Descendants do
            local v15 = v2;

            for _, v3 in v2:IsA("BasePart") and { "Color", "Size", "Transparency" } or (v2:IsA("Decal") and { "Color3", "Transparency" } or {}) do
                if v3 == "Color3" then
                    add(v15, NativeData.DecalColorField("Color"), false);
                else
                    add(v15, {
                        Property = true,
                        Key = v3,
                        Label = v3,
                        Type = typeof(v15[v3])
                    }, false);
                end;
            end;
        end;
    end;

    local v16 = {};

    for _, v in u5 do
        table.insert(v16, v);
    end;

    table.sort(v16, function(p17, p18) -- Line: 51
        return p17.Label < p18.Label;
    end);

    return v16;
end;

local function read(p19) -- Line: 55
    -- upvalues: Schema (copy), NativeData (copy)
    if p19.Owned then
        return Schema.Read(p19.Object)[p19.Field.Key];
    end;

    return NativeData.Read(p19.Object, p19.Field);
end;

local function write(p20, p21) -- Line: 60
    -- upvalues: Schema (copy), NativeData (copy)
    if p20.Owned then
        Schema.Write(p20.Object, p20.Field.Key, p21);

        return;
    end;

    NativeData.Write({ p20.Object }, p20.Field, p21);
end;

local function convert(p22, p23) -- Line: 65
    local v24 = typeof(p22);

    if v24 == p23 then
        return p22;
    end;

    if v24 == "Color3" and p23 == "ColorSequence" then
        return ColorSequence.new(p22);
    end;

    if v24 == "ColorSequence" and p23 == "Color3" then
        return p22.Keypoints[1].Value;
    end;

    if v24 == "number" and p23 == "NumberRange" then
        return NumberRange.new(p22);
    end;

    if v24 == "number" and p23 == "NumberSequence" then
        return NumberSequence.new(p22);
    end;

    if v24 == "NumberRange" and p23 == "number" then
        return p22.Min;
    end;

    if v24 == "NumberSequence" and p23 == "number" then
        return p22.Keypoints[1].Value;
    end;

    return nil;
end;

function u1.Copy(p25, p26) -- Line: 77
    -- upvalues: Schema (copy), NativeData (copy)
    local v27 = {};

    for _, v in p25 do
        if p26[v.Id] then
            local Id = v.Id;
            local v28 = {};
            local v29 = v.Bindings[1];
            local v30;

            if v29.Owned then
                v30 = Schema.Read(v29.Object)[v29.Field.Key];
            else
                v30 = NativeData.Read(v29.Object, v29.Field);
            end;

            v28.Value = v30;
            v27[Id] = v28;
        end;
    end;

    local v31 = next(v27);
    assert(v31, "Choose properties");

    return v27;
end;

local function plan(p32, p33, p34) -- Line: 87
    -- upvalues: Schema (copy), NativeData (copy), LiveSource (copy), write (copy)
    local u35 = {};

    for _, v in p32 do
        if not p33 or p33[v.Id] then
            local v36 = v;

            for _, v2 in v.Bindings do
                local v37;

                if v2.Owned then
                    v37 = Schema.Read(v2.Object)[v2.Field.Key];
                else
                    v37 = NativeData.Read(v2.Object, v2.Field);
                end;

                local v38 = p34(v37, v36, v2);

                if v38 ~= nil and not LiveSource.Equal(v37, v38) then
                    if v2.Owned then
                        Schema.Validate(v2.Field.Key, v38);
                    end;

                    local v39;

                    if v2.Field.ImportedCurve then
                        v39 = v2.Object:GetAttribute(v2.Field.Key);
                    else
                        v39 = v37;
                    end;

                    table.insert(u35, {
                        Binding = v2,
                        Before = v37,
                        Raw = v39,
                        After = v38
                    });
                end;
            end;
        end;
    end;

    return function() -- Line: 103
        -- upvalues: u35 (copy), write (ref)
        local u40 = 0;
        local success, result = pcall(function() -- Line: 105
            -- upvalues: u35 (ref), write (ref), u40 (ref)
            for _, v in u35 do
                write(v.Binding, v.After);
                u40 = u40 + 1;
            end;
        end);

        if not success then
            for i = u40, 1, -1 do
                local u41 = u35[i];
                local v42;

                if u41.Binding.Field.ImportedCurve then
                    pcall(function() -- Line: 110
                        -- upvalues: u41 (copy)
                        u41.Binding.Object:SetAttribute(u41.Binding.Field.Key, u41.Raw);
                    end);
                    v42 = i;
                else
                    pcall(write, u41.Binding, u41.Before);
                    v42 = i;
                end;
            end;

            error(result, 0);
        end;

        return u40;
    end;
end;

function u1.Paste(p43, u44, p45) -- Line: 117
    -- upvalues: plan (copy), convert (copy)
    local v46;

    if u44 then
        v46 = next(u44);
    else
        v46 = u44;
    end;

    assert(v46, "Copy properties first");

    return plan(p43, p45, function(p47, p48, p49) -- Line: 119
        -- upvalues: u44 (copy), convert (ref)
        local v50 = u44[p48.Id];

        if v50 then
            return convert(v50.Value, p49.Field.Type);
        end;
    end);
end;

function u1.ShiftValue(p51, u52, u53) -- Line: 125
    -- upvalues: u1 (copy)
    local v54;

    if typeof(u53) == "number" and u53 == u53 then
        v54 = math.abs(u53) < (1 / 0);
    else
        v54 = false;
    end;

    assert(v54, "Enter a number");
    assert(u52 ~= "/" and true or u53 ~= 0, "Cannot divide by zero");

    local function scalar(p55) -- Line: 128
        -- upvalues: u52 (copy), u53 (copy)
        local v56 = nil;

        if u52 == "+" then
            v56 = p55 + u53;
        elseif u52 == "-" then
            v56 = p55 - u53;
        elseif u52 == "*" then
            v56 = p55 * u53;
        elseif u52 == "/" then
            v56 = p55 / u53;
        else
            error("Choose an operation");
        end;

        local v57;

        if v56 == v56 then
            v57 = math.abs(v56) < (1 / 0);
        else
            v57 = false;
        end;

        assert(v57, "Value out of range");

        return v56;
    end;

    local v58 = typeof(p51);

    if v58 == "number" then
        local v59 = nil;

        if u52 == "+" then
            v59 = p51 + u53;
        elseif u52 == "-" then
            v59 = p51 - u53;
        elseif u52 == "*" then
            v59 = p51 * u53;
        elseif u52 == "/" then
            v59 = p51 / u53;
        else
            error("Choose an operation");
        end;

        local v60;

        if v59 == v59 then
            v60 = math.abs(v59) < (1 / 0);
        else
            v60 = false;
        end;

        assert(v60, "Value out of range");

        return v59;
    end;

    if v58 == "Vector2" then
        local Vector2_new = Vector2.new;
        local X = p51.X;
        local v61 = nil;

        if u52 == "+" then
            v61 = X + u53;
        elseif u52 == "-" then
            v61 = X - u53;
        elseif u52 == "*" then
            v61 = X * u53;
        elseif u52 == "/" then
            v61 = X / u53;
        else
            error("Choose an operation");
        end;

        local v62;

        if v61 == v61 then
            v62 = math.abs(v61) < (1 / 0);
        else
            v62 = false;
        end;

        assert(v62, "Value out of range");
        local Y = p51.Y;
        local v63 = nil;

        if u52 == "+" then
            v63 = Y + u53;
        elseif u52 == "-" then
            v63 = Y - u53;
        elseif u52 == "*" then
            v63 = Y * u53;
        elseif u52 == "/" then
            v63 = Y / u53;
        else
            error("Choose an operation");
        end;

        local v64;

        if v63 == v63 then
            v64 = math.abs(v63) < (1 / 0);
        else
            v64 = false;
        end;

        assert(v64, "Value out of range");

        return Vector2_new(v61, v63);
    end;

    if v58 == "Vector3" then
        local X = p51.X;
        local v65 = nil;

        if u52 == "+" then
            v65 = X + u53;
        elseif u52 == "-" then
            v65 = X - u53;
        elseif u52 == "*" then
            v65 = X * u53;
        elseif u52 == "/" then
            v65 = X / u53;
        else
            error("Choose an operation");
        end;

        local v66;

        if v65 == v65 then
            v66 = math.abs(v65) < (1 / 0);
        else
            v66 = false;
        end;

        assert(v66, "Value out of range");
        local Y = p51.Y;
        local v67 = nil;

        if u52 == "+" then
            v67 = Y + u53;
        elseif u52 == "-" then
            v67 = Y - u53;
        elseif u52 == "*" then
            v67 = Y * u53;
        elseif u52 == "/" then
            v67 = Y / u53;
        else
            error("Choose an operation");
        end;

        local v68;

        if v67 == v67 then
            v68 = math.abs(v67) < (1 / 0);
        else
            v68 = false;
        end;

        assert(v68, "Value out of range");
        local Z = p51.Z;
        local v69 = nil;

        if u52 == "+" then
            v69 = Z + u53;
        elseif u52 == "-" then
            v69 = Z - u53;
        elseif u52 == "*" then
            v69 = Z * u53;
        elseif u52 == "/" then
            v69 = Z / u53;
        else
            error("Choose an operation");
        end;

        local v70;

        if v69 == v69 then
            v70 = math.abs(v69) < (1 / 0);
        else
            v70 = false;
        end;

        assert(v70, "Value out of range");

        return Vector3.new(v65, v67, v69);
    end;

    if v58 ~= "Color3" then
        if v58 ~= "NumberRange" then
            if v58 ~= "NumberSequence" and v58 ~= "ColorSequence" then
                return nil;
            end;

            local v71 = {};

            for _, v in p51.Keypoints do
                if v58 == "ColorSequence" then
                    table.insert(v71, ColorSequenceKeypoint.new(v.Time, u1.ShiftValue(v.Value, u52, u53)));
                else
                    local v72 = u52 == "*" and math.abs(u53) or (u52 == "/" and (1 / math.abs(u53) or 1) or 1);
                    local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
                    local Time = v.Time;
                    local Value = v.Value;
                    local v73 = nil;

                    if u52 == "+" then
                        v73 = Value + u53;
                    elseif u52 == "-" then
                        v73 = Value - u53;
                    elseif u52 == "*" then
                        v73 = Value * u53;
                    elseif u52 == "/" then
                        v73 = Value / u53;
                    else
                        error("Choose an operation");
                    end;

                    local v74;

                    if v73 == v73 then
                        v74 = math.abs(v73) < (1 / 0);
                    else
                        v74 = false;
                    end;

                    assert(v74, "Value out of range");
                    table.insert(v71, NumberSequenceKeypoint_new(Time, v73, v.Envelope * v72));
                end;
            end;

            return v58 == "ColorSequence" and ColorSequence.new(v71) or NumberSequence.new(v71);
        end;

        local Min = p51.Min;
        local v75 = nil;

        if u52 == "+" then
            v75 = Min + u53;
        elseif u52 == "-" then
            v75 = Min - u53;
        elseif u52 == "*" then
            v75 = Min * u53;
        elseif u52 == "/" then
            v75 = Min / u53;
        else
            error("Choose an operation");
        end;

        local v76;

        if v75 == v75 then
            v76 = math.abs(v75) < (1 / 0);
        else
            v76 = false;
        end;

        assert(v76, "Value out of range");
        local Max = p51.Max;
        local v77 = nil;

        if u52 == "+" then
            v77 = Max + u53;
        elseif u52 == "-" then
            v77 = Max - u53;
        elseif u52 == "*" then
            v77 = Max * u53;
        elseif u52 == "/" then
            v77 = Max / u53;
        else
            error("Choose an operation");
        end;

        local v78;

        if v77 == v77 then
            v78 = math.abs(v77) < (1 / 0);
        else
            v78 = false;
        end;

        assert(v78, "Value out of range");

        return NumberRange.new(math.min(v75, v77), (math.max(v75, v77)));
    end;

    local Color3_new = Color3.new;
    local R = p51.R;
    local v79 = nil;

    if u52 == "+" then
        v79 = R + u53;
    elseif u52 == "-" then
        v79 = R - u53;
    elseif u52 == "*" then
        v79 = R * u53;
    elseif u52 == "/" then
        v79 = R / u53;
    else
        error("Choose an operation");
    end;

    local v80;

    if v79 == v79 then
        v80 = math.abs(v79) < (1 / 0);
    else
        v80 = false;
    end;

    assert(v80, "Value out of range");
    local math_clamp_ret = math.clamp(v79, 0, 1);
    local G = p51.G;
    local v81 = nil;

    if u52 == "+" then
        v81 = G + u53;
    elseif u52 == "-" then
        v81 = G - u53;
    elseif u52 == "*" then
        v81 = G * u53;
    elseif u52 == "/" then
        v81 = G / u53;
    else
        error("Choose an operation");
    end;

    local v82;

    if v81 == v81 then
        v82 = math.abs(v81) < (1 / 0);
    else
        v82 = false;
    end;

    assert(v82, "Value out of range");
    local math_clamp_ret2 = math.clamp(v81, 0, 1);
    local B = p51.B;
    local v83 = nil;

    if u52 == "+" then
        v83 = B + u53;
    elseif u52 == "-" then
        v83 = B - u53;
    elseif u52 == "*" then
        v83 = B * u53;
    elseif u52 == "/" then
        v83 = B / u53;
    else
        error("Choose an operation");
    end;

    local v84;

    if v83 == v83 then
        v84 = math.abs(v83) < (1 / 0);
    else
        v84 = false;
    end;

    assert(v84, "Value out of range");

    return Color3_new(math_clamp_ret, math_clamp_ret2, (math.clamp(v83, 0, 1)));
end;

function u1.Shift(p85, p86, u87, u88) -- Line: 155
    -- upvalues: plan (copy), u1 (copy)
    local v89 = next(p86);
    assert(v89, "Choose properties");

    return plan(p85, p86, function(p90) -- Line: 157
        -- upvalues: u1 (ref), u87 (copy), u88 (copy)
        return u1.ShiftValue(p90, u87, u88);
    end);
end;

function u1.Recolor(p91, u92) -- Line: 160
    -- upvalues: plan (copy)
    local v93 = typeof(u92) == "Color3";
    assert(v93, "Choose a color");

    return plan(p91, nil, function(p94) -- Line: 162
        -- upvalues: u92 (copy)
        if typeof(p94) == "Color3" then
            return u92;
        end;

        if typeof(p94) == "ColorSequence" then
            local v95, v96, v97 = u92:ToHSV();
            local v98 = {};

            for _, v in p94.Keypoints do
                local _, _, v99 = v.Value:ToHSV();
                table.insert(v98, ColorSequenceKeypoint.new(v.Time, Color3.fromHSV(v95, v96, v99 * v97)));
            end;

            return ColorSequence.new(v98);
        end;
    end);
end;

return u1;