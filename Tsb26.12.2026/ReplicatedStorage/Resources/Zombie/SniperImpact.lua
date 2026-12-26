-- ModuleScript: SniperImpact
-- Path: ReplicatedStorage/Resources/Zombie/SniperImpact

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ContentProvider = game:GetService("ContentProvider");
local Color3_new_ret = Color3.new(0, 0, 0);
local Color3_new_ret2 = Color3.new(1, 1, 1);
local Vector2_new_ret = Vector2.new(3216, 3101);
local Vector2_new_ret2 = Vector2.new(4203, 3766);
local u1 = {
    middle0001 = { "rbxassetid://102174416359404", Vector2_new_ret },
    middle0002 = { "rbxassetid://86358170890196", Vector2_new_ret },
    middle0003 = { "rbxassetid://109477540426870", Vector2_new_ret },
    middle0004 = { "rbxassetid://96655320714589", Vector2_new_ret },
    top0001 = { "rbxassetid://117472624461583", Vector2_new_ret2 },
    top0002 = { "rbxassetid://110631594535419", Vector2_new_ret2 },
    top0003 = { "rbxassetid://95785440439797", Vector2_new_ret2 },
    top0004 = { "rbxassetid://85718820410185", Vector2_new_ret2 },
    top0005 = { "rbxassetid://134754129499355", Vector2_new_ret2 }
};
local u2 = {
    {
        hold = 0.033,
        back = Color3_new_ret,
        layers = {}
    },
    {
        hold = 0.05,
        back = Color3_new_ret,
        layers = {
            {
                image = "top0002",
                scale = 1.45,
                rotation = 92,
                grow = 1.35,
                trail = { 2, 0.86, 0.45 }
            },
            {
                image = "middle0003",
                scale = 0.65,
                rotation = 135,
                grow = 1.35
            },
            {
                image = "middle0004",
                scale = 2,
                rotation = 110,
                grow = 1.35
            },
            {
                image = "top0001",
                scale = 0.9,
                rotation = -8,
                grow = 1.35,
                spin = 3,
                trail = { 2, 0.85, 0.45 }
            },
            {
                image = "top0005",
                scale = 2.2,
                rotation = 150,
                transparency = 0.8,
                grow = 1.6
            },
            {
                image = "top0002",
                scale = 1.5,
                rotation = 250,
                transparency = 0.86,
                grow = 1.6
            },
            {
                image = "middle0002",
                scale = 0.11,
                rotation = 45,
                grow = 1.12,
                spin = 6,
                tint = Color3.fromRGB(150, 150, 150)
            },
            {
                image = "middle0002",
                scale = 0.15,
                grow = 1.1,
                tint = Color3.fromRGB(235, 235, 235)
            }
        }
    },
    {
        hold = 0.05,
        back = Color3_new_ret2,
        layers = {
            {
                image = "top0005",
                scale = 2.4,
                rotation = 150,
                transparency = 0.92,
                grow = 1.6,
                tint = Color3_new_ret
            },
            {
                image = "top0002",
                scale = 1.6,
                rotation = 260,
                transparency = 0.92,
                grow = 1.6,
                tint = Color3_new_ret
            },
            {
                image = "top0005",
                scale = 1.4,
                rotation = 330,
                transparency = 0.9,
                grow = 1.6,
                tint = Color3_new_ret
            },
            {
                image = "top0002",
                scale = 1.8,
                rotation = 48,
                grow = 1.35,
                tint = Color3_new_ret,
                trail = { 2, 0.86, 0.45 }
            },
            {
                image = "top0002",
                scale = 0.45,
                rotation = 18,
                grow = 1.5,
                tint = Color3_new_ret,
                trail = { 2, 0.8, 0.45 }
            },
            {
                image = "middle0003",
                scale = 0.36,
                rotation = 280,
                grow = 1.12
            }
        }
    },
    {
        hold = 0.033,
        back = Color3_new_ret,
        layers = {
            {
                image = "top0005",
                scale = 2.2,
                rotation = 150,
                transparency = 0.75,
                grow = 1.5,
                fade = 0.2
            },
            {
                image = "top0001",
                scale = 1.7,
                rotation = -8,
                transparency = 0.3,
                grow = 1.4,
                fade = 0.4,
                trail = { 2, 0.85, 0.45 }
            },
            {
                image = "middle0002",
                scale = 0.11,
                rotation = 45,
                grow = 1.15,
                tint = Color3.fromRGB(150, 150, 150)
            },
            {
                image = "middle0002",
                scale = 0.1,
                grow = 1.15
            }
        }
    }
};
local u3 = {};
local v4 = {};
local u5 = { {
        image = "top0005",
        from = 2,
        to = 4,
        scale0 = 0.25,
        scale1 = 2.8,
        rotation = 20,
        spin = 12,
        transparency0 = 0.3,
        transparency1 = 0.9
    }, {
        image = "top0002",
        from = 2,
        to = 4,
        scale0 = 0.35,
        scale1 = 3.4,
        rotation = 200,
        spin = -10,
        transparency0 = 0.45,
        transparency1 = 0.92
    }, {
        image = "top0005",
        from = 3,
        to = 4,
        scale0 = 0.25,
        scale1 = 2.2,
        rotation = 75,
        spin = 8,
        transparency0 = 0.4,
        transparency1 = 0.9
    } };

for _, v in pairs(u1) do
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Size = UDim2.fromOffset(4, 4);
    ImageLabel.ImageTransparency = 0.999;
    ImageLabel.Image = v[1];
    table.insert(u3, ImageLabel);
end;

task.spawn(function() -- Line: 74
    -- upvalues: ContentProvider (copy), u3 (copy)
    pcall(function() -- Line: 75
        -- upvalues: ContentProvider (ref), u3 (ref)
        ContentProvider:PreloadAsync(u3);
    end);
end);
task.spawn(function() -- Line: 79
    -- upvalues: Players (copy), u3 (copy)
    local v6 = Players.LocalPlayer and Players.LocalPlayer:WaitForChild("PlayerGui", 30);

    if not v6 then
        return;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "SniperImpactWarm";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;

    for _, v in ipairs(u3) do
        v.Parent = ScreenGui;
    end;

    ScreenGui.Parent = v6;
    local os_clock_ret = os.clock();

    while true do
        task.wait(0.25);
        local v7 = true;

        for _, v in ipairs(u3) do
            if not v.IsLoaded then
                v7 = false;
            end;
        end;

        if v7 or os.clock() - os_clock_ret > 20 then
            ScreenGui:Destroy();

            return;
        end;
    end;
end);
local u8 = 0;

local function _(p9) -- Line: 109
    local math_clamp_ret = math.clamp(p9, 0, 1);

    return 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
end;

function v4.play(p10, p11) -- Line: 114
    -- upvalues: Players (copy), u8 (ref), u2 (copy), u5 (copy), u1 (copy), Color3_new_ret2 (copy), RunService (copy), Color3_new_ret (copy)
    local v12 = p11 or {};
    local u13;

    if typeof(p10) == "Instance" then
        u13 = p10:FindFirstChild("HumanoidRootPart") or p10:IsA("Model") and p10.PrimaryPart or p10:IsA("BasePart") and p10;
    else
        u13 = false;
    end;

    local v14 = Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not (u13 and v14) then
        return;
    end;

    u8 = u8 + 1;
    local u15 = "SniperImpact" .. u8;
    local u16 = {};
    local v17 = 0;
    local u18 = {};

    for i, v in ipairs(u2) do
        u16[i] = v17;
        v17 = v17 + (v12.hold or (v.hold or 0.033));
        u18[i] = v17;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "SniperImpact";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 2000;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 1;
    Frame.BackgroundTransparency = 1;
    Frame.Parent = ScreenGui;

    local function v21(p19, p20) -- Line: 147
        -- upvalues: ScreenGui (copy)
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.BorderSizePixel = 0;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.ZIndex = p20;
        ImageLabel.Image = p19[1];
        ImageLabel.ImageTransparency = 0.999;
        ImageLabel.Size = UDim2.fromOffset(4, 4);
        ImageLabel.Parent = ScreenGui;

        return ImageLabel;
    end;

    local u22 = {};

    for i, v in ipairs(u5) do
        local v23 = u1[v.image];

        if v23 then
            local v24 = { v21(v23, 1 + i), v, v23[2] };
            table.insert(u22, v24);
        end;
    end;

    local u25 = {};

    for i, v in ipairs(u2) do
        u25[i] = {};
        local v26 = #u5 + 2;
        local v27 = i;

        for _, v2 in ipairs(v.layers) do
            local v28 = u1[v2.image];

            if v28 then
                local v29 = v2;

                for i2 = v2.trail and (v2.trail[1] or 0) or 0, 0, -1 do
                    local v30 = v21(v28, v26);
                    v26 = v26 + 1;
                    v30.ImageColor3 = v29.tint or Color3_new_ret2;
                    v30.Rotation = v29.rotation or 0;
                    table.insert(u25[v27], {
                        v30,
                        v29,
                        v28[2],
                        i2
                    });
                    local _ = i2;
                end;
            end;
        end;
    end;

    local Position = u13.Position;
    ScreenGui.Parent = v14;
    task.delay(v12.delay or 0.1, function() -- Line: 186
        -- upvalues: ScreenGui (copy), u13 (copy), Position (ref), RunService (ref), u15 (copy), u18 (copy), u2 (ref), Frame (copy), u25 (copy), u16 (copy), u22 (copy), Color3_new_ret2 (ref), Color3_new_ret (ref)
        if not ScreenGui.Parent then
            return;
        end;

        if u13.Parent then
            Position = u13.Position;
        end;

        local _, v31 = workspace.CurrentCamera:WorldToViewportPoint(Position);

        if not v31 then
            ScreenGui:Destroy();

            return;
        end;

        local os_clock_ret = os.clock();
        local u32 = nil;
        RunService:BindToRenderStep(u15, Enum.RenderPriority.Last.Value, function() -- Line: 200
            -- upvalues: os_clock_ret (copy), u18 (ref), u2 (ref), RunService (ref), u15 (ref), ScreenGui (ref), u13 (ref), Position (ref), u32 (ref), Frame (ref), u25 (ref), u16 (ref), u22 (ref), Color3_new_ret2 (ref), Color3_new_ret (ref)
            local v33 = os.clock() - os_clock_ret;
            local v34 = 1;

            while u18[v34] and u18[v34] <= v33 do
                v34 = v34 + 1;
            end;

            local v35 = u2[v34];

            if not v35 then
                RunService:UnbindFromRenderStep(u15);
                ScreenGui:Destroy();

                return;
            end;

            if u13.Parent then
                Position = u13.Position;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;
            local ViewportSize = workspace_CurrentCamera.ViewportSize;
            local v36 = workspace_CurrentCamera:WorldToViewportPoint(Position);
            local X = v36.X;
            local Y = v36.Y;
            local v37 = ViewportSize.Y * 0.12;
            local v38, v39;

            if v36.Z <= 0 then
                local v40 = workspace_CurrentCamera.CFrame:PointToObjectSpace(Position);
                local Vector2_new_ret3 = Vector2.new(v40.X, -v40.Y);

                if Vector2_new_ret3.Magnitude < 0.001 then
                    Vector2_new_ret3 = Vector2.new(0, 1);
                end;

                local v41 = ViewportSize.X / 2 - v37;
                local math_abs_ret = math.abs(Vector2_new_ret3.X);
                local v42 = v41 / math.max(math_abs_ret, 1e-6);
                local v43 = ViewportSize.Y / 2 - v37;
                local math_abs_ret2 = math.abs(Vector2_new_ret3.Y);
                local v44 = v43 / math.max(math_abs_ret2, 1e-6);
                local math_min_ret = math.min(v42, v44);
                v38 = ViewportSize.X / 2 + Vector2_new_ret3.X * math_min_ret;
                v39 = ViewportSize.Y / 2 + Vector2_new_ret3.Y * math_min_ret;
            else
                v38 = math.clamp(X, v37, ViewportSize.X - v37);
                v39 = math.clamp(Y, v37, ViewportSize.Y - v37);
            end;

            local v45 = ViewportSize.Y / 1490;

            if u32 ~= v34 then
                u32 = v34;
                Frame.BackgroundTransparency = 0;
                Frame.BackgroundColor3 = v35.back;

                for i, v in ipairs(u25) do
                    if i ~= v34 then
                        local v46 = i;

                        for _, v2 in ipairs(v) do
                            v2[1].ImageTransparency = v34 < v46 and 0.999 or 1;
                        end;
                    end;
                end;
            end;

            local math_clamp_ret = math.clamp((v33 - u16[v34]) / (u18[v34] - u16[v34]), 0, 1);
            local v47 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);

            for _, v in ipairs(u25[v34]) do
                local v48 = v[2];
                local v49 = v[4];
                local v50 = (v48.scale or 1) * (1 + ((v48.grow or 1) - 1) * v47);
                local math_min_ret = math.min(1, (v48.transparency or 0) + (v48.fade or 0) * v47);

                if v49 > 0 then
                    v50 = v50 * v48.trail[2] ^ v49;
                    math_min_ret = 1 - (1 - math_min_ret) * v48.trail[3] ^ v49;
                end;

                local v51 = v48.offset or Vector2.zero;
                v[1].ImageTransparency = math_min_ret;
                v[1].Rotation = (v48.rotation or 0) + (v48.spin or 0) * v47;
                v[1].Size = UDim2.fromOffset(v[3].X * v50 * v45, v[3].Y * v50 * v45);
                v[1].Position = UDim2.fromOffset(v38 + v51.X * v45, v39 + v51.Y * v45);
            end;

            for _, v in ipairs(u22) do
                local v52 = v[2];

                if v52.from <= v34 and v34 <= v52.to then
                    local math_clamp_ret2 = math.clamp((v33 - u16[v52.from]) / (u18[v52.to] - u16[v52.from]), 0, 1);
                    local v53 = 1 - (1 - math_clamp_ret2) * (1 - math_clamp_ret2);
                    local v54 = v52.scale0 + (v52.scale1 - v52.scale0) * v53;
                    v[1].ImageColor3 = v35.back == Color3_new_ret2 and Color3_new_ret or Color3_new_ret2;
                    v[1].ImageTransparency = v52.transparency0 + (v52.transparency1 - v52.transparency0) * v53;
                    v[1].Rotation = v52.rotation + v52.spin * v53;
                    v[1].Size = UDim2.fromOffset(v[3].X * v54 * v45, v[3].Y * v54 * v45);
                    v[1].Position = UDim2.fromOffset(v38, v39);
                else
                    v[1].ImageTransparency = v34 < v52.from and 0.999 or 1;
                end;
            end;
        end);
    end);
end;

return v4;