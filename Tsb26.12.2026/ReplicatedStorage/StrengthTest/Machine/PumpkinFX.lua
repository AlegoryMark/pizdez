-- ModuleScript: PumpkinFX
-- Path: ReplicatedStorage/StrengthTest/Machine/PumpkinFX

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local u1 = {
    Expressions = {
        Neutral = {
            eyeSize = 1,
            eyeOpen = 1,
            eyeTilt = 0,
            eyeLean = 0,
            mouthW = 0.46,
            mouthY = 0,
            curve = 0.05,
            open = 0.09
        },
        Happy = {
            eyeSize = 1.05,
            eyeOpen = 0.85,
            eyeTilt = -0.01,
            eyeLean = 0,
            mouthW = 0.5,
            mouthY = 0,
            curve = 0.1,
            open = 0.15
        },
        Laugh = {
            eyeSize = 1,
            eyeOpen = 0.35,
            eyeTilt = 0,
            eyeLean = 0,
            mouthW = 0.52,
            mouthY = -0.01,
            curve = 0.1,
            open = 0.21
        },
        Smug = {
            eyeSize = 1,
            eyeOpen = 0.5,
            eyeTilt = 0.03,
            eyeLean = -0.03,
            mouthW = 0.36,
            mouthY = 0.01,
            curve = 0.07,
            open = 0.05
        },
        Shocked = {
            eyeSize = 1.4,
            eyeOpen = 1.15,
            eyeTilt = -0.02,
            eyeLean = 0,
            mouthW = 0.18,
            mouthY = -0.03,
            curve = 0,
            open = 0.2
        },
        Angry = {
            eyeSize = 1,
            eyeOpen = 0.8,
            eyeTilt = 0.06,
            eyeLean = 0.03,
            mouthW = 0.42,
            mouthY = 0,
            curve = -0.07,
            open = 0.07
        },
        Sad = {
            eyeSize = 0.95,
            eyeOpen = 0.8,
            eyeTilt = -0.05,
            eyeLean = 0,
            mouthW = 0.36,
            mouthY = -0.01,
            curve = -0.09,
            open = 0.06
        },
        Dizzy = {
            eyeSize = 0.8,
            eyeOpen = 0.6,
            eyeTilt = 0.02,
            eyeLean = 0.02,
            mouthW = 0.3,
            mouthY = -0.01,
            curve = -0.03,
            open = 0.1
        }
    },
    LookSpeed = 0.03,
    MaxRotation = 1.3089969389957472,
    Split = {
        Lobe = true,
        Stem = true,
        StemTip = true
    }
};
local Neutral = u1.Expressions.Neutral;
local u2 = {};
local u3 = nil;

local function _(p4) -- Line: 26
    return TweenInfo.new(p4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
end;

local function u27(p5, p6, p7, p8, p9, p10) -- Line: 30
    local v11 = p6 - p5;
    local v12 = p7 - p5;
    local v13 = p7 - p6;
    local v14 = v11:Dot(v11);
    local v15 = v12:Dot(v12);
    local v16 = v13:Dot(v13);

    if v15 < v14 and v16 < v14 then
        local v17 = p7;
        p7 = p5;
        p5 = p6;
        p6 = v17;
    elseif v16 < v15 then
        if v14 >= v15 then
            local v18 = p6;
            p6 = p5;
            p5 = v18;
        end;
    else
        local v19 = p6;
        p6 = p5;
        p5 = v19;
    end;

    local v20 = p5 - p6;
    local v21 = p7 - p6;
    local v22 = p7 - p5;
    local v23 = v21:Cross(v20);

    if v23.Magnitude < 0.00001 or v22.Magnitude < 0.0001 then
        p8.Transparency = 1;
        p9.Transparency = 1;

        return;
    end;

    p8.Transparency = 0;
    p9.Transparency = 0;
    local Unit = v23.Unit;
    local Unit2 = v22:Cross(Unit).Unit;
    local Unit3 = v22.Unit;
    local v24 = v20:Dot(Unit2);
    local math_abs_ret = math.abs(v24);
    local math_max_ret = math.max(math_abs_ret, 0.01);
    local v25 = v20:Dot(Unit3);
    local math_abs_ret2 = math.abs(v25);
    local math_max_ret2 = math.max(math_abs_ret2, 0.01);
    p8.Size = Vector3.new(p10, math_max_ret, math_max_ret2);
    p8.CFrame = CFrame.fromMatrix((p6 + p5) / 2, Unit, Unit2, Unit3);
    local math_max_ret3 = math.max(math_abs_ret, 0.01);
    local v26 = v21:Dot(Unit3);
    local math_abs_ret3 = math.abs(v26);
    local math_max_ret4 = math.max(math_abs_ret3, 0.01);
    p9.Size = Vector3.new(p10, math_max_ret3, math_max_ret4);
    p9.CFrame = CFrame.fromMatrix((p6 + p7) / 2, -Unit, Unit2, -Unit3);
end;

local function _(p28, p29) -- Line: 57
    -- upvalues: Neutral (copy)
    local v30 = p28[p29];

    if v30 == nil then
        v30 = Neutral[p29];
    end;

    return v30;
end;

local function u52(p31, p32) -- Line: 65
    -- upvalues: Neutral (copy)
    local v33 = {};
    local eyeSize = p31.eyeSize;

    if eyeSize == nil then
        eyeSize = Neutral.eyeSize;
    end;

    local eyeOpen = p31.eyeOpen;

    if eyeOpen == nil then
        eyeOpen = Neutral.eyeOpen;
    end;

    local eyeTilt = p31.eyeTilt;

    if eyeTilt == nil then
        eyeTilt = Neutral.eyeTilt;
    end;

    local eyeLean = p31.eyeLean;

    if eyeLean == nil then
        eyeLean = Neutral.eyeLean;
    end;

    for _, v in pairs({ -1, 1 }) do
        local v34 = 0.17 * v;
        local v35 = 0.17 * eyeSize;
        local v36 = 0.15 * eyeSize * eyeOpen;
        table.insert(v33, {
            { v34 - v * v35 / 2, 0.07 - v36 / 2 + eyeTilt },
            { v34 + v * v35 / 2, 0.07 - v36 / 2 - eyeTilt * 0.5 },
            { v34 + v * eyeLean, 0.07 + v36 / 2 }
        });
    end;

    table.insert(v33, { { -0.045, -0.05 }, { 0.045, -0.05 }, { 0, 0.02 } });
    local mouthW = p31.mouthW;

    if mouthW == nil then
        mouthW = Neutral.mouthW;
    end;

    local mouthY = p31.mouthY;

    if mouthY == nil then
        mouthY = Neutral.mouthY;
    end;

    local u37 = -0.15 + mouthY;
    local curve = p31.curve;

    if curve == nil then
        curve = Neutral.curve;
    end;

    local open = p31.open;

    if open == nil then
        open = Neutral.open;
    end;

    local u38 = open + (p32 or 0);

    local function _(p39) -- Line: 77
        -- upvalues: mouthW (copy), u37 (copy), curve (copy), u38 (copy)
        local v40 = 2 * p39 / mouthW;

        return u37 + curve * v40 * v40 + u38 * 0.5 * (1 - 0.5 * v40 * v40);
    end;

    local function _(p41) -- Line: 81
        -- upvalues: mouthW (copy), u37 (copy), curve (copy), u38 (copy)
        local v42 = 2 * p41 / mouthW;

        return u37 + curve * v42 * v42 * 0.8 - u38 * 0.5 * (1 - 0.6 * v42 * v42);
    end;

    local math_min_ret = math.min(0.045, u38 * 0.45);

    for i = 0, 5 do
        local v43 = -mouthW / 2 + mouthW * i / 6;
        local v44 = -mouthW / 2 + mouthW * (i + 1) / 6;
        local v45 = 2 * v43 / mouthW;
        local v46 = u37 + curve * v45 * v45 + u38 * 0.5 * (1 - 0.5 * v45 * v45);
        local v47 = 2 * v44 / mouthW;
        local v48 = u37 + curve * v47 * v47 + u38 * 0.5 * (1 - 0.5 * v47 * v47);

        if i == 1 or i == 4 then
            v46 = v46 - math_min_ret;
            v48 = v48 - math_min_ret;
        end;

        local v49 = 2 * v43 / mouthW;
        local v50 = 2 * v44 / mouthW;
        local v51 = u37 + curve * v50 * v50 * 0.8 - u38 * 0.5 * (1 - 0.6 * v50 * v50);
        table.insert(v33, {
            { v43, v46 },
            { v44, v48 },
            { v44, v51 }
        });
        table.insert(v33, {
            { v43, v46 },
            { v44, v51 },
            { v43, u37 + curve * v49 * v49 * 0.8 - u38 * 0.5 * (1 - 0.6 * v49 * v49) }
        });
        local _ = i;
    end;

    return v33;
end;

local function _(p53, p54, p55, p56) -- Line: 100
    local math_max_ret = math.max(1 - (p55 / 0.5) ^ 2 - (p56 / 0.36) ^ 2, 0);
    local v57 = -0.5 * p54 * math.sqrt(math_max_ret) - 0.02 * p54;

    return (p53 * CFrame.new(p55 * p54, p56 * p54, v57)).Position;
end;

local function u73(p58, p59, p60) -- Line: 106
    -- upvalues: u52 (copy), u27 (copy)
    local CFrame2 = p58.Core.CFrame;
    local v61 = p58.Size * p58.Scale;

    for i, v in pairs((u52(p59, p60))) do
        local v62 = p58.Wedges[i * 2 - 1];
        local v63 = p58.Wedges[i * 2];

        if v62 and v63 then
            local v64 = v[1][1];
            local v65 = v[1][2];
            local math_max_ret = math.max(1 - (v64 / 0.5) ^ 2 - (v65 / 0.36) ^ 2, 0);
            local v66 = -0.5 * v61 * math.sqrt(math_max_ret) - 0.02 * v61;
            local Position = (CFrame2 * CFrame.new(v64 * v61, v65 * v61, v66)).Position;
            local v67 = v[2][1];
            local v68 = v[2][2];
            local math_max_ret2 = math.max(1 - (v67 / 0.5) ^ 2 - (v68 / 0.36) ^ 2, 0);
            local v69 = -0.5 * v61 * math.sqrt(math_max_ret2) - 0.02 * v61;
            local Position2 = (CFrame2 * CFrame.new(v67 * v61, v68 * v61, v69)).Position;
            local v70 = v[3][1];
            local v71 = v[3][2];
            local math_max_ret3 = math.max(1 - (v70 / 0.5) ^ 2 - (v71 / 0.36) ^ 2, 0);
            local v72 = -0.5 * v61 * math.sqrt(math_max_ret3) - 0.02 * v61;
            u27(Position, Position2, (CFrame2 * CFrame.new(v70 * v61, v71 * v61, v72)).Position, v62, v63, 0.06 * p58.Scale);
        end;
    end;
end;

local function u81(p74, p75, p76) -- Line: 117
    -- upvalues: Neutral (copy)
    local v77 = {};

    for i in pairs(Neutral) do
        local v78 = p74[i];

        if v78 == nil then
            v78 = Neutral[i];
        end;

        local v79 = p75[i];

        if v79 == nil then
            v79 = Neutral[i];
        end;

        local v80 = p74[i];

        if v80 == nil then
            v80 = Neutral[i];
        end;

        v77[i] = v78 + (v79 - v80) * p76;
    end;

    return v77;
end;

local function _(p82, p83, p84) -- Line: 125
    return p82 + (p83 - p82) * p84;
end;

local function u91(u85) -- Line: 129
    -- upvalues: u2 (copy), Neutral (copy)
    local v86 = u2[u85];

    if v86 then
        return v86;
    end;

    local v87 = u85.PrimaryPart or u85:WaitForChild("Core");
    local v88 = {};

    for i = 1, 30 do
        v88[i] = u85.Face:FindFirstChild("F" .. i);
        local _ = i;
    end;

    local Pivot = u85:GetPivot();
    local LookVector = Pivot.LookVector;
    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
    local v89 = Vector3_new_ret.Magnitude < 0.01 and Vector3.new(0, 0, -1) or Vector3_new_ret;
    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Value = CFrame.identity;
    local v90 = {
        Pitch = 0,
        ExprT0 = 0,
        ExprDur = 0,
        TalkUntil = 0,
        Dirty = true,
        Model = u85,
        Core = v87,
        Size = u85:GetAttribute("Size") or 3.5,
        Scale = u85:GetScale(),
        Wedges = v88,
        Pos = Pivot.Position,
        Rot = CFrame.lookAlong(Vector3.new(0, 0, 0), v89.Unit),
        HomeLook = v89.Unit
    };
    local math_clamp_ret = math.clamp(LookVector.Y, -1, 1);
    v90.Tilt = math.asin(math_clamp_ret);
    v90.Off = CFrameValue;
    v90.Expr = Neutral;
    v90.From = Neutral;
    v90.To = Neutral;
    u2[u85] = v90;
    u85.Destroying:Connect(function() -- Line: 168
        -- upvalues: u2 (ref), u85 (copy), CFrameValue (copy)
        u2[u85] = nil;
        CFrameValue:Destroy();
    end);

    return v90;
end;

local function _(p92, p93) -- Line: 175
    local v94 = p92.Core:FindFirstChild(p93);

    if v94 and (v94:IsA("Sound") and v94.SoundId ~= "") then
        v94:Play();
    end;
end;

local function _(u95, u96) -- Line: 182
    -- upvalues: TweenService (copy)
    u95.MoveToken = (u95.MoveToken or 0) + 1;
    local MoveToken = u95.MoveToken;
    task.spawn(function() -- Line: 185
        -- upvalues: u96 (copy), u95 (copy), MoveToken (copy), TweenService (ref)
        for _, v in pairs(u96) do
            if u95.MoveToken ~= MoveToken then
                return;
            end;

            local v97 = TweenService:Create(u95.Off, TweenInfo.new(v[2], Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Value = v[1]
            });
            v97:Play();
            v97.Completed:Wait();
        end;
    end);
end;

local u108 = {
    Hop = function(p98, p99) -- Line: 198, Name: Hop
        return {
            { CFrame.new(0, p99 * 0.28, 0), 0.16 },
            { CFrame.identity, 0.22 }
        };
    end,

    Nod = function(p100, p101) -- Line: 204, Name: Nod
        return {
            { CFrame.Angles(0.22, 0, 0), 0.12 },
            { CFrame.Angles(-0.05, 0, 0), 0.14 },
            { CFrame.identity, 0.18 }
        };
    end,

    Rock = function(p102, p103) -- Line: 211, Name: Rock
        return {
            { CFrame.Angles(0, 0, 0.16), 0.1 },
            { CFrame.Angles(0, 0, -0.14), 0.12 },
            { CFrame.Angles(0, 0, 0.08), 0.12 },
            { CFrame.identity, 0.16 }
        };
    end,

    Recoil = function(p104, p105) -- Line: 219, Name: Recoil
        return {
            { CFrame.new(0, 0, p105 * 0.12) * CFrame.Angles(-0.25, 0, 0), 0.12 },
            { CFrame.identity, 0.35 }
        };
    end,

    Shake = function(p106, p107) -- Line: 225, Name: Shake
        return {
            { CFrame.new(p107 * 0.04, 0, 0), 0.05 },
            { CFrame.new(-p107 * 0.04, 0, 0), 0.05 },
            { CFrame.new(p107 * 0.03, 0, 0), 0.05 },
            { CFrame.new(-p107 * 0.03, 0, 0), 0.05 },
            { CFrame.identity, 0.06 }
        };
    end
};
u1.Motions = u108;

function u1.SetExpression(p109, p110, p111) -- Line: 237
    -- upvalues: u91 (copy), u1 (copy), Neutral (copy), u81 (copy)
    local v112 = u91(p109);
    local v113 = u1.Expressions[p110] or Neutral;

    if v112.ExprDur > 0 then
        local From = v112.From;
        local To = v112.To;
        local v114 = (os.clock() - v112.ExprT0) / v112.ExprDur;
        v112.From = u81(From, To, (math.clamp(v114, 0, 1)));
    else
        v112.From = v112.Expr;
    end;

    v112.To = v113;
    v112.ExprT0 = os.clock();
    v112.ExprDur = p111 or 0.25;
    v112.Dirty = true;
end;

function u1.Move(p115, p116) -- Line: 251
    -- upvalues: u91 (copy), u108 (copy), TweenService (copy)
    local u117 = u91(p115);
    local v118 = u108[p116];

    if v118 then
        local u119 = v118(u117, u117.Size * u117.Scale);
        u117.MoveToken = (u117.MoveToken or 0) + 1;
        local MoveToken = u117.MoveToken;
        task.spawn(function() -- Line: 185
            -- upvalues: u119 (copy), u117 (copy), MoveToken (copy), TweenService (ref)
            for _, v in pairs(u119) do
                if u117.MoveToken ~= MoveToken then
                    return;
                end;

                local v120 = TweenService:Create(u117.Off, TweenInfo.new(v[2], Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Value = v[1]
                });
                v120:Play();
                v120.Completed:Wait();
            end;
        end);
    end;
end;

local u121 = {};

function u1.Act(u122, p123, p124, p125, p126) -- Line: 260
    -- upvalues: u91 (copy), u121 (copy), u1 (copy)
    if not u122 then
        return;
    end;

    local u127 = u91(u122);

    if u127.Hidden then
        return;
    end;

    u121[u122] = (u121[u122] or 0) + 1;
    local u128 = u121[u122];

    if p123 then
        u1.SetExpression(u122, p123, 0.2);
    end;

    if p124 then
        u1.Move(u122, p124);
    end;

    if p125 then
        local v129 = u127.Core:FindFirstChild(p125);

        if v129 and (v129:IsA("Sound") and v129.SoundId ~= "") then
            v129:Play();
        end;
    end;

    u127.TalkUntil = os.clock() + 0.5;
    task.delay(p126 or 2.4, function() -- Line: 280
        -- upvalues: u121 (ref), u122 (copy), u128 (copy), u127 (copy), u1 (ref)
        if u121[u122] == u128 and not u127.Hidden then
            u1.SetExpression(u122, "Neutral", 0.4);
        end;
    end);
end;

local function u141(p130) -- Line: 287
    -- upvalues: u2 (copy), u1 (copy), u81 (copy), u73 (copy)
    local os_clock_ret = os.clock();

    for i, v in pairs(u2) do
        if not v.Hidden then
            local v131 = not v.Static and v.WatchUntil;

            if v131 then
                if os_clock_ret < v.WatchUntil then
                    v131 = v.Target and v.Target.Parent;
                else
                    v131 = false;
                end;
            end;

            local v132 = v.Pos + v.HomeLook;
            local v133;

            if v131 then
                v132 = v.Target.Position;
                local v134 = v132 - v.Core.Position;
                local Y = v134.Y;
                local Magnitude = Vector3.new(v134.X, 0, v134.Z).Magnitude;
                local math_atan2_ret = math.atan2(Y, Magnitude);
                v133 = math.clamp(math_atan2_ret, -0.6, 0.7);
            else
                v133 = 0;
            end;

            local Unit = (Vector3.new(v132.X, v.Pos.Y, v132.Z) - v.Pos).Unit;
            local LookVector = v.Rot.LookVector;
            local v135 = LookVector:Dot(Unit);
            local math_clamp_ret = math.clamp(v135, -1, 1);
            local math_acos_ret = math.acos(math_clamp_ret);
            local v136 = math_acos_ret > 0.002 and true or math.abs(v.Pitch - v133) > 0.002;

            if v136 then
                local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), Unit);

                if u1.MaxRotation < math_acos_ret then
                    local v137 = LookVector:Cross(Unit);

                    if v137.Magnitude > 0.001 then
                        CFrame_lookAt_ret = v.Rot * CFrame.fromAxisAngle(v.Rot:VectorToObjectSpace(v137.Unit), u1.MaxRotation);
                    end;
                end;

                v.Rot = v.Rot:Lerp(CFrame_lookAt_ret, u1.LookSpeed);
                local Pitch = v.Pitch;
                v.Pitch = Pitch + (v133 - Pitch) * u1.LookSpeed;
            end;

            local v138 = v.Off.Value ~= CFrame.identity;
            local v139 = v.ExprDur > 0 and true or os_clock_ret < v.TalkUntil;

            if v136 or (v138 or (v139 or v.Dirty)) then
                v.Dirty = v139 or v138;
                i:PivotTo(CFrame.new(v.Pos) * v.Rot * CFrame.Angles(v.Tilt + v.Pitch, 0, 0) * v.Off.Value);
                local Expr = v.Expr;

                if v.ExprDur > 0 then
                    local math_clamp_ret2 = math.clamp((os_clock_ret - v.ExprT0) / v.ExprDur, 0, 1);
                    Expr = u81(v.From, v.To, 1 - (1 - math_clamp_ret2) ^ 2);

                    if math_clamp_ret2 >= 1 then
                        v.ExprDur = 0;
                        v.Expr = v.To;
                        Expr = v.To;
                    end;
                end;

                local v140;

                if os_clock_ret < v.TalkUntil then
                    local math_sin_ret = math.sin(os_clock_ret * 17);
                    v140 = math.abs(math_sin_ret) * 0.07;
                else
                    v140 = 0;
                end;

                u73(v, Expr, v140);
            end;
        end;
    end;
end;

function u1.Start(p142) -- Line: 343
    -- upvalues: u91 (copy), u1 (copy), u3 (ref), RunService (copy), u141 (copy)
    for _, child in pairs(p142:WaitForChild("Pumpkins"):GetChildren()) do
        local u143 = u91(child);

        if child:GetAttribute("Down") then
            u143.Hidden = true;
            u143.Saved = {};
        end;

        child:GetAttributeChangedSignal("Down"):Connect(function() -- Line: 350
            -- upvalues: u143 (copy), child (copy), u1 (ref)
            u143.DownTok = (u143.DownTok or 0) + 1;
            local DownTok = u143.DownTok;

            if child:GetAttribute("Down") then
                task.delay(8.5, function() -- Line: 359
                    -- upvalues: u143 (ref), DownTok (copy), child (ref)
                    if u143.DownTok == DownTok and (child:GetAttribute("Down") and not (u143.Hidden or u143.Swelling)) then
                        u143.Hidden = true;
                        u143.Saved = {};
                    end;
                end);

                return;
            end;

            if u143.Hidden then
                u1.Regrow(child);
            end;
        end);
    end;

    if not u3 then
        u3 = RunService.Heartbeat:Connect(u141);
    end;
end;

function u1.Stop() -- Line: 372
    -- upvalues: u3 (ref)
    if u3 then
        u3:Disconnect();
        u3 = nil;
    end;
end;

function u1.PoseAll(p144, p145) -- Line: 379
    -- upvalues: u73 (copy), u91 (copy), u1 (copy)
    for _, child in pairs(p144:WaitForChild("Pumpkins"):GetChildren()) do
        u73(u91(child), u1.Expressions[p145 or "Neutral"], 0);
    end;
end;

function u1.Watch(p146, p147) -- Line: 385
    -- upvalues: u91 (copy)
    local Track = p146:FindFirstChild("Track");

    if Track then
        Track = Track:FindFirstChild("Puck");
    end;

    local v148 = Track and Track.PrimaryPart or p146:FindFirstChild("Cylinder.017");

    for _, child in pairs(p146:WaitForChild("Pumpkins"):GetChildren()) do
        local v149 = u91(child);
        v149.Target = v148;
        v149.WatchUntil = os.clock() + p147;
    end;
end;

local function u154(u150) -- Line: 396
    -- upvalues: u91 (copy), u1 (copy), TweenService (copy)
    local u151 = u91(u150);

    if not u151.Hidden or u151.Growing then
        return;
    end;

    u151.Growing = true;

    for i, v in pairs(u151.Saved or {}) do
        if i.Parent then
            i.Transparency = v;
        end;
    end;

    u151.Saved = nil;
    u151.Expr = u1.Expressions.Dizzy;
    u151.ExprDur = 0;
    local Scale = u151.Scale;
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = Scale * 0.2;
    u150:ScaleTo(Scale * 0.2);
    NumberValue.Changed:Connect(function(p152) -- Line: 415
        -- upvalues: u150 (copy)
        u150:ScaleTo(p152);
    end);
    local v153 = TweenService:Create(NumberValue, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = Scale
    });
    v153:Play();
    v153.Completed:Connect(function() -- Line: 420
        -- upvalues: u150 (copy), Scale (copy), NumberValue (copy), u151 (copy), u1 (ref)
        u150:ScaleTo(Scale);
        NumberValue:Destroy();
        u151.Hidden = false;
        u151.Growing = false;
        u151.Dirty = true;
        u1.Act(u150, "Dizzy", "Rock", "Talk", 1.6);
    end);
end;

u1.Regrow = u154;

function u1.Explode(u155) -- Line: 431
    -- upvalues: u91 (copy), u121 (copy), u1 (copy), TweenService (copy), Debris (copy), u154 (copy)
    local u156 = u91(u155);

    if u156.Hidden or u156.Swelling then
        return;
    end;

    u121[u155] = (u121[u155] or 0) + 1;
    local Scale = u156.Scale;
    u156.Hidden = true;
    u156.MoveToken = (u156.MoveToken or 0) + 1;
    u156.Off.Value = CFrame.identity;
    local Position = u156.Core.Position;
    local _ = u156.Size * Scale;
    local v157 = {};
    local u158 = {};

    for _, descendant in pairs(u155:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant ~= u156.Core and (descendant.Name ~= "Hitbox" and descendant.Transparency < 1)) then
            v157[descendant] = descendant.Transparency;
            local v159;

            if u1.Split[descendant.Name] then
                local u160 = descendant:Clone();
                v159 = descendant;

                for _, child in pairs(u160:GetChildren()) do
                    if not (child:IsA("DataModelMesh") or child:IsA("SurfaceAppearance")) then
                        child:Destroy();
                    end;
                end;

                u160.Anchored = false;
                u160.CanCollide = true;
                u160.CanQuery = false;
                u160.CanTouch = false;
                pcall(function() -- Line: 460
                    -- upvalues: u160 (copy)
                    u160.CollisionGroup = "untouchable";
                end);
                u160.Parent = workspace;
                local v161 = v159.Position - Position;
                local v162 = v161.Magnitude <= 0.01 and Vector3.new(0, 1, 0) or v161.Unit;
                local v163 = math.random() * 2 - 1;
                local v164 = math.random() * 2 - 1;
                local Unit = (v162 + Vector3.new(v163, 0, v164) * 0.35).Unit;
                local v165 = 16 + math.random() * 12;
                local v166 = 20 + math.random() * 12;
                local v167;

                if u155:GetAttribute("Explodes") then
                    v165 = 38 + math.random() * 28;
                    v166 = 70 + math.random() * 38;
                    v167 = 14;
                else
                    v167 = 8;
                end;

                u160.AssemblyLinearVelocity = Unit * v165 + Vector3.new(0, v166, 0);
                local math_random_ret = math.random(-v167, v167);
                local math_random_ret2 = math.random(-v167, v167);
                u160.AssemblyAngularVelocity = Vector3.new(math_random_ret, math_random_ret2, math.random(-v167, v167));
                table.insert(u158, u160);
            else
                v159 = descendant;
            end;

            v159.Transparency = 1;
        end;
    end;

    u156.Saved = v157;

    for i, v in pairs({
        Chunks = 60,
        Fire = 30,
        Smoke = 22,
        Confetti = 110
    }) do
        local v168 = u156.Core:FindFirstChild(i);

        if v168 then
            v168:Emit(v);
        end;
    end;

    local InnerGlow = u156.Core:FindFirstChild("InnerGlow");

    if InnerGlow then
        InnerGlow.Brightness = 18;
        InnerGlow.Range = 45;
        TweenService:Create(InnerGlow, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Brightness = 0,
            Range = 9
        }):Play();
    end;

    local Boom = u156.Core:FindFirstChild("Boom");

    if Boom and (Boom:IsA("Sound") and Boom.SoundId ~= "") then
        Boom:Play();
    end;

    if shared.addshake and (workspace.CurrentCamera.CFrame.Position - Position).Magnitude < 160 then
        shared.addshake(0.9);
    end;

    task.delay(5, function() -- Line: 507
        -- upvalues: u158 (copy), TweenService (ref), Debris (ref)
        for _, v in pairs(u158) do
            TweenService:Create(v, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();
            Debris:AddItem(v, 1.05);
        end;
    end);
    task.delay(25, function() -- Line: 514
        -- upvalues: u156 (copy), u155 (copy), u154 (ref)
        if u156.Hidden and not u155:GetAttribute("Down") then
            u154(u155);
        end;
    end);
end;

function u1.React(p169, u170, p171) -- Line: 521
    -- upvalues: u1 (copy)
    local Pumpkins = p169:FindFirstChild("Pumpkins");

    if not Pumpkins then
        return;
    end;

    local Boomkin = Pumpkins:FindFirstChild("Boomkin");
    u1.Watch(p169, 3.5);
    task.delay(p171 or 0, function() -- Line: 529
        -- upvalues: u170 (copy), Boomkin (copy), u1 (ref)
        if u170 == "Perfect" and Boomkin then
            u1.Explode(Boomkin);
        end;
    end);
end;

return u1;