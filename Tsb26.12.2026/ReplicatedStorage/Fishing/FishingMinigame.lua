-- ModuleScript: FishingMinigame
-- Path: ReplicatedStorage/Fishing/FishingMinigame

-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local Effects = require(script.Parent:WaitForChild("Effects"));
local u1 = {};
u1.__index = u1;
local ReelBar = script.Parent:WaitForChild("Assets"):WaitForChild("ReelBar");
u1.FishTint = "rbxassetid://85157432252768";
local u2 = {
    Difficulty = 1,
    HookSize = 0.28,
    StartProgress = 0.3,
    GainRate = 0.22,
    LossRate = 0.14,
    CrankSpeed = 900,
    BarSpeed = 1,
    Scale = 1,
    FollowGap = 16,
    FollowWidth = 2,
    WorldHeight = 5,
    WorldOffset = Vector3.new(-3.2, 0.3, 0.6),
    WorldQuality = 2,
    MirrorTimeout = 3,
    Position = UDim2.fromScale(0.5, 0.5)
};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(235, 80, 80);
local Vector2_new_ret = Vector2.new(38, 20);

local function make(p3: string, p4: table, p5: userdata?) -- Line: 41
    local Instance_new_ret = Instance.new(p3);

    for i, v in p4 do
        Instance_new_ret[i] = v;
    end;

    if p5 then
        Instance_new_ret.Parent = p5;
    end;

    return Instance_new_ret;
end;

function u1.new(p6: userdata, p7: table?) -- Line: 48
    -- upvalues: u1 (copy), u2 (copy), Effects (copy), ReelBar (copy)
    local v8 = setmetatable({}, u1);
    local table_clone_ret = table.clone(u2);

    for i, v in p7 or {} do
        table_clone_ret[i] = v;
    end;

    v8.Config = table_clone_ret;
    v8.Angle = 0;
    local v9 = nil;
    local v10;

    if table_clone_ret.World then
        local WorldQuality = table_clone_ret.WorldQuality;
        local v11 = 456 * WorldQuality / table_clone_ret.WorldHeight;
        local v12 = {
            Name = "FishingMinigamePanel",
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            CastShadow = false,
            Transparency = 1,
            Size = Vector3.new(267 * WorldQuality / v11, 580 * WorldQuality / v11, 0.05)
        };
        local v13 = Effects.folder();
        v9 = Instance.new("Part");

        for i, v in v12 do
            v9[i] = v;
        end;

        if v13 then
            v9.Parent = v13;
        end;

        local v14 = {
            Name = "FishingMinigame",
            ResetOnSpawn = false,
            LightInfluence = 0,
            Enabled = false,
            Adornee = v9,
            Face = Enum.NormalId.Front,
            SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud,
            PixelsPerStud = v11,
            AlwaysOnTop = table_clone_ret.OnTop == true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        };
        v10 = Instance.new("SurfaceGui");

        for i, v in v14 do
            v10[i] = v;
        end;

        if p6 then
            v10.Parent = p6;
        end;
    else
        local v15 = {
            Name = "FishingMinigame",
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = 10,
            Enabled = false,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        };
        v10 = Instance.new("ScreenGui");

        for i, v in v15 do
            v10[i] = v;
        end;

        if p6 then
            v10.Parent = p6;
        end;
    end;

    local v16 = ReelBar:Clone();
    v16.Name = "Root";
    v16.Position = table_clone_ret.Position;
    local UIScale = v16.UIScale;
    local v17;

    if table_clone_ret.World then
        v17 = table_clone_ret.WorldQuality;
    else
        v17 = table_clone_ret.Scale;
    end;

    UIScale.Scale = v17;
    local Bar = v16.Bar;
    local Progress = v16.Progress;
    local Rod = v16.Rod;
    local CrankHolder = v16.CrankHolder;
    local Track = Bar.Track;
    local Flash = Bar.Flash;
    local Green = Bar.Green;
    local Bar2 = Bar.Bar;
    local Hook = Track.Hook;
    local Fish = Track.Fish;
    local Glint = Flash.Glint;
    local Fill = Progress.Frame.Fill;
    Hook.Size = UDim2.fromScale(1, table_clone_ret.HookSize);
    local v18 = {};

    for _, v in { 1, -1 } do
        local v19;

        if v == 1 then
            v19 = Bar.ArrowUp;
        else
            v19 = Bar.ArrowDown;
        end;

        table.insert(v18, {
            scale = 1,
            from = 1,
            to = 1,
            start = 0,
            image = v19,
            dir = v
        });
    end;

    local FishColor = table_clone_ret.FishColor;

    if typeof(FishColor) == "Color3" then
        FishColor = ColorSequence.new(FishColor);
    end;

    local v20;

    if typeof(FishColor) == "ColorSequence" then
        Fish.Image = u1.FishTint;
        local v21 = {
            Name = "Colour",
            Color = FishColor,
            Rotation = table_clone_ret.FishAngle or 90
        };
        v20 = Instance.new("UIGradient");

        for i, v in v21 do
            v20[i] = v;
        end;

        if Fish then
            v20.Parent = Fish;
        end;
    else
        v20 = nil;
    end;

    v16.Parent = v10;
    local Position = Bar.Position;
    v8.Gui = v10;
    v8.Panel = v9;
    v8.Root = v16;
    v8.Bar = Bar;
    v8.BarAt = Position;
    v8.Frame = Bar2;
    v8.Flash = Flash;
    v8.ProgFill = Fill;
    v8.Hook = Hook;
    v8.Fish = Fish;
    v8.Handle = CrankHolder;
    local UIStroke = Green.UIStroke;
    local BackgroundTransparency = Green.BackgroundTransparency;
    v8.Glow = Green;
    v8.GlowStroke = UIStroke;
    v8.GlowT = BackgroundTransparency;
    local Scale = UIScale.Scale;
    v8.UIScale = UIScale;
    v8.BaseScale = Scale;
    v8.Glint = Glint;
    v8.Rise = 0;
    v8.FishGradient = v20;
    v8.FishSize = Fish.Size.X.Offset;
    v8.Pop = 1;
    v8.Arrows = v18;
    v8.Fadables = {
        { Progress, "ImageTransparency", 0 },
        { Fill, "BackgroundTransparency", 0 },
        { Fill.UIStroke, "Transparency", Fill.UIStroke.Transparency },
        { Bar2, "ImageTransparency", 0 },
        { Hook, "ImageTransparency", 0 },
        { Fish, "ImageTransparency", 0 },
        { Rod, "ImageTransparency", 0 },
        { CrankHolder.Crank, "ImageTransparency", 0 }
    };

    for _, v in v18 do
        table.insert(v8.Fadables, { v.image, "ImageTransparency", 0 });
    end;

    v8:_setCrank(0);

    return v8;
end;

function u1._setFade(p22: table, p23: number) -- Line: 112
    for _, v in p22.Fadables do
        v[1][v[2]] = v[3] + (1 - v[3]) * p23;
    end;
end;

function u1._setCrank(p24: table, p25: number) -- Line: 118
    p24.Handle.Rotation = p25;
end;

function u1._place(p26: table, p27: number) -- Line: 122
    local Config = p26.Config;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if p26.Panel then
        local World = Config.World;
        p26.Root.Position = UDim2.new(0.5, p27 * Config.WorldQuality, 0.5, p26.Rise * Config.WorldQuality);

        if not (World and (World.Parent and workspace_CurrentCamera)) then
            return;
        end;

        local v28 = workspace_CurrentCamera.CFrame.RightVector * Vector3.new(1, 0, 1);
        local v29 = v28.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or v28.Unit;
        local v30 = v29:Cross(Vector3.new(0, 1, 0));
        local WorldOffset = Config.WorldOffset;
        local v31 = World.Position + v29 * WorldOffset.X + Vector3.new(0, 1, 0) * WorldOffset.Y + v30 * WorldOffset.Z;
        p26.Panel.CFrame = CFrame.lookAt(v31, v31 - workspace_CurrentCamera.CFrame.LookVector, workspace_CurrentCamera.CFrame.UpVector);

        return;
    end;

    local Follow = Config.Follow;

    if not (Follow and (Follow.Parent and workspace_CurrentCamera)) then
        p26.Root.Position = Config.Position + UDim2.fromOffset(p27, p26.Rise);

        return;
    end;

    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local AbsoluteSize = p26.Root.AbsoluteSize;
    local v32 = workspace_CurrentCamera:WorldToViewportPoint(Follow.Position - workspace_CurrentCamera.CFrame.RightVector * Config.FollowWidth);
    local v33 = workspace_CurrentCamera:WorldToViewportPoint(Follow.Position);
    local v34 = v32.X - Config.FollowGap - AbsoluteSize.X / 2;
    local v35 = AbsoluteSize.X / 2;
    local math_max_ret = math.max(AbsoluteSize.X / 2, ViewportSize.X - AbsoluteSize.X / 2);
    local math_clamp_ret = math.clamp(v34, v35, math_max_ret);
    local Y = v33.Y;
    local v36 = AbsoluteSize.Y / 2;
    local math_max_ret2 = math.max(AbsoluteSize.Y / 2, ViewportSize.Y - AbsoluteSize.Y / 2);
    local math_clamp_ret2 = math.clamp(Y, v36, math_max_ret2);
    p26.Root.Position = UDim2.fromOffset(math_clamp_ret + p27, math_clamp_ret2 + p26.Rise);
end;

local function isReel(p37: userdata) -- Line: 150
    return (p37.UserInputType == Enum.UserInputType.MouseButton1 or (p37.UserInputType == Enum.UserInputType.Touch or (p37.KeyCode == Enum.KeyCode.Space or (p37.KeyCode == Enum.KeyCode.ButtonR2 or p37.KeyCode == Enum.KeyCode.ButtonA)))) and true or p37.KeyCode == Enum.KeyCode.ButtonB;
end;

local function backOut(p38: number) -- Line: 155
    local v39 = p38 - 1;

    return v39 * 3.382212 * v39 * v39 + 1 + v39 * 2.382212 * v39;
end;

local function easeOut(p40: number) -- Line: 161
    return 1 - (1 - p40) ^ 3;
end;

function u1._intro(p41: table, p42: number) -- Line: 165
    -- upvalues: Color3_new_ret (copy)
    if p41.IntroDone then
        return false;
    end;

    local math_min_ret = math.min(p42 / 0.5, 1);
    local v43 = math_min_ret - 1;
    p41.UIScale.Scale = p41.BaseScale * ((v43 * 3.382212 * v43 * v43 + 1 + v43 * 2.382212 * v43) * 0.45 + 0.55);
    p41.Rise = (1 - (1 - (1 - math_min_ret) ^ 3)) * 26;
    p41:_setFade(1 - (1 - (1 - math.min(math_min_ret * 1.8, 1)) ^ 3));
    p41.Angle = (1 - (1 - math_min_ret) ^ 3) * -360;
    local math_clamp_ret = math.clamp((math_min_ret - 0.45) / 0.55, 0, 1);
    local v44;

    if math_clamp_ret > 0 then
        local v45 = math_clamp_ret - 1;
        v44 = v45 * 3.382212 * v45 * v45 + 1 + v45 * 2.382212 * v45;
    else
        v44 = 0;
    end;

    p41.Pop = v44;
    p41.Fish.Size = UDim2.fromOffset(p41.FishSize * p41.Pop, p41.FishSize * p41.Pop);
    local math_clamp_ret2 = math.clamp((math_min_ret - 0.5) / 0.5, 0, 1);
    local v46;

    if math_clamp_ret2 > 0 then
        v46 = math_clamp_ret2 < 1;
    else
        v46 = false;
    end;

    p41.Glint.Enabled = v46;
    p41.Glint.Offset = Vector2.new(0, 1.2 - (1 - (1 - math_clamp_ret2) ^ 3) * 2.4);
    p41.Flash.BackgroundColor3 = Color3_new_ret;
    p41.Flash.BackgroundTransparency = math_clamp_ret2 > 0 and math_clamp_ret2 < 1 and 0.3 or 1;

    if math_min_ret >= 1 then
        p41:_introDone();
    end;

    return math_min_ret < 1;
end;

function u1._introDone(p47) -- Line: 184
    p47.IntroDone = true;
    p47.UIScale.Scale = p47.BaseScale;
    p47.Rise = 0;
    p47:_setFade(0);
    p47.Pop = 1;
    p47.Fish.Size = UDim2.fromOffset(p47.FishSize, p47.FishSize);
    p47.Glint.Enabled = false;
    p47.Flash.BackgroundTransparency = 1;
end;

function u1._show(p48) -- Line: 195
    -- upvalues: Color3_new_ret (copy)
    p48.IntroDone = false;
    p48.Flash.BackgroundTransparency = 1;
    p48.Frame.ImageColor3 = Color3_new_ret;
    p48.Glow.Visible = false;
    p48:_intro(0);
    p48:_place(0);
    p48.Gui.Enabled = true;
end;

function u1._draw(p49: table, p50: number, p51: number, p52: number, p53: number, p54: boolean, p55: boolean) -- Line: 205
    p49.Hook.Position = UDim2.fromScale(0, 1 - p50);
    p49.Fish.Position = UDim2.fromScale(0.5, 1 - p51);
    p49.Fish.Rotation = not p54 and 0 or math.sin(p53 * 18) * 10;
    local FishSpin = p49.Config.FishSpin;

    if p49.FishGradient and (FishSpin and FishSpin ~= 0) then
        p49.FishGradient.Rotation = ((p49.Config.FishAngle or 90) + p53 * FishSpin) % 360;
    end;

    p49.ProgFill.Position = UDim2.fromScale(0, 1 - p52);
    p49.ProgFill.Size = UDim2.fromScale(1, p52);
    p49:_setCrank(p49.Angle);
    local v56 = (not p54 or p55) and 0 or (math.random() - 0.5) * 2.4;
    p49.Bar.Position = p49.BarAt + UDim2.fromOffset(v56, 0);
end;

function u1._arrows(p57: table, p58: number, p59: number) -- Line: 220
    -- upvalues: Vector2_new_ret (copy)
    for _, v in p57.Arrows do
        local v60 = v.dir == p58 and 1.15 or 1;

        if v60 ~= v.to then
            v.from = v.scale;
            v.to = v60;
            v.start = p59;
        end;

        local math_min_ret = math.min((p59 - v.start) / 0.18, 1);
        local v61;

        if v.to > v.from then
            local v62 = math_min_ret - 1;
            v61 = v62 * 3.382212 * v62 * v62 + 1 + v62 * 2.382212 * v62;
        else
            v61 = 1 - (1 - math_min_ret) ^ 3;
        end;

        v.scale = v.from + (v.to - v.from) * v61;
        v.image.Size = UDim2.fromOffset(Vector2_new_ret.X * v.scale, Vector2_new_ret.Y * v.scale);
    end;
end;

function u1._ending(p63: table, p64: number, p65: boolean) -- Line: 230
    -- upvalues: Color3_fromRGB_ret (copy), Color3_new_ret (copy)
    local v66 = math.max(0, 1 - p64 / 0.7) * math.min(1, p64 / 0.06);
    local math_clamp_ret = math.clamp((p64 - 0.35) / 0.35, 0, 1);
    local v67 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    p63:_setFade(v67);
    local v68 = v66 * (1 - v67);

    if p65 then
        p63.Glow.Visible = true;
        p63.Glow.BackgroundTransparency = 1 - (1 - p63.GlowT) * v68;
        p63.GlowStroke.Transparency = 1 - v68;
    else
        p63.Flash.BackgroundColor3 = Color3_fromRGB_ret;
        p63.Flash.BackgroundTransparency = 1 - v68 * 0.28;
        p63.Frame.ImageColor3 = Color3_new_ret:Lerp(Color3_fromRGB_ret, v66);
    end;

    p63:_place((p65 or p64 >= 0.4) and 0 or math.sin(p64 * 70) * 5 * (1 - p64 / 0.4));

    return p64 >= 0.75;
end;

function u1.Play(p69) -- Line: 250
    -- upvalues: u1 (copy), UserInputService (copy), isReel (copy), RunService (copy)
    local Config = p69.Config;
    local HookSize = Config.HookSize;
    local Difficulty = Config.Difficulty;
    local v70 = {
        hv = 0,
        fish = 0.5,
        fv = 0,
        target = 0.5,
        tTimer = 0,
        hook = 0.5 - HookSize / 2,
        prog = Config.StartProgress
    };
    local u71 = false;
    u1.Pressed = false;
    p69:_show();
    local v75 = { UserInputService.InputBegan:Connect(function(p72, p73) -- Line: 260
            -- upvalues: isReel (ref), u71 (ref)
            if isReel(p72) and (not p73 or p72.UserInputType ~= Enum.UserInputType.Keyboard) then
                u71 = true;
            end;
        end), UserInputService.InputEnded:Connect(function(p74) -- Line: 263
            -- upvalues: isReel (ref), u71 (ref)
            if isReel(p74) then
                u71 = false;
            end;
        end) };
    local v76 = 0;
    local v77 = nil;
    local v78 = 0;

    while true do
        local v79 = RunService.RenderStepped:Wait();
        local math_min_ret = math.min(v79, 0.05);
        v76 = v76 + math_min_ret;

        if not (v77 or (not Config.StillOn or Config.StillOn())) then
            break;
        end;

        local v80 = u71 or u1.Pressed == true;
        local v81 = p69:_intro(v76);
        local v82;

        if v77 or v81 then
            v82 = true;
        else
            v70.hv = v70.hv + (v80 and 2.6 or -2.2) * Config.BarSpeed * math_min_ret;
            v70.hv = v70.hv * 0.35 ^ math_min_ret;
            v70.hook = v70.hook + v70.hv * math_min_ret;
            local v83 = 1 - HookSize;

            if v70.hook < 0 then
                v70.hook = 0;
                v70.hv = math.abs(v70.hv) <= 0.15 and 0 or -v70.hv * 0.35;
            end;

            if v83 < v70.hook then
                v70.hook = v83;
                v70.hv = math.min(0, v70.hv);
            end;

            v70.tTimer = v70.tTimer - math_min_ret;

            if v70.tTimer <= 0 then
                v70.target = 0.06 + math.random() * 0.88;
                v70.tTimer = (0.5 + math.random() * 1.4) / Difficulty;
            end;

            v70.fv = v70.fv + (v70.target - v70.fish) * 9 * Difficulty * math_min_ret;
            v70.fv = v70.fv * 0.08 ^ math_min_ret;
            v70.fish = math.clamp(v70.fish + v70.fv * math_min_ret, 0.04, 0.96);

            if v70.fish >= v70.hook then
                v82 = v70.fish <= v70.hook + HookSize;
            else
                v82 = false;
            end;

            local v84;

            if v82 then
                v84 = Config.GainRate;
            else
                v84 = -Config.LossRate * Difficulty;
            end;

            v70.prog = v70.prog + v84 * math_min_ret;

            if v70.prog >= 1 then
                v70.prog = 1;
                v78 = v76;
                v77 = "win";
            end;

            if v70.prog <= 0 then
                v70.prog = 0;
                v78 = v76;
                v77 = "lose";
            end;

            if v77 and Config.OnResult then
                task.spawn(Config.OnResult, v77 == "win");
            end;

            if v80 then
                p69.Angle = p69.Angle - Config.CrankSpeed * math_min_ret;
            end;

            if Config.OnStep then
                Config.OnStep(v70.hook, v70.fish, v70.prog, p69.Angle, v80);
            end;
        end;

        p69:_draw(v70.hook, v70.fish, v70.prog, v76, not v77, v82);
        p69:_arrows((v77 or v81) and 0 or (v80 and 1 or -1), v76);

        if v77 then
            if p69:_ending(v76 - v78, v77 == "win") then
                break;
            end;
        else
            p69:_place(0);
        end;
    end;

    for _, v in v75 do
        v:Disconnect();
    end;

    p69.Gui.Enabled = false;

    if v77 == nil then
        return nil;
    end;

    return v77 == "win";
end;

function u1.SetState(p85: table, p86: number, p87: number, p88: number, p89: number) -- Line: 314
    local State = p85.State;
    local v90;

    if State == nil then
        v90 = false;
    else
        v90 = p89 < State.angle - 0.001;
    end;

    p85.Holding = v90;
    p85.State = {
        hook = p86,
        fish = p87,
        prog = p88,
        angle = p89
    };
    p85.StateAt = os.clock();
end;

function u1.End(p91: table, p92: boolean?) -- Line: 321
    if p91.Result then
        return;
    end;

    p91.Result = p92 == nil and "stop" or (p92 and "win" or "lose");
end;

function u1.Mirror(p93) -- Line: 326
    -- upvalues: RunService (copy)
    local Config = p93.Config;
    local HookSize = Config.HookSize;
    local v94 = {
        fish = 0.5,
        angle = 0,
        hook = 0.5 - HookSize / 2,
        prog = Config.StartProgress
    };
    local State = p93.State;

    if State then
        v94 = table.clone(State);
    end;

    p93.StateAt = p93.StateAt or os.clock();
    p93:_show();
    local v95 = 0;
    local v96 = nil;

    while true do
        local v97 = RunService.RenderStepped:Wait();
        local math_min_ret = math.min(v97, 0.05);
        v95 = v95 + math_min_ret;
        local Result = p93.Result;

        if Result == "stop" or not Result and os.clock() - p93.StateAt > Config.MirrorTimeout then
            break;
        end;

        local State2 = p93.State;

        if State2 and not Result then
            local v98 = 1 - math.exp(-math_min_ret * 18);
            v94.hook = v94.hook + (State2.hook - v94.hook) * v98;
            v94.fish = v94.fish + (State2.fish - v94.fish) * v98;
            v94.prog = v94.prog + (State2.prog - v94.prog) * v98;
            v94.angle = v94.angle + (State2.angle - v94.angle) * v98;
        end;

        if Result then
            v96 = v96 or v95;
            v94.prog = Result == "win" and 1 or 0;

            if not p93.IntroDone then
                p93:_introDone();
            end;
        else
            p93:_intro(v95);
        end;

        p93.Angle = v94.angle;
        local v99;

        if v94.fish >= v94.hook then
            v99 = v94.fish <= v94.hook + HookSize;
        else
            v99 = false;
        end;

        p93:_draw(v94.hook, v94.fish, v94.prog, v95, not Result, v99);
        p93:_arrows((Result or not p93.IntroDone) and 0 or (p93.Holding and 1 or -1), v95);

        if Result then
            if p93:_ending(v95 - v96, Result == "win") then
                break;
            end;
        else
            p93:_place(0);
        end;
    end;

    p93.Gui.Enabled = false;

    if p93.Result == "win" then
        return true;
    end;

    if p93.Result == "lose" then
        return false;
    end;

    return nil;
end;

function u1.Destroy(p100) -- Line: 372
    p100.Gui:Destroy();

    if p100.Panel then
        p100.Panel:Destroy();
    end;
end;

return u1;