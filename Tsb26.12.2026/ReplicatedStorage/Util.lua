-- ModuleScript: Util
-- Path: ReplicatedStorage/Util

-- Decompiled with Potassium's decompiler.

game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local u1 = {};
local u2 = {};
local u3 = {};
local Random_new_ret = Random.new(12312);

function u1.EmitParticlesAlt(p4: table, p5: userdata?) -- Line: 12
    for _, descendant in pairs(p5:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant:Emit(descendant:GetAttribute("EmitCount"), descendant:GetAttribute("EmitDelay"));
        end;
    end;
end;

function u1.AddToCoreLoop(p6, p7) -- Line: 23
    -- upvalues: u2 (copy)
    table.insert(u2, p7);
end;

function u1.FetchQuickPart(p8) -- Line: 27
    local Part = Instance.new("Part");
    Part.Anchored = false;
    Part.CanCollide = false;
    Part.Transparency = 1;
    Part.CanCollide = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.CanQuery = false;

    return Part;
end;

function u1.AddTempFunction(p9: table, p10: any, p11: boolean) -- Line: 39
    -- upvalues: u3 (copy)
    local v12 = {
        HasWarned = false,
        callback = p10,
        Creation = os.clock(),
        traceback = debug.traceback()
    } or {
        DONTWARN = true,
        callback = p10
    };
    table.insert(u3, v12);
end;

function u1.BindWithSpacing(p13, u14, u15, u16, u17) -- Line: 65
    -- upvalues: u1 (copy)
    local os_clock_ret = os.clock();
    local u18 = os_clock_ret;
    local u19 = false;
    u1:AddTempFunction(function() -- Line: 74
        -- upvalues: u18 (ref), u15 (copy), os_clock_ret (copy), u16 (copy), u14 (copy), u19 (ref), u17 (copy)
        local v20 = os.clock() - u18;

        if u15 < v20 then
            u18 = os.clock() + u15;
            local v21 = (os.clock() - os_clock_ret) / u16;
            local v22 = Lerp(1, 0, v21);
            u14((os.clock() - os_clock_ret) / u16, v20, v22, os.clock() - os_clock_ret);
        end;

        if not u19 and u16 < os.clock() - os_clock_ret then
            u19 = true;

            if u17 then
                u17((os.clock() - os_clock_ret) / u16, v20);
            end;

            return true;
        end;
    end);
end;

function u1.FadePointLightIn(p23: table, p24: userdata, p25: number) -- Line: 109
    -- upvalues: TweenService (copy)
    local Brightness = p24.Brightness;
    local Range = p24.Range;
    p24.Brightness = 0;
    p24.Range = 0;
    TweenService:Create(p24, TweenInfo.new(p25), {
        Brightness = Brightness,
        Range = Range
    }):Play();
end;

function u1.DisableAllVisuals(p26: table, p27: userdata) -- Line: 123
    for _, descendant in ipairs(p27:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("PointLight"))) then
            descendant.Enabled = false;
        end;
    end;
end;

function u1.EnabledAllVisuals(p28: table, p29: userdata) -- Line: 131
    for _, descendant in pairs(p29:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("PointLight"))) then
            descendant.Enabled = true;
        end;
    end;
end;

function u1.EmitAllParticles(p30: table, p31: userdata) -- Line: 139
    for _, descendant in ipairs(p31:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant:Emit(descendant.Rate);
        end;
    end;
end;

function u1.ScaleParticles(p32, p33, p34) -- Line: 149
    for _, descendant in pairs(p33:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v35 = descendant;
            local v36 = {};

            for i = 1, #descendant.Size.Keypoints do
                table.insert(v36, NumberSequenceKeypoint.new(v35.Size.Keypoints[i].Time, v35.Size.Keypoints[i].Value * p34, v35.Size.Keypoints[i].Envelope));
                local _ = i;
            end;

            v35.Speed = NumberRange.new(v35.Speed.Min * p34, v35.Speed.Max * p34);
            v35.Acceleration = v35.Acceleration * p34;
            v35.Size = NumberSequence.new(v36);
            table.clear(v36);
        end;
    end;
end;

function Lerp(p37, p38, p39)
    return p37 + (p38 - p37) * p39;
end;

function u1.Lerp(p40, p41, p42, p43) -- Line: 171
    return p41 + (p42 - p41) * p43;
end;

function u1.ReturnRandomAngle(p44) -- Line: 175
    -- upvalues: Random_new_ret (copy)
    return CFrame.Angles(Random_new_ret:NextNumber(-360, 360), Random_new_ret:NextNumber(-360, 360), Random_new_ret:NextNumber(-360, 360));
end;

function u1.ConvertNormalPosToCF(p45, p46, p47) -- Line: 179
    local UpVector = CFrame.lookAt(p47, p47 + p46).UpVector;
    local v48 = UpVector:Cross(p46);

    return CFrame.fromMatrix(p47, -v48, p46, UpVector);
end;

function u1.UnixConnection2(p49: table, u50: any, u51: function, u52: any, u53: function) -- Line: 199
    -- upvalues: u1 (copy)
    local u54 = false;
    local u55 = false;
    local u56 = tick();
    u1:AddTempFunction(function(p57) -- Line: 206
        -- upvalues: u54 (ref), u56 (copy), u50 (copy), u51 (copy), u52 (copy), u55 (ref), u53 (copy)
        u54 = u56 + u50 <= tick();

        if not (u51 and (u52 and u52() or u52 == nil)) or u54 then
            if not u55 then
                u55 = true;

                if u51 and u54 then
                    u51(1, p57, 0, u50);
                end;

                if u53 then
                    u53(1, p57, 0);
                end;

                return true;
            end;

            return;
        end;

        local v58 = (tick() - u56) / u50;
        u51(v58, p57, Lerp(1, 0, v58), tick() - u56);
    end);
end;

function u1.UnixConnection(p59: table, u60: number, u61: function, u62: any, u63: any) -- Line: 228
    -- upvalues: RunService (copy)
    local v64;

    if RunService:IsClient() then
        v64 = RunService.RenderStepped;
    else
        v64 = RunService.Heartbeat;
    end;

    local u65 = nil;
    local u66 = false;
    local os_clock_ret = os.clock();
    local u67 = false;
    u65 = v64:Connect(function(p68) -- Line: 235
        -- upvalues: u67 (ref), u66 (ref), os_clock_ret (copy), u60 (copy), u61 (copy), u62 (copy), u65 (ref), u63 (copy)
        if not u67 then
            u67 = true;
            u66 = os_clock_ret + u60 <= os.clock();

            if u61 and (u62 and u62() or u62 == nil) and not u66 then
                local v69 = (os.clock() - os_clock_ret) / u60;
                u61(v69, p68, Lerp(1, 0, v69), os.clock() - os_clock_ret);
            else
                u65:Disconnect();

                if u61 and u66 then
                    u61(1, p68, 0, u60);
                end;

                if u63 then
                    u63(1, p68, 0);
                end;
            end;

            u67 = false;
        end;
    end);

    return u65;
end;

function u1.UnixWithFrequency(p70, u71, u72, u73, u74) -- Line: 268
    -- upvalues: RunService (copy)
    local os_clock_ret = os.clock();
    local v75;

    if RunService:IsServer() then
        v75 = RunService.Heartbeat;
    else
        v75 = RunService.RenderStepped;
    end;

    local u76 = os_clock_ret;
    local u77 = nil;
    u77 = v75:Connect(function(p78) -- Line: 277
        -- upvalues: u76 (ref), u72 (copy), u73 (copy), os_clock_ret (copy), u71 (copy), u77 (ref), u74 (copy)
        local v79 = os.clock() - u76;

        if u72 < v79 then
            u76 = os.clock();
            u73((os.clock() - os_clock_ret) / u71, v79);
        end;

        if u77 and u71 < os.clock() - os_clock_ret then
            u77:Disconnect();
            u77 = nil;

            if u74 then
                u74(1, v79);
            end;
        end;
    end);
end;

local v80;

if RunService:IsServer() then
    v80 = RunService.Heartbeat;
else
    v80 = RunService.RenderStepped;
end;

v80:Connect(function(p81) -- Line: 306
    -- upvalues: u2 (copy), u3 (copy)
    for _, v in pairs(u2) do
        v(p81);
    end;

    for _, v in pairs(u3) do
        if v.callback(p81) then
            table.remove(u3, table.find(u3, v));
        end;
    end;
end);

return u1;