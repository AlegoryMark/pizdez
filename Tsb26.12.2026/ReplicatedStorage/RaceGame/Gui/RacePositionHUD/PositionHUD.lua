-- ModuleScript: PositionHUD
-- Path: ReplicatedStorage/RaceGame/Gui/RacePositionHUD/PositionHUD

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
game:GetService("UserInputService");
local v1 = {};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_new_ret2 = Color3.new(0, 0, 0);
local u2 = {
    ["0"] = 538,
    ["1"] = 355,
    ["2"] = 461,
    ["3"] = 433,
    ["4"] = 475,
    ["5"] = 438,
    ["6"] = 477,
    ["7"] = 402,
    ["8"] = 473,
    ["9"] = 477,
    s = 379,
    t = 257,
    n = 509,
    d = 484,
    r = 333,
    h = 509,
    ["/"] = 297
};
local u3 = {
    A_1 = { 518, 0, 232, 272, 31, 69, 116, 136 },
    A_2 = { 254, 0, 258, 280, 29, 65, 129, 140 },
    A_3 = { 0, 0, 250, 314, 27, 65, 125, 157 },
    A_nd = { 332, 316, 182, 122, 9, 7, 91, 61 },
    A_rd = { 522, 316, 156, 122, 9, 7, 78, 61 },
    A_st = { 684, 316, 134, 106, 7, 16, 67, 53 },
    Ng26_1 = { 227, 316, 103, 122, -16, 14, 206, 243 },
    Ng26_2 = { 112, 316, 113, 124, -21, 11, 226, 247 },
    Ng26_3 = { 0, 316, 110, 130, -20, 11, 220, 260 },
    Ns10_1 = { 370, 554, 72, 85, 16, 51, 143, 169 },
    Ns10_2 = { 217, 554, 80, 86, 12, 48, 159, 172 },
    Ns10_3 = { 625, 448, 77, 94, 12, 48, 154, 187 },
    Ns7_0 = { 444, 554, 75, 80, 34, 56, 149, 159 },
    Ns7_1 = { 651, 554, 65, 77, 22, 59, 130, 153 },
    Ns7_2 = { 521, 554, 73, 79, 19, 55, 145, 157 },
    Ns7_3 = { 71, 554, 70, 87, 19, 55, 140, 173 },
    Ns7_4 = { 143, 554, 72, 87, 20, 55, 144, 174 },
    Ns7_5 = { 937, 448, 70, 88, 26, 52, 139, 176 },
    Ns7_6 = { 0, 554, 69, 88, 34, 39, 137, 176 },
    Ns7_7 = { 786, 448, 76, 89, 19, 55, 151, 178 },
    Ns7_8 = { 864, 448, 71, 89, 30, 39, 142, 177 },
    Ns7_9 = { 299, 554, 69, 86, 32, 56, 137, 172 },
    Nw14_0 = { 442, 448, 91, 97, 17, 39, 182, 193 },
    Nw14_1 = { 704, 448, 80, 94, 8, 42, 159, 187 },
    Nw14_2 = { 535, 448, 88, 95, 5, 39, 175, 190 },
    Nw14_3 = { 179, 448, 86, 103, 3, 39, 171, 205 },
    Nw14_4 = { 267, 448, 87, 103, 5, 40, 173, 206 },
    Nw14_5 = { 918, 316, 85, 104, 10, 37, 170, 207 },
    Nw14_6 = { 0, 448, 85, 104, 17, 23, 170, 208 },
    Nw14_7 = { 87, 448, 90, 104, 5, 40, 180, 208 },
    Nw14_8 = { 828, 316, 88, 105, 13, 22, 175, 210 },
    Nw14_9 = { 356, 448, 84, 102, 17, 39, 168, 204 },
    Ss4_nd = { 914, 554, 101, 72, 4, 2, 101, 72 },
    Ss4_rd = { 0, 644, 88, 72, 4, 2, 88, 72 },
    Ss4_st = { 649, 644, 77, 63, 2, 11, 77, 63 },
    Ss4_th = { 90, 644, 75, 71, 7, 2, 75, 71 },
    Ss5_nd = { 718, 554, 103, 73, 3, 1, 103, 73 },
    Ss5_rd = { 823, 554, 89, 73, 3, 1, 89, 73 },
    Ss5_st = { 569, 644, 78, 65, 2, 10, 78, 65 },
    Sw9_nd = { 899, 644, 60, 47, -5, -9, 120, 93 },
    Sw9_rd = { 961, 644, 53, 47, -5, -9, 106, 93 },
    Sw9_st = { 50, 718, 48, 41, -7, 2, 95, 82 },
    Sw9_th = { 0, 718, 48, 46, -3, -8, 95, 92 },
    Ts3_0 = { 728, 644, 58, 62, -1, 14, 58, 62 },
    Ts3_1 = { 847, 644, 50, 60, -5, 15, 50, 60 },
    Ts3_2 = { 788, 644, 57, 61, -7, 14, 57, 61 },
    Ts3_3 = { 456, 644, 55, 67, -7, 14, 55, 67 },
    Ts3_4 = { 286, 644, 56, 68, -6, 14, 56, 68 },
    Ts3_5 = { 344, 644, 54, 68, -4, 13, 54, 68 },
    Ts3_6 = { 400, 644, 54, 68, -1, 8, 54, 68 },
    Ts3_7 = { 167, 644, 59, 69, -7, 14, 59, 69 },
    Ts3_8 = { 228, 644, 56, 69, -3, 8, 56, 69 },
    Ts3_9 = { 513, 644, 54, 67, -2, 14, 54, 67 },
    Ts3_slash = { 596, 554, 53, 78, -6, 1, 53, 78 },
    flash = { 756, 0, 190, 190, 0, 0, 380, 380 }
};
local u4 = { 0.2, 0.3, 0.44, 0.54, 0.57, 0.66, 0.78, 0.9 };
local u5 = { 0.15, 0.3, 0.45, 0.56, 0.6, 0.7, 0.82, 0.95 };
local u6 = { {
        glow = "#ffd25a",
        glowOpacity = 0.7,
        dark = "#3a2000",
        darkStroke = "#2a1400",
        outline = "#fff8d2",
        outlineOpacity = 0.9,
        extrude = { "#7a4600", "#5a3200", "#2a1400" },
        grad = { "#fffbe0", "#ffe27a", "#f5b324", "#a86200", "#fff3b0", "#ffd04a", "#d98f00", "#7a4300" }
    }, {
        glow = "#e8f0ff",
        glowOpacity = 0.6,
        dark = "#20262d",
        darkStroke = "#15191e",
        outline = "#ffffff",
        outlineOpacity = 0.9,
        extrude = { "#5a636d", "#3a4149", "#15191e" },
        grad = { "#ffffff", "#eef1f5", "#b9c1ca", "#5f6872", "#ffffff", "#d6dce3", "#98a1ab", "#48505a" }
    }, {
        glow = "#ffad72",
        glowOpacity = 0.6,
        dark = "#2e1306",
        darkStroke = "#220d03",
        outline = "#ffe4c8",
        outlineOpacity = 0.85,
        extrude = { "#74361a", "#4f230f", "#220d03" },
        grad = { "#ffe6cc", "#f2b17a", "#c8743a", "#7a3510", "#ffd9b3", "#e09a62", "#a9592a", "#5a2508" }
    } };

local function cubicBezier(u7, u8, u9, u10) -- Line: 64
    local function bx(p11) -- Line: 65
        -- upvalues: u7 (copy), u9 (copy)
        local v12 = 1 - p11;

        return 3 * v12 * v12 * p11 * u7 + 3 * v12 * p11 * p11 * u9 + p11 * p11 * p11;
    end;

    local function by(p13) -- Line: 69
        -- upvalues: u8 (copy), u10 (copy)
        local v14 = 1 - p13;

        return 3 * v14 * v14 * p13 * u8 + 3 * v14 * p13 * p13 * u10 + p13 * p13 * p13;
    end;

    return function(p15) -- Line: 73
        -- upvalues: u7 (copy), u9 (copy), u8 (copy), u10 (copy)
        if p15 <= 0 then
            return 0;
        end;

        if p15 >= 1 then
            return 1;
        end;

        local v16 = 0;
        local v17 = 1;

        for i = 1, 24 do
            local v18 = (v16 + v17) * 0.5;
            local v19 = 1 - v18;
            local v20;

            if 3 * v19 * v19 * v18 * u7 + 3 * v19 * v18 * v18 * u9 + v18 * v18 * v18 < p15 then
                v16 = v18;
                v20 = i;
            else
                v17 = v18;
                v20 = i;
            end;
        end;

        local v21 = (v16 + v17) * 0.5;
        local v22 = 1 - v21;

        return 3 * v22 * v22 * v21 * u8 + 3 * v22 * v21 * v21 * u10 + v21 * v21 * v21;
    end;
end;

local u23 = cubicBezier(0, 0, 0.58, 1);
local u24 = cubicBezier(0.42, 0, 0.58, 1);
local u25 = cubicBezier(0.5, 0, 0.9, 0.6);
local u26 = cubicBezier(0.2, 0.8, 0.3, 1);
local u27 = cubicBezier(0.45, 0, 0.6, 1);
local u28 = cubicBezier(0.6, 0, 0.95, 0.5);

local function sample(p29, p30) -- Line: 92
    if p30 <= p29[1][1] then
        return p29[1][2];
    end;

    for i = 1, #p29 - 1 do
        local v31 = p29[i];
        local v32 = p29[i + 1];

        if p30 <= v32[1] then
            local v33 = v32[1] - v31[1];
            local v34 = v33 > 0 and ((p30 - v31[1]) / v33 or 1) or 1;
            local v35 = v31[2];
            local v36 = v32[2] - v31[2];

            if v31[3] then
                v34 = v31[3](v34) or v34;
            end;

            return v35 + v36 * v34;
        end;

        local _ = i;
    end;

    return p29[#p29][2];
end;

local function round(p37) -- Line: 105
    return math.floor(p37 + 0.5);
end;

local function advance(p38, p39) -- Line: 109
    -- upvalues: u2 (copy)
    local v40 = 0;

    for i = 1, #p38 do
        v40 = v40 + (u2[p38:sub(i, i)] or 500);
        local _ = i;
    end;

    return v40 * p39 / 1000;
end;

local function ordinal(p41) -- Line: 117
    local v42 = p41 % 100;

    if v42 >= 11 and v42 <= 13 then
        return "th";
    end;

    local v43 = p41 % 10;

    return v43 == 1 and "st" or (v43 == 2 and "nd" or (v43 == 3 and "rd" or "th"));
end;

local Color3_fromHex = Color3.fromHex;

local function fillSequence(p44, p45, p46, p47) -- Line: 127
    -- upvalues: Color3_fromHex (copy)
    local v48 = (p46 * 0.06975647374412523 + p47 * 0.9975640502598242) / math.min(p46 / 0.06975647374412523, p47 / 0.9975640502598242);
    local v49 = { ColorSequenceKeypoint.new(0, Color3_fromHex(p44[1])) };

    for i, v in ipairs(p45) do
        local ColorSequenceKeypoint_new = ColorSequenceKeypoint.new;
        local math_clamp_ret = math.clamp(0.5 + (v - 0.5) * v48, 0.001, 0.999);
        table.insert(v49, ColorSequenceKeypoint_new(math_clamp_ret, Color3_fromHex(p44[i])));
    end;

    table.insert(v49, ColorSequenceKeypoint.new(1, Color3_fromHex(p44[#p44])));

    return ColorSequence.new(v49);
end;

local function shineSetup(p50, p51, p52) -- Line: 138
    local v53 = 2.5 * p51 * 0.9396926207859084 + p52 * 0.3420201433256687;
    local v54 = 0.1 * v53 / math.min(p51 / 0.9396926207859084, p52 / 0.3420201433256687);
    p50.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5 - v54, 1),
        NumberSequenceKeypoint.new(0.5, 0.05),
        NumberSequenceKeypoint.new(0.5 + v54, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    local v55 = 0.02 * v53 / (p51 * 0.9396926207859084);
    p50.Offset = Vector2.new(-0.75 - v55, 0);

    return v55;
end;

local u56 = {
    sunOp = 0,
    sunScale = 1,
    raysRot = 0,
    numScale = 1,
    numRot = 0,
    numAlpha = 1,
    numDy = 0,
    whiteOp = 0,
    flashOp = 0,
    flashScale = 1,
    echoAlpha = 0,
    echoScale = 1
};

local function bind(p57) -- Line: 158
    -- upvalues: u56 (copy)
    local HUD = p57:WaitForChild("HUD");
    local NumWrap = HUD.NumWrap;
    local Num = NumWrap.Num;
    local NumGrid = Num.NumGrid;
    local SufGrid = Num.SufGrid;
    local TotalWrap = HUD.TotalWrap;

    return {
        shineOn = false,
        shineCorrN = 0,
        shineCorrS = 0,
        gui = p57,
        hud = HUD,
        numWrap = NumWrap,
        num = Num,
        numGrid = NumGrid,
        sufGrid = SufGrid,
        totalWrap = TotalWrap,
        band = HUD.Band,
        bandGrad = HUD.Band.Fill.UIGradient,
        sunScale = NumWrap.Sun.Scale,
        rays = NumWrap.Sun.Rays,
        numScale = Num.Scale,
        flash = NumWrap.Flash,
        flashScale = NumWrap.Flash.Scale,
        N = {
            art = NumGrid.Art,
            glow = NumGrid.Glow.D1,
            shadow = { NumGrid.Shadow.D1, NumGrid.Shadow.D2 },
            ex = { NumGrid.Ex3, NumGrid.Ex6, NumGrid.Ex9 },
            dark = NumGrid.Dark,
            fill = NumGrid.Fill,
            outline = NumGrid.Outline,
            shine = NumGrid.Shine,
            whiteGlow = { NumGrid.WhiteGlow.D1, NumGrid.WhiteGlow.D2 },
            white = NumGrid.White
        },
        S = {
            art = SufGrid.Art,
            shadow = SufGrid.Shadow.D1,
            ex = { SufGrid.Ex2, SufGrid.Ex4 },
            dark = SufGrid.Dark,
            fill = SufGrid.Fill,
            outline = SufGrid.Outline,
            shine = SufGrid.Shine,
            whiteGlow = SufGrid.WhiteGlow.D1,
            white = SufGrid.White
        },
        T = {
            shadow = { TotalWrap.Shadow.D1, TotalWrap.Shadow.D2, TotalWrap.Shadow.D3 },
            slash = TotalWrap.Slash,
            total = TotalWrap.Total
        },
        fades = {},
        state = table.clone(u56)
    };
end;

local function fade(p58, p59, p60, p61, p62) -- Line: 193
    table.insert(p58.fades, {
        p59,
        p60,
        p61,
        p62
    });
end;

local function setCell(p63, p64, p65, p66, p67) -- Line: 197
    -- upvalues: u3 (copy)
    local v68 = u3[p64];

    if not v68 then
        p63.Visible = false;

        return false;
    end;

    p63.Visible = true;
    p63.ImageRectOffset = Vector2.new(v68[1], v68[2]);
    p63.ImageRectSize = Vector2.new(v68[3], v68[4]);
    p63.Position = UDim2.fromOffset(math.floor(p65 + v68[5] + 0.5), (math.floor(p66 + v68[6] + 0.5)));
    p63.Size = UDim2.fromOffset(v68[7], v68[8]);
    p63.ImageColor3 = p67;

    return true;
end;

local function setGlyphCells(p69, p70, p71, p72, p73, p74, p75, p76, p77, p78) -- Line: 212
    -- upvalues: setCell (copy), u2 (copy)
    for i, v in ipairs(p69) do
        local v79 = p70:sub(i, i);

        if v79 == "" or not setCell(v, p71 .. (v79 == "/" and "slash" or v79), p72, p73, p75) then
            v.Visible = false;
        else
            if p77 then
                table.insert(p77.fades, {
                    v,
                    "ImageTransparency",
                    1 - p76,
                    p78
                });
            else
                v.ImageTransparency = 1 - p76;
            end;

            p72 = p72 + (u2[v79] or 500) * p74 / 1000;
        end;
    end;
end;

local function layoutBand(p80, p81) -- Line: 230
    local v82 = p81 - 84;
    local math_floor_ret = math.floor(v82 + 24 + 0.5);
    p80.band.Size = UDim2.fromOffset(math_floor_ret, 92);
    local u83 = v82 * 0.9702957262759965 / math.min(math_floor_ret / 0.9702957262759965, 1240.0696483316246);

    local function u(p84) -- Line: 236
        -- upvalues: u83 (copy)
        return math.clamp(0.5 + (p84 - 0.5) * u83, 0.001, 0.999);
    end;

    p80.bandGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(math.clamp(0.5 + -0.5 * u83, 0.001, 0.999), 1),
        NumberSequenceKeypoint.new(math.clamp(0.5 + -0.33999999999999997 * u83, 0.001, 0.999), 0.2),
        NumberSequenceKeypoint.new(math.clamp(0.5 + 0.07999999999999996 * u83, 0.001, 0.999), 0.38),
        NumberSequenceKeypoint.new(math.clamp(0.5 + 0.5 * u83, 0.001, 0.999), 1),
        NumberSequenceKeypoint.new(1, 1)
    });
end;

local function applyState(p85) -- Line: 249
    local state = p85.state;
    p85.rays.ImageTransparency = 1 - state.sunOp;
    p85.sunScale.Scale = state.sunScale;
    p85.rays.Rotation = state.raysRot;
    p85.numScale.Scale = state.numScale;
    p85.num.Rotation = state.numRot;
    p85.num.Position = UDim2.fromScale(0.5, 0.6 + state.numDy / 253);
    p85.flash.ImageTransparency = 1 - state.flashOp;
    p85.flashScale.Scale = state.flashScale;
    local echo = p85.echo;

    if echo then
        echo.frame.Visible = state.echoAlpha > 0;
        echo.scale.Scale = state.echoScale;

        for _, v in echo.fades do
            v[1][v[2]] = 1 - (1 - v[3]) * state.echoAlpha;
        end;
    end;

    local numAlpha = state.numAlpha;
    local whiteOp = state.whiteOp;

    for _, v in ipairs(p85.fades) do
        local v86;

        if v[4] then
            v86 = numAlpha * whiteOp;
        else
            v86 = numAlpha;
        end;

        v[1][v[2]] = 1 - (1 - v[3]) * v86;
    end;
end;

local function layout(p87, p88, p89) -- Line: 275
    -- upvalues: u6 (copy), advance (copy), u2 (copy), layoutBand (copy), u3 (copy), setCell (copy), Color3_fromHex (copy), setGlyphCells (copy), Color3_new_ret2 (copy), fillSequence (copy), u4 (copy), Color3_new_ret (copy), shineSetup (copy), u5 (copy), applyState (copy)
    local gui = p87.gui;
    local N = p87.N;
    local S = p87.S;
    local T = p87.T;
    local v90 = u6[p88];
    local v91 = tostring(p88);
    local v92 = p88 % 100;
    local v93;

    if v92 >= 11 and v92 <= 13 then
        v93 = "th";
    else
        local v94 = p88 % 10;
        v93 = v94 == 1 and "st" or (v94 == 2 and "nd" or (v94 == 3 and "rd" or "th"));
    end;

    local v95 = tostring(p89);
    table.clear(p87.fades);
    local v96 = advance(v91, 230) + 64.4;
    local v97 = advance(v93, 78) + 21.840000000000003;
    local v98 = v96 + v97 - 46;
    local v99 = (0 + (u2[("/"):sub(1, 1)] or 500)) * 84 / 1000;
    local v100 = advance(v95, 84);
    local v101 = v99 + 6 + v100;
    local v102 = v98 + 6 + v101 + 150;
    local math_floor_ret = math.floor(v96 + 0.5);
    local math_floor_ret2 = math.floor(v97 + 0.5);
    p87.numGrid.Size = UDim2.fromOffset(math_floor_ret, 253);
    p87.sufGrid.Position = UDim2.fromOffset(math.floor(v96 - 46 + 0.5), 35);
    p87.sufGrid.Size = UDim2.fromOffset(math_floor_ret2, 78);
    p87.numWrap.Size = UDim2.fromOffset(math.floor(v98 + 0.5), 253);
    p87.totalWrap.Position = UDim2.new(0, math.floor(v98 + 6 + 0.5), 0.45652173913043476, 0);
    p87.totalWrap.Size = UDim2.fromOffset(math.floor(v101 + 0.5), 84);
    local v103 = gui:GetAttribute("JustNumber") == true;

    if not v103 then
        v98 = v102;
    end;

    p87.hud.Size = UDim2.fromOffset(math.floor(v98 + 0.5), 253);
    p87.band.Visible = not v103;
    p87.totalWrap.Visible = not v103;
    layoutBand(p87, v102);
    local v104;

    if v90 == nil then
        v104 = false;
    else
        v104 = gui:GetAttribute("Shine") ~= false;
    end;

    p87.shineOn = v104;
    local v105;

    if v90 == nil then
        v105 = false;
    else
        v105 = N.art.Image ~= "";
    end;

    local flash = u3.flash;
    p87.flash.ImageRectOffset = Vector2.new(flash[1], flash[2]);
    p87.flash.ImageRectSize = Vector2.new(flash[3], flash[4]);

    for _, v in ipairs({
        N.ex[1],
        N.ex[2],
        N.ex[3],
        N.dark,
        N.fill,
        N.outline,
        N.shine,
        N.white
    }) do
        v.Text = v91;
    end;

    if v90 then
        if setCell(N.glow, "Ng26_" .. v91, 0, 0, Color3_fromHex(v90.glow)) then
            table.insert(p87.fades, {
                N.glow,
                "ImageTransparency",
                1 - v90.glowOpacity,
                nil
            });
        end;

        setGlyphCells(N.shadow, v91, "Ns10_", 14, 18, 230, Color3_new_ret2, 0.55, p87);

        for i, v in ipairs(N.ex) do
            v.Visible = not v105;
            v.TextColor3 = Color3_fromHex(v90.extrude[i]);
            table.insert(p87.fades, {
                v,
                "TextTransparency",
                0,
                nil
            });
        end;

        N.dark.TextColor3 = Color3_fromHex(v90.dark);
        N.dark.UIStroke.Color = Color3_fromHex(v90.darkStroke);
        N.fill.UIGradient.Enabled = true;
        N.fill.UIGradient.Color = fillSequence(v90.grad, u4, math_floor_ret, 253);
        N.outline.Visible = not v105;
        N.outline.UIStroke.Color = Color3_fromHex(v90.outline);
        table.insert(p87.fades, {
            N.outline.UIStroke,
            "Transparency",
            1 - v90.outlineOpacity,
            nil
        });

        if v105 and setCell(N.art, "A_" .. v91, 0, 0, Color3_new_ret) then
            table.insert(p87.fades, {
                N.art,
                "ImageTransparency",
                0,
                nil
            });
        end;
    else
        N.glow.Visible = false;
        setGlyphCells(N.shadow, v91, "Ns7_", 6, 8, 230, Color3_new_ret2, 0.5, p87);

        for _, v in ipairs(N.ex) do
            v.Visible = false;
        end;

        N.dark.TextColor3 = Color3_new_ret2;
        N.dark.UIStroke.Color = Color3_new_ret2;
        N.fill.UIGradient.Enabled = false;
        N.outline.Visible = false;
    end;

    N.shine.Visible = p87.shineOn;

    if p87.shineOn then
        p87.shineCorrN = shineSetup(N.shine.UIGradient, math_floor_ret, 253);
        table.insert(p87.fades, {
            N.shine,
            "TextTransparency",
            0,
            nil
        });
    end;

    if not v105 then
        N.art.Visible = false;
    end;

    N.dark.Visible = not v105;
    N.fill.Visible = not v105;
    table.insert(p87.fades, {
        N.dark,
        "TextTransparency",
        0,
        nil
    });
    table.insert(p87.fades, {
        N.dark.UIStroke,
        "Transparency",
        0,
        nil
    });
    table.insert(p87.fades, {
        N.fill,
        "TextTransparency",
        0,
        nil
    });
    setGlyphCells(N.whiteGlow, v91, "Nw14_", 0, 0, 230, Color3_new_ret, 0.9, p87, true);
    table.insert(p87.fades, {
        N.white,
        "TextTransparency",
        0,
        true
    });
    table.insert(p87.fades, {
        N.white.UIStroke,
        "Transparency",
        0,
        true
    });

    for _, v in ipairs({
        S.ex[1],
        S.ex[2],
        S.dark,
        S.fill,
        S.outline,
        S.shine,
        S.white
    }) do
        v.Text = v93;
    end;

    if v90 then
        if setCell(S.shadow, "Ss5_" .. v93, 6, 8, Color3_new_ret2) then
            table.insert(p87.fades, {
                S.shadow,
                "ImageTransparency",
                0.45,
                nil
            });
        end;

        S.ex[1].TextColor3 = Color3_fromHex(v90.extrude[1]);
        S.ex[2].TextColor3 = Color3_fromHex(v90.extrude[3]);

        for _, v in ipairs(S.ex) do
            v.Visible = not v105;
            table.insert(p87.fades, {
                v,
                "TextTransparency",
                0,
                nil
            });
        end;

        S.dark.TextColor3 = Color3_fromHex(v90.dark);
        S.dark.UIStroke.Color = Color3_fromHex(v90.darkStroke);
        S.fill.UIGradient.Enabled = true;
        S.fill.UIGradient.Color = fillSequence(v90.grad, u5, math_floor_ret2, 78);
        S.outline.Visible = not v105;
        S.outline.UIStroke.Color = Color3_fromHex(v90.outline);
        table.insert(p87.fades, {
            S.outline.UIStroke,
            "Transparency",
            1 - v90.outlineOpacity,
            nil
        });

        if v105 and setCell(S.art, "A_" .. v93, 0, 0, Color3_new_ret) then
            table.insert(p87.fades, {
                S.art,
                "ImageTransparency",
                0,
                nil
            });
        end;
    else
        if setCell(S.shadow, "Ss4_" .. v93, 4, 5, Color3_new_ret2) then
            table.insert(p87.fades, {
                S.shadow,
                "ImageTransparency",
                0.5,
                nil
            });
        end;

        for _, v in ipairs(S.ex) do
            v.Visible = false;
        end;

        S.dark.TextColor3 = Color3_new_ret2;
        S.dark.UIStroke.Color = Color3_new_ret2;
        S.fill.UIGradient.Enabled = false;
        S.outline.Visible = false;
    end;

    S.shine.Visible = p87.shineOn;

    if p87.shineOn then
        p87.shineCorrS = shineSetup(S.shine.UIGradient, math_floor_ret2, 78);
        table.insert(p87.fades, {
            S.shine,
            "TextTransparency",
            0,
            nil
        });
    end;

    if not v105 then
        S.art.Visible = false;
    end;

    S.dark.Visible = not v105;
    S.fill.Visible = not v105;
    table.insert(p87.fades, {
        S.dark,
        "TextTransparency",
        0,
        nil
    });
    table.insert(p87.fades, {
        S.dark.UIStroke,
        "Transparency",
        0,
        nil
    });
    table.insert(p87.fades, {
        S.fill,
        "TextTransparency",
        0,
        nil
    });

    if setCell(S.whiteGlow, "Sw9_" .. v93, 0, 0, Color3_new_ret) then
        table.insert(p87.fades, {
            S.whiteGlow,
            "ImageTransparency",
            0.1,
            true
        });
    end;

    table.insert(p87.fades, {
        S.white,
        "TextTransparency",
        0,
        true
    });
    table.insert(p87.fades, {
        S.white.UIStroke,
        "Transparency",
        0,
        true
    });
    T.total.Text = v95;
    T.slash.Size = UDim2.fromOffset(math.floor(v99 + 0.5), 84);
    T.total.Position = UDim2.fromOffset(math.floor(v99 + 6 + 0.5) - 1, 1);
    T.total.Size = UDim2.fromOffset(math.floor(v100 + 0.5), 84);
    setGlyphCells(T.shadow, "/", "Ts3_", 0, 2, 84, Color3_new_ret2, 0.6);
    setGlyphCells({ T.shadow[2], T.shadow[3] }, v95, "Ts3_", v99 + 6, 2, 84, Color3_new_ret2, 0.6);
    applyState(p87);
end;

local function play(p106, p107, p108) -- Line: 423
    local active = p106.active;
    local v109 = {
        t0 = os.clock(),
        dur = p107,
        props = p108
    };
    table.insert(active, v109);
end;

local function playTween(p110, p111, p112) -- Line: 427
    -- upvalues: u26 (copy), u27 (copy), u25 (copy), u23 (copy), u24 (copy)
    table.clear(p110.active);

    if p111 > 3 then
        local v113 = {
            numDy = {
                { 0, p112 == nil and 0 or (p111 < p112 and 40 or -40), u26 },
                { 0.5, 0, u23 },
                { 1, 0 }
            },
            numScale = {
                { 0, 1.18, u26 },
                { 0.5, 1.04, u23 },
                { 1, 1 }
            },
            numAlpha = {
                { 0, 0.3, u26 },
                { 0.5, 1, u23 },
                { 1, 1 }
            }
        };
        local active = p110.active;
        local v114 = {
            dur = 0.38,
            t0 = os.clock(),
            props = v113
        };
        table.insert(active, v114);
        local v115 = {
            whiteOp = {
                { 0, 1 },
                { 0.2, 1, u23 },
                { 1, 0 }
            }
        };
        local active2 = p110.active;
        local v116 = {
            dur = 0.46,
            t0 = os.clock(),
            props = v115
        };
        table.insert(active2, v116);
        local v117 = {
            flashOp = {
                { 0, 0.5, u23 },
                { 1, 0 }
            },
            flashScale = {
                { 0, 0.7, u23 },
                { 1, 1.25 }
            }
        };
        local active3 = p110.active;
        local v118 = {
            dur = 0.42,
            t0 = os.clock(),
            props = v117
        };
        table.insert(active3, v118);

        return;
    end;

    local v119 = {
        sunOp = {
            { 0, 0 },
            { 0.18, 0, u26 },
            { 0.42, 0.5, u27 },
            { 1, 0 }
        },
        sunScale = {
            { 0, 0.2 },
            { 0.18, 0.2, u26 },
            { 0.42, 1.05, u27 },
            { 1, 0.15 }
        },
        raysRot = { { 0, 0 }, { 1, 60 } }
    };
    local active = p110.active;
    local v120 = {
        dur = 1.8,
        t0 = os.clock(),
        props = v119
    };
    table.insert(active, v120);
    local v121 = {
        numScale = {
            { 0, 1.6, u25 },
            { 0.32, 0.93, u23 },
            { 0.52, 1.04, u24 },
            { 0.74, 0.99, u24 },
            { 1, 1 }
        },
        numRot = {
            { 0, -6, u25 },
            { 0.32, 0 },
            { 1, 0 }
        },
        numAlpha = {
            { 0, 0, u25 },
            { 0.32, 1 },
            { 1, 1 }
        }
    };
    local active2 = p110.active;
    local v122 = {
        dur = 1,
        t0 = os.clock(),
        props = v121
    };
    table.insert(active2, v122);
    local v123 = {
        whiteOp = {
            { 0, 1 },
            { 0.34, 1, u23 },
            { 1, 0 }
        }
    };
    local active3 = p110.active;
    local v124 = {
        dur = 0.9,
        t0 = os.clock(),
        props = v123
    };
    table.insert(active3, v124);
    local v125 = {
        flashOp = {
            { 0, 0 },
            { 0.3, 0 },
            { 0.36, 1, u23 },
            { 1, 0 }
        },
        flashScale = {
            { 0, 0.5 },
            { 0.3, 0.5 },
            { 0.36, 1.1, u23 },
            { 1, 1.2 }
        }
    };
    local active4 = p110.active;
    local v126 = {
        dur = 1,
        t0 = os.clock(),
        props = v125
    };
    table.insert(active4, v126);
end;

local function playEnter(p127) -- Line: 464
    -- upvalues: u28 (copy), u23 (copy), u24 (copy)
    table.clear(p127.active);
    local v128 = 0.62;
    local v129 = 0.32 / v128;
    local v130 = {
        numScale = {
            { 0, 2.3, u28 },
            { v129, 0.88, u23 },
            { v129 + (1 - v129) * 0.45, 1.03, u24 },
            { 1, 1 }
        },
        numAlpha = {
            { 0, 0, u24 },
            { v129 * 0.85, 1 },
            { 1, 1 }
        }
    };
    local active = p127.active;
    local v131 = {
        t0 = os.clock(),
        dur = v128,
        props = v130
    };
    table.insert(active, v131);
    local v132 = 0.8700000000000001;
    local v133 = 0.32 / v132;
    local v134 = {
        whiteOp = {
            { 0, 0 },
            { v133, 0 },
            { v133 + 0.001, 0.9, u23 },
            { v133 + (1 - v133) * 0.6, 0 },
            { 1, 0 }
        },
        echoAlpha = {
            { 0, 0 },
            { v133, 0 },
            { v133 + 0.001, 0.65, u23 },
            { 1, 0 }
        },
        echoScale = {
            { 0, 1 },
            { v133, 1, u23 },
            { 1, 1.75 }
        }
    };
    local active2 = p127.active;
    local v135 = {
        t0 = os.clock(),
        dur = v132,
        props = v134
    };
    table.insert(active2, v135);
end;

local function dropEcho(p136) -- Line: 481
    if p136.echo then
        p136.echo.frame:Destroy();
        p136.echo = nil;
    end;
end;

local function makeEcho(p137) -- Line: 488
    if p137.echo then
        p137.echo.frame:Destroy();
        p137.echo = nil;
    end;

    local v138 = p137.num:Clone();
    v138.Name = "Echo";
    v138.ZIndex = p137.num.ZIndex - 1;
    v138.Visible = false;
    local v139 = {};

    for _, v in { v138.NumGrid, v138.SufGrid } do
        local v140 = v;

        for _, v2 in { "Glow", "Shadow", "Shine", "WhiteGlow", "White" } do
            local v141 = v140:FindFirstChild(v2);

            if v141 then
                v141:Destroy();
            end;
        end;

        for _, descendant in v140:GetDescendants() do
            local v142 = descendant:IsA("TextLabel") and "TextTransparency" or (descendant:IsA("ImageLabel") and "ImageTransparency" or (descendant:IsA("UIStroke") and "Transparency" or nil));

            if v142 then
                table.insert(v139, { descendant, v142, descendant[v142] });
            end;
        end;
    end;

    v138.Parent = p137.numWrap;
    p137.echo = {
        frame = v138,
        scale = v138.Scale,
        fades = v139
    };
end;

local function playLeave(p143) -- Line: 517
    -- upvalues: u24 (copy)
    table.clear(p143.active);
    local v144 = {
        numAlpha = {
            { 0, 1, u24 },
            { 1, 0 }
        },
        numDy = {
            { 0, 0, u24 },
            { 1, -22 }
        }
    };
    local active = p143.active;
    local v145 = {
        dur = 0.4,
        t0 = os.clock(),
        props = v144
    };
    table.insert(active, v145);
end;

local function readAttributes(p146) -- Line: 525
    local v147 = (tonumber(p146:GetAttribute("TotalPlayers")) or 15) + 0.5;
    local math_floor_ret = math.floor(v147);
    local math_max_ret = math.max(1, math_floor_ret);
    local v148 = (tonumber(p146:GetAttribute("Position")) or 1) + 0.5;
    local math_floor_ret2 = math.floor(v148);

    return math.clamp(math_floor_ret2, 1, math_max_ret), math_max_ret;
end;

function v1.apply(p149, p150, p151) -- Line: 531
    -- upvalues: bind (copy), layout (copy)
    layout(bind(p149), p150, p151);
end;

function v1.start(u152) -- Line: 536
    -- upvalues: bind (copy), layout (copy), playTween (copy), RunService (copy), u56 (copy), sample (copy), applyState (copy), u24 (copy), makeEcho (copy), playEnter (copy), playLeave (copy)
    local u153 = bind(u152);
    u153.active = {};
    local u154 = nil;
    local os_clock_ret = os.clock();

    local function refresh() -- Line: 542
        -- upvalues: u152 (copy), layout (ref), u153 (copy), u154 (ref), os_clock_ret (ref), playTween (ref)
        local v155 = u152;
        local v156 = (tonumber(v155:GetAttribute("TotalPlayers")) or 15) + 0.5;
        local math_floor_ret = math.floor(v156);
        local math_max_ret = math.max(1, math_floor_ret);
        local v157 = (tonumber(v155:GetAttribute("Position")) or 1) + 0.5;
        local math_floor_ret2 = math.floor(v157);
        local math_clamp_ret = math.clamp(math_floor_ret2, 1, math_max_ret);
        layout(u153, math_clamp_ret, math_max_ret);

        if math_clamp_ret ~= u154 then
            local v158 = u154;
            u154 = math_clamp_ret;

            if u152:GetAttribute("JustNumber") then
                return;
            end;

            os_clock_ret = os.clock();
            playTween(u153, math_clamp_ret, v158);
        end;
    end;

    local function rescale() -- Line: 556
        -- upvalues: u153 (copy), u152 (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            local ScreenScale = u153.hud.ScreenScale;
            local v159 = workspace_CurrentCamera.ViewportSize.Y / (tonumber(u152:GetAttribute("ReferenceHeight")) or 1080);
            ScreenScale.Scale = math.min(v159, workspace_CurrentCamera.ViewportSize.X / 1200) * (tonumber(u152:GetAttribute("Scale")) or 1);
        end;
    end;

    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() -- Line: 563, Name: watchCamera
        -- upvalues: rescale (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
        end;

        rescale();
    end);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
    end;

    rescale();
    u152:GetAttributeChangedSignal("Position"):Connect(refresh);
    u152:GetAttributeChangedSignal("TotalPlayers"):Connect(refresh);
    u152:GetAttributeChangedSignal("Shine"):Connect(refresh);
    u152:GetAttributeChangedSignal("ReferenceHeight"):Connect(rescale);
    u152:GetAttributeChangedSignal("Scale"):Connect(rescale);
    local u160 = false;
    RunService.RenderStepped:Connect(function() -- Line: 580
        -- upvalues: u153 (copy), u56 (ref), sample (ref), u160 (ref), applyState (ref), os_clock_ret (ref), u24 (ref)
        if not u153.hud.Visible then
            return;
        end;

        local os_clock_ret2 = os.clock();
        local state = u153.state;

        for i, v in pairs(u56) do
            state[i] = v;
        end;

        for i = #u153.active, 1, -1 do
            local v161 = u153.active[i];
            local v162 = (os_clock_ret2 - v161.t0) / v161.dur;
            local v163;

            if v162 >= 1 then
                table.remove(u153.active, i);
                v163 = i;
            else
                v163 = i;

                for i2, v in pairs(v161.props) do
                    state[i2] = sample(v, v162);
                end;
            end;
        end;

        local v164 = #u153.active > 0;

        if v164 or u160 then
            applyState(u153);
        end;

        u160 = v164;

        if u153.shineOn then
            local v165 = os_clock_ret2 - os_clock_ret - 0.4;
            local v166;

            if v165 >= 0 then
                local v167 = v165 % 3.2;
                v166 = v167 < 1.76 and 1 - u24(v167 / 1.76) or 0;
            else
                v166 = 1;
            end;

            u153.N.shine.UIGradient.Offset = Vector2.new(0.75 - v166 * 1.5 - u153.shineCorrN, 0);
            u153.S.shine.UIGradient.Offset = Vector2.new(0.75 - v166 * 1.5 - u153.shineCorrS, 0);
        end;
    end);
    refresh();

    return {
        hitsIn = 0.32,

        enter = function() -- Line: 622, Name: enter
            -- upvalues: refresh (copy), u153 (copy), u56 (ref), applyState (ref), makeEcho (ref), os_clock_ret (ref), playEnter (ref), u160 (ref)
            refresh();
            local state = u153.state;

            for i, v in pairs(u56) do
                state[i] = v;
            end;

            applyState(u153);
            makeEcho(u153);
            state.numAlpha = 0;
            applyState(u153);
            os_clock_ret = os.clock() + 0.32 + 0.2;
            playEnter(u153);
            u153.hud.Visible = true;
            u160 = true;

            return 0.32;
        end,

        leave = function() -- Line: 638, Name: leave
            -- upvalues: playLeave (ref), u153 (copy)
            playLeave(u153);
            task.delay(0.38, function() -- Line: 640
                -- upvalues: u153 (ref)
                u153.hud.Visible = false;
                local v168 = u153;

                if v168.echo then
                    v168.echo.frame:Destroy();
                    v168.echo = nil;
                end;
            end);

            return 0.4;
        end
    };
end;

return v1;