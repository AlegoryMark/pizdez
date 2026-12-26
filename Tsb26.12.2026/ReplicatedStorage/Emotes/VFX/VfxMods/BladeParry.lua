-- ModuleScript: BladeParry
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/BladeParry

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local Maid = libraryNew.Maid;
local QuickFX = libraryNew.QuickFX;
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local Color3_fromRGB_ret = Color3.fromRGB(255, 165, 85);
local Parry = script.Parent:WaitForChild("MechParry"):WaitForChild("vfx"):WaitForChild("Parry");

local function tracer(u2, u3) -- Line: 14
    -- upvalues: Color3_fromRGB_ret (copy), Debris (copy), RunService (copy)
    local Magnitude = (u3 - u2).Magnitude;

    if Magnitude < 1 then
        return;
    end;

    local Unit = (u3 - u2).Unit;
    local Part = Instance.new("Part");
    Part.Name = "SniperTracer";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret;
    Part.Size = Vector3.new(0.75, 0.75, Magnitude);
    Part.CFrame = CFrame.lookAt(u2 + Unit * Magnitude / 2, u3);
    Part.Parent = workspace:FindFirstChild("Thrown") or workspace;
    Debris:AddItem(Part, 0.30000000000000004);
    local os_clock_ret = os.clock();
    local u4 = nil;
    u4 = RunService.RenderStepped:Connect(function() -- Line: 36
        -- upvalues: os_clock_ret (copy), Part (copy), u4 (ref), Magnitude (copy), u2 (copy), Unit (copy), u3 (copy)
        local v5 = os.clock() - os_clock_ret;
        local v6 = v5 / 0.1;

        if v6 >= 1 or not Part.Parent then
            u4:Disconnect();
            Part:Destroy();

            return;
        end;

        local v7 = v5 < 0.035 and 0.75 or 0.3 * (1 - 0.6 * v6);
        local v8 = Magnitude * v6;
        local v9 = Magnitude - v8;
        Part.Size = Vector3.new(v7, v7, v9);
        Part.CFrame = CFrame.lookAt(u2 + Unit * (v8 + v9 / 2), u3);
    end);
end;

function v1.FirstEvent(p10) -- Line: 52
    -- upvalues: Maid (copy), Parry (copy), QuickFX (copy), tracer (copy)
    local Data = p10.Data;
    local Blade = Data.Blade;
    local Char = Data.Char;

    local function bladeAt() -- Line: 56
        -- upvalues: Blade (copy), Data (ref)
        if typeof(Blade) == "Instance" and (Blade:IsA("BasePart") and Blade.Parent) then
            return Blade.Position;
        end;

        return Data.At;
    end;

    local v11;

    if typeof(Blade) == "Instance" and (Blade:IsA("BasePart") and Blade.Parent) then
        v11 = Blade.Position;
    else
        v11 = Data.At;
    end;

    if typeof(v11) ~= "Vector3" then
        return;
    end;

    local v12;

    if typeof(Char) == "Instance" then
        v12 = Char:FindFirstChild("HumanoidRootPart");
    else
        v12 = false;
    end;

    local v13 = v12 and v12.CFrame.Rotation or CFrame.identity;
    local u14 = Maid.new();
    local v15 = Parry:Clone();
    v15:ScaleTo(v15:GetScale() * (tonumber(Data.Scale) or 0.25));
    local v16 = QuickFX({
        FX = v15,
        Maid = u14,
        Anchor = CFrame.new(v11) * v13
    });
    v15:Destroy();
    shared.vfx.emit(v16);
    local Shooter = Data.Shooter;
    local v17;

    if typeof(Shooter) == "Instance" then
        v17 = Shooter:FindFirstChild("HumanoidRootPart");
    else
        v17 = false;
    end;

    if v17 then
        tracer(v11, v17.Position);
    end;

    task.delay(10, function() -- Line: 82
        -- upvalues: u14 (copy)
        u14:doCleaning();
    end);
end;

return v1;