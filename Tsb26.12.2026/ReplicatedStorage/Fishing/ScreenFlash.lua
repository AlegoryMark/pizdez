-- ModuleScript: ScreenFlash
-- Path: ReplicatedStorage/Fishing/ScreenFlash

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");

return {
    vignette = function(u1) -- Line: 6, Name: vignette
        -- upvalues: Players (copy), RunService (copy)
        local v2 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if not (u1 and v2) then
            return;
        end;

        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "Vignette";
        ScreenGui.IgnoreGuiInset = true;
        ScreenGui.ResetOnSpawn = false;
        ScreenGui.DisplayOrder = 5;
        local v3 = u1.Width or 0.3;
        local NumberSequence_new_ret = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0.7), NumberSequenceKeypoint.new(1, 1) });
        local u4 = {};

        local function edge(p5, p6, p7, p8, p9) -- Line: 19
            -- upvalues: u1 (copy), NumberSequence_new_ret (copy), ScreenGui (copy), u4 (copy)
            local Frame = Instance.new("Frame");
            Frame.BorderSizePixel = 0;
            Frame.BackgroundColor3 = u1.Color;
            Frame.BackgroundTransparency = 1;
            Frame.Size = p5;
            Frame.Position = p6;
            Frame.AnchorPoint = p7;

            if p9 then
                Frame.SizeConstraint = Enum.SizeConstraint.RelativeYY;
            end;

            local UIGradient = Instance.new("UIGradient");
            UIGradient.Rotation = p8;
            UIGradient.Transparency = NumberSequence_new_ret;
            UIGradient.Parent = Frame;
            Frame.Parent = ScreenGui;
            table.insert(u4, Frame);
        end;

        local UDim2_new_ret = UDim2.new(1, 0, v3, 0);
        local UDim2_fromScale_ret = UDim2.fromScale(0, 0);
        local Vector2_new_ret = Vector2.new(0, 0);
        local Frame = Instance.new("Frame");
        Frame.BorderSizePixel = 0;
        Frame.BackgroundColor3 = u1.Color;
        Frame.BackgroundTransparency = 1;
        Frame.Size = UDim2_new_ret;
        Frame.Position = UDim2_fromScale_ret;
        Frame.AnchorPoint = Vector2_new_ret;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = 90;
        UIGradient.Transparency = NumberSequence_new_ret;
        UIGradient.Parent = Frame;
        Frame.Parent = ScreenGui;
        table.insert(u4, Frame);
        local UDim2_new_ret2 = UDim2.new(1, 0, v3, 0);
        local UDim2_fromScale_ret2 = UDim2.fromScale(0, 1);
        local Vector2_new_ret2 = Vector2.new(0, 1);
        local Frame2 = Instance.new("Frame");
        Frame2.BorderSizePixel = 0;
        Frame2.BackgroundColor3 = u1.Color;
        Frame2.BackgroundTransparency = 1;
        Frame2.Size = UDim2_new_ret2;
        Frame2.Position = UDim2_fromScale_ret2;
        Frame2.AnchorPoint = Vector2_new_ret2;
        local UIGradient2 = Instance.new("UIGradient");
        UIGradient2.Rotation = 270;
        UIGradient2.Transparency = NumberSequence_new_ret;
        UIGradient2.Parent = Frame2;
        Frame2.Parent = ScreenGui;
        table.insert(u4, Frame2);
        edge(UDim2.new(v3, 0, 1, 0), UDim2.fromScale(0, 0), Vector2.new(0, 0), 0, true);
        edge(UDim2.new(v3, 0, 1, 0), UDim2.fromScale(1, 0), Vector2.new(1, 0), 180, true);
        ScreenGui.Parent = v2;
        local u10 = u1.In or 0.1;
        local u11 = u1.Out or 0.7;
        local u12 = u1.Strength or 0.45;
        local u13 = 0;
        local u14 = nil;
        u14 = RunService.RenderStepped:Connect(function(p15) -- Line: 41
            -- upvalues: u13 (ref), u10 (copy), u11 (copy), u4 (copy), u12 (copy), ScreenGui (copy), u14 (ref)
            u13 = u13 + p15;
            local math_min_ret = math.min(u13 / u10, 1);
            local math_clamp_ret = math.clamp((u13 - u10) / u11, 0, 1);
            local v16 = (1 - (1 - math_min_ret) ^ 2) * (1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));

            for _, v in ipairs(u4) do
                v.BackgroundTransparency = 1 - u12 * v16;
            end;

            if math_clamp_ret >= 1 or not ScreenGui.Parent then
                u14:Disconnect();
                ScreenGui:Destroy();
            end;
        end);
    end
};