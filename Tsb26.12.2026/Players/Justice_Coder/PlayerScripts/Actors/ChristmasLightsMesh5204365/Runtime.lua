-- LocalScript: Runtime
-- Path: Players/Justice_Coder/PlayerScripts/Actors/ChristmasLightsMesh5204365/Runtime

-- Decompiled with Potassium's decompiler.

if not script.Parent:IsA("Actor") then
    return;
end;

local Event = script.Parent.Event;
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local v1 = { game:GetService("ReplicatedStorage"), Players.LocalPlayer:WaitForChild("PlayerScripts") };
local v2 = nil;

for _, v in pairs(v1) do
    local SmartBone = v:FindFirstChild("SmartBone", true);

    if SmartBone and SmartBone:IsA("ModuleScript") then
        v2 = SmartBone;
        break;
    end;
end;

if not v2 then
    warn("SmartBone was not found!");

    return;
end;

local Dependencies = v2:WaitForChild("Dependencies");
local Config = require(Dependencies:WaitForChild("Config"));
local u3 = require(v2);
local CameraUtil = require(Dependencies:WaitForChild("CameraUtil"));
local Debug = Config.Debug;
local os_clock = os.clock;
local u4 = os_clock();
local u5 = 60;
local u6 = {};

local function roundNumber(p7) -- Line: 55
    return math.floor(p7 * 1000 + 0.5) / 1000;
end;

local function smoothDelta() -- Line: 59
    -- upvalues: os_clock (copy), u6 (copy), u5 (ref), u4 (copy)
    local v8 = os_clock();

    for i = #u6, 1, -1 do
        local v9;

        if u6[i] >= v8 - 1 then
            v9 = u6[i] or nil;
        else
            v9 = nil;
        end;

        u6[i + 1] = v9;
        local _ = i;
    end;

    u6[1] = v8;
    local v10 = os_clock() - u4 >= 1 and #u6 or #u6 / (os_clock() - u4);
    u5 = math.floor(v10);

    return math.floor((u5 * (1 / u5) ^ 2 + 0.001) * 1000 + 0.5) / 1000;
end;

local function Initialize(p11: userdata, p12: table) -- Line: 72
    -- upvalues: u3 (copy), RunService (copy), smoothDelta (copy), CameraUtil (copy), Debug (copy)
    local u13 = u3.new(p11, p12);
    local u14 = 0;
    u13.SimulationConnection = RunService.Heartbeat:ConnectParallel(function(p15: number) -- Line: 77
        -- upvalues: smoothDelta (ref), u14 (ref), u13 (copy), CameraUtil (ref), Debug (ref)
        local v16 = smoothDelta();
        u14 = u14 + v16;
        local Magnitude = (workspace.CurrentCamera.CFrame.Position - u13.RootPart.Position).Magnitude;
        local ActivationDistance = u13.Settings.ActivationDistance;
        local v17 = math.clamp(Magnitude - u13.Settings.ThrottleDistance, 0, ActivationDistance) / ActivationDistance;
        local v18 = (1 - math.clamp(v17, 0, 1)) * u13.Settings.UpdateRate;
        local math_clamp_ret = math.clamp(v18, 1, u13.Settings.UpdateRate);
        local math_floor_ret = math.floor(math_clamp_ret);

        if u14 >= 1 / math_floor_ret then
            if Magnitude < ActivationDistance and CameraUtil.WithinViewport(u13.RootPart) then
                local v19 = u14;
                u14 = 0;
                debug.profilebegin("SoftBone");

                if u13.InRange == false then
                    u13.InRange = true;
                end;

                u13:UpdateBones(v19, math_floor_ret);
                debug.profileend();
                task.synchronize();
                debug.profilebegin("SoftBoneTransform");

                for _, v in u13.ParticleTrees do
                    u13:TransformBones(v, v19);

                    if Debug then
                        u13:DEBUG(v, v19);
                    end;
                end;

                debug.profileend();
                task.desynchronize();

                return;
            end;

            if u13.InRange == true then
                u13.InRange = false;

                for _, v in u13.ParticleTrees do
                    u13:ResetParticles(v);
                end;

                task.synchronize();

                for _, v in u13.ParticleTrees do
                    u13:ResetTransforms(v, v16);
                end;

                task.desynchronize();
            end;
        end;
    end);

    return u13;
end;

function Event.OnInvoke(p20: userdata, p21: table) -- Line: 147
    -- upvalues: u3 (copy), RunService (copy), smoothDelta (copy), CameraUtil (copy), Debug (copy)
    local u22 = u3.new(p20, p21);
    local u23 = 0;
    u22.SimulationConnection = RunService.Heartbeat:ConnectParallel(function(p24: number) -- Line: 77
        -- upvalues: smoothDelta (ref), u23 (ref), u22 (copy), CameraUtil (ref), Debug (ref)
        local v25 = smoothDelta();
        u23 = u23 + v25;
        local Magnitude = (workspace.CurrentCamera.CFrame.Position - u22.RootPart.Position).Magnitude;
        local ActivationDistance = u22.Settings.ActivationDistance;
        local v26 = math.clamp(Magnitude - u22.Settings.ThrottleDistance, 0, ActivationDistance) / ActivationDistance;
        local v27 = (1 - math.clamp(v26, 0, 1)) * u22.Settings.UpdateRate;
        local math_clamp_ret = math.clamp(v27, 1, u22.Settings.UpdateRate);
        local math_floor_ret = math.floor(math_clamp_ret);

        if u23 >= 1 / math_floor_ret then
            if Magnitude < ActivationDistance and CameraUtil.WithinViewport(u22.RootPart) then
                local v28 = u23;
                u23 = 0;
                debug.profilebegin("SoftBone");

                if u22.InRange == false then
                    u22.InRange = true;
                end;

                u22:UpdateBones(v28, math_floor_ret);
                debug.profileend();
                task.synchronize();
                debug.profilebegin("SoftBoneTransform");

                for _, v in u22.ParticleTrees do
                    u22:TransformBones(v, v28);

                    if Debug then
                        u22:DEBUG(v, v28);
                    end;
                end;

                debug.profileend();
                task.desynchronize();

                return;
            end;

            if u22.InRange == true then
                u22.InRange = false;

                for _, v in u22.ParticleTrees do
                    u22:ResetParticles(v);
                end;

                task.synchronize();

                for _, v in u22.ParticleTrees do
                    u22:ResetTransforms(v, v25);
                end;

                task.desynchronize();
            end;
        end;
    end);

    return u22;
end;