-- ModuleScript: MeshEmitNew
-- Path: ReplicatedStorage/Resources/MeshEmitNew

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
game:GetService("Debris");
require(script.Types);

local function GetType(p2) -- Line: 8
    return p2.Start:IsA("Part") and p2.Start:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh";
end;

local function GetPartType(p3: userdata) -- Line: 17
    return p3:IsA("Part") and p3:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh";
end;

local function RetrieveSettings(p4) -- Line: 29
    return p4:GetAttributes();
end;

local function RotateMesh(u5: userdata, u6: number, p7: number) -- Line: 33
    -- upvalues: RunService (copy)
    local u10 = RunService.Heartbeat:Connect(function(p8) -- Line: 36
        -- upvalues: u5 (copy), u6 (copy)
        local v9 = u5;
        v9.CFrame = v9.CFrame * CFrame.Angles(0, math.rad(u6), 0);
    end);
    task.delay(p7, function() -- Line: 39
        -- upvalues: u10 (copy)
        u10:Disconnect();
    end);
end;

local function GenerateInRange(p11) -- Line: 45
    return not p11 and 0 or math.random(p11.Min, p11.Max);
end;

local function RetrieveProperities(p12: userdata) -- Line: 52
    local v13 = {};

    if (p12:IsA("Part") and p12:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh") == "SpecialMesh" then
        local v14 = p12:FindFirstChildOfClass("SpecialMesh");

        if not v14 then
            return {};
        end;

        v13.Scale = v14.Scale;
    else
        v13.Size = p12.Size;
    end;

    v13.Position = p12.CFrame.Position;

    return v13;
end;

function u1.new(p15) -- Line: 68
    -- upvalues: RetrieveProperities (copy), u1 (copy)
    local v16 = {
        Model = p15,
        Type = p15.Start:IsA("Part") and p15.Start:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh",
        Properities = RetrieveProperities(p15.Start),
        EndProperities = RetrieveProperities(p15.End),
        Settings = p15:GetAttributes()
    };

    return setmetatable(v16, u1);
end;

function u1.Emit(u17, p18) -- Line: 85
    -- upvalues: RotateMesh (copy), TweenService (copy)
    local Lifetime = u17.Settings.Lifetime;
    local v19 = Enum.EasingStyle[u17.Settings.EasingStyle];
    local v20 = Enum.EasingDirection[u17.Settings.EasingDirection];
    local v21 = u17.Settings.Transparency or 1;
    local v22 = u17.Settings.StartTransparency or 1;
    local RotationX = u17.Settings.RotationX;
    local v23 = not RotationX and 0 or math.random(RotationX.Min, RotationX.Max);
    local RotationY = u17.Settings.RotationY;
    local v24 = not RotationY and 0 or math.random(RotationY.Min, RotationY.Max);
    local RotationZ = u17.Settings.RotationZ;
    local v25 = not RotationZ and 0 or math.random(RotationZ.Min, RotationZ.Max);
    local TweenInfo_new_ret = TweenInfo.new(Lifetime, v19, v20);
    local u26 = u17.Model.Start:Clone();
    task.delay(Lifetime or 10, function() -- Line: 101
        -- upvalues: u26 (copy)
        if u26 then
            u26:Destroy("");
        end;
    end);
    u26.CFrame = (typeof(p18) == "CFrame" and p18 and p18 or p18.CFrame) * CFrame.Angles(math.rad(v23), math.rad(v24), (math.rad(v25)));
    u26.Parent = workspace.Thrown;
    local v27 = u17.Model.Start.CFrame:ToObjectSpace(u17.Model.End.CFrame);
    u17.EndProperities.Position = nil;

    if u17.Settings.RotationSpeed then
        RotateMesh(u26, u17.Settings.RotationSpeed, Lifetime);
    end;

    if u17.Type == "SpecialMesh" then
        local u28 = u26:FindFirstChildOfClass("SpecialMesh");
        local v29 = u26:FindFirstChildOfClass("Decal");

        if u28 then
            local v30 = TweenService:Create(u28, TweenInfo_new_ret, u17.EndProperities);
            local v31 = TweenService:Create(u26, TweenInfo_new_ret, {
                CFrame = u26.CFrame * v27
            });
            v30:Play();
            v31:Play();
            v30.Completed:Once(function() -- Line: 128
                -- upvalues: u28 (copy), u17 (copy), u26 (copy)
                u28.Scale = u17.Properities.Scale or Vector3.new(1, 1, 1);
                u26.Transparency = 1;
            end);
        end;

        if v29 then
            v29.Transparency = v22;
            TweenService:Create(v29, TweenInfo.new(Lifetime, Enum.EasingStyle[u17.Settings.TransparencyEasingStyle], Enum.EasingDirection[u17.Settings.TransparencyEasingDirection]), {
                Transparency = v21
            }):Play();
        end;
    else
        u26.Transparency = v22;
        TweenInfo.new(Lifetime, Enum.EasingStyle[u17.Settings.TransparencyEasingStyle], Enum.EasingDirection[u17.Settings.TransparencyEasingDirection]);

        if u17.Settings.Movement then
            u17.EndProperities.CFrame = u26.CFrame * v27;
        end;

        u17.EndProperities.Transparency = v21;
        local v32 = TweenService:Create(u26, TweenInfo_new_ret, u17.EndProperities);
        v32:Play();
        v32.Completed:Once(function() -- Line: 151
            -- upvalues: u26 (copy), u17 (copy)
            u26.Size = u17.Properities.Size or Vector3.new(1, 1, 1);
            u26.Transparency = 1;
        end);
    end;
end;

function u1.EmitRate(u33: table, u34: number, p35: number, u36: any) -- Line: 158
    -- upvalues: RunService (copy)
    local u37 = 0;
    local u39 = RunService.Heartbeat:Connect(function(p38) -- Line: 161
        -- upvalues: u37 (ref), u34 (copy), u33 (copy), u36 (copy)
        u37 = u37 + p38;

        if u37 > u34 / 60 then
            u37 = 0;
            u33:Emit(u36);
        end;
    end);
    task.delay(p35, function() -- Line: 168
        -- upvalues: u39 (copy)
        u39:Disconnect();
    end);
end;

return u1;