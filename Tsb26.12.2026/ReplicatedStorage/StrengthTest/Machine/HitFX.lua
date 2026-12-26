-- ModuleScript: HitFX
-- Path: ReplicatedStorage/StrengthTest/Machine/HitFX

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local u1 = {
    HitTypes = {
        Weak = {
            Power = 0.3,
            Color = Color3.fromRGB(150, 90, 255)
        },
        Regular = {
            Power = 0.6,
            Color = Color3.fromRGB(255, 140, 40)
        },
        Great = {
            Power = 0.85,
            Color = Color3.fromRGB(255, 215, 70)
        },
        Perfect = {
            Power = 1,
            Color = Color3.fromRGB(120, 255, 110)
        }
    },
    BellKick = 11,
    BellStiffness = 55,
    BellDamping = 1.4,
    Gravity = 170,
    PerfectSpeed = 1.45,
    PerfectFall = 1,
    PerfectHold = 0.05,
    StackColor = Color3.fromRGB(255, 25, 25),
    BellSnap = 0.35,
    StarColor = Color3.fromRGB(170, 60, 255),
    TickFillTime = 0.12,
    TickEmptyTime = 0.11,
    StarPopScale = 1.45
};
local u2 = {};

local function tween(p3, p4, p5, p6, p7) -- Line: 55
    -- upvalues: TweenService (copy)
    local v8 = TweenService:Create(p3, TweenInfo.new(p4, p6 or Enum.EasingStyle.Quad, p7 or Enum.EasingDirection.Out), p5);
    v8:Play();

    return v8;
end;

local u9 = {};

local function tickFills(p10) -- Line: 64
    local v11 = {};

    for _, v in ipairs({ "L", "R" }) do
        local v12 = p10:FindFirstChild("Fill" .. v);
        local v13 = p10:FindFirstChild("Base" .. v);

        if v12 and v13 then
            table.insert(v11, { v12, v13 });
        end;
    end;

    return v11;
end;

local function fillCFrame(p14, p15, p16) -- Line: 74
    local v17 = p15.Size.X - 0.08;
    local v18 = p14:GetAttribute("Inner") or 1;

    return p15.CFrame * CFrame.new(v18 * (v17 / 2 - p16 / 2), 0, -0.045), v17;
end;

function u1.FillTick(p19, p20, p21) -- Line: 80
    -- upvalues: u1 (copy), u9 (copy), tickFills (copy), TweenService (copy)
    local v22 = p21 or u1.TickFillTime;
    u9[p19] = (u9[p19] or 0) + 1;

    for _, v in ipairs((tickFills(p19))) do
        local v23 = v[1];
        local v24 = v[2];
        local v25 = v24.Size.X - 0.08;
        local v26 = v24.Size.X - 0.08;
        local v27 = v23:GetAttribute("Inner") or 1;
        local v28 = v24.CFrame * CFrame.new(v27 * (v26 / 2 - v25 / 2), 0, -0.045);

        if v23.Transparency >= 1 then
            v23.Size = Vector3.new(0.01, v23.Size.Y, v23.Size.Z);
            local v29 = v24.Size.X - 0.08;
            local v30 = v23:GetAttribute("Inner") or 1;
            v23.CFrame = v24.CFrame * CFrame.new(v30 * (v29 / 2 - 0.005), 0, -0.045);
        end;

        v23.Transparency = 0;
        v23.Color = Color3.new(1, 1, 1);
        local v31 = {
            Size = Vector3.new(v26, v23.Size.Y, v23.Size.Z),
            CFrame = v28
        };
        TweenService:Create(v23, TweenInfo.new(v22, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v31):Play();
        TweenService:Create(v23, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Color = p20
        }):Play();
    end;
end;

function u1.EmptyTick(u32, p33) -- Line: 97
    -- upvalues: u1 (copy), u9 (copy), tickFills (copy), TweenService (copy)
    local v34 = p33 or u1.TickEmptyTime;
    u9[u32] = (u9[u32] or 0) + 1;
    local u35 = u9[u32];

    for _, v in ipairs((tickFills(u32))) do
        local v36 = v[1];
        local v37 = v[2];
        local v38 = v37.Size.X - 0.08;
        local v39 = v36:GetAttribute("Inner") or 1;
        local v40 = v37.CFrame * CFrame.new(v39 * (v38 / 2 - 0.005), 0, -0.045);
        local v41 = {
            Size = Vector3.new(0.01, v36.Size.Y, v36.Size.Z),
            CFrame = v40
        };
        TweenService:Create(v36, TweenInfo.new(v34, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out), v41):Play();
    end;

    task.delay(v34, function() -- Line: 106
        -- upvalues: u9 (ref), u32 (copy), u35 (copy), tickFills (ref)
        if u9[u32] ~= u35 then
            return;
        end;

        for _, v in ipairs((tickFills(u32))) do
            v[1].Transparency = 1;
        end;
    end);
end;

local u42 = {};

function u1.PopStar(u43, p44, p45, p46, p47) -- Line: 115
    -- upvalues: u1 (copy), u42 (copy), TweenService (copy)
    local v48 = p45 or u1.StarPopScale;
    u42[u43] = (u42[u43] or 0) + 1;
    local u49 = u42[u43];
    local u50 = {};

    for _, child in ipairs(u43:GetChildren()) do
        if child:IsA("BasePart") and child.Name == "Facet" then
            table.insert(u50, child);
        end;
    end;

    for _, v in ipairs(u50) do
        v.Material = Enum.Material.Neon;

        if p47 == 0 then
            v.Color = p44;
        else
            v.Color = Color3.new(1, 1, 1);
            TweenService:Create(v, TweenInfo.new(p47 or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Color = p44
            }):Play();
        end;
    end;

    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = u43:GetScale();
    NumberValue.Changed:Connect(function(p51) -- Line: 134
        -- upvalues: u42 (ref), u43 (copy), u49 (copy)
        if u42[u43] == u49 then
            u43:ScaleTo(p51);
        end;
    end);
    local v52 = TweenService:Create(NumberValue, TweenInfo.new(0.14, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = v48
    });
    v52:Play();
    v52.Completed:Connect(function() -- Line: 138
        -- upvalues: u42 (ref), u43 (copy), u49 (copy), NumberValue (copy), TweenService (ref)
        if u42[u43] ~= u49 then
            NumberValue:Destroy();

            return;
        end;

        local v53 = TweenService:Create(NumberValue, TweenInfo.new(0.35, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Value = 1
        });
        v53:Play();
        v53.Completed:Connect(function() -- Line: 141
            -- upvalues: NumberValue (ref)
            NumberValue:Destroy();
        end);
    end);

    if p46 then
        return;
    end;

    task.delay(0.45, function() -- Line: 146
        -- upvalues: u42 (ref), u43 (copy), u49 (copy), u50 (copy), TweenService (ref)
        if u42[u43] ~= u49 then
            return;
        end;

        for _, v in ipairs(u50) do
            local v54 = v:GetAttribute("BaseColor") or v.Color;
            local v55 = TweenService:Create(v, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Color = v54
            });
            v55:Play();
            v55.Completed:Connect(function() -- Line: 151
                -- upvalues: u42 (ref), u43 (ref), u49 (ref), v (copy)
                if u42[u43] == u49 then
                    v.Material = Enum.Material.Metal;
                end;
            end);
        end;
    end);
end;

function u1.DimStar(u56, p57) -- Line: 158
    -- upvalues: u42 (copy), TweenService (copy)
    u42[u56] = (u42[u56] or 0) + 1;
    local u58 = u42[u56];

    for _, child in ipairs(u56:GetChildren()) do
        if child:IsA("BasePart") and child.Name == "Facet" then
            local v59 = {
                Color = child:GetAttribute("BaseColor") or child.Color
            };
            local v60 = TweenService:Create(child, TweenInfo.new(p57 or 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v59);
            v60:Play();
            v60.Completed:Connect(function() -- Line: 164
                -- upvalues: u42 (ref), u56 (copy), u58 (copy), child (copy)
                if u42[u56] == u58 then
                    child.Material = Enum.Material.Metal;
                end;
            end);
        end;
    end;

    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = u56:GetScale();
    NumberValue.Changed:Connect(function(p61) -- Line: 173
        -- upvalues: u42 (ref), u56 (copy), u58 (copy)
        if u42[u56] == u58 then
            u56:ScaleTo(p61);
        end;
    end);
    local v62 = TweenService:Create(NumberValue, TweenInfo.new(p57 or 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = 1
    });
    v62:Play();
    v62.Completed:Connect(function() -- Line: 179
        -- upvalues: NumberValue (copy)
        NumberValue:Destroy();
    end);
end;

local function find(p63, p64) -- Line: 185
    for _, descendant in ipairs(p63:GetDescendants()) do
        if descendant:GetAttribute("Role") == p64 then
            return descendant;
        end;
    end;
end;

local function collect(p65) -- Line: 191
    local v66 = {};

    if p65 then
        for _, child in ipairs(p65:GetChildren()) do
            local v67 = {
                Done = false,
                Model = child,
                Height = child:GetAttribute("Height") or 0,
                Release = child:GetAttribute("Release")
            };
            table.insert(v66, v67);
        end;

        table.sort(v66, function(p68, p69) -- Line: 197
            return p68.Height < p69.Height;
        end);
    end;

    return v66;
end;

local function getState(u70) -- Line: 202
    -- upvalues: u2 (copy), collect (copy), find (copy)
    local v71 = u2[u70];

    if v71 then
        return v71;
    end;

    local Bell = u70:WaitForChild("Bell");
    local Track = u70:WaitForChild("Track");
    local Puck = Track:WaitForChild("Puck");
    local Fill = Track:WaitForChild("Fill");
    local Scale = u70:FindFirstChild("Scale");
    local v72 = {
        Angle = 0,
        AngVel = 0,
        Roll = 0,
        RollVel = 0,
        Swinging = false,
        Token = 0,
        Rising = false,
        Bell = Bell,
        BellRest = Bell:GetPivot(),
        Glow = Bell:FindFirstChild("Glow"),
        Highlight = Bell:FindFirstChild("BellHighlight"),
        BellFX = Bell:FindFirstChild("BellFX", true),
        Puck = Puck,
        PuckRest = Puck:GetPivot(),
        PuckBody = Puck.PrimaryPart,
        Fill = Fill,
        FillSize = Fill.Size
    };
    local Channel = Track:FindFirstChild("Channel");
    local v73 = Fill.Position.Y - Fill.Size.Y / 2;

    if Channel then
        v73 = Channel.Position.Y - Channel.Size.Y / 2;
    end;

    v72.FillBase = Fill.CFrame.Rotation + Vector3.new(Fill.Position.X, v73, Fill.Position.Z);
    v72.PuckR = Puck.PrimaryPart.Size.Y / 2;
    local Rim = Bell:FindFirstChild("Rim");
    local v74;

    if Rim then
        v74 = Rim.Position.Y;
    else
        v74 = nil;
    end;

    v72.FillMax = v74;
    v72.Zones = Track:FindFirstChild("Zones");
    local v75;

    if Scale then
        v75 = Scale:FindFirstChild("Ticks");
    else
        v75 = Scale;
    end;

    v72.Ticks = collect(v75);

    if Scale then
        Scale = Scale:FindFirstChild("Stars");
    end;

    v72.Stars = collect(Scale);
    v72.Travel = u70:GetAttribute("TravelHeight") or 47;
    v72.Button = find(u70, "Button");
    v72.Ring = u70:FindFirstChild("ButtonRing");
    v72.Color = Color3.new(1, 1, 1);

    if v72.Button then
        v72.ButtonRest = v72.Button.CFrame;
    end;

    u2[u70] = v72;
    u70.Destroying:Connect(function() -- Line: 242
        -- upvalues: u2 (ref), u70 (copy)
        u2[u70] = nil;
    end);

    return v72;
end;

local function playSound(p76, p77) -- Line: 246
    if p76 then
        p76 = p76:FindFirstChild(p77, true);
    end;

    if p76 and (p76:IsA("Sound") and p76.SoundId ~= "") then
        p76:Play();
    end;
end;

local function run(p78, p79, p80, p81) -- Line: 251
    -- upvalues: RunService (copy)
    local v82 = 0;

    while v82 < p80 do
        if p78.Token ~= p79 then
            return false;
        end;

        v82 = v82 + RunService.Heartbeat:Wait();
        p81((math.min(v82 / p80, 1)));
    end;

    return true;
end;

local function updateScale(p83, p84) -- Line: 262
    -- upvalues: u1 (copy)
    for i, v in ipairs(p83.Ticks) do
        if p83.Rising and (v.Height <= p84 and not v.Done) then
            v.Done = true;
            local v85;

            if p83.Perfect and i == #p83.Ticks then
                v85 = u1.TickFillTime / 1.1;
            else
                v85 = nil;
            end;

            u1.FillTick(v.Model, p83.Color, v85);
        elseif p84 < (v.Release or v.Height - 0.05) and v.Done then
            v.Done = false;
            u1.EmptyTick(v.Model);
        end;
    end;

    for _, v in ipairs(p83.Stars) do
        if p83.Rising and (v.Height <= p84 and not v.Done) then
            v.Done = true;
            u1.PopStar(v.Model, u1.StarColor, nil, true);
        elseif p84 < v.Height - 0.05 and v.Done then
            v.Done = false;
            u1.DimStar(v.Model);
        end;
    end;
end;

local function setHeight(p86, p87) -- Line: 287
    -- upvalues: updateScale (copy)
    p86.Puck:PivotTo(p86.PuckRest * CFrame.new(0, p87, 0));
    local math_max_ret = math.max(p86.PuckRest.Position.Y + p87 - p86.PuckR - p86.FillBase.Position.Y, 0.05);

    if p86.FillFull and p86.FillMax then
        math_max_ret = math.max(math_max_ret, p86.FillMax - p86.FillBase.Position.Y);
    end;

    p86.Fill.Size = Vector3.new(p86.FillSize.X, math_max_ret, p86.FillSize.Z);
    p86.Fill.CFrame = p86.FillBase * CFrame.new(0, math_max_ret / 2, 0);
    updateScale(p86, p87);
end;

local function zoneAt(p88) -- Line: 298
    return p88 >= 0.9 and "Perfect" or (p88 >= 0.65 and "Great" or (p88 >= 0.35 and "Regular" or "Weak"));
end;

local function flashZone(p89, p90) -- Line: 303
    -- upvalues: TweenService (copy)
    if not p89.Zones then
        return;
    end;

    for _, child in ipairs(p89.Zones:GetChildren()) do
        if child:GetAttribute("Zone") == p90 then
            child.Transparency = 0;
            TweenService:Create(child, TweenInfo.new(0.8, Enum.EasingStyle.Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 0.45
            }):Play();
        end;
    end;
end;

local function kickBell(u91, p92, p93) -- Line: 313
    -- upvalues: RunService (copy), u1 (copy)
    u91.AngVel = u91.AngVel + p92;
    u91.RollVel = u91.RollVel + (p93 or 0);

    if u91.Swinging then
        return;
    end;

    u91.Swinging = true;
    local u94 = nil;
    u94 = RunService.Heartbeat:Connect(function(p95) -- Line: 319
        -- upvalues: u1 (ref), u91 (copy), u94 (ref)
        local v96 = math.min(p95, 0.05) / 4;

        for i = 1, 4 do
            local v97 = -u1.BellStiffness * math.sin(u91.Angle) - u1.BellDamping * u91.AngVel;
            u91.AngVel = u91.AngVel + v97 * v96;
            u91.Angle = u91.Angle + u91.AngVel * v96;

            if u91.Angle < -0.06 then
                u91.Angle = -0.06;
                u91.AngVel = -u91.AngVel * 0.35;
            end;

            if u91.Angle > 1.25 then
                u91.Angle = 1.25;
                u91.AngVel = -u91.AngVel * 0.3;
            end;

            u91.RollVel = u91.RollVel + (-90 * u91.Roll - 3 * u91.RollVel) * v96;
            u91.Roll = u91.Roll + u91.RollVel * v96;
            local _ = i;
        end;

        u91.Bell:PivotTo(u91.BellRest * CFrame.Angles(u91.Angle, 0, u91.Roll));

        if math.abs(u91.Angle) < 0.002 and (math.abs(u91.AngVel) < 0.02 and (math.abs(u91.Roll) < 0.002 and math.abs(u91.RollVel) < 0.02)) then
            u91.Angle = 0;
            u91.AngVel = 0;
            u91.Roll = 0;
            u91.RollVel = 0;
            u91.Bell:PivotTo(u91.BellRest);
            u91.Swinging = false;
            u94:Disconnect();
        end;
    end);
end;

local function shockwave(u98, u99, p100) -- Line: 342
    -- upvalues: TweenService (copy), Debris (copy)
    task.delay(p100 or 0, function() -- Line: 343
        -- upvalues: u98 (copy), u99 (copy), TweenService (ref), Debris (ref)
        local Glow = u98.Glow;

        if not Glow then
            return;
        end;

        local Part = Instance.new("Part");
        Part.Shape = Enum.PartType.Cylinder;
        Part.Material = Enum.Material.Neon;
        Part.Color = u99;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Size = Vector3.new(0.05, 7, 7);
        Part.CFrame = Glow.CFrame * CFrame.new(0.9, 0, 0);
        Part.Transparency = 0.25;
        Part.Parent = workspace;
        TweenService:Create(Part, TweenInfo.new(0.5, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = Vector3.new(0.05, 24, 24),
            Transparency = 1
        }):Play();
        Debris:AddItem(Part, 0.6);
    end);
end;

local function pressButton(p101, p102, p103) -- Line: 360
    -- upvalues: TweenService (copy)
    if p101.Button and p101.ButtonRest then
        p101.Button.CFrame = p101.ButtonRest * CFrame.new(0, -0.3, 0);
        local v104 = {
            CFrame = p101.ButtonRest
        };
        TweenService:Create(p101.Button, TweenInfo.new(0.35, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v104):Play();
    end;

    if p101.Ring then
        p101.Ring.Color = p102;
        p101.Ring.Transparency = 0;
        TweenService:Create(p101.Ring, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 0.35
        }):Play();
        local RingLight = p101.Ring:FindFirstChild("RingLight");

        if RingLight then
            RingLight.Color = p102;
            RingLight.Brightness = 4;
            TweenService:Create(RingLight, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0.6
            }):Play();
        end;

        local Sparks = p101.Ring:FindFirstChild("Sparks", true);

        if Sparks then
            Sparks:Emit((math.floor(8 + 22 * p103)));
        end;

        local Ring = p101.Ring;

        if Ring then
            Ring = Ring:FindFirstChild("Slam", true);
        end;

        if Ring and (Ring:IsA("Sound") and Ring.SoundId ~= "") then
            Ring:Play();
        end;
    end;
end;

local function flip(p105, p106) -- Line: 381
    p105.RollSign = -(p105.RollSign or 1);

    return p105.RollSign * p106;
end;

local function bellImpact(u107, p108) -- Line: 386
    -- upvalues: u1 (copy), RunService (copy)
    u107.Angle = math.max(u107.Angle, u1.BellSnap);
    u107.Bell:PivotTo(u107.BellRest * CFrame.Angles(u107.Angle, 0, u107.Roll));
    local BellKick = u1.BellKick;
    local v109 = 0.8 + math.random() * 1.4;
    u107.RollSign = -(u107.RollSign or 1);
    local v110 = u107.RollSign * v109;
    u107.AngVel = u107.AngVel + BellKick;
    u107.RollVel = u107.RollVel + (v110 or 0);

    if not u107.Swinging then
        u107.Swinging = true;
        local u111 = nil;
        u111 = RunService.Heartbeat:Connect(function(p112) -- Line: 319
            -- upvalues: u1 (ref), u107 (copy), u111 (ref)
            local v113 = math.min(p112, 0.05) / 4;

            for i = 1, 4 do
                local v114 = -u1.BellStiffness * math.sin(u107.Angle) - u1.BellDamping * u107.AngVel;
                u107.AngVel = u107.AngVel + v114 * v113;
                u107.Angle = u107.Angle + u107.AngVel * v113;

                if u107.Angle < -0.06 then
                    u107.Angle = -0.06;
                    u107.AngVel = -u107.AngVel * 0.35;
                end;

                if u107.Angle > 1.25 then
                    u107.Angle = 1.25;
                    u107.AngVel = -u107.AngVel * 0.3;
                end;

                u107.RollVel = u107.RollVel + (-90 * u107.Roll - 3 * u107.RollVel) * v113;
                u107.Roll = u107.Roll + u107.RollVel * v113;
                local _ = i;
            end;

            u107.Bell:PivotTo(u107.BellRest * CFrame.Angles(u107.Angle, 0, u107.Roll));

            if math.abs(u107.Angle) < 0.002 and (math.abs(u107.AngVel) < 0.02 and (math.abs(u107.Roll) < 0.002 and math.abs(u107.RollVel) < 0.02)) then
                u107.Angle = 0;
                u107.AngVel = 0;
                u107.Roll = 0;
                u107.RollVel = 0;
                u107.Bell:PivotTo(u107.BellRest);
                u107.Swinging = false;
                u111:Disconnect();
            end;
        end);
    end;

    for _, v in ipairs(u107.Stars) do
        if v.Done then
            u1.PopStar(v.Model, u1.StackColor, 1.3, true, 0);
        end;
    end;

    local Bell = u107.Bell;

    if Bell then
        Bell = Bell:FindFirstChild("BellRing", true);
    end;

    if Bell and (Bell:IsA("Sound") and Bell.SoundId ~= "") then
        Bell:Play();
    end;
end;

function u1.Play(p115, u116, p117, u118, u119, u120) -- Line: 398
    -- upvalues: u1 (copy), getState (copy), pressButton (copy), RunService (copy), setHeight (copy), bellImpact (copy), flashZone (copy), kickBell (copy), TweenService (copy)
    local v121 = u1.HitTypes[u116] or u1.HitTypes.Regular;
    local math_clamp_ret = math.clamp(p117 or v121.Power, 0, 1);
    local u122 = u116 == "Perfect" and true or math_clamp_ret >= 1;
    local u123 = u122 and 1 or math_clamp_ret;
    local u124 = getState(p115);
    u124.Token = u124.Token + 1;
    local Token = u124.Token;
    local Color = v121.Color;
    u124.Color = Color;
    u124.Rising = true;
    u124.Perfect = u122;
    task.spawn(function() -- Line: 413
        -- upvalues: pressButton (ref), u124 (copy), Color (copy), u123 (ref), u1 (ref), u122 (copy), Token (copy), RunService (ref), u119 (copy), setHeight (ref), bellImpact (ref), flashZone (ref), u118 (copy), u116 (copy), kickBell (ref), u120 (copy), TweenService (ref)
        pressButton(u124, Color, u123);
        local Core = u124.Puck:FindFirstChild("Core");

        if Core then
            Core.Color = Color;
        end;

        local v125 = u124.PuckBody and u124.PuckBody:FindFirstChild("Trail");

        if v125 then
            v125.Color = ColorSequence.new(Color3.new(1, 1, 1), Color);
            v125.Enabled = true;
        end;

        local v126 = u124.PuckBody and u124.PuckBody:FindFirstChild("PuckLight");

        if v126 then
            v126.Color = Color;
            v126.Brightness = 3;
        end;

        u124.Fill.Color = Color;
        u124.Fill.Transparency = 0;
        local PuckBody = u124.PuckBody;

        if PuckBody then
            PuckBody = PuckBody:FindFirstChild("Whoosh", true);
        end;

        if PuckBody and (PuckBody:IsA("Sound") and PuckBody.SoundId ~= "") then
            PuckBody:Play();
        end;

        local Gravity = u1.Gravity;
        local Travel = u124.Travel;
        local v127 = Travel * u123;

        if u122 then
            v127 = Travel * 1.15;
        end;

        local math_sqrt_ret = math.sqrt(2 * Gravity * v127);
        local v128 = nil;
        local v129 = nil;
        local v130 = nil;
        local v131 = 0;
        local v132 = 0;
        local v133 = nil;
        local v134 = nil;

        while u124.Token == Token do
            local v135 = RunService.Heartbeat:Wait();
            local math_min_ret = math.min(v135, 0.03333333333333333);

            if u122 then
                if v128 then
                    math_min_ret = math_min_ret / u1.PerfectFall;
                else
                    math_min_ret = math_min_ret * u1.PerfectSpeed;
                end;
            end;

            if v131 > 0 then
                v131 = v131 - math_min_ret;
                math_min_ret = 0;
            end;

            math_sqrt_ret = math_sqrt_ret - Gravity * math_min_ret;
            v132 = v132 + math_sqrt_ret * math_min_ret;

            if u119 and (not v133 and math_sqrt_ret > 0) then
                local v136 = math_sqrt_ret * math_sqrt_ret / (2 * Gravity);
                local v137 = math_sqrt_ret / Gravity;
                local v138;

                if u122 then
                    v136 = Travel - v132;
                    v137 = v136 / math_sqrt_ret;
                    v138 = 0.1;
                else
                    v138 = 0.3;
                end;

                if v137 <= v138 then
                    local task_spawn = task.spawn;
                    local Position = u124.PuckBody.Position;
                    local math_max_ret = math.max(v136, 0);
                    task_spawn(u119, Position + Vector3.new(0, math_max_ret, 0));
                    v133 = true;
                end;
            end;

            if u122 and (not v128 and Travel <= v132) then
                v128 = true;
                math_sqrt_ret = 0;
                v131 = u1.PerfectHold;
                u124.FillFull = true;
                setHeight(u124, Travel);
                bellImpact(u124, Color);
                flashZone(u124, "Perfect");

                if u118 then
                    task.spawn(u118);
                    v132 = Travel;
                else
                    v132 = Travel;
                end;
            end;

            if not v129 and math_sqrt_ret <= 0 then
                v129 = true;

                if not u122 then
                    local v139 = u123;
                    flashZone(u124, v139 >= 0.9 and "Perfect" or (v139 >= 0.65 and "Great" or (v139 >= 0.35 and "Regular" or "Weak")));

                    if u116 == "Great" and math.random() < 0.7 then
                        local math_clamp_ret2 = math.clamp((v132 / Travel - 0.6) / 0.35, 0, 1);
                        local task_delay = task.delay;
                        local v140 = math.random() * 0.15;
                        local v141 = (0.15 + math.random() * 0.3) * math_clamp_ret2;
                        local v142 = u124;
                        local v143 = 0.1 + math.random() * 0.15;
                        v142.RollSign = -(v142.RollSign or 1);
                        task_delay(v140, kickBell, u124, v141, v142.RollSign * v143);
                    end;
                end;
            end;

            if math_sqrt_ret < 0 and not v130 then
                v130 = true;
                u124.Rising = false;
                u124.FillFull = false;

                if v125 then
                    v125.Enabled = false;
                end;
            end;

            if v132 <= 0 and math_sqrt_ret < 0 then
                v132 = 0;

                if u120 and not v134 then
                    task.spawn(u120);
                    v134 = true;
                end;

                math_sqrt_ret = -math_sqrt_ret * 0.32;

                if math_sqrt_ret < 6 then
                    setHeight(u124, 0);
                    TweenService:Create(u124.Fill, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();

                    if v126 then
                        TweenService:Create(v126, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Brightness = 0
                        }):Play();
                    end;

                    return;
                end;
            end;

            setHeight(u124, v132);
        end;
    end);
end;

function u1.StartIdle(p144) -- Line: 533
    -- upvalues: getState (copy), RunService (copy)
    local v145 = getState(p144);
    local u146 = {};

    for _, descendant in ipairs(p144:GetDescendants()) do
        if descendant:GetAttribute("Role") == "Lantern" then
            local v147 = descendant:FindFirstChildOfClass("PointLight");

            if v147 then
                table.insert(u146, v147);
            end;
        end;
    end;

    local u148 = {};

    if v145.Zones then
        for _, child in ipairs(v145.Zones:GetChildren()) do
            if child:GetAttribute("Zone") == "Perfect" then
                table.insert(u148, child);
            end;
        end;
    end;

    local u149 = 0;
    local u152 = RunService.Heartbeat:Connect(function(p150) -- Line: 549
        -- upvalues: u149 (ref), u148 (copy), u146 (copy)
        u149 = u149 + p150;
        local v151 = (math.sin(u149 * 3) * 0.5 + 0.5) * 0.3 + 0.25;

        for _, v in ipairs(u148) do
            v.Transparency = v151;
        end;

        for i, v in ipairs(u146) do
            v.Brightness = math.sin(u149 * 9 + i * 2) * 0.25 + 1.1 + (math.random() - 0.5) * 0.15;
        end;
    end);

    return function() -- Line: 557
        -- upvalues: u152 (copy)
        u152:Disconnect();
    end;
end;

return u1;