-- ModuleScript: Bezier
-- Path: ReplicatedStorage/Resources/LegacyReplication/Bezier

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

local function fact(p2) -- Line: 19
    -- upvalues: fact (copy)
    return p2 == 0 and 1 or p2 * fact(p2 - 1);
end;

function B(p3: number, p4: number, p5: number)
    -- upvalues: fact (copy)
    local v6 = p3 == 0 and 1 or p3 * fact(p3 - 1);
    local v7 = p4 == 0 and 1 or p4 * fact(p4 - 1);
    local v8 = p3 - p4;

    return v6 / (v7 * (v8 == 0 and 1 or v8 * fact(v8 - 1))) * p5 ^ p4 * (1 - p5) ^ (p3 - p4);
end;

function u1.new(...) -- Line: 36
    -- upvalues: u1 (copy)
    local v9 = setmetatable({}, u1);
    local v10 = { ... };
    v9.Points = {};
    v9.LengthIterations = 1000;
    v9.LengthIndeces = {};
    v9.Length = 0;
    v9._connections = {};

    for i, v in pairs(v10) do
        local v11;

        if typeof(v) == "CFrame" then
            v11 = v.Position;
            v10[i] = v11;
        else
            v11 = v;
        end;

        if typeof(v11) == "Vector3" or typeof(v11) == "Instance" and v11:IsA("BasePart") then
            v9:AddBezierPoint(v11);
        else
            error("The Bezier.new() constructor only takes in Vector3s and BaseParts as inputs!");
        end;
    end;

    return v9;
end;

function u1.AddBezierPoint(u12: table, p13: any, p14: number?) -- Line: 72
    if not (p13 and (typeof(p13) == "Instance" and p13:IsA("BasePart"))) and typeof(p13) ~= "Vector3" then
        error("Bezier:AddBezierPoint() only accepts a Vector3 or BasePart as the first argument!");

        return;
    end;

    local u15 = {
        Type = typeof(p13) == "Vector3" and "StaicPoint" or "BasePartPoint",
        Point = p13
    };

    if u15.Type == "BasePartPoint" then
        local u17 = p13.Changed:Connect(function(p16) -- Line: 86
            -- upvalues: u12 (copy)
            if p16 == "Position" then
                u12.dirty = true;
            end;
        end);
        local v20 = p13.AncestryChanged:Connect(function(p18, p19) -- Line: 93
            -- upvalues: u12 (copy), u15 (copy), u17 (ref)
            if p19 == nil then
                local table_find_ret = table.find(u12.Points, u15);

                if table_find_ret then
                    table.remove(u12.Points, table_find_ret);
                end;

                u17:Disconnect();
                u17:Disconnect();
            end;
        end);

        if not u12._connections[p13] then
            u12._connections[p13] = {};
        end;

        table.insert(u12._connections[p13], u17);
        table.insert(u12._connections[p13], v20);
    end;

    if p14 and type(p14) == "number" then
        table.insert(u12.Points, p14, u15);
    elseif p14 then
        if type(p14) ~= "number" then
            error("Bezier:AddBezierPoint() only accepts an integer as the second argument!");
        end;
    else
        table.insert(u12.Points, u15);
    end;

    u12.dirty = true;
end;

function u1.ChangeBezierPoint(p21: table, p22: number, p23: any) -- Line: 139
    if type(p22) ~= "number" then
        error("Bezier:ChangeBezierPoint() only accepts a number index as the first argument!");
    end;

    if not (p23 and (typeof(p23) == "Instance" and p23:IsA("BasePart"))) and typeof(p23) ~= "Vector3" then
        error("Bezier:ChangeBezierPoint() only accepts a Vector3 or BasePart as the second argument!");

        return;
    end;

    local v24 = p21.Points[p22];

    if not v24 then
        error("Did not find BezierPoint at index " .. tostring(p22));

        return;
    end;

    v24.Type = typeof(p23) == "Vector3" and "StaicPoint" or "BasePartPoint";
    v24.Point = p23;
    p21.dirty = true;
end;

function u1.GetAllPoints(p25) -- Line: 173
    local v26 = {};

    for i = 1, #p25.Points do
        table.insert(v26, p25:GetPoint(i));
        local _ = i;
    end;

    return v26;
end;

function u1.GetPoint(p27: table, p28: number) -- Line: 191
    local Points = p27.Points;

    if Points[p28] then
        return typeof(Points[p28].Point) == "Vector3" and Points[p28].Point or Points[p28].Point.Position;
    end;

    error("Did not find a BezierPoint at index " .. tostring(p28) .. "!");
end;

function u1.RemoveBezierPoint(p29: table, p30: number) -- Line: 204
    if p29.Points[p30] then
        local table_remove_ret = table.remove(p29.Points, p30);

        if typeof(table_remove_ret.Point) == "Instance" and table_remove_ret.Point:IsA("BasePart") then
            for _, v in pairs(p29._connections[table_remove_ret.Point]) do
                if v.Connected then
                    v:Disconnect();
                end;
            end;

            p29._connections[table_remove_ret.Point] = nil;
        end;

        p29.dirty = true;
    end;
end;

function u1.UpdateLength(p31) -- Line: 227
    local AllPoints = p31:GetAllPoints();
    local LengthIterations = p31.LengthIterations;

    if #AllPoints < 2 then
        return 0, { { 0, 0, 0 }, { 0, 0, 0 } };
    end;

    local v32 = 0;
    local v33 = {};

    for i = 1, LengthIterations do
        local v34 = p31:CalculateDerivativeAt((i - 1) / (LengthIterations - 1));
        v32 = v32 + v34.Magnitude * (1 / LengthIterations);
        table.insert(v33, { (i - 1) / (LengthIterations - 1), v32, v34 });
        local _ = i;
    end;

    p31.Length = v32;
    p31.LengthIndeces = v33;
end;

function u1.CalculatePositionAt(p35: table, p36: number) -- Line: 253
    if type(p36) ~= "number" then
        error("Bezier:CalculatePositionAt() only accepts a number, got " .. tostring(p36) .. "!");
    end;

    if #p35.Points > 0 then
        local AllPoints = p35:GetAllPoints();
        local v37 = #AllPoints;
        local Vector3_new_ret = Vector3.new();

        for i = 1, v37 do
            local v38 = AllPoints[i];
            Vector3_new_ret = Vector3_new_ret + B(v37 - 1, i - 1, p36) * v38;
            local _ = i;
        end;

        return Vector3_new_ret;
    end;

    error("Bezier:CalculatePositionAt() only works if there is at least 1 BezierPoint!");
end;

function u1.CalculatePositionRelativeToLength(p39: table, p40: number) -- Line: 293
    if type(p40) ~= "number" then
        error("Bezier:CalculatePositionRelativeToLength() only accepts a number, got " .. tostring(p40) .. "!");
    end;

    if p39.dirty then
        p39.dirty = nil;
        p39:UpdateLength();
    end;

    if #p39.Points <= 0 then
        error("Bezier:CalculatePositionRelativeToLength() only works if there is at least 1 BezierPoint!");

        return;
    end;

    local Length = p39.Length;
    local LengthIndeces = p39.LengthIndeces;
    local _ = p39.LengthIterations;

    if #p39:GetAllPoints() <= 1 then
        return p39:CalculatePositionAt(0);
    end;

    local v41 = Length * p40;
    local v42 = nil;
    local v43 = nil;

    for i, v in ipairs(LengthIndeces) do
        if v41 - v[2] <= 0 or i == #LengthIndeces then
            v43 = v;
            v42 = i;
            break;
        end;
    end;

    local v44, v45;

    if LengthIndeces[v42 - 1] then
        v44 = p39:CalculatePositionAt(LengthIndeces[v42 - 1][1]);
        v45 = p39:CalculatePositionAt(v43[1]);
    else
        v44 = p39:CalculatePositionAt(v43[1]);
        v45 = p39:CalculatePositionAt(LengthIndeces[v42 + 1][1]);
    end;

    return v44 + (v45 - v44) * (1 - (v43[2] - v41) / (v45 - v44).Magnitude);
end;

function u1.CalculateDerivativeAt(p46: table, p47: number) -- Line: 363
    if type(p47) ~= "number" then
        error("Bezier:CalculateDerivativeAt() only accepts a number, got " .. tostring(p47) .. "!");
    end;

    if #p46.Points > 1 then
        local AllPoints = p46:GetAllPoints();
        local v48 = #AllPoints;
        local _ = v48 - 1;
        local Vector3_new_ret = Vector3.new();

        for i = 1, v48 - 1 do
            local v49 = (v48 - 1) * (AllPoints[i + 1] - AllPoints[i]);
            Vector3_new_ret = Vector3_new_ret + B(v48 - 2, i - 1, p47) * v49;
            local _ = i;
        end;

        return Vector3_new_ret;
    end;

    error("Bezier:CalculateDerivativeAt() only works if there are at least 2 BezierPoints!");
end;

function u1.CalculateDerivativeRelativeToLength(p50: table, p51: number) -- Line: 406
    if type(p51) ~= "number" then
        error("Bezier:CalculateDerivativeRelativeToLength() only accepts a number, got " .. tostring(p51) .. "!");
    end;

    if p50.dirty then
        p50.dirty = nil;
        p50:UpdateLength();
    end;

    if #p50.Points <= 1 then
        error("Bezier:CalculateDerivativeRelativeToLength() only works if there are at least 2 BezierPoints!");

        return;
    end;

    local Length = p50.Length;
    local LengthIndeces = p50.LengthIndeces;
    local _ = p50.LengthIterations;
    p50:GetAllPoints();
    local v52 = Length * p51;
    local v53 = nil;
    local v54 = nil;

    for i, v in ipairs(LengthIndeces) do
        if v52 - v[2] <= 0 or i == #LengthIndeces then
            v54 = v;
            v53 = i;
            break;
        end;
    end;

    local v55, v56;

    if LengthIndeces[v53 - 1] then
        v55 = p50:CalculateDerivativeAt(LengthIndeces[v53 - 1][1]);
        v56 = p50:CalculateDerivativeAt(v54[1]);
    else
        v55 = p50:CalculateDerivativeAt(v54[1]);
        v56 = p50:CalculateDerivativeAt(LengthIndeces[v53 + 1][1]);
    end;

    return v55 + (v56 - v55) * (1 - (v54[2] - v52) / (v56 - v55).Magnitude);
end;

function u1.CreateVector3Tween(u57: table, u58: any, u59: table, p60: userdata, u61: boolean?) -- Line: 468
    if #u57.Points == 0 then
        error("Bezier:CreateVector3Tween() only works if there is at least 1 BezierPoint in the Bezier!");
    end;

    if typeof(u58) ~= "Instance" and typeof(u58) ~= "table" then
        error("Bezier:CreateVector3Tween() requires an Instance or a table as the first argument!");
    end;

    if typeof(p60) ~= "TweenInfo" then
        error("Bezier:CreateVector3Tween() requires a TweenInfo object as the third argument!");
    end;

    local success, result = pcall(function() -- Line: 486
        -- upvalues: u59 (copy), u58 (copy)
        for _, v in pairs(u59) do
            if typeof(u58[v]) ~= "Vector3" and typeof(u58[v]) ~= "nil" then
                return false;
            end;
        end;

        return true;
    end);

    if success and result then
        local TweenService = game:GetService("TweenService");
        local NumberValue = Instance.new("NumberValue");
        local u62 = TweenService:Create(NumberValue, p60, {
            Value = 1
        });
        local u63 = nil;
        u62.Changed:Connect(function(p64) -- Line: 503
            -- upvalues: u62 (copy), u63 (ref), NumberValue (copy), u59 (copy), u58 (copy), u61 (copy), u57 (copy)
            if p64 == "PlaybackState" then
                if u62.PlaybackState == Enum.PlaybackState.Playing then
                    u63 = NumberValue.Changed:Connect(function(p65) -- Line: 507
                        -- upvalues: u59 (ref), u58 (ref), u61 (ref), u57 (ref)
                        for _, v in pairs(u59) do
                            u58[v] = u61 and u57:CalculatePositionRelativeToLength(p65) or u57:CalculatePositionAt(p65);
                        end;
                    end);

                    return;
                end;

                if u63 then
                    u63:Disconnect();
                    u63 = nil;
                end;
            end;
        end);

        return u62;
    end;

    error("Bezier:CreateVector3Tween() requires a matching property table with Vector3 or nil property names for the object as the second argument!");
end;

function u1.CreateCFrameTween(u66: table, u67: any, u68: table, p69: userdata, u70: boolean?) -- Line: 529
    if #u66.Points <= 1 then
        error("Bezier:CreateVector3Tween() only works if there are at least 2 BezierPoints in the Bezier!");
    end;

    if typeof(u67) ~= "Instance" and typeof(u67) ~= "table" then
        error("Bezier:CreateCFrameTween() requires an Instance or a table as the first argument!");
    end;

    if typeof(p69) ~= "TweenInfo" then
        error("Bezier:CreateCFrameTween() requires a TweenInfo object as the third argument!");
    end;

    local success, result = pcall(function() -- Line: 547
        -- upvalues: u68 (copy), u67 (copy)
        for _, v in pairs(u68) do
            if typeof(u67[v]) ~= "CFrame" and typeof(u67[v]) ~= "nil" then
                return false;
            end;
        end;

        return true;
    end);

    if success and result then
        local TweenService = game:GetService("TweenService");
        local NumberValue = Instance.new("NumberValue");
        local u71 = TweenService:Create(NumberValue, p69, {
            Value = 1
        });
        local u72 = nil;
        u71.Changed:Connect(function(p73) -- Line: 564
            -- upvalues: u71 (copy), u72 (ref), NumberValue (copy), u68 (copy), u70 (copy), u66 (copy), u67 (copy)
            if p73 == "PlaybackState" then
                if u71.PlaybackState == Enum.PlaybackState.Playing then
                    u72 = NumberValue.Changed:Connect(function(p74) -- Line: 568
                        -- upvalues: u68 (ref), u70 (ref), u66 (ref), u67 (ref)
                        for _, v in pairs(u68) do
                            local v75 = u70 and u66:CalculatePositionRelativeToLength(p74) or u66:CalculatePositionAt(p74);
                            local v76 = u70 and u66:CalculateDerivativeRelativeToLength(p74) or u66:CalculateDerivativeAt(p74);
                            u67[v] = CFrame.new(v75, v75 + v76);
                        end;
                    end);

                    return;
                end;

                if u72 then
                    u72:Disconnect();
                    u72 = nil;
                end;
            end;
        end);

        return u71;
    end;

    error("Bezier:CreateCFrameTween() requires a matching property table with CFrame or nil property names for the object as the second argument!");
end;

return u1;