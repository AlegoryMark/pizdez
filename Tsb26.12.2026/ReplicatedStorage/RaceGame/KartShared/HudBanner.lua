-- ModuleScript: HudBanner
-- Path: ReplicatedStorage/RaceGame/KartShared/HudBanner

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local TweenService = game:GetService("TweenService");
local RaceHud = require(script.Parent:WaitForChild("RaceHud"));
local u1 = {};
local u2 = {};

function u1.fit(p3, p4, p5) -- Line: 29
    -- upvalues: u2 (copy), TextService (copy)
    local Text = p3[1].Text;
    local FontFace = p3[1].FontFace;
    local v6 = ("%s %s %s %s"):format(FontFace.Family, FontFace.Weight.Name, FontFace.Style.Name, Text);

    if not u2[v6] then
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = Text;
        GetTextBoundsParams.Font = FontFace;
        GetTextBoundsParams.Size = 100;
        GetTextBoundsParams.Width = 100000;
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

        if success and result.X > 0 then
            u2[v6] = result.X;
        end;

        if p3[1].Text ~= Text then
            return;
        end;
    end;

    local v7;

    if u2[v6] then
        v7 = math.min(p4.Y, p4.X * 100 / u2[v6]);
    else
        v7 = p4.Y;
    end;

    local math_max_ret = math.max(v7, 1);
    local math_max_ret2 = math.max(math_max_ret / 100, 1);

    for _, v in p3 do
        local Grow = v:FindFirstChild("Grow");

        if not Grow then
            Grow = Instance.new("UIScale");
            Grow.Name = "Grow";
            Grow.Parent = v;
        end;

        v.TextScaled = false;
        v.TextWrapped = false;
        v.TextSize = math_max_ret / math_max_ret2;
        v.Size = UDim2.fromScale(1 / math_max_ret2, 1 / math_max_ret2);
        Grow.Scale = math_max_ret2;
        local v8;

        if p5 then
            v8 = v:FindFirstChildOfClass("UIStroke");
        else
            v8 = p5;
        end;

        if v8 then
            v8.Thickness = math.max(math_max_ret * p5, 1.5) / math_max_ret2;
        end;
    end;
end;

function u1.fitBanner(p9) -- Line: 63
    -- upvalues: u1 (copy)
    local v10 = p9:FindFirstAncestorWhichIsA("ScreenGui");

    if v10 then
        local AbsoluteSize = v10.AbsoluteSize;
        u1.fit({ p9.Shadow, p9.Text, p9.Shine }, Vector2.new(AbsoluteSize.X * p9.Size.X.Scale, AbsoluteSize.Y * p9.Size.Y.Scale), 0.05);
    end;
end;

function u1.place(p11, p12) -- Line: 72
    -- upvalues: Players (copy)
    local v13 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v13 then
        v13 = v13:FindFirstChild("RaceTimerHUD");
    end;

    if v13 then
        v13 = v13:FindFirstChild("Timer", true);
    end;

    local v14 = p11:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v13 and v14) then
        return p12;
    end;

    local UDim2_fromOffset = UDim2.fromOffset;
    local math_ceil_ret = math.ceil(v13.AbsolutePosition.Y + v13.AbsoluteSize.Y + 6 - (v14.AbsolutePosition.Y + (p12.Y.Scale - p11.Size.Y.Scale * p11.AnchorPoint.Y) * v14.AbsoluteSize.Y));

    return p12 + UDim2_fromOffset(0, (math.max(math_ceil_ret, 0)));
end;

function u1.new(u15) -- Line: 86
    -- upvalues: TweenService (copy), RunService (copy), u1 (copy), RaceHud (copy)
    local UIScale = u15:WaitForChild("UIScale");
    local Shadow = u15:WaitForChild("Shadow");
    local Text = u15:WaitForChild("Text");
    local UIStroke = Text:WaitForChild("UIStroke");
    local Shine = u15:WaitForChild("Shine");
    local UIGradient = Shine:WaitForChild("UIGradient");
    local Position = u15.Position;
    local u16 = Position;
    local TextTransparency = Shadow.TextTransparency;
    local u17 = 0;
    local u18 = {};

    local function tween(p19, p20, p21, p22, p23) -- Line: 100
        -- upvalues: TweenService (ref), u18 (copy)
        local v24 = TweenService:Create(p19, TweenInfo.new(p20, p21, p22), p23);
        table.insert(u18, v24);
        v24:Play();

        return v24;
    end;

    local function cancel() -- Line: 107
        -- upvalues: u18 (copy)
        for _, v in u18 do
            v:Cancel();
        end;

        table.clear(u18);
    end;

    local function backOut(p25) -- Line: 114
        local v26 = p25 - 1;

        return 1 + 2.2 * v26 ^ 3 + 1.2 * v26 ^ 2;
    end;

    local function popIn(u27) -- Line: 119
        -- upvalues: RunService (ref), u17 (ref), UIScale (copy)
        local os_clock_ret = os.clock();
        local u28 = nil;
        u28 = RunService.RenderStepped:Connect(function() -- Line: 122
            -- upvalues: u17 (ref), u27 (copy), u28 (ref), os_clock_ret (copy), UIScale (ref)
            if u17 ~= u27 then
                u28:Disconnect();

                return;
            end;

            local v29 = (os.clock() - os_clock_ret) / 0.35;
            local math_min_ret = math.min(v29, 1);
            local v30 = math_min_ret - 1;
            UIScale.Scale = 0.6 + 0.4 * (1 + 2.2 * v30 ^ 3 + 1.2 * v30 ^ 2);

            if math_min_ret >= 1 then
                u28:Disconnect();
            end;
        end);
    end;

    local function setSeen(p31) -- Line: 135
        -- upvalues: Text (copy), UIStroke (copy), Shine (copy), Shadow (copy), TextTransparency (copy)
        Text.TextTransparency = 1 - p31;
        UIStroke.Transparency = 1 - p31;
        Shine.TextTransparency = 1 - p31;
        Shadow.TextTransparency = 1 - (1 - TextTransparency) * p31;
    end;

    local function show(p32) -- Line: 142
        -- upvalues: Shadow (copy), Text (copy), Shine (copy), u1 (ref), u15 (copy), u17 (ref), u18 (copy), u16 (ref), Position (copy), UIScale (copy), UIStroke (copy), TextTransparency (copy), UIGradient (copy), RunService (ref), TweenService (ref)
        if p32 then
            for _, v in { Shadow, Text, Shine } do
                v.Text = p32;
            end;
        end;

        task.spawn(u1.fitBanner, u15);
        u17 = u17 + 1;
        local u33 = u17;

        for _, v in u18 do
            v:Cancel();
        end;

        table.clear(u18);
        u16 = u1.place(u15, Position);
        u15.Position = u16;
        u15.Visible = true;
        UIScale.Scale = 0.6;
        Text.TextTransparency = 1;
        UIStroke.Transparency = 1;
        Shine.TextTransparency = 1;
        Shadow.TextTransparency = 1 - (1 - TextTransparency) * 0;
        UIGradient.Offset = Vector2.new(-1, 0);
        local os_clock_ret = os.clock();
        local u34 = nil;
        u34 = RunService.RenderStepped:Connect(function() -- Line: 122
            -- upvalues: u17 (ref), u33 (copy), u34 (ref), os_clock_ret (copy), UIScale (ref)
            if u17 ~= u33 then
                u34:Disconnect();

                return;
            end;

            local v35 = (os.clock() - os_clock_ret) / 0.35;
            local math_min_ret = math.min(v35, 1);
            local v36 = math_min_ret - 1;
            UIScale.Scale = 0.6 + 0.4 * (1 + 2.2 * v36 ^ 3 + 1.2 * v36 ^ 2);

            if math_min_ret >= 1 then
                u34:Disconnect();
            end;
        end);

        for _, v in { Text, Shine } do
            local v37 = TweenService:Create(v, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                TextTransparency = 0
            });
            table.insert(u18, v37);
            v37:Play();
        end;

        local v38 = TweenService:Create(UIStroke, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 0
        });
        table.insert(u18, v38);
        v38:Play();
        local v39 = {
            TextTransparency = TextTransparency
        };
        local v40 = TweenService:Create(Shadow, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v39);
        table.insert(u18, v40);
        v40:Play();
        task.spawn(function() -- Line: 166
            -- upvalues: u17 (ref), u33 (copy), UIGradient (ref), TweenService (ref), u18 (ref)
            task.wait(0.12);

            for i = 1, 2 do
                if u17 ~= u33 then
                    return;
                end;

                UIGradient.Offset = Vector2.new(-1, 0);
                local Quad = Enum.EasingStyle.Quad;
                local InOut = Enum.EasingDirection.InOut;
                local v41 = {
                    Offset = Vector2.new(1, 0)
                };
                local v42 = TweenService:Create(UIGradient, TweenInfo.new(0.6, Quad, InOut), v41);
                table.insert(u18, v42);
                v42:Play();
                task.wait(0.95);
                local _ = i;
            end;
        end);
        task.delay(1.5, function() -- Line: 178
            -- upvalues: u17 (ref), u33 (copy), u15 (ref), u16 (ref), TweenService (ref), u18 (ref), Text (ref), Shine (ref), UIStroke (ref), Shadow (ref)
            if u17 ~= u33 then
                return;
            end;

            local Quad = Enum.EasingStyle.Quad;
            local In = Enum.EasingDirection.In;
            local Quad2 = Enum.EasingStyle.Quad;
            local Out = Enum.EasingDirection.Out;
            local v43 = {
                Position = u16 - UDim2.fromScale(0, 0.025)
            };
            local v44 = TweenService:Create(u15, TweenInfo.new(0.45, Quad2, Out), v43);
            table.insert(u18, v44);
            v44:Play();

            for _, v in { Text, Shine } do
                local v45 = TweenService:Create(v, TweenInfo.new(0.45, Quad, In), {
                    TextTransparency = 1
                });
                table.insert(u18, v45);
                v45:Play();
            end;

            local v46 = TweenService:Create(UIStroke, TweenInfo.new(0.45, Quad, In), {
                Transparency = 1
            });
            table.insert(u18, v46);
            v46:Play();
            local v47 = TweenService:Create(Shadow, TweenInfo.new(0.45, Quad, In), {
                TextTransparency = 1
            });
            table.insert(u18, v47);
            v47:Play();
            task.wait(0.45);

            if u17 == u33 then
                u15.Visible = false;
                u15.Position = u16;
            end;
        end);
    end;

    task.spawn(u1.fitBanner, u15);
    RaceHud.withRest(u15);

    return show;
end;

return u1;