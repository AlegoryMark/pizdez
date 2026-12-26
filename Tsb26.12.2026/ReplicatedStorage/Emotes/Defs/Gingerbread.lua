-- ModuleScript: Gingerbread
-- Path: ReplicatedStorage/Emotes/Defs/Gingerbread

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local u1 = {
    EatTime = 1.4,
    MaxStacks = 5,
    WidthPerStack = 0.07,
    GrowTime = 0.45,
    HoldTime = 10,
    ShrinkTime = 5,
    RefitEvery = 0.2,
    Parts = { "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }
};
local u2 = {};

local function widen(p3, p4) -- Line: 18
    local Position = p3.Position;

    return p3.Rotation + Vector3.new(Position.X * p4, Position.Y, Position.Z * p4);
end;

local function fitJoint(p5, p6) -- Line: 23
    local v7;

    if p6.Part0 == nil then
        v7 = false;
    else
        v7 = p5.parts[p6.Part0] ~= nil;
    end;

    local v8;

    if p6.Part1 == nil then
        v8 = false;
    else
        v8 = p5.parts[p6.Part1] ~= nil;
    end;

    local v9 = p5.joints[p6];

    if not (v7 or v8) then
        if v9 then
            if p6.C0 == v9.w0 then
                p6.C0 = v9.c0;
            end;

            if p6.C1 == v9.w1 then
                p6.C1 = v9.c1;
            end;

            p5.joints[p6] = nil;
        end;

        return;
    end;

    if v9 then
        if p6.C0 ~= v9.w0 then
            v9.c0 = p6.C0;
        end;

        if p6.C1 ~= v9.w1 then
            v9.c1 = p6.C1;
        end;
    else
        v9 = {
            c0 = p6.C0,
            c1 = p6.C1
        };
        p5.joints[p6] = v9;
    end;

    local v10;

    if v7 then
        local c0 = v9.c0;
        local scale = p5.scale;
        local Position = c0.Position;
        v10 = c0.Rotation + Vector3.new(Position.X * scale, Position.Y, Position.Z * scale) or v9.c0;
    else
        v10 = v9.c0;
    end;

    p6.C0 = v10;
    local v11;

    if v8 then
        local c1 = v9.c1;
        local scale = p5.scale;
        local Position = c1.Position;
        v11 = c1.Rotation + Vector3.new(Position.X * scale, Position.Y, Position.Z * scale) or v9.c1;
    else
        v11 = v9.c1;
    end;

    p6.C1 = v11;
    local C1 = p6.C1;
    v9.w0 = p6.C0;
    v9.w1 = C1;
end;

local function fitJoints(p12, p13) -- Line: 55
    -- upvalues: fitJoint (copy)
    for _, descendant in p12:GetDescendants() do
        if descendant:IsA("JointInstance") then
            fitJoint(p13, descendant);
        end;
    end;
end;

local function applyWidth(p14, p15, p16) -- Line: 63
    -- upvalues: u1 (copy), fitJoints (copy)
    p15.level = p16;
    p15.scale = 1 + p16 * u1.WidthPerStack;

    for i, v in p15.parts do
        if i.Parent then
            i.Size = Vector3.new(v.X * p15.scale, v.Y, v.Z * p15.scale);
        end;
    end;

    fitJoints(p14, p15);
    local v17 = math.round(p16 * 100) / 100;

    if p14:GetAttribute("GingerbreadWidth") ~= v17 then
        p14:SetAttribute("GingerbreadWidth", v17);
    end;
end;

local function stop(p18, p19) -- Line: 78
    -- upvalues: u2 (copy)
    if u2[p18] ~= p19 then
        return;
    end;

    u2[p18] = nil;

    for _, v in p19.connections do
        v:Disconnect();
    end;
end;

local function restore(p20, p21) -- Line: 88
    -- upvalues: u2 (copy)
    if u2[p20] == p21 then
        u2[p20] = nil;

        for _, v in p21.connections do
            v:Disconnect();
        end;
    end;

    for i, v in p21.parts do
        if i.Parent then
            i.Size = v;
        end;
    end;

    for i, v in p21.joints do
        if i.Parent then
            if i.C0 == v.w0 then
                i.C0 = v.c0;
            end;

            if i.C1 == v.w1 then
                i.C1 = v.c1;
            end;
        end;
    end;

    p20:SetAttribute("GingerbreadWidth", nil);
end;

local function step(p22, p23) -- Line: 108
    -- upvalues: u1 (copy), fitJoints (copy), TweenService (copy), applyWidth (copy), restore (copy)
    local os_clock_ret = os.clock();
    local tween = p23.tween;

    if not tween and os_clock_ret - p23.lastEat >= u1.HoldTime then
        tween = {
            to = 0,
            from = p23.level,
            start = os_clock_ret,
            time = u1.ShrinkTime,
            style = Enum.EasingStyle.Sine,
            direction = Enum.EasingDirection.InOut
        };
        p23.tween = tween;
    end;

    if not tween then
        if os_clock_ret - p23.lastFit >= u1.RefitEvery then
            p23.lastFit = os_clock_ret;
            fitJoints(p22, p23);
        end;

        return;
    end;

    local math_clamp_ret = math.clamp((os_clock_ret - tween.start) / tween.time, 0, 1);
    local v24 = tween.from + (tween.to - tween.from) * TweenService:GetValue(math_clamp_ret, tween.style, tween.direction);

    if math_clamp_ret < 1 then
        applyWidth(p22, p23, v24);

        return;
    end;

    if tween.to <= 0 then
        restore(p22, p23);

        return;
    end;

    p23.tween = nil;
    applyWidth(p22, p23, tween.to);
end;

local function eat(u25) -- Line: 134
    -- upvalues: u2 (copy), u1 (copy), RunService (copy), step (copy)
    local v26 = u25:FindFirstChildOfClass("Humanoid");

    if not (v26 and (v26.Health > 0 and u25:IsDescendantOf(workspace))) then
        return;
    end;

    local u27 = u2[u25];

    if not u27 then
        u27 = {
            level = 0,
            scale = 1,
            lastEat = 0,
            lastFit = 0,
            parts = {},
            joints = {},
            connections = {}
        };

        for _, v in u1.Parts do
            local v28 = u25:FindFirstChild(v);

            if v28 and v28:IsA("BasePart") then
                u27.parts[v28] = v28.Size;
            end;
        end;

        u2[u25] = u27;
        table.insert(u27.connections, v26.Died:Connect(function() -- Line: 149
            -- upvalues: u25 (copy), u27 (ref), u2 (ref)
            local v29 = u25;
            local v30 = u27;

            if u2[v29] ~= v30 then
                return;
            end;

            u2[v29] = nil;

            for _, v in v30.connections do
                v:Disconnect();
            end;
        end));
        table.insert(u27.connections, u25.AncestryChanged:Connect(function() -- Line: 152
            -- upvalues: u25 (copy), u27 (ref), u2 (ref)
            if not u25:IsDescendantOf(workspace) then
                local v31 = u25;
                local v32 = u27;

                if u2[v31] ~= v32 then
                    return;
                end;

                u2[v31] = nil;

                for _, v in v32.connections do
                    v:Disconnect();
                end;
            end;
        end));
        table.insert(u27.connections, RunService.Heartbeat:Connect(function() -- Line: 157
            -- upvalues: step (ref), u25 (copy), u27 (ref)
            step(u25, u27);
        end));
    end;

    local os_clock_ret = os.clock();
    u27.lastEat = os_clock_ret;
    u27.tween = {
        from = u27.level,
        to = math.min(u27.level + 1, u1.MaxStacks),
        start = os_clock_ret,
        time = u1.GrowTime,
        style = Enum.EasingStyle.Back,
        direction = Enum.EasingDirection.Out
    };
end;

local function start(u33, u34, p35, u36, p37) -- Line: 166
    -- upvalues: eat (copy), RunService (copy), u1 (copy), Players (copy)
    local v38 = u33:FindFirstChild("Right Arm");

    if not v38 then
        return;
    end;

    u34.Priority = Enum.AnimationPriority.Action4;
    local u39 = p37.Cookie:Clone();
    u39.Name = "GingerbreadCookie";
    u39:SetAttribute("EmoteProperty", true);
    table.insert(p35, u39);
    local v40 = u39:FindFirstChildOfClass("Motor6D");
    v40:SetAttribute("EmoteProperty", true);
    table.insert(p35, v40);
    local v41 = nil;

    for _, child in u39:GetChildren() do
        if child:IsA("BasePart") and child.Name == "Handle" then
            v41 = child;
        end;
    end;

    v40.Part0 = v38;
    v40.Part1 = v41;
    u39:PivotTo(v38.CFrame * v40.C0 * v40.C1:Inverse());
    v40.Parent = v38;
    u39.Parent = u33;
    local u42 = false;

    local function finish() -- Line: 192
        -- upvalues: u42 (ref), u39 (copy), eat (ref), u33 (copy)
        if u42 then
            return;
        end;

        u42 = true;

        for _, descendant in u39:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Transparency = 1;
            end;
        end;

        eat(u33);
    end;

    table.insert(p35, RunService.Heartbeat:Connect(function() -- Line: 204
        -- upvalues: u36 (copy), u34 (copy), u1 (ref), finish (copy)
        if not (u36.interrupted or (not u34.IsPlaying or u34.TimePosition < u1.EatTime)) then
            finish();
        end;
    end));
    u34.Stopped:Once(function() -- Line: 209
        -- upvalues: u36 (copy), finish (copy)
        if not u36.interrupted then
            finish();
        end;
    end);
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(u33);

    if PlayerFromCharacter then
        game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter, {
            Type = "ReplicateEmoteVfx",
            vfxName = "Gingerbread",
            AnimSent = 86045983379695,
            Character = u33
        });
    end;
end;

return function(u43, u44, p45, p46, p47, p48, p49) -- Line: 226
    -- upvalues: start (copy)
    return {
        Animation = 86045983379695,
        Looped = false,
        HideWeapon = true,
        Stun = "Slowed",
        CanWalk = true,
        Sounds = { {
                SoundId = "rbxassetid://117968714305302",
                Volume = 1
            } },

        Startup = function(p50, p51, p52, p53, p54) -- Line: 237, Name: Startup
            -- upvalues: start (ref), u44 (copy), u43 (copy)
            start(u44, p51, p50, p54, u43.script.VFX.RealAssets.Gingerbread);
        end
    };
end;