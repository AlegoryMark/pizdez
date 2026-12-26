-- ModuleScript: Highlight
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Lighting/Highlight

-- Decompiled with Potassium's decompiler.

local u1 = {};
local TweenService = game:GetService("TweenService");
local Debris = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Debris"));

local function SanitizeNumber(p2: any, p3: number) -- Line: 6
    if type(p2) ~= "number" then
        return p3;
    end;

    if p2 ~= p2 then
        return p3;
    end;

    if p2 == (1 / 0) or p2 == (-1 / 0) then
        return p3;
    end;

    return p2;
end;

local function ClampNonNeg(p4: any, p5: number) -- Line: 13
    if type(p4) == "number" and p4 == p4 then
        if p4 ~= (1 / 0) and p4 ~= (-1 / 0) then
            p5 = p4;
        end;
    end;

    return p5 < 0 and 0 or p5;
end;

local function ReadColor(p6: any, p7) -- Line: 19
    if typeof(p6) == "Color3" then
        return p6;
    end;

    return p7;
end;

local function ReadDepth(p8, p9) -- Line: 24
    if typeof(p8) == "EnumItem" and p8.EnumType == Enum.HighlightDepthMode then
        return p8;
    end;

    return p9;
end;

local function ReadEasingStyle(p10, p11) -- Line: 31
    if typeof(p10) == "EnumItem" and p10.EnumType == Enum.EasingStyle then
        return p10;
    end;

    return p11;
end;

local function ReadEasingDirection(p12, p13) -- Line: 38
    if typeof(p12) == "EnumItem" and p12.EnumType == Enum.EasingDirection then
        return p12;
    end;

    return p13;
end;

local u14 = {};

local function Unregister(p15: userdata, p16: userdata) -- Line: 47
    -- upvalues: u14 (copy)
    local v17 = u14[p15];

    if not v17 then
        return;
    end;

    local table_find_ret = table.find(v17, p16);

    if not table_find_ret then
        return;
    end;

    table.remove(v17, table_find_ret);

    for i = #v17, 1, -1 do
        local v18;

        if v17[i].Parent == nil then
            table.remove(v17, i);
            v18 = i;
        else
            v18 = i;
        end;
    end;

    if #v17 == 0 then
        u14[p15] = nil;

        return;
    end;

    if table_find_ret == #v17 then
        v17[#v17].Enabled = true;
    end;
end;

local function Register(u19: userdata, u20: userdata) -- Line: 68
    -- upvalues: u14 (copy), Unregister (copy)
    local v21 = u14[u19];

    if not v21 then
        v21 = {};
        u14[u19] = v21;
    end;

    local v22 = v21[#v21];

    if v22 then
        v22.Enabled = false;
    end;

    table.insert(v21, u20);
    u20.AncestryChanged:Connect(function(p23, p24) -- Line: 79
        -- upvalues: Unregister (ref), u19 (copy), u20 (copy)
        if p24 == nil then
            Unregister(u19, u20);
        end;
    end);
end;

local function CreateBaseHighlight(p25: table) -- Line: 86
    -- upvalues: Register (copy)
    local Highlight = Instance.new("Highlight");
    Highlight.Adornee = p25.Model;
    local DepthMode = p25.DepthMode;
    local Occluded = Enum.HighlightDepthMode.Occluded;

    if typeof(DepthMode) == "EnumItem" and DepthMode.EnumType == Enum.HighlightDepthMode then
        Occluded = DepthMode;
    end;

    Highlight.DepthMode = Occluded;
    local FillColor = p25.FillColor;
    local Color3_new_ret = Color3.new(1, 1, 1);

    if typeof(FillColor) == "Color3" then
        Color3_new_ret = FillColor;
    end;

    Highlight.FillColor = Color3_new_ret;
    local OutlineColor = p25.OutlineColor;
    local Color3_new_ret2 = Color3.new(1, 1, 1);

    if typeof(OutlineColor) == "Color3" then
        Color3_new_ret2 = OutlineColor;
    end;

    Highlight.OutlineColor = Color3_new_ret2;
    Register(p25.Model, Highlight);

    return Highlight;
end;

function u1.Solid(p26: userdata) -- Line: 96
    -- upvalues: CreateBaseHighlight (copy), TweenService (copy), Debris (copy)
    local Model = p26.Model;

    if Model ~= nil and Model.Parent ~= nil then
        local Duration = p26.Duration;
        local v27 = type(Duration) ~= "number" and 0.5 or (Duration ~= Duration and 0.5 or ((Duration == (1 / 0) or Duration == (-1 / 0)) and 0.5 or Duration));
        local v28 = v27 < 0 and 0 or v27;
        local FadeDirection = p26.FadeDirection;
        local InitialFillTransparency = p26.InitialFillTransparency;
        local v29 = type(InitialFillTransparency) ~= "number" and 0 or (InitialFillTransparency ~= InitialFillTransparency and 0 or ((InitialFillTransparency == (1 / 0) or InitialFillTransparency == (-1 / 0)) and 0 or InitialFillTransparency));
        local v30, v31;

        if FadeDirection == "In" then
            v30 = Enum.EasingDirection.In;
            v31 = v29;
            v29 = 1;
        else
            v30 = Enum.EasingDirection.Out;
            v31 = 1;
        end;

        local v32 = CreateBaseHighlight(p26);
        v32.FillTransparency = v29;
        v32.OutlineTransparency = v29;
        v32.Parent = Model;
        TweenService:Create(v32, TweenInfo.new(v28, Enum.EasingStyle.Sine, v30), {
            FillTransparency = v31,
            OutlineTransparency = v31
        }):Play();
        Debris.AddItem(v32, v28);

        return v32;
    end;
end;

function u1.Pulse(p33: userdata) -- Line: 129
    -- upvalues: CreateBaseHighlight (copy), TweenService (copy)
    local Model = p33.Model;

    if Model ~= nil and Model.Parent ~= nil then
        local PulseDuration = p33.PulseDuration;
        local v34 = type(PulseDuration) ~= "number" and 0.5 or (PulseDuration ~= PulseDuration and 0.5 or ((PulseDuration == (1 / 0) or PulseDuration == (-1 / 0)) and 0.5 or PulseDuration));
        local v35 = v34 < 0 and 0 or v34;
        local u36 = v35 <= 0 and 0.5 or v35;
        local StartTransparency = p33.StartTransparency;
        local u37 = type(StartTransparency) ~= "number" and 0 or (StartTransparency ~= StartTransparency and 0 or ((StartTransparency == (1 / 0) or StartTransparency == (-1 / 0)) and 0 or StartTransparency));
        local EndTransparency = p33.EndTransparency;
        local u38 = type(EndTransparency) ~= "number" and 0 or (EndTransparency ~= EndTransparency and 0 or ((EndTransparency == (1 / 0) or EndTransparency == (-1 / 0)) and 0 or EndTransparency));
        local RepeatCount = p33.RepeatCount;
        local v39 = type(RepeatCount) ~= "number" and 0 or (RepeatCount ~= RepeatCount and 0 or ((RepeatCount == (1 / 0) or RepeatCount == (-1 / 0)) and 0 or RepeatCount));
        local math_floor_ret = math.floor(v39 < 0 and 0 or v39);
        local u40 = CreateBaseHighlight(p33);
        u40.FillTransparency = u37;
        u40.OutlineTransparency = u37;
        u40.Parent = Model;
        task.spawn(function() -- Line: 144
            -- upvalues: u36 (ref), u40 (copy), TweenService (ref), u38 (copy), u37 (copy), math_floor_ret (copy)
            local TweenInfo_new_ret = TweenInfo.new(u36, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(u36, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
            local v41 = 0;

            while u40.Parent ~= nil do
                local v42 = TweenService:Create(u40, TweenInfo_new_ret, {
                    FillTransparency = u38,
                    OutlineTransparency = u38
                });
                v42:Play();
                v42.Completed:Wait();

                if u40.Parent == nil then
                    break;
                end;

                local v43 = TweenService:Create(u40, TweenInfo_new_ret2, {
                    FillTransparency = u37,
                    OutlineTransparency = u37
                });
                v43:Play();
                v43.Completed:Wait();

                if u40.Parent == nil then
                    break;
                end;

                v41 = v41 + 1;

                if math_floor_ret ~= 0 and math_floor_ret <= v41 then
                    u40:Destroy();

                    return;
                end;
            end;
        end);

        return u40;
    end;
end;

function u1.Flash(p44: userdata) -- Line: 176
    -- upvalues: CreateBaseHighlight (copy), TweenService (copy), Debris (copy)
    local Model = p44.Model;

    if Model ~= nil and Model.Parent ~= nil then
        local FlashSpeed = p44.FlashSpeed;
        local v45 = type(FlashSpeed) ~= "number" and 0.1 or (FlashSpeed ~= FlashSpeed and 0.1 or ((FlashSpeed == (1 / 0) or FlashSpeed == (-1 / 0)) and 0.1 or FlashSpeed));
        local v46 = v45 < 0 and 0 or v45;
        local FlashDuration = p44.FlashDuration;
        local v47 = type(FlashDuration) ~= "number" and 1 or (FlashDuration ~= FlashDuration and 1 or ((FlashDuration == (1 / 0) or FlashDuration == (-1 / 0)) and 1 or FlashDuration));
        local u48 = v47 < 0 and 0 or v47;
        local StartTransparency = p44.StartTransparency;
        local u49 = type(StartTransparency) ~= "number" and 0 or (StartTransparency ~= StartTransparency and 0 or ((StartTransparency == (1 / 0) or StartTransparency == (-1 / 0)) and 0 or StartTransparency));
        local u50 = CreateBaseHighlight(p44);
        u50.FillTransparency = u49;
        u50.OutlineTransparency = u49;
        u50.Parent = Model;
        local u51 = (v46 <= 0 and 0.1 or v46) * 0.5;
        local os_clock_ret = os.clock();
        task.spawn(function() -- Line: 191
            -- upvalues: u51 (copy), u50 (copy), os_clock_ret (copy), u48 (copy), TweenService (ref), u49 (copy)
            local TweenInfo_new_ret = TweenInfo.new(u51, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(u51, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

            while u50.Parent ~= nil and u48 > os.clock() - os_clock_ret do
                local v52 = TweenService:Create(u50, TweenInfo_new_ret, {
                    FillTransparency = u49,
                    OutlineTransparency = u49
                });
                v52:Play();
                v52.Completed:Wait();

                if u50.Parent == nil then
                    break;
                end;

                local v53 = TweenService:Create(u50, TweenInfo_new_ret2, {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                });
                v53:Play();
                v53.Completed:Wait();

                if u50.Parent == nil then
                    break;
                end;
            end;

            if u50.Parent ~= nil then
                u50:Destroy();
            end;
        end);
        Debris.AddItem(u50, u48 + 0.5);

        return u50;
    end;
end;

function u1.Sequence(p54: userdata) -- Line: 221
    -- upvalues: CreateBaseHighlight (copy), TweenService (copy)
    local Model = p54.Model;

    if Model == nil or Model.Parent == nil then
        return;
    end;

    if type(p54.Keyframes) == "table" and #p54.Keyframes ~= 0 then
        local table_clone_ret = table.clone(p54.Keyframes);
        table.sort(table_clone_ret, function(p55, p56) -- Line: 227
            local Time = p55.Time;
            local v57 = type(Time) ~= "number" and 0 or (Time ~= Time and 0 or ((Time == (1 / 0) or Time == (-1 / 0)) and 0 or Time));
            local Time2 = p56.Time;

            return v57 < (type(Time2) ~= "number" and 0 or (Time2 ~= Time2 and 0 or ((Time2 == (1 / 0) or Time2 == (-1 / 0)) and 0 or Time2)));
        end);
        local EasingStyle = p54.EasingStyle;
        local Sine = Enum.EasingStyle.Sine;

        if typeof(EasingStyle) == "EnumItem" and EasingStyle.EnumType == Enum.EasingStyle then
            Sine = EasingStyle;
        end;

        local EasingDirection = p54.EasingDirection;
        local InOut = Enum.EasingDirection.InOut;

        if typeof(EasingDirection) == "EnumItem" and EasingDirection.EnumType == Enum.EasingDirection then
            InOut = EasingDirection;
        end;

        local RepeatCount = p54.RepeatCount;
        local v58 = type(RepeatCount) ~= "number" and 1 or (RepeatCount ~= RepeatCount and 1 or ((RepeatCount == (1 / 0) or RepeatCount == (-1 / 0)) and 1 or RepeatCount));
        local math_floor_ret = math.floor(v58 < 0 and 0 or v58);
        local u59 = p54.HoldLast == true;
        local v60 = table_clone_ret[1];
        local u61 = CreateBaseHighlight(p54);
        local FillColor = v60.FillColor;
        local FillColor2 = u61.FillColor;

        if typeof(FillColor) == "Color3" then
            FillColor2 = FillColor;
        end;

        u61.FillColor = FillColor2;
        local OutlineColor = v60.OutlineColor;
        local OutlineColor2 = u61.OutlineColor;

        if typeof(OutlineColor) == "Color3" then
            OutlineColor2 = OutlineColor;
        end;

        u61.OutlineColor = OutlineColor2;
        local FillTransparency = v60.FillTransparency;
        u61.FillTransparency = type(FillTransparency) ~= "number" and 0 or (FillTransparency ~= FillTransparency and 0 or ((FillTransparency == (1 / 0) or FillTransparency == (-1 / 0)) and 0 or FillTransparency));
        local OutlineTransparency = v60.OutlineTransparency;
        u61.OutlineTransparency = type(OutlineTransparency) ~= "number" and 0 or (OutlineTransparency ~= OutlineTransparency and 0 or ((OutlineTransparency == (1 / 0) or OutlineTransparency == (-1 / 0)) and 0 or OutlineTransparency));
        u61.Parent = Model;
        task.spawn(function() -- Line: 244
            -- upvalues: u61 (copy), math_floor_ret (copy), table_clone_ret (copy), Sine (copy), InOut (copy), TweenService (ref), u59 (copy)
            local v62 = 0;

            while u61.Parent ~= nil and (math_floor_ret == 0 or v62 < math_floor_ret) do
                for i = 2, #table_clone_ret do
                    if u61.Parent == nil or u61:GetAttribute("Pause") then
                        return;
                    end;

                    local v63 = table_clone_ret[i - 1];
                    local v64 = table_clone_ret[i];
                    local Time = v64.Time;
                    local v65 = type(Time) ~= "number" and 0 or (Time ~= Time and 0 or ((Time == (1 / 0) or Time == (-1 / 0)) and 0 or Time));
                    local Time2 = v63.Time;
                    local v66 = type(Time2) ~= "number" and 0 or (Time2 ~= Time2 and 0 or ((Time2 == (1 / 0) or Time2 == (-1 / 0)) and 0 or Time2));
                    local math_max_ret = math.max(v65 - v66, 0);
                    local v67;

                    if math_max_ret <= 0 then
                        if v64.FillColor then
                            u61.FillColor = v64.FillColor;
                        end;

                        if v64.OutlineColor then
                            u61.OutlineColor = v64.OutlineColor;
                        end;

                        if v64.FillTransparency then
                            local FillTransparency2 = v64.FillTransparency;
                            u61.FillTransparency = type(FillTransparency2) ~= "number" and 0 or (FillTransparency2 ~= FillTransparency2 and 0 or ((FillTransparency2 == (1 / 0) or FillTransparency2 == (-1 / 0)) and 0 or FillTransparency2));
                        end;

                        if v64.OutlineTransparency then
                            local OutlineTransparency2 = v64.OutlineTransparency;
                            u61.OutlineTransparency = type(OutlineTransparency2) ~= "number" and 0 or (OutlineTransparency2 ~= OutlineTransparency2 and 0 or ((OutlineTransparency2 == (1 / 0) or OutlineTransparency2 == (-1 / 0)) and 0 or OutlineTransparency2));
                            v67 = i;
                        else
                            v67 = i;
                        end;
                    else
                        local v68 = {};
                        local v69 = {};

                        if v64.FillColor then
                            v68.FillColor = v64.FillColor;
                        end;

                        if v64.FillTransparency then
                            local FillTransparency2 = v64.FillTransparency;
                            v68.FillTransparency = type(FillTransparency2) ~= "number" and 0 or (FillTransparency2 ~= FillTransparency2 and 0 or ((FillTransparency2 == (1 / 0) or FillTransparency2 == (-1 / 0)) and 0 or FillTransparency2));
                        end;

                        if v64.OutlineColor then
                            v69.OutlineColor = v64.OutlineColor;
                        end;

                        if v64.OutlineTransparency then
                            local OutlineTransparency2 = v64.OutlineTransparency;
                            v69.OutlineTransparency = type(OutlineTransparency2) ~= "number" and 0 or (OutlineTransparency2 ~= OutlineTransparency2 and 0 or ((OutlineTransparency2 == (1 / 0) or OutlineTransparency2 == (-1 / 0)) and 0 or OutlineTransparency2));
                        end;

                        local FillEasingStyle = v64.FillEasingStyle;
                        local v70 = Sine;

                        if typeof(FillEasingStyle) == "EnumItem" and FillEasingStyle.EnumType == Enum.EasingStyle then
                            v70 = FillEasingStyle;
                        end;

                        local FillEasingDirection = v64.FillEasingDirection;
                        local v71 = InOut;

                        if typeof(FillEasingDirection) == "EnumItem" and FillEasingDirection.EnumType == Enum.EasingDirection then
                            v71 = FillEasingDirection;
                        end;

                        local OutlineEasingStyle = v64.OutlineEasingStyle;
                        local v72 = Sine;

                        if typeof(OutlineEasingStyle) == "EnumItem" and OutlineEasingStyle.EnumType == Enum.EasingStyle then
                            v72 = OutlineEasingStyle;
                        end;

                        local OutlineEasingDirection = v64.OutlineEasingDirection;
                        local v73 = InOut;

                        if typeof(OutlineEasingDirection) == "EnumItem" and OutlineEasingDirection.EnumType == Enum.EasingDirection then
                            v73 = OutlineEasingDirection;
                        end;

                        if next(v68) then
                            TweenService:Create(u61, TweenInfo.new(math_max_ret, v70, v71), v68):Play();
                        end;

                        if next(v69) then
                            TweenService:Create(u61, TweenInfo.new(math_max_ret, v72, v73), v69):Play();
                        end;

                        task.wait(math_max_ret * (1 / (u61:GetAttribute("Speed") or 1)));
                        v67 = i;
                    end;
                end;

                v62 = v62 + 1;
            end;

            if u61.Parent ~= nil and not (u59 or u61:GetAttribute("Pause")) then
                u61:Destroy();
            end;
        end);

        return u61;
    end;
end;

function u1.Strobe(p74: userdata) -- Line: 290
    -- upvalues: u1 (copy)
    local Model = p74.Model;

    if Model ~= nil and Model.Parent ~= nil then
        local Colors = p74.Colors;
        local FillColors = p74.FillColors;
        local OutlineColors = p74.OutlineColors;

        if type(Colors) ~= "table" or #Colors == 0 then
            Colors = nil;
        end;

        if type(FillColors) ~= "table" or #FillColors == 0 then
            FillColors = Colors or { Color3.new(1, 1, 1) };
        end;

        if type(OutlineColors) ~= "table" or #OutlineColors == 0 then
            OutlineColors = Colors or FillColors;
        end;

        local Duration = p74.Duration;
        local v75 = type(Duration) ~= "number" and 1 or (Duration ~= Duration and 1 or ((Duration == (1 / 0) or Duration == (-1 / 0)) and 1 or Duration));
        local math_max_ret = math.max(v75, 0.01);
        local Flashes = p74.Flashes;
        local v76 = math.max(#FillColors, #OutlineColors) * 2;

        if type(Flashes) == "number" and Flashes == Flashes then
            if Flashes ~= (1 / 0) and Flashes ~= (-1 / 0) then
                v76 = Flashes;
            end;
        end;

        local math_max_ret2 = math.max(v76, 1);
        local math_floor_ret = math.floor(math_max_ret2);
        local FillTransparency = p74.FillTransparency;
        local v77 = type(FillTransparency) ~= "number" and 0 or (FillTransparency ~= FillTransparency and 0 or ((FillTransparency == (1 / 0) or FillTransparency == (-1 / 0)) and 0 or FillTransparency));
        local OutlineTransparency = p74.OutlineTransparency;
        local v78 = type(OutlineTransparency) ~= "number" and 0 or (OutlineTransparency ~= OutlineTransparency and 0 or ((OutlineTransparency == (1 / 0) or OutlineTransparency == (-1 / 0)) and 0 or OutlineTransparency));
        local FillLowTransparency = p74.FillLowTransparency;

        if type(FillLowTransparency) == "number" and FillLowTransparency == FillLowTransparency then
            if FillLowTransparency == (1 / 0) or FillLowTransparency == (-1 / 0) then
                FillLowTransparency = v77;
            end;
        else
            FillLowTransparency = v77;
        end;

        local OutlineLowTransparency = p74.OutlineLowTransparency;

        if type(OutlineLowTransparency) == "number" and OutlineLowTransparency == OutlineLowTransparency then
            if OutlineLowTransparency == (1 / 0) or OutlineLowTransparency == (-1 / 0) then
                OutlineLowTransparency = v78;
            end;
        else
            OutlineLowTransparency = v78;
        end;

        local v79 = math_max_ret / math_floor_ret;
        local v80 = {};

        for i = 0, math_floor_ret do
            local v81 = i % 2 == 0;
            local v82 = {
                Time = i * v79,
                FillColor = FillColors[i % #FillColors + 1],
                OutlineColor = OutlineColors[i % #OutlineColors + 1]
            };
            local v83;

            if v81 then
                v83 = v77;
            else
                v83 = FillLowTransparency;
            end;

            v82.FillTransparency = v83;
            local v84;

            if v81 then
                v84 = v78;
            else
                v84 = OutlineLowTransparency;
            end;

            v82.OutlineTransparency = v84;
            v80[i + 1] = v82;
            local _ = i;
        end;

        local Sequence = u1.Sequence;
        local v85 = {
            Model = Model,
            Keyframes = v80
        };
        local DepthMode = p74.DepthMode;
        local Occluded = Enum.HighlightDepthMode.Occluded;

        if typeof(DepthMode) == "EnumItem" and DepthMode.EnumType == Enum.HighlightDepthMode then
            Occluded = DepthMode;
        end;

        v85.DepthMode = Occluded;
        local EasingStyle = p74.EasingStyle;
        local Sine = Enum.EasingStyle.Sine;

        if typeof(EasingStyle) == "EnumItem" and EasingStyle.EnumType == Enum.EasingStyle then
            Sine = EasingStyle;
        end;

        v85.EasingStyle = Sine;
        local EasingDirection = p74.EasingDirection;
        local InOut = Enum.EasingDirection.InOut;

        if typeof(EasingDirection) == "EnumItem" and EasingDirection.EnumType == Enum.EasingDirection then
            InOut = EasingDirection;
        end;

        v85.EasingDirection = InOut;
        local RepeatCount = p74.RepeatCount;
        v85.RepeatCount = type(RepeatCount) ~= "number" and 1 or (RepeatCount ~= RepeatCount and 1 or ((RepeatCount == (1 / 0) or RepeatCount == (-1 / 0)) and 1 or RepeatCount));

        return Sequence(v85);
    end;
end;

return u1;