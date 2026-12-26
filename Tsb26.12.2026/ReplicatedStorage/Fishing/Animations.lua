-- ModuleScript: Animations
-- Path: ReplicatedStorage/Fishing/Animations

-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Config = require(script.Parent:WaitForChild("Config"));
local v1 = {};
local LocalPlayer = Players.LocalPlayer;
local u2 = {
    HoldIdle = true,
    StrugglingIdle = true
};
local u3 = {};
local u4 = nil;
local u5 = nil;

local function track(p6) -- Line: 15
    -- upvalues: Config (copy), LocalPlayer (copy), u4 (ref), u3 (copy), u5 (ref)
    local v7 = Config.Animations and Config.Animations[p6];
    local Character = LocalPlayer.Character;
    local v8;

    if Character then
        v8 = Character:FindFirstChildOfClass("Humanoid");
    else
        v8 = Character;
    end;

    if v8 then
        v8 = v8:FindFirstChildOfClass("Animator");
    end;

    if typeof(v7) ~= "string" or not v8 then
        return nil;
    end;

    if u4 ~= Character then
        table.clear(u3);
        u4 = Character;
        u5 = nil;
    end;

    if not u3[p6] then
        local Animation = Instance.new("Animation");
        Animation.AnimationId = v7;
        local success, result = pcall(v8.LoadAnimation, v8, Animation);

        if not success then
            return nil;
        end;

        u3[p6] = result;
    end;

    return u3[p6];
end;

function v1.preload() -- Line: 35
    -- upvalues: Config (copy), ContentProvider (copy)
    local v9 = {};

    for _, v in pairs(Config.Animations or {}) do
        if typeof(v) == "string" then
            local Animation = Instance.new("Animation");
            Animation.AnimationId = v;
            table.insert(v9, Animation);
        end;
    end;

    ContentProvider:PreloadAsync(v9);
end;

function v1.play(p10, p11, u12) -- Line: 47
    -- upvalues: track (copy)
    local v13 = track(p10);

    if not v13 then
        return false;
    end;

    local u14 = false;

    local function fire() -- Line: 51
        -- upvalues: u14 (ref), u12 (copy)
        if u14 or not u12 then
            return;
        end;

        u14 = true;
        u12();
    end;

    if p11 then
        local u15 = nil;
        u15 = v13:GetMarkerReachedSignal(p11):Connect(function() -- Line: 58
            -- upvalues: u15 (ref), u14 (ref), u12 (copy)
            u15:Disconnect();

            if not u14 then
                if not u12 then
                    return;
                end;

                u14 = true;
                u12();
            end;
        end);
    end;

    v13.Priority = Enum.AnimationPriority.Action2;
    v13.Looped = false;
    v13:Play(0.1);
    task.delay((v13.Length > 0 and v13.Length or 1.5) + 0.1, fire);

    return true;
end;

function v1.fade(p16, p17) -- Line: 70
    -- upvalues: u4 (ref), LocalPlayer (copy), u3 (copy)
    local v18;

    if u4 == LocalPlayer.Character then
        v18 = u3[p16];
    else
        v18 = false;
    end;

    if v18 and v18.IsPlaying then
        v18:Stop(p17);
    end;
end;

function v1.loop(p19) -- Line: 75
    -- upvalues: u3 (copy), u5 (ref), u4 (ref), LocalPlayer (copy), u2 (copy), track (copy), Config (copy)
    local v20;

    if p19 then
        v20 = u3[p19];
    else
        v20 = p19;
    end;

    if u5 == p19 and (p19 == nil or v20 and v20.IsPlaying) and u4 == LocalPlayer.Character then
        return;
    end;

    for i, v in u3 do
        if u2[i] and (i ~= p19 and v.IsPlaying) then
            v:Stop(0.25);
        end;
    end;

    u5 = p19;
    local v21;

    if p19 then
        v21 = track(p19);
    else
        v21 = p19;
    end;

    if v21 then
        v21.Priority = Enum.AnimationPriority.Action;
        v21.Looped = true;
        local FadeIn = Config.Animations.FadeIn;

        if not v21.IsPlaying then
            v21:Play(FadeIn and FadeIn[p19] or 0.25);
        end;
    end;
end;

function v1.stumble(p22, u23) -- Line: 91
    -- upvalues: LocalPlayer (copy), RunService (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    local v24;

    if Character then
        v24 = Character:FindFirstChild("RootAttachment");
    else
        v24 = Character;
    end;

    local v25;

    if Character then
        v25 = -(Character.CFrame.LookVector * Vector3.new(1, 0, 1));
    end;

    if not (v24 and (p22 > 0 and (u23 > 0 and v25.Magnitude > 0.001))) then
        return;
    end;

    local Unit = v25.Unit;
    local LinearVelocity = Instance.new("LinearVelocity");
    LinearVelocity.Name = "FishingStumble";
    LinearVelocity.Attachment0 = v24;
    LinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World;
    LinearVelocity.ForceLimitMode = Enum.ForceLimitMode.PerAxis;
    LinearVelocity.MaxAxesForce = Vector3.new(100000, 0, 100000);
    LinearVelocity.VectorVelocity = Vector3.new(0, 0, 0);
    LinearVelocity.Parent = Character;
    local u26 = p22 * 3.141592653589793 / (2 * u23);
    local os_clock_ret = os.clock();
    local u27 = nil;
    u27 = RunService.Heartbeat:Connect(function() -- Line: 108
        -- upvalues: os_clock_ret (copy), u23 (copy), LinearVelocity (copy), u27 (ref), Unit (ref), u26 (copy)
        local v28 = (os.clock() - os_clock_ret) / u23;

        if v28 < 1 and LinearVelocity.Parent then
            LinearVelocity.VectorVelocity = Unit * u26 * math.sin(3.141592653589793 * v28);

            return;
        end;

        u27:Disconnect();
        LinearVelocity:Destroy();
    end);
end;

return v1;