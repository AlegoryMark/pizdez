-- ModuleScript: BezierCurve
-- Path: ReplicatedStorage/Resources/LegacyReplication/MoonBezier/BezierCurve

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local v1 = {};

local function lerp(p2: any, p3: any, p4: number) -- Line: 19
    if typeof(p2) == "Instance" then
        p2 = p2.Position;
    end;

    if typeof(p3) == "Instance" then
        p3 = p3.Position;
    end;

    return p2:Lerp(p3, p4);
end;

local function lerpPoints(p5: table, p6: number) -- Line: 29
    -- upvalues: lerp (copy), lerpPoints (copy)
    local v7 = p5[1];
    local v8 = p5[2];
    local v9 = {};

    for i = 2, #p5 do
        table.insert(v9, lerp(v7, v8, p6));
        v7 = p5[i];
        v8 = p5[i + 1];
        local _ = i;
    end;

    if #v9 == 1 then
        return v9[1];
    end;

    return lerpPoints(v9, p6);
end;

function v1.Play(u10: userdata, u11: table, u12: boolean, p13: table) -- Line: 48
    -- upvalues: RunService (copy), TweenService (copy), lerpPoints (copy)
    local Duration = p13.Duration;
    local EasingStyle = p13.EasingStyle;
    local EasingDirection = p13.EasingDirection;
    local LookAt = p13.LookAt;
    local os_clock_ret = os.clock();
    local PointsInObjectSpace = p13.PointsInObjectSpace;
    local u14;

    if PointsInObjectSpace then
        u14 = u10.CFrame;
    else
        u14 = nil;
    end;

    local coroutine_running_ret = coroutine.running();
    local u15 = nil;
    u15 = RunService.Heartbeat:Connect(function() -- Line: 63
        -- upvalues: os_clock_ret (copy), Duration (copy), TweenService (ref), EasingStyle (copy), EasingDirection (copy), u15 (ref), u11 (copy), PointsInObjectSpace (copy), u14 (ref), LookAt (copy), u10 (copy), u12 (copy), coroutine_running_ret (copy), lerpPoints (ref)
        local Value = TweenService:GetValue((os.clock() - os_clock_ret) / Duration, EasingStyle, EasingDirection);

        if Value >= 1 then
            u15:Disconnect();
            local v16 = u11[#u11];

            if typeof(v16) == "Instance" then
                v16 = v16.Position;
            end;

            if PointsInObjectSpace then
                v16 = u14:PointToWorldSpace(v16);
            end;

            if LookAt then
                local v17;

                if typeof(LookAt) == "Instance" then
                    v17 = LookAt.Position;
                elseif typeof(LookAt) == "Vector3" then
                    v17 = LookAt;
                else
                    v17 = v16;
                end;

                local v18, v19, v20 = CFrame.lookAt(u10.Position, v17):ToOrientation();
                u10.CFrame = CFrame.new(v16) * CFrame.fromOrientation(v18, v19, v20);
            else
                u10.Position = v16;
            end;

            if u12 then
                coroutine.resume(coroutine_running_ret);
            end;
        else
            local v21 = lerpPoints(u11, Value);

            if PointsInObjectSpace then
                v21 = u14:PointToWorldSpace(v21);
            end;

            if LookAt then
                local v22;

                if typeof(LookAt) == "Instance" then
                    v22 = LookAt.Position;
                elseif typeof(LookAt) == "Vector3" then
                    v22 = LookAt;
                else
                    v22 = v21;
                end;

                local v23, v24, v25 = CFrame.lookAt(u10.Position, v22):ToOrientation();
                u10.CFrame = CFrame.new(v21) * CFrame.fromOrientation(v23, v24, v25);

                return;
            end;

            u10.Position = v21;
        end;
    end);

    if u12 then
        coroutine.yield();
    end;

    return u15;
end;

return v1;