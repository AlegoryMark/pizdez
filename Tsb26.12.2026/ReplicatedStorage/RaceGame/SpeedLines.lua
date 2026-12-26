-- ModuleScript: SpeedLines
-- Path: ReplicatedStorage/RaceGame/SpeedLines

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local ContentProvider = game:GetService("ContentProvider");
local SpeedLinesPart = script:WaitForChild("SpeedLinesPart");
local u1 = {};
task.spawn(function() -- Line: 10
    -- upvalues: ContentProvider (copy), SpeedLinesPart (copy)
    ContentProvider:PreloadAsync({ SpeedLinesPart });
end);
RunService:BindToRenderStep("SpeedLines", Enum.RenderPriority.Last.Value, function() -- Line: 12
    -- upvalues: u1 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v2 = ((ViewportSize.Y <= 0 and 1.7777777777777777 or ViewportSize.X / ViewportSize.Y) > 1.5 and 10 or 13) / math.max(workspace_CurrentCamera.FieldOfView / 70, 0.1);

    for i in u1 do
        if i.Parent ~= workspace_CurrentCamera then
            i.Parent = workspace_CurrentCamera;
        end;

        i.CFrame = workspace_CurrentCamera.CFrame + workspace_CurrentCamera.CFrame.LookVector * v2;
    end;
end);
local u3 = {};
u3.__index = u3;

function u3.new() -- Line: 26
    -- upvalues: SpeedLinesPart (copy), u1 (copy), u3 (copy)
    local u4 = SpeedLinesPart:Clone();
    u4.Name = "SpeedLines";
    local v5 = u4:FindFirstChildWhichIsA("ParticleEmitter", true);
    v5.Rate = 0;
    v5.Enabled = true;
    u4.Parent = workspace.CurrentCamera;
    u1[u4] = true;
    u4.Destroying:Connect(function() -- Line: 34
        -- upvalues: u1 (ref), u4 (copy)
        u1[u4] = nil;
    end);

    return setmetatable({
        part = u4,
        emitter = v5
    }, u3);
end;

function u3.SetSpeed(p6: table, p7: number) -- Line: 38
    p6.emitter.Rate = math.clamp(p7 / 140, 0, 1.5) * 90;
end;

function u3.Destroy(p8) -- Line: 42
    -- upvalues: Debris (copy)
    p8.emitter.Enabled = false;
    Debris:AddItem(p8.part, p8.emitter.Lifetime.Max + 0.1);
end;

return u3;