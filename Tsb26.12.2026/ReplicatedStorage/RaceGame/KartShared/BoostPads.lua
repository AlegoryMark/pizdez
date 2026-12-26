-- ModuleScript: BoostPads
-- Path: ReplicatedStorage/RaceGame/KartShared/BoostPads

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local u1 = {};

local function setup(p2) -- Line: 17
    -- upvalues: u1 (copy)
    if u1[p2] or not (p2:IsA("Model") and p2:IsDescendantOf(workspace)) then
        return;
    end;

    local Ground = p2:FindFirstChild("Ground");
    local v3;

    if Ground then
        v3 = Ground:FindFirstChild("Display");
    else
        v3 = Ground;
    end;

    local v4;

    if v3 then
        v4 = v3:FindFirstChild("Arrows", true);
    else
        v4 = v3;
    end;

    if not v4 then
        warn("[BoostPads] " .. p2:GetFullName() .. " is missing some of its parts: copy the one in workspace.BoostPads");

        return;
    end;

    local v5 = {};

    for _, child in v4:GetChildren() do
        local Face = child:FindFirstChild("Face");

        if Face then
            table.insert(v5, {
                arrow = child,
                face = Face,
                y = child.Position.Y.Scale
            });
        end;
    end;

    u1[p2] = {
        offset = 0,
        flare = 0,
        lit = false,
        ground = Ground,
        display = v3,
        marks = v5,
        round = #v5 * (v4:GetAttribute("Spacing") or 1 / math.max(#v5, 1)),
        fade = v4:GetAttribute("Fade") or 0.24,
        bright = v3.Brightness
    };
end;

CollectionService:GetInstanceAddedSignal("BoostPad"):Connect(function(p6) -- Line: 48
    -- upvalues: setup (copy)
    task.defer(setup, p6);
end);
CollectionService:GetInstanceRemovedSignal("BoostPad"):Connect(function(p7) -- Line: 51
    -- upvalues: u1 (copy)
    u1[p7] = nil;
end);
local v8 = {};

for _, v in CollectionService:GetTagged("BoostPad") do
    setup(v);
end;

function v8.under(p9, p10) -- Line: 58
    -- upvalues: u1 (copy)
    for i, v in u1 do
        local Pivot = i:GetPivot();
        local Size = v.ground.Size;
        local v11 = Pivot:PointToObjectSpace(p9);

        if math.abs(v11.X) <= Size.Z / 2 + 1.2000000476837158 and (math.abs(v11.Z) <= Size.X * 0.76 / 2 + 2 and (v11.Y <= 4.5 and (v11.Y >= -1.5 and p10:Dot(Pivot.LookVector) >= 0.25))) then
            return i;
        end;
    end;

    return nil;
end;

function v8.flare(p12) -- Line: 71
    -- upvalues: u1 (copy)
    local v13 = u1[p12];

    if v13 then
        v13.flare = 1;
    end;
end;

if RunService:IsClient() then
    RunService.RenderStepped:Connect(function(p14) -- Line: 79
        -- upvalues: u1 (copy), KartConfig (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v15 = not workspace_CurrentCamera and Vector3.new(0, 0, 0) or workspace_CurrentCamera.CFrame.Position;

        for _, v in u1 do
            local v16 = v.flare * v.flare;

            if v.flare > 0 or v.lit then
                v.display.Brightness = v.bright * (1 + (KartConfig.PadFlareBrightness - 1) * v16);
                v.lit = v.flare > 0;
                v.flare = math.max(v.flare - p14 / KartConfig.PadFlareTime, 0);
            end;

            if (v.ground.Position - v15).Magnitude < 600 then
                local round = v.round;
                local v17 = (round - 1) / 2;
                v.offset = (v.offset + (KartConfig.PadArrowSpeed + (KartConfig.PadFlareArrowSpeed - KartConfig.PadArrowSpeed) * v16) * p14 / (v.ground.Size.X * 0.76)) % round;
                local v18 = v;

                for _, v2 in v.marks do
                    local v19 = (v2.y + v17 - v18.offset) % round - v17;
                    v2.arrow.Position = UDim2.fromScale(0.5, v19);
                    local face = v2.face;
                    local v20 = math.min(v19, 1 - v19) / v18.fade;
                    face.BackgroundTransparency = 1 - math.clamp(v20, 0, 1);
                end;
            end;
        end;
    end);
end;

return v8;