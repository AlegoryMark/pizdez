-- ModuleScript: Bezier
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Bezier

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function B(p2: number, p3: number, p4: number)
    local function fact(p5: number) -- Line: 11
        -- upvalues: fact (copy)
        return p5 == 0 and 1 or p5 * fact(p5 - 1);
    end;

    local v6 = p2 == 0 and 1 or p2 * fact(p2 - 1);
    local v7 = p3 == 0 and 1 or p3 * fact(p3 - 1);
    local v8 = p2 - p3;

    return v6 / (v7 * (v8 == 0 and 1 or v8 * fact(v8 - 1))) * p4 ^ p3 * (1 - p4) ^ (p2 - p3);
end;

function u1.new(...) -- Line: 22
    -- upvalues: u1 (copy)
    local v9 = setmetatable({}, u1);
    v9.Points = {};
    v9.LengthIterations = 1000;
    v9.LengthIndeces = {};
    v9.Length = 0;
    v9._connections = {};

    for _, v in pairs({ ... }) do
        if typeof(v) == "Vector3" or typeof(v) == "Instance" and v:IsA("BasePart") then
            v9:AddBezierPoint(v);
        else
            error("The Bezier.new() constructor only takes in Vector3s and BaseParts as inputs!");
        end;
    end;

    return v9;
end;

function u1.AddBezierPoint(u10: table, p11: any, p12: number?) -- Line: 45
    if not (p11 and (typeof(p11) == "Instance" and p11:IsA("BasePart"))) and typeof(p11) ~= "Vector3" then
        error("Bezier:AddBezierPoint() only accepts a Vector3 or BasePart as the first argument!");

        return;
    end;

    local u13 = {
        Type = typeof(p11) == "Vector3" and "StaicPoint" or "BasePartPoint",
        Point = p11
    };

    if u13.Type == "BasePartPoint" then
        local u14 = nil;
        local u16 = p11.Changed:Connect(function(p15) -- Line: 56
            -- upvalues: u10 (copy)
            if p15 == "Position" then
                u10:UpdateLength();
            end;
        end);
        u14 = p11.AncestryChanged:Connect(function(p17, p18) -- Line: 62
            -- upvalues: u10 (copy), u13 (copy), u16 (ref), u14 (ref)
            if p18 == nil then
                local table_find_ret = table.find(u10.Points, u13);

                if table_find_ret then
                    table.remove(u10.Points, table_find_ret);
                end;

                u16:Disconnect();
                u14:Disconnect();
            end;
        end);

        if not u10._connections[p11] then
            u10._connections[p11] = {};
        end;

        table.insert(u10._connections[p11], u16);
        table.insert(u10._connections[p11], u14);
    end;

    if p12 and type(p12) == "number" then
        table.insert(u10.Points, p12, u13);
    elseif p12 then
        if type(p12) ~= "number" then
            error("Bezier:AddBezierPoint() only accepts an integer as the second argument!");
        end;
    else
        table.insert(u10.Points, u13);
    end;

    u10:UpdateLength();
end;

function u1.ChangeBezierPoint(p19: table, p20: number, p21: any) -- Line: 98
    if type(p20) ~= "number" then
        error("Bezier:ChangeBezierPoint() only accepts a number index as the first argument!");
    end;

    if not (p21 and (typeof(p21) == "Instance" and p21:IsA("BasePart"))) and typeof(p21) ~= "Vector3" then
        error("Bezier:ChangeBezierPoint() only accepts a Vector3 or BasePart as the second argument!");

        return;
    end;

    local v22 = p19.Points[p20];

    if not v22 then
        error("Did not find BezierPoint at index " .. tostring(p20));

        return;
    end;

    v22.Type = typeof(p21) == "Vector3" and "StaicPoint" or "BasePartPoint";
    v22.Point = p21;
    p19:UpdateLength();
end;

function u1.GetAllPoints(p23) -- Line: 123
    local v24 = {};

    for i = 1, #p23.Points do
        table.insert(v24, p23:GetPoint(i));
        local _ = i;
    end;

    return v24;
end;

function u1.GetPoint(p25: table, p26: number) -- Line: 136
    local Points = p25.Points;

    if Points[p26] then
        return typeof(Points[p26].Point) == "Vector3" and Points[p26].Point or Points[p26].Point.Position;
    end;

    error("Did not find a BezierPoint at index " .. tostring(p26) .. "!");
end;

function u1.RemoveBezierPoint(p27: table, p28: number) -- Line: 146
    if p27.Points[p28] then
        local table_remove_ret = table.remove(p27.Points, p28);

        if typeof(table_remove_ret.Point) == "Instance" and table_remove_ret.Point:IsA("BasePart") then
            for _, v in pairs(p27._connections[table_remove_ret.Point]) do
                if v.Connected then
                    v:Disconnect();
                end;
            end;

            p27._connections[table_remove_ret.Point] = nil;
        end;

        p27:UpdateLength();
    end;
end;

function u1.UpdateLength(p29) -- Line: 164
    local AllPoints = p29:GetAllPoints();
    local LengthIterations = p29.LengthIterations;

    if #AllPoints < 2 then
        return 0, { { 0, 0, 0 }, { 0, 0, 0 } };
    end;

    local v30 = 0;
    local v31 = {};

    for i = 1, LengthIterations do
        local v32 = p29:CalculateDerivativeAt((i - 1) / (LengthIterations - 1));
        v30 = v30 + v32.Magnitude * (1 / LengthIterations);
        table.insert(v31, { (i - 1) / (LengthIterations - 1), v30, v32 });
        local _ = i;
    end;

    p29.Length = v30;
    p29.LengthIndeces = v31;
end;

function u1.CalculatePositionAt(p33: table, p34: number) -- Line: 184
    if type(p34) ~= "number" then
        error("Bezier:CalculatePositionAt() only accepts a number, got " .. tostring(p34) .. "!");
    end;

    if #p33.Points > 0 then
        local AllPoints = p33:GetAllPoints();
        local v35 = #AllPoints;
        local v36 = Vector3.new(0, 0, 0);

        for i = 1, v35 do
            local v37 = AllPoints[i];
            v36 = v36 + B(v35 - 1, i - 1, p34) * v37;
            local _ = i;
        end;

        return v36;
    end;

    error("Bezier:CalculatePositionAt() only works if there is at least 1 BezierPoint!");
end;

function u1.CalculatePositionRelativeToLength(p38: table, p39: number) -- Line: 213
    if type(p39) ~= "number" then
        error("Bezier:CalculatePositionRelativeToLength() only accepts a number, got " .. tostring(p39) .. "!");
    end;

    if #p38.Points <= 0 then
        error("Bezier:CalculatePositionRelativeToLength() only works if there is at least 1 BezierPoint!");

        return;
    end;

    local Length = p38.Length;
    local LengthIndeces = p38.LengthIndeces;
    local _ = p38.LengthIterations;

    if #p38:GetAllPoints() <= 1 then
        return p38:CalculatePositionAt(0);
    end;

    local v40 = Length * p39;
    local v41 = nil;
    local v42 = nil;

    for i, v in ipairs(LengthIndeces) do
        if v40 - v[2] <= 0 or i == #LengthIndeces then
            v42 = v;
            v41 = i;
            break;
        end;
    end;

    local v43, v44;

    if LengthIndeces[v41 - 1] then
        v43 = p38:CalculatePositionAt(LengthIndeces[v41 - 1][1]);
        v44 = p38:CalculatePositionAt(v42[1]);
    else
        v43 = p38:CalculatePositionAt(v42[1]);
        v44 = p38:CalculatePositionAt(LengthIndeces[v41 + 1][1]);
    end;

    return v43 + (v44 - v43) * (1 - (v42[2] - v40) / (v44 - v43).Magnitude);
end;

function u1.CalculateDerivativeAt(p45: table, p46: number) -- Line: 264
    if type(p46) ~= "number" then
        error("Bezier:CalculateDerivativeAt() only accepts a number, got " .. tostring(p46) .. "!");
    end;

    if #p45.Points > 1 then
        local AllPoints = p45:GetAllPoints();
        local v47 = #AllPoints;
        local _ = v47 - 1;
        local v48 = Vector3.new(0, 0, 0);

        for i = 1, v47 - 1 do
            local v49 = (v47 - 1) * (AllPoints[i + 1] - AllPoints[i]);
            v48 = v48 + B(v47 - 2, i - 1, p46) * v49;
            local _ = i;
        end;

        return v48;
    end;

    error("Bezier:CalculateDerivativeAt() only works if there are at least 2 BezierPoints!");
end;

function u1.CalculateDerivativeRelativeToLength(p50: table, p51: number) -- Line: 296
    if type(p51) ~= "number" then
        error("Bezier:CalculateDerivativeRelativeToLength() only accepts a number, got " .. tostring(p51) .. "!");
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

function u1.CreateVector3Tween(u57: table, u58: any, u59: table, p60: userdata, u61: boolean?) -- Line: 342
    if #u57.Points == 0 then
        error("Bezier:CreateVector3Tween() only works if there is at least 1 BezierPoint in the Bezier!");
    end;

    if typeof(u58) ~= "Instance" and typeof(u58) ~= "table" then
        error("Bezier:CreateVector3Tween() requires an Instance or a table as the first argument!");
    end;

    if typeof(p60) ~= "TweenInfo" then
        error("Bezier:CreateVector3Tween() requires a TweenInfo object as the third argument!");
    end;

    local success, result = pcall(function() -- Line: 356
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
        u62.Changed:Connect(function(p64) -- Line: 372
            -- upvalues: u62 (copy), u63 (ref), NumberValue (copy), u59 (copy), u58 (copy), u61 (copy), u57 (copy)
            if p64 == "PlaybackState" then
                if u62.PlaybackState == Enum.PlaybackState.Playing then
                    u63 = NumberValue.Changed:Connect(function(p65) -- Line: 376
                        -- upvalues: u59 (ref), u58 (ref), u61 (ref), u57 (ref)
                        for _, v in pairs(u59) do
                            u58[v] = u61 and u57:CalculatePositionRelativeToLength(p65) or u57:CalculatePositionAt(p65);
                        end;
                    end);

                    return;
                end;

                if u63 then
                    u63:Disconnect();
                end;

                u63 = nil;
            end;
        end);
        u62.Completed:Once(function() -- Line: 389
            -- upvalues: NumberValue (copy)
            pcall(function() -- Line: 390
                -- upvalues: NumberValue (ref)
                NumberValue:Destroy();
            end);
        end);

        return u62;
    end;

    error("Bezier:CreateVector3Tween() requires a matching property table with Vector3 or nil property names for the object as the second argument!");
end;

function u1.CreateCFrameTween(u66: table, u67: any, u68: table, p69: userdata, u70: boolean?, u71: any) -- Line: 400
    if #u66.Points <= 1 then
        error("Bezier:CreateVector3Tween() only works if there are at least 2 BezierPoints in the Bezier!");
    end;

    if typeof(u67) ~= "Instance" and typeof(u67) ~= "table" then
        error("Bezier:CreateCFrameTween() requires an Instance or a table as the first argument!");
    end;

    if typeof(p69) ~= "TweenInfo" then
        error("Bezier:CreateCFrameTween() requires a TweenInfo object as the third argument!");
    end;

    local success, result = pcall(function() -- Line: 414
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
        local u72 = TweenService:Create(NumberValue, p69, {
            Value = 1
        });
        local u73 = nil;
        u72.Changed:Connect(function(p74) -- Line: 430
            -- upvalues: u72 (copy), u73 (ref), NumberValue (copy), u68 (copy), u70 (copy), u66 (copy), u71 (copy), u67 (copy)
            if p74 == "PlaybackState" then
                if u72.PlaybackState == Enum.PlaybackState.Playing then
                    u73 = NumberValue.Changed:Connect(function(p75) -- Line: 434
                        -- upvalues: u68 (ref), u70 (ref), u66 (ref), u71 (ref), u67 (ref)
                        for _, v in pairs(u68) do
                            local v76 = u70 and u66:CalculatePositionRelativeToLength(p75) or u66:CalculatePositionAt(p75);

                            if u71 == true then
                                local v77 = u70 and u66:CalculateDerivativeRelativeToLength(p75) or u66:CalculateDerivativeAt(p75);
                                u67[v] = CFrame.new(v76, v76 + v77);
                            elseif typeof(u71) == "Vector3" then
                                u67[v] = CFrame.new(v76, v76 + u71);
                            else
                                u67[v] = CFrame.new(v76);
                            end;
                        end;
                    end);

                    return;
                end;

                if u73 then
                    u73:Disconnect();
                end;

                u73 = nil;
            end;
        end);
        u72.Completed:Connect(function() -- Line: 457
            -- upvalues: NumberValue (copy)
            pcall(function() -- Line: 458
                -- upvalues: NumberValue (ref)
                NumberValue:Destroy();
            end);
        end);

        return u72;
    end;

    error("Bezier:CreateCFrameTween() requires a matching property table with CFrame or nil property names for the object as the second argument!");
end;

function u1.Destroy(p78) -- Line: 468
    -- upvalues: u1 (copy)
    if u1.Destroyed then
        return;
    end;

    for i = 1, #p78.Points do
        p78:RemoveBezierPoint(1);
        local _ = i;
    end;

    table.clear(p78);
    u1.Destroyed = true;
end;

return u1;