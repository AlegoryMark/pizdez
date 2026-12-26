-- ModuleScript: Helper
-- Path: ReplicatedStorage/Helper

-- Decompiled with Potassium's decompiler.

local u1 = {};
local Players = game:GetService("Players");
game:GetService("ServerStorage");
game:GetService("ReplicatedStorage");
game:GetService("ServerScriptService");
game:GetService("HttpService");
local RunService = game:GetService("RunService");
RunService:IsClient();
RunService:IsServer();
local workspace_CurrentCamera = workspace.CurrentCamera;
u1.bodyParts = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "HumanoidRootPart" };

function u1.Debris(p2: table, u3: userdata, p4: number) -- Line: 17
    task.delay(p4, function() -- Line: 18
        -- upvalues: u3 (copy)
        if u3 then
            u3:Destroy();
        end;
    end);
end;

function u1.Emit(p5: table, p6: userdata, p7: boolean) -- Line: 25
    local v8;

    if p7 then
        v8 = p6:GetDescendants();
    else
        v8 = p6:GetChildren();
    end;

    for _, v in v8 do
        if v:IsA("ParticleEmitter") then
            task.spawn(function() -- Line: 30
                -- upvalues: v (copy)
                if v:GetAttribute("EmitDelay") then
                    task.wait(v:GetAttribute("EmitDelay"));
                end;

                v:Emit(v:GetAttribute("EmitCount") or 5);
            end);
        end;
    end;
end;

function u1.setCollision(p9: table, p10: userdata, p11: string) -- Line: 41
    -- upvalues: u1 (copy)
    for _, child in p10:GetChildren() do
        if table.find(u1.bodyParts, child.Name) then
            child.CollisionGroup = p11;
        end;
    end;
end;

function u1.attachPart(p12: table, p13: userdata, p14: table) -- Line: 51
    -- upvalues: u1 (copy)
    local v15 = p13:Clone();

    if p14.Massless then
        v15.Massless = true;
        v15.CanCollide = false;
        v15.CanTouch = false;
        v15.CanQuery = false;
        v15.Anchored = false;
        v15.RootPriority = -127;
    end;

    if p14.CFrame then
        v15.CFrame = p14.CFrame;
    else
        local Instance_new_ret = Instance.new(p14.Motor6D and "Motor6D" or "Weld");
        Instance_new_ret.Part0 = p14.AttachTo;
        Instance_new_ret.Part1 = v15;
        Instance_new_ret.C0 = p14.C0 or CFrame.new();
        Instance_new_ret.C1 = p14.C1 or CFrame.new();
        Instance_new_ret.Parent = v15;
    end;

    v15.Parent = p14.Parent or workspace.Thrown;

    if p14.Emit then
        u1:Emit(v15, true);
    end;

    if p14.Behavior then
        p14.Behavior(v15);
    end;

    if p14.Debris then
        Functions.Debris(v15, p14.Debris);
        game.Debris:AddItem(v15, p14.Debris + 5);
    end;

    return v15;
end;

function u1.Cutscene(p16: table, u17: userdata, p18: userdata, p19: any, u20: any, u21: any) -- Line: 95
    -- upvalues: Players (copy), workspace_CurrentCamera (copy), RunService (copy)
    if not p18 then
        return error("helper:Cutscene requires a reference object.");
    end;

    if not Players.LocalPlayer:GetAttribute("Cutscene") then
        Players.LocalPlayer:SetAttribute("Cutscene", true);
        local u22 = p19 or 0;
        local CFrame2 = workspace_CurrentCamera.CFrame;
        local u23 = nil;
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;

        local function endCutscene() -- Line: 113
            -- upvalues: u23 (ref), workspace_CurrentCamera (ref), CFrame2 (copy), Players (ref)
            if u23.Connected then
                u23:Disconnect();
            end;

            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
            workspace_CurrentCamera.CFrame = CFrame2;
            workspace_CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
            Players.LocalPlayer:SetAttribute("Cutscene", nil);
        end;

        u23 = RunService.RenderStepped:Connect(function(p24: number) -- Line: 125
            -- upvalues: u22 (ref), u17 (copy), u21 (copy), workspace_CurrentCamera (ref), u20 (copy), endCutscene (copy)
            u22 = u22 + p24 * 60;
            local math_ceil_ret = math.ceil(u22);
            local v25 = tonumber(math_ceil_ret);

            if v25 >= 980 then
                v25 = v25 + 49;
            end;

            local v26 = u17.Frames:FindFirstChild(v25);
            local v27 = u17.FOV:FindFirstChild(v25);

            if v27 and not u21:FindFirstChild("Distorting") then
                workspace_CurrentCamera.FieldOfView = v27.Value;
            end;

            if u20 and u20 <= u22 then
                endCutscene();
            end;

            if v26 then
                if not u21:FindFirstChild("Distorting") then
                end;
            else
                endCutscene();
            end;
        end);

        return endCutscene;
    end;
end;

return u1;