-- ModuleScript: Lighting
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses/Kit/Utils/ZLib/Lighting

-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");
local Lighting = game:GetService("Lighting");
local v1 = {};
local u2 = {
    ColorCorrection = script:FindFirstChild("ColorCorrectionEffect"),
    PointLight = script:FindFirstChild("PointLight"),
    Highlight = script:FindFirstChild("Highlight")
};
local u3 = {};

local function sanitizeNumber(p4: number?, p5: number) -- Line: 66
    if p4 == nil then
        return p5;
    end;

    if p4 ~= p4 then
        return p5;
    end;

    if p4 == (1 / 0) or p4 == (-1 / 0) then
        return p5;
    end;

    return p4;
end;

local function cancelTweens(p6: userdata) -- Line: 79
    -- upvalues: u3 (copy)
    local v7 = u3[p6];

    if v7 then
        for _, v in v7 do
            v:Cancel();
        end;

        u3[p6] = nil;
    end;
end;

local function trackTween(u8: userdata, u9: userdata) -- Line: 89
    -- upvalues: u3 (copy)
    local v10 = u3[u8];

    if not v10 then
        v10 = {};
        u3[u8] = v10;
    end;

    table.insert(v10, u9);
    u9.Completed:Once(function() -- Line: 97
        -- upvalues: u3 (ref), u8 (copy), u9 (copy)
        local v11 = u3[u8];

        if not v11 then
            return;
        end;

        local table_find_ret = table.find(v11, u9);

        if table_find_ret then
            table.remove(v11, table_find_ret);
        end;

        if #v11 == 0 then
            u3[u8] = nil;
        end;
    end);
end;

function v1.CCFlash(p12: table) -- Line: 113
    -- upvalues: u2 (copy), Lighting (copy), TweenService (copy), trackTween (copy), Debris (copy)
    local v13 = p12.Duration or 0.2;
    local v14 = u2.ColorCorrection:Clone();
    v14.Brightness = p12.Brightness or 0;
    v14.Saturation = p12.Saturation or 0;
    v14.Contrast = p12.Contrast or 0;
    v14.TintColor = p12.Color or Color3.new(1, 1, 1);
    v14.Parent = Lighting;
    local v15 = TweenService:Create(v14, TweenInfo.new(v13, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Brightness = 0,
        Saturation = 0,
        Contrast = 0,
        TintColor = Color3.new(1, 1, 1)
    });
    trackTween(v14, v15);
    v15:Play();
    Debris:AddItem(v14, v13);

    return v14;
end;

function v1.PointLight(p16: table) -- Line: 141
    -- upvalues: u2 (copy), TweenService (copy), trackTween (copy), Debris (copy)
    assert(p16.Parent, "Parent is required");
    local v17 = p16.Duration or 1;
    local v18 = p16.InitialRange or 10;
    local v19 = p16.InitialBrightness or 2;
    local v20 = u2.PointLight:Clone();
    v20.Enabled = true;
    v20.Color = p16.Color or Color3.fromRGB(105, 195, 255);
    v20.Range = v18;
    v20.Brightness = v19;
    v20.Parent = p16.Parent;
    local v21 = TweenService:Create(v20, TweenInfo.new(v17, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Brightness = 0,
        Range = p16.EndRange or v18 * 1.5
    });
    trackTween(v20, v21);
    v21:Play();
    Debris:AddItem(v20, v17);

    return v20;
end;

function v1.Highlight(p22: table) -- Line: 171
    -- upvalues: u2 (copy), TweenService (copy), trackTween (copy), Debris (copy)
    assert(p22.Model, "BasePart or Model is required");
    local v23 = p22.Duration or 0.5;
    local v24 = p22.FadeDirection or "Out";
    local InitialFillTransparency = p22.InitialFillTransparency;

    if InitialFillTransparency == nil then
        InitialFillTransparency = p22.InitalFillTransparency;
    end;

    local v25 = InitialFillTransparency == nil and 0 or (InitialFillTransparency ~= InitialFillTransparency and 0 or ((InitialFillTransparency == (1 / 0) or InitialFillTransparency == (-1 / 0)) and 0 or InitialFillTransparency));
    local v26;

    if v24 == "In" then
        v26 = 1;
    else
        v26 = v25;
        v25 = 1;
    end;

    local v27 = u2.Highlight:Clone();
    v27.Adornee = p22.Model;
    v27.DepthMode = p22.DepthMode or Enum.HighlightDepthMode.Occluded;
    v27.FillColor = p22.FillColor or Color3.new(1, 1, 1);
    v27.OutlineColor = p22.OutlineColor or Color3.new(1, 1, 1);
    v27.FillTransparency = v26;
    v27.OutlineTransparency = v26;
    v27.Parent = p22.Model;
    local v28 = TweenService:Create(v27, TweenInfo.new(v23, Enum.EasingStyle.Sine, v24 == "In" and Enum.EasingDirection.In or Enum.EasingDirection.Out), {
        FillTransparency = v25,
        OutlineTransparency = v25
    });
    trackTween(v27, v28);
    v28:Play();
    Debris:AddItem(v27, v23);

    return v27;
end;

function v1.PulseHighlight(p29: table) -- Line: 222
    -- upvalues: u2 (copy), TweenService (copy), trackTween (copy), u3 (copy), Debris (copy)
    assert(p29.Model, "Model is required");
    local v30 = p29.PulseDuration or 0.5;
    local StartTransparency = p29.StartTransparency;
    local v31 = StartTransparency == nil and 0 or (StartTransparency ~= StartTransparency and 0 or ((StartTransparency == (1 / 0) or StartTransparency == (-1 / 0)) and 0 or StartTransparency));
    local EndTransparency = p29.EndTransparency;
    local v32 = EndTransparency == nil and 0 or (EndTransparency ~= EndTransparency and 0 or ((EndTransparency == (1 / 0) or EndTransparency == (-1 / 0)) and 0 or EndTransparency));
    local u33 = p29.RepeatCount or 0;
    local u34 = u2.Highlight:Clone();
    u34.Adornee = p29.Model;
    u34.DepthMode = p29.DepthMode or Enum.HighlightDepthMode.Occluded;
    u34.FillColor = p29.FillColor or Color3.new(1, 1, 1);
    u34.OutlineColor = p29.OutlineColor or Color3.new(1, 1, 1);
    u34.FillTransparency = v31;
    u34.OutlineTransparency = v31;
    u34.Parent = p29.Model;
    local u35 = TweenService:Create(u34, TweenInfo.new(v30, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        FillTransparency = v32,
        OutlineTransparency = v32
    });
    local u36 = TweenService:Create(u34, TweenInfo.new(v30, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
        FillTransparency = v31,
        OutlineTransparency = v31
    });
    trackTween(u34, u35);
    trackTween(u34, u36);
    local u37 = 0;

    local function pulse() -- Line: 255
        -- upvalues: u34 (copy), u3 (ref), u35 (copy), u36 (copy), u37 (ref), u33 (copy), pulse (copy), Debris (ref)
        if not u34.Parent then
            local v38 = u34;
            local v39 = u3[v38];

            if v39 then
                for _, v in v39 do
                    v:Cancel();
                end;

                u3[v38] = nil;
            end;

            return;
        end;

        u35:Play();
        u35.Completed:Wait();

        if not u34.Parent then
            local v40 = u34;
            local v41 = u3[v40];

            if v41 then
                for _, v in v41 do
                    v:Cancel();
                end;

                u3[v40] = nil;
            end;

            return;
        end;

        u36:Play();
        u36.Completed:Wait();
        u37 = u37 + 1;

        if u33 == 0 or u37 < u33 then
            task.spawn(pulse);

            return;
        end;

        Debris:AddItem(u34, 0);
    end;

    task.spawn(pulse);

    return u34;
end;

function v1.FlashHighlight(p42: table) -- Line: 285
    -- upvalues: u2 (copy), TweenService (copy), trackTween (copy), u3 (copy), Debris (copy)
    assert(p42.Model, "Model is required");
    local v43 = p42.FlashSpeed or 0.1;
    local u44 = p42.FlashDuration or 1;
    local StartTransparency = p42.StartTransparency;
    local v45 = StartTransparency == nil and 0 or (StartTransparency ~= StartTransparency and 0 or ((StartTransparency == (1 / 0) or StartTransparency == (-1 / 0)) and 0 or StartTransparency));
    local u46 = u2.Highlight:Clone();
    u46.Adornee = p42.Model;
    u46.DepthMode = p42.DepthMode or Enum.HighlightDepthMode.Occluded;
    u46.FillColor = p42.FillColor or Color3.new(1, 1, 1);
    u46.OutlineColor = p42.OutlineColor or Color3.new(1, 1, 1);
    u46.FillTransparency = v45;
    u46.OutlineTransparency = v45;
    u46.Parent = p42.Model;
    local u47 = TweenService:Create(u46, TweenInfo.new(v43 * 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FillTransparency = v45,
        OutlineTransparency = v45
    });
    local u48 = TweenService:Create(u46, TweenInfo.new(v43 * 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        FillTransparency = 1,
        OutlineTransparency = 1
    });
    trackTween(u46, u47);
    trackTween(u46, u48);
    local os_clock_ret = os.clock();

    local function flash() -- Line: 317
        -- upvalues: u46 (copy), os_clock_ret (copy), u44 (copy), u3 (ref), Debris (ref), u47 (copy), u48 (copy), flash (copy)
        if not u46.Parent or u44 <= os.clock() - os_clock_ret then
            local v49 = u46;
            local v50 = u3[v49];

            if v50 then
                for _, v in v50 do
                    v:Cancel();
                end;

                u3[v49] = nil;
            end;

            if u46.Parent then
                Debris:AddItem(u46, 0);
            end;

            return;
        end;

        u47:Play();
        u47.Completed:Wait();

        if u46.Parent then
            u48:Play();
            u48.Completed:Wait();
            task.spawn(flash);

            return;
        end;

        local v51 = u46;
        local v52 = u3[v51];

        if v52 then
            for _, v in v52 do
                v:Cancel();
            end;

            u3[v51] = nil;
        end;
    end;

    task.spawn(flash);
    Debris:AddItem(u46, u44 + 0.5);

    return u46;
end;

return v1;