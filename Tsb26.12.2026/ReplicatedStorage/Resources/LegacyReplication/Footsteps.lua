-- LocalScript: Footsteps
-- Path: ReplicatedStorage/Resources/LegacyReplication/Footsteps

-- Decompiled with Potassium's decompiler.

local Value = script:WaitForChild("playa").Value;
game:GetService("TweenService");
local Humanoid = Value:WaitForChild("Humanoid", 1);
local HumanoidRootPart = Value:WaitForChild("HumanoidRootPart", 1);
local u1 = game.Players.LocalPlayer.Name == Value.Name;

local function u2() -- Line: 13
    return Random.new():NextNumber(-0.075, 0.075);
end;

tick();

local function u4(p3) -- Line: 18
    local Sound = Instance.new("Sound");
    Sound.SoundGroup = game:GetService("SoundService").Sounds;
    Sound.Played:connect(function() -- Line: 22
        -- upvalues: Sound (copy)
        Sound.Ended:connect(function() -- Line: 23
            -- upvalues: Sound (ref)
            game:GetService("Debris"):AddItem(Sound, 0);
        end);
    end);

    for i, v in pairs(p3) do
        Sound[i] = v;
    end;

    return Sound;
end;

local Random_new_ret = Random.new();

local function _(p5, p6, p7) -- Line: 35
    -- upvalues: Random_new_ret (copy)
    local v8;

    if p6 or not p5 then
        v8 = p5;
        p5 = p6;
    else
        v8 = 1;
    end;

    if not (p5 or v8) then
        v8 = 0;
        p5 = 1;
    end;

    if p7 then
        return Random_new_ret:NextInteger(v8, p5);
    end;

    return Random_new_ret:NextNumber(v8, p5);
end;

local u9 = false;

local function _(...) -- Line: 53
    -- upvalues: u9 (ref), Humanoid (copy), u2 (copy)
    local v10 = ({ ... })[1];
    u9 = true;

    for i = 1, v10.times do
        local v11 = game:service("TweenService");
        local TweenInfo_new_ret = TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local v12 = {};
        local v13 = Random.new():NextNumber(-0.075, 0.075);
        local v14 = Random.new():NextNumber(-0.075, 0.075);
        v12.CameraOffset = Vector3.new(v13, v14, u2());
        v11:Create(Humanoid, TweenInfo_new_ret, v12):Play();
        wait();
        local _ = i;
    end;

    game:service("TweenService"):Create(Humanoid, TweenInfo.new(0.03, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        CameraOffset = Vector3.new()
    }):Play();
    spawn(function() -- Line: 68
        -- upvalues: u9 (ref)
        wait(0.03);
        u9 = false;
    end);
end;

local u15 = {
    [Enum.Material.Grass] = {
        volume = 0.16,
        add = 0.8,
        default = 1,
        id = { 7456850767, 7456850856, 7456850976 }
    },
    [Enum.Material.LeafyGrass] = {
        volume = 0.1,
        add = 0.8,
        default = 1,
        id = { 7455224448, 7455224380, 7455224324 }
    },
    [Enum.Material.Mud] = {
        volume = 0.12,
        add = 0.8,
        default = 1,
        id = { 7807902004, 7807902091, 7807902210 }
    },
    [Enum.Material.WoodPlanks] = {
        volume = 0.2,
        default = 0.9,
        add = 1,
        id = { 7278039716, 7278039763, 7278039806 }
    },
    [Enum.Material.Slate] = {
        volume = 0.12,
        default = 1,
        add = 1,
        id = { 7455224144, 7455246815, 7455224490 }
    },
    [Enum.Material.Sand] = {
        volume = 0.75,
        default = 0.7,
        add = 0.9,
        id = { 7278083537, 7278083583, 7278083623 }
    },
    [Enum.Material.Ground] = {
        volume = 0.3,
        default = 0.7,
        add = 0.9,
        id = { 6540746817, 549000724, 6441160246 }
    }
};
u15[Enum.Material.Wood] = u15[Enum.Material.WoodPlanks];
u15[Enum.Material.Concrete] = u15[Enum.Material.Slate];
u15[Enum.Material.SmoothPlastic] = u15[Enum.Material.Slate];
u15[Enum.Material.Pavement] = u15[Enum.Material.Slate];
u15[Enum.Material.Rock] = u15[Enum.Material.Slate];
u15[Enum.Material.Plastic] = u15[Enum.Material.Slate];
local u16 = 0;
local u17 = {};
local u18 = 0;
local u19 = 0;
local u20 = {};
local u21 = {};
local u22 = {
    ["16515503507"] = 1,
    ["16515520431"] = 2,
    ["16515448089"] = 3,
    ["16552234590"] = 4
};
local u23 = {
    ["17889458563"] = 1,
    ["17889461810"] = 2,
    ["17889471098"] = 3,
    ["17889290569"] = 4
};
local u24 = 0;
local u25 = {};
local u26 = { "79741533269101", "7815618175", "131585091153240" };

local function u29(p27) -- Line: 172
    -- upvalues: u15 (copy), Humanoid (copy), u18 (ref), u4 (copy), HumanoidRootPart (copy)
    local v28 = rawget(u15, Humanoid.FloorMaterial);

    if v28 then
        u18 = tick();
        u4({
            RollOffMaxDistance = 40,
            Volume = v28.volume,
            PlaybackSpeed = p27,
            SoundId = "rbxassetid://" .. v28.id[math.random(#v28.id)],
            Parent = HumanoidRootPart
        }):Play();
    end;
end;

local ChristmasShop = game.ReplicatedStorage:FindFirstChild("ChristmasShop");

if ChristmasShop then
    ChristmasShop = require(ChristmasShop.Config).Carry;
end;

local u30;

if ChristmasShop then
    u30 = ChristmasShop.Walk:match("%d+");
else
    u30 = ChristmasShop;
end;

local u31 = nil;

local function u40(p32) -- Line: 191
    -- upvalues: u31 (ref), Value (copy), ChristmasShop (copy), u19 (ref), HumanoidRootPart (copy), u29 (copy)
    local v33 = {};
    u31 = v33;
    task.wait();
    local v34;

    if p32.Length > 0 then
        v34 = p32.TimePosition / p32.Length or 0;
    else
        v34 = 0;
    end;

    while u31 == v33 and (p32.IsPlaying and Value.Parent) do
        task.wait();
        local v35;

        if p32.Length > 0 then
            v35 = p32.TimePosition / p32.Length;
            local v36 = p32.Speed < 0;
            local v37;

            if v36 then
                v37 = (v34 - v35) % 1;
            else
                v37 = (v35 - v34) % 1;
            end;

            if v37 < 0.3 then
                local v38;

                if v36 then
                    v38 = ChristmasShop.LandBack;
                else
                    v38 = ChristmasShop.Land;
                end;

                for _, v in v38 do
                    local v39;

                    if v36 then
                        v39 = (v34 - v) % 1;
                    else
                        v39 = (v - v34) % 1;
                    end;

                    if v39 > 0 and (v39 <= v37 and (tick() - u19 > 0.125 and (HumanoidRootPart.Position - workspace.CurrentCamera.CFrame.Position).magnitude <= 50)) then
                        u19 = tick();
                        u29(1);
                    end;
                end;
            end;
        else
            v35 = v34;
        end;

        v34 = v35;
    end;
end;

Humanoid.AnimationPlayed:connect(function(p41) -- Line: 216
    -- upvalues: ChristmasShop (copy), u30 (copy), u40 (copy), u22 (copy), Value (copy), u20 (copy), u21 (copy), u23 (copy), u24 (ref), u1 (ref), u26 (copy), u17 (copy), u25 (copy), u16 (ref), u19 (ref), HumanoidRootPart (copy), u29 (copy)
    local Animation = p41.Animation;

    if not Animation then
        return;
    end;

    local u42 = Animation.AnimationId:match("[/=](%d+)");

    if ChristmasShop and u42 == u30 then
        task.spawn(u40, p41);

        return;
    end;

    local u43 = u22[u42];
    local v44;

    if u43 then
        v44 = game.Players:GetPlayerFromCharacter(Value);
    else
        v44 = u43;
    end;

    if v44 then
        v44 = v44:GetAttribute("Preloading");
    end;

    if u43 and not (u20[p41] or (Value:GetAttribute("Character") ~= "Esper" or v44 and workspace:GetServerTimeNow() - v44 < 5)) then
        u20[p41] = true;
        p41:GetMarkerReachedSignal("swingreg"):Connect(function() -- Line: 233
            -- upvalues: u21 (ref), u42 (ref), u43 (copy), Value (ref)
            if tick() - (u21[u42] or 0) < 0.2 then
                return;
            end;

            u21[u42] = tick();
            shared.repfire({
                Effect = "Psychic Light",
                Count = u43,
                root = Value.PrimaryPart,
                char = Value
            });
        end);
    end;

    local v45 = u23[u42];

    if v45 and (Value:GetAttribute("Character") == "Purple" and tick() - u24 > 0.15) then
        u24 = tick();
        shared.repfire({
            Effect = "Purple Light",
            Count = v45,
            root = Value.PrimaryPart,
            char = Value
        });
    end;

    if u42 == "16749129340" and not u1 then
        p41:Stop();
    end;

    if u42 == "89642715363301" and not snowwalk then
        snowwalk = p41:GetMarkerReachedSignal("walk"):Connect(function() -- Line: 452
            -- upvalues: Value (ref)
            if not Value:FindFirstChild("HasSnowball") then
                return;
            end;

            shared.sfx({
                Volume = 0.25,
                RollOffMaxDistance = 40,
                SoundId = ({ "rbxassetid://112045313585919", "rbxassetid://140236416603097", "rbxassetid://98185091770065", "rbxassetid://138688928896743" })[math.random(1, 4)],
                Parent = Value["Left Leg"]
            }):Play();
        end);
    end;

    if u42 == "7807831448" and not Value:GetAttribute("HoldingSpace") or table.find(u26, u42) and not u17[p41] then
        local v46 = false;

        if u42 == "7807831448" then
            v46 = true;
        elseif table.find(u26, u42) then
            u17[p41] = true;
        end;

        table.insert(v46 and u25 or {}, p41.KeyframeReached:connect(function(p47) -- Line: 473
            -- upvalues: Value (ref), u16 (ref), u19 (ref), HumanoidRootPart (ref), u29 (ref)
            local Attribute = Value:GetAttribute("Running");

            if Value:FindFirstChild("HoldingPresent") then
                return;
            end;

            if p47 == "runfootstep" and not Attribute then
                return;
            end;

            if p47 ~= "runfootstep" and Attribute then
                return;
            end;

            if p47 ~= "walkfootstep" and p47 ~= "runfootstep" then
                return;
            end;

            local v48 = Value:FindFirstChild("DoingEmote") or (Value:FindFirstChild("Freeze") or Value:FindFirstChild("HasSnowball"));
            local CanWalk = Value:FindFirstChild("CanWalk");

            if v48 and v48.Name == "DoingEmote" then
                CanWalk = nil;
            end;

            if u16 > 5 and (tick() - u19 > 0.125 and (not v48 or CanWalk)) and (HumanoidRootPart.Position - workspace.CurrentCamera.CFrame.Position).magnitude <= 50 then
                u19 = tick();
                u29(1 + (Attribute and 0.35 or 0));
            end;
        end));

        if v46 then
            p41.Stopped:Once(function() -- Line: 505
                -- upvalues: u25 (ref)
                for _, v in pairs(u25) do
                    v:Disconnect();
                end;

                table.clear(u25);
            end);
        end;
    end;
end);
workspace:FindFirstChild("Ambience");
Humanoid.Running:connect(function(p49) -- Line: 516
    -- upvalues: u16 (ref)
    u16 = p49;
end);
local u50 = 0;
local u51 = nil;
Humanoid.Jumping:connect(function() -- Line: 523
    -- upvalues: Value (copy), u1 (ref), u50 (ref), u4 (copy), u51 (ref), Humanoid (copy)
    if (workspace.CurrentCamera.CFrame.Position - Value.HumanoidRootPart.Position).magnitude > 20 and not u1 then
        return;
    end;

    local v52 = tick();

    if v52 - u50 < 0.2 then
        return;
    end;

    u50 = v52;
    u4({
        SoundId = "rbxassetid://7005105940",
        Volume = 0.125,
        RollOffMaxDistance = 30,
        Parent = Value.HumanoidRootPart
    }):Play();
    wait(0.03);

    if u51 then
        u51:disconnect();
    end;

    if Humanoid.FloorMaterial == Enum.Material.Air then
        u4({
            SoundId = "rbxassetid://7005105964",
            Volume = 0.175,
            RollOffMaxDistance = 30,
            Parent = Value.HumanoidRootPart
        }):Play();

        return;
    end;

    u51 = Humanoid:GetPropertyChangedSignal("FloorMaterial"):connect(function(p53) -- Line: 544
        -- upvalues: Humanoid (ref), u4 (ref), Value (ref), u51 (ref)
        if Humanoid.FloorMaterial ~= Enum.Material.Air then
            u4({
                SoundId = "rbxassetid://7005105964",
                Volume = 0.175,
                RollOffMaxDistance = 30,
                Parent = Value.HumanoidRootPart
            }):Play();

            return u51:disconnect();
        end;
    end);
end);
Value:GetPropertyChangedSignal("Parent"):connect(function() -- Line: 565
    -- upvalues: Value (copy)
    if not (Value and Value.Parent) then
        script:Destroy();
    end;
end);