-- LocalScript: Client
-- Path: Workspace/Live/dias2244455/CharacterHandler/Client

-- Decompiled with Potassium's decompiler.

local u1 = tick();
local LocalPlayer = game.Players.LocalPlayer;

local function _(p2) -- Line: 4
end;

local u3 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait();

if LocalPlayer:GetAttribute("S_FOV") == nil then
    LocalPlayer:SetAttribute("S_FOV", 70);
end;

game:GetService("UserInputService").MouseBehavior = Enum.MouseBehavior.Default;
local Parent = script.Parent.Parent;

if Parent:GetAttribute("ClonedChar") or (Parent:GetAttribute("ClonedCharS") or u3:GetAttribute("ClonedChar")) then
    return warn("lel");
end;

if Parent:GetAttribute("ClonedChar2") then
    return;
end;

task.delay(0.5, function() -- Line: 31
end);
local Humanoid = u3.Humanoid;
local HumanoidRootPart = u3.HumanoidRootPart;
local u4 = {
    Min = 6,
    TorsoShare = 0.4,
    Hold = 0.5,
    Cooldown = 3,
    Check = 0.4,
    Escalate = 10,
    MissHold = 1,
    MissEvery = 15
};
local RunService = game:GetService("RunService");
local Parent2 = script.Parent.Parent;
local u5 = nil;
local u6 = nil;
local u7 = nil;

local function upDeg(p8) -- Line: 46
    local v9 = p8.CFrame.UpVector:Dot(Vector3.new(0, 1, 0));
    local math_clamp_ret = math.clamp(v9, -1, 1);
    local math_acos_ret = math.acos(math_clamp_ret);

    return math.deg(math_acos_ret);
end;

local function report(p10) -- Line: 49
    -- upvalues: LocalPlayer (copy)
    if LocalPlayer:GetAttribute("DevPanel") then
        warn("[TiltHeal] " .. p10);
    end;

    local TiltHealReport = game:GetService("ReplicatedStorage"):FindFirstChild("TiltHealReport");

    if TiltHealReport then
        TiltHealReport:FireServer(p10);
    end;
end;

local function reading() -- Line: 58
    -- upvalues: u5 (ref), Parent2 (copy), u6 (ref), u7 (ref)
    if not u5 or u5.Parent ~= Parent2 then
        u5 = Parent2:FindFirstChildOfClass("Humanoid");
    end;

    if not u6 or u6.Parent ~= Parent2 then
        u6 = Parent2:FindFirstChild("HumanoidRootPart");
    end;

    if not u7 or u7.Parent ~= Parent2 then
        u7 = Parent2:FindFirstChild("Torso");
    end;

    if u5 and (u6 and (u7 and (not u6.Anchored and u5.Health > 0))) then
        local State = u5:GetState();
        local v11;

        if State == Enum.HumanoidStateType.Running or State == Enum.HumanoidStateType.RunningNoPhysics then
            v11 = not u5.PlatformStand and not u5.Sit;
        else
            v11 = false;
        end;

        local v12 = u6.CFrame.UpVector:Dot(Vector3.new(0, 1, 0));
        local math_clamp_ret = math.clamp(v12, -1, 1);
        local math_acos_ret = math.acos(math_clamp_ret);
        local math_deg_ret = math.deg(math_acos_ret);
        local v13 = u7.CFrame.UpVector:Dot(Vector3.new(0, 1, 0));
        local math_clamp_ret2 = math.clamp(v13, -1, 1);
        local math_acos_ret2 = math.acos(math_clamp_ret2);

        return math_deg_ret, math.deg(math_acos_ret2), State, v11;
    end;
end;

local function tilted() -- Line: 75
    -- upvalues: reading (copy)
    local v14, v15, _, v16 = reading();

    if v14 == nil then
        v16 = false;
    elseif v16 then
        if v14 > 6 then
            v16 = v15 < v14 * 0.4;
        else
            v16 = false;
        end;
    end;

    return v16;
end;

local function playing(p17) -- Line: 79
    local v18 = p17:FindFirstChildOfClass("Animator");

    return v18 and #v18:GetPlayingAnimationTracks() or 0;
end;

local function reseat(p19, p20) -- Line: 83
    -- upvalues: Parent2 (copy), RunService (copy)
    local v21 = p19:FindFirstChildOfClass("Animator");

    if v21 then
        v21.Parent = Parent2;
    end;

    p19.Parent = nil;

    if p20 then
        RunService.Heartbeat:Wait();
    end;

    p19.Parent = Parent2;

    if v21 and v21.Parent == Parent2 then
        v21.Parent = p19;
    end;
end;

local u22 = 0;
local u23 = 0;
local u24 = false;
local u25 = (-1 / 0);
local u26 = (-1 / 0);
local u27 = (-1 / 0);
local u28 = (-1 / 0);

local function heal(u29) -- Line: 99
    -- upvalues: u24 (ref), u5 (ref), u6 (ref), u7 (ref), u25 (ref), u26 (ref), Parent2 (copy), reading (copy), u4 (copy), RunService (copy), report (copy)
    if u24 or not (u5 and (u6 and u7)) then
        return;
    end;

    u24 = true;
    u25 = os.clock();
    local u30 = u5;
    task.spawn(function() -- Line: 106
        -- upvalues: u6 (ref), u30 (copy), u29 (copy), u26 (ref), Parent2 (ref), reading (ref), u4 (ref), RunService (ref), report (ref), u7 (ref), u24 (ref)
        local success, result = pcall(function() -- Line: 107
            -- upvalues: u6 (ref), u30 (ref), u29 (ref), u26 (ref), Parent2 (ref), reading (ref), u4 (ref), RunService (ref), report (ref), u7 (ref)
            local v31 = u6.CFrame.UpVector:Dot(Vector3.new(0, 1, 0));
            local math_clamp_ret = math.clamp(v31, -1, 1);
            local math_acos_ret = math.acos(math_clamp_ret);
            local math_deg_ret = math.deg(math_acos_ret);
            local v32 = u30:FindFirstChildOfClass("Animator");
            local v33 = v32 and #v32:GetPlayingAnimationTracks() or 0;
            local v34;

            if u29 or os.clock() - u26 > 10 then
                v34 = "same frame";
                u26 = os.clock();
                local v35 = u30;
                local v36 = v35:FindFirstChildOfClass("Animator");

                if v36 then
                    v36.Parent = Parent2;
                end;

                v35.Parent = nil;
                v35.Parent = Parent2;

                if v36 and v36.Parent == Parent2 then
                    v36.Parent = v35;
                end;

                task.wait(0.4);
            else
                v34 = nil;
            end;

            local v37, v38;

            if v34 then
                local v39, v40, _, v41 = reading();

                if v39 == nil then
                    v41 = false;
                elseif v41 then
                    if u4.Min < v39 then
                        v41 = v40 < v39 * u4.TorsoShare;
                    else
                        v41 = false;
                    end;
                end;

                if v41 then
                    v34 = (v34 and v34 .. " + " or "") .. "one frame";
                    v37 = u30;
                    v38 = v37:FindFirstChildOfClass("Animator");

                    if v38 then
                        v38.Parent = Parent2;
                    end;

                    v37.Parent = nil;
                    RunService.Heartbeat:Wait();
                    v37.Parent = Parent2;

                    if v38 and v38.Parent == Parent2 then
                        v38.Parent = v37;
                    end;

                    task.wait(0.4);
                end;
            else
                v34 = (v34 and v34 .. " + " or "") .. "one frame";
                v37 = u30;
                v38 = v37:FindFirstChildOfClass("Animator");

                if v38 then
                    v38.Parent = Parent2;
                end;

                v37.Parent = nil;
                RunService.Heartbeat:Wait();
                v37.Parent = Parent2;

                if v38 and v38.Parent == Parent2 then
                    v38.Parent = v37;
                end;

                task.wait(0.4);
            end;

            local v42 = u6.CFrame.UpVector:Dot(Vector3.new(0, 1, 0));
            local math_clamp_ret2 = math.clamp(v42, -1, 1);
            local math_acos_ret2 = math.acos(math_clamp_ret2);
            local math_deg_ret2 = math.deg(math_acos_ret2);
            local v43 = u7.CFrame.UpVector:Dot(Vector3.new(0, 1, 0));
            local math_clamp_ret3 = math.clamp(v43, -1, 1);
            local math_acos_ret3 = math.acos(math_clamp_ret3);
            local math_deg_ret3 = math.deg(math_acos_ret3);
            local v44 = u30:FindFirstChildOfClass("Animator");
            report(("%sroot %.1f -> %.1f deg, torso %.1f deg, %s, playing tracks %d -> %d"):format(u29 and "forced, " or "", math_deg_ret, math_deg_ret2, math_deg_ret3, v34, v33, v44 and #v44:GetPlayingAnimationTracks() or 0));
        end);

        if not success then
            if Parent2.Parent and u30.Parent ~= Parent2 then
                pcall(function() -- Line: 125
                    -- upvalues: u30 (ref), Parent2 (ref)
                    u30.Parent = Parent2;
                end);
            end;

            local u45 = Parent2:FindFirstChildOfClass("Animator");

            if u45 then
                pcall(function() -- Line: 131
                    -- upvalues: u45 (copy), u30 (ref)
                    u45.Parent = u30;
                end);
            end;

            report("heal error: " .. tostring(result));
        end;

        u24 = false;
    end);
end;

report("watching");
LocalPlayer:GetAttributeChangedSignal("TiltHealNow"):Connect(function() -- Line: 141
    -- upvalues: Parent2 (copy), reading (copy), u24 (ref), u25 (ref), report (copy), u5 (ref), u6 (ref), u7 (ref), u26 (ref), u4 (copy), RunService (copy)
    if not Parent2.Parent then
        return;
    end;

    local v46, v47, v48, v49 = pcall(reading);

    if u24 and os.clock() - u25 > 5 then
        u24 = false;
    end;

    report(("forced request: busy %s, humanoid %s, root %s, torso %s, tilt %s / %s, state %s%s"):format(tostring(u24), tostring(u5 ~= nil), tostring(u6 ~= nil), tostring(u7 ~= nil), v46 and v47 and (("%.1f"):format(v47) or "-") or "-", v46 and (v48 and ("%.1f"):format(v48)) or "-", v46 and (v49 and v49.Name) or "-", v46 and "" or ", read error " .. tostring(v47)));

    if not u24 and (u5 and u6) then
        if not u7 then
            return;
        end;

        u24 = true;
        u25 = os.clock();
        local u50 = u5;
        local u51 = true;
        task.spawn(function() -- Line: 106
            -- upvalues: u6 (ref), u50 (copy), u51 (copy), u26 (ref), Parent2 (ref), reading (ref), u4 (ref), RunService (ref), report (ref), u7 (ref), u24 (ref)
            local success, result = pcall(function() -- Line: 107
                -- upvalues: u6 (ref), u50 (ref), u51 (ref), u26 (ref), Parent2 (ref), reading (ref), u4 (ref), RunService (ref), report (ref), u7 (ref)
                local v52 = u6.CFrame.UpVector:Dot(Vector3.new(0, 1, 0));
                local math_clamp_ret = math.clamp(v52, -1, 1);
                local math_acos_ret = math.acos(math_clamp_ret);
                local math_deg_ret = math.deg(math_acos_ret);
                local v53 = u50:FindFirstChildOfClass("Animator");
                local v54 = v53 and #v53:GetPlayingAnimationTracks() or 0;
                local v55;

                if u51 or os.clock() - u26 > 10 then
                    v55 = "same frame";
                    u26 = os.clock();
                    local v56 = u50;
                    local v57 = v56:FindFirstChildOfClass("Animator");

                    if v57 then
                        v57.Parent = Parent2;
                    end;

                    v56.Parent = nil;
                    v56.Parent = Parent2;

                    if v57 and v57.Parent == Parent2 then
                        v57.Parent = v56;
                    end;

                    task.wait(0.4);
                else
                    v55 = nil;
                end;

                local v58, v59;

                if v55 then
                    local v60, v61, _, v62 = reading();

                    if v60 == nil then
                        v62 = false;
                    elseif v62 then
                        if u4.Min < v60 then
                            v62 = v61 < v60 * u4.TorsoShare;
                        else
                            v62 = false;
                        end;
                    end;

                    if v62 then
                        v55 = (v55 and v55 .. " + " or "") .. "one frame";
                        v58 = u50;
                        v59 = v58:FindFirstChildOfClass("Animator");

                        if v59 then
                            v59.Parent = Parent2;
                        end;

                        v58.Parent = nil;
                        RunService.Heartbeat:Wait();
                        v58.Parent = Parent2;

                        if v59 and v59.Parent == Parent2 then
                            v59.Parent = v58;
                        end;

                        task.wait(0.4);
                    end;
                else
                    v55 = (v55 and v55 .. " + " or "") .. "one frame";
                    v58 = u50;
                    v59 = v58:FindFirstChildOfClass("Animator");

                    if v59 then
                        v59.Parent = Parent2;
                    end;

                    v58.Parent = nil;
                    RunService.Heartbeat:Wait();
                    v58.Parent = Parent2;

                    if v59 and v59.Parent == Parent2 then
                        v59.Parent = v58;
                    end;

                    task.wait(0.4);
                end;

                local v63 = u6.CFrame.UpVector:Dot(Vector3.new(0, 1, 0));
                local math_clamp_ret2 = math.clamp(v63, -1, 1);
                local math_acos_ret2 = math.acos(math_clamp_ret2);
                local math_deg_ret2 = math.deg(math_acos_ret2);
                local v64 = u7.CFrame.UpVector:Dot(Vector3.new(0, 1, 0));
                local math_clamp_ret3 = math.clamp(v64, -1, 1);
                local math_acos_ret3 = math.acos(math_clamp_ret3);
                local math_deg_ret3 = math.deg(math_acos_ret3);
                local v65 = u50:FindFirstChildOfClass("Animator");
                report(("%sroot %.1f -> %.1f deg, torso %.1f deg, %s, playing tracks %d -> %d"):format(u51 and "forced, " or "", math_deg_ret, math_deg_ret2, math_deg_ret3, v55, v54, v65 and #v65:GetPlayingAnimationTracks() or 0));
            end);

            if not success then
                if Parent2.Parent and u50.Parent ~= Parent2 then
                    pcall(function() -- Line: 125
                        -- upvalues: u50 (ref), Parent2 (ref)
                        u50.Parent = Parent2;
                    end);
                end;

                local u66 = Parent2:FindFirstChildOfClass("Animator");

                if u66 then
                    pcall(function() -- Line: 131
                        -- upvalues: u66 (copy), u50 (ref)
                        u66.Parent = u50;
                    end);
                end;

                report("heal error: " .. tostring(result));
            end;

            u24 = false;
        end);
    end;
end);

local function step(p67) -- Line: 152
    -- upvalues: u24 (ref), u25 (ref), report (copy), reading (copy), u22 (ref), u23 (ref), Parent2 (copy), u27 (ref), u5 (ref), u6 (ref), u7 (ref), u26 (ref), u4 (copy), RunService (copy)
    if u24 then
        if os.clock() - u25 > 5 then
            u24 = false;
            report("heal stuck for 5 s, reset");
        end;

        return;
    end;

    local v68, v69, v70, v71 = reading();

    if not v68 then
        u22 = 0;
        u23 = 0;

        return;
    end;

    if not (v71 and (v68 > 6 and v69 < v68 * 0.4)) then
        u22 = 0;

        if v68 > 6 and not Parent2:FindFirstChild("Ragdoll") then
            u23 = u23 + p67;
        else
            u23 = 0;
        end;

        if u23 > 1 and os.clock() - u27 > 15 then
            u27 = os.clock();
            u23 = 0;
            report(("not healing: root %.1f deg, torso %.1f deg, state %s%s%s"):format(v68, v69, v70.Name, u5.PlatformStand and ", PlatformStand" or "", u5.Sit and ", sitting" or ""));
        end;

        return;
    end;

    u22 = u22 + p67;
    u23 = 0;

    if u22 < 0.5 or os.clock() - u25 < 3 then
        return;
    end;

    u22 = 0;

    if not u24 and (u5 and u6) then
        if not u7 then
            return;
        end;

        u24 = true;
        u25 = os.clock();
        local u72 = u5;
        local u73 = false;
        task.spawn(function() -- Line: 106
            -- upvalues: u6 (ref), u72 (copy), u73 (copy), u26 (ref), Parent2 (ref), reading (ref), u4 (ref), RunService (ref), report (ref), u7 (ref), u24 (ref)
            local success, result = pcall(function() -- Line: 107
                -- upvalues: u6 (ref), u72 (ref), u73 (ref), u26 (ref), Parent2 (ref), reading (ref), u4 (ref), RunService (ref), report (ref), u7 (ref)
                local v74 = u6.CFrame.UpVector:Dot(Vector3.new(0, 1, 0));
                local math_clamp_ret = math.clamp(v74, -1, 1);
                local math_acos_ret = math.acos(math_clamp_ret);
                local math_deg_ret = math.deg(math_acos_ret);
                local v75 = u72:FindFirstChildOfClass("Animator");
                local v76 = v75 and #v75:GetPlayingAnimationTracks() or 0;
                local v77;

                if u73 or os.clock() - u26 > 10 then
                    v77 = "same frame";
                    u26 = os.clock();
                    local v78 = u72;
                    local v79 = v78:FindFirstChildOfClass("Animator");

                    if v79 then
                        v79.Parent = Parent2;
                    end;

                    v78.Parent = nil;
                    v78.Parent = Parent2;

                    if v79 and v79.Parent == Parent2 then
                        v79.Parent = v78;
                    end;

                    task.wait(0.4);
                else
                    v77 = nil;
                end;

                local v80, v81;

                if v77 then
                    local v82, v83, _, v84 = reading();

                    if v82 == nil then
                        v84 = false;
                    elseif v84 then
                        if u4.Min < v82 then
                            v84 = v83 < v82 * u4.TorsoShare;
                        else
                            v84 = false;
                        end;
                    end;

                    if v84 then
                        v77 = (v77 and v77 .. " + " or "") .. "one frame";
                        v80 = u72;
                        v81 = v80:FindFirstChildOfClass("Animator");

                        if v81 then
                            v81.Parent = Parent2;
                        end;

                        v80.Parent = nil;
                        RunService.Heartbeat:Wait();
                        v80.Parent = Parent2;

                        if v81 and v81.Parent == Parent2 then
                            v81.Parent = v80;
                        end;

                        task.wait(0.4);
                    end;
                else
                    v77 = (v77 and v77 .. " + " or "") .. "one frame";
                    v80 = u72;
                    v81 = v80:FindFirstChildOfClass("Animator");

                    if v81 then
                        v81.Parent = Parent2;
                    end;

                    v80.Parent = nil;
                    RunService.Heartbeat:Wait();
                    v80.Parent = Parent2;

                    if v81 and v81.Parent == Parent2 then
                        v81.Parent = v80;
                    end;

                    task.wait(0.4);
                end;

                local v85 = u6.CFrame.UpVector:Dot(Vector3.new(0, 1, 0));
                local math_clamp_ret2 = math.clamp(v85, -1, 1);
                local math_acos_ret2 = math.acos(math_clamp_ret2);
                local math_deg_ret2 = math.deg(math_acos_ret2);
                local v86 = u7.CFrame.UpVector:Dot(Vector3.new(0, 1, 0));
                local math_clamp_ret3 = math.clamp(v86, -1, 1);
                local math_acos_ret3 = math.acos(math_clamp_ret3);
                local math_deg_ret3 = math.deg(math_acos_ret3);
                local v87 = u72:FindFirstChildOfClass("Animator");
                report(("%sroot %.1f -> %.1f deg, torso %.1f deg, %s, playing tracks %d -> %d"):format(u73 and "forced, " or "", math_deg_ret, math_deg_ret2, math_deg_ret3, v77, v76, v87 and #v87:GetPlayingAnimationTracks() or 0));
            end);

            if not success then
                if Parent2.Parent and u72.Parent ~= Parent2 then
                    pcall(function() -- Line: 125
                        -- upvalues: u72 (ref), Parent2 (ref)
                        u72.Parent = Parent2;
                    end);
                end;

                local u88 = Parent2:FindFirstChildOfClass("Animator");

                if u88 then
                    pcall(function() -- Line: 131
                        -- upvalues: u88 (copy), u72 (ref)
                        u88.Parent = u72;
                    end);
                end;

                report("heal error: " .. tostring(result));
            end;

            u24 = false;
        end);
    end;
end;

local u89 = nil;
u89 = RunService.Heartbeat:Connect(function(p90) -- Line: 189
    -- upvalues: Parent2 (copy), u89 (ref), step (copy), u28 (ref), report (copy)
    if not Parent2.Parent then
        u89:Disconnect();

        return;
    end;

    local success, result = pcall(step, p90);

    if not success and os.clock() - u28 > 15 then
        u28 = os.clock();
        report("loop error: " .. tostring(result));
    end;
end);
local Head = u3.Head;
local Communicate = u3.Communicate;
local PlayerGui = LocalPlayer.PlayerGui;
task.spawn(function() -- Line: 206
    -- upvalues: LocalPlayer (copy)
    local ContentProvider = game:GetService("ContentProvider");
    shared.animpreloaded = shared.animpreloaded or {};
    local shared_animpreloaded = shared.animpreloaded;

    local function v93() -- Line: 210
        -- upvalues: LocalPlayer (ref), shared_animpreloaded (copy), ContentProvider (copy)
        local v91 = {};

        for _, v in ipairs(string.split(LocalPlayer:GetAttribute("PreloadIds") or "", ",")) do
            if v ~= "" and not shared_animpreloaded[v] then
                shared_animpreloaded[v] = true;
                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://" .. v;
                table.insert(v91, Animation);
            end;
        end;

        for i = 1, #v91, 20 do
            local _ = i;
            local u92 = {};

            for i2 = i, math.min(i + 19, #v91) do
                table.insert(u92, v91[i2]);
                local _ = i2;
            end;

            pcall(function() -- Line: 225
                -- upvalues: ContentProvider (ref), u92 (copy)
                ContentProvider:PreloadAsync(u92);
            end);
            task.wait();
        end;
    end;

    LocalPlayer:GetAttributeChangedSignal("PreloadIds"):Connect(v93);
    v93();
end);
Humanoid.AutoJumpEnabled = LocalPlayer:GetAttribute("S_AutoJump") == true;
LocalPlayer:GetAttributeChangedSignal("S_AutoJump"):Connect(function() -- Line: 236
    -- upvalues: Humanoid (copy), LocalPlayer (copy)
    Humanoid.AutoJumpEnabled = LocalPlayer:GetAttribute("S_AutoJump") == true;
end);
local _ = game.Lighting.ClockTime;
local game_FindFirstChild = game.FindFirstChild;
local ActionCheck = require(game.ReplicatedStorage.ActionCheck);
local Info = require(game.ReplicatedStorage.Info);
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Animate = u3:WaitForChild("Animate", 5);
local Attribute = workspace:GetAttribute("CustomMovesEnabled");
local u94 = 0;
local u95 = 0;

while Attribute == nil do
    workspace:GetAttributeChangedSignal("CustomMovesEnabled"):Wait();
    Attribute = workspace:GetAttribute("CustomMovesEnabled");
end;

local u96 = Attribute and {
    baseSpeed = nil,
    runSpeed = nil,
    baseJumpPower = nil,
    awakenSpeed = nil,
    awakenRunSpeed = nil,
    awakenJumpPower = nil,
    forwardDashCooldown = nil,
    sideDashCooldown = nil
};
local u97 = false;
local u98 = 0;
local u99 = 0;
local _ = Animate:WaitForChild("walk"):WaitForChild("WalkAnim").AnimationId;
local u100 = game:service("TweenService");
local ContextActionService = game:GetService("ContextActionService");
local u101 = game:service("UserInputService");
local u102 = nil;
local u103 = nil;
local CollectionService = game:GetService("CollectionService");
local u104 = nil;
local Torso = u3:FindFirstChild("Torso");
task.spawn(function() -- Line: 306
    -- upvalues: Humanoid (copy), LocalPlayer (copy), u3 (copy), HumanoidRootPart (copy)
    local Animator = Humanoid:WaitForChild("Animator", 10);

    if not Animator then
        return;
    end;

    local u105 = {};

    local function v123(u106) -- Line: 312
        -- upvalues: u105 (copy), LocalPlayer (ref), u3 (ref), HumanoidRootPart (ref), Humanoid (ref)
        if u105[u106] or not (u106.Animation and string.find(u106.Animation.AnimationId, "122063662747077", 1, true)) then
            return;
        end;

        if LocalPlayer:GetAttribute("InCircus") or LocalPlayer:GetAttribute("CircusRespawn") then
            return;
        end;

        u105[u106] = true;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
        RaycastParams_new_ret.RespectCanCollide = true;
        RaycastParams_new_ret.IgnoreWater = true;
        RaycastParams_new_ret.CollisionGroup = u3:FindFirstChild("Torso") and u3.Torso.CollisionGroup or "playercol";
        local u107 = nil;
        local u108 = nil;
        local u109 = nil;

        local function u113() -- Line: 327
            -- upvalues: HumanoidRootPart (ref), RaycastParams_new_ret (copy), u108 (ref), u109 (ref), Humanoid (ref), u107 (ref)
            local v110 = workspace:Raycast(HumanoidRootPart.Position + Vector3.new(0, 0.5, 0), Vector3.new(0, -6, 0), RaycastParams_new_ret);
            u108 = v110 ~= nil;

            if not v110 then
                if u109 == nil then
                    u109 = Humanoid.FloorMaterial ~= Enum.Material.Air;
                end;

                if not u109 then
                    if HumanoidRootPart.Anchored then
                        HumanoidRootPart.Anchored = false;
                    end;

                    return;
                end;
            end;

            local v111 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1);
            local v112 = v111.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v111;
            local Vector3_new_ret = Vector3.new(HumanoidRootPart.Position.X, v110 and v110.Position.Y + HumanoidRootPart.Size.Y / 2 + Humanoid.HipHeight + 2 or HumanoidRootPart.Position.Y, HumanoidRootPart.Position.Z);
            HumanoidRootPart.CFrame = CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + v112.Unit);
            HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
            HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
            HumanoidRootPart.Anchored = true;
            u107 = HumanoidRootPart.Position;
        end;

        u113();
        local u114 = false;
        local u115 = nil;

        local function u121(p116) -- Line: 356
            -- upvalues: u114 (ref), u115 (ref), u106 (copy), u3 (ref), HumanoidRootPart (ref), Humanoid (ref)
            if u114 then
                return;
            end;

            u114 = true;

            if u115 then
                u115:Disconnect();
            end;

            if p116 and u106.IsPlaying then
                u106:Stop(0.1);
            end;

            if p116 then
                for _, child in ipairs(u3:GetChildren()) do
                    if child.Name == "NoRotate" and child:GetAttribute("ZombieSpawn") then
                        child:Destroy();
                    end;
                end;

                local u117 = {};

                for _, child in ipairs(u3:GetChildren()) do
                    if child:IsA("BasePart") and child ~= HumanoidRootPart then
                        u117[child] = child.CanCollide;
                        child.CanCollide = false;
                    end;
                end;

                local Torso2 = u3:FindFirstChild("Torso");
                local os_clock_ret = os.clock();
                local u118 = nil;
                u118 = game:GetService("RunService").Stepped:Connect(function() -- Line: 383
                    -- upvalues: Torso2 (copy), HumanoidRootPart (ref), u3 (ref), os_clock_ret (copy), u117 (copy), u118 (ref)
                    local v119 = not (Torso2 and Torso2.Parent);

                    if not v119 then
                        local Y = HumanoidRootPart.CFrame:PointToObjectSpace(Torso2.Position).Y;
                        v119 = math.abs(Y) < 0.4;
                    end;

                    local v120 = not u3.Parent;

                    if v120 then
                        v119 = v120;
                    elseif os.clock() - os_clock_ret > 0.8 then
                        v119 = true;
                    elseif os.clock() - os_clock_ret <= 0.1 then
                        v119 = false;
                    end;

                    for i, v in pairs(u117) do
                        if i.Parent then
                            i.CanCollide = v119 and v and v or false;
                        end;
                    end;

                    if v119 then
                        u118:Disconnect();
                    end;
                end);
            end;

            if HumanoidRootPart.Parent then
                HumanoidRootPart.Anchored = false;

                if p116 == "jump" then
                    Humanoid:ChangeState(Enum.HumanoidStateType.Jumping);
                end;
            end;
        end;

        u106.Stopped:Once(function() -- Line: 403
            -- upvalues: u114 (ref), u115 (ref), HumanoidRootPart (ref)
            if u114 then
                return;
            end;

            u114 = true;

            if u115 then
                u115:Disconnect();
            end;

            if HumanoidRootPart.Parent then
                HumanoidRootPart.Anchored = false;
            end;
        end);
        local os_clock_ret = os.clock();
        local u122 = false;
        u115 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 408
            -- upvalues: u122 (ref), u3 (ref), os_clock_ret (copy), u106 (copy), u114 (ref), u115 (ref), HumanoidRootPart (ref), Humanoid (ref), u121 (copy), u108 (ref), u107 (ref), u113 (copy)
            u122 = u122 or u3:FindFirstChild("RankedIntro") ~= nil;

            if os.clock() - os_clock_ret > 4.4 or not u106.IsPlaying then
                if u114 then
                    return;
                end;

                u114 = true;

                if u115 then
                    u115:Disconnect();
                end;

                if HumanoidRootPart.Parent then
                    HumanoidRootPart.Anchored = false;
                end;
            else
                if not (u122 or (os.clock() - os_clock_ret <= 0.05 or Humanoid.MoveDirection.Magnitude <= 0.1 and not (Humanoid.Jump or u3:GetAttribute("HoldingM1")))) then
                    u121(Humanoid.Jump and "jump" or true);

                    return;
                end;

                if not u108 or (HumanoidRootPart.Position - u107).Magnitude > 0.3 then
                    u113();
                end;
            end;
        end);
    end;

    Animator.AnimationPlayed:Connect(v123);

    for _, v in ipairs(Animator:GetPlayingAnimationTracks()) do
        v123(v);
    end;
end);

if Attribute then
    local function readCustomMovementNumber(p124) -- Line: 426
        -- upvalues: u3 (copy)
        local Attribute2 = u3:GetAttribute(p124);

        if type(Attribute2) == "number" and (Attribute2 == Attribute2 and (Attribute2 ~= (1 / 0) and Attribute2 ~= (-1 / 0))) then
            return Attribute2;
        end;

        return nil;
    end;

    local function refreshCustomMovementConfig() -- Line: 434
        -- upvalues: u96 (copy), u3 (copy)
        local Attribute2 = u3:GetAttribute("CustomBaseSpeed");

        if type(Attribute2) ~= "number" or (Attribute2 ~= Attribute2 or (Attribute2 == (1 / 0) or Attribute2 == (-1 / 0))) then
            Attribute2 = nil;
        end;

        u96.baseSpeed = Attribute2;
        local Attribute3 = u3:GetAttribute("CustomRunSpeed");

        if type(Attribute3) ~= "number" or (Attribute3 ~= Attribute3 or (Attribute3 == (1 / 0) or Attribute3 == (-1 / 0))) then
            Attribute3 = nil;
        end;

        u96.runSpeed = Attribute3;
        local Attribute4 = u3:GetAttribute("CustomBaseJumpPower");

        if type(Attribute4) ~= "number" or (Attribute4 ~= Attribute4 or (Attribute4 == (1 / 0) or Attribute4 == (-1 / 0))) then
            Attribute4 = nil;
        end;

        u96.baseJumpPower = Attribute4;
        local Attribute5 = u3:GetAttribute("CustomAwakenSpeed");

        if type(Attribute5) ~= "number" or (Attribute5 ~= Attribute5 or (Attribute5 == (1 / 0) or Attribute5 == (-1 / 0))) then
            Attribute5 = nil;
        end;

        u96.awakenSpeed = Attribute5;
        local Attribute6 = u3:GetAttribute("CustomAwakenRunSpeed");

        if type(Attribute6) ~= "number" or (Attribute6 ~= Attribute6 or (Attribute6 == (1 / 0) or Attribute6 == (-1 / 0))) then
            Attribute6 = nil;
        end;

        u96.awakenRunSpeed = Attribute6;
        local Attribute7 = u3:GetAttribute("CustomAwakenJumpPower");

        if type(Attribute7) ~= "number" or (Attribute7 ~= Attribute7 or (Attribute7 == (1 / 0) or Attribute7 == (-1 / 0))) then
            Attribute7 = nil;
        end;

        u96.awakenJumpPower = Attribute7;
        local Attribute8 = u3:GetAttribute("CustomForwardDashCooldown");

        if type(Attribute8) ~= "number" or (Attribute8 ~= Attribute8 or (Attribute8 == (1 / 0) or Attribute8 == (-1 / 0))) then
            Attribute8 = nil;
        end;

        u96.forwardDashCooldown = Attribute8;
        local Attribute9 = u3:GetAttribute("CustomSideDashCooldown");

        if type(Attribute9) ~= "number" or (Attribute9 ~= Attribute9 or (Attribute9 == (1 / 0) or Attribute9 == (-1 / 0))) then
            Attribute9 = nil;
        end;

        u96.sideDashCooldown = Attribute9;
        local Attribute10 = u3:GetAttribute("CustomBackDashCooldown");

        if type(Attribute10) ~= "number" or (Attribute10 ~= Attribute10 or (Attribute10 == (1 / 0) or Attribute10 == (-1 / 0))) then
            Attribute10 = nil;
        end;

        u96.backDashCooldown = Attribute10;
        local Attribute11 = u3:GetAttribute("CustomSideDashSpeed");

        if type(Attribute11) ~= "number" or (Attribute11 ~= Attribute11 or (Attribute11 == (1 / 0) or Attribute11 == (-1 / 0))) then
            Attribute11 = nil;
        end;

        u96.sideDashSpeed = Attribute11;
        local Attribute12 = u3:GetAttribute("CustomBackDashSpeed");

        if type(Attribute12) ~= "number" or (Attribute12 ~= Attribute12 or (Attribute12 == (1 / 0) or Attribute12 == (-1 / 0))) then
            Attribute12 = nil;
        end;

        u96.backDashSpeed = Attribute12;
        local Attribute13 = u3:GetAttribute("CustomSideDashEndSpeed");

        if type(Attribute13) ~= "number" or (Attribute13 ~= Attribute13 or (Attribute13 == (1 / 0) or Attribute13 == (-1 / 0))) then
            Attribute13 = nil;
        end;

        u96.sideDashEndSpeed = Attribute13;
        local Attribute14 = u3:GetAttribute("CustomBackDashEndSpeed");

        if type(Attribute14) ~= "number" or (Attribute14 ~= Attribute14 or (Attribute14 == (1 / 0) or Attribute14 == (-1 / 0))) then
            Attribute14 = nil;
        end;

        u96.backDashEndSpeed = Attribute14;
        local Attribute15 = u3:GetAttribute("CustomDashHpPenalty");

        if type(Attribute15) ~= "number" or (Attribute15 ~= Attribute15 or (Attribute15 == (1 / 0) or Attribute15 == (-1 / 0))) then
            Attribute15 = nil;
        end;

        u96.dashHpPenalty = Attribute15;
        local Attribute16 = u3:GetAttribute("CustomSideDashLeftAnim");

        if type(Attribute16) ~= "number" or (Attribute16 ~= Attribute16 or (Attribute16 == (1 / 0) or Attribute16 == (-1 / 0))) then
            Attribute16 = nil;
        end;

        u96.sideDashLeftAnim = Attribute16;
        local Attribute17 = u3:GetAttribute("CustomSideDashRightAnim");

        if type(Attribute17) ~= "number" or (Attribute17 ~= Attribute17 or (Attribute17 == (1 / 0) or Attribute17 == (-1 / 0))) then
            Attribute17 = nil;
        end;

        u96.sideDashRightAnim = Attribute17;
        local Attribute18 = u3:GetAttribute("CustomBackDashAnim");

        if type(Attribute18) ~= "number" or (Attribute18 ~= Attribute18 or (Attribute18 == (1 / 0) or Attribute18 == (-1 / 0))) then
            Attribute18 = nil;
        end;

        u96.backDashAnim = Attribute18;
    end;

    refreshCustomMovementConfig();

    for _, v in ipairs({ "CustomBaseSpeed", "CustomRunSpeed", "CustomBaseJumpPower", "CustomAwakenSpeed", "CustomAwakenRunSpeed", "CustomAwakenJumpPower", "CustomForwardDashCooldown", "CustomSideDashCooldown", "CustomBackDashCooldown", "CustomSideDashSpeed", "CustomBackDashSpeed", "CustomSideDashEndSpeed", "CustomBackDashEndSpeed", "CustomDashHpPenalty", "CustomSideDashLeftAnim", "CustomSideDashRightAnim", "CustomBackDashAnim" }) do
        u3:GetAttributeChangedSignal(v):Connect(refreshCustomMovementConfig);
    end;
end;

local function _(p125, p126, p127) -- Line: 478
    return p125 + (p126 - p125) * p127;
end;

local function _() -- Line: 482
    if shared.originallighting then
        shared.originallighting();
    end;
end;

local u128 = LocalPlayer.Character or LocalPlayer.CharacterAdded:wait();
local u129 = require(u128.CharacterHandler:FindFirstChild("AnimationPlayer") or u128.CharacterHandler:WaitForChild("AnimationPlayer"));

local function u131(p130) -- Line: 491
    -- upvalues: u129 (copy), game_FindFirstChild (copy), u128 (copy)
    return u129.playAnimation(game_FindFirstChild(u128, "Humanoid"), p130);
end;

local SkipButton = LocalPlayer.PlayerGui:WaitForChild("ShiftLock"):WaitForChild("SkipButton");

local function u132() -- Line: 997
    -- upvalues: SkipButton (copy)
    for _, descendant in pairs(SkipButton:GetDescendants()) do
        if descendant:IsA("TextLabel") then
            descendant.TextTransparency = 1;
        end;

        if descendant:IsA("Frame") then
            descendant.BackgroundTransparency = 1;
        end;
    end;

    SkipButton.Visible = false;
end;

spawn(function() -- Line: 1009
    -- upvalues: u132 (copy)
    u132();
end);

local function getActiveClientCharacter() -- Line: 1014
    -- upvalues: Attribute (ref), LocalPlayer (copy), u3 (copy)
    if Attribute then
        if type(shared) == "table" then
            local v133 = rawget(shared, "MoveEditorSandboxCharacter");

            if v133 and (v133:IsA("Model") and (v133.Parent and v133:GetAttribute("MoveEditorSandbox") == true)) then
                return v133;
            end;

            local v134 = rawget(shared, "MoveEditorSandboxCharacterName");

            if type(v134) == "string" and v134 ~= "" then
                local v135 = (workspace:FindFirstChild("Live") or workspace):FindFirstChild(v134);

                if v135 and (v135:IsA("Model") and (v135.Parent and v135:GetAttribute("MoveEditorSandbox") == true)) then
                    return v135;
                end;
            end;
        end;

        local Attribute2 = LocalPlayer:GetAttribute("MoveEditorSandboxCharacterName");

        if type(Attribute2) == "string" and Attribute2 ~= "" then
            local v136 = (workspace:FindFirstChild("Live") or workspace):FindFirstChild(Attribute2);

            if v136 and (v136:IsA("Model") and (v136.Parent and v136:GetAttribute("MoveEditorSandbox") == true)) then
                return v136;
            end;
        end;
    end;

    local Character = LocalPlayer.Character;

    if Character and Character.Parent then
        return Character;
    end;

    if u3 and u3.Parent then
        return u3;
    end;

    return nil;
end;

local function getActiveCommunicateRemote(p137) -- Line: 1049
    -- upvalues: u3 (copy), Communicate (copy)
    if p137 and p137.Parent then
        local Communicate2 = p137:FindFirstChild("Communicate");

        if Communicate2 and Communicate2:IsA("RemoteEvent") then
            return Communicate2;
        end;
    end;

    if p137 == u3 and (Communicate and (Communicate.Parent and Communicate:IsA("RemoteEvent"))) then
        return Communicate;
    end;

    return nil;
end;

local u138 = { 0, 0, 0, 0 };

local function u145(p139) -- Line: 1063
    -- upvalues: u138 (copy), LocalPlayer (copy)
    if typeof(p139) ~= "CFrame" then
        return p139;
    end;

    local Position = p139.Position;
    local string_unpack_ret = string.unpack("<I4", string.pack("<f", Position.X));
    local string_unpack_ret2 = string.unpack("<I4", string.pack("<f", Position.Y));
    local string_unpack_ret3 = string.unpack("<I4", string.pack("<f", Position.Z));

    if bit32.band(string_unpack_ret, 2139095040) == 2139095040 or (bit32.band(string_unpack_ret2, 2139095040) == 2139095040 or bit32.band(string_unpack_ret3, 2139095040) == 2139095040) then
        return p139;
    end;

    local bit32_rshift_ret = bit32.rshift(string_unpack_ret, 8);
    local bit32_rshift_ret2 = bit32.rshift(string_unpack_ret2, 8);
    local bit32_rshift_ret3 = bit32.rshift(string_unpack_ret3, 8);
    u138[4] = (u138[4] + 1) % 4;
    local v140 = u138[4];
    local v141 = v140 == 3 and math.random(0, 4095);

    if not v141 then
        local math_floor_ret = math.floor(u138[v140 + 1] or 0);
        v141 = math.clamp(math_floor_ret, 0, 4095);
    end;

    local bit32_bxor_ret = bit32.bxor(v140 * 4194304 + (v140 * 131 + v141 * 17 + bit32_rshift_ret % 1009 + bit32_rshift_ret2 % 1013 * 3 + bit32_rshift_ret3 % 1019 * 5) % 1024 * 4096 + v141, (LocalPlayer.UserId % 16777216 * 40503 + bit32_rshift_ret * 2654 + bit32_rshift_ret2 * 7919 + bit32_rshift_ret3 * 104729) % 16777216);
    local string_unpack = string.unpack;
    local string_pack = string.pack;
    local bit32_lshift_ret = bit32.lshift(bit32_rshift_ret, 8);
    local bit32_band_ret = bit32.band(bit32_bxor_ret, 255);
    local v142 = string_unpack("<f", string_pack("<I4", (bit32.bor(bit32_lshift_ret, bit32_band_ret))));
    local string_unpack2 = string.unpack;
    local string_pack2 = string.pack;
    local bit32_lshift_ret2 = bit32.lshift(bit32_rshift_ret2, 8);
    local bit32_rshift_ret4 = bit32.rshift(bit32_bxor_ret, 8);
    local bit32_band_ret2 = bit32.band(bit32_rshift_ret4, 255);
    local v143 = string_unpack2("<f", string_pack2("<I4", (bit32.bor(bit32_lshift_ret2, bit32_band_ret2))));
    local string_unpack3 = string.unpack;
    local string_pack3 = string.pack;
    local bit32_lshift_ret3 = bit32.lshift(bit32_rshift_ret3, 8);
    local bit32_rshift_ret5 = bit32.rshift(bit32_bxor_ret, 16);
    local bit32_band_ret3 = bit32.band(bit32_rshift_ret5, 255);
    local v144 = string_unpack3("<f", string_pack3("<I4", (bit32.bor(bit32_lshift_ret3, bit32_band_ret3))));

    return p139.Rotation + Vector3.new(v142, v143, v144);
end;

local function u151(...) -- Line: 1086
    -- upvalues: getActiveClientCharacter (copy), u3 (copy), Communicate (copy), u145 (copy), LocalPlayer (copy)
    local v146 = { ... };
    local v147 = v146[1];
    local v148 = type(v147) == "table" and (tostring(v147.Goal or "") or "") or "";
    local v149 = getActiveClientCharacter();
    local v150;

    if v149 and v149.Parent then
        v150 = v149:FindFirstChild("Communicate");

        if not (v150 and v150:IsA("RemoteEvent")) then
            if v149 == u3 and (Communicate and (Communicate.Parent and Communicate:IsA("RemoteEvent"))) then
                v150 = Communicate;
            else
                v150 = nil;
            end;
        end;
    elseif v149 == u3 and (Communicate and (Communicate.Parent and Communicate:IsA("RemoteEvent"))) then
        v150 = Communicate;
    else
        v150 = nil;
    end;

    if u3:FindFirstChild("Fishing") then
        local Client = require(game.ReplicatedStorage.Fishing.Client);

        if v148 == "LeftClick" or v148 == "LeftClickRelease" then
            if Client.click(v148 == "LeftClick", v147.Mobile) then
                return;
            end;
        elseif v148 == "KeyPress" and (v147.Key == Enum.KeyCode.Q or v147.Key == Enum.KeyCode.F) then
            Client.cancel();
        end;
    end;

    if (v146[1].Goal == "LeftClick" or (v146[1].Goal == "RightClick" or v146[1].Goal == "KeyPress")) and v146[1].MousePos == nil then
        v146[1].MousePos = u145(LocalPlayer:GetMouse().Hit);
    end;

    if v146[1].Goal == "LeftClick" or (v146[1].Goal == "RightClick" or (v146[1].Goal == "KeyPress" or (v146[1].Goal == "KeyRelease" or v146[1].Goal == "LeftClickRelease"))) then
        v146[1].Tick = 1;
    end;

    v150:FireServer(unpack(v146));
end;

local function u154(p152) -- Line: 1162
    -- upvalues: u3 (copy)
    local Torso2 = u3:FindFirstChild("Torso");
    local v153 = Torso2 and Torso2:FindFirstChild("Left Hip");

    if v153 then
        v153.C0 = CFrame.new(-1, -1, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0) * CFrame.new(0, 0.001, 0);
        task.wait(p152 or 0.15);
        v153.C0 = CFrame.new(-1, -1, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0);
    end;
end;

local u155 = 0;
local u156 = 0;
local u157 = 0;
local u158 = nil;
local u159 = 0;
local u160 = false;
local u161 = false;
local u162 = false;
local shared_ray = shared.ray;
local u163 = nil;

local function _(p164, p165) -- Line: 1187
    local unit = (Vector3.new(p165.X, p164.p.Y, p165.Z) - p164.p).unit;
    local v166 = p164.LookVector:Dot(unit);
    local math_acos_ret = math.acos(v166);

    return math.deg(math_acos_ret);
end;

Humanoid.Jumping:Connect(function(p167) -- Line: 1246
    -- upvalues: u151 (copy), u99 (ref), u98 (ref), u163 (ref)
    if p167 then
        u151({
            Goal = "Record Jump"
        });

        if tick() - u99 > 1.25 then
            u98 = 0;
        end;

        u99 = tick();
        u98 = u98 + 1.5;
        u163();
    end;
end);
workspace.CurrentCamera.CameraSubject = Humanoid;
Humanoid.Died:Connect(function() -- Line: 1264
    -- upvalues: u3 (copy)
    local Head2 = u3:FindFirstChild("Head");

    if Head2 then
        if u3:GetAttribute("Override") then
            return;
        end;

        workspace.CurrentCamera.CameraSubject = Head2;
        Head2.CanCollide = true;
    end;
end);

local function v175(p168) -- Line: 1211
    local os_time_ret = os.time();
    local v169 = math.sin(os_time_ret) * math.random(1, 100 + workspace.DistributedGameTime);
    local math_floor_ret = math.floor(v169);

    local function recursiveCalculation(p170, p171) -- Line: 1213
        if p170 <= 0 then
            return p171;
        end;

        local math_rad_ret = math.rad(p170 * 10);

        return p170 - 1, p171 + math.sin(math_rad_ret) + math.cos(math_rad_ret);
    end;

    if math_floor_ret > 0 then
        local math_rad_ret = math.rad(math_floor_ret * 10);
        local _ = math_floor_ret - 1;
        local _ = 0 + math.sin(math_rad_ret) + math.cos(math_rad_ret);
    end;

    local function factorial(p172) -- Line: 1223
        return p172 <= 1 and 1 or p172 * (p172 - 1);
    end;

    local math_random_ret = math.random(-100, 100);

    if math_random_ret > 1 then
        local _ = math_random_ret * (math_random_ret - 1);
    end;

    local function isPrime(p173, p174) -- Line: 1232
        if p174 == 1 then
            return true;
        end;

        if p173 % p174 == 0 then
            return false;
        end;

        return p173, p174 - 1;
    end;

    local math_random_ret2 = math.random(1, 8458.13581);
    local math_random_ret3 = math.random(1, 125.9);
    local math_sqrt_ret = math.sqrt(math_random_ret3);
    local math_floor_ret2 = math.floor(math_sqrt_ret);

    if math_floor_ret2 ~= 1 and math_random_ret2 % math_floor_ret2 ~= 0 then
        local _ = math_floor_ret2 - 1;
    end;

    return #p168.Name;
end;

local function u177() -- Line: 1196
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return CFrame.new();
    end;

    local Position = workspace_CurrentCamera.CFrame.Position;
    local v176 = workspace_CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);

    return CFrame.lookAt(Position, Position + (v176.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v176.Unit));
end;

for _, v in pairs(CollectionService:GetTagged("InvisibleWalls")) do
    v.CanCollide = true;
end;

local workspace_CurrentCamera = workspace.CurrentCamera;
local u178 = u101.PreferredInput == Enum.PreferredInput.Touch;
shared.ismobile = u178;
u3:SetAttribute("mobile", u178);
local u179 = u101.GamepadEnabled and u101.PreferredInput == Enum.PreferredInput.Gamepad;
shared.isconsole = u179;
local u180 = u178 or (u179 or LocalPlayer:GetAttribute("S_AutoRun"));

local function updcamera() -- Line: 1289
    -- upvalues: u178 (copy), u179 (ref), workspace_CurrentCamera (copy)
    if (u178 or u179) and workspace_CurrentCamera.CameraType == Enum.CameraType.Custom then
        workspace_CurrentCamera.CameraType = Enum.CameraType.Track;
    end;
end;

local function updinput() -- Line: 1294
    -- upvalues: u179 (ref), u101 (copy), LocalPlayer (copy), u151 (copy), u178 (copy), workspace_CurrentCamera (copy)
    u179 = u101.GamepadEnabled and u101.PreferredInput == Enum.PreferredInput.Gamepad;
    shared.isconsole = u179;
    LocalPlayer:SetAttribute("Console", u179);
    u151({
        Goal = "Platform",
        mobile = u178,
        console = u179
    });

    if workspace_CurrentCamera.CameraType == Enum.CameraType.Custom or workspace_CurrentCamera.CameraType == Enum.CameraType.Track then
        workspace_CurrentCamera.CameraType = (u178 or u179) and Enum.CameraType.Track or Enum.CameraType.Custom;
    end;
end;

local u181 = {
    u101:GetPropertyChangedSignal("PreferredInput"):Connect(updinput),
    u101.GamepadConnected:Connect(updinput),
    u101.GamepadDisconnected:Connect(updinput),
    workspace_CurrentCamera:GetPropertyChangedSignal("CameraType"):Connect(updcamera)
};
updinput();
task.spawn(function() -- Line: 1310
    -- upvalues: LocalPlayer (copy), u178 (copy), u151 (copy), u179 (ref)
    for i = 1, 120 do
        task.wait(0.5);

        if LocalPlayer:GetAttribute("Mobile") == u178 then
            return;
        end;

        pcall(u151, {
            Goal = "Platform",
            mobile = u178,
            console = u179
        });
        local _ = i;
    end;
end);
script.Destroying:Once(function() -- Line: 1319
    -- upvalues: u181 (copy)
    for _, v in ipairs(u181) do
        v:Disconnect();
    end;
end);
workspace_CurrentCamera.FieldOfView = LocalPlayer:GetAttribute("S_FOV") or 70;
LocalPlayer.CameraMaxZoomDistance = 128;
LocalPlayer.CameraMinZoomDistance = 0.5;

if shared.SetCore then
    shared.SetCore(true);
end;

workspace_CurrentCamera.CameraSubject = Humanoid;
local l_shared = shared;
local v182 = v175(ContextActionService);

if not l_shared[tostring(v182)] then
    local Emotes = require(game.ReplicatedStorage.Emotes);
    local l_shared2 = shared;
    local v183 = v175(ContextActionService);
    l_shared2[tostring(v183)] = Emotes:Get();
end;

local u184 = nil;
local u185 = false;
local u186 = false;
local u187 = false;
local u188 = false;
local u189 = nil;
local u190 = nil;
local u191 = {};
local u192 = {};

local function u197(p193, u194, p195) -- Line: 1342
    -- upvalues: u191 (copy), u192 (copy)
    if u191[p193] then
        return;
    end;

    u191[p193] = true;

    for i, v in pairs(p195) do
        p193:GetMarkerReachedSignal(i):Connect(function() -- Line: 1348
            -- upvalues: u194 (copy), i (copy), u192 (ref), v (copy)
            local v196 = u194 .. "/" .. i;
            local os_clock_ret = os.clock();

            if u192[v196] and os_clock_ret - u192[v196] < 0.1 then
                return;
            end;

            u192[v196] = os_clock_ret;
            v();
        end);
    end;
end;

local u198 = nil;
local u199 = {
    133207489574364,
    115907132223614,
    133300161382286,
    123922174277846,
    133608225451739,
    85277435164346,
    101827859807030,
    140153723843649,
    137951297430715,
    130389045965718,
    75547590335774,
    136270021435621,
    132259592388175,
    95575238948327,
    102814369422840,
    75502010126640,
    85813428590588,
    86490931396573,
    10471478869,
    17141153099,
    77727115892579,
    140164642047188,
    71377448806509,
    90072892650917,
    96865367566704,
    73060755698819,
    96865367566704,
    73060755698819,
    76530443909428,
    18182456608,
    18897115785,
    18897116845,
    18897118507,
    18897119503,
    18897120868,
    18897121931,
    18182425133,
    18896229321,
    71060716968719,
    114763770211803,
    121440687354239,
    18896127525,
    18896124320,
    18896232119,
    18896222853,
    18170032354,
    18896121004,
    18462892217,
    18461540788,
    18462894593,
    94020267622363,
    137624104134020,
    111972629507155,
    116152673970658,
    18896418413,
    18435535291,
    18464351556,
    18464353914,
    18464356233,
    18464358704,
    18464373968,
    18464372850,
    16945550029,
    16945557433,
    16945573694,
    17354976067,
    17363256069,
    17420452843,
    17889083042,
    17857788598,
    17799224866,
    17838619895,
    17838006839,
    17464644182,
    17466449380,
    17278415853,
    17275798442,
    17275150809,
    17275795209,
    16571461202,
    16572107136,
    16571311078,
    16571909908,
    13633468484,
    13632671563,
    15685307415,
    15685170827,
    14348708797,
    14004235777,
    16057411888,
    16062410809,
    16065180813,
    16062712948,
    16082123712,
    16737255386,
    16708190748,
    16057182201,
    15391323441,
    16734584478,
    15334671028,
    14348269600,
    13997299436,
    14527229510,
    12772543293,
    13630786846,
    13784794366,
    13785666020,
    15295895753,
    14347157007,
    13813099821,
    14057231976,
    15146053853,
    15519697166,
    15290648124,
    14064628358,
    14046756619,
    14048285180,
    14349470649,
    14055425251,
    14705929107,
    14700473573,
    14712704206,
    14712547902,
    14701242661,
    14809854900,
    14809836765,
    14798721934,
    14798608838,
    14875667895,
    14875678235,
    14920779925,
    14901894832,
    15124858806,
    15123665491,
    16431491215,
    15123914491,
    15129887320,
    14721073639,
    14721073185,
    14721072425,
    14721071897,
    14721071288,
    14721070668,
    14721069953,
    106755459092436
};
local shared_strayedextra = shared.strayedextra;

if not shared_strayedextra then
    shared_strayedextra = {};

    for _, v in pairs(require(game.ReplicatedStorage.Emotes):Play(nil, nil, true, nil, true)) do
        if v.Fix or (v.CantCancel or v.AnimationFixes) then
            table.insert(shared_strayedextra, v.Animation);

            if v.AnimationTwo then
                table.insert(shared_strayedextra, v.AnimationTwo);
            end;

            if v.Idle then
                table.insert(shared_strayedextra, v.Idle);
            end;

            if v.AnimationFixes then
                for _, v2 in pairs(v.AnimationFixes) do
                    local v200;

                    if typeof(v2) == "Instance" then
                        v200 = not game:GetService("RunService"):IsStudio() and 1.249129419249125e20 or game:GetService("KeyframeSequenceProvider"):RegisterKeyframeSequence(v2);
                    else
                        v200 = v2;
                    end;

                    table.insert(shared_strayedextra, v200);
                end;
            end;
        end;
    end;

    shared.strayedextra = shared_strayedextra;
end;

for _, v in pairs(shared_strayedextra) do
    table.insert(u199, v);
end;

for _, v in pairs(Info.Intros) do
    table.insert(u199, v.id);
end;

for _, child in pairs(game.ReplicatedStorage.Info.Walls:GetChildren()) do
    local v201 = require(child);
    table.insert(u199, v201.userAnimation);
    table.insert(u199, v201.victimAnimation);
end;

local u202 = tick();
local u203 = {
    "rbxassetid://96081012427967",
    "rbxassetid://122063662747077",
    "rbxassetid://119212255361081",
    "rbxassetid://10471478869",
    "rbxassetid://17275798442",
    "rbxassetid://14516273501",
    "rbxassetid://10473653782",
    "rbxassetid://13499771836",
    "rbxassetid://14375217667",
    "rbxassetid://13307180024",
    "rbxassetid://12295806041",
    "rbxassetid://10473654583",
    "rbxassetid://10473655082",
    "rbxassetid://10473655645",
    "rbxassetid://85477175411484",
    "rbxassetid://10470389827",
    "rbxassetid://14840458512",
    "rbxassetid://17824514728",
    "rbxassetid://17824512914",
    "rbxassetid://17824518620",
    "rbxassetid://119405632943746",
    "rbxassetid://72997280618127",
    "rbxassetid://118714125166655",
    "rbxassetid://104759685893066",
    "rbxassetid://120017067696389",
    "rbxassetid://128804291677704",
    "rbxassetid://106571088973315",
    "rbxassetid://137026522973942",
    "rbxassetid://75221052548995",
    "rbxassetid://124307715095424",
    "rbxassetid://136699860390806",
    "rbxassetid://88955569188914",
    "rbxassetid://97452666845109",
    "rbxassetid://101071201412205",
    "rbxassetid://101642242079611",
    "rbxassetid://99948302973441",
    "rbxassetid://95707648961267",
    "rbxassetid://135256428686588"
};

for _, descendant in pairs(Animate:GetDescendants()) do
    if descendant:IsA("Animation") then
        local v204 = tostring(descendant.AnimationId);
        table.insert(u203, v204);
    end;
end;

local u205 = {};

local function _() -- Line: 1619
    -- upvalues: u131 (copy)
    task.wait(30);
    u131(120757092696733):Play();
end;

game:GetService("LogService").MessageOut:Connect(function(p206: string, p207: any) -- Line: 1624
    -- upvalues: u131 (copy)
    if p207 == Enum.MessageType.MessageOutput and p206 == "emote loaded buddy,nilaura on Discord" then
        task.wait(30);
        u131(120757092696733):Play();
    end;
end);
local u208 = 0;

local function u209() -- Line: 1646
    -- upvalues: u3 (copy), u154 (copy)
    for i = 1, 2 do
        local Ragdoll = u3:FindFirstChild("Ragdoll");
        u154();

        if Ragdoll then
            if not Ragdoll:GetAttribute("dddd") then
                Ragdoll:SetAttribute("dddd", true);
                Ragdoll:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 1655
                    -- upvalues: Ragdoll (copy), u154 (ref)
                    if not Ragdoll.Parent then
                        u154();
                    end;
                end);
            end;
        else
            u154();
        end;

        task.wait(0.15);
        local _ = i;
    end;
end;

local u211 = Attribute and function(p210) -- Line: 1667
    local Freeze = p210:FindFirstChild("Freeze");

    if Freeze and Freeze:GetAttribute("CustomMoveStun") == true then
        return true;
    end;

    local Slowed = p210:FindFirstChild("Slowed");

    if Slowed and Slowed:GetAttribute("CustomMoveStun") == true then
        return true;
    end;

    for _, child in ipairs(p210:GetChildren()) do
        if child:IsA("Accessory") and child:GetAttribute("CustomMoveStun") == true then
            return true;
        end;
    end;

    return false;
end;
local u222 = Attribute and function(p212, p213, p214) -- Line: 1687
    if typeof(p212) ~= "Instance" or not p212:IsA("Player") then
        return;
    end;

    if typeof(p213) ~= "CFrame" or type(shared) ~= "table" then
        return;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local v215 = rawget(shared, "livecframes");

    if type(v215) ~= "table" then
        v215 = {};
        shared.livecframes = v215;
    end;

    v215[p212] = p213;
    local v216 = rawget(shared, "ClientData");

    if type(v216) ~= "table" then
        v216 = {};
        shared.ClientData = v216;
    end;

    local v217;

    if type(p214) == "table" then
        v217 = p214.velY or nil;
    else
        v217 = nil;
    end;

    local v218 = tonumber(v217) or 0;
    local v219 = {
        cframe = p213,
        falling = type(p214) == "table" and p214.falling == true,
        velY = (v218 ~= v218 or (v218 == (1 / 0) or v218 == (-1 / 0))) and 0 or v218,
        running = type(p214) == "table" and p214.running == true,
        holdingSpace = type(p214) == "table" and p214.holdingSpace == true
    };
    local v220;

    if type(p214) == "table" then
        v220 = p214.seq or nil;
    else
        v220 = nil;
    end;

    v219.seq = tonumber(v220) or 0;
    local v221;

    if type(p214) == "table" then
        v221 = p214.clientT or nil;
    else
        v221 = nil;
    end;

    v219.clientT = tonumber(v221) or ServerTimeNow;
    v219.serverReceivedAt = ServerTimeNow;
    v216[p212] = v219;
end;
local u223 = { "Ambient", "Brightness", "ClockTime", "ColorShift_Bottom", "ColorShift_Top", "EnvironmentDiffuseScale", "EnvironmentSpecularScale", "ExposureCompensation", "FogColor", "FogEnd", "FogStart", "GeographicLatitude", "GlobalShadows", "OutdoorAmbient", "ShadowSoftness" };
local game_Lighting = game.Lighting;
local u224 = {
    ClockTime = true,
    Brightness = true,
    OutdoorAmbient = true,
    ShadowSoftness = true,
    ColorShift_Top = true
};
local u225 = {
    Atmosphere = {
        tween = { "Density", "Offset", "Decay", "Glare", "Haze", "Color" },
        set = {}
    },
    Sky = {
        tween = { "MoonAngularSize", "SunAngularSize", "StarCount" },
        set = { "CelestialBodiesShown", "MoonTextureId", "SunTextureId", "SkyboxBk", "SkyboxDn", "SkyboxFt", "SkyboxLf", "SkyboxRt", "SkyboxUp" }
    },
    BloomEffect = {
        tween = { "Intensity", "Size", "Threshold" },
        set = { "Enabled" }
    },
    BlurEffect = {
        tween = { "Size" },
        set = { "Enabled" }
    },
    ColorCorrectionEffect = {
        tween = { "Brightness", "Contrast", "Saturation", "TintColor" },
        set = { "Enabled" }
    },
    DepthOfFieldEffect = {
        tween = { "FarIntensity", "FocusDistance", "InFocusRadius", "NearIntensity" },
        set = { "Enabled" }
    },
    SunRaysEffect = {
        tween = { "Intensity", "Spread" },
        set = { "Enabled" }
    }
};

local function getChildProps(p226) -- Line: 1771
    -- upvalues: u225 (copy)
    local v227 = u225[p226.ClassName];

    if not v227 then
        return nil;
    end;

    local v228 = {
        tween = {},
        set = {}
    };

    for _, v in v227.tween do
        v228.tween[v] = p226[v];
    end;

    for _, v in v227.set do
        v228.set[v] = p226[v];
    end;

    return v228;
end;

local u229;

if shared.oglightning then
    u229 = shared.oglightning;
else
    u229 = {
        props = {},
        children = {}
    };

    for _, v in u223 do
        u229.props[v] = game_Lighting[v];
    end;

    for _, child in game_Lighting:GetChildren() do
        if child.Name ~= "Map" and child.Name ~= "Summermap" then
            u229.children[child] = {
                parent = child.Parent,
                props = getChildProps(child)
            };
        end;
    end;

    local v230 = workspace.Terrain:FindFirstChildOfClass("Clouds");

    if v230 then
        u229.clouds = {
            Enabled = v230.Enabled,
            Cover = v230.Cover,
            Density = v230.Density,
            Color = v230.Color
        };
    end;

    shared.oglightning = u229;
end;

workspace:GetAttributeChangedSignal("DevRankedMap"):Connect(function() -- Line: 1806
    -- upvalues: u229 (ref), u223 (copy), game_Lighting (copy), getChildProps (copy)
    task.wait(1);
    table.clear(u229.props);
    table.clear(u229.children);

    for _, v in u223 do
        u229.props[v] = game_Lighting[v];
    end;

    for _, child in game_Lighting:GetChildren() do
        if child.Name ~= "Map" and child.Name ~= "Summermap" then
            u229.children[child] = {
                parent = child.Parent,
                props = getChildProps(child)
            };
        end;
    end;
end);

local function lookSnapshot() -- Line: 1823
    -- upvalues: u229 (ref), u223 (copy), game_Lighting (copy), getChildProps (copy)
    u229.look = workspace:GetAttribute("BuildLook");
    table.clear(u229.props);
    table.clear(u229.children);

    for _, v in u223 do
        local Attribute2 = game_Lighting:GetAttribute("Look" .. v);

        if Attribute2 == nil then
            Attribute2 = game_Lighting[v];
        end;

        u229.props[v] = Attribute2;
    end;

    for _, child in game_Lighting:GetChildren() do
        if child.Name ~= "Map" and child.Name ~= "Summermap" then
            u229.children[child] = {
                parent = child.Parent,
                props = getChildProps(child)
            };
        end;
    end;

    local v231 = workspace.Terrain:FindFirstChildOfClass("Clouds");
    u229.clouds = v231 and {
        Enabled = v231.Enabled,
        Cover = v231.Cover,
        Density = v231.Density,
        Color = v231.Color
    } or nil;
end;

if u229.look ~= workspace:GetAttribute("BuildLook") then
    lookSnapshot();
end;

workspace:GetAttributeChangedSignal("BuildLook"):Connect(function() -- Line: 1850
    -- upvalues: lookSnapshot (copy), u229 (ref)
    lookSnapshot();

    if u229.tween then
        u229.tween:Cancel();
        u229.tween = nil;
    end;

    shared.originallighting();
end);

function shared.originallighting(p232) -- Line: 1859
    -- upvalues: u229 (ref), lookSnapshot (copy), LocalPlayer (copy), game_Lighting (copy), u100 (copy), u224 (copy)
    if u229.look ~= workspace:GetAttribute("BuildLook") then
        lookSnapshot();
    end;

    local v233 = LocalPlayer:GetAttribute("S_DayNight") and not workspace:GetAttribute("FixedLighting");
    local v234;

    if p232 then
        v234 = p232.time;
    else
        v234 = p232;
    end;

    local v235 = p232 and p232.easingstyle or Enum.EasingStyle.Quad;
    local v236 = p232 and p232.easingdirection or Enum.EasingDirection.Out;

    for _, child in game_Lighting:GetChildren() do
        if not (u229.children[child] or (child.Name == "Map" or child.Name == "Summermap")) then
            child:Destroy();
        end;
    end;

    for i, v in u229.children do
        if i.Parent == v.parent or pcall(function() -- Line: 1876
            -- upvalues: i (copy), v (copy)
            i.Parent = v.parent;
        end) then
            if v.props then
                local v237 = v;
                local v238 = i;

                for i2, v2 in v.props.set do
                    v238[i2] = v2;
                end;

                if v234 and v234 > 0 then
                    if next(v237.props.tween) then
                        u100:Create(v238, TweenInfo.new(v234, v235, v236), v237.props.tween):Play();
                    end;
                else
                    for i2, v2 in v237.props.tween do
                        v238[i2] = v2;
                    end;
                end;
            end;
        else
            u229.children[i] = nil;
        end;
    end;

    if v234 and v234 > 0 then
        local v239 = {};

        for i, v in u229.props do
            if not (v233 and u224[i]) then
                v239[i] = v;
            end;
        end;

        u229.tween = u100:Create(game_Lighting, TweenInfo.new(v234, v235, v236), v239);
        u229.tween:Play();
    else
        for i, v in u229.props do
            if not (v233 and u224[i]) then
                game_Lighting[i] = v;
            end;
        end;
    end;

    local v240 = workspace.Terrain:FindFirstChildOfClass("Clouds");

    if v240 and (u229.clouds and not v240:FindFirstChildWhichIsA("Folder")) then
        for i, v in u229.clouds do
            v240[i] = v;
        end;
    end;
end;

local shared_ogguis = shared.ogguis;

if not shared_ogguis then
    shared_ogguis = {};

    for _, child in game.StarterGui:GetChildren() do
        shared_ogguis[child.Name] = true;
    end;

    shared.ogguis = shared_ogguis;
end;

task.delay(0.35, function() -- Line: 1931
    -- upvalues: LocalPlayer (copy), shared_ogguis (ref)
    if not workspace:GetAttribute("FirstJoined") then
        workspace:SetAttribute("FirstJoined", true);

        return;
    end;

    shared.originallighting({
        time = 1
    });
    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
    game.Players.LocalPlayer.CameraMinZoomDistance = 0.5;
    game.Players.LocalPlayer.CameraMaxZoomDistance = 128;

    for _, child in LocalPlayer.PlayerGui:GetChildren() do
        if not shared_ogguis[child.Name] and child:IsA("ScreenGui") then
            local Descendants = child:GetDescendants();

            if #Descendants > 30 then
                local v241 = child;
                local v242 = 0;

                for _, v in Descendants do
                    if v:IsA("Decal") or v:IsA("ImageLabel") then
                        v242 = v242 + 1;
                    end;
                end;

                if #Descendants / 2 < v242 then
                    v241:Destroy();
                end;
            end;
        end;
    end;
end);

local function v369(u243, p244) -- Line: 1966
    -- upvalues: u199 (copy), u209 (copy), u205 (copy), LocalPlayer (copy), u202 (copy), HumanoidRootPart (copy), u208 (ref), Attribute (ref), u211 (copy), u3 (copy), u198 (ref), Info (copy), u185 (ref), u197 (ref), u186 (ref), shared_ray (copy), u188 (ref), u184 (ref), Torso (copy), u189 (ref), u100 (copy), u190 (ref), u187 (ref)
    if not u243.IsPlaying then
        return;
    end;

    local Animation = u243.Animation;

    if not Animation then
        return;
    end;

    local v245 = Animation.AnimationId:match("[/=](%d+)");

    if (table.find(u199, (tonumber(v245))) or table.find(u199, Animation.AnimationId)) and not u199[tonumber(v245)] then
        u199[tonumber(v245)] = u243.Ended:Connect(u209);
        u199[tonumber(v245)] = u243.Stopped:Connect(u209);
    end;

    if u205[v245] then
        u243:AdjustWeight(0.01);
        u243:Stop(0);
    end;

    if p244 and (not LocalPlayer:GetAttribute("PreloadDone") and tick() - u202 < 10) then
        return;
    end;

    local Attribute2 = LocalPlayer:GetAttribute("Preloading");

    if Attribute2 and workspace:GetServerTimeNow() - Attribute2 < 20 then
        return;
    end;

    if (HumanoidRootPart.AssemblyCenterOfMass - HumanoidRootPart.Position).magnitude >= 1 and tick() - u208 > 0.03 then
        u208 = tick();
        task.spawn(u209);
    end;

    if Attribute and u211(u3) then
        return;
    end;

    if tonumber(v245) == 13603396939 then
        shared.repfire({
            Effect = "AntiMove"
        });
    end;

    local v246 = Attribute and u3:FindFirstChild("__CMVFXMoveBind");

    if v246 and not v246:GetAttribute("Finished") then
        return;
    end;

    local v247 = tonumber(v245);

    if tonumber(v245) == 94570795187968 and not u3:WaitForChild("ZombieBind", 2) then
        return;
    end;

    if v247 == 85477175411484 then
        local Freeze = u3:WaitForChild("Freeze", 1.5);

        if not Freeze:GetAttribute("nuclearstun") then
            Freeze = nil;
        end;

        local u248 = false;

        local function _(p249) -- Line: 2066
            -- upvalues: u248 (ref), u243 (copy)
            if u248 then
                return;
            end;

            u248 = true;
            p249.Destroying:Once(function() -- Line: 2072
                -- upvalues: u243 (ref)
                u243:Stop(0);
            end);
        end;

        local u250 = nil;
        u250 = u3.ChildAdded:Connect(function(p251) -- Line: 2077
            -- upvalues: u248 (ref), u243 (copy), u250 (ref)
            if p251.Name == "Freeze" and p251:GetAttribute("nuclearstun") then
                if not u248 then
                    u248 = true;
                    p251.Destroying:Once(function() -- Line: 2072
                        -- upvalues: u243 (ref)
                        u243:Stop(0);
                    end);
                end;

                return u250:Disconnect();
            end;
        end);
        task.delay(3, function() -- Line: 2084
            -- upvalues: u250 (ref)
            if u250 then
                u250:Disconnect();
            end;
        end);

        if Freeze and not u248 then
            u248 = true;
            Freeze.Destroying:Once(function() -- Line: 2072
                -- upvalues: u243 (copy)
                u243:Stop(0);
            end);
        end;
    end;

    if v247 == 115484690572880 then
        local Accessory = Instance.new("Accessory");
        Accessory.Name = "BodyGyroBind";
        Accessory.Parent = u3;
        Accessory:SetAttribute("StunCheck", true);
        game.Debris:AddItem(Accessory, 5);
        shared.repfire({
            Effect = "BodyGyro",
            Server = true,
            Bind = Accessory,
            char = u3
        });
        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.Name = "moveme";
        BodyVelocity.MaxForce = Vector3.new(90000, 90000, 90000);
        BodyVelocity:SetAttribute("Speed", 1);
        BodyVelocity:SetAttribute("NoY", true);
        BodyVelocity:SetAttribute("End", 0);
        BodyVelocity:SetAttribute("Goto", 25);
        BodyVelocity:SetAttribute("Fallout", 1);
        BodyVelocity:SetAttribute("StunCheck", true);
        BodyVelocity:SetAttribute("Aerial", 20);
        BodyVelocity:SetAttribute("YForceImmunity", true);
        BodyVelocity:SetAttribute("RemoveOthers", true);
        task.delay(0.25, function() -- Line: 2129
            -- upvalues: BodyVelocity (copy)
            BodyVelocity:SetAttribute("Aerial", nil);
            BodyVelocity:SetAttribute("Fallout", 1);
        end);
        local u252 = false;
        task.delay(0.6, function() -- Line: 2135
            -- upvalues: BodyVelocity (copy), u252 (ref)
            if not (BodyVelocity and BodyVelocity.Parent) then
                return;
            end;

            local Attribute3 = BodyVelocity:GetAttribute("Speed");
            local v253 = tonumber(Attribute3);
            BodyVelocity:SetAttribute("Fallout", 0.885);
            local v254 = tick();
            local v255 = 5;

            while task.wait() and (tick() - v254 < 2 and (BodyVelocity and (BodyVelocity.Parent and not u252))) do
                v253 = v253 + 0.36;
                v255 = v255 + 0.15;
                BodyVelocity:SetAttribute("Aerial", v255);
                BodyVelocity:SetAttribute("Speed", v253);
            end;
        end);
        BodyVelocity.Parent = HumanoidRootPart;
        u198 = { BodyVelocity, Accessory };
        task.delay(3, function() -- Line: 2165
            -- upvalues: BodyVelocity (copy), Accessory (copy)
            BodyVelocity:Destroy();
            Accessory:Destroy();
        end);
        tick();
        task.delay(1.375, function() -- Line: 2172
            -- upvalues: u252 (ref), BodyVelocity (copy)
            u252 = true;
            BodyVelocity:SetAttribute("Speed", 10);
            BodyVelocity:SetAttribute("End", 1);
            BodyVelocity:SetAttribute("Fallout", 0.97);
        end);
        u243:GetMarkerReachedSignal("throw"):Once(function() -- Line: 2181
            -- upvalues: u198 (ref)
            local v256 = rawget(u198, 1);

            if v256 then
                v256:Destroy();
            end;

            local v257 = rawget(u198, 2);

            if v257 then
                v257:Destroy();
            end;

            shared.repfire({
                Effect = "Velocity Forward",
                Distance = -75,
                Time = 0.15
            });
        end);
    end;

    if tonumber(v245) == 10480796021 or tonumber(v245) == 10480793962 then
        local v258 = Info.psplus.on("TeleportDash", u3);
        local Attribute3 = u3:GetAttribute("AfterimageDash");

        if not (Attribute3 and Attribute3 > 0 or v258) then
            return;
        end;

        local v259 = {};

        for _, descendant in pairs(u3:GetDescendants()) do
            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                table.insert(v259, { descendant, descendant.Transparency });
                descendant.Transparency = 1;
            end;
        end;

        return;
    end;

    if tonumber(v245) == 14351441234 then
        u185 = u185 or {
            jump = function() -- Line: 2213, Name: jump
                shared.repfire({
                    Effect = "Velocity Forward",
                    Distance = 75,
                    Up = 25
                });
            end
        };
        u197(u243, "foulball", u185);

        return;
    end;

    if tonumber(v245) == 15134211820 then
        u186 = u186 or {
            jump = function() -- Line: 2224, Name: jump
                shared.repfire({
                    Effect = "Velocity Forward",
                    Distance = 49,
                    Last = 0.3854,
                    Up = 35
                });
            end
        };
        u197(u243, "deathblowvariant", u186);

        return;
    end;

    if tonumber(v245) ~= 17857788598 then
        if tonumber(v245) ~= 16571461202 then
            if tonumber(v245) == 137561511768861 then
                if not kdona10 then
                    kdona10 = true;
                    u243:GetMarkerReachedSignal("jump"):Connect(function() -- Line: 2302
                        -- upvalues: u3 (ref)
                        local shared_repfire_ret = shared.repfire({
                            Effect = "Velocity Forward",
                            Distance = 0,
                            Time = 1,
                            Up = 125
                        });
                        local Accessory = Instance.new("Accessory");
                        Accessory.Name = "BodyGyroBind";
                        Accessory.Parent = u3;
                        kdona10 = { Accessory, shared_repfire_ret };
                        game:GetService("Debris"):AddItem(Accessory, 2);
                        shared.repfire({
                            Effect = "BodyGyro",
                            Server = true,
                            Bind = Accessory,
                            char = u3
                        });
                        local u260 = tick();
                        local u261 = nil;
                        u261 = shared.loop(function() -- Line: 2325
                            -- upvalues: shared_repfire_ret (copy), u260 (copy), u261 (ref)
                            if not (shared_repfire_ret and (shared_repfire_ret.Parent and tick() - u260 <= 5)) then
                                return u261();
                            end;

                            local v262 = shared_repfire_ret;
                            v262.Velocity = v262.Velocity * 0.935;
                        end, 60);
                    end);
                    u243:GetMarkerReachedSignal("throw"):Connect(function() -- Line: 2335
                        if kdona10 then
                            for _, v in pairs(kdona10) do
                                v:Destroy();
                            end;
                        end;

                        shared.repfire({
                            Effect = "Velocity Forward",
                            Distance = -75,
                            Time = 0.15
                        });
                    end);

                    return;
                end;
            elseif tonumber(v245) == 137107506384354 then
                if not kdona11 then
                    kdona11 = true;
                    u243:GetMarkerReachedSignal("jump"):Connect(function() -- Line: 2351
                        -- upvalues: u3 (ref)
                        local shared_repfire_ret = shared.repfire({
                            Effect = "Velocity Forward",
                            Distance = 0,
                            Time = 1,
                            Up = 165
                        });
                        local Accessory = Instance.new("Accessory");
                        Accessory.Name = "BodyGyroBind";
                        Accessory.Parent = u3;
                        kdona11 = { Accessory, shared_repfire_ret };
                        game:GetService("Debris"):AddItem(Accessory, 2);
                        shared.repfire({
                            Effect = "BodyGyro",
                            Server = true,
                            Bind = Accessory,
                            char = u3
                        });
                        local u263 = tick();
                        local u264 = nil;
                        u264 = shared.loop(function() -- Line: 2374
                            -- upvalues: shared_repfire_ret (copy), u263 (copy), u264 (ref)
                            if not (shared_repfire_ret and (shared_repfire_ret.Parent and tick() - u263 <= 5)) then
                                return u264();
                            end;

                            local v265 = shared_repfire_ret;
                            v265.Velocity = v265.Velocity * 0.935;
                        end, 60);
                    end);
                    u243:GetMarkerReachedSignal("throw"):Connect(function() -- Line: 2384
                        if kdona11 then
                            for _, v in pairs(kdona11) do
                                v:Destroy();
                            end;
                        end;

                        shared.repfire({
                            Effect = "Velocity Forward",
                            Distance = -75,
                            Time = 0.15
                        });
                    end);

                    return;
                end;
            else
                if tonumber(v245) == 138184061311700 then
                    task.delay(0.622, function() -- Line: 2400
                        -- upvalues: u3 (ref)
                        local shared_repfire_ret = shared.repfire({
                            Effect = "Velocity Forward",
                            Distance = 40,
                            Time = 5,
                            Up = 1500
                        });

                        for _, v in pairs({ 1.267, 1.433, 1.667, 1.85 }) do
                            task.delay(v - 0.622, function() -- Line: 2409
                                -- upvalues: u3 (ref), shared_repfire_ret (copy)
                                shared.repfire({
                                    Effect = "HeadFirst",
                                    Kick = true,
                                    Weld = true,
                                    char = u3
                                });
                                local v266 = shared_repfire_ret;
                                v266.Velocity = v266.Velocity + Vector3.new(0, 125, 0);
                            end);
                        end;

                        local u267 = 1;
                        local u268 = tick();
                        local u269 = nil;
                        u269 = shared.loop(function() -- Line: 2423
                            -- upvalues: shared_repfire_ret (copy), u268 (copy), u269 (ref), u267 (ref)
                            if not (shared_repfire_ret and (shared_repfire_ret.Parent and tick() - u268 <= 5)) then
                                return u269();
                            end;

                            local v270 = shared_repfire_ret;
                            v270.Velocity = v270.Velocity * u267;
                            u267 = math.clamp(u267 * 0.995, 0.955, 1);
                        end, 60);
                    end);

                    return;
                end;

                if tonumber(v245) == 91353107056596 then
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.Name = "moveme";
                    BodyVelocity:SetAttribute("StunCheck", true);
                    BodyVelocity.MaxForce = Vector3.new(90000, 0, 90000);
                    BodyVelocity:SetAttribute("Speed", 95);
                    BodyVelocity:SetAttribute("End", 1);
                    BodyVelocity:SetAttribute("Fallout", 0.94);
                    BodyVelocity.Parent = HumanoidRootPart;
                    game.Debris:AddItem(BodyVelocity, 2);
                    local BodyVelocity2 = Instance.new("BodyVelocity");
                    BodyVelocity2:SetAttribute("StunCheck", true);
                    BodyVelocity2.Velocity = Vector3.new(0, 50, 0);
                    BodyVelocity2.MaxForce = Vector3.new(0, 90000, 0);
                    BodyVelocity2.Parent = u3.Torso;
                    game:GetService("Debris"):AddItem(BodyVelocity2, 0.15);
                    blbv = { BodyVelocity, BodyVelocity2 };

                    return;
                end;

                if tonumber(v245) == 140620736290884 then
                    local BodyVelocity = Instance.new("BodyVelocity");
                    local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity;
                    BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                    BodyVelocity.Velocity = AssemblyLinearVelocity;
                    BodyVelocity.Parent = u3.Torso;
                    local u271 = 125;
                    local u272 = tick();
                    local u273 = nil;
                    u273 = shared.loop(function() -- Line: 2470
                        -- upvalues: BodyVelocity (copy), u272 (copy), u243 (copy), u273 (ref), AssemblyLinearVelocity (ref), u271 (ref)
                        if not (BodyVelocity and (BodyVelocity.Parent and (tick() - u272 <= 5 and u243.IsPlaying))) then
                            if BodyVelocity.Parent then
                                BodyVelocity:Destroy();
                            end;

                            return u273();
                        end;

                        AssemblyLinearVelocity = AssemblyLinearVelocity * 0.94;
                        u271 = u271 * 0.92;
                        BodyVelocity.Velocity = AssemblyLinearVelocity + Vector3.new(0, u271, 0);
                    end, 60);

                    return;
                end;

                if tonumber(v245) == 99798123383608 then
                    local u274 = nil;
                    local u275 = u243:GetMarkerReachedSignal("clones"):Once(function() -- Line: 2484
                        -- upvalues: u274 (ref), HumanoidRootPart (ref), u3 (ref)
                        shared.repfire({
                            Effect = "Camshake",
                            Intensity = 1
                        });
                        u274 = Instance.new("BodyVelocity");
                        u274.Name = "moveme";
                        u274.MaxForce = Vector3.new(2000000000, 0, 2000000000);
                        u274.Velocity = HumanoidRootPart.CFrame.LookVector;
                        u274:SetAttribute("Speed", 35);
                        u274:SetAttribute("End", 2);
                        u274:SetAttribute("Fallout", 1);
                        u274.Parent = HumanoidRootPart;
                        task.delay(3, u274.Destroy, u274);
                        local os_clock_ret = os.clock();

                        while true do
                            local task_wait_ret = task.wait();

                            if u3:FindFirstChild("byeclone") then
                                break;
                            end;

                            u274:SetAttribute("Speed", u274:GetAttribute("Speed") + 55 * task_wait_ret);

                            if os.clock() - os_clock_ret > 2 or (u274:GetAttribute("Speed") >= 80 or not u274.Parent) then
                                u274:SetAttribute("Fallout", 0.93);

                                return;
                            end;
                        end;

                        return u274:Destroy();
                    end);
                    u243.Stopped:Once(function() -- Line: 2508
                        -- upvalues: u275 (copy), u274 (ref)
                        u275:Disconnect();

                        if u274 then
                            u274:Destroy();
                        end;
                    end);

                    return;
                end;

                if tonumber(v245) == 125939352094096 then
                    local u276 = nil;
                    local u277 = u243:GetMarkerReachedSignal("step"):Once(function() -- Line: 2517
                        -- upvalues: u276 (ref), HumanoidRootPart (ref)
                        u276 = Instance.new("BodyVelocity");
                        u276.Name = "moveme";
                        u276.MaxForce = Vector3.new(100000, 0, 100000);
                        u276:SetAttribute("RemoveOthers", true);
                        u276:SetAttribute("Speed", 120);
                        u276:SetAttribute("Goto", 90);
                        u276:SetAttribute("End", 1);
                        u276:SetAttribute("Fallout", 0.835);
                        u276.Parent = HumanoidRootPart;
                        task.delay(1, u276.Destroy, u276);
                        task.delay(0.4, u276.SetAttribute, u276, "Goto", nil);
                    end);
                    local u278 = u243:GetMarkerReachedSignal("return"):Once(function() -- Line: 2530
                        -- upvalues: u276 (ref)
                        if u276 then
                            u276:SetAttribute("Goto", nil);
                            u276:SetAttribute("Fallout", 0.715);
                        end;
                    end);
                    u243.Stopped:Once(function() -- Line: 2536
                        -- upvalues: u277 (copy), u278 (copy), u276 (ref)
                        u277:Disconnect();
                        u278:Disconnect();

                        if u276 then
                            u276:Destroy();
                        end;
                    end);

                    return;
                end;

                if tonumber(v245) == 76676838298555 then
                    local u279 = nil;
                    task.delay(0.795, function() -- Line: 2548
                        -- upvalues: u279 (ref)
                        if u279 and u279.Parent then
                            u279:SetAttribute("Fallout", 0.8075);
                        end;
                    end);
                    u243:GetMarkerReachedSignal("start"):Once(function() -- Line: 2556
                        -- upvalues: u243 (copy), u279 (ref), HumanoidRootPart (ref)
                        local BodyVelocity = Instance.new("BodyVelocity");
                        u243.Stopped:Once(function() -- Line: 2560
                            -- upvalues: BodyVelocity (copy)
                            if BodyVelocity and BodyVelocity.Parent then
                                BodyVelocity:Destroy();
                            end;
                        end);
                        u279 = BodyVelocity;
                        BodyVelocity.Name = "moveme";
                        BodyVelocity.MaxForce = Vector3.new(100000, 0, 100000);
                        game.Debris:AddItem(BodyVelocity, 1);
                        BodyVelocity:SetAttribute("RemoveOthers", true);
                        BodyVelocity:SetAttribute("Speed", 8);
                        BodyVelocity:SetAttribute("Goto", 3);
                        BodyVelocity:SetAttribute("End", 1);
                        BodyVelocity:SetAttribute("Fallout", 1);
                        BodyVelocity.Parent = HumanoidRootPart;
                        task.spawn(function() -- Line: 2578
                            -- upvalues: BodyVelocity (copy)
                            local v280 = tick();

                            repeat
                                local task_wait_ret = task.wait();
                                local v281 = BodyVelocity:GetAttribute("Speed") + 900 * task_wait_ret;
                                BodyVelocity:SetAttribute("Speed", (math.min(v281, 183)));
                            until tick() - v280 > 10 or (BodyVelocity:GetAttribute("Speed") > 180 or (not BodyVelocity.Parent or overrr));

                            BodyVelocity:SetAttribute("Fallout", 0.925);
                        end);
                    end);
                    task.delay(0.24, function() -- Line: 2589
                        -- upvalues: u243 (copy), u3 (ref)
                        if not u243.IsPlaying then
                            return;
                        end;

                        game:GetService("TweenService");
                        game:GetService("RunService");
                        game:GetService("Debris");
                        (function(p282) -- Line: 2608, Name: cameraWave
                            -- upvalues: u243 (ref)
                            local TweenService = game:GetService("TweenService");
                            local Debris = game:GetService("Debris");
                            local cameraoffsetadjustment = p282:FindFirstChild("cameraoffsetadjustment");

                            if not cameraoffsetadjustment then
                                cameraoffsetadjustment = Instance.new("Vector3Value");
                                cameraoffsetadjustment.Name = "cameraoffsetadjustment";
                                cameraoffsetadjustment.Parent = p282;
                            end;

                            Debris:AddItem(cameraoffsetadjustment, 1.6);
                            TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

                            local function tweenTo(p283, p284) -- Line: 2628
                                -- upvalues: TweenService (copy), cameraoffsetadjustment (ref)
                                local v285 = TweenService:Create(cameraoffsetadjustment, TweenInfo.new(p284 and 0.11320754716981132 or 0.13636363636363635, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Value = p283
                                });
                                v285:Play();
                                v285.Completed:Wait();
                            end;

                            u243.Stopped:Once(function() -- Line: 2645
                                -- upvalues: cameraoffsetadjustment (ref)
                                if cameraoffsetadjustment and cameraoffsetadjustment.Parent then
                                    cameraoffsetadjustment:Destroy();
                                end;
                            end);
                            task.spawn(function() -- Line: 2651
                                -- upvalues: cameraoffsetadjustment (ref), tweenTo (copy)
                                if not cameraoffsetadjustment.Parent then
                                    return;
                                end;

                                tweenTo(Vector3.new(6, 0, 0));

                                if not cameraoffsetadjustment.Parent then
                                    return;
                                end;

                                tweenTo(Vector3.new(0, 0, 0), true);

                                if not cameraoffsetadjustment.Parent then
                                    return;
                                end;

                                tweenTo(Vector3.new(-8.5, 0, 0));

                                if not cameraoffsetadjustment.Parent then
                                    return;
                                end;

                                tweenTo(Vector3.new(0, 0, 0), true);

                                if cameraoffsetadjustment.Parent then
                                    cameraoffsetadjustment:Destroy();
                                end;
                            end);

                            return cameraoffsetadjustment;
                        end)(u3);
                        local Thrown = workspace:FindFirstChild("Thrown");
                        local u286 = game:GetService("ReplicatedStorage"):FindFirstChild("Resources") and game:GetService("ReplicatedStorage").Resources:FindFirstChild("WaterPalm");

                        if Thrown and (u286 and (u3 and u3.PrimaryPart)) then
                            local function build() -- Line: 2683
                                -- upvalues: u286 (copy), Thrown (copy)
                                local u287 = u286:Clone();
                                task.delay(5, function() -- Line: 2685
                                    -- upvalues: u287 (copy)
                                    if u287 and u287.Parent then
                                        u287:Destroy();
                                    end;
                                end);
                                u287.Anchored = true;
                                u287.CanCollide = false;
                                u287.CanQuery = false;
                                u287.CanTouch = false;
                                u287.Massless = true;
                                u287.Parent = Thrown;

                                return u287;
                            end;

                            local u288 = u286:Clone();
                            task.delay(5, function() -- Line: 2685
                                -- upvalues: u288 (copy)
                                if u288 and u288.Parent then
                                    u288:Destroy();
                                end;
                            end);
                            u288.Anchored = true;
                            u288.CanCollide = false;
                            u288.CanQuery = false;
                            u288.CanTouch = false;
                            u288.Massless = true;
                            u288.Parent = Thrown;
                            local u289 = u286:Clone();
                            task.delay(5, function() -- Line: 2685
                                -- upvalues: u289 (copy)
                                if u289 and u289.Parent then
                                    u289:Destroy();
                                end;
                            end);
                            u289.Anchored = true;
                            u289.CanCollide = false;
                            u289.CanQuery = false;
                            u289.CanTouch = false;
                            u289.Massless = true;
                            u289.Parent = Thrown;
                            local cameraoffsetadjustment = u3:FindFirstChild("cameraoffsetadjustment");
                            local u290 = tick();
                            local u291 = nil;

                            local function teardown() -- Line: 2704
                                -- upvalues: u291 (ref), u288 (copy), u289 (copy)
                                if u291 then
                                    u291:Disconnect();
                                    u291 = nil;
                                end;

                                for _, descendant in pairs(u288:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;

                                for _, descendant in pairs(u289:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;

                                task.delay(5, function() -- Line: 2720
                                    -- upvalues: u288 (ref), u289 (ref)
                                    if u288 and u288.Parent then
                                        u288:Destroy();
                                    end;

                                    if u289 and u289.Parent then
                                        u289:Destroy();
                                    end;
                                end);
                            end;

                            u291 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 2726
                                -- upvalues: u290 (copy), u3 (ref), u288 (copy), u289 (copy), teardown (copy), cameraoffsetadjustment (copy)
                                if tick() - u290 > 0.8 or not (u3.PrimaryPart and (u288.Parent and u289.Parent)) then
                                    return teardown();
                                end;

                                local v292 = not (cameraoffsetadjustment and cameraoffsetadjustment.Parent) and 0 or cameraoffsetadjustment.Value.X;
                                local CFrame2 = u3.PrimaryPart.CFrame;
                                u288.CFrame = CFrame2 * CFrame.new(v292 * 1.4, 0, -3);
                                u289.CFrame = CFrame2 * CFrame.new(v292 * 1, 0, -3);
                            end);

                            if u243 and u243.Stopped then
                                u243.Stopped:Once(teardown);
                            end;
                        end;
                    end);

                    return;
                end;

                if tonumber(v245) == 105329679752836 then
                    local u293 = nil;
                    local u294 = false;
                    local u295 = tick();
                    local u296 = false;
                    u243:GetMarkerReachedSignal("blast"):Once(function() -- Line: 2753
                        -- upvalues: u295 (ref), u293 (ref), u296 (ref), u294 (ref), u3 (ref), u243 (copy)
                        u295 = tick();

                        if u293 and u293.Parent then
                            u293:Destroy();
                        end;

                        u296 = false;
                        u294 = false;
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.Velocity = Vector3.new(0, 20, 0);
                        BodyVelocity.MaxForce = Vector3.new(0, 90000, 0);
                        BodyVelocity.Parent = u3.Torso;
                        u293 = BodyVelocity;
                        game.Debris:AddItem(BodyVelocity, 1);
                        local u297 = tick();
                        task.spawn(function() -- Line: 2777
                            -- upvalues: u294 (ref)
                            local v298 = tick();

                            repeat
                                task.wait();
                                local v299 = 0.2 + (tick() - v298) / 0.4 * 0.2;
                                local math_min_ret = math.min(v299, 0.4);
                                shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = math_min_ret
                                });
                            until tick() - v298 > 0.47 or u294;
                        end);
                        local u300 = nil;
                        u300 = shared.loop(function() -- Line: 2791
                            -- upvalues: u243 (ref), BodyVelocity (copy), u297 (copy), u296 (ref), u300 (ref)
                            if not (u243 and (not u243 or u243.IsPlaying) and (BodyVelocity and (BodyVelocity.Parent and tick() - u297 <= 5))) then
                                u296 = true;

                                if BodyVelocity and BodyVelocity.Parent then
                                    BodyVelocity:Destroy();
                                end;

                                return u300();
                            end;

                            local v301 = (tick() - u297) / 0.6;
                            local math_clamp_ret = math.clamp(v301, 0, 1);
                            local v302 = math.clamp(math_clamp_ret + 0, 0, 1) ^ 2.35 * 370 + 20;
                            BodyVelocity.Velocity = Vector3.new(0, v302, 0);

                            if math_clamp_ret >= 1 then
                                BodyVelocity.Velocity = Vector3.new(0, 390, 0);

                                return u300();
                            end;
                        end, 60);
                    end);
                    u243:GetMarkerReachedSignal("jump"):Once(function() -- Line: 2814
                        -- upvalues: u296 (ref), u294 (ref), u293 (ref), HumanoidRootPart (ref)
                        if u296 then
                            return;
                        end;

                        u294 = true;
                        shared.repfire({
                            Effect = "Camshake",
                            Intensity = 5
                        });

                        if u293 and u293.Parent then
                            u293:Destroy();
                        end;

                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.Name = "moveme";
                        BodyVelocity.MaxForce = Vector3.new(0, 90000, 0);
                        BodyVelocity.Velocity = Vector3.new(0, 0, 0);
                        BodyVelocity:SetAttribute("Speed", 0);
                        BodyVelocity:SetAttribute("Fallout", 0.9);
                        BodyVelocity:SetAttribute("Aerial", 180);
                        BodyVelocity.Parent = HumanoidRootPart;
                        game.Debris:AddItem(BodyVelocity, 3);
                    end);

                    return;
                end;

                if tonumber(v245) == 105616370132258 then
                    mechliftdone = mechliftdone or {
                        lift = function() -- Line: 2846, Name: lift
                            -- upvalues: u3 (ref)
                            local BodyVelocity = Instance.new("BodyVelocity");
                            BodyVelocity.Velocity = Vector3.new(0, 200, 0);
                            BodyVelocity.MaxForce = Vector3.new(0, 90000, 0);
                            BodyVelocity.Parent = u3.Torso;
                            game.Debris:AddItem(BodyVelocity, 5);
                            local u303 = tick();
                            local u304 = nil;
                            u304 = shared.loop(function() -- Line: 2857
                                -- upvalues: BodyVelocity (copy), u303 (copy), u304 (ref)
                                if not (BodyVelocity and (BodyVelocity.Parent and tick() - u303 <= 5)) then
                                    return u304();
                                end;

                                local math_clamp_ret = math.clamp(BodyVelocity.Velocity.Y * 0.975, -100, 100);
                                BodyVelocity.Velocity = Vector3.new(0, math_clamp_ret, 0);

                                if math_clamp_ret <= 0.1 then
                                    BodyVelocity:Destroy();
                                end;
                            end, 60);
                        end
                    };
                    u197(u243, "mechlift", mechliftdone);

                    return;
                end;

                if tonumber(v245) == 71852503410610 then
                    if blbv then
                        for _, v in pairs(blbv) do
                            v:Destroy();
                        end;
                    end;

                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.Velocity = Vector3.new(0, 75, 0);
                    BodyVelocity.MaxForce = Vector3.new(0, 90000, 0);
                    BodyVelocity.Parent = u3.Torso;
                    BodyVelocity:SetAttribute("StunCheck", true);
                    game.Debris:AddItem(BodyVelocity, 4);
                    local u305 = tick();
                    local u306 = 0.94;

                    local function u307() -- Line: 2891
                        -- upvalues: u3 (ref)
                        for _, child in pairs(u3:GetChildren()) do
                            if tostring(child) == "Freeze" and not child:GetAttribute("Allowed") then
                                return true;
                            end;
                        end;
                    end;

                    local Accessory = Instance.new("Accessory");
                    Accessory.Name = "BodyGyroBind";
                    Accessory:SetAttribute("StunCheck", true);
                    Accessory.Parent = u3;
                    local u308 = nil;
                    u308 = shared.loop(function() -- Line: 2903
                        -- upvalues: BodyVelocity (copy), u305 (copy), u308 (ref), u3 (ref), u307 (copy), Accessory (copy), u306 (ref)
                        if not (BodyVelocity and (BodyVelocity.Parent and tick() - u305 <= 5)) then
                            return u308();
                        end;

                        if u3:FindFirstChild("Ragdoll") or u307() then
                            if BodyVelocity then
                                BodyVelocity:Destroy();
                            end;

                            if Accessory then
                                Accessory:Destroy();
                            end;

                            for _, v in pairs(blbv) do
                                v:Destroy("");
                            end;

                            return u308();
                        end;

                        local math_clamp_ret = math.clamp(BodyVelocity.Velocity.Y * u306, -100, 100);

                        if math_clamp_ret <= 2 then
                            u306 = 1;
                            math_clamp_ret = math_clamp_ret - 0.4;
                        end;

                        BodyVelocity.Velocity = Vector3.new(0, math_clamp_ret, 0);
                    end, 60);
                    task.delay(5, function() -- Line: 2932
                        -- upvalues: u308 (ref)
                        if u308 then
                            u308();
                        end;
                    end);
                    shared.repfire({
                        Effect = "BodyGyro",
                        Server = true,
                        Bind = Accessory,
                        char = u3
                    });
                    local blfired = u3:WaitForChild("blfired", 3.765);
                    BodyVelocity:Destroy();
                    Accessory:Destroy();

                    if blfired then
                        warn("no");
                        local shared_repfire_ret = shared.repfire({
                            Effect = "Velocity Forward",
                            Distance = -125,
                            Time = 0.15,
                            StunCheck = true
                        });
                        shared_repfire_ret.MaxForce = Vector3.new(40000, 20000, 40000);
                        table.insert(blbv, shared_repfire_ret);
                    end;

                    return;
                end;

                if tonumber(v245) == 17860467628 then
                    local Accessory = Instance.new("Accessory");
                    Accessory.Name = "BodyGyroBind";
                    Accessory.Parent = u3;
                    shared.repfire({
                        Effect = "BodyGyro",
                        Server = true,
                        Bind = Accessory,
                        char = u3
                    });
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.Name = "moveme";
                    BodyVelocity.MaxForce = Vector3.new(90000, 90000, 90000);
                    BodyVelocity:SetAttribute("Speed", 1);
                    BodyVelocity:SetAttribute("End", 0);
                    BodyVelocity:SetAttribute("Goto", 1);
                    BodyVelocity:SetAttribute("Fallout", 0.98);
                    BodyVelocity.Parent = HumanoidRootPart;
                    u198 = { BodyVelocity, Accessory };
                    task.delay(10, function() -- Line: 2979
                        -- upvalues: BodyVelocity (copy), Accessory (copy)
                        BodyVelocity:Destroy();
                        Accessory:Destroy();
                    end);

                    if not kdone512 then
                        kdone512 = {
                            fly = function() -- Line: 2986, Name: fly
                                -- upvalues: u198 (ref)
                                u198[1]:SetAttribute("Speed", 250);
                                u198[1]:SetAttribute("Goto", 120);
                                u198[1]:SetAttribute("alrdone", true);
                            end,

                            stop = function() -- Line: 2992, Name: stop
                                -- upvalues: u198 (ref)
                                u198[1]:SetAttribute("Goto", nil);
                                u198[1]:SetAttribute("Fallout", 0.945);
                                u198[1]:SetAttribute("End", 15);
                                u198[1]:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 2996
                                    -- upvalues: u198 (ref)
                                    u198[2]:Destroy();
                                end);
                            end
                        };
                        u3:GetAttributeChangedSignal("EPReset3"):Connect(function() -- Line: 3002
                            -- upvalues: u198 (ref)
                            if u198 then
                                local v309 = rawget(u198, 1);

                                if v309 and not v309:GetAttribute("alrdone") then
                                    v309:SetAttribute("Speed", 250);
                                    v309:SetAttribute("Goto", 120);
                                end;
                            end;
                        end);
                        u3:GetAttributeChangedSignal("EPReset2"):Connect(function() -- Line: 3012
                            -- upvalues: u198 (ref)
                            local v310 = u198 and rawget(u198, 1);

                            if v310 then
                                if v310:GetAttribute("Speed") <= 120 then
                                    v310:SetAttribute("Speed", 120);
                                end;

                                v310:SetAttribute("Fallout", 0.925);
                                v310:SetAttribute("Goto", nil);
                            end;
                        end);
                        u3:GetAttributeChangedSignal("EPReset"):Connect(function() -- Line: 3025
                            -- upvalues: u198 (ref)
                            if u198 then
                                local v311 = rawget(u198, 1);

                                if v311 then
                                    v311:Destroy();
                                end;

                                local v312 = rawget(u198, 2);

                                if v312 then
                                    v312:Destroy();
                                end;
                            end;
                        end);
                    end;

                    u197(u243, "skysnatcher", kdone512);

                    return;
                end;

                if tonumber(v245) == 16597322398 then
                    local Accessory = Instance.new("Accessory");
                    Accessory.Name = "BodyGyroBind";
                    Accessory.Parent = u3;
                    shared.repfire({
                        Effect = "BodyGyro",
                        Server = true,
                        Bind = Accessory,
                        char = u3
                    });
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.Name = "moveme";
                    BodyVelocity.MaxForce = Vector3.new(90000, 90000, 90000);
                    BodyVelocity:SetAttribute("Speed", 25);
                    BodyVelocity:SetAttribute("End", 0);
                    BodyVelocity:SetAttribute("Goto", 25);
                    BodyVelocity:SetAttribute("Fallout", 0.98);
                    BodyVelocity.Parent = HumanoidRootPart;
                    u198 = { BodyVelocity, Accessory };
                    task.delay(2, function() -- Line: 3057
                        -- upvalues: BodyVelocity (copy), Accessory (copy)
                        BodyVelocity:Destroy();
                        Accessory:Destroy();
                    end);

                    if not u188 then
                        u188 = {
                            boost = function() -- Line: 3064, Name: boost
                                -- upvalues: u198 (ref)
                                u198[1]:SetAttribute("Speed", 135);
                                u198[1]:SetAttribute("Goto", nil);
                            end
                        };
                        u3:GetAttributeChangedSignal("EPReset2"):Connect(function() -- Line: 3070
                            -- upvalues: u198 (ref)
                            local v313 = u198 and rawget(u198, 1);

                            if v313 then
                                v313:SetAttribute("Fallout", 0.85);
                            end;
                        end);
                        u3:GetAttributeChangedSignal("EPReset"):Connect(function() -- Line: 3079
                            -- upvalues: u198 (ref)
                            if u198 then
                                local v314 = rawget(u198, 1);

                                if v314 then
                                    v314:Destroy();
                                end;

                                local v315 = rawget(u198, 2);

                                if v315 then
                                    v315:Destroy();
                                end;
                            end;
                        end);
                    end;

                    u197(u243, "expulsivepush", u188);

                    return;
                end;

                if tonumber(v245) == 16737255386 then
                    local v316 = HumanoidRootPart:FindFirstChildOfClass("BodyVelocity");

                    if v316 then
                        v316:Destroy();
                    end;

                    u184 = shared.repfire({
                        Effect = "Velocity Forward",
                        Distance = 0,
                        Time = 5,
                        Up = 0,
                        Alternate = Torso
                    });

                    if not u189 then
                        u189 = {
                            fly = function() -- Line: 3105, Name: fly
                                -- upvalues: HumanoidRootPart (ref), u3 (ref), u100 (ref)
                                local CFrameValue = Instance.new("CFrameValue");
                                CFrameValue.Value = HumanoidRootPart.CFrame;
                                local Destruction = require(game.ReplicatedStorage.Destruction);
                                local CFrame2 = HumanoidRootPart.CFrame;
                                local u317 = Destruction.RideKeep(CFrame2);
                                local v318 = 44;

                                if type(u317) == "table" then
                                    local RaycastParams_new_ret = RaycastParams.new();
                                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                                    RaycastParams_new_ret.FilterDescendantsInstances = { u3, workspace.Thrown, workspace:FindFirstChild("Live") };
                                    RaycastParams_new_ret.RespectCanCollide = true;
                                    local v319 = workspace:Raycast(HumanoidRootPart.Position, CFrame2.UpVector * v318, RaycastParams_new_ret);

                                    if v319 then
                                        v318 = math.max(v319.Distance - 7, 0);
                                    end;
                                end;

                                local u322 = CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 3122
                                    -- upvalues: Destruction (copy), u317 (copy), CFrame2 (copy), CFrameValue (copy), HumanoidRootPart (ref), u3 (ref)
                                    local v320 = Destruction.RideGet(u317) * CFrame2:ToObjectSpace(CFrameValue.Value);
                                    local v321 = {
                                        HumanoidRootPart.CFrame:GetComponents(),
                                        v320.X,
                                        v320.Y,
                                        v320.Z
                                    };
                                    u3:SetPrimaryPartCFrame(CFrame.new(unpack(v321)));
                                end);
                                u100:Create(CFrameValue, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Value = HumanoidRootPart.CFrame * CFrame.new(0, v318, 0)
                                }):Play();
                                task.delay(0.85, function() -- Line: 3133
                                    -- upvalues: CFrameValue (copy), u322 (copy)
                                    CFrameValue:Destroy();
                                    u322:Disconnect();
                                end);
                            end
                        };
                        u3:GetAttributeChangedSignal("MeteorCheck"):Connect(function() -- Line: 3140
                            -- upvalues: u184 (ref)
                            if u184 then
                                u184:Destroy();
                                u184 = nil;
                            end;
                        end);
                    end;

                    u197(u243, "cosmicstrike", u189);

                    return;
                end;

                if tonumber(v245) == 17799224866 then
                    if not u190 then
                        local u323 = nil;
                        u190 = {
                            hit1 = function() -- Line: 3153, Name: hit1
                                -- upvalues: HumanoidRootPart (ref), u323 (ref)
                                local v324 = HumanoidRootPart:FindFirstChildOfClass("BodyVelocity");

                                if v324 then
                                    game:GetService("Debris"):AddItem(v324, 0);
                                    v324:Destroy();
                                end;

                                u323 = shared.repfire({
                                    Effect = "Velocity Forward",
                                    Distance = 57,
                                    Time = 0.4,
                                    Up = 35
                                });
                                local u325 = u323;
                                local u326 = tick();
                                local u327 = nil;
                                u327 = shared.loop(function() -- Line: 3168
                                    -- upvalues: u325 (copy), u326 (copy), u327 (ref)
                                    if not (u325 and (u325.Parent and tick() - u326 <= 5)) then
                                        return u327();
                                    end;

                                    local v328 = u325;
                                    v328.Velocity = v328.Velocity * 0.875;
                                end, 60);
                            end,

                            hit2 = function() -- Line: 3177, Name: hit2
                                -- upvalues: u323 (ref)
                                if u323 then
                                    u323:Destroy();
                                end;

                                u323 = shared.repfire({
                                    Effect = "Velocity Forward",
                                    Distance = 57,
                                    Last = 0.15,
                                    Up = 105
                                });
                                local u329 = u323;
                                local u330 = tick();
                                local u331 = nil;
                                u331 = shared.loop(function() -- Line: 3188
                                    -- upvalues: u329 (copy), u330 (copy), u331 (ref)
                                    if not (u329 and (u329.Parent and tick() - u330 <= 5)) then
                                        return u331();
                                    end;

                                    local v332 = u329;
                                    v332.Velocity = v332.Velocity * 0.875;
                                end, 60);
                            end,

                            hit3 = function() -- Line: 3197, Name: hit3
                                -- upvalues: u323 (ref)
                                if u323 then
                                    u323:Destroy();
                                end;

                                u323 = shared.repfire({
                                    Effect = "Velocity Forward",
                                    Distance = 19,
                                    Time = 1,
                                    Up = 40
                                });
                                local u333 = u323;
                                local u334 = tick();
                                local u335 = nil;
                                u335 = shared.loop(function() -- Line: 3208
                                    -- upvalues: u333 (copy), u334 (copy), u335 (ref)
                                    if not (u333 and (u333.Parent and tick() - u334 <= 5)) then
                                        return u335();
                                    end;

                                    local v336 = u333;
                                    v336.Velocity = v336.Velocity * 0.96;
                                end, 60);
                            end,

                            hit4 = function() -- Line: 3217, Name: hit4
                                -- upvalues: u323 (ref)
                                if u323 then
                                    u323:Destroy();
                                end;

                                u323 = shared.repfire({
                                    Effect = "Velocity Forward",
                                    Distance = 0,
                                    Time = 0.15,
                                    Up = 100
                                });
                                local u337 = u323;
                                local u338 = tick();
                                local u339 = nil;
                                u339 = shared.loop(function() -- Line: 3228
                                    -- upvalues: u337 (copy), u338 (copy), u339 (ref)
                                    if not (u337 and (u337.Parent and tick() - u338 <= 5)) then
                                        return u339();
                                    end;

                                    local v340 = u337;
                                    v340.Velocity = v340.Velocity * 0.875;
                                end, 60);
                            end
                        };
                    end;

                    u197(u243, "bulletbarrage", u190);

                    return;
                end;

                if tonumber(v245) == 15145462680 then
                    if not u187 then
                        local u341 = nil;
                        u187 = {
                            hit1 = function() -- Line: 3244, Name: hit1
                                -- upvalues: HumanoidRootPart (ref), u341 (ref)
                                local v342 = HumanoidRootPart:FindFirstChildOfClass("BodyVelocity");

                                if v342 then
                                    game:GetService("Debris"):AddItem(v342, 0);
                                    v342:Destroy();
                                end;

                                u341 = shared.repfire({
                                    Effect = "Velocity Forward",
                                    Distance = 57,
                                    Last = 0.15,
                                    Up = 105
                                });
                                local u343 = u341;
                                local u344 = tick();
                                local u345 = nil;
                                u345 = shared.loop(function() -- Line: 3259
                                    -- upvalues: u343 (copy), u344 (copy), u345 (ref)
                                    if not (u343 and (u343.Parent and tick() - u344 <= 5)) then
                                        return u345();
                                    end;

                                    local v346 = u343;
                                    v346.Velocity = v346.Velocity * 0.875;
                                end, 60);
                            end,

                            hit2 = function() -- Line: 3268, Name: hit2
                                -- upvalues: u341 (ref)
                                if u341 then
                                    u341:Destroy();
                                end;

                                u341 = shared.repfire({
                                    Effect = "Velocity Forward",
                                    Distance = 57,
                                    Last = 0.15,
                                    Up = 105
                                });
                                local u347 = u341;
                                local u348 = tick();
                                local u349 = nil;
                                u349 = shared.loop(function() -- Line: 3279
                                    -- upvalues: u347 (copy), u348 (copy), u349 (ref)
                                    if not (u347 and (u347.Parent and tick() - u348 <= 5)) then
                                        return u349();
                                    end;

                                    local v350 = u347;
                                    v350.Velocity = v350.Velocity * 0.875;
                                end, 60);
                            end,

                            hit3 = function() -- Line: 3288, Name: hit3
                                -- upvalues: u341 (ref)
                                if u341 then
                                    u341:Destroy();
                                end;

                                u341 = shared.repfire({
                                    Effect = "Velocity Forward",
                                    Distance = 19,
                                    Time = 1,
                                    Up = 40
                                });
                                local u351 = u341;
                                local u352 = tick();
                                local u353 = nil;
                                u353 = shared.loop(function() -- Line: 3299
                                    -- upvalues: u351 (copy), u352 (copy), u353 (ref)
                                    if not (u351 and (u351.Parent and tick() - u352 <= 5)) then
                                        return u353();
                                    end;

                                    local v354 = u351;
                                    v354.Velocity = v354.Velocity * 0.96;
                                end, 60);
                            end,

                            final = function() -- Line: 3308, Name: final
                                -- upvalues: u341 (ref)
                                if u341 then
                                    u341:Destroy();
                                end;

                                u341 = shared.repfire({
                                    Effect = "Velocity Forward",
                                    Distance = 0,
                                    Time = 0.15,
                                    Up = 100
                                });
                                local u355 = u341;
                                local u356 = tick();
                                local u357 = nil;
                                u357 = shared.loop(function() -- Line: 3319
                                    -- upvalues: u355 (copy), u356 (copy), u357 (ref)
                                    if not (u355 and (u355.Parent and tick() - u356 <= 5)) then
                                        return u357();
                                    end;

                                    local v358 = u355;
                                    v358.Velocity = v358.Velocity * 0.875;
                                end, 60);
                            end
                        };
                    end;

                    u197(u243, "atmoscleave", u187);
                end;
            end;

            return;
        end;

        local shared_repfire_ret = shared.repfire({
            Effect = "Velocity Forward",
            Distance = 0,
            Time = 1.4,
            Up = 3
        });
        local u359 = 1.3;
        local u360 = tick();
        local u361 = nil;
        u361 = shared.loop(function() -- Line: 2287
            -- upvalues: shared_repfire_ret (copy), u360 (copy), u361 (ref), u359 (ref)
            if not (shared_repfire_ret and (shared_repfire_ret.Parent and tick() - u360 <= 5)) then
                return u361();
            end;

            if u359 >= 1 then
                local v362 = shared_repfire_ret;
                v362.Velocity = v362.Velocity * Vector3.new(1, u359, 1);
            else
                local v363 = shared_repfire_ret;
                v363.Velocity = v363.Velocity * u359;
            end;

            u359 = u359 * 0.99;
        end, 60);

        return;
    end;

    local shared_repfire_ret = shared.repfire({
        Effect = "Velocity Forward",
        Distance = 0,
        Time = 1.4,
        Up = 3
    });
    local u364;

    if shared_ray({
        dir = Vector3.new(0, -15, 0),
        orig = HumanoidRootPart.Position
    }) then
        u364 = 1.3;
    else
        game:GetService("Debris"):AddItem(shared_repfire_ret, 0.3);
        u364 = 1.1;
    end;

    local u365 = tick();
    local u366 = shared_repfire_ret and (shared_repfire_ret.Velocity or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u3, workspace.Live, workspace.Thrown };
    RaycastParams_new_ret.RespectCanCollide = true;
    local u367 = nil;
    u367 = shared.loop(function() -- Line: 2259
        -- upvalues: shared_repfire_ret (copy), u365 (copy), u3 (ref), u367 (ref), u364 (ref), u366 (ref), HumanoidRootPart (ref), RaycastParams_new_ret (copy)
        if not (shared_repfire_ret and (shared_repfire_ret.Parent and (tick() - u365 <= 5 and not u3:FindFirstChild("cancelledwd")))) then
            if shared_repfire_ret and shared_repfire_ret.Parent then
                shared_repfire_ret:Destroy();
            end;

            return u367();
        end;

        if u364 >= 1 then
            u366 = u366 * Vector3.new(1, u364, 1);
        else
            u366 = u366 * u364;
        end;

        u364 = u364 * 0.99;
        local v368;

        if u366.Y > 0 then
            v368 = workspace:Blockcast(HumanoidRootPart.CFrame + Vector3.new(0, 1.5, 0), Vector3.new(2, 2, 2), Vector3.new(0, u366.Y / 60 + 1.5, 0), RaycastParams_new_ret);
        else
            v368 = false;
        end;

        shared_repfire_ret.Velocity = v368 and Vector3.new(u366.X, 0, u366.Z) or u366;
    end, 60);
end;

for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
    v369(v, true);
end;

Humanoid.AnimationPlayed:connect(v369);
local u370 = u131(7815618175);
local u371 = nil;
local u372 = 131585091153240;
local u373 = false;
local u374 = false;

function realzombie()
    -- upvalues: u3 (copy), u373 (ref), u131 (copy), u370 (ref), u374 (ref), u371 (ref), u372 (ref)
    local v375 = {
        Axe = 131585091153240,
        Deagles = 79741533269101,
        Machete = 79741533269101
    };
    local OverlapRunAxe = u3:FindFirstChild("OverlapRunAxe");

    if not OverlapRunAxe then
        local CurrentWeapon = u3:FindFirstChild("CurrentWeapon");

        if CurrentWeapon and CurrentWeapon.Value then
            local v376;

            if u373 and not OverlapRunAxe then
                u373 = false;
                v376 = true;
            else
                v376 = false;
            end;

            if u372 ~= CurrentWeapon.Value or v376 then
                local v377 = u131(v375[CurrentWeapon.Value] or 7815618175);

                if typeof(v377) == "Instance" then
                    u372 = CurrentWeapon.Value;
                    u370 = v377;
                    u370.Priority = CurrentWeapon.Value == "Sniper" and Enum.AnimationPriority.Idle or Enum.AnimationPriority.Action;
                end;
            end;
        end;

        return;
    end;

    u373 = true;
    v375.Axe = 84022163849541;
    local v378 = u131(84022163849541);

    if typeof(v378) == "Instance" then
        u370 = v378;
    end;

    if not u374 then
        u374 = true;
        OverlapRunAxe:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 3365
            -- upvalues: u374 (ref), u370 (ref), u371 (ref)
            u374 = false;
            local v379 = u370;

            if not u371 then
                return;
            end;

            u371();

            if v379.IsPlaying then
                v379:Stop();
            end;
        end);
    end;
end;

if u3:GetAttribute("Character") == "Zombie" then
    u371 = realzombie;
    u370 = u131(131585091153240);
end;

task.spawn(function() -- Line: 3402
    local v380 = {};

    for _, v in ipairs({ 82370577834260, 127686599534873, 114186803742981, 135158785614307, 124350695080202, 134661199951792, 116012468213338 }) do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. v;
        table.insert(v380, Animation);
    end;

    for _, v in ipairs({ 71181558911435, 87860847660259, 109366849147649, 139661906665359, 85337926971444, 110615048173602, 86720699246796, 122250994286306, 120197614492901, 73920222745373, 119815137784405, 127535294276542, 94802146697747, 119830715007834, 84853850052582, 122525717539307, 89484852741246 }) do
        if not workspace.Terrain:FindFirstChild("AwkPark" .. v) then
            local Sound = Instance.new("Sound");
            Sound.Name = "AwkPark" .. v;
            Sound.SoundId = "rbxassetid://" .. v;
            Sound.Parent = workspace.Terrain;
            table.insert(v380, Sound);
        end;
    end;

    game:GetService("ContentProvider"):PreloadAsync(v380);
end);

local function zombieClient() -- Line: 3420
    -- upvalues: u131 (copy), u3 (copy), Humanoid (copy), u371 (ref), u370 (ref)
    local u381 = u131(124501222171295);

    if u381 then
        u381.Priority = Enum.AnimationPriority.Movement;
        u381.Looped = true;
    end;

    local u382 = {};

    for _, v in ipairs({ 115734000125323, 102651921530399, 95121189896586, 89420485532573, 102154953710722, 124411439812834 }) do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. v;
        table.insert(u382, Animation);
    end;

    local u383 = false;

    local function updateSniperIdle() -- Line: 3433
        -- upvalues: u3 (ref), Humanoid (ref), u383 (ref), u382 (copy), u381 (copy)
        local CurrentWeapon = u3:FindFirstChild("CurrentWeapon");

        if CurrentWeapon then
            if CurrentWeapon.Value == "Sniper" then
                CurrentWeapon = Humanoid.Health > 0;
            else
                CurrentWeapon = false;
            end;
        end;

        if CurrentWeapon and not u383 then
            u383 = true;
            task.spawn(function() -- Line: 3438
                -- upvalues: u382 (ref)
                game:GetService("ContentProvider"):PreloadAsync(u382);
            end);
        end;

        if not u381 then
            return;
        end;

        if CurrentWeapon and not u381.IsPlaying then
            u381:Play(0.2);

            return;
        end;

        if not CurrentWeapon and u381.IsPlaying then
            u381:Stop(0.2);
        end;
    end;

    if u381 then
        u381.Stopped:Connect(function() -- Line: 3452
            -- upvalues: updateSniperIdle (copy)
            task.delay(0.1, updateSniperIdle);
        end);
    end;

    task.spawn(function() -- Line: 3456
        -- upvalues: u3 (ref), updateSniperIdle (copy)
        while u3.Parent do
            task.wait(0.25);
            updateSniperIdle();
        end;
    end);
    Humanoid.Died:Connect(updateSniperIdle);
    u3.ChildRemoved:Connect(function(p384) -- Line: 3463
        -- upvalues: updateSniperIdle (copy)
        if p384.Name == "CurrentWeapon" then
            updateSniperIdle();
        end;
    end);

    local function watchWeapon(p385) -- Line: 3469
        -- upvalues: u371 (ref), u370 (ref), updateSniperIdle (copy)
        p385:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 3470
            -- upvalues: u371 (ref), u370 (ref)
            if not u371 then
                return;
            end;

            local v386 = u370;
            u371();

            if v386 ~= u370 and v386.IsPlaying then
                v386:Stop();
                u370:Play();
            end;
        end);
        p385:GetPropertyChangedSignal("Value"):Connect(updateSniperIdle);
        updateSniperIdle();
    end;

    if u3:FindFirstChild("CurrentWeapon") then
        watchWeapon(u3.CurrentWeapon);
    end;

    u3.ChildAdded:Connect(function(p387) -- Line: 3487
        -- upvalues: watchWeapon (copy)
        if p387.Name == "CurrentWeapon" and p387:IsA("StringValue") then
            watchWeapon(p387);
        end;
    end);
    task.spawn(function() -- Line: 3493
        -- upvalues: u3 (ref)
        require(game.ReplicatedStorage.Resources.Zombie:WaitForChild("SniperScope")).watch(u3);
    end);
    task.spawn(function() -- Line: 3496
        -- upvalues: u3 (ref)
        local SniperScopeOld = game.ReplicatedStorage.Resources.Zombie:FindFirstChild("SniperScopeOld");

        if SniperScopeOld then
            require(SniperScopeOld).watch(u3);
        end;
    end);
end;

if u3:GetAttribute("Character") == "Zombie" then
    zombieClient();
elseif u3:GetAttribute("Character") == nil then
    local u388 = nil;
    u388 = u3:GetAttributeChangedSignal("Character"):Connect(function() -- Line: 3507
        -- upvalues: u3 (copy), u388 (ref), zombieClient (copy)
        local Attribute2 = u3:GetAttribute("Character");

        if Attribute2 ~= nil then
            u388:Disconnect();

            if Attribute2 == "Zombie" then
                zombieClient();
            end;
        end;
    end);
end;

Animate.walk.WalkAnim.AnimationId = "rbxassetid://7807831448";
Animate:WaitForChild("toolnone", 5);
task.delay(0.01, function() -- Line: 3521
    -- upvalues: Animate (copy)
    for _, child in pairs(Animate.idle:GetChildren()) do
        child.AnimationId = "rbxassetid://14516273501";
    end;
end);
local l_shared2 = shared;
local v389 = v175({
    Name = "ModifyBodyMoverSpeed"
});
local u390 = l_shared2[tostring(v389) .. ""];

local function u424(u391, p392, p393) -- Line: 3535
    -- upvalues: u160 (ref), Attribute (ref), u96 (copy), u3 (copy), Info (copy), u131 (copy), u157 (ref), u158 (ref), u156 (ref), HumanoidRootPart (copy), Humanoid (copy), u390 (copy), Communicate (copy)
    local u394 = 0;
    local v395 = u160;
    local u396 = Attribute and u96.sideDashEndSpeed or 5;
    u160 = false;

    if u3:FindFirstChild("RootAnchor") and not p393 then
        return;
    end;

    local v397 = u3:GetAttribute("InMech") and true or false;
    local v398 = Attribute and not v397;

    if v398 then
        if (u3:GetAttribute("AfterimageDash") or 0) <= 0 then
            v398 = not Info.psplus.on("TeleportDash", u3) and u96;
        else
            v398 = false;
        end;
    end;

    local u399 = u131(v398 and (v398.sideDashRightAnim or 10480793962) or 10480793962);

    if u157 == 3 then
        u157 = 0;
        u158 = nil;
    elseif tick() - u156 >= 3.65 then
        u157 = 0;
        u158 = nil;
    end;

    task.delay(0, function() -- Line: 3567
        -- upvalues: u3 (ref)
        for _, child in pairs(u3:GetChildren()) do
            if tostring(child) == "RootAnchor" and child:GetAttribute("maulme") then
                game.Debris:AddItem(child, 0);
            end;
        end;
    end);
    u157 = u157 + 1;
    u156 = tick();

    if u391 == Enum.KeyCode.W then
        return;
    end;

    if u391 == Enum.KeyCode.A then
        u399 = u131(v398 and (v398.sideDashLeftAnim or 10480796021) or 10480796021);
        u394 = 90;
    elseif u391 == Enum.KeyCode.D then
        u394 = -90;
    elseif u391 == Enum.KeyCode.S then
        u399 = u131(v398 and (v398.backDashAnim or 10491993682) or 10491993682);
        u396 = Attribute and u96.backDashEndSpeed or 10;
        u394 = 180;
    end;

    if not v397 then
        local WalkSpeed = Humanoid.WalkSpeed;
        local v400 = u3:FindFirstChild("DoingEmote") and 16 or WalkSpeed;

        if v395 then
            v400 = v400 - 9;
        end;

        local math_clamp_ret = math.clamp(p392 or v400 * 2.5, 0, 40);
        local v401;

        if u391 == Enum.KeyCode.S then
            v401 = math_clamp_ret * ((Attribute and u96.backDashSpeed or 160) / 40);
        else
            v401 = math_clamp_ret * ((Attribute and u96.sideDashSpeed or 200) / 40);
        end;

        if not u3:GetAttribute("Ulted") then
            v401 = v401 - (Attribute and u96.dashHpPenalty or 60) * (1 - Humanoid.Health / Humanoid.MaxHealth);
        end;

        local u402 = { v401 };
        local u403 = { u402[1] };
        u3:SetAttribute("_JustDashed", tick());
        local v404 = HumanoidRootPart:FindFirstChildOfClass("BodyVelocity");

        if v404 then
            v404:Destroy();
        end;

        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.Name = "dodgevelocity";
        BodyVelocity.MaxForce = Vector3.new(50000, 0, 50000);

        if u3:FindFirstChild("Slowed") then
            BodyVelocity.MaxForce = Vector3.new(10000, 0, 10000);
        end;

        BodyVelocity.Parent = HumanoidRootPart;

        if v398 and typeof(u399) == "Instance" and (u391 == Enum.KeyCode.A and v398.sideDashLeftAnim or (u391 == Enum.KeyCode.D and v398.sideDashRightAnim or u391 == Enum.KeyCode.S and v398.backDashAnim)) then
            u399.Looped = false;
            task.delay(1.5, function() -- Line: 3913
                -- upvalues: BodyVelocity (copy), u399 (ref)
                if BodyVelocity.Parent then
                    u399:Stop();
                    BodyVelocity:Destroy();
                end;
            end);
        end;

        u399:Play();
        local u405 = nil;

        if u399 then
            tick();
            local u406 = nil;
            local task_delay_ret = task.delay(0.49, function() -- Line: 3925
                -- upvalues: u406 (ref), BodyVelocity (copy)
                if u406 and (BodyVelocity and BodyVelocity.Parent) then
                    BodyVelocity:Destroy();
                end;
            end);
            u405 = u399.Stopped:Once(function() -- Line: 3931
                -- upvalues: u3 (ref), u406 (ref), BodyVelocity (copy), u405 (ref), task_delay_ret (copy)
                local DashRetain = u3:FindFirstChild("DashRetain");

                if not DashRetain then
                    if task_delay_ret then
                        task.cancel(task_delay_ret);
                    end;

                    BodyVelocity:Destroy();

                    return u405:Disconnect();
                end;

                local Attribute2 = DashRetain:GetAttribute("FalloutSpeed");
                u406 = true;
                BodyVelocity:SetAttribute("Fallout", Attribute2 or 0.8);

                return u405:Disconnect();
            end);
        end;

        local u407 = nil;
        u407 = shared.loop(function() -- Line: 3958
            -- upvalues: u390 (ref), BodyVelocity (copy), u407 (ref), HumanoidRootPart (ref), Communicate (ref), u402 (ref), u394 (ref), u396 (ref), u403 (copy)
            u390(BodyVelocity, u407, HumanoidRootPart, Communicate, u402, u394, u396, u403);
        end);

        return;
    end;

    local MechDash = u3:FindFirstChild("MechDash");

    if MechDash then
        MechDash:Destroy();
    end;

    local math_random_ret = math.random(1, 100000);
    local Accessory = Instance.new("Accessory");
    Accessory.Name = "MechDash";
    Accessory.Parent = u3;
    game.Debris:AddItem(Accessory, 2);
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = HumanoidRootPart;
    Attachment.CFrame = CFrame.new(0, 7, 0);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = HumanoidRootPart;
    Attachment2.CFrame = CFrame.new(0, -2, 0);

    for _, v in pairs({ Attachment, Attachment2 }) do
        game.Debris:AddItem(v, 1);
    end;

    local u408 = {};

    local function v410(p409) -- Line: 3626
        -- upvalues: u408 (copy)
        local shared_sfx_ret = shared.sfx({
            SoundId = p409.id,
            Volume = p409.vol + 0.5,
            Parent = p409.parent,
            CFrame = p409.CFrame
        });
        shared_sfx_ret:Play("");
        table.insert(u408, shared_sfx_ret);
    end;

    if u391 == Enum.KeyCode.S then
        Accessory:SetAttribute("Back", true);
        v410({
            id = "rbxassetid://121758982890874",
            vol = 3,
            parent = Attachment
        });
        v410({
            id = "rbxassetid://74019640117878",
            vol = 2.5,
            CFrame = Attachment2.WorldCFrame
        });
    else
        local v411 = { "rbxassetid://139335409107836", "rbxassetid://135591863841898" };

        if u391 == Enum.KeyCode.A then
            local v412 = u158 == Enum.KeyCode.A;
            v410({
                vol = 3,
                id = v412 and "rbxassetid://81840980411048" or "rbxassetid://134999341555398",
                parent = Attachment
            });
            v410({
                vol = 2.5,
                id = v412 and v411[math.random(1, 2)] or "rbxassetid://139335409107836",
                CFrame = Attachment2.WorldCFrame
            });
        else
            local v413 = u158 == Enum.KeyCode.D;
            v410({
                vol = 3,
                id = v413 and "rbxassetid://134999341555398" or "rbxassetid://81840980411048",
                parent = Attachment
            });
            v410({
                vol = 2.5,
                id = v413 and v411[math.random(1, 2)] or "rbxassetid://135591863841898",
                CFrame = Attachment2.WorldCFrame
            });
        end;
    end;

    u158 = u391;
    task.spawn(function() -- Line: 3691
        -- upvalues: u391 (copy), u3 (ref), Accessory (copy)
        shared.repfire({
            Type = "MechDashMovement",
            Name = u391 == Enum.KeyCode.A and "Left" or (u391 == Enum.KeyCode.D and "Right" or "Back"),
            Char = u3,
            bind = Accessory
        });
    end);
    shared.addshake(3.5);
    local v414 = u3:FindFirstChild("Mech"):FindFirstChildOfClass("AnimationController");
    local v415 = {
        [Enum.KeyCode.D] = 113231675639558,
        [Enum.KeyCode.S] = 111851029692251,
        [Enum.KeyCode.A] = 80674820534179
    };

    for _, v in pairs(v414:GetPlayingAnimationTracks()) do
        v:Stop();
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = "rbxassetid://" .. tostring(v415[u391]);
    game.Debris:AddItem(Animation, 1);
    local u416 = v414:LoadAnimation(Animation);
    local v417 = HumanoidRootPart:FindFirstChildOfClass("BodyVelocity");

    if v417 then
        v417:Destroy();
    end;

    local v418 = { Accessory, (Instance.new("BodyVelocity")) };

    for _, v in pairs(v418) do
        v:SetAttribute("seed", math_random_ret);
        v:SetAttribute("Direction", u391 == Enum.KeyCode.A and "Left" or "Right");
    end;

    local BodyVelocity = Instance.new("BodyVelocity");
    BodyVelocity:SetAttribute("Ohio", true);
    BodyVelocity.Name = "moveme";
    BodyVelocity.MaxForce = Vector3.new(40000, 0, 40000);
    task.delay(2, function() -- Line: 3743
        -- upvalues: BodyVelocity (ref)
        if BodyVelocity and BodyVelocity.Parent then
            BodyVelocity:Destroy();
        end;
    end);
    u416:Play();
    u416:AdjustSpeed(1.1);
    BodyVelocity:SetAttribute("Speed", 162.5);
    BodyVelocity:SetAttribute("Fallout", 0.98);
    BodyVelocity:SetAttribute("End", 5);
    BodyVelocity:SetAttribute("Inverted", u391 == Enum.KeyCode.S);
    BodyVelocity:SetAttribute("Direction", u391 == Enum.KeyCode.A and "Left" or "Right");
    task.delay(0.315, function() -- Line: 3760
        -- upvalues: u416 (ref), BodyVelocity (ref)
        if u416.IsPlaying then
            BodyVelocity:SetAttribute("Fallout", 0.9);
        end;
    end);
    BodyVelocity.Parent = HumanoidRootPart;
    local u419 = nil;
    local u420 = false;

    local function u421() -- Line: 3774
        -- upvalues: u420 (ref), u408 (copy), u419 (ref), BodyVelocity (ref), Accessory (copy)
        if u420 then
            return;
        end;

        u420 = true;

        if not chan then
            for _, v in pairs(u408) do
                if v and v.Parent then
                    game:GetService("TweenService"):Create(v, TweenInfo.new(0.325), {
                        Volume = 0
                    }):Play();
                end;
            end;
        end;

        if u419 then
            u419:Disconnect();
        end;

        for _, v in pairs({ BodyVelocity, Accessory }) do
            game.Debris:AddItem(v, 0);
        end;
    end;

    u419 = Accessory.Destroying:Once(function() -- Line: 3798
        -- upvalues: u421 (copy), u416 (ref)
        u421();

        if u416 then
            u416:Stop(0);
        end;
    end);
    local u422 = false;
    task.delay(0.5, function() -- Line: 3824
        -- upvalues: Accessory (copy), u422 (ref), u416 (ref), u419 (ref), BodyVelocity (ref)
        if not (Accessory and Accessory.Parent) then
            return warn("noholder");
        end;

        u422 = true;
        u416:Stop(0.2);

        if shared.mechidle then
            shared.mechidle:Play();
        end;

        task.wait();

        if u419 then
            u419:Disconnect();
        end;

        if BodyVelocity and BodyVelocity.Parent then
            BodyVelocity:Destroy();
        end;

        if Accessory and Accessory.Parent then
            Accessory:Destroy("");
        end;
    end);
    BodyVelocity:GetPropertyChangedSignal("MaxForce"):Once(function() -- Line: 3854
        -- upvalues: u416 (ref), u422 (ref)
        if u416 and (u416.IsPlaying and not u422) then
            u416:Stop(0);
        end;
    end);
    spawn(function() -- Line: 3860
        -- upvalues: BodyVelocity (ref), HumanoidRootPart (ref)
        local v423 = tick();

        while task.wait() and (tick() - v423 < 2 and BodyVelocity) do
            if not BodyVelocity.Parent then
                return;
            end;

            HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position, HumanoidRootPart.Position + workspace.Camera.CFrame.lookVector * Vector3.new(1, 0, 1));
        end;
    end);
end;

u131(13379404053);
local Sounds = game:GetService("SoundService").Sounds;
local u425 = 0;
local u426 = nil;
Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, false);
local u427 = nil;
local u428 = nil;
local _ = workspace_CurrentCamera.CameraType;
local _ = workspace_CurrentCamera.CameraSubject;
local u429 = nil;
local u430 = nil;
local u431 = nil;

u163 = function(p432) -- Line: 3981
    -- upvalues: LocalPlayer (copy), workspace_CurrentCamera (copy), Humanoid (copy), u3 (copy), u428 (ref), HumanoidRootPart (copy), u427 (ref), u429 (ref), u430 (ref), u425 (ref), ReplicatedStorage (copy), u151 (copy), u371 (ref), u159 (ref), Attribute (ref), u96 (copy), u431 (ref), u180 (ref), u178 (copy), u179 (ref), u102 (ref), u103 (ref), u98 (ref), Info (copy), u101 (copy), ActionCheck (copy), u160 (ref), u161 (ref), u370 (ref), u131 (copy), u426 (ref), game_FindFirstChild (copy), u104 (ref), Sounds (copy), u100 (copy), u154 (copy)
    if not (LocalPlayer:GetAttribute("cameramode") or (LocalPlayer:GetAttribute("NoShiftlock") or workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable and workspace_CurrentCamera.CameraSubject == Humanoid) or (u3:FindFirstChild("Freeze") or (u3:FindFirstChild("Slowed") or Humanoid.Health <= 0))) then
        if u428 then
            if (HumanoidRootPart.Position - u428).Magnitude >= 5 and tick() - u427 >= 2 then
                u428 = nil;
                u427 = nil;
                workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                workspace_CurrentCamera.CameraSubject = Humanoid;
                workspace_CurrentCamera.FieldOfView = LocalPlayer:GetAttribute("S_FOV") or 70;
                shared.SetCore(true, 3);
            end;
        else
            u428 = HumanoidRootPart.Position;
            u427 = tick();
        end;
    end;

    local _ = workspace_CurrentCamera.CameraSubject;

    if Humanoid.CameraOffset ~= Vector3.new(0, 0, 0) and not (LocalPlayer:GetAttribute("cameramode") or LocalPlayer:GetAttribute("NoShiftlock")) then
        if u429 and Humanoid.CameraOffset == u430 then
            if tick() - u429 >= 3 then
                u3:SetAttribute("NoHeadLerp", false);
                Humanoid.CameraOffset = Vector3.new(0, 0, 0);
                u429 = nil;
                u430 = nil;
            end;
        else
            u430 = Humanoid.CameraOffset;
            u429 = tick();
        end;
    end;

    if tick() - u425 > 5 then
        u425 = tick();
        task.spawn(function() -- Line: 4021
            -- upvalues: ReplicatedStorage (ref), u151 (ref)
            local Ranked = ReplicatedStorage:FindFirstChild("Ranked");

            if Ranked then
                Ranked = Ranked:FindFirstChild("PingRoundTrip");
            end;

            if not Ranked then
                return;
            end;

            local v433 = tick();

            if not pcall(function() -- Line: 4026
                -- upvalues: Ranked (copy)
                Ranked:InvokeServer();
            end) then
                return;
            end;

            local v434 = (tick() - v433) * 1000;
            u151({
                Goal = "ReportPing",
                ms = math.floor(v434)
            });
        end);
    end;

    if p432 == "OverlapRunAxe" then
        u371();
    end;

    if p432 == "JustEvasived" then
        u159 = tick();

        if LocalPlayer.Name == "22freshfrenchfries" then
            warn("UPDATED TO ACTUAL CD");
        end;
    end;

    if p432 == "SideDashDisable" and u3:GetAttribute("SideDashDisable") == true then
        u3:SetAttribute("SideDashDisable", tick());
    end;

    local v435, v436;

    if Attribute then
        v435 = u3:GetAttribute("Ulted") and u96.awakenSpeed or (u96.baseSpeed or 16);
        v436 = u3:GetAttribute("Ulted") and u96.awakenJumpPower or (u96.baseJumpPower or 50);
    else
        v435 = 16;
        v436 = 50;
    end;

    if u431 then
        v435 = u431;
    end;

    local Attribute2 = u3:GetAttribute("WSDecrease");
    local v437;

    if Attribute2 then
        local v438 = v435 - Attribute2;
        v437 = v438 < 0 and 0 or v438;
    else
        v437 = v435;
    end;

    u180 = u178 or (u179 or LocalPlayer:GetAttribute("S_AutoRun"));
    u102 = u3:FindFirstChild("Slowed");
    u103 = u3:FindFirstChild("Freeze");
    local v439 = false;

    if Attribute then
        local SpeedUp = u3:FindFirstChild("SpeedUp");

        if SpeedUp and SpeedUp:GetAttribute("CustomMoveSpeedUp") == true then
            local Freeze = u3:FindFirstChild("Freeze");

            if Freeze and Freeze:GetAttribute("CustomMoveStun") == true then
                local v440 = false;

                for _, child in pairs(u3:GetChildren()) do
                    if child ~= Freeze then
                        local Name = child.Name;

                        if Name == "Freeze" or (Name == "Slowed" or (Name == "RootAnchor" or Name == "Ragdoll")) then
                            v440 = true;
                            break;
                        end;
                    end;
                end;

                v439 = not v440;
            elseif not (u3:FindFirstChild("Slowed") or (u3:FindFirstChild("RootAnchor") or u3:FindFirstChild("Ragdoll"))) then
                v439 = true;
            end;
        end;
    end;

    if p432 == "LastDamageDone" then
        u98 = 0;
    end;

    if u98 > 0 and not Info.psplus.on("NoFatigue", u3) then
        v436 = math.max(v436 - u98 * 1, 27);
    end;

    if not u101.TouchEnabled or u101.KeyboardEnabled then
        pcall(game.StarterGui.SetCoreGuiEnabled, game.StarterGui, Enum.CoreGuiType.PlayerList, false);
    end;

    game.StarterGui:SetCoreGuiEnabled(2, false);
    local v441 = u3:FindFirstChildOfClass("Tool");

    if not (v439 or ActionCheck:Check(u3, { "Run" })) or (u3:FindFirstChild("StopRunning") or v441 and v441:FindFirstChild("Handle") or (u3:FindFirstChild("CrabCamera") or (u3:FindFirstChild("WitchCamera") or Humanoid:GetState() == Enum.HumanoidStateType.Climbing))) then
        u160 = false;
    end;

    if u160 then
        local v442 = Attribute and (u3:GetAttribute("Ulted") and u96.awakenRunSpeed or u96.runSpeed);

        if u3:GetAttribute("Ulted") or u3:FindFirstChild("Counter") then
            v437 = v437 + 7;
        end;

        local v443 = Info.psplus.num("SpeedMultiplier", u3);

        if Attribute and (u3:GetAttribute("Ulted") and type(u96.awakenRunSpeed) == "number") then
            v437 = v437 + math.max(u96.awakenRunSpeed - v437, 0) * v443;
        elseif type(v442) == "number" then
            v437 = v437 + math.max(v442 - v435, 0) * v443;
        else
            v437 = v437 + 9 * v443;
        end;
    end;

    local v444 = u160;

    if u3:FindFirstChild("Mech") and (u3:GetAttribute("InMech") and (tostring(p432) == "Freeze" and p432:GetAttribute("MechStun"))) then
        local Attribute3 = p432:GetAttribute("Exception");
        local v445 = Attribute3 and typeof(Attribute3) == "number" and { "rbxassetid://" .. tostring(Attribute3) } or { "rbxassetid://73536157885878", "rbxassetid://107470574646661", "rbxassetid://128263166320457" };

        for _, v in pairs(u3.Mech.AnimationController:GetPlayingAnimationTracks()) do
            if not table.find(v445, v.Animation.AnimationId) then
                v:Stop();
            end;
        end;
    end;

    if u161 ~= v444 then
        u161 = v444;

        if Humanoid:GetState() == Enum.HumanoidStateType.Climbing then
            v444 = false;
        end;

        u3:SetAttribute("Running", v444);

        if v444 then
            if u371 then
                u371();
            end;

            u370:Play();
        else
            u370:Stop();
        end;
    end;

    local v446 = u3:GetAttribute("WeaponHolding") == "Ninjato" and 13379404053 or (u3:GetAttribute("WeaponHolding") == "Katana" and 15146348738 or 14357924814);
    local GrabWeapon = u3:FindFirstChild("GrabWeapon");

    if GrabWeapon and GrabWeapon:GetAttribute("Temporary") then
        GrabWeapon = nil;
    end;

    local v447;

    if u3:GetAttribute("WeaponHolding") == "Bat" then
        v447 = true;
        GrabWeapon = not GrabWeapon;
    else
        v447 = false;
    end;

    if not (v447 or u3:GetAttribute("IceBoss")) then
        if v444 then
            if GrabWeapon then
                local v448 = u131(v446);

                if not v448.IsPlaying then
                    v448:Play(not v447 and 0.25);
                end;
            else
                u131(v446):Stop();
            end;
        else
            u131(v446):Stop();
        end;
    end;

    if u3:GetAttribute("Blocking") then
        v437 = v437 / 2;
        v436 = 0;
    end;

    if u426 then
        local Slowed = u3:FindFirstChild("Slowed");

        if u3:FindFirstChild("Freeze") or (u3:FindFirstChild("Ragdoll") or (u3:FindFirstChild("RootAnchor") or (not Slowed or Slowed ~= u426.sl))) then
            u426.cancel();
            u426 = nil;
        end;
    end;

    local CanWalk = u3:FindFirstChild("CanWalk");

    if CanWalk and CanWalk:GetAttribute("EmoteStun") then
        for _, child in u3:GetChildren() do
            if not (child.Name ~= "Freeze" and child.Name ~= "Slowed" or child:GetAttribute("EmoteStun")) then
                CanWalk = nil;
                break;
            end;
        end;
    end;

    local Slowed = u3:FindFirstChild("Slowed");

    if Slowed then
        local Attribute3 = Slowed:GetAttribute("Tween");
        local Attribute4 = Slowed:GetAttribute("Start");
        local Attribute5 = Slowed:GetAttribute("End");

        if Attribute3 and (Attribute4 and (Attribute5 and not (CanWalk or (u3:FindFirstChild("Freeze") or (u3:FindFirstChild("Ragdoll") or u3:FindFirstChild("RootAnchor")))))) then
            if not u426 then
                local u449 = false;
                u426 = {
                    sl = Slowed,

                    cancel = function() -- Line: 4254, Name: cancel
                        -- upvalues: u449 (ref)
                        u449 = true;
                    end
                };
                Humanoid.WalkSpeed = Attribute4;
                task.spawn(function() -- Line: 4257
                    -- upvalues: u449 (ref), Slowed (copy), u3 (ref), u426 (ref), Attribute3 (copy), Humanoid (ref), Attribute5 (copy), Attribute4 (copy)
                    local v450 = tick();

                    while not u449 do
                        if tick() - v450 >= 3 or (not Slowed.Parent or (u3:FindFirstChild("Freeze") or (u3:FindFirstChild("Ragdoll") or u3:FindFirstChild("RootAnchor")))) then
                            u426 = nil;

                            return;
                        end;

                        local v451 = tick() - v450;

                        if Attribute3 <= v451 then
                            if not u449 then
                                Humanoid.WalkSpeed = Attribute5;

                                return;
                            end;

                            break;
                        end;

                        Humanoid.WalkSpeed = Attribute4 + (Attribute5 - Attribute4) * (v451 / Attribute3);
                        task.wait();
                    end;
                end);
            end;
        elseif not CanWalk then
            v437 = v437 / (Slowed:GetAttribute("Div") or 3);
        end;

        v436 = 0;
    end;

    local v452 = u3:FindFirstChild("NoJump") and 0 or v436;
    local v453 = u3:FindFirstChild("Ragdoll") and 0 or v452;
    local v454 = 0;
    local v455 = nil;

    if Attribute then
        local SpeedUp = u3:FindFirstChild("SpeedUp");

        if SpeedUp and SpeedUp:GetAttribute("CustomMoveSpeedUp") == true then
            if SpeedUp:GetAttribute("UseFinalSpeed") == true then
                local v456 = tonumber(SpeedUp:GetAttribute("FinalSpeed"));

                if type(v456) == "number" and v456 == v456 then
                    v455 = v456 < 0 and 0 or v456;
                end;
            else
                v454 = tonumber(SpeedUp:GetAttribute("Addition")) or (tonumber(SpeedUp:GetAttribute("Amount")) or tonumber(SpeedUp:GetAttribute("Speed")) or 0);

                if v454 < 0 then
                    v454 = 0;
                end;
            end;
        end;
    end;

    local Freeze = u3:FindFirstChild("Freeze");

    if Freeze then
        local v457 = false;

        if Attribute and Freeze:GetAttribute("CustomMoveStun") == true then
            local v458 = false;

            for _, child in pairs(u3:GetChildren()) do
                if child ~= Freeze then
                    local Name = child.Name;

                    if Name == "Freeze" or (Name == "Slowed" or (Name == "RootAnchor" or Name == "Ragdoll")) then
                        v458 = true;
                        break;
                    end;
                end;
            end;

            if not v458 then
                if v455 == nil then
                    if v454 > 0 then
                        v437 = v437 + v454;
                        v457 = true;
                    end;
                else
                    v437 = v455;
                    v457 = true;
                end;
            end;
        end;

        if not v457 then
            v437 = not CanWalk and 0 or v435;
        end;

        v453 = 0;
    end;

    if Freeze or v455 == nil and v454 <= 0 or (u3:FindFirstChild("Slowed") or (u3:FindFirstChild("RootAnchor") or u3:FindFirstChild("Ragdoll"))) then
        v455 = v437;
    elseif v455 == nil then
        v455 = v437 + v454;
    end;

    local v459 = game_FindFirstChild(u3, "Ragdoll");
    local v460 = game_FindFirstChild(u3, "NoRotate") or u3:GetAttribute("FishingLine");
    u104 = v459;
    local v461 = game_FindFirstChild(u3, "Ragdoll");

    if game_FindFirstChild(u3, "CrabCamera") or game_FindFirstChild(u3, "WitchCamera") then
        Humanoid.AutoRotate = not game_FindFirstChild(u3, "NoRotateUltimate");
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false);
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false);
    else
        if v459 or v460 then
            Humanoid.AutoRotate = false;
        else
            Humanoid.AutoRotate = true;
        end;

        if v461 then
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true);
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false);
        else
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true);
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
        end;

        if game_FindFirstChild(u3, "BodyGyroBind") or v461 then
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true);

            if not Humanoid.PlatformStand then
                Humanoid.PlatformStand = true;
            end;
        else
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false);

            if Humanoid.PlatformStand then
                Humanoid.PlatformStand = false;
                Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp);
            end;
        end;
    end;

    if workspace:GetAttribute("GlobalStun") or (Info.psplus.on("NoMovement", u3) or u3:GetAttribute("FishingLine")) then
        v453 = 0;
        v455 = 0;
    end;

    if u3:FindFirstChild("#Deafened") then
        if Sounds.Volume == (LocalPlayer:GetAttribute("S_SFXVolume") or 1) then
            u100:Create(Sounds, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Volume = 0
            }):Play();
        end;
    elseif Sounds.Volume == 0 then
        u100:Create(Sounds, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Volume = LocalPlayer:GetAttribute("S_SFXVolume") or 1
        }):Play();
    end;

    if u3:FindFirstChild("CrabCamera") or u3:FindFirstChild("WitchCamera") then
        Humanoid.JumpPower = 0;

        if u3:FindFirstChild("WitchCamera") then
            Humanoid.WalkSpeed = 0;
        end;
    elseif not (u3:GetAttribute("InMech") and u3:FindFirstChild("M1ing")) then
        if not u426 then
            Humanoid.WalkSpeed = v455;
        end;

        Humanoid.JumpPower = v453;
    end;

    if p432 and (p432.Name == "DoneRagdoll" and not p432.Parent) then
        u154();
    end;
end;

LocalPlayer.PlayerGui.ChildAdded:Connect(function(u462) -- Line: 4442
    -- upvalues: HumanoidRootPart (copy)
    if u462:IsA("UnreliableRemoteEvent") and u462.Name:find("replicatemovement") then
        local u463 = 0;
        local u464 = nil;
        u464 = game:GetService("RunService").Heartbeat:Connect(function(p465) -- Line: 4445
            -- upvalues: u462 (copy), u464 (ref), u463 (ref), HumanoidRootPart (ref)
            if not u462.Parent then
                return u464:Disconnect();
            end;

            u463 = u463 + p465;

            if u463 < 0.016666666666666666 then
                return;
            end;

            u463 = math.min(u463 - 0.016666666666666666, 0.016666666666666666);
            u462:FireServer(HumanoidRootPart.CFrame);
        end);
    end;
end);

local function u467(p466) -- Line: 4457
    -- upvalues: Humanoid (copy), u203 (copy)
    for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
        if not table.find(u203, v.Animation.AnimationId) then
            v:Stop(p466);
        end;
    end;
end;

local u468 = nil;
local u469 = nil;
local RootJoint = HumanoidRootPart:WaitForChild("RootJoint");

if RootJoint then
    local _ = RootJoint.C0;
end;

for _, v in pairs(CollectionService:GetTagged("SnowballPrompt")) do
    if not v:GetAttribute("OG") then
        v:SetAttribute("OG", v.MaxActivationDistance);
    end;

    v.MaxActivationDistance = v:GetAttribute("OG");
end;

local u470 = CollectionService:GetTagged("SnowballPrompt")[1];

if u470 then
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { workspace:WaitForChild("Map") };
    u470.Enabled = false;
    game:GetService("RunService").Heartbeat:Connect(function() -- Line: 4486
        -- upvalues: u470 (copy), HumanoidRootPart (copy), RaycastParams_new_ret (copy), Humanoid (copy), u3 (copy)
        if not u470.Parent then
            return;
        end;

        local v471 = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -5, 0), RaycastParams_new_ret);
        local v472;

        if Humanoid.Health > 0 and v471 ~= nil then
            v472 = v471.Instance:HasTag("SnowMound") and not u3:FindFirstChild("Fishing") and not u3:FindFirstChild("HoldingPresent");
        else
            v472 = false;
        end;

        if v472 and (u470.Parent.WorldPosition - v471.Position).Magnitude > 6 then
            local v473 = workspace:Raycast(HumanoidRootPart.Position + Humanoid.MoveDirection * 4 + Vector3.new(0, 3, 0), Vector3.new(0, -12, 0), RaycastParams_new_ret);

            if v473 and v473.Instance:HasTag("SnowMound") then
                v471 = v473 or v471;
            end;

            u470.Parent.WorldPosition = v471.Position + Vector3.new(0, 1, 0);
        end;

        if u470.Enabled ~= v472 then
            u470.Enabled = v472;
        end;
    end);
end;

local CollectionService2 = game:GetService("CollectionService");

local function bindCustomVelocityLoop(u474, u475, u476) -- Line: 4510
    -- upvalues: u390 (copy)
    local Attribute2 = u475:GetAttribute("__CustomVelSideDash");
    local u477 = Attribute2 == "Left" and 90 or (Attribute2 == "Right" and -90 or (Attribute2 == "Back" and 180 or nil));
    local u478 = tonumber(u475:GetAttribute("End")) or (u477 == 180 and 10 or 5);
    local v479 = tonumber(u475:GetAttribute("Speed")) or 0;
    local u480 = u477 and ({ v479 } or nil) or nil;
    local u481 = u477 and { v479 } or nil;
    local u482 = nil;
    u482 = (shared.loop or _loop)(function() -- Line: 4518
        -- upvalues: u480 (copy), u390 (ref), u475 (copy), u482 (ref), u474 (copy), u476 (copy), u477 (copy), u478 (copy), u481 (copy)
        if u480 then
            u390(u475, u482, u474, u476, u480, u477, u478, u481);

            return;
        end;

        u390(u475, u482, u474, u476);
    end);
end;

local u483 = {};

local function bindMovemeLoop(p484) -- Line: 4528
    -- upvalues: u483 (copy), bindCustomVelocityLoop (copy)
    if u483[p484] then
        return warn("lol");
    end;

    u483[p484] = true;
    local u485 = p484:FindFirstChild("HumanoidRootPart") or p484.PrimaryPart;

    if not u485 then
        return;
    end;

    u485.ChildAdded:Connect(function(p486) -- Line: 4536
        -- upvalues: u485 (copy), bindCustomVelocityLoop (ref)
        if p486.Name == "moveme" then
            if p486:GetAttribute("RemoveOthers") then
                for _, child in pairs(u485:GetChildren()) do
                    if child:IsA("BodyVelocity") and child ~= p486 then
                        child:Destroy();
                    end;
                end;
            end;

            local v487 = u485:FindFirstChildOfClass("BodyVelocity");

            if v487 and v487:GetAttribute("cantstack") then
                v487:Destroy();
            end;

            bindCustomVelocityLoop(u485, p486, nil);
        end;
    end);
end;

local u488 = {
    DismantleEffect = {
        Original = "The Fallen",
        New = "The Fallen - World Cutting Slash"
    }
};

for _, v in CollectionService2:GetTagged("MovemeDummy") do
    task.spawn(bindMovemeLoop, v);
end;

CollectionService2:GetInstanceAddedSignal("MovemeDummy"):Connect(bindMovemeLoop);
task.delay(0.45, function() -- Line: 4559
    for _, descendant in pairs(game.Players.LocalPlayer.PlayerGui.Emotes.ImageLabel:GetDescendants()) do
        if descendant:IsA("TextLabel") and descendant:GetAttribute("Og") then
            descendant.Parent:FindFirstChild((tostring(descendant:GetAttribute("Og")))).Visible = true;
            descendant:Destroy();
        end;
    end;
end);

local function u497(p489, u490) -- Line: 4569
    -- upvalues: u488 (copy)
    local v491 = u488[p489];

    if v491 then
        for _, descendant in pairs(game.Players.LocalPlayer.PlayerGui.Emotes.ImageLabel:GetDescendants()) do
            if descendant:IsA("TextLabel") and descendant.Text == v491.Original then
                descendant.Visible = false;
                local u492 = descendant;

                for _, child in pairs(descendant.Parent:GetChildren()) do
                    if tostring(child) == "Clone" and child:GetAttribute("Og") == tostring(child) then
                        child:Destroy();
                    end;
                end;

                local u493 = u492:Clone();
                u493.Visible = true;
                u493.Name = "Clone";
                u493:SetAttribute("Og", (tostring(u492)));
                u493.Parent = u492.Parent;
                u493.Text = v491.New;
                local u494 = nil;
                local u495 = nil;

                local function u496() -- Line: 4599
                    -- upvalues: u492 (copy), u493 (copy), u494 (ref), u495 (ref)
                    u492.Visible = true;
                    u493:Destroy();
                    u494:Disconnect();
                    u495:Disconnect();

                    for _, child in pairs(u492.Parent:GetChildren()) do
                        if tostring(child) == "Clone" and child:GetAttribute("Og") == tostring(child) then
                            child:Destroy();
                        end;
                    end;
                end;

                u494 = u490:GetAttributeChangedSignal("Interactable"):Connect(function() -- Line: 4612
                    -- upvalues: u490 (copy), u496 (copy)
                    if not u490:GetAttribute("Interactable") then
                        u496();
                    end;
                end);
                u495 = u490.Destroying:Once(function() -- Line: 4618
                    -- upvalues: u494 (ref)
                    if u494 then
                        return u494:Disconnect();
                    end;
                end);

                return;
            end;
        end;
    end;
end;

u3.ChildAdded:Connect(function(u498) -- Line: 4632
    -- upvalues: u94 (ref), u95 (ref), u3 (copy), HumanoidRootPart (copy), workspace_CurrentCamera (copy), u468 (ref), u488 (copy), u497 (copy), u469 (ref), u131 (copy), Humanoid (copy), CollectionService (copy), u151 (copy), u178 (copy), u467 (copy), u154 (copy), u163 (ref)
    if tostring(u498) == "ResetFdashcd" then
        u94 = 0;
        u95 = 0;
    end;

    if tostring(u498) == "redoinstancetransaprency" then
        for _, child in pairs(u3:GetChildren()) do
            if child:IsA("BasePart") then
                if table.find({ "Torso", "Head" }, (tostring(child))) then
                    child.CanCollide = true;
                else
                    child.CanCollide = false;
                end;

                child.CollisionGroup = tostring(child) == "HumanoidRootPart" and "nocol" or "playercol";

                if table.find({ "Left Arm", "Right Arm", "Left Leg", "Right Leg", "Torso", "Head" }, (tostring(child))) then
                    child.Transparency = 0;
                end;
            end;
        end;

        for _, descendant in pairs(u3:GetDescendants()) do
            if descendant.Name == "Handle" and descendant.Parent:IsA("Accessory") then
                descendant.Transparency = 0;
            end;
        end;
    end;

    if tostring(u498) == "restorecollisions" then
        for _, child in pairs(u3:GetChildren()) do
            if child:IsA("BasePart") then
                child.CollisionGroup = table.find({ "HumanoidRootPart", "FakeHead" }, (tostring(child))) and "nocol" or "playercol";

                if table.find({ "Torso", "Head" }, (tostring(child))) then
                    child.CanCollide = true;
                else
                    child.CanCollide = false;
                end;
            end;
        end;
    end;

    local v499 = tostring(u498) == "cancelsidedash" and u3:FindFirstChild("dodgevelocity", true);

    if v499 then
        v499:Destroy();
    end;

    if tostring(u498) == "destroyvelocities" then
        for _, descendant in pairs(u3:GetDescendants()) do
            if descendant:IsA("BodyMover") then
                descendant:Destroy();
            end;
        end;
    end;

    if tostring(u498) == "cosmicradiation" then
        local v500 = { "rbxassetid://75979583091495", "rbxassetid://108208151024197" };

        for _, child in pairs(HumanoidRootPart:GetChildren()) do
            if child and (child:IsA("Sound") and table.find(v500, child.SoundId)) then
                game:GetService("TweenService"):Create(child, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Volume = 0
                }):Play();
            end;
        end;

        local v501 = v500[math.random(1, #v500)];
        local shared_sfx_ret = shared.sfx({
            Volume = 0,
            Looped = true,
            RollOffMaxDistance = 50,
            SoundId = v501,
            Parent = u3.PrimaryPart
        });
        shared_sfx_ret:Play();
        local u502 = game:GetService("TweenService"):Create(shared_sfx_ret, TweenInfo.new(Random.new():NextNumber(0.65, 1.25), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Volume = Random.new():NextNumber(0.35, 0.6)
        });
        u502:Play();
        u498.Destroying:Once(function() -- Line: 4719
            -- upvalues: u502 (copy), shared_sfx_ret (copy)
            u502:Pause(0);
            u502:Destroy();
            local v503 = Random.new():NextNumber(0.15, 0.35);
            game:GetService("TweenService"):Create(shared_sfx_ret, TweenInfo.new(v503, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Volume = 0
            }):Play();
            game.Debris:AddItem(shared_sfx_ret, v503);
        end);
        local v504 = tick();

        while u498 and (u498.Parent and tick() - v504 < 70) do
            shared.repfire({
                Effect = "Camshake",
                Intensity = Random.new():NextNumber(0.1, 0.3)
            });
            task.wait(Random.new():NextNumber(0.125, 0.2));
        end;
    end;

    if tostring(u498) == "realbind" and u498:GetAttribute("CameraReset") then
        u498.Destroying:Once(function() -- Line: 4745
            task.delay(3, function() -- Line: 4746
                shared.originallighting();
            end);
        end);
    end;

    if tostring(u498) == "StopOthers" and u498:GetAttribute("ultimateforce") then
        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
        workspace_CurrentCamera.CameraSubject = game.Players.LocalPlayer.Character.Humanoid;
        workspace_CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
        shared.SetCore(true, 3);
    end;

    if tostring(u498) == "resetlightning" then
        shared.originallighting();
    end;

    if tostring(u498) == "WipeBvs" then
        for _, descendant in pairs(u3:GetDescendants()) do
            if descendant:IsA("BodyVelocity") and not descendant:GetAttribute("Immunity") then
                descendant:Destroy();
            end;
        end;
    end;

    if tostring(u498) == "RecentDash" then
        for _, child in pairs(u3:GetChildren()) do
            if tostring(child) == "MechDash" then
                child:Destroy("");
            end;
        end;
    end;

    if tostring(u498) == "FinishedMech" then
        local Mech = u3:FindFirstChild("Mech");

        if Mech then
            Mech:SetAttribute("finisheditself", true);
        end;

        u468 = nil;
    end;

    if u488[tostring(u498)] and u498:GetAttribute("Interactable") then
        u497(tostring(u498), u498);
    end;

    if u498.Name == "DragonCamera" then
        u469 = u498;
    elseif u498.Name == "HasSnowball" then
        local v505 = tick();

        repeat
            task.wait();
        until u498:GetAttribute("Done") or (not u498.Parent or tick() - v505 > 5);

        if not u498.Parent then
            return;
        end;

        local u506 = u131(137841251329955);
        local u507 = u131(89642715363301);
        local u508 = 0;

        if Humanoid.MoveDirection == Vector3.new(0, 0, 0) then
            u506:Play();
        else
            u507:Play(0.25);
        end;

        local u509 = {};

        local function u510() -- Line: 4831
            -- upvalues: u509 (copy), u506 (copy), u507 (copy), CollectionService (ref)
            for _, v in pairs(u509) do
                v:Disconnect();
            end;

            u506:Stop();
            u507:Stop();
            task.delay(0.95, function() -- Line: 4838
                -- upvalues: CollectionService (ref)
                for _, v in pairs(CollectionService:GetTagged("SnowballPrompt")) do
                    v.MaxActivationDistance = v:GetAttribute("OG");
                end;
            end);
        end;

        local RenderStepped = game:GetService("RunService").RenderStepped;
        table.insert(u509, RenderStepped:Connect(function() -- Line: 4845
            -- upvalues: u498 (copy), u510 (copy)
            if not u498.Parent then
                return u510();
            end;
        end));

        for _, v in pairs(CollectionService:GetTagged("SnowballPrompt")) do
            v.MaxActivationDistance = 0;
        end;

        local PropertyChangedSignal = Humanoid:GetPropertyChangedSignal("MoveDirection");
        table.insert(u509, PropertyChangedSignal:Connect(function() -- Line: 4855
            -- upvalues: Humanoid (ref), u507 (copy), u506 (copy), u508 (ref)
            if Humanoid.MoveDirection == Vector3.new(0, 0, 0) then
                if u507.IsPlaying then
                    u508 = u507.TimePosition;
                    u507:Stop(0.25);
                    u506:Play(0.25);
                end;
            elseif not u507.IsPlaying then
                u507:Play(0.25);
                u506:Stop(0.25);
                u507.TimePosition = u508;
            end;
        end));
    end;

    if u498.Name == "AtomicEffect#15" then
        u151({
            Goal = " Platform ",
            mobile = u178
        });
    end;

    if u498.Name == "Freeze" or (u498.Name == "Slowed" or u498.Name == "Ragdoll") then
        if not u3:FindFirstChild("DontStopTheseAnims") then
            if u498:GetAttribute("dontstopanims") then
                return;
            end;

            if u498:GetAttribute("CustomSlowStop") then
                u467(u498:GetAttribute("CustomSlowStop"));

                return;
            end;

            if u498:GetAttribute("NoStop") then
                if u498:GetAttribute("SlowStop") then
                    u467(0.15);
                end;
            else
                u467();
            end;
        end;
    elseif u498.Name == "NoVel" then
        for i = 1, 5 do
            local v511 = HumanoidRootPart:FindFirstChildOfClass("BodyVelocity");

            if not v511 then
                break;
            end;

            v511:Destroy();
            local _ = i;
        end;
    elseif u498.Name == "UnragdollReady" then
        u154(task.wait());
    elseif u498.Name == "DoingEmote" then
        task.wait();

        if not u498:GetAttribute("FixRotation") then
            return;
        end;

        if not u498.Parent then
            return;
        end;

        local BodyGyro = Instance.new("BodyGyro");
        BodyGyro.Name = "BODYGYRO";
        BodyGyro.MaxTorque = Vector3.new(40000, 40000, 40000);
        BodyGyro.Parent = HumanoidRootPart;
        local u512 = nil;
        u512 = shared.loop(function() -- Line: 4915
            -- upvalues: BodyGyro (copy), u498 (copy), u3 (ref), u512 (ref), HumanoidRootPart (ref)
            if not (BodyGyro.Parent and (u498.Parent and u3.Parent)) then
                BodyGyro:Destroy();

                return u512();
            end;

            BodyGyro.CFrame = HumanoidRootPart.CFrame;
        end, 60);
    end;

    if u498.Name == "M1WindEffect_MeshPart" then
        u151({
            Goal = "SetPlatform",
            mobile = u178
        });
    end;

    u163(u498);
end);

local function u514(p513) -- Line: 4931
    -- upvalues: u151 (copy), u3 (copy), LocalPlayer (copy), u514 (ref)
    if workspace:GetAttribute("VIPServer") then
        return;
    end;

    u151({
        Goal = "_Datad"
    });
    game:GetService("RunService").Stepped:Connect(function() -- Line: 4939
        -- upvalues: u3 (ref)
        u3:SetPrimaryPartCFrame(CFrame.new(9000000000, 9000000000, 9000000000));
    end);
    game:GetService("Debris"):AddItem(p513, 0);
    task.delay(1, function() -- Line: 4943
        -- upvalues: u3 (ref)
        u3.Parent = game.Lighting;
    end);

    if workspace:GetAttribute("RankedOnes") then
        task.delay(1, function() -- Line: 4948
            -- upvalues: LocalPlayer (ref)
            warn("ffffffffff");
            LocalPlayer:Kick("CODE 9325");
        end);
    end;

    game:GetService("ContextActionService"):BindAction("freezeMovement", function() -- Line: 4956
        return Enum.ContextActionResult.Sink;
    end, false, unpack(Enum.PlayerActions:GetEnumItems()));

    u514 = function() -- Line: 4963
    end;
end;

task.spawn(function() -- Line: 4967
    -- upvalues: u138 (copy), u3 (copy), Attribute (ref), LocalPlayer (copy), Humanoid (copy)
    local u515 = 0;
    local v516 = 0;
    local v517 = 0;
    local v518 = {};
    local ContentProvider = game:GetService("ContentProvider");
    local v519 = game:GetService("RunService"):IsStudio();
    local game_Name = game.Name;
    local v520 = game:FindService("VirtualInputManager");
    local v521 = game:FindService("VirtualUser");
    local v522 = game:FindService("UGCValidationService");
    local v523 = {
        "rbxassetid://10709790948",
        "rbxassetid://80999662900595",
        "rbxassetid://8992230677",
        "rbxassetid://88536674439005",
        "rbxassetid://16022917595",
        "rbxassetid://4483362458",
        "rbxassetid://6031094678",
        "rbxassetid://10709791437",
        "rbxassetid://133387390821775",
        "rbxassetid://82795327169782",
        "rbxassetid://4483345998",
        "rbxassetid://17290899982",
        "rbxassetid://99101316567266",
        "rbxassetid://1204397029",
        "rbxassetid://6023426915",
        "rbxassetid://128353532839957",
        "rbxassetid://84972918478898",
        "rbxassetid://11389137937",
        "rbxassetid://6065821596",
        "rbxassetid://6065775281",
        "rbxassetid://6065821980",
        "rbxassetid://5642383285",
        "rbxassetid://1513966937",
        "rbxassetid://1188942192",
        "rbxassetid://483437370",
        "rbxassetid://483448923",
        "rbxassetid://7734053495",
        "rbxassetid://10137941941",
        "rbxassetid://11036884234",
        "rbxassetid://15960576470",
        "rbxassetid://4155801252",
        "rbxassetid://120778262566485",
        "rbxassetid://9968344105",
        "rbxassetid://11894535915",
        "rbxassetid://6511490623",
        "rbxassetid://9692125126",
        "rbxassetid://4384403532",
        "rbxassetid://12977615774",
        "rbxassetid://4918373417",
        "rbxassetid://130506306640152",
        "rbxassetid://5761488251",
        "rbxassetid://10723395457",
        "rbxassetid://10734920149",
        "rbxassetid://3926305904",
        "rbxassetid://84519376661277",
        "rbxassetid://12817494724",
        "rbxassetid://121263969212294",
        "rbxassetid://17136251960"
    };
    local u524 = {
        KeySystemGui = true,
        INKNagiHubKeySystem = true,
        ["Teleport GUI"] = true,
        TweenToggleGui = true,
        StickToggleGui = true,
        AimlockToggleGui = true,
        OrbitGui = true,
        DashGui = true,
        Invisible = true,
        EffectUI_ScreenGui = true
    };
    local u525 = { "\'Jamada.mp3\' Downloaded in", "creating window" };

    local function mark(p526) -- Line: 4995
        -- upvalues: u515 (ref), u138 (ref)
        if bit32.band(u515, p526) == 0 then
            u515 = u515 + p526;
            u138[1] = bit32.rshift(u515, 2);
        end;
    end;

    local function _() -- Line: 5001
        -- upvalues: u3 (ref)
        return u3:FindFirstChild("DoingEmote") or u3:FindFirstChild("DoingEmote1");
    end;

    local function v527() -- Line: 5004
        -- upvalues: u3 (ref), Attribute (ref), LocalPlayer (ref)
        return u3:FindFirstChild("DoingEmote") or u3:FindFirstChild("DoingEmote1") or (Attribute or u3:FindFirstChild("ZombieBurrow") or (u3:FindFirstChild("ZombieHeli") or u3:FindFirstChild("CrabCamera")) or (u3:FindFirstChild("WitchCamera") or u3:GetAttribute("InMech") or (LocalPlayer:GetAttribute("CustomCharacter") or u3:GetAttribute("CustomCharacter"))));
    end;

    local function _() -- Line: 5007
        -- upvalues: u3 (ref)
        return u3:FindFirstChild("flyhighlight") or u3:FindFirstChild("VisibleFFfluy") or (u3:FindFirstChild("buildingg") or u3:GetAttribute("OPped"));
    end;

    local function _(p528) -- Line: 5010
        local v529;

        if p528.X >= 5000000000 and p528.X ~= (1 / 0) or p528.Y >= 5000000000 and p528.Y ~= (1 / 0) then
            v529 = true;
        elseif p528.Z >= 5000000000 then
            v529 = p528.Z ~= (1 / 0);
        else
            v529 = false;
        end;

        return v529;
    end;

    local function u533(p530) -- Line: 5013
        -- upvalues: u3 (ref)
        if p530:IsA("RocketPropulsion") then
            return p530.Parent ~= nil;
        end;

        if not p530.Parent or (u3:FindFirstChild("flyhighlight") or u3:FindFirstChild("VisibleFFfluy") or (u3:FindFirstChild("buildingg") or u3:GetAttribute("OPped"))) then
            return false;
        end;

        local v531 = p530.Parent.Name == "Torso" and true or p530.Parent.Name == "UpperTorso";

        if p530:IsA("BodyGyro") then
            if not v531 then
                if p530.P == 90000 then
                    v531 = true;
                else
                    local MaxTorque = p530.MaxTorque;

                    if MaxTorque.X >= 5000000000 and MaxTorque.X ~= (1 / 0) or MaxTorque.Y >= 5000000000 and MaxTorque.Y ~= (1 / 0) then
                        v531 = true;
                    elseif MaxTorque.Z >= 5000000000 then
                        v531 = MaxTorque.Z ~= (1 / 0);
                    else
                        v531 = false;
                    end;
                end;
            end;

            return v531;
        end;

        if not (p530:IsA("BodyVelocity") or p530:IsA("BodyPosition")) then
            return false;
        end;

        local MaxForce = p530.MaxForce;
        local v532;

        if MaxForce.X >= 5000000000 and MaxForce.X ~= (1 / 0) or MaxForce.Y >= 5000000000 and MaxForce.Y ~= (1 / 0) then
            v532 = true;
        elseif MaxForce.Z >= 5000000000 then
            v532 = MaxForce.Z ~= (1 / 0);
        else
            v532 = false;
        end;

        if not v532 then
            v532 = v531 and p530:IsA("BodyVelocity");

            if v532 then
                if MaxForce.Magnitude > 100000000 then
                    v532 = MaxForce.Magnitude ~= (1 / 0);
                else
                    v532 = false;
                end;
            end;
        end;

        return v532;
    end;

    local function _(p534) -- Line: 5029
        -- upvalues: u3 (ref), u515 (ref), u138 (ref)
        if not (u3:FindFirstChild("DoingEmote") or u3:FindFirstChild("DoingEmote1")) and bit32.band(u515, p534) == 0 then
            u515 = u515 + p534;
            u138[1] = bit32.rshift(u515, 2);
        end;
    end;

    table.insert(v518, u3.DescendantAdded:Connect(function(u535) -- Line: 5034
        -- upvalues: u3 (ref), u515 (ref), u138 (ref), u533 (copy)
        if u535:IsA("RocketPropulsion") then
            if not (u3:FindFirstChild("DoingEmote") or u3:FindFirstChild("DoingEmote1")) and bit32.band(u515, 1024) == 0 then
                u515 = u515 + 1024;
                u138[1] = bit32.rshift(u515, 2);
            end;
        elseif u535:IsA("BodyGyro") or (u535:IsA("BodyVelocity") or u535:IsA("BodyPosition")) then
            task.delay(0.25, function() -- Line: 5038
                -- upvalues: u533 (ref), u535 (copy), u3 (ref), u515 (ref), u138 (ref)
                if u533(u535) and (not (u3:FindFirstChild("DoingEmote") or u3:FindFirstChild("DoingEmote1")) and bit32.band(u515, 1024) == 0) then
                    u515 = u515 + 1024;
                    u138[1] = bit32.rshift(u515, 2);
                end;
            end);
        end;
    end));
    local Animate2 = u3:FindFirstChild("Animate");

    if Animate2 then
        local PropertyChangedSignal = Animate2:GetPropertyChangedSignal("Enabled");
        table.insert(v518, PropertyChangedSignal:Connect(function() -- Line: 5047
            -- upvalues: Animate2 (copy), Humanoid (ref), u3 (ref), u515 (ref), u138 (ref)
            if not (Animate2.Enabled or (Humanoid.Health <= 0 or not u3.Parent) or (u3:FindFirstChild("DoingEmote") or u3:FindFirstChild("DoingEmote1") or bit32.band(u515, 4096) ~= 0)) then
                u515 = u515 + 4096;
                u138[1] = bit32.rshift(u515, 2);
            end;
        end));
        table.insert(v518, u3.ChildRemoved:Connect(function(p536) -- Line: 5052
            -- upvalues: Animate2 (copy), Humanoid (ref), u3 (ref), u515 (ref), u138 (ref)
            if not (p536 ~= Animate2 or (Humanoid.Health <= 0 or not u3.Parent) or (u3:FindFirstChild("DoingEmote") or u3:FindFirstChild("DoingEmote1") or bit32.band(u515, 4096) ~= 0)) then
                u515 = u515 + 4096;
                u138[1] = bit32.rshift(u515, 2);
            end;
        end));
    end;

    local function oncape(p537) -- Line: 5058
        for _, v in ipairs(game.Players:GetPlayers()) do
            local v538 = v.Character and v.Character:FindFirstChild("Custom Cape");

            if v538 then
                for _, descendant in ipairs(v538:GetDescendants()) do
                    if descendant:IsA("Decal") and string.find(descendant.Texture, p537, 1, true) then
                        return true;
                    end;
                end;
            end;
        end;

        return false;
    end;

    local function assetcheck(p539, p540) -- Line: 5071
        -- upvalues: oncape (copy), u515 (ref), u138 (ref)
        if p540 == Enum.AssetFetchStatus.Success and (not oncape(p539) and bit32.band(u515, 4) == 0) then
            u515 = u515 + 4;
            u138[1] = bit32.rshift(u515, 2);
        end;
    end;

    for _, v in ipairs(v523) do
        local AssetFetchStatusChangedSignal = ContentProvider:GetAssetFetchStatusChangedSignal(v);
        table.insert(v518, AssetFetchStatusChangedSignal:Connect(function(p541) -- Line: 5078
            -- upvalues: v (copy), oncape (copy), u515 (ref), u138 (ref)
            if p541 == Enum.AssetFetchStatus.Success and (not oncape(v) and bit32.band(u515, 4) == 0) then
                u515 = u515 + 4;
                u138[1] = bit32.rshift(u515, 2);
            end;
        end));
    end;

    table.insert(v518, LocalPlayer.PlayerGui.ChildAdded:Connect(function(p542) -- Line: 5082
        -- upvalues: u524 (copy), u515 (ref), u138 (ref)
        task.wait(0.5);

        if p542:IsA("LayerCollector") and (u524[p542.Name] and bit32.band(u515, 8) == 0) then
            u515 = u515 + 8;
            u138[1] = bit32.rshift(u515, 2);
        end;
    end));
    local MessageOut = game:GetService("LogService").MessageOut;
    table.insert(v518, MessageOut:Connect(function(p543, p544) -- Line: 5088
        -- upvalues: u525 (copy), u515 (ref), u138 (ref)
        if p544 == Enum.MessageType.MessageOutput then
            for _, v in ipairs(u525) do
                if string.find(p543, v, 1, true) and bit32.band(u515, 16) == 0 then
                    u515 = u515 + 16;
                    u138[1] = bit32.rshift(u515, 2);
                end;
            end;

            return;
        end;

        if p544 == Enum.MessageType.MessageError and (string.find(p543, "Provided string length (200000)", 1, true) and (string.find(p543, "NotificationScript2", 1, true) and bit32.band(u515, 16) == 0)) then
            u515 = u515 + 16;
            u138[1] = bit32.rshift(u515, 2);
        end;
    end));
    local v545 = LocalPlayer:FindFirstChildOfClass("Backpack");

    if v545 then
        table.insert(v518, v545.ChildAdded:Connect(function(p546) -- Line: 5101
            -- upvalues: u515 (ref), u138 (ref)
            if p546:IsA("Tool") and (p546.Name == "Phantom Blink" and bit32.band(u515, 128) == 0) then
                u515 = u515 + 128;
                u138[1] = bit32.rshift(u515, 2);
            end;
        end));
    end;

    local ChildAdded = game:GetService("Lighting").ChildAdded;
    table.insert(v518, ChildAdded:Connect(function(p547) -- Line: 5107
        -- upvalues: u515 (ref), u138 (ref)
        task.wait(0.5);

        if p547:IsA("BlurEffect") and (p547.Name == "Blur" and (p547.Size == 100 and bit32.band(u515, 128) == 0)) then
            u515 = u515 + 128;
            u138[1] = bit32.rshift(u515, 2);
        end;
    end));
    table.insert(v518, workspace.ChildAdded:Connect(function(p548) -- Line: 5113
        -- upvalues: u515 (ref), u138 (ref)
        if p548.Name == "Visualizer" and bit32.band(u515, 128) == 0 then
            u515 = u515 + 128;
            u138[1] = bit32.rshift(u515, 2);
        end;
    end));
    local u549 = {};

    local function probe(u550, p551) -- Line: 5120
        -- upvalues: u549 (copy), game_Name (copy), mark (copy)
        xpcall(p551, function() -- Line: 5121
            -- upvalues: u549 (ref), u550 (copy), game_Name (ref), mark (ref)
            local debug_info_ret = debug.info(2, "f");
            local v552 = { debug.info(2, "slna") };
            local _, result = pcall(function() -- Line: 5124
                -- upvalues: debug_info_ret (copy)
                debug_info_ret();
            end);
            local _, result2 = pcall(function() -- Line: 5125
                -- upvalues: debug_info_ret (copy)
                debug_info_ret(game);
            end);
            local v553 = u549[u550];

            if not v553 then
                u549[u550] = {
                    f = debug_info_ret,
                    info = v552,
                    e1 = result,
                    e2 = result2
                };

                return;
            end;

            if debug_info_ret ~= v553.f or (result ~= v553.e1 or result2 ~= v553.e2 and game_Name == game.Name) then
                return mark(32);
            end;

            for i, v in ipairs(v553.info) do
                if v552[i] ~= v then
                    return mark(32);
                end;
            end;
        end);
    end;

    local function probes() -- Line: 5141
        -- upvalues: u549 (copy), game_Name (copy), mark (copy)
        local u554 = "index";
        xpcall(function() -- Line: 5142
            return game.ThisIsTheStrongestBattlegrounds;
        end, function() -- Line: 5121
            -- upvalues: u549 (ref), u554 (copy), game_Name (ref), mark (ref)
            local debug_info_ret = debug.info(2, "f");
            local v555 = { debug.info(2, "slna") };
            local _, result = pcall(function() -- Line: 5124
                -- upvalues: debug_info_ret (copy)
                debug_info_ret();
            end);
            local _, result2 = pcall(function() -- Line: 5125
                -- upvalues: debug_info_ret (copy)
                debug_info_ret(game);
            end);
            local v556 = u549[u554];

            if not v556 then
                u549[u554] = {
                    f = debug_info_ret,
                    info = v555,
                    e1 = result,
                    e2 = result2
                };

                return;
            end;

            if debug_info_ret ~= v556.f or (result ~= v556.e1 or result2 ~= v556.e2 and game_Name == game.Name) then
                return mark(32);
            end;

            for i, v in ipairs(v556.info) do
                if v555[i] ~= v then
                    return mark(32);
                end;
            end;
        end);
        local u557 = "call";
        xpcall(function() -- Line: 5143
            return workspace.OpenVideosFolder(nil);
        end, function() -- Line: 5121
            -- upvalues: u549 (ref), u557 (copy), game_Name (ref), mark (ref)
            local debug_info_ret = debug.info(2, "f");
            local v558 = { debug.info(2, "slna") };
            local _, result = pcall(function() -- Line: 5124
                -- upvalues: debug_info_ret (copy)
                debug_info_ret();
            end);
            local _, result2 = pcall(function() -- Line: 5125
                -- upvalues: debug_info_ret (copy)
                debug_info_ret(game);
            end);
            local v559 = u549[u557];

            if not v559 then
                u549[u557] = {
                    f = debug_info_ret,
                    info = v558,
                    e1 = result,
                    e2 = result2
                };

                return;
            end;

            if debug_info_ret ~= v559.f or (result ~= v559.e1 or result2 ~= v559.e2 and game_Name == game.Name) then
                return mark(32);
            end;

            for i, v in ipairs(v559.info) do
                if v558[i] ~= v then
                    return mark(32);
                end;
            end;
        end);
        local u560 = "newindex";
        xpcall(function() -- Line: 5144
            function workspace.Name() -- Line: 5144
            end;
        end, function() -- Line: 5121
            -- upvalues: u549 (ref), u560 (copy), game_Name (ref), mark (ref)
            local debug_info_ret = debug.info(2, "f");
            local v561 = { debug.info(2, "slna") };
            local _, result = pcall(function() -- Line: 5124
                -- upvalues: debug_info_ret (copy)
                debug_info_ret();
            end);
            local _, result2 = pcall(function() -- Line: 5125
                -- upvalues: debug_info_ret (copy)
                debug_info_ret(game);
            end);
            local v562 = u549[u560];

            if not v562 then
                u549[u560] = {
                    f = debug_info_ret,
                    info = v561,
                    e1 = result,
                    e2 = result2
                };

                return;
            end;

            if debug_info_ret ~= v562.f or (result ~= v562.e1 or result2 ~= v562.e2 and game_Name == game.Name) then
                return mark(32);
            end;

            for i, v in ipairs(v562.info) do
                if v561[i] ~= v then
                    return mark(32);
                end;
            end;
        end);
        local u563 = "namecall";
        xpcall(function() -- Line: 5145
            return workspace:Yeah();
        end, function() -- Line: 5121
            -- upvalues: u549 (ref), u563 (copy), game_Name (ref), mark (ref)
            local debug_info_ret = debug.info(2, "f");
            local v564 = { debug.info(2, "slna") };
            local _, result = pcall(function() -- Line: 5124
                -- upvalues: debug_info_ret (copy)
                debug_info_ret();
            end);
            local _, result2 = pcall(function() -- Line: 5125
                -- upvalues: debug_info_ret (copy)
                debug_info_ret(game);
            end);
            local v565 = u549[u563];

            if not v565 then
                u549[u563] = {
                    f = debug_info_ret,
                    info = v564,
                    e1 = result,
                    e2 = result2
                };

                return;
            end;

            if debug_info_ret ~= v565.f or (result ~= v565.e1 or result2 ~= v565.e2 and game_Name == game.Name) then
                return mark(32);
            end;

            for i, v in ipairs(v565.info) do
                if v564[i] ~= v then
                    return mark(32);
                end;
            end;
        end);
    end;

    probes();
    local v566 = 0;

    while u3.Parent do
        task.wait(5 + math.random() * 3);

        if not u3.Parent then
            break;
        end;

        for _, v in ipairs(v523) do
            if bit32.band(u515, 4) ~= 0 then
                break;
            end;

            if ContentProvider:GetAssetFetchStatus(v) == Enum.AssetFetchStatus.Success and (not oncape(v) and bit32.band(u515, 4) == 0) then
                u515 = u515 + 4;
                u138[1] = bit32.rshift(u515, 2);
            end;
        end;

        if workspace.FallenPartsDestroyHeight ~= workspace.FallenPartsDestroyHeight and bit32.band(u515, 512) == 0 then
            u515 = u515 + 512;
            u138[1] = bit32.rshift(u515, 2);
        end;

        if not (v519 or (v520 or not game:FindService("VirtualInputManager")) and ((v521 or not game:FindService("VirtualUser")) and (v522 or not game:FindService("UGCValidationService")))) and bit32.band(u515, 64) == 0 then
            u515 = u515 + 64;
            u138[1] = bit32.rshift(u515, 2);
        end;

        for _, v in ipairs(v518) do
            if not v.Connected then
                if bit32.band(u515, 256) == 0 then
                    u515 = u515 + 256;
                    u138[1] = bit32.rshift(u515, 2);
                end;

                break;
            end;
        end;

        v566 = v566 + 1;

        if v566 % 3 == 0 then
            probes();
        end;

        if not (u3:FindFirstChild("DoingEmote") or u3:FindFirstChild("DoingEmote1")) then
            for _, descendant in ipairs(u3:GetDescendants()) do
                if (descendant:IsA("RocketPropulsion") or (descendant:IsA("BodyGyro") or (descendant:IsA("BodyVelocity") or descendant:IsA("BodyPosition")))) and u533(descendant) then
                    if bit32.band(u515, 1024) == 0 then
                        u515 = u515 + 1024;
                        u138[1] = bit32.rshift(u515, 2);
                    end;

                    break;
                end;
            end;
        end;

        local v567, v568;

        if Humanoid.Parent and not v527() then
            v567 = Humanoid.WalkSpeed;
            v568 = Humanoid.UseJumpPower and Humanoid.JumpPower or Humanoid.JumpHeight * 10;
        else
            v567 = 0;
            v568 = 0;
        end;

        local math_min_ret = math.min(v567, v516);
        local math_min_ret2 = math.min(v568, v517);
        u138[2] = math_min_ret;
        u138[3] = math_min_ret2;
        v516 = v567;
        v517 = v568;
    end;
end);
HumanoidRootPart.ChildAdded:Connect(function(u569) -- Line: 5196
    -- upvalues: u3 (copy), HumanoidRootPart (copy), bindCustomVelocityLoop (copy), Communicate (copy), u514 (ref)
    if u569:IsA("BodyVelocity") then
        if u569:GetAttribute("deleteme") then
            game.Debris:AddItem(u569, u569:GetAttribute("deleteme"));
        end;

        if u3:GetAttribute("InMech") then
            u569.Velocity = u569.Velocity / 1.45;
        end;
    end;

    if u569.Name ~= "moveme" then
        if u569:IsA("BodyAngularVelocity") then
            if u569.Name ~= "BAV" then
                if u569.P == (1 / 0) and u569.MaxTorque.Y == (1 / 0) then
                    u514(u569);
                end;

                task.wait();

                if u569.P == (1 / 0) and u569.MaxTorque.Y == (1 / 0) then
                    u514(u569);
                end;

                task.wait(0.1);

                if u569.P == (1 / 0) and u569.MaxTorque.Y == (1 / 0) then
                    u514(u569);

                    return;
                end;
            end;
        elseif u569:IsA("BodyThrust") then
            local function _() -- Line: 5243
                -- upvalues: u569 (copy), u514 (ref)
                if u569.Force.X > 900 then
                    u514(u569);
                end;
            end;

            if u569.Force.X > 900 then
                u514(u569);
            end;

            task.wait();

            if u569.Force.X > 900 then
                u514(u569);
            end;

            task.wait(0.1);

            if u569.Force.X > 900 then
                u514(u569);

                return;
            end;
        elseif u569:IsA("BodyGyro") then
            local function _() -- Line: 5257
                -- upvalues: u569 (copy), u514 (ref)
                if u569.P == 90000 and u569.Name ~= "BODYGYRO" then
                    u514(u569);
                end;
            end;

            if u569.P == 90000 and u569.Name ~= "BODYGYRO" then
                u514(u569);
            end;

            task.wait();

            if u569.P == 90000 and u569.Name ~= "BODYGYRO" then
                u514(u569);
            end;

            task.wait(0.1);

            if u569.P == 90000 and u569.Name ~= "BODYGYRO" then
                u514(u569);
            end;
        end;

        return;
    end;

    if u569:GetAttribute("RemoveOthers") then
        for _, child in pairs(HumanoidRootPart:GetChildren()) do
            if child:IsA("BodyVelocity") and child ~= u569 then
                child:Destroy();
            end;
        end;
    end;

    local v570 = HumanoidRootPart:FindFirstChildOfClass("BodyVelocity");

    if v570 and v570:GetAttribute("cantstack") then
        v570:Destroy("");
    end;

    bindCustomVelocityLoop(HumanoidRootPart, u569, Communicate);
end);
u3.AttributeChanged:Connect(u163);
u3.ChildRemoved:Connect(u163);
u3.ChildRemoved:Connect(function(p571) -- Line: 5273
    -- upvalues: Humanoid (copy)
    if p571.Name == "RootAnchor" and p571:GetAttribute("ZombieGrab") then
        for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
            if v.Animation.AnimationId == "rbxassetid://135158785614307" or (v.Animation.AnimationId == "rbxassetid://134661199951792" or v.Animation.AnimationId == "rbxassetid://70810908349660") then
                v:Stop(0);
            end;
        end;
    end;
end);
Humanoid:GetPropertyChangedSignal("FloorMaterial"):Connect(function() -- Line: 5282
    -- upvalues: Humanoid (copy), u160 (ref), u370 (ref)
    if Humanoid.FloorMaterial == Enum.Material.Air then
        if u160 then
            u370:AdjustSpeed(0.5);
        end;
    else
        u370:AdjustSpeed(1);
    end;
end);

local function u574(p572) -- Line: 5292
    repeat
        local v573;
        p572, v573 = string.gsub(p572, "^(-?%d+)(%d%d%d)", "%1,%2");
        k = v573;
    until k == 0;

    return p572;
end;

local function inSong() -- Line: 5303
    -- upvalues: LocalPlayer (copy), u3 (copy)
    local v575 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    local v576;

    if u3:FindFirstChild("DoingEmote") == nil or v575 == nil then
        v576 = false;
    else
        v576 = v575:FindFirstChild("FNF") ~= nil;
    end;

    return v576;
end;

local function u600(p577, p578) -- Line: 5308
    -- upvalues: LocalPlayer (copy), u3 (copy), u101 (copy), u159 (ref), Attribute (ref), u96 (copy), u157 (ref), u156 (ref), ActionCheck (copy), HumanoidRootPart (copy), u151 (copy), Info (copy), u95 (ref), u94 (ref), u467 (copy), u424 (copy)
    local v579 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    local v580;

    if u3:FindFirstChild("DoingEmote") == nil or v579 == nil then
        v580 = false;
    else
        v580 = v579:FindFirstChild("FNF") ~= nil;
    end;

    if v580 then
        return;
    end;

    if u3:FindFirstChild("VisibleFF") then
        return;
    end;

    if u3:FindFirstChild("CrabCamera") or u3:FindFirstChild("WitchCamera") then
        return;
    end;

    local v581 = u3:FindFirstChildOfClass("ForceField");

    if v581 and (v581.Name == "AbsoluteImmortal" and v581:GetAttribute("Emote")) then
        return;
    end;

    if u3:FindFirstChild("Mech") then
        for _, child in pairs(u3:GetChildren()) do
            if tostring(child) == "Freeze" and child:GetAttribute("MechStun") then
                return;
            end;
        end;

        if u3:FindFirstChild("InDash") or (u3:FindFirstChild("Slowed") or u3:FindFirstChild("Ragdoll")) then
            return false;
        end;

        local Freeze = u3:FindFirstChild("Freeze");

        if Freeze and (u3:FindFirstChild("RootAnchor") and not u3:FindFirstChild("CanEscape") or (Freeze:GetAttribute("Forced") or Freeze:GetAttribute("MechStun"))) then
            return false;
        end;
    end;

    local v582 = {
        Goal = "KeyPress",
        Key = Enum.KeyCode.Q
    };

    if u3:FindFirstChild("NoDash") then
        return;
    end;

    local W = Enum.KeyCode.W;
    local u583 = { "Dashh" };
    u101:IsKeyDown(Enum.KeyCode.W);
    local _ = p577 == 0;

    if p577 == 0 then
        W = Enum.KeyCode.W;
    elseif p577 == 90 then
        W = Enum.KeyCode.A;
    elseif p577 == -90 then
        W = Enum.KeyCode.D;
    elseif p577 == 180 then
        W = Enum.KeyCode.S;
    end;

    local v584 = u101:IsKeyDown(Enum.KeyCode.W);

    if not v584 then
        if typeof(p577) == "number" then
            v584 = W == Enum.KeyCode.W;
        else
            v584 = false;
        end;
    end;

    local v585 = u101:IsKeyDown(Enum.KeyCode.S);

    if not v585 then
        if typeof(p577) == "number" then
            v585 = W == Enum.KeyCode.S;
        else
            v585 = false;
        end;
    end;

    local v586 = u101:IsKeyDown(Enum.KeyCode.A);

    if not v586 then
        if typeof(p577) == "number" then
            v586 = W == Enum.KeyCode.A;
        else
            v586 = false;
        end;
    end;

    local v587 = u101:IsKeyDown(Enum.KeyCode.D);

    if not v587 then
        if typeof(p577) == "number" then
            v587 = W == Enum.KeyCode.D;
        else
            v587 = false;
        end;
    end;

    if (v586 or v587) and tick() - (u3:GetAttribute("SideDashDisable") or 0) < 0.15 then
        return;
    end;

    if p577 == Enum.KeyCode.Q and (tick() - (u3:GetAttribute("EmoteStarted") or 0) < 0.5 and (v584 or not (v585 or (v586 or (v587 or v584))))) then
        return;
    end;

    if (u3:FindFirstChild("Ragdoll") or u3:FindFirstChild("CanEscape")) and (tick() - u159 > 30 and not v584) then
        table.insert(u583, "Ragdoll");

        if u3:FindFirstChild("CanEscape") and not u3:FindFirstChild("Ragdoll") then
            table.insert(u583, "FakeRagdoll");
        end;
    end;

    local v588 = true;

    if u3:GetAttribute("InMech") and u3:FindFirstChild("M1ing") then
        v588 = false;
    elseif u3:FindFirstChild("InDash") then
        v588 = false;
    end;

    local v589 = Attribute and u96.forwardDashCooldown or 5;
    local v590 = Attribute and u96.sideDashCooldown or 2;
    local u591 = Attribute and u96.backDashCooldown or v589;
    local u592 = v589 ~= 5 and not workspace:GetAttribute("VIPServer") and 5 or v589;

    if u3:GetAttribute("InMech") then
        if u157 == 3 and (tick() - u156 < 4 and not v584) then
            return;
        end;

        if u3:FindFirstChild("M1ing") or u3:FindFirstChild("MechSkillUsage") then
            return;
        end;

        v590 = 0.3;
        u592 = 0.3;
        u591 = 0.3;
    end;

    if (u3:GetAttribute("CircusSpectator") or u3:HasTag("InParty")) and (u101:IsKeyDown(Enum.KeyCode.W) or not (v585 or (v586 or v587))) then
        return;
    end;

    if ActionCheck:Check(u3, u583) and (not HumanoidRootPart:FindFirstChild("dodgevelocity") and v588) then
        if u3:FindFirstChild("DoingEmote") then
            u151({
                Goal = "CancelEmote"
            });
        end;

        local function v595() -- Line: 5441
            -- upvalues: u3 (ref), Info (ref), LocalPlayer (ref), u592 (ref), u591 (ref), u101 (ref), W (ref), u95 (ref), u156 (ref)
            local v593 = not (u3:FindFirstChild("DashReset3rd") or Info.psplus.on("NoDashCooldown", LocalPlayer));
            local v594 = u592;

            if u591 ~= u592 and not (u101:IsKeyDown(Enum.KeyCode.W) or not u101:IsKeyDown(Enum.KeyCode.S) and W ~= Enum.KeyCode.S) then
                v594 = u591;
            end;

            if tick() - u95 < v594 and v593 then
                W = nil;

                return "z";
            end;

            if u101:IsKeyDown(Enum.KeyCode.W) then
                W = Enum.KeyCode.W;
            elseif u101:IsKeyDown(Enum.KeyCode.S) then
                W = Enum.KeyCode.S;

                if u3:GetAttribute("InMech") and (u3:GetAttribute("InMech") and (u3:FindFirstChild("MechDash") and tick() - u156 <= 0.475)) then
                    return "z";
                end;
            end;

            if W ~= Enum.KeyCode.W and (u3:GetAttribute("InMech") and (u3:FindFirstChild("M1ing") or (u3:FindFirstChild("MechSkillUsage") or u3:FindFirstChild("Freeze")))) then
                W = nil;

                return "z";
            end;

            if W == Enum.KeyCode.W and u3:GetAttribute("InMech") then
                if u3:FindFirstChild("M1ing") or (u3:FindFirstChild("MechSkillUsage") or u3:FindFirstChild("Freeze")) then
                    W = nil;

                    return "z";
                end;

                local MechDash = u3:FindFirstChild("MechDash");

                if MechDash and MechDash:GetAttribute("Back") then
                    W = nil;

                    return "z";
                end;
            end;

            u95 = tick();
        end;

        if v584 or v585 then
            if v595() == "z" then
                return;
            end;
        elseif v586 or v587 then
            if u3:GetAttribute("InMech") and (u3:FindFirstChild("Freeze") or (u3:FindFirstChild("M1ing") or u3:FindFirstChild("MechSkillUsage"))) then
                return;
            end;

            local v596 = not Info.psplus.on("NoDashCooldown", LocalPlayer);
            local Attribute2 = u3:GetAttribute("AfterimageDash");
            local v597 = Info.psplus.on("TeleportDash", u3) and 1 or Attribute2;

            if v597 and v597 > 0 then
                v596 = false;
            end;

            if u3:FindFirstChild("MechDash") and tick() - u156 <= 0.475 then
                return;
            end;

            if tick() - u94 < v590 and v596 then
                W = nil;

                return "z";
            end;

            if v586 then
                W = Enum.KeyCode.A;
            elseif v587 then
                W = Enum.KeyCode.D;
            end;

            u94 = tick();
        elseif v595() == "z" then
            return;
        end;

        if W then
            v582.Dash = W;
            task.spawn(function() -- Line: 5544
                -- upvalues: u583 (copy), u159 (ref), LocalPlayer (ref), u467 (ref), u3 (ref), u95 (ref), u94 (ref), u424 (ref), W (ref)
                local v598 = nil;

                if table.find(u583, "Ragdoll") then
                    u159 = tick() - 29;

                    if LocalPlayer.Name == "22freshfrenchfries" then
                        warn("TEMPORARY CD");
                    end;

                    local v599 = tick();

                    if table.find(u583, "FakeRagdoll") then
                        u467();
                    end;

                    if not table.find(u583, "FakeRagdoll") then
                        repeat
                            task.wait();
                        until not (u3:FindFirstChild("Ragdoll") and (not table.find(u583, "FakeRagdoll") and tick() - v599 <= 0.75));
                    end;

                    if tick() - v599 > 0.75 then
                        return;
                    end;

                    v598 = 40;
                    u95 = tick();
                    u94 = tick();
                else
                    u467();
                end;

                u424(W, v598, table.find(u583, "FakeRagdoll"));
            end);
            u151(v582);
        end;
    end;
end;

local u601 = false;
local u602 = false;
local u603 = false;
local u604 = {};
local u605 = nil;
local u606 = 0;

local function bound(p607, p608, p609) -- Line: 5586
    -- upvalues: LocalPlayer (copy)
    return p607.Name == (LocalPlayer:GetAttribute("S_Controller" .. p608) or p609);
end;

local function stopblock() -- Line: 5589
    -- upvalues: u97 (ref), u605 (ref), u606 (ref), u151 (copy)
    if not u97 then
        return;
    end;

    u97 = false;
    u605 = nil;
    u606 = u606 + 1;
    u151({
        Goal = "KeyRelease",
        Key = Enum.KeyCode.F
    });
end;

local GuiService = game:GetService("GuiService");

local function release(p610) -- Line: 5598
    -- upvalues: u605 (ref), u97 (ref), u606 (ref), u151 (copy), u604 (copy), u162 (ref)
    if (not p610 or p610 == u605) and u97 then
        u97 = false;
        u605 = nil;
        u606 = u606 + 1;
        u151({
            Goal = "KeyRelease",
            Key = Enum.KeyCode.F
        });
    end;

    for i, v in pairs(u604) do
        if not p610 or p610 == v.input then
            u604[i] = nil;

            if v.action == "Jump" then
                u162 = false;
                u151({
                    Goal = "KeyRelease",
                    Key = Enum.KeyCode.Space
                });
            elseif v.action == "Punch" then
                u151({
                    Goal = "LeftClickRelease",
                    Mobile = true
                });
            end;
        end;
    end;
end;

local u611 = {
    u101.GamepadDisconnected:Connect(release),
    u101:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 5614
        -- upvalues: u101 (copy), release (copy)
        if u101.PreferredInput ~= Enum.PreferredInput.Gamepad then
            release();
        end;
    end),
    LocalPlayer:GetAttributeChangedSignal("S_ControllerBlockMode"):Connect(stopblock),
    GuiService:GetPropertyChangedSignal("MenuIsOpen"):Connect(function() -- Line: 5618
        -- upvalues: GuiService (copy), release (copy)
        if GuiService.MenuIsOpen then
            release();
        end;
    end),
    Humanoid.Died:Connect(function() -- Line: 5621
        -- upvalues: release (copy)
        release();
    end)
};

for _, v in ipairs({ "GameExtraSettingsOpen", "GameControllerRebinding", "GameTopbarMenuOpen", "GameTopbarFocused" }) do
    local AttributeChangedSignal = LocalPlayer:GetAttributeChangedSignal(v);
    table.insert(u611, AttributeChangedSignal:Connect(function() -- Line: 5624
        -- upvalues: LocalPlayer (copy), v (copy), release (copy)
        if LocalPlayer:GetAttribute(v) then
            release();
        end;
    end));
end;

script.Destroying:Once(function() -- Line: 5628
    -- upvalues: release (copy), u611 (copy)
    release();

    for _, v in ipairs(u611) do
        v:Disconnect();
    end;
end);
u101.InputBegan:Connect(function(p612, p613) -- Line: 5633
    -- upvalues: LocalPlayer (copy), u3 (copy), ContextActionService (copy), u603 (ref), u602 (ref), u179 (ref), u162 (ref), u604 (copy), u151 (copy), u101 (copy), getActiveClientCharacter (copy), Attribute (ref), u600 (copy), ActionCheck (copy), u180 (ref), u155 (ref), u160 (ref), u163 (ref), u97 (ref), u605 (ref), u606 (ref), HumanoidRootPart (copy), Humanoid (copy)
    local v614 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    local v615;

    if u3:FindFirstChild("DoingEmote") == nil or v614 == nil then
        v615 = false;
    else
        v615 = v614:FindFirstChild("FNF") ~= nil;
    end;

    if v615 then
        return;
    end;

    local KeyCode = p612.KeyCode;
    local v616 = p612.UserInputType.Name:find("Gamepad") ~= nil;
    local v617 = v616 and KeyCode.Name == (LocalPlayer:GetAttribute("S_ControllerJump") or "ButtonA") and next(ContextActionService:GetBoundActionInfo("FNFLanes")) == nil;
    u603 = KeyCode == Enum.KeyCode.ButtonB and ((LocalPlayer:GetAttribute("GameTopbarMenuOpen") == true or LocalPlayer:GetAttribute("GameTopbarFocused") == true) and true or LocalPlayer:GetAttribute("GameTopbarBackHeld") == true);

    if u603 then
        u602 = false;

        return;
    end;

    if v616 and (not u179 or (game:GetService("GuiService").MenuIsOpen or (LocalPlayer:GetAttribute("GameExtraSettingsOpen") or (LocalPlayer:GetAttribute("GameControllerRebinding") or (LocalPlayer:GetAttribute("GameTopbarMenuOpen") or (LocalPlayer:GetAttribute("GameTopbarFocused") or game:GetService("GuiService").SelectedObject)))))) then
        return;
    end;

    if KeyCode == Enum.KeyCode.Space or v617 then
        u162 = true;
    end;

    if v617 then
        u604[KeyCode] = {
            action = "Jump",
            input = p612.UserInputType
        };
        u151({
            Goal = "KeyPress",
            Key = Enum.KeyCode.Space
        });
    end;

    if p613 then
        return;
    end;

    if p612.UserInputType == Enum.UserInputType.MouseButton1 or p612.UserInputType == Enum.UserInputType.Touch then
        local _ = u101.KeyboardEnabled;
        local _ = p612.UserInputType == Enum.UserInputType.Touch;
        local shared_GetCrushingPullHit = shared.GetCrushingPullHit;
        local v618 = getActiveClientCharacter() or u3;

        if v618 then
            v618 = v618:FindFirstChildOfClass("Tool");
        end;

        local v619;

        if v618 then
            v619 = v618:GetAttribute("Name") or v618.Name;
        else
            v619 = v618;
        end;

        local v620 = {
            Goal = "LeftClick",
            ToolName = v619
        };

        if shared_GetCrushingPullHit then
            shared_GetCrushingPullHit = shared_GetCrushingPullHit(v618);
        end;

        v620.CrushingPull = shared_GetCrushingPullHit;
        local v621 = shared.SniperShot and shared.SniperShot();
        v620.Sniper = v621;
        u151(v620);
    elseif Attribute and p612.UserInputType == Enum.UserInputType.MouseButton2 then
        local v622 = getActiveClientCharacter() or u3;

        if v622 then
            v622 = v622:FindFirstChildOfClass("Tool");
        end;

        if not v622 then
            return;
        end;

        if v622:GetAttribute("Skill") ~= true and v622:GetAttribute("CustomMove") ~= true then
            return;
        end;

        local shared_GetCrushingPullHit = shared.GetCrushingPullHit;
        local v623 = {
            Goal = "RightClick",
            ToolName = v622:GetAttribute("Name") or v622.Name
        };

        if shared_GetCrushingPullHit then
            shared_GetCrushingPullHit = shared_GetCrushingPullHit(v622);
        end;

        v623.CrushingPull = shared_GetCrushingPullHit;
        u151(v623);
    elseif p612.UserInputType == Enum.UserInputType.Keyboard then
        local v624 = {
            Goal = "KeyPress",
            Key = KeyCode
        };

        if KeyCode == Enum.KeyCode.G then
            v624.MoveDirection = u3.Humanoid.MoveDirection;
        end;

        if KeyCode == Enum.KeyCode.Q then
            if (u101:IsKeyDown(Enum.KeyCode.W) or not (u101:IsKeyDown(Enum.KeyCode.S) or (u101:IsKeyDown(Enum.KeyCode.A) or u101:IsKeyDown(Enum.KeyCode.D)))) and u3:FindFirstChild("WallCombo") then
                u151({
                    Goal = "Wall Combo"
                });

                return;
            end;

            u600(KeyCode);
        elseif KeyCode == Enum.KeyCode.B then
            if shared.emotegui then
                shared.emotegui();
            end;
        elseif KeyCode == Enum.KeyCode.F then
            local v625, v626;

            if u3:FindFirstChild("DoingEmote") then
                u151({
                    Goal = "CancelEmote"
                });
                v625 = 0;
                v626 = false;
            else
                v625 = 0;
                v626 = false;
            end;

            repeat
                if u101:IsKeyDown(Enum.KeyCode.F) then
                    if (ActionCheck:Check(u3) and not u3:GetAttribute("Blocking") or u3:GetAttribute("HasTrashcan")) and (tick() - v625 > 0.1 and not (v626 and (u3:FindFirstChild("NoBlock") or (u3:FindFirstChild("IntroBind") or (u3:FindFirstChild("CrabCamera") or u3:FindFirstChild("WitchCamera")))))) then
                        v625 = tick();
                        u151(v624);
                        v626 = true;
                    end;

                    task.wait();
                end;
            until not u101:IsKeyDown(Enum.KeyCode.F);
        else
            u151(v624);
        end;
    end;

    if KeyCode == Enum.KeyCode.W and not u180 then
        u155 = u155 + 1;

        if u155 >= 2 then
            u160 = true;
            u155 = 0;
            u163();
        end;

        task.delay(0.2, function() -- Line: 5782
            -- upvalues: u155 (ref)
            u155 = 0;
        end);
    elseif KeyCode == Enum.KeyCode.S and not u180 then
        u160 = false;
        u163();
    end;

    if v616 and KeyCode.Name == (LocalPlayer:GetAttribute("S_ControllerBlock") or "ButtonX") then
        if u97 then
            if LocalPlayer:GetAttribute("S_ControllerBlockMode") == "Toggle" then
                if not u97 then
                    return;
                end;

                u97 = false;
                u605 = nil;
                u606 = u606 + 1;
                u151({
                    Goal = "KeyRelease",
                    Key = Enum.KeyCode.F
                });
            end;

            return;
        end;

        u604[KeyCode] = {
            action = "Block",
            input = p612.UserInputType
        };
        u97 = true;
        u605 = p612.UserInputType;
        u606 = u606 + 1;
        local v627 = {
            Goal = "KeyPress",
            Key = Enum.KeyCode.F
        };
        local v628, v629;

        if u3:FindFirstChild("DoingEmote") then
            u151({
                Goal = "CancelEmote"
            });
            v628 = 0;
            v629 = false;
        else
            v628 = 0;
            v629 = false;
        end;

        repeat
            if u97 then
                if (ActionCheck:Check(u3) and not u3:GetAttribute("Blocking") or u3:GetAttribute("HasTrashcan")) and (tick() - v628 > 0.1 and not (v629 and (u3:FindFirstChild("NoBlock") or (u3:FindFirstChild("IntroBind") or (u3:FindFirstChild("CrabCamera") or u3:FindFirstChild("WitchCamera")))))) then
                    v628 = tick();
                    u151(v627);
                    v629 = true;
                end;

                task.wait();
            end;
        until not u97 or u606 ~= u606;
    else
        if v616 and KeyCode.Name == (LocalPlayer:GetAttribute("S_ControllerDash") or "ButtonY") then
            local v630;

            if u3:FindFirstChild("Ragdoll") or u3:FindFirstChild("CanEscape") then
                local workspace_CurrentCamera2 = workspace.CurrentCamera;

                if workspace_CurrentCamera2 then
                    local Position = workspace_CurrentCamera2.CFrame.Position;
                    local v631 = workspace_CurrentCamera2.CFrame.LookVector * Vector3.new(1, 0, 1);
                    v630 = CFrame.lookAt(Position, Position + (v631.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v631.Unit));
                else
                    v630 = CFrame.new();
                end;
            else
                v630 = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart.Position + (HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit);
            end;

            local v632 = v630 + Humanoid.MoveDirection * 15;
            local p = v632.p;
            local unit = (Vector3.new(p.X, v630.p.Y, p.Z) - v630.p).unit;
            local v633 = v630.LookVector:Dot(unit);
            local math_acos_ret = math.acos(v633);
            local math_deg_ret = math.deg(math_acos_ret);
            local v634 = 0;

            if math_deg_ret > -45 and math_deg_ret < 45 then
                v634 = 0;
            elseif math_deg_ret > 135 and math_deg_ret < 215 then
                v634 = 180;
            elseif math_deg_ret >= 45 and math_deg_ret <= 135 then
                local v635 = v630 * CFrame.new(15, 0, 0);
                local v636 = v630 * CFrame.new(-15, 0, 0);
                v634 = (v632.p - v635.p).magnitude > (v632.p - v636.p).magnitude and 90 or -90;
            end;

            if v634 == 0 and u3:FindFirstChild("WallCombo") then
                u151({
                    Goal = "Wall Combo"
                });

                return;
            end;

            u600(v634);

            return;
        end;

        if v616 and KeyCode.Name == (LocalPlayer:GetAttribute("S_ControllerAttack") or "ButtonB") then
            u604[KeyCode] = {
                action = "Punch",
                input = p612.UserInputType
            };
            local v637 = {
                Goal = "LeftClick",
                Mobile = true
            };
            local v638 = shared.SniperShot and shared.SniperShot();
            v637.Sniper = v638;
            u151(v637);

            return;
        end;

        if v616 and KeyCode.Name == (LocalPlayer:GetAttribute("S_ControllerAwakening") or "DPadUp") then
            u151({
                Goal = "KeyPress",
                Key = Enum.KeyCode.G,
                MoveDirection = u3.Humanoid.MoveDirection
            });
        end;
    end;
end);
local u639 = false;
u101.InputEnded:Connect(function(p640, p641) -- Line: 5889
    -- upvalues: u604 (copy), u603 (ref), u602 (ref), u601 (ref), u162 (ref), u151 (copy), u180 (ref), u160 (ref), u163 (ref), LocalPlayer (copy), u97 (ref), u605 (ref), u606 (ref)
    local KeyCode = p640.KeyCode;
    local v642 = u604[KeyCode];
    u604[KeyCode] = nil;

    if KeyCode == Enum.KeyCode.ButtonB and u603 then
        u603 = false;
        u602 = false;

        if not v642 then
            return;
        end;
    end;

    if KeyCode == Enum.KeyCode.ButtonY then
        u601 = false;
    end;

    if KeyCode == Enum.KeyCode.ButtonB then
        u602 = false;
    end;

    if KeyCode == Enum.KeyCode.Space or v642 and v642.action == "Jump" then
        u162 = false;
    end;

    if v642 and v642.action == "Jump" then
        u151({
            Goal = "KeyRelease",
            Key = Enum.KeyCode.Space
        });
    end;

    if p641 and not v642 then
        return;
    end;

    if KeyCode == Enum.KeyCode.W and not u180 then
        u160 = false;
        u163();
    end;

    if p640.UserInputType == Enum.UserInputType.MouseButton1 or p640.UserInputType == Enum.UserInputType.Touch then
        u151({
            Goal = "LeftClickRelease"
        });
    elseif p640.UserInputType == Enum.UserInputType.Keyboard then
        u151({
            Goal = "KeyRelease",
            Key = KeyCode
        });
    end;

    if v642 and v642.action == "Block" then
        if LocalPlayer:GetAttribute("S_ControllerBlockMode") ~= "Toggle" then
            if not u97 then
                return;
            end;

            u97 = false;
            u605 = nil;
            u606 = u606 + 1;
            u151({
                Goal = "KeyRelease",
                Key = Enum.KeyCode.F
            });
        end;
    elseif v642 and v642.action == "Punch" then
        u151({
            Goal = "LeftClickRelease",
            Mobile = true
        });
    end;
end);
local u643 = 0;
local u644 = 0;
local u645 = 0;

local function _() -- Line: 5959
    return math.random(1, 2) == 1 and -1 or 1;
end;

local u646 = nil;
local u647 = 0;
shared.shakes = { 0, 0, 0 };

function shared.addshake(p648, p649, p650) -- Line: 5965
    -- upvalues: LocalPlayer (copy), u647 (ref), u646 (ref), u643 (ref), u644 (ref), u645 (ref)
    if LocalPlayer:GetAttribute("S_RemoveCameraShake") and not p649 then
        return;
    end;

    if LocalPlayer:GetAttribute("S_ReducedCamshake") and not p649 then
        p648 = p648 / 2;
    end;

    if not p649 then
        p648 = p648 * (LocalPlayer:GetAttribute("S_ShakeScale") or 1);
    end;

    if p648 ~= p648 or math.abs(p648) > 10000 then
        return;
    end;

    if p650 then
        u647 = math.max(u647, p650);
    end;

    if not u646 then
        u646 = shared.loop(function() -- Line: 5989
            -- upvalues: u643 (ref), u644 (ref), u645 (ref), u647 (ref), u646 (ref)
            u643 = u643 * (math.random(1, 2) == 1 and -1 or 1);
            u644 = u644 * (math.random(1, 2) == 1 and -1 or 1);
            u645 = u645 * (math.random(1, 2) == 1 and -1 or 1);
            shared.shakes = { u643, u644, u645 };
            local v651;

            if u647 > 0 then
                u647 = u647 - 1;
                v651 = 0.55;
            else
                v651 = 0.85;
            end;

            u643 = u643 * v651;
            u644 = u644 * v651;
            u645 = u645 * v651;

            if math.abs(u643) <= 0.05 and (math.abs(u644) <= 0.05 and math.abs(u645) <= 0.05) then
                u643 = 0;
                u644 = 0;
                u645 = 0;
                u646();
                u646 = nil;
            end;
        end, 60);
    end;

    u643 = u643 + p648 * (math.random(1, 2) == 1 and -1 or 1);
    u644 = u644 + p648 * (math.random(1, 2) == 1 and -1 or 1);
    u645 = u645 + p648 * (math.random(1, 2) == 1 and -1 or 1);
end;

function shared.dashcd() -- Line: 6019
    -- upvalues: u95 (ref), u94 (ref)
    u95 = tick();
    u94 = tick();
end;

local Bar = PlayerGui:WaitForChild("Bar");

if u178 and not game:GetService("UserInputService").KeyboardEnabled then
    local u652 = game.ReplicatedFirst.MobileFrame:Clone();
    local JumpButton = PlayerGui:WaitForChild("TouchGui"):WaitForChild("TouchControlFrame"):WaitForChild("JumpButton");
    local u653 = nil;
    local u654 = nil;

    for _, child in pairs(u652:GetChildren()) do
        if child:IsA("ImageButton") then
            child.Size = UDim2.new(0, JumpButton.Size.X.Offset - 16, 0, JumpButton.Size.Y.Offset - 16);
        end;
    end;

    local function v656() -- Line: 6038
        -- upvalues: LocalPlayer (copy), u652 (ref), JumpButton (ref), u653 (ref), u654 (ref)
        local v655 = 16;

        if LocalPlayer:GetAttribute("S_BiggerMobile") then
            local Attribute2 = LocalPlayer:GetAttribute("S_BiggerMobile");
            v655 = v655 * (2 - math.clamp(Attribute2, 0.5, 3));
        end;

        for _, child in pairs(u652:GetChildren()) do
            if child:IsA("ImageButton") then
                child.Size = UDim2.new(0, JumpButton.Size.X.Offset - v655, 0, JumpButton.Size.Y.Offset - v655);
            end;
        end;

        if u653 then
            u653.Size = UDim2.new(0, JumpButton.Size.X.Offset - v655, 0, JumpButton.Size.Y.Offset - v655);
        end;

        if u654 then
            u654.Size = UDim2.new(0, JumpButton.Size.X.Offset - v655, 0, JumpButton.Size.Y.Offset - v655);
        end;
    end;

    v656();
    LocalPlayer:GetAttributeChangedSignal("S_BiggerMobile"):Connect(v656);
    local v657 = JumpButton;
    v657:ClearAllChildren();
    JumpButton = JumpButton:Clone();
    JumpButton.Parent = v657.Parent;
    JumpButton.Visible = true;
    v657:Destroy();

    for _, child in pairs(u652:GetChildren()) do
        child.Parent = JumpButton;
    end;

    u652 = JumpButton;
    local BlockButton = u652.BlockButton;
    local PunchButton = u652.PunchButton;
    local DashButton = u652.DashButton;
    local ShiftLockButton = u652.ShiftLockButton;
    u653 = u652:FindFirstChild("UppercutButton");
    u654 = u652:FindFirstChild("DownslamButton");
    local RSpecialButton = u652:FindFirstChild("RSpecialButton");

    for _, v in pairs({
        BlockButton,
        PunchButton,
        DashButton,
        ShiftLockButton,
        u653,
        u654,
        RSpecialButton
    }) do
        if v then
            Instance.new("UIScale").Parent = v;
        end;
    end;

    local u658 = false;
    local u659 = false;
    local u660 = {};
    require(LocalPlayer.PlayerScripts.PlayerModule.CameraModule.CameraInput);
    require(LocalPlayer.PlayerScripts.PlayerModule):GetControls();
    shared.draggingButtons = false;
    shared.draggingBar = false;
    shared.draggingHotbar = false;

    if u3 and u3.Parent then
        u3:SetAttribute("DraggingButtons", false);
        u3:SetAttribute("DraggingBar", false);
        u3:SetAttribute("DraggingHotbar", false);
    end;

    local function _() -- Line: 6106
        -- upvalues: u659 (ref)
        return u659 or (shared.draggingBar or shared.draggingHotbar);
    end;

    local u661 = {};
    local u662 = {};

    local function teardownHold(p663) -- Line: 6114
        -- upvalues: u661 (copy)
        local v664 = u661[p663];

        if not v664 then
            return;
        end;

        u661[p663] = nil;

        for _, v in ipairs(v664.conns) do
            v:Disconnect();
        end;
    end;

    local function safetyReleaseAndTeardown(p665) -- Line: 6121
        -- upvalues: u661 (copy)
        local v666 = u661[p665];

        if not v666 then
            return;
        end;

        local currentRelease = v666.currentRelease;
        local v667 = u661[p665];

        if v667 then
            u661[p665] = nil;

            for _, v in ipairs(v667.conns) do
                v:Disconnect();
            end;
        end;

        if currentRelease then
            currentRelease();
        end;
    end;

    local function v670() -- Line: 6129
        -- upvalues: u652 (ref), u101 (copy), u661 (copy)
        u652.Visible = u101.PreferredInput == Enum.PreferredInput.Touch;

        if not u652.Visible then
            for i in pairs(u661) do
                local v668 = u661[i];

                if v668 then
                    local currentRelease = v668.currentRelease;
                    local v669 = u661[i];

                    if v669 then
                        u661[i] = nil;

                        for _, v in ipairs(v669.conns) do
                            v:Disconnect();
                        end;
                    end;

                    if currentRelease then
                        currentRelease();
                    end;
                end;
            end;
        end;
    end;

    local u671 = u101:GetPropertyChangedSignal("PreferredInput"):Connect(v670);
    v670();
    u652.Destroying:Once(function() -- Line: 6137
        -- upvalues: u671 (copy)
        u671:Disconnect();
    end);

    local function registerHoldButton(u672, p673, u674, p675) -- Line: 6139
        -- upvalues: LocalPlayer (copy), u661 (copy), u101 (copy), u662 (copy)
        u672.InputBegan:Connect(function(u676) -- Line: 6140
            -- upvalues: LocalPlayer (ref), u661 (ref), u672 (copy), u674 (copy), u101 (ref)
            local v677 = not LocalPlayer:GetAttribute("S_LegacyButtons");

            if not v677 and LocalPlayer:GetAttribute("S_ButtonSwipe") ~= true then
                return;
            end;

            if u676.UserInputType ~= Enum.UserInputType.Touch and u676.UserInputType ~= Enum.UserInputType.MouseButton1 then
                return;
            end;

            if u661[u676] then
                return;
            end;

            local u678 = {
                currentBtn = u672,
                currentRelease = u674,
                legacyOff = v677,
                conns = {}
            };
            u661[u676] = u678;

            local function onEnd() -- Line: 6159
                -- upvalues: u678 (copy), u676 (copy), u661 (ref)
                if u678.legacyOff then
                    local v679 = u676;
                    local v680 = u661[v679];

                    if not v680 then
                        return;
                    end;

                    local currentRelease = v680.currentRelease;
                    local v681 = u661[v679];

                    if v681 then
                        u661[v679] = nil;

                        for _, v in ipairs(v681.conns) do
                            v:Disconnect();
                        end;
                    end;

                    if currentRelease then
                        currentRelease();
                    end;
                else
                    local v682 = u676;
                    local v683 = u661[v682];

                    if not v683 then
                        return;
                    end;

                    u661[v682] = nil;

                    for _, v in ipairs(v683.conns) do
                        v:Disconnect();
                    end;
                end;
            end;

            table.insert(u678.conns, u101.InputEnded:Connect(function(p684) -- Line: 6167
                -- upvalues: u676 (copy), u678 (copy), u661 (ref)
                if p684 == u676 then
                    if u678.legacyOff then
                        local v685 = u676;
                        local v686 = u661[v685];

                        if not v686 then
                            return;
                        end;

                        local currentRelease = v686.currentRelease;
                        local v687 = u661[v685];

                        if v687 then
                            u661[v685] = nil;

                            for _, v in ipairs(v687.conns) do
                                v:Disconnect();
                            end;
                        end;

                        if currentRelease then
                            currentRelease();
                        end;
                    else
                        local v688 = u676;
                        local v689 = u661[v688];

                        if not v689 then
                            return;
                        end;

                        u661[v688] = nil;

                        for _, v in ipairs(v689.conns) do
                            v:Disconnect();
                        end;
                    end;
                end;
            end));
            table.insert(u678.conns, u676.Changed:Connect(function() -- Line: 6170
                -- upvalues: u676 (copy), u678 (copy), u661 (ref)
                if u676.UserInputState == Enum.UserInputState.End or u676.UserInputState == Enum.UserInputState.Cancel then
                    if u678.legacyOff then
                        local v690 = u676;
                        local v691 = u661[v690];

                        if not v691 then
                            return;
                        end;

                        local currentRelease = v691.currentRelease;
                        local v692 = u661[v690];

                        if v692 then
                            u661[v690] = nil;

                            for _, v in ipairs(v692.conns) do
                                v:Disconnect();
                            end;
                        end;

                        if currentRelease then
                            currentRelease();
                        end;
                    else
                        local v693 = u676;
                        local v694 = u661[v693];

                        if not v694 then
                            return;
                        end;

                        u661[v693] = nil;

                        for _, v in ipairs(v694.conns) do
                            v:Disconnect();
                        end;
                    end;
                end;
            end));
        end);

        if p675 then
            table.insert(u662, {
                btn = u672,
                press = p673,
                release = u674
            });
        end;
    end;

    local function findSwipeTargetAt(p695) -- Line: 6184
        -- upvalues: u662 (copy)
        for _, v in ipairs(u662) do
            if v.btn.Visible then
                local AbsolutePosition = v.btn.AbsolutePosition;
                local AbsoluteSize = v.btn.AbsoluteSize;

                if p695.X >= AbsolutePosition.X and (p695.X <= AbsolutePosition.X + AbsoluteSize.X and (p695.Y >= AbsolutePosition.Y and p695.Y <= AbsolutePosition.Y + AbsoluteSize.Y)) then
                    return v;
                end;
            end;
        end;

        return nil;
    end;

    u101.InputChanged:Connect(function(p696) -- Line: 6198
        -- upvalues: LocalPlayer (copy), u659 (ref), u661 (copy), findSwipeTargetAt (copy)
        if LocalPlayer:GetAttribute("S_ButtonSwipe") ~= true then
            return;
        end;

        if u659 or (shared.draggingBar or shared.draggingHotbar) then
            return;
        end;

        local v697 = u661[p696];

        if not v697 then
            return;
        end;

        if p696.UserInputType ~= Enum.UserInputType.Touch and p696.UserInputType ~= Enum.UserInputType.MouseButton1 then
            return;
        end;

        local v698 = findSwipeTargetAt((Vector2.new(p696.Position.X, p696.Position.Y)));

        if not v698 then
            return;
        end;

        if v698.btn == v697.currentBtn then
            return;
        end;

        local currentRelease = v697.currentRelease;
        v697.currentBtn = v698.btn;
        v697.currentRelease = v698.release;

        if currentRelease then
            currentRelease();
        end;

        if v698.press then
            v698.press();
        end;
    end);
    task.spawn(function() -- Line: 6219
        -- upvalues: LocalPlayer (copy), u661 (copy)
        while LocalPlayer.Parent do
            task.wait(0.5);

            for i, v in pairs(u661) do
                if i.UserInputState == Enum.UserInputState.End or i.UserInputState == Enum.UserInputState.Cancel then
                    if v.legacyOff then
                        local v699 = u661[i];

                        if v699 then
                            local currentRelease = v699.currentRelease;
                            local v700 = u661[i];

                            if v700 then
                                u661[i] = nil;

                                for _, v2 in ipairs(v700.conns) do
                                    v2:Disconnect();
                                end;
                            end;

                            if currentRelease then
                                currentRelease();
                            end;
                        end;
                    else
                        local v701 = u661[i];

                        if v701 then
                            u661[i] = nil;

                            for _, v2 in ipairs(v701.conns) do
                                v2:Disconnect();
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end);

    local function u703() -- Line: 6235
        -- upvalues: BlockButton (copy), PunchButton (copy), DashButton (copy), ShiftLockButton (copy), u653 (ref), u654 (ref), RSpecialButton (copy), u151 (copy)
        local v702 = {};

        for _, v in pairs({
            BlockButton,
            PunchButton,
            DashButton,
            ShiftLockButton,
            u653,
            u654,
            RSpecialButton
        }) do
            if v then
                v702[v.Name] = {
                    v.Position.X.Scale,
                    v.Position.X.Offset,
                    v.Position.Y.Scale,
                    v.Position.Y.Offset,
                    v.UIScale.Scale
                };
                v.ImageColor3 = Color3.new(1, 1, 1);
            end;
        end;

        u151({
            Goal = "Save Mobile Layout",
            Positions = v702
        });
    end;

    u3:GetAttributeChangedSignal("DraggingButtons"):Connect(function() -- Line: 6249
        -- upvalues: u659 (ref), u3 (copy), u660 (copy), u703 (copy), BlockButton (copy), PunchButton (copy), DashButton (copy), ShiftLockButton (copy), u653 (ref), u654 (ref), RSpecialButton (copy), u101 (copy)
        u659 = u3:GetAttribute("DraggingButtons");
        shared.draggingButtons = u659;

        if not u659 then
            for _, v in pairs(u660) do
                v:Disconnect();
            end;

            table.clear(u660);
            u703();

            return;
        end;

        game:GetService("StarterGui"):SetCore(
            "SendNotification",
            {
                Title = "NOTIFICATION",
                Text = "pinch to resize individual buttons",
                Duration = 5
            }
        );
        local u704 = false;
        local u705 = nil;

        for _, v in pairs({
            BlockButton,
            PunchButton,
            DashButton,
            ShiftLockButton,
            u653,
            u654,
            RSpecialButton
        }) do
            if v then
                local u706 = nil;
                local u707 = nil;
                local u708 = nil;
                local u709 = nil;
                v.ImageColor3 = Color3.fromRGB(85, 170, 255);

                local function update(p710) -- Line: 6287
                    -- upvalues: u708 (ref), v (copy), u709 (ref)
                    local v711 = p710.Position - u708;
                    v.Position = UDim2.new(u709.X.Scale, u709.X.Offset + v711.X, u709.Y.Scale, u709.Y.Offset + v711.Y);
                end;

                local v713 = v.InputBegan:Connect(function(u712) -- Line: 6292
                    -- upvalues: u704 (ref), v (copy), u706 (ref), u708 (ref), u709 (ref), u705 (ref)
                    if u704 and u704 ~= v then
                        return;
                    end;

                    if u712.UserInputType == Enum.UserInputType.MouseButton1 or u712.UserInputType == Enum.UserInputType.Touch then
                        u706 = true;
                        u704 = v;
                        u708 = u712.Position;
                        u709 = v.Position;
                        u705 = v.UIScale.Scale;
                        u712.Changed:Connect(function() -- Line: 6303
                            -- upvalues: u712 (copy), u706 (ref), u704 (ref), u705 (ref)
                            if u712.UserInputState == Enum.UserInputState.End then
                                u706 = false;
                                u704 = nil;
                                u705 = nil;
                            end;
                        end);
                    end;
                end);
                table.insert(u660, v713);
                local v715 = v.InputChanged:Connect(function(p714) -- Line: 6313
                    -- upvalues: u707 (ref)
                    if p714.UserInputType == Enum.UserInputType.MouseMovement or p714.UserInputType == Enum.UserInputType.Touch then
                        u707 = p714;
                    end;
                end);
                table.insert(u660, v715);
                local v718 = u101.InputChanged:Connect(function(p716) -- Line: 6319
                    -- upvalues: u707 (ref), u706 (ref), u708 (ref), v (copy), u709 (ref)
                    if p716 == u707 and u706 then
                        local v717 = p716.Position - u708;
                        v.Position = UDim2.new(u709.X.Scale, u709.X.Offset + v717.X, u709.Y.Scale, u709.Y.Offset + v717.Y);
                    end;
                end);
                table.insert(u660, v718);
            end;
        end;

        local v724 = u101.TouchPinch:Connect(function(p719, p720, p721, p722, p723) -- Line: 6326
            -- upvalues: u704 (ref), u705 (ref)
            if not u704 then
                return;
            end;

            u704.UIScale.Scale = u705 * p720;
        end);
        table.insert(u660, v724);
    end);
    local u725 = {};
    local u726 = nil;
    local u727 = nil;
    local u728 = nil;
    u3:GetAttributeChangedSignal("DraggingBar"):Connect(function() -- Line: 6335
        -- upvalues: u3 (copy), u725 (copy), u726 (ref), u727 (ref), u728 (ref), u101 (copy)
        local Attribute2 = u3:GetAttribute("DraggingBar");
        shared.draggingBar = Attribute2;
        local shared_barMain = shared.barMain;

        if not shared_barMain then
            return;
        end;

        if not Attribute2 then
            for _, v in pairs(u725) do
                v:Disconnect();
            end;

            table.clear(u725);

            if u726 ~= nil then
                shared_barMain.BackgroundColor3 = u726;
            end;

            if u727 ~= nil then
                shared_barMain.BackgroundTransparency = u727;
            end;

            if u728 ~= nil then
                shared_barMain.Active = u728;
            end;

            shared.barPos = shared_barMain.Position;
            local v729 = shared_barMain.Parent and shared_barMain.Parent:FindFirstChildOfClass("UIScale");

            if v729 then
                shared.barScale = v729.Scale;
            end;

            if shared.SaveBar then
                shared.SaveBar();
            end;

            return;
        end;

        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "NOTIFICATION",
            Text = "pinch to resize the bar",
            Duration = 5
        });
        u726 = shared_barMain.BackgroundColor3;
        u727 = shared_barMain.BackgroundTransparency;
        u728 = shared_barMain.Active;
        shared_barMain.Active = true;
        shared_barMain.BackgroundColor3 = Color3.fromRGB(85, 170, 255);
        shared_barMain.BackgroundTransparency = 0.6;
        local u730 = shared_barMain.Parent and shared_barMain.Parent:FindFirstChildOfClass("UIScale");
        local u731 = nil;
        local u732 = nil;
        local u733 = nil;
        local u734 = nil;
        local u735 = nil;
        local u736 = false;

        local function _(p737) -- Line: 6386
            -- upvalues: u733 (ref), shared_barMain (copy), u734 (ref)
            local v738 = p737.Position - u733;
            shared_barMain.Position = UDim2.new(u734.X.Scale, u734.X.Offset + v738.X, u734.Y.Scale, u734.Y.Offset + v738.Y);
        end;

        local function _(p739) -- Line: 6391
            -- upvalues: u732 (ref), u731 (ref), u736 (ref), u733 (ref), u734 (ref), shared_barMain (copy), u735 (ref), u730 (copy), u725 (ref)
            local v741 = p739.InputBegan:Connect(function(u740) -- Line: 6392
                -- upvalues: u732 (ref), u731 (ref), u736 (ref), u733 (ref), u734 (ref), shared_barMain (ref), u735 (ref), u730 (ref)
                if u732 then
                    return;
                end;

                if u740.UserInputType == Enum.UserInputType.MouseButton1 or u740.UserInputType == Enum.UserInputType.Touch then
                    u732 = u740;
                    u731 = true;
                    u736 = false;
                    u733 = u740.Position;
                    u734 = shared_barMain.Position;
                    u735 = u730 and u730.Scale or 1;
                    u740.Changed:Connect(function() -- Line: 6402
                        -- upvalues: u740 (copy), u731 (ref), u735 (ref), u736 (ref), u732 (ref)
                        if u740.UserInputState == Enum.UserInputState.End then
                            u731 = false;
                            u735 = nil;
                            u736 = false;

                            if u732 == u740 then
                                u732 = nil;
                            end;
                        end;
                    end);
                end;
            end);
            table.insert(u725, v741);
        end;

        local v743 = shared_barMain.InputBegan:Connect(function(u742) -- Line: 6392
            -- upvalues: u732 (ref), u731 (ref), u736 (ref), u733 (ref), u734 (ref), shared_barMain (copy), u735 (ref), u730 (copy)
            if u732 then
                return;
            end;

            if u742.UserInputType == Enum.UserInputType.MouseButton1 or u742.UserInputType == Enum.UserInputType.Touch then
                u732 = u742;
                u731 = true;
                u736 = false;
                u733 = u742.Position;
                u734 = shared_barMain.Position;
                u735 = u730 and u730.Scale or 1;
                u742.Changed:Connect(function() -- Line: 6402
                    -- upvalues: u742 (copy), u731 (ref), u735 (ref), u736 (ref), u732 (ref)
                    if u742.UserInputState == Enum.UserInputState.End then
                        u731 = false;
                        u735 = nil;
                        u736 = false;

                        if u732 == u742 then
                            u732 = nil;
                        end;
                    end;
                end);
            end;
        end);
        table.insert(u725, v743);

        for _, descendant in pairs(shared_barMain:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                local v745 = descendant.InputBegan:Connect(function(u744) -- Line: 6392
                    -- upvalues: u732 (ref), u731 (ref), u736 (ref), u733 (ref), u734 (ref), shared_barMain (copy), u735 (ref), u730 (copy)
                    if u732 then
                        return;
                    end;

                    if u744.UserInputType == Enum.UserInputType.MouseButton1 or u744.UserInputType == Enum.UserInputType.Touch then
                        u732 = u744;
                        u731 = true;
                        u736 = false;
                        u733 = u744.Position;
                        u734 = shared_barMain.Position;
                        u735 = u730 and u730.Scale or 1;
                        u744.Changed:Connect(function() -- Line: 6402
                            -- upvalues: u744 (copy), u731 (ref), u735 (ref), u736 (ref), u732 (ref)
                            if u744.UserInputState == Enum.UserInputState.End then
                                u731 = false;
                                u735 = nil;
                                u736 = false;

                                if u732 == u744 then
                                    u732 = nil;
                                end;
                            end;
                        end);
                    end;
                end);
                table.insert(u725, v745);
            end;
        end;

        local v748 = u101.InputChanged:Connect(function(p746) -- Line: 6421
            -- upvalues: u732 (ref), u731 (ref), u736 (ref), u733 (ref), shared_barMain (copy), u734 (ref)
            if p746 == u732 and (u731 and not u736) then
                local v747 = p746.Position - u733;
                shared_barMain.Position = UDim2.new(u734.X.Scale, u734.X.Offset + v747.X, u734.Y.Scale, u734.Y.Offset + v747.Y);
            end;
        end);
        table.insert(u725, v748);
        local v754 = u101.TouchPinch:Connect(function(p749, p750, p751, p752, p753) -- Line: 6427
            -- upvalues: u731 (ref), u735 (ref), u736 (ref), u732 (ref), u733 (ref), u734 (ref), shared_barMain (copy), u730 (copy)
            if not (u731 and u735) then
                return;
            end;

            if p752 == Enum.UserInputState.Begin then
                u736 = true;
            elseif p752 == Enum.UserInputState.End or p752 == Enum.UserInputState.Cancel then
                u736 = false;

                if u732 then
                    u733 = u732.Position;
                    u734 = shared_barMain.Position;
                end;
            end;

            if u730 then
                u730.Scale = u735 * p750;
            end;
        end);
        table.insert(u725, v754);
    end);
    local u755 = {};
    local u756 = nil;
    local u757 = nil;
    local u758 = nil;
    u3:GetAttributeChangedSignal("DraggingHotbar"):Connect(function() -- Line: 6447
        -- upvalues: u3 (copy), u755 (copy), u756 (ref), u757 (ref), u758 (ref), u101 (copy)
        local Attribute2 = u3:GetAttribute("DraggingHotbar");
        shared.draggingHotbar = Attribute2;
        local shared_hotbarMain = shared.hotbarMain;

        if not shared_hotbarMain then
            return;
        end;

        if not Attribute2 then
            for _, v in pairs(u755) do
                v:Disconnect();
            end;

            table.clear(u755);

            if u756 ~= nil then
                shared_hotbarMain.BackgroundColor3 = u756;
            end;

            if u757 ~= nil then
                shared_hotbarMain.BackgroundTransparency = u757;
            end;

            if u758 ~= nil then
                shared_hotbarMain.Active = u758;
            end;

            shared.hotbarPos = shared_hotbarMain.Position;
            warn("set??");
            local Hotbar = shared_hotbarMain:FindFirstChild("Hotbar");
            local v759 = Hotbar and Hotbar:FindFirstChildOfClass("UIScale");

            if v759 then
                shared.hotbarScale = v759.Scale;
            end;

            if shared.SaveHotbar then
                shared.SaveHotbar();
            end;

            return;
        end;

        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "NOTIFICATION",
            Text = "pinch to resize the hotbar",
            Duration = 5
        });
        u756 = shared_hotbarMain.BackgroundColor3;
        u757 = shared_hotbarMain.BackgroundTransparency;
        u758 = shared_hotbarMain.Active;
        shared_hotbarMain.Active = true;
        shared_hotbarMain.BackgroundColor3 = Color3.fromRGB(85, 170, 255);
        shared_hotbarMain.BackgroundTransparency = 0.6;
        local Hotbar = shared_hotbarMain:FindFirstChild("Hotbar");

        if Hotbar then
            Hotbar = Hotbar:FindFirstChildOfClass("UIScale");
        end;

        local u760 = nil;
        local u761 = nil;
        local u762 = nil;
        local u763 = nil;
        local u764 = nil;
        local u765 = false;

        local function _(p766) -- Line: 6501
            -- upvalues: u762 (ref), shared_hotbarMain (copy), u763 (ref)
            local v767 = p766.Position - u762;
            shared_hotbarMain.Position = UDim2.new(u763.X.Scale, u763.X.Offset + v767.X, u763.Y.Scale, u763.Y.Offset + v767.Y);
        end;

        local function _(p768) -- Line: 6506
            -- upvalues: u761 (ref), u760 (ref), u765 (ref), u762 (ref), u763 (ref), shared_hotbarMain (copy), u764 (ref), Hotbar (copy), u755 (ref)
            local v770 = p768.InputBegan:Connect(function(u769) -- Line: 6507
                -- upvalues: u761 (ref), u760 (ref), u765 (ref), u762 (ref), u763 (ref), shared_hotbarMain (ref), u764 (ref), Hotbar (ref)
                if u761 then
                    return;
                end;

                if u769.UserInputType == Enum.UserInputType.MouseButton1 or u769.UserInputType == Enum.UserInputType.Touch then
                    u761 = u769;
                    u760 = true;
                    u765 = false;
                    u762 = u769.Position;
                    u763 = shared_hotbarMain.Position;
                    u764 = Hotbar and Hotbar.Scale or 1;
                    u769.Changed:Connect(function() -- Line: 6517
                        -- upvalues: u769 (copy), u760 (ref), u764 (ref), u765 (ref), u761 (ref)
                        if u769.UserInputState == Enum.UserInputState.End then
                            u760 = false;
                            u764 = nil;
                            u765 = false;

                            if u761 == u769 then
                                u761 = nil;
                            end;
                        end;
                    end);
                end;
            end);
            table.insert(u755, v770);
        end;

        local v772 = shared_hotbarMain.InputBegan:Connect(function(u771) -- Line: 6507
            -- upvalues: u761 (ref), u760 (ref), u765 (ref), u762 (ref), u763 (ref), shared_hotbarMain (copy), u764 (ref), Hotbar (copy)
            if u761 then
                return;
            end;

            if u771.UserInputType == Enum.UserInputType.MouseButton1 or u771.UserInputType == Enum.UserInputType.Touch then
                u761 = u771;
                u760 = true;
                u765 = false;
                u762 = u771.Position;
                u763 = shared_hotbarMain.Position;
                u764 = Hotbar and Hotbar.Scale or 1;
                u771.Changed:Connect(function() -- Line: 6517
                    -- upvalues: u771 (copy), u760 (ref), u764 (ref), u765 (ref), u761 (ref)
                    if u771.UserInputState == Enum.UserInputState.End then
                        u760 = false;
                        u764 = nil;
                        u765 = false;

                        if u761 == u771 then
                            u761 = nil;
                        end;
                    end;
                end);
            end;
        end);
        table.insert(u755, v772);

        for _, descendant in pairs(shared_hotbarMain:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                local v774 = descendant.InputBegan:Connect(function(u773) -- Line: 6507
                    -- upvalues: u761 (ref), u760 (ref), u765 (ref), u762 (ref), u763 (ref), shared_hotbarMain (copy), u764 (ref), Hotbar (copy)
                    if u761 then
                        return;
                    end;

                    if u773.UserInputType == Enum.UserInputType.MouseButton1 or u773.UserInputType == Enum.UserInputType.Touch then
                        u761 = u773;
                        u760 = true;
                        u765 = false;
                        u762 = u773.Position;
                        u763 = shared_hotbarMain.Position;
                        u764 = Hotbar and Hotbar.Scale or 1;
                        u773.Changed:Connect(function() -- Line: 6517
                            -- upvalues: u773 (copy), u760 (ref), u764 (ref), u765 (ref), u761 (ref)
                            if u773.UserInputState == Enum.UserInputState.End then
                                u760 = false;
                                u764 = nil;
                                u765 = false;

                                if u761 == u773 then
                                    u761 = nil;
                                end;
                            end;
                        end);
                    end;
                end);
                table.insert(u755, v774);
            end;
        end;

        local v777 = u101.InputChanged:Connect(function(p775) -- Line: 6536
            -- upvalues: u761 (ref), u760 (ref), u765 (ref), u762 (ref), shared_hotbarMain (copy), u763 (ref)
            if p775 == u761 and (u760 and not u765) then
                local v776 = p775.Position - u762;
                shared_hotbarMain.Position = UDim2.new(u763.X.Scale, u763.X.Offset + v776.X, u763.Y.Scale, u763.Y.Offset + v776.Y);
            end;
        end);
        table.insert(u755, v777);
        local v783 = u101.TouchPinch:Connect(function(p778, p779, p780, p781, p782) -- Line: 6542
            -- upvalues: u760 (ref), u764 (ref), u765 (ref), u761 (ref), u762 (ref), u763 (ref), shared_hotbarMain (copy), Hotbar (copy)
            if not (u760 and u764) then
                return;
            end;

            if p781 == Enum.UserInputState.Begin then
                u765 = true;
            elseif p781 == Enum.UserInputState.End or p781 == Enum.UserInputState.Cancel then
                u765 = false;

                if u761 then
                    u762 = u761.Position;
                    u763 = shared_hotbarMain.Position;
                end;
            end;

            if Hotbar then
                Hotbar.Scale = u764 * p779;
            end;
        end);
        table.insert(u755, v783);
    end);
    JumpButton.ImageRectSize = Vector2.new(0, 0);
    JumpButton.ImageRectOffset = Vector2.new(0, 0);
    JumpButton.Image = "rbxassetid://12253837933";
    JumpButton.MouseButton1Down:Connect(function() -- Line: 6563
        -- upvalues: u659 (ref), u658 (ref), JumpButton (ref), u151 (copy), Humanoid (copy)
        if u659 or (shared.draggingBar or shared.draggingHotbar) then
            return;
        end;

        u658 = true;
        local v784 = {
            Goal = "KeyPress",
            Key = Enum.KeyCode.Space
        };
        JumpButton.Image = "rbxassetid://12253844033";
        u151(v784);
        task.spawn(function() -- Line: 6576
            -- upvalues: Humanoid (ref), u658 (ref)
            while true do
                task.wait();

                if Humanoid.JumpPower > 0 and Humanoid.FloorMaterial ~= Enum.Material.Air then
                    Humanoid:ChangeState(Enum.HumanoidStateType.Jumping);
                end;

                if not u658 then
                    return;
                end;
            end;
        end);
    end);

    local function v786() -- Line: 6585
        -- upvalues: u659 (ref), u658 (ref), JumpButton (ref), u151 (copy)
        if u659 or (shared.draggingBar or shared.draggingHotbar) then
            return;
        end;

        u658 = false;
        local v785 = {
            Goal = "KeyRelease",
            Key = Enum.KeyCode.Space
        };
        JumpButton.Image = "rbxassetid://12253837933";
        u151(v785);
    end;

    JumpButton.MouseButton1Up:Connect(v786);
    registerHoldButton(JumpButton, nil, v786, false);
    DashButton.MouseButton1Down:Connect(function() -- Line: 6601
        -- upvalues: u659 (ref), HumanoidRootPart (copy), LocalPlayer (copy), u177 (copy), Humanoid (copy), DashButton (copy), u3 (copy), u151 (copy), u600 (copy)
        if u659 then
            return;
        end;

        local CFrame2 = HumanoidRootPart.CFrame;
        local v787 = shared.ismobile and LocalPlayer:GetAttribute("S_DirectionalDash");
        local v788;

        if v787 then
            local v789;
            v789, v788 = pcall(u177);

            if v789 then
                if typeof(v788) ~= "CFrame" then
                    v788 = CFrame2;
                end;
            else
                v788 = CFrame2;
            end;
        else
            v788 = CFrame2;
        end;

        local v790 = v788 + Humanoid.MoveDirection * 15;
        local p = v790.p;
        local unit = (Vector3.new(p.X, v788.p.Y, p.Z) - v788.p).unit;
        local v791 = v788.LookVector:Dot(unit);
        local math_acos_ret = math.acos(v791);
        local math_deg_ret = math.deg(math_acos_ret);
        DashButton.Image = "rbxassetid://12253813495";
        local v792 = 0;

        if math_deg_ret > -45 and math_deg_ret < 45 then
            v792 = 0;
        elseif math_deg_ret > 135 and math_deg_ret < 215 then
            v792 = 180;
        elseif math_deg_ret >= 45 and math_deg_ret <= 135 then
            local v793 = v788 * CFrame.new(15, 0, 0);
            local v794 = v788 * CFrame.new(-15, 0, 0);
            v792 = (v790.p - v793.p).magnitude > (v790.p - v794.p).magnitude and 90 or -90;
        end;

        if v792 == 0 and u3:FindFirstChild("WallCombo") then
            u151({
                Goal = "Wall Combo"
            });

            return;
        end;

        local _ = "dash firing with angle " .. tostring(v792);
        u600(v792);
    end);
    DashButton.MouseButton1Up:Connect(function() -- Line: 6648
        -- upvalues: u659 (ref), DashButton (copy)
        if u659 then
            return;
        end;

        DashButton.Image = "rbxassetid://12252434969";
    end);

    local function v797() -- Line: 6656
        -- upvalues: u659 (ref), u3 (copy), PunchButton (copy), u151 (copy)
        if u659 or (shared.draggingBar or shared.draggingHotbar) then
            return;
        end;

        local v795 = {
            Goal = "LeftClick",
            Mobile = true,
            CrushingPull = shared.GetCrushingPullHit(u3:FindFirstChildOfClass("Tool"))
        };
        local v796 = shared.SniperShot and shared.SniperShot();
        v795.Sniper = v796;
        PunchButton.Image = "rbxassetid://12253807149";
        u151(v795);
    end;

    PunchButton.MouseButton1Down:Connect(v797);

    local function v798() -- Line: 6672
        -- upvalues: u659 (ref), PunchButton (copy), u151 (copy)
        if u659 or (shared.draggingBar or shared.draggingHotbar) then
            return;
        end;

        PunchButton.Image = "rbxassetid://12252402662";
        u151({
            Goal = "LeftClickRelease",
            Mobile = true
        });
    end;

    PunchButton.MouseButton1Up:Connect(v798);
    registerHoldButton(PunchButton, v797, v798, true);

    local function v804() -- Line: 6687
        -- upvalues: u639 (ref), u659 (ref), LocalPlayer (copy), u3 (copy), u151 (copy), BlockButton (copy), ActionCheck (copy)
        u639 = true;

        if not (u659 or (shared.draggingBar or shared.draggingHotbar)) then
            local v799 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
            local v800;

            if u3:FindFirstChild("DoingEmote") == nil or v799 == nil then
                v800 = false;
            else
                v800 = v799:FindFirstChild("FNF") ~= nil;
            end;

            if not v800 then
                local v801 = {
                    Goal = "KeyPress",
                    Key = Enum.KeyCode.F
                };

                if u3:FindFirstChild("DoingEmote") then
                    u151({
                        Goal = "CancelEmote"
                    });
                end;

                BlockButton.Image = "rbxassetid://12253793254";
                local v802 = 0;
                local v803 = false;

                while true do
                    if u639 then
                        if (ActionCheck:Check(u3) and not u3:GetAttribute("Blocking") or u3:GetAttribute("HasTrashcan")) and (tick() - v802 > 0.1 and not (v803 and (u3:FindFirstChild("NoBlock") or (u3:FindFirstChild("IntroBind") or (u3:FindFirstChild("CrabCamera") or u3:FindFirstChild("WitchCamera")))))) then
                            v802 = tick();
                            u151(v801);
                            v803 = true;
                        end;

                        task.wait();
                    end;

                    if not u639 then
                        BlockButton.Image = "rbxassetid://12252418253";

                        return;
                    end;
                end;
            end;
        end;
    end;

    BlockButton.MouseButton1Down:connect(v804);

    local function v806() -- Line: 6723
        -- upvalues: u639 (ref), u659 (ref), BlockButton (copy), u151 (copy)
        u639 = false;

        if u659 or (shared.draggingBar or shared.draggingHotbar) then
            return;
        end;

        local v805 = {
            Goal = "KeyRelease",
            Key = Enum.KeyCode.F
        };
        BlockButton.Image = "rbxassetid://12252418253";
        u151(v805);
    end;

    BlockButton.MouseButton1Up:connect(v806);
    registerHoldButton(BlockButton, v804, v806, true);
    ShiftLockButton.MouseButton1Down:connect(function() -- Line: 6739
        -- upvalues: u659 (ref), LocalPlayer (copy), ShiftLockButton (copy)
        if u659 or (shared.draggingBar or shared.draggingHotbar) then
            return;
        end;

        LocalPlayer:SetAttribute("ShiftLockOn", not LocalPlayer:GetAttribute("ShiftLockOn"));
        ShiftLockButton.Image = ShiftLockButton.Image == "rbxassetid://79664771265271" and "rbxassetid://79605996519245" or "rbxassetid://79664771265271";
    end);
    LocalPlayer:GetAttributeChangedSignal("S_ShiftLocks"):Connect(function() -- Line: 6747
        -- upvalues: ShiftLockButton (copy), LocalPlayer (copy)
        ShiftLockButton.Visible = LocalPlayer:GetAttribute("S_ShiftLocks") ~= false;
    end);
    ShiftLockButton.Visible = LocalPlayer:GetAttribute("S_ShiftLocks") ~= false;

    if LocalPlayer:GetAttribute("ShiftLockOn") then
        ShiftLockButton.Image = "rbxassetid://79605996519245";
    else
        ShiftLockButton.Image = "rbxassetid://79664771265271";
    end;

    if u653 then
        u653.Image = "rbxassetid://87790504437867";
        local u807 = false;

        local function v808() -- Line: 6762
            -- upvalues: u3 (copy), u659 (ref), u807 (ref), u151 (copy), u653 (ref)
            local Attribute2 = u3:GetAttribute("Combo");

            if u659 or (shared.draggingBar or shared.draggingHotbar) or u3:GetAttribute("Combo") and Attribute2 ~= 4 then
                return;
            end;

            if Attribute2 == 4 and workspace:GetServerTimeNow() - (u3:GetAttribute("ComboTimer") or 0) > 1 then
                return;
            end;

            u807 = true;
            u151({
                Goal = "KeyPress",
                Key = Enum.KeyCode.Space
            });
            u653.Image = "rbxassetid://91334818474792";
            u151({
                Goal = "LeftClick",
                Mobile = true,
                CrushingPull = shared.GetCrushingPullHit(u3:FindFirstChildOfClass("Tool"))
            });
        end;

        u653.MouseButton1Down:Connect(v808);

        local function v809() -- Line: 6788
            -- upvalues: u659 (ref), u807 (ref), u658 (ref), u151 (copy), u653 (ref)
            if u659 or (shared.draggingBar or shared.draggingHotbar) or not u807 then
                return;
            end;

            u807 = false;

            if not u658 then
                u151({
                    Goal = "KeyRelease",
                    Key = Enum.KeyCode.Space
                });
            end;

            u653.Image = "rbxassetid://87790504437867";
            u151({
                Goal = "LeftClickRelease",
                Mobile = true
            });
        end;

        u653.MouseButton1Up:Connect(v809);
        registerHoldButton(u653, v808, v809, true);
        LocalPlayer:GetAttributeChangedSignal("S_UppercutButton"):Connect(function() -- Line: 6810
            -- upvalues: u653 (ref), LocalPlayer (copy)
            u653.Visible = LocalPlayer:GetAttribute("S_UppercutButton") == true;
        end);
        u653.Visible = LocalPlayer:GetAttribute("S_UppercutButton") == true;
    end;

    if u654 then
        u654.Image = "rbxassetid://98502571890413";
        local u810 = false;

        local function v811() -- Line: 6820
            -- upvalues: u3 (copy), u659 (ref), u810 (ref), Humanoid (copy), u654 (ref), u151 (copy)
            local Attribute2 = u3:GetAttribute("Combo");

            if u659 or (shared.draggingBar or shared.draggingHotbar) or u3:GetAttribute("Combo") and Attribute2 ~= 4 then
                return;
            end;

            if Attribute2 == 4 and workspace:GetServerTimeNow() - (u3:GetAttribute("ComboTimer") or 0) > 1 then
                return;
            end;

            if not u810 then
                tick();

                repeat
                    task.wait();
                until not (u3:FindFirstChild("M1ing") or u3:FindFirstChild("NoJump"));
            end;

            u810 = true;

            if Humanoid.JumpPower > 0 and Humanoid.FloorMaterial ~= Enum.Material.Air then
                Humanoid:ChangeState(Enum.HumanoidStateType.Jumping);
            end;

            u654.Image = "rbxassetid://99120518167666";
            task.delay(0.22, function() -- Line: 6846
                -- upvalues: u810 (ref), u151 (ref), u3 (ref)
                u810 = false;
                u151({
                    Goal = "LeftClick",
                    Mobile = true,
                    CrushingPull = shared.GetCrushingPullHit(u3:FindFirstChildOfClass("Tool"))
                });
            end);
        end;

        u654.MouseButton1Down:Connect(v811);

        local function v812() -- Line: 6857
            -- upvalues: u659 (ref), u810 (ref), u654 (ref), u151 (copy)
            if u659 or (shared.draggingBar or shared.draggingHotbar) or not u810 then
                return;
            end;

            u810 = false;
            u654.Image = "rbxassetid://98502571890413";
            u151({
                Goal = "LeftClickRelease",
                Mobile = true
            });
        end;

        u654.MouseButton1Up:Connect(v812);
        registerHoldButton(u654, v811, v812, true);
        LocalPlayer:GetAttributeChangedSignal("S_DownslamButton"):Connect(function() -- Line: 6872
            -- upvalues: u654 (ref), LocalPlayer (copy)
            u654.Visible = LocalPlayer:GetAttribute("S_DownslamButton") == true;
        end);
        u654.Visible = LocalPlayer:GetAttribute("S_DownslamButton") == true;
    end;

    if RSpecialButton then
        local function _() -- Line: 6879
            -- upvalues: Info (copy), LocalPlayer (copy)
            local v813 = Info.Skillsets[LocalPlayer:GetAttribute("Character")];
            local v814;

            if v813 == nil then
                v814 = false;
            else
                v814 = (v813.SpecialDuring or v813.Special) ~= nil;
            end;

            return v814;
        end;

        local u815 = false;
        (function() -- Line: 6884
            -- upvalues: RSpecialButton (copy)
            RSpecialButton.Image = "rbxassetid://116423005335399";
            RSpecialButton.Icon.ImageColor3 = Color3.fromRGB(172, 172, 172);
        end)();

        local function v818() -- Line: 6890
            -- upvalues: u659 (ref), u815 (ref), Info (copy), LocalPlayer (copy), RSpecialButton (copy), u151 (copy)
            if not (u659 or (shared.draggingBar or shared.draggingHotbar) or u815) then
                local v816 = Info.Skillsets[LocalPlayer:GetAttribute("Character")];
                local v817;

                if v816 == nil then
                    v817 = false;
                else
                    v817 = (v816.SpecialDuring or v816.Special) ~= nil;
                end;

                if v817 then
                    u815 = true;
                    RSpecialButton.Image = "rbxassetid://121867833135952";
                    RSpecialButton.Icon.ImageColor3 = Color3.fromRGB(83, 83, 83);
                    u151({
                        Goal = "Special Move"
                    });
                end;
            end;
        end;

        RSpecialButton.MouseButton1Down:Connect(v818);

        local function v819() -- Line: 6903
            -- upvalues: u815 (ref), RSpecialButton (copy), u151 (copy)
            if not u815 then
                return;
            end;

            u815 = false;
            RSpecialButton.Image = "rbxassetid://116423005335399";
            RSpecialButton.Icon.ImageColor3 = Color3.fromRGB(172, 172, 172);
            u151({
                Goal = "Special Move End"
            });
        end;

        RSpecialButton.MouseButton1Up:Connect(v819);
        registerHoldButton(RSpecialButton, v818, v819, true);

        local function v822() -- Line: 6916
            -- upvalues: Info (copy), LocalPlayer (copy), RSpecialButton (copy), u3 (copy), u815 (ref), u151 (copy)
            local v820 = Info.Skillsets[LocalPlayer:GetAttribute("Character")];
            local v821;

            if v820 == nil then
                v821 = false;
            else
                v821 = (v820.SpecialDuring or v820.Special) ~= nil;
            end;

            RSpecialButton.Visible = v821 or u3:GetAttribute("DraggingButtons") == true;

            if not v821 then
                if not u815 then
                    return;
                end;

                u815 = false;
                RSpecialButton.Image = "rbxassetid://116423005335399";
                RSpecialButton.Icon.ImageColor3 = Color3.fromRGB(172, 172, 172);
                u151({
                    Goal = "Special Move End"
                });
            end;
        end;

        u3:GetAttributeChangedSignal("DraggingButtons"):Connect(v822);
        LocalPlayer:GetAttributeChangedSignal("Character"):Connect(v822);
        v822();
    end;

    if Bar then
        if shared.barScale == nil then
            Bar.UIScale.Scale = 0.6;
        else
            Bar.UIScale.Scale = shared.barScale;
        end;

        if shared.barPos == nil then
            Bar.MagicHealth.Position = UDim2.new(0.5, 0, 1, -150);
        else
            Bar.MagicHealth.Position = shared.barPos;
        end;
    end;

    function shared.SaveBar() -- Line: 6949
        -- upvalues: u151 (copy)
        local v823 = shared.barPos or UDim2.new(0.5, 0, 1, -150);
        u151({
            Goal = "Save Bar Layout",
            Position = {
                v823.X.Scale,
                v823.X.Offset,
                v823.Y.Scale,
                v823.Y.Offset
            },
            Scale = shared.barScale or 0.6
        });
    end;

    function shared.SaveHotbar() -- Line: 6958
        -- upvalues: u151 (copy)
        warn("uhm?");
        local v824 = shared.hotbarPos or UDim2.new(0, 0, 0, 0);
        u151({
            Goal = "Save Hotbar Layout",
            Position = {
                v824.X.Scale,
                v824.X.Offset,
                v824.Y.Scale,
                v824.Y.Offset
            },
            Scale = shared.hotbarScale or 1
        });
    end;

    local v825 = JumpButton;
    shared.MobileButtons = {};
    shared.MobileSave = u703;

    for _, v in pairs({
        DashButton,
        PunchButton,
        BlockButton,
        ShiftLockButton
    }) do
        v.Position = v825.Position;
        local v = v;
        local v826 = v.Size.X.Offset + 10;

        if v825 == JumpButton then
            v826 = JumpButton.Size.X.Offset;
            v.Position = UDim2.new(0.5, 0, 0.5, 0);
        end;

        v.Position = UDim2.new(0.5, 0, 0.5, v.Position.Y.Offset - v826);
        table.insert(shared.MobileButtons, { v, v.Position });
        v825 = v;
    end;

    if u653 then
        for _, child in pairs(JumpButton.Parent:GetChildren()) do
            if child.Name == "UppercutButton" and child ~= u653 then
                child:Destroy();
            end;
        end;

        u653.Parent = JumpButton.Parent;
        u653.Position = UDim2.new(0, 80, 0.38, 0);
        table.insert(shared.MobileButtons, { u653, u653.Position });
    end;

    if u654 then
        for _, child in pairs(JumpButton.Parent:GetChildren()) do
            if child.Name == "DownslamButton" and child ~= u654 then
                child:Destroy();
            end;
        end;

        u654.Parent = JumpButton.Parent;
        u654.Position = UDim2.new(0, 80, 0.38, JumpButton.Size.Y.Offset + 10);
        table.insert(shared.MobileButtons, { u654, u654.Position });
    end;

    if RSpecialButton then
        RSpecialButton.Position = UDim2.new(0.5, -JumpButton.Size.X.Offset, 0.5, -JumpButton.Size.X.Offset);
        table.insert(shared.MobileButtons, { RSpecialButton, RSpecialButton.Position });
    end;

    v656();
    task.spawn(function() -- Line: 7031
        -- upvalues: LocalPlayer (copy), DashButton (copy), PunchButton (copy), BlockButton (copy), ShiftLockButton (copy), u653 (ref), u654 (ref), RSpecialButton (copy)
        if not LocalPlayer:GetAttribute("MobileLayout") then
            local v827 = tick();

            repeat
                task.wait();
            until tick() - v827 > 6 or LocalPlayer:GetAttribute("MobileLayout");
        end;

        local Attribute2 = LocalPlayer:GetAttribute("MobileLayout");

        if Attribute2 and Attribute2 ~= "[]" then
            local v828 = game:service("HttpService"):JSONDecode(Attribute2);

            for _, v in pairs({
                DashButton,
                PunchButton,
                BlockButton,
                ShiftLockButton,
                u653,
                u654,
                RSpecialButton
            }) do
                if v and v828[v.Name] then
                    v.Position = UDim2.new(v828[v.Name][1], v828[v.Name][2], v828[v.Name][3], v828[v.Name][4]);
                    v.UIScale.Scale = v828[v.Name][5] or 1;
                end;
            end;
        end;
    end);
elseif Bar then
    Bar.MagicHealth.Visible = true;
end;

CollectionService:GetInstanceAddedSignal("Mech" .. LocalPlayer.Name):Connect(function(u829) -- Line: 7054
    -- upvalues: u468 (ref)
    u468 = u829;
    u829:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 7056
        -- upvalues: u829 (copy), u468 (ref)
        if not u829.Parent and u468 == u829 then
            u468 = nil;
        end;
    end);
end);
CollectionService:GetInstanceAddedSignal("EmoteSync"):Connect(function(p830) -- Line: 7063
    -- upvalues: LocalPlayer (copy), u3 (copy), u100 (copy)
    p830.MaxDistance = 500;
    p830.Enabled = true;
    p830.Frame.Size = UDim2.new(0, 0, 1, 0);
    local Adornee = p830.Adornee;
    local Frame = p830:FindFirstChild("Frame");

    if p830.PlayerToHideFrom == LocalPlayer then
        return game:GetService("Debris"):AddItem(p830, 0);
    end;

    local v831 = nil;

    while task.wait(0.075) and (p830 and (p830.Parent and (p830.Parent.Parent and (Adornee and (Adornee.Parent and (Adornee.Parent.Parent and Adornee.Parent.Parent.Parent)))))) do
        local PrimaryPart = u3.PrimaryPart;
        local v832;

        if PrimaryPart then
            v832 = (PrimaryPart.Position - (Adornee:IsA("Attachment") and Adornee.WorldPosition or Adornee.Position)).magnitude <= 22;
        else
            v832 = false;
        end;

        if v831 == v832 or not Frame then
            v832 = v831;
        else
            u100:Create(Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                Size = v832 and UDim2.new(1, 0, 1, 0) or UDim2.new(0, 0, 1, 0)
            }):Play();
            u100:Create(Frame.TextButton, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                TextTransparency = v832 and 0 or 1.5
            }):Play();
        end;

        v831 = v832;
    end;
end);
local u833 = false;
local u834 = false;
local Attribute2 = workspace:GetAttribute("RankedOnes");
local u835 = {};
local Attribute3 = workspace:GetAttribute("NoHoldingX");
local u836 = nil;
local u837 = tick();
local u838 = tick();
local u839 = false;
local Tagged = CollectionService:GetTagged("SingleTree");

if Attribute2 or (workspace:GetAttribute("RankedTwos") or workspace:GetAttribute("RankedThrees")) then
    CollectionService:GetInstanceAddedSignal("CharacterSelection"):Connect(function(u840) -- Line: 7115
        -- upvalues: LocalPlayer (copy)
        task.defer(function() -- Line: 7116
            -- upvalues: u840 (copy), LocalPlayer (ref)
            if not (u840 and u840.Parent) then
                return;
            end;

            local Attribute4 = u840:GetAttribute("CAN");

            if Attribute4 and not tostring(Attribute4):find(tostring(LocalPlayer.UserId), 1, true) then
                u840:Destroy();
            end;
        end);
    end);
    workspace:GetAttributeChangedSignal("CantSwitch"):Once(function() -- Line: 7127
        -- upvalues: u3 (copy), u833 (ref)
        if u3:GetAttribute("Character") ~= "Ninja" then
            return;
        end;

        u833 = true;
        task.delay(0.5, function() -- Line: 7132
            -- upvalues: u833 (ref)
            u833 = false;
        end);
    end);
    task.spawn(function() -- Line: 7137
        -- upvalues: CollectionService (copy), LocalPlayer (copy), u836 (ref)
        for _, v in pairs(CollectionService:GetTagged("CharacterSelection")) do
            task.defer(function() -- Line: 7116
                -- upvalues: v (copy), LocalPlayer (ref)
                if not (v and v.Parent) then
                    return;
                end;

                local Attribute4 = v:GetAttribute("CAN");

                if Attribute4 and not tostring(Attribute4):find(tostring(LocalPlayer.UserId), 1, true) then
                    v:Destroy();
                end;
            end);
        end;

        local v841 = tick();

        repeat
            task.wait();
        until shared.AverageFPS or tick() - v841 > 60;

        u836 = shared.AverageFPS;
    end);
end;

local u842 = false;

if u3:GetAttribute("Character") == "Ninja" then
    u833 = true;
    task.delay(0.5, function() -- Line: 7152
        -- upvalues: u833 (ref)
        u833 = false;
    end);
else
    u833 = false;
end;

local u843 = true;
local u844 = workspace.Thrown:FindFirstChild("Donation Leaderboard");

if u844 then
    u844 = u844:FindFirstChild("a") or nil;
end;

local u845 = false;
local u846 = false;
local u847 = 0;
local u848 = nil;
local u849 = nil;
local u850 = { 0, 0, 0, 0, 0, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 0, 0 };
local u851 = { 165, 165, 165, 165, 165, 255, 215, 230, 255, 255, 255, 255, 255, 255, 255, 245, 230, 215, 255, 165, 165, 165, 165, 165 };
local u852 = { 255, 255, 255, 255, 255, 255, 110, 135, 255, 255, 255, 255, 255, 255, 255, 215, 135, 110, 255, 255, 255, 255, 255, 255 };
local u853 = nil;
local u854 = nil;
local u855 = nil;
local u856 = nil;
task.delay(2, function() -- Line: 7200
    -- upvalues: u845 (ref)
    u845 = true;
end);
local u857 = nil;
local Aurora = workspace.Thrown:FindFirstChild("Aurora");

if Aurora then
    Aurora.Destroying:Once(function() -- Line: 7208
        local v858 = tick();

        while task.wait() and tick() - v858 < 2 do
            warn("DESTROYE ARUROR");
        end;
    end);
end;

if not Aurora then
    warn("[CRITICAL NO AURORA FOUND O AURAORA FOUND]");
end;

local u859 = false;
local u860 = false;
local CFrame_new_ret = CFrame.new(149.56, 440.756, 29.743);
local u861 = false;
task.delay(2, function() -- Line: 7230
    -- upvalues: u861 (ref)
    if not (workspace:GetAttribute("VIPServer") or workspace:GetAttribute("RankedOnes")) or game:GetService("RunService"):IsStudio() then
        u861 = Vector3.new(149.56, 440.756, 29.743);
    end;
end);
local u862 = tick();
local u863 = game:GetService("RunService"):IsStudio();
game:GetService("ProximityPromptService").PromptButtonHoldBegan:Connect(function() -- Line: 7241
    -- upvalues: u863 (copy), u431 (ref)
    if u863 then
        u431 = false;
    end;
end);
game:GetService("ProximityPromptService").PromptTriggered:Connect(function() -- Line: 7246
    -- upvalues: u863 (copy), u431 (ref)
    if u863 then
        u431 = false;
    end;
end);
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.RespectCanCollide = true;
local v864 = { u3 };
local u865 = 0;
local u866 = (-1 / 0);
local u867 = 0;
local u868 = 0;

for _, v in ipairs({ "Live", "Thrown" }) do
    local v869 = workspace:FindFirstChild(v);

    if v869 then
        table.insert(v864, v869);
    end;
end;

RaycastParams_new_ret.FilterDescendantsInstances = v864;
local u870;
game:GetService("RunService").Heartbeat:Connect(function(p871) -- Line: 7266
    -- upvalues: u3 (copy), Humanoid (copy), u863 (copy), u101 (copy), u431 (ref), LocalPlayer (copy), u371 (ref), u370 (ref), u131 (copy), u160 (ref), u372 (ref), u373 (ref), u861 (ref), HumanoidRootPart (copy), Head (copy), CFrame_new_ret (ref), u468 (ref), u865 (ref), Attribute (ref), u862 (ref), u866 (ref), u162 (ref), u222 (copy), u867 (ref), u846 (ref), u859 (ref), Aurora (copy), u100 (copy), CollectionService (copy), u857 (ref), u855 (ref), workspace_CurrentCamera (copy), u847 (ref), u151 (copy), u848 (ref), u849 (ref), u853 (ref), u850 (copy), u854 (ref), u851 (copy), u856 (ref), u852 (copy), u844 (ref), u843 (ref), Info (copy), u845 (ref), game_FindFirstChild (copy), u643 (ref), u644 (ref), u645 (ref), u469 (ref), Torso (copy), u833 (ref), u870 (ref), u860 (ref), u834 (ref), u646 (ref), u868 (ref), RaycastParams_new_ret (copy), u842 (ref), u102 (ref), u103 (ref), u104 (ref), Attribute2 (copy), u835 (copy), u178 (copy), u179 (ref), Attribute3 (copy), u836 (ref), u837 (ref), u180 (ref), u163 (ref), u161 (ref), u838 (ref), Tagged (copy), u839 (ref)
    if u3:FindFirstChild("zombiereviveforcefully") then
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false);
        Humanoid:ChangeState(Enum.HumanoidStateType.Running, true);
    end;

    if u3:FindFirstChild("Redeath") then
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, true);
    end;

    if u863 then
        if u101:IsKeyDown(Enum.KeyCode.E) then
            if u431 == nil and (u3:GetAttribute("Hiding") or (LocalPlayer:GetAttribute("HideReadyAt") or 0) > workspace:GetServerTimeNow()) then
                u431 = false;
            elseif u431 ~= false then
                u431 = 100;
            end;
        else
            u431 = nil;
        end;
    end;

    if u3:GetAttribute("Character") == "Zombie" and u371 == nil then
        u371 = realzombie;

        if typeof(u370) == "Instance" and u370.IsPlaying then
            u370:Stop();
            u370 = u131(131585091153240);
            u371();

            if u160 and typeof(u370) == "Instance" then
                u370:Play();
            end;
        else
            u370 = u131(131585091153240);
        end;
    elseif u371 ~= nil and (u3:GetAttribute("Character") and u3:GetAttribute("Character") ~= "Zombie") then
        local v872 = u370;
        local v873 = u131(7815618175);

        if typeof(v873) == "Instance" then
            u371 = nil;
            u372 = 131585091153240;
            u373 = false;
            u370 = v873;

            if typeof(v872) == "Instance" and v872 ~= v873 then
                v872:Stop();
            end;

            if u160 then
                u370:Play();
            end;
        end;
    end;

    if u861 then
        if (HumanoidRootPart.Position - u861).magnitude >= 30000 and not u3:FindFirstChild("MovingExclusion") then
            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(2000000000, 2000000000, 2000000000);
            BodyVelocity.Velocity = Vector3.new(0.1, 0.1, 0.1);
            BodyVelocity.Parent = Head;
            game:GetService("Debris"):AddItem(BodyVelocity, 0.25);
            HumanoidRootPart.Velocity = Vector3.new(0, 0, 0);
            HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
            local v874 = CFrame_new_ret;
            u3:PivotTo((CFrame.lookAlong(v874.Position, v874.LookVector * Vector3.new(1, 0, 1))));
        elseif HumanoidRootPart.Position.Y >= 433 and HumanoidRootPart.Position.Y <= 450 then
            CFrame_new_ret = HumanoidRootPart.CFrame;
        end;
    end;

    if HumanoidRootPart.RotVelocity.magnitude > 1000 then
        HumanoidRootPart.RotVelocity = Vector3.new(0, 0, 0);
    end;

    local v875 = u3:GetAttribute("InMech") and u3:FindFirstChild("Mech") and not u3:FindFirstChild("Mech"):GetAttribute("finisheditself");

    if not u468 and v875 then
        u468 = u3:FindFirstChild("Mech");
    end;

    if (LocalPlayer:GetAttribute("Character") == "Monster" or u3:FindFirstChild("CharExclusion")) and (LocalPlayer:GetAttribute("Unreliable") and (Humanoid:GetState() == Enum.HumanoidStateType.Freefall or LocalPlayer:GetAttribute("ForcedReliable"))) then
        local Pivot = u3:GetPivot();

        if u3:GetAttribute("rootcframesend") then
            Pivot = HumanoidRootPart.CFrame;
        end;

        u865 = u865 + p871;

        if u865 >= 0.016666666666666666 then
            u865 = math.min(u865 - 0.016666666666666666, 0.016666666666666666);
            game.ReplicatedStorage.UnreliableRemoteEvent:FireServer(Pivot);
        end;
    end;

    if Attribute then
        local Freeze = u3:FindFirstChild("Freeze");

        if Freeze then
            Freeze = Freeze:GetAttribute("CustomMoveStun");
        end;

        if Freeze or tick() - u862 <= 2 then
            u862 = tick();

            if Freeze then
                u866 = u862;
            end;

            shared._cmSeq = (shared._cmSeq or 0) + 1;
            local HumanoidRootPart2 = u3:FindFirstChild("HumanoidRootPart");
            local v876 = u3:FindFirstChildOfClass("Humanoid");
            local v877 = HumanoidRootPart2 and HumanoidRootPart2.AssemblyLinearVelocity.Y or 0;

            if v876 then
                v876 = v876.FloorMaterial == Enum.Material.Air;
            end;

            local Pivot = u3:GetPivot();
            local v878 = {
                cframe = Pivot,
                falling = v876 == true,
                velY = v877,
                running = u160 == true,
                holdingSpace = u162 == true and true or u101:IsKeyDown(Enum.KeyCode.Space),
                seq = shared._cmSeq,
                clientT = workspace:GetServerTimeNow()
            };
            u222(LocalPlayer, Pivot, v878);
            u867 = u867 + p871;

            if u862 - u866 <= 2 and u867 >= 0.016666666666666666 then
                u867 = math.min(u867 - 0.016666666666666666, 0.016666666666666666);
                game.ReplicatedStorage.UnreliableRemoteEvent:FireServer(v878, "CustomMoveStun");
            end;
        end;
    end;

    if not (not u846 and game.Lighting.ClockTime == 12.302 or (LocalPlayer:GetAttribute("S_DayNight") or (LocalPlayer:GetAttribute("S_DayNight") or not u859))) then
        u859 = false;
        u846 = false;

        if Aurora then
            for _, descendant in pairs(Aurora:GetDescendants()) do
                if descendant:IsA("Beam") then
                    u100:Create(descendant, TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        Brightness = 0
                    }):Play();
                    descendant.Enabled = false;
                end;
            end;
        end;

        for _, v in pairs(CollectionService:GetTagged("daynightcloudgone")) do
            v:Destroy();
        end;

        u857 = nil;
        u855 = false;

        if shared.originallighting then
            shared.originallighting();
        end;
    end;

    if LocalPlayer:GetAttribute("S_DayNight") and (workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable and not workspace:GetAttribute("FixedLighting")) then
        u859 = true;
        u846 = true;

        if tick() - u847 > 0.05 then
            u847 = tick();
            game.Lighting.ClockTime = workspace.Terrain.Time.Value;
            local ClockTime = game.Lighting.ClockTime;
            local v879;

            if ClockTime >= 18 and ClockTime <= 24 then
                v879 = true;
            elseif ClockTime >= 0 then
                v879 = ClockTime <= 5.65;
            else
                v879 = false;
            end;

            u855 = v879;

            if u857 ~= u855 then
                u857 = u855;

                if u855 then
                    local v880 = Random.new(workspace.Terrain.Time:GetAttribute("Cycle")):NextInteger(1, 10);
                    local Folder = Instance.new("Folder");
                    Folder.Name = "Gone";
                    Folder:SetAttribute("Slow", true);
                    Folder:AddTag("daynightcloudgone");
                    Folder.Parent = workspace.Terrain.Clouds;

                    if v880 == 1 then
                        u151({
                            Goal = "Gaze"
                        });
                        u100:Create(game.Lighting.Atmosphere, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            Density = 0.213
                        }):Play();
                        local Aurora2 = workspace.Thrown:FindFirstChild("Aurora");

                        if Aurora2 then
                            for _, descendant in pairs(Aurora2:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Brightness = 0;
                                    descendant.Enabled = true;
                                    u100:Create(descendant, TweenInfo.new(Random.new():NextNumber(7, 14) * 2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                        Brightness = descendant:GetAttribute("Original")
                                    }):Play();
                                end;
                            end;
                        end;
                    end;
                else
                    for _, v in pairs(CollectionService:GetTagged("daynightcloudgone")) do
                        v:Destroy();
                    end;

                    if workspace.Thrown:FindFirstChild("Aurora") and Aurora:FindFirstChildWhichIsA("Beam", true).Brightness ~= 0 then
                        u100:Create(game.Lighting.Atmosphere, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            Density = 0.27
                        }):Play();

                        for _, descendant in pairs(Aurora:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                u100:Create(descendant, TweenInfo.new(Random.new():NextNumber(7, 14) * 1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                    Brightness = 0
                                }):Play();
                            end;
                        end;

                        task.delay(21, function() -- Line: 7513
                            -- upvalues: u855 (ref), Aurora (ref)
                            if u855 then
                                return;
                            end;

                            for _, descendant in pairs(Aurora:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    descendant.Enabled = false;
                                    descendant.Brightness = 0;
                                end;
                            end;
                        end);
                    end;
                end;
            end;

            game.Lighting.Brightness = math.cos(ClockTime * 0.2617993877991494 + 3.141592653589793) * 0.1 + 2;
            u848 = math.cos(ClockTime * 0.2617993877991494 + 3.141592653589793) * 20 + 100;
            game.Lighting.OutdoorAmbient = Color3.fromRGB(u848, u848, u848);
            game.Lighting.ShadowSoftness = math.cos(ClockTime * 0.5235987755982988) * 0.2 + 0.8;
            local math_ceil_ret = math.ceil(ClockTime);
            u849 = math.clamp(math_ceil_ret, 1, 24);
            u853 = (u850[u849 % 24 + 1] - u850[u849]) * (ClockTime - u849 + 1) + u850[u849];
            u854 = (u851[u849 % 24 + 1] - u851[u849]) * (ClockTime - u849 + 1) + u851[u849];
            u856 = (u852[u849 % 24 + 1] - u852[u849]) * (ClockTime - u849 + 1) + u852[u849];
            game.Lighting.ColorShift_Top = Color3.fromRGB(u853, u854, u856);
        end;
    end;

    local v881 = tick();

    if u844 then
        if (HumanoidRootPart.Position - u844.Position).magnitude > 15 then
            u844.CanQuery = false;
        else
            u844.CanQuery = true;
        end;

        if u843 then
            u843 = false;

            for _, child in pairs(u844.SurfaceGui.Holder.Frame:GetChildren()) do
                if child:IsA("TextButton") then
                    child.MouseButton1Click:Connect(function() -- Line: 7555
                        -- upvalues: child (copy), LocalPlayer (ref), Info (ref)
                        local Text = child.Text;
                        game:GetService("MarketplaceService"):PromptProductPurchase(LocalPlayer, Info.DonationProducts[string.sub(Text, 5, #Text)]);
                    end);
                end;
            end;
        end;
    end;

    if HumanoidRootPart.Position.Y < -502 and (u845 and (Humanoid.Health > 0 and not (game_FindFirstChild(u3, "RootAnchor") or game_FindFirstChild(u3, "BeingGrabbed")))) then
        Humanoid.Health = 0;
    end;

    if game_FindFirstChild(u3, "CrabCamera") or game_FindFirstChild(u3, "WitchCamera") then
        if Humanoid:GetState() == Enum.HumanoidStateType.FallingDown then
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);

            if math.random(1, 2) == 1 then
                Humanoid:ChangeState(Enum.HumanoidStateType.Running);
            else
                Humanoid:ChangeState(Enum.HumanoidStateType.Landed);
            end;
        end;
    else
        if Humanoid:GetState() == Enum.HumanoidStateType.FallingDown and not game_FindFirstChild(u3, "Ragdoll") then
            Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp);
        end;

        if Humanoid:GetState() ~= Enum.HumanoidStateType.FallingDown and game_FindFirstChild(u3, "Ragdoll") then
            Humanoid:ChangeState(Enum.HumanoidStateType.FallingDown);
        end;
    end;

    local NewMethod = u3:FindFirstChild("NewMethod");
    local v882;

    if NewMethod then
        v882 = NewMethod.Value;
    else
        v882 = nil;
    end;

    if v882 then
        workspace.CurrentCamera.CameraSubject = v882.Humanoid;
    end;

    local v883 = u644 + -1.25 + (LocalPlayer:GetAttribute("S_CameraHeight") or 0);
    local Vector3_new_ret = Vector3.new(u643 + 0, v883, u645 + 0);
    local cameraoffsetadjustment = u3:FindFirstChild("cameraoffsetadjustment");

    if cameraoffsetadjustment then
        Vector3_new_ret = Vector3_new_ret + cameraoffsetadjustment.Value;
    end;

    local CrabCamera = u3:FindFirstChild("CrabCamera");

    if u469 and (u469.Value and u469.Value.Parent) then
        Vector3_new_ret = Vector3_new_ret + HumanoidRootPart.CFrame:toObjectSpace(u469.Value.RootPart.Root.UpperMouth["Bone.002"]["Bone.003"].WorldCFrame).Position;
    elseif CrabCamera and (CrabCamera.Value and CrabCamera.Value.Parent) then
        Vector3_new_ret = Vector3_new_ret + HumanoidRootPart.CFrame:toObjectSpace(CrabCamera.Value.RootPart.Body.WorldCFrame).Position;
    elseif u468 and u468:GetAttribute("Ready") then
        Vector3_new_ret = Vector3_new_ret + HumanoidRootPart.CFrame:toObjectSpace(u468.RootPart.MasterBone.Root.UpperTorso.WorldCFrame).Position;
    elseif Head and (Head.Parent and (Torso and (Torso.Parent and not u3:GetAttribute("BreakJointed")))) then
        if u833 or u3:GetAttribute("NoHeadFollow") then
            Vector3_new_ret = Vector3_new_ret + Vector3.new(0, 1.25, 0);
        elseif v882 then
            Vector3_new_ret = Vector3_new_ret + v882.HumanoidRootPart.CFrame:toObjectSpace(v882.Head.CFrame).p;
        else
            local p = HumanoidRootPart.CFrame:toObjectSpace(Head.CFrame).p;

            if u3:GetAttribute("NoHeadFollowY") then
                p = Vector3.new(p.X, 1.5, p.Z);
            end;

            Vector3_new_ret = Vector3_new_ret + p;
        end;
    end;

    if u469 and not u469.Parent then
        u469 = nil;
    end;

    if not (u3:GetAttribute("NoHeadLerp") or LocalPlayer:GetAttribute("NoShiftlock")) then
        local Attribute4 = u3:GetAttribute("ClonedChar");
        local v884 = Humanoid;
        local v885;

        if v882 then
            v885 = v882.PrimaryPart;
        else
            v885 = HumanoidRootPart;
        end;

        local NewCam = u3:FindFirstChild("NewCam");

        if NewCam then
            local Value = NewCam.Value;

            if typeof(Value) == "Instance" and (Value:IsA("Model") and Value.Parent) then
                v884 = Value:FindFirstChildOfClass("Humanoid");
            else
                v884 = nil;
            end;

            if v884 then
                v885 = Value:FindFirstChild("HumanoidRootPart") or (Value:FindFirstChild("UpperTorso") or Value:FindFirstChild("Torso"));
                u870 = v884;
                local v886 = Value:FindFirstChild("Torso") or (Value:FindFirstChild("UpperTorso") or (v884 or v885));

                if v886 and (workspace.CurrentCamera.CameraSubject ~= v886 and not (u3:FindFirstChild("SkippedEmote") or u860)) then
                    u860 = true;
                    workspace.CurrentCamera.CameraSubject = v886;
                end;
            else
                NewCam:Destroy();
                Attribute4 = nil;
            end;
        elseif not (v882 or (workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable or (Humanoid.Health <= 0 or LocalPlayer:GetAttribute("dontset")))) then
            workspace.CurrentCamera.CameraSubject = Humanoid;
        end;

        local Attribute5 = LocalPlayer:GetAttribute("S_CameraTracking");
        local v887 = typeof(Attribute5) ~= "number" and 0.11 or Attribute5;
        local math_clamp_ret = math.clamp(v887, 0, 1);
        local Magnitude = (Vector3_new_ret - (v882 and v882.Humanoid or Humanoid).CameraOffset).Magnitude;

        if Magnitude > 8 then
            u834 = true;
        elseif Magnitude < 0.5 then
            u834 = false;
        end;

        if u834 then
            math_clamp_ret = math.max(math_clamp_ret, 0.11);
        end;

        local v888 = 1 - (1 - math_clamp_ret) ^ (p871 * 60);
        local v889;

        if v882 then
            v889 = v882.Humanoid.CameraOffset:lerp(Vector3_new_ret, v888);
        else
            v889 = Humanoid.CameraOffset:lerp(Vector3_new_ret, v888);
        end;

        if u646 then
            u868 = os.clock();
        end;

        if v885 == HumanoidRootPart and os.clock() - u868 < 0.6 then
            local v890 = workspace:Raycast(HumanoidRootPart.CFrame * Vector3.new(0, 1.5, 0), Vector3.new(0, -18, 0), RaycastParams_new_ret);

            if v890 then
                local Y = (HumanoidRootPart.CFrame * (Vector3.new(0, 1.5, 0) + v889)).Y;
                local v891 = v890.Position.Y + 1;

                if Y < v891 then
                    v889 = v889 + HumanoidRootPart.CFrame:VectorToObjectSpace((Vector3.new(0, v891 - Y, 0)));
                end;
            end;
        end;

        local magnitude = (v885.Position - (v885.Position + v889)).magnitude;
        local v892 = v885.CFrame * CFrame.new(Vector3.new(0, 1.5, 0) + v889);

        if not (Attribute4 or (v882 or v889 == v889 and (magnitude <= 1000 and (v892.Position - v885.Position).magnitude <= 1000))) then
            v889 = Vector3.new();
        end;

        if v882 then
            v882.Humanoid.CameraOffset = v889;
        else
            Humanoid.CameraOffset = v889;
        end;

        if v884.Health == 0 and not (u3:FindFirstChild("0HpCamBp") or (Attribute4 or u842)) then
            u842 = true;
            local u893 = nil;
            u893 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 7731
                -- upvalues: workspace_CurrentCamera (ref), u3 (ref), u893 (ref), u842 (ref), u870 (ref)
                if workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable or (u3:GetAttribute("LetGoOfCamera") or u3:FindFirstChild("SkippedEmote")) then
                    return;
                end;

                if u3:FindFirstChild("zombiebypass") then
                    u893:Disconnect();
                    u842 = false;

                    return;
                end;

                local v894 = workspace_CurrentCamera;
                v894.CFrame = v894.CFrame + u870.CameraOffset;
            end);
        end;
    end;

    if (u102 or u103) and (Humanoid.FloorMaterial == Enum.Material.Air and not (u104 or (u3:GetAttribute("Balloon") or Humanoid.SeatPart))) then
        local v895 = u3:FindFirstChild("DoingEmote") and 0.25 or 0.94;
        local v896 = HumanoidRootPart;
        v896.Velocity = v896.Velocity * Vector3.new(v895, 1, v895);
    end;

    if Attribute2 and (workspace:GetAttribute("GlobalStun") and not (workspace:GetAttribute("GameStarted") or Humanoid.SeatPart)) then
        for _, child in ipairs(u3:GetChildren()) do
            if child:IsA("BasePart") then
                local v897 = child;

                for _, child2 in ipairs(child:GetChildren()) do
                    if child2:IsA("BodyMover") and not (child2:IsA("BodyGyro") or child2:IsA("BodyAngularVelocity")) or (child2:IsA("LinearVelocity") or (child2:IsA("VectorForce") or child2:IsA("AlignPosition"))) then
                        local v898 = child2.ClassName .. ":" .. child2.Name .. "@" .. v897.Name;

                        if not u835[v898] then
                            u835[v898] = true;
                            warn("[RankedDrift] removed", v898, LocalPlayer:GetAttribute("Character"));
                        end;

                        child2:Destroy();
                    end;
                end;
            end;
        end;

        local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity;

        if AssemblyLinearVelocity.X ~= 0 or AssemblyLinearVelocity.Z ~= 0 then
            HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, AssemblyLinearVelocity.Y, 0);
        end;
    end;

    if (not (u178 or u179) or Attribute3) and ((Attribute2 and (u836 and u836 > 30) or Attribute3) and (v881 - u837 > 1 and (workspace.DistributedGameTime > 120 and not workspace.Thrown:FindFirstChild("DebrisggbbTf")))) then
        u151({
            Goal = "FloorMaterial"
        });
    end;

    u837 = v881;

    if u180 then
        local v899 = Humanoid.MoveDirection:Dot(workspace.CurrentCamera.CFrame.LookVector);
        local v900 = u178 and 0 or Humanoid.MoveDirection:Dot(workspace.CurrentCamera.CFrame.RightVector);

        if Humanoid.MoveDirection == Vector3.new() or (math.abs(v900) >= 0.85 or v899 < -0.1) then
            if u160 or u161 then
                u160 = false;
                u163();
            end;
        elseif not u160 then
            u160 = true;
            u163();
        end;

        if Humanoid:GetState() == Enum.HumanoidStateType.Climbing then
            u160 = false;
        end;

        if u160 and not u370.IsPlaying then
            if u371 then
                u371();
            end;

            u370:Play();
        end;
    end;

    if (u103 or u102) and not (u3:FindFirstChild("DoingEmote") or u103 and u103:GetAttribute("Endlag")) or (u104 or Attribute2) then
        u839 = false;
    else
        local Y = HumanoidRootPart.Position.Y;
        local v901;

        if Y > 456.085 then
            v901 = Y < 490.147;
        else
            v901 = false;
        end;

        if v881 - u838 > 2 then
            u838 = v881;
            local v902 = false;

            for _, v in pairs(Tagged) do
                if v:IsDescendantOf(workspace) then
                    local Attribute4 = v:GetAttribute("TreeLow");

                    if Attribute4 then
                        if Attribute4 < Y and Y < v:GetAttribute("TreeHigh") then
                            v902 = (((v:GetAttribute("TreeCenter") or v.Position) - HumanoidRootPart.Position) * Vector3.new(1, 0, 1)).Magnitude < v:GetAttribute("TreeReach");
                        else
                            v902 = false;
                        end;
                    elseif v901 then
                        v902 = (v.Position - HumanoidRootPart.Position).magnitude < 20;
                    else
                        v902 = v901;
                    end;

                    if v902 then
                        break;
                    end;
                end;
            end;

            if not v902 then
                u839 = false;

                return;
            end;

            if not u839 then
                u839 = true;

                return;
            end;

            u151({
                Goal = "Tree Sava"
            });
            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
            BodyVelocity.Velocity = HumanoidRootPart.CFrame.lookVector * -40;
            BodyVelocity.Parent = HumanoidRootPart;
            game:service("Debris"):AddItem(BodyVelocity, 0.15);
            u839 = false;
        end;
    end;
end);
local u903 = workspace:FindFirstChild("Total Kills Leaderboard") or workspace.Map:FindFirstChild("Total Kills Leaderboard");

local function u911() -- Line: 7869
    -- upvalues: u903 (copy), LocalPlayer (copy), u574 (copy)
    if not u903 then
        return;
    end;

    local Attribute4 = LocalPlayer:GetAttribute("Kills");
    local v904 = {};
    local v905 = 0;

    for i, v in pairs(u903:GetAttributes()) do
        if string.sub(i, 2, #i) == "Minimumkills" then
            table.insert(v904, { i, v });
        end;
    end;

    table.sort(v904, function(p906, p907) -- Line: 7885
        return p906[2] < p907[2];
    end);

    for _, v in pairs(v904) do
        if Attribute4 < v[2] then
            v905 = v[1];
            local _ = v[2];
            break;
        end;
    end;

    local v908 = u903:GetAttribute(v905) or 0;
    local v909 = tonumber(v908) + 1 - (LocalPlayer:GetAttribute("Kills") or 0);

    if v909 <= 0 then
        u903:FindFirstChild("Goal", true).Text = "";

        return;
    end;

    local v910 = u574(v909);
    u903:FindFirstChild("Goal", true).Text = string.format("<font color=\"rgb(197, 255, 143)\">%s</font> MORE KILLS FOR %s", v910, v905 ~= "cMinimumkills" and "RANK PROMOTION" or "A TITLE");
end;

if u903 then
    u903:GetAttributeChangedSignal("Update"):Connect(u911);
end;

LocalPlayer:GetAttributeChangedSignal("Kills"):Connect(u911);
LocalPlayer:GetAttributeChangedSignal("CountdownRanked"):Connect(function() -- Line: 7915
    -- upvalues: LocalPlayer (copy), u100 (copy)
    local v912 = game.ReplicatedStorage.Countdown:Clone();
    v912.Parent = LocalPlayer.PlayerGui;
    shared.sfx({
        SoundId = "rbxassetid://13356393533",
        Name = "Countdown",
        Volume = 2,
        Parent = workspace
    }):Play();

    for i = 1, 4 do
        local v913 = v912[i == 4 and "Go" or (4 - i or "Go")];
        local Size = v913.Size;
        v913.Size = UDim2.new(0, 0, 0, 0);

        if i < 4 then
            v913.Rotation = math.random(-55, 55);
        end;

        v913.Visible = true;
        v913.ZIndex = v913.ZIndex + 1;
        u100:Create(v913, TweenInfo.new(0.3, i < 4 and Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Rotation = 0,
            Size = Size
        }):Play();
        local v914;

        if i == 4 then
            v914 = v913:Clone();
            v914.Size = UDim2.new(0, 0, 0, 0);
            v914.Visible = true;
            v914.ZIndex = v914.ZIndex - 1;
            v914.Rotation = 0;
            v914.ImageLabel.ImageTransparency = 0.5;
            v914.Parent = v913.Parent;
            u100:Create(v914, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = Size
            }):Play();
            u100:Create(v914.ImageLabel, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageTransparency = 0.9,
                Size = UDim2.new(2, 0, 2, 0)
            }):Play();
        else
            v914 = nil;
        end;

        wait(i == 4 and 0.625 or 1);
        local v915;

        if i == 4 then
            v915 = i;

            for _, v in pairs({ v913, v914 }) do
                u100:Create(v, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Size = UDim2.new(0, 0, 0, 0)
                }):Play();
                task.delay(0.15, function() -- Line: 7982
                    -- upvalues: v (copy)
                    v:Destroy();
                end);
            end;
        else
            v913:Destroy();
            v915 = i;
        end;
    end;
end);
pcall(function() -- Line: 7992
    -- upvalues: u911 (copy)
    if shared.lastxd then
        shared.lastxd();
        shared.lastxd = nil;
    end;

    u911();
end);

if (LocalPlayer:GetAttribute("DiedTime") or 0) >= 1 then
    local u916 = game.ReplicatedStorage.Resources.Vig:Clone();
    u916.Parent = LocalPlayer.PlayerGui.ShiftLock;
    workspace:GetAttributeChangedSignal("FoundWinner"):Connect(function() -- Line: 8002
        -- upvalues: u100 (copy), u916 (copy)
        u100:Create(u916, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 1
        }):Play();
    end);
end;

task.delay(0.1, function() -- Line: 8009
    -- upvalues: LocalPlayer (copy), u151 (copy)
    if LocalPlayer:GetAttribute("Teammate") then
        local v917 = nil;

        while task.wait(0.25) do
            local v918 = (LocalPlayer:GetAttribute("DiedTime") or 0) >= 2 and LocalPlayer.PlayerGui:FindFirstChild("Hotbar");

            if v918 then
                v918.Enabled = false;
            end;

            local CFrame2 = workspace.CurrentCamera.CFrame;

            if CFrame2 == v917 then
                CFrame2 = v917;
            else
                u151({
                    Goal = "Camera CFrame",
                    CFrame = CFrame2
                });
            end;

            v917 = CFrame2;
        end;
    end;
end);
task.spawn(function() -- Line: 8032
    -- upvalues: u3 (copy), Humanoid (copy), HumanoidRootPart (copy), u131 (copy), u151 (copy)
    require(game.ReplicatedStorage.Resources:WaitForChild("CharacterIdle")).watch(u3, Humanoid, HumanoidRootPart, u131, u151);
end);
local v919 = u3:FindFirstChild("IntroBind") or u3:WaitForChild("IntroBind", 2);

if not v919 then
    return;
end;

task.delay(0, function() -- Line: 8044
    -- upvalues: u1 (copy)
    if not workspace:GetAttribute("zzz") then
        workspace:SetAttribute("zzz", true);
        print("CLIENT LOADED", tick() - u1);
    end;
end);

if v919 then
    local v920 = tick();
    local v921 = v919:GetAttribute("CustomSpawnIdle") == true;
    local v922 = 0;

    repeat
        if Humanoid.WalkSpeed > 0 and (Humanoid.MoveDirection ~= Vector3.new() and tick() - v922 > 0.25) then
            v922 = tick();
            u151({
                Goal = "Disable Intro"
            });
        end;

        task.wait();
    until not (v919.Parent and (v921 or tick() - v920 <= 2.5));

    if tostring(u3) == "YungCrepetics" then
        return;
    end;

    local ExperienceNotificationService = game:GetService("ExperienceNotificationService");

    if (function() -- Line: 8069, Name: canPromptOptIn
        -- upvalues: ExperienceNotificationService (copy)
        local success, result = pcall(function() -- Line: 8070
            -- upvalues: ExperienceNotificationService (ref)
            return ExperienceNotificationService:CanPromptOptInAsync();
        end);

        return success and result;
    end)() then
        local _, _ = pcall(function() -- Line: 8078
            -- upvalues: ExperienceNotificationService (copy)
            ExperienceNotificationService:PromptOptIn();
        end);
    end;
end;

local FakeHead = u3.FakeHead;
FakeHead:GetPropertyChangedSignal("Transparency"):Connect(function() -- Line: 8085
    -- upvalues: FakeHead (copy)
    if FakeHead.Transparency ~= 1 then
        FakeHead.Transparency = 1;
    end;
end);