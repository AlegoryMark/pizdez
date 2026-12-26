-- LocalScript: RaceResultsClient
-- Path: ReplicatedStorage/RaceGame/Gui/RaceResultsHUD/RaceResultsClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local RunService = game:GetService("RunService");
game:GetService("UserInputService");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local Targeting = require(KartShared:WaitForChild("Targeting"));
local RaceFinish = require(KartShared:WaitForChild("RaceFinish"));
local HudBanner = require(KartShared:WaitForChild("HudBanner"));
require(KartShared:WaitForChild("KartConfig"));
local RaceEvent = KartShared:WaitForChild("RaceEvent");
local _ = Enum.KeyCode.L;
local Vector2_new_ret = Vector2.new(0.62, 0.66);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(255, 244, 150);
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local Board = script_Parent:WaitForChild("Board");
local ScreenScale = Board:WaitForChild("ScreenScale");
local u1 = { Board:WaitForChild("Page1"), Board:WaitForChild("Page2") };

local function cubicBezier(u2, u3, u4, u5) -- Line: 30
    local function bx(p6) -- Line: 31
        -- upvalues: u2 (copy), u4 (copy)
        local v7 = 1 - p6;

        return 3 * v7 * v7 * p6 * u2 + 3 * v7 * p6 * p6 * u4 + p6 * p6 * p6;
    end;

    local function by(p8) -- Line: 35
        -- upvalues: u3 (copy), u5 (copy)
        local v9 = 1 - p8;

        return 3 * v9 * v9 * p8 * u3 + 3 * v9 * p8 * p8 * u5 + p8 * p8 * p8;
    end;

    return function(p10) -- Line: 39
        -- upvalues: u2 (copy), u4 (copy), u3 (copy), u5 (copy)
        if p10 <= 0 then
            return 0;
        end;

        if p10 >= 1 then
            return 1;
        end;

        local v11 = 0;
        local v12 = 1;

        for i = 1, 16 do
            local v13 = (v11 + v12) * 0.5;
            local v14 = 1 - v13;
            local v15;

            if 3 * v14 * v14 * v13 * u2 + 3 * v14 * v13 * v13 * u4 + v13 * v13 * v13 < p10 then
                v11 = v13;
                v15 = i;
            else
                v12 = v13;
                v15 = i;
            end;
        end;

        local v16 = (v11 + v12) * 0.5;
        local v17 = 1 - v16;

        return 3 * v17 * v17 * v16 * u3 + 3 * v17 * v16 * v16 * u5 + v16 * v16 * v16;
    end;
end;

local v18 = cubicBezier(0, 0, 0.58, 1);
local u19 = cubicBezier(0.42, 0, 0.58, 1);
local v20 = cubicBezier(0.5, 0, 0.9, 0.6);
local v21 = cubicBezier(0.2, 0.8, 0.3, 1);
local v22 = cubicBezier(0.45, 0, 0.6, 1);
local v23 = cubicBezier(0.22, 1, 0.36, 1);
local v24 = cubicBezier(0.64, 0, 0.78, 0);
local u25 = {
    {
        "strip",
        0,
        0.5,
        {
            { 0, 0, v23 },
            { 1, 1 }
        }
    },
    {
        "numScale",
        0.12,
        0.8,
        {
            { 0, 1.6, v20 },
            { 0.32, 0.93, v18 },
            { 0.52, 1.04, u19 },
            { 0.74, 0.99, u19 },
            { 1, 1 }
        }
    },
    {
        "numRot",
        0.12,
        0.8,
        {
            { 0, -6, v20 },
            { 0.32, 0 },
            { 1, 0 }
        }
    },
    {
        "numSeen",
        0.12,
        0.8,
        {
            { 0, 0, v20 },
            { 0.32, 1 },
            { 1, 1 }
        }
    },
    {
        "numWhite",
        0.12,
        0.72,
        {
            { 0, 1 },
            { 0.34, 1, v18 },
            { 1, 0 }
        }
    },
    {
        "boxScale",
        0.3,
        0.55,
        {
            { 0, 0, v21 },
            { 0.45, 1.12, u19 },
            { 0.75, 0.98, u19 },
            { 1, 1 }
        }
    },
    {
        "boxWhite",
        0.3,
        0.55,
        {
            { 0, 1 },
            { 0.3, 1, v18 },
            { 1, 0 }
        }
    },
    {
        "nameSlide",
        0.4,
        0.45,
        {
            { 0, -70, v21 },
            { 1, 0 }
        }
    },
    {
        "nameSeen",
        0.4,
        0.3,
        {
            { 0, 0, v18 },
            { 1, 1 }
        }
    },
    {
        "breadScale",
        0.45,
        0.55,
        {
            { 0, 0, v21 },
            { 0.45, 1.12, u19 },
            { 0.75, 0.98, u19 },
            { 1, 1 }
        }
    },
    {
        "earnSlide",
        0.55,
        0.45,
        {
            { 0, 50, v21 },
            { 1, 0 }
        }
    },
    {
        "earnSeen",
        0.55,
        0.3,
        {
            { 0, 0, v18 },
            { 1, 1 }
        }
    },
    {
        "bonus",
        1.1,
        0.5,
        {
            { 0, 0, v18 },
            { 1, 1 }
        }
    },
    {
        "earnPop",
        1.1,
        0.5,
        {
            { 0, 1, v18 },
            { 0.3, 1.14, u19 },
            { 1, 1 }
        }
    },
    {
        "earnYellow",
        1.1,
        0.6,
        {
            { 0, 0, v18 },
            { 0.15, 1, u19 },
            { 1, 0 }
        }
    }
};
local u26 = {
    {
        "sunSeen",
        0.12,
        1.6,
        {
            { 0, 0 },
            { 0.16, 0, v21 },
            { 0.42, 0.5, v22 },
            { 1, 0 }
        }
    },
    {
        "sunScale",
        0.12,
        1.6,
        {
            { 0, 0.2 },
            { 0.16, 0.2, v21 },
            { 0.42, 1.05, v22 },
            { 1, 0.15 }
        }
    },
    { "sunRot", 0.12, 1.6, { { 0, 0 }, { 1, 60 } } },
    {
        "flashSeen",
        0.12,
        0.8,
        {
            { 0, 0 },
            { 0.3, 0 },
            { 0.36, 1, v18 },
            { 1, 0 }
        }
    },
    {
        "flashScale",
        0.12,
        0.8,
        {
            { 0, 0.5 },
            { 0.3, 0.5 },
            { 0.36, 1.1, v18 },
            { 1, 1.2 }
        }
    }
};
local u27 = {
    {
        "flashSeen",
        0.12,
        0.7,
        {
            { 0, 0 },
            { 0.3, 0 },
            { 0.36, 0.5, v18 },
            { 1, 0 }
        }
    },
    {
        "flashScale",
        0.12,
        0.7,
        {
            { 0, 0.4 },
            { 0.3, 0.4 },
            { 0.36, 0.6, v18 },
            { 1, 0.8 }
        }
    }
};
local u28 = {
    {
        "nameSlide",
        0,
        0.25,
        {
            { 0, 0, v20 },
            { 1, -50 }
        }
    },
    { "nameSeen", 0, 0.22, { { 0, 1 }, { 1, 0 } } },
    {
        "earnSlide",
        0,
        0.25,
        {
            { 0, 0, v20 },
            { 1, 40 }
        }
    },
    { "earnSeen", 0, 0.22, { { 0, 1 }, { 1, 0 } } },
    {
        "breadScale",
        0.04,
        0.25,
        {
            { 0, 1, v18 },
            { 0.3, 1.08, v20 },
            { 1, 0 }
        }
    },
    {
        "boxScale",
        0.04,
        0.25,
        {
            { 0, 1, v18 },
            { 0.3, 1.08, v20 },
            { 1, 0 }
        }
    },
    {
        "numScale",
        0.04,
        0.25,
        {
            { 0, 1, v20 },
            { 1, 1.25 }
        }
    },
    { "numSeen", 0.04, 0.25, { { 0, 1 }, { 1, 0 } } },
    {
        "strip",
        0.16,
        0.4,
        {
            { 0, 1, v24 },
            { 1, 0 }
        }
    }
};
local u29 = {
    strip = 1,
    numScale = 1,
    numRot = 0,
    numSeen = 1,
    numWhite = 0,
    boxScale = 1,
    boxWhite = 0,
    nameSlide = 0,
    nameSeen = 1,
    breadScale = 1,
    earnSlide = 0,
    earnSeen = 1,
    bonus = 1,
    earnPop = 1,
    earnYellow = 0,
    sunSeen = 0,
    sunScale = 1,
    sunRot = 0,
    flashSeen = 0,
    flashScale = 1
};
local u30 = {
    White = 0,
    WhiteGlow = 0.1
};
local u31 = {};

local function bindRow(p32, p33) -- Line: 127
    -- upvalues: u29 (copy), u30 (copy)
    local Number = p32:WaitForChild("Number");
    local Box = p32:WaitForChild("Box");
    local PlayerName = p32:WaitForChild("PlayerName");
    local Earned = p32:WaitForChild("Earned");
    local Amount = Earned:WaitForChild("Amount");
    local Icon = Earned:WaitForChild("Icon");
    local Digits = Number:WaitForChild("Pop"):WaitForChild("Digits");
    local v34 = {
        collected = 0,
        bonus = 0,
        frame = p32,
        place = p33,
        strip = p32:WaitForChild("Strip"),
        number = Number,
        pop = Number.Pop,
        digits = Digits,
        sun = Number:FindFirstChild("Sun"),
        flash = Number:WaitForChild("Flash"),
        box = Box,
        avatar = Box.Inside.Avatar,
        name = PlayerName,
        nameHome = PlayerName.Position,
        nameLook = PlayerName.Shadow.TextTransparency,
        earned = Earned,
        amount = Amount,
        amountHome = Amount.Position,
        amountLook = Amount.Shadow.TextTransparency,
        bread = Icon,
        fades = {},
        blurs = {},
        state = table.clone(u29)
    };

    for _, descendant in Digits:GetDescendants() do
        local v35 = descendant:IsA("TextLabel") and "TextTransparency" or (descendant:IsA("ImageLabel") and "ImageTransparency" or (descendant:IsA("UIStroke") and "Transparency" or nil));

        if v35 then
            local v36, v37;

            if descendant.Parent.Name == "Shadow" or descendant.Parent.Name == "WhiteGlow" then
                table.insert(v34.blurs, descendant);
                v36 = descendant;
                v37 = v36;
                local v38 = v36;
                v36 = v37;
                v38 = v37;
            else
                v36 = descendant;
                v37 = v36;
                local v39 = v36;
                v36 = v37;
                v39 = v37;
            end;

            while v37.Parent ~= Digits do
                v37 = v37.Parent;
            end;

            local v40 = u30[v37.Name];
            table.insert(v34.fades, {
                v36,
                v35,
                v40 or v36[v35],
                v40 ~= nil
            });
        end;
    end;

    local Shine = Digits:FindFirstChild("Shine");

    if Shine then
        v34.shine = Shine:FindFirstChildOfClass("UIGradient");
        v34.shineFrom = v34.shine.Offset.X;
    end;

    return v34;
end;

local function sample(p41, p42) -- Line: 113
    if p42 <= p41[1][1] then
        return p41[1][2];
    end;

    for i = 1, #p41 - 1 do
        local v43 = p41[i];
        local v44 = p41[i + 1];

        if p42 <= v44[1] then
            local v45 = (p42 - v43[1]) / (v44[1] - v43[1]);
            local v46 = v43[2];
            local v47 = v44[2] - v43[2];

            if v43[3] then
                v45 = v43[3](v45);
            end;

            return v46 + v47 * v45;
        end;

        local _ = i;
    end;

    return p41[#p41][2];
end;

for i, v in u1 do
    u31[i] = {};
    local v48 = v;
    local v49 = i;

    for i2 = 1, 8 do
        local v50 = (v49 - 1) * 8 + i2;
        u31[v49][i2] = bindRow(v48:WaitForChild("Row" .. v50), v50);
        local _ = i2;
    end;
end;

local function draw(p51) -- Line: 176
    -- upvalues: Color3_new_ret (copy), Color3_fromRGB_ret (copy)
    local state = p51.state;
    p51.strip.Size = UDim2.fromScale(state.strip, 1);
    p51.pop.Scale.Scale = state.numScale;
    p51.pop.Rotation = state.numRot;

    for _, v in p51.fades do
        local v52;

        if v[4] then
            v52 = state.numSeen * state.numWhite;
        else
            v52 = state.numSeen;
        end;

        v[1][v[2]] = 1 - (1 - v[3]) * v52;
    end;

    if p51.sun then
        p51.sun.Rays.ImageTransparency = 1 - state.sunSeen;
        p51.sun.Rays.Rotation = state.sunRot;
        p51.sun.Scale.Scale = state.sunScale;
    end;

    p51.flash.ImageTransparency = 1 - state.flashSeen;
    p51.flash.Scale.Scale = state.flashScale;
    p51.box.Visible = state.boxScale > 0.01;
    p51.box.Scale.Scale = math.max(state.boxScale, 0.01);
    p51.box.White.BackgroundTransparency = 1 - state.boxWhite;
    p51.name.Position = p51.nameHome + UDim2.fromOffset(state.nameSlide, 0);
    p51.name.Text.TextTransparency = 1 - state.nameSeen;
    p51.name.Shadow.TextTransparency = 1 - (1 - p51.nameLook) * state.nameSeen;
    p51.bread.Visible = state.breadScale > 0.01;
    p51.bread.Pop.Scale = math.max(state.breadScale, 0.01);
    p51.amount.Position = p51.amountHome + UDim2.fromOffset(state.earnSlide, 0);
    p51.amount.Pop.Scale = state.earnPop;
    p51.amount.Text.TextTransparency = 1 - state.earnSeen;
    p51.amount.Shadow.TextTransparency = 1 - (1 - p51.amountLook) * state.earnSeen;
    p51.amount.Text.TextColor3 = Color3_new_ret:Lerp(Color3_fromRGB_ret, state.earnYellow);
    local v53 = "+" .. math.round(p51.collected + p51.bonus * state.bonus);
    p51.amount.Text.Text = v53;
    p51.amount.Shadow.Text = v53;
end;

local function run(p54, p55, p56) -- Line: 210
    -- upvalues: sample (copy)
    for _, v in p55 do
        p54.state[v[1]] = sample(v[4], (p56 - v[2]) / v[3]);
    end;
end;

local function shineAt(p57, p58) -- Line: 216
    -- upvalues: u19 (copy)
    local v59;

    if p58 > 0 then
        local v60 = p58 % 3.2;
        v59 = v60 >= 1.76 and 1 or u19(v60 / 1.76);
    else
        v59 = 0;
    end;

    p57.shine.Offset = Vector2.new(p57.shineFrom + v59 * 1.5, 0);
end;

local u61 = {};

local function plainCopy(p62) -- Line: 227
    local v63 = p62:Clone();

    for _, child in v63:GetChildren() do
        if not (child:IsA("DataModelMesh") or (child:IsA("Decal") or child:IsA("SurfaceAppearance"))) then
            child:Destroy();
        end;
    end;

    v63.Anchored = true;

    return v63;
end;

local function takeHead(p64) -- Line: 238
    -- upvalues: Targeting (copy), plainCopy (copy)
    local v65 = Targeting.riderOf(p64);
    local v66;

    if v65 then
        v66 = v65:FindFirstChild("Head");
    else
        v66 = v65;
    end;

    if not v66 then
        return nil;
    end;

    local Model = Instance.new("Model");
    local v67 = plainCopy(v66);
    v67.CFrame = CFrame.new();
    v67.Parent = Model;

    for _, child in v65:GetChildren() do
        local v68 = child:IsA("Accoutrement") and child:FindFirstChild("Handle");

        if v68 and v68:IsA("BasePart") then
            local v69 = v66.CFrame:ToObjectSpace(v68.CFrame);

            if v69.Position.Magnitude < 3 then
                local v70 = plainCopy(v68);
                v70.CFrame = v69;
                v70.Parent = Model;
            end;
        end;
    end;

    return Model;
end;

local function showPicture(p71, p72) -- Line: 262
    -- upvalues: u61 (copy)
    local Headshot = p71.avatar.Parent:FindFirstChild("Headshot");

    if Headshot then
        Headshot:Destroy();
    end;

    p71.avatar.Image = p72.bot and "" or ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format((math.max(p72.id, 1)));
    local v73 = p72.bot and u61[p72.id];

    if v73 then
        local ViewportFrame = Instance.new("ViewportFrame");
        ViewportFrame.Name = "Headshot";
        ViewportFrame.Size = UDim2.fromScale(1, 1);
        ViewportFrame.BackgroundTransparency = 1;
        ViewportFrame.Ambient = Color3.fromRGB(190, 190, 190);
        ViewportFrame.LightColor = Color3.new(1, 1, 1);
        ViewportFrame.LightDirection = Vector3.new(-0.4, -0.6, 1);
        v73:Clone().Parent = ViewportFrame;
        local Camera = Instance.new("Camera");
        Camera.FieldOfView = 30;
        Camera.CFrame = CFrame.lookAt(Vector3.new(0, 0.1, -3.1), Vector3.new(0, 0.1, 0));
        Camera.Parent = ViewportFrame;
        ViewportFrame.CurrentCamera = Camera;
        ViewportFrame.Parent = p71.avatar.Parent;
    end;
end;

local u74 = nil;
local u75 = nil;

local function rescale() -- Line: 290
    -- upvalues: u74 (ref), script_Parent (copy), ScreenScale (copy), Vector2_new_ret (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (workspace_CurrentCamera and u74) then
        return;
    end;

    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v76 = ViewportSize.Y / (tonumber(script_Parent:GetAttribute("ReferenceHeight")) or 1080) * (tonumber(script_Parent:GetAttribute("Scale")) or 1);
    ScreenScale.Scale = math.min(v76, ViewportSize.X * Vector2_new_ret.X / 1200, ViewportSize.Y * Vector2_new_ret.Y / 816);
end;

local function finishHiding() -- Line: 300
    -- upvalues: u74 (ref), RaceFinish (copy), Board (copy), u75 (ref)
    if u74 then
        RaceFinish.cards = "done";
    end;

    u74 = nil;
    Board.Visible = false;

    if u75 then
        u75:Disconnect();
        u75 = nil;
    end;
end;

local function leavePage() -- Line: 312
    -- upvalues: u74 (ref)
    u74.leavingAt = u74.leavingAt or os.clock();
end;

local function hide() -- Line: 316
    -- upvalues: u74 (ref)
    if u74 then
        u74.closing = true;
        u74.leavingAt = u74.leavingAt or os.clock();
    end;
end;

local function startPage(p77) -- Line: 323
    -- upvalues: u1 (copy), u74 (ref), u31 (copy), HudBanner (copy), showPicture (copy)
    local math_min_ret = math.min(p77, #u1);
    local v78 = (p77 - 1) * 8;
    u74.page = p77;
    u74.rows = u31[math_min_ret];
    u74.count = math.min(#u74.entries - v78, 8);
    u74.startedAt = os.clock();
    u74.leavingAt = nil;

    for i, v in u1 do
        v.Visible = i == math_min_ret;
    end;

    for i, v in u74.rows do
        v.frame.Visible = false;
        v.settled = false;
        local v79 = u74.entries[v78 + i];

        if v79 then
            v.name.Text.Text = v79.name;
            v.name.Shadow.Text = v79.name;
            task.spawn(HudBanner.fit, { v.name.Shadow, v.name.Text }, Vector2.new(v.name.Size.X.Offset, v.name.Size.Y.Offset));
            v.earned.Visible = v79.collected ~= nil;
            local v80 = v79.bonus or 0;
            v.collected = v79.collected or 0;
            v.bonus = v80;
            showPicture(v, v79);

            if math_min_ret > 1 then
                local v81 = v78 + i;
                local v82 = v;

                for _, v2 in { "Dark", "Fill", "White" } do
                    v82.digits[v2].Text = tostring(v81);
                end;

                for _, v2 in v82.blurs do
                    v2.Visible = v81 == v82.place;
                end;
            end;
        end;
    end;
end;

local function step() -- Line: 359
    -- upvalues: rescale (copy), u74 (ref), RaceFinish (copy), Board (copy), u75 (ref), startPage (copy), u29 (copy), run (copy), u28 (copy), draw (copy), script_Parent (copy), KartSfx (copy), u25 (copy), u26 (copy), u27 (copy), u19 (copy)
    local os_clock_ret = os.clock();
    rescale();

    if u74.leavingAt then
        local v83 = os_clock_ret - u74.leavingAt;

        if 0.56 + (u74.count - 1) * 0.04 <= v83 then
            if u74.closing or u74.page == u74.last then
                if u74 then
                    RaceFinish.cards = "done";
                end;

                u74 = nil;
                Board.Visible = false;

                if u75 then
                    u75:Disconnect();
                    u75 = nil;

                    return;
                end;
            else
                startPage(u74.page + 1);
            end;

            return;
        end;

        for i = 1, u74.count do
            local v84 = u74.rows[i];
            local v85;

            if v84.frame.Visible then
                v85 = i;

                for i2, v in u29 do
                    v84.state[i2] = v;
                end;

                run(v84, u28, v83 - (v85 - 1) * 0.04);
                draw(v84);
            else
                v85 = i;
            end;
        end;

        return;
    end;

    local v86 = tonumber(script_Parent:GetAttribute("Stagger")) or 0.35;

    for i = 1, u74.count do
        local v87 = u74.rows[i];
        local v88 = os_clock_ret - u74.startedAt - (i - 1) * v86;

        if v88 < 0 then
            break;
        end;

        if not v87.frame.Visible then
            v87.frame.Visible = true;
            KartSfx.play("FinishCard");
        end;

        if not v87.settled then
            v87.settled = v88 > 2;
            run(v87, u25, v88);
            local v89;

            if v87.sun then
                v89 = u26;
            else
                v89 = u27;
            end;

            run(v87, v89, v88);
            draw(v87);
        end;

        local v90;

        if v87.shine then
            local v91 = v88 - 1;
            local v92;

            if v91 > 0 then
                local v93 = v91 % 3.2;
                v92 = v93 >= 1.76 and 1 or u19(v93 / 1.76);
            else
                v92 = 0;
            end;

            v87.shine.Offset = Vector2.new(v87.shineFrom + v92 * 1.5, 0);
            v90 = i;
        else
            v90 = i;
        end;
    end;

    local v94;

    if u74.page < u74.last then
        v94 = tonumber(script_Parent:GetAttribute("PageTime")) or 4;
    else
        v94 = tonumber(script_Parent:GetAttribute("HoldTime")) or 10;
    end;

    if os_clock_ret - u74.startedAt >= (u74.count - 1) * v86 + 1.7 + v94 then
        u74.leavingAt = u74.leavingAt or os.clock();
    end;
end;

local function show(p95) -- Line: 413
    -- upvalues: u74 (ref), RaceFinish (copy), Board (copy), u75 (ref), startPage (copy), rescale (copy), RunService (copy), step (copy)
    if u74 then
        RaceFinish.cards = "done";
    end;

    u74 = nil;
    Board.Visible = false;

    if u75 then
        u75:Disconnect();
        u75 = nil;
    end;

    if #p95 == 0 then
        return;
    end;

    u74 = {
        closing = false,
        entries = p95,
        last = math.ceil(#p95 / 8)
    };
    startPage(1);
    Board.Size = UDim2.fromOffset(1200, 816);
    rescale();
    Board.Visible = true;
    RaceFinish.cards = "up";
    u75 = RunService.RenderStepped:Connect(step);
end;

local RaceStandings = RaceGame:WaitForChild("RaceStandings");
local u96 = {};
local u97 = nil;
RaceEvent.OnClientEvent:Connect(function(p98, p99) -- Line: 431
    -- upvalues: u97 (ref)
    if p98 == "Results" and typeof(p99) == "table" then
        u97 = {};

        for _, v in p99 do
            u97[v.id] = v;
        end;
    end;
end);

local function finish(p100) -- Line: 440
    -- upvalues: u97 (ref)
    for _, v in p100 do
        local v101 = u97 and u97[v.id];

        if v101 then
            local collected = v101.collected;
            local bonus = v101.bonus;
            v.place = v101.place;
            v.collected = collected;
            v.bonus = bonus;
        end;
    end;

    table.sort(p100, function(p102, p103) -- Line: 447
        return p102.place < p103.place;
    end);
end;

local function copyStandings() -- Line: 452
    -- upvalues: RaceStandings (copy), u61 (copy), u96 (ref), Targeting (copy), takeHead (copy)
    if not RaceStandings:GetAttribute("On") then
        return;
    end;

    local v104 = {};
    local v105 = false;

    for _, child in RaceStandings:GetChildren() do
        local Attribute = child:GetAttribute("UserId");
        local Attribute2 = child:GetAttribute("Place");

        if Attribute and Attribute2 then
            local v106 = child:GetAttribute("Bot") == true;
            local v107 = {
                id = Attribute,
                place = Attribute2,
                bot = v106,
                name = child:GetAttribute("RacerName") or "?"
            };
            table.insert(v104, v107);

            if not v105 then
                if v106 then
                    v105 = not u61[Attribute];
                else
                    v105 = v106;
                end;
            end;
        end;
    end;

    table.sort(v104, function(p108, p109) -- Line: 465
        return p108.place < p109.place;
    end);
    u96 = v104;

    if v105 then
        for _, v in Targeting.racers() do
            local v110 = Targeting.userIdOf(v);

            if Targeting.isBot(v) and not u61[v110] then
                u61[v110] = takeHead(v);
            end;
        end;
    end;
end;

task.spawn(function() -- Line: 479
    -- upvalues: copyStandings (copy)
    while true do
        copyStandings();
        task.wait(0.25);
    end;
end);
LocalPlayer:GetAttributeChangedSignal("InRace"):Connect(function() -- Line: 486
    -- upvalues: LocalPlayer (copy), u74 (ref), RaceFinish (copy), Board (copy), u75 (ref)
    if not LocalPlayer:GetAttribute("InRace") then
        if u74 then
            RaceFinish.cards = "done";
        end;

        u74 = nil;
        Board.Visible = false;

        if u75 then
            u75:Disconnect();
            u75 = nil;
        end;
    end;
end);
local Attribute = workspace:GetAttribute("RaceState");
workspace:GetAttributeChangedSignal("RaceState"):Connect(function() -- Line: 493
    -- upvalues: Attribute (ref), LocalPlayer (copy), u96 (ref), RaceFinish (copy), u97 (ref), finish (copy), show (copy), u74 (ref), Board (copy), u75 (ref), u61 (copy)
    local v111 = Attribute;
    Attribute = workspace:GetAttribute("RaceState");

    if v111 == "Racing" and Attribute == "Idle" then
        if not LocalPlayer:GetAttribute("InRace") then
            return;
        end;

        local v112 = u96;
        task.wait(0.1);
        local os_clock_ret = os.clock();

        while RaceFinish.busy or not u97 and os.clock() - os_clock_ret < 1 do
            task.wait();
        end;

        if Attribute == "Idle" and (u96 == v112 and LocalPlayer:GetAttribute("InRace")) then
            finish(v112);
            show(v112);
        end;
    elseif Attribute == "Intro" then
        if u74 then
            RaceFinish.cards = "done";
        end;

        u74 = nil;
        Board.Visible = false;

        if u75 then
            u75:Disconnect();
            u75 = nil;
        end;

        u96 = {};
        u97 = nil;
        table.clear(u61);
    end;
end);