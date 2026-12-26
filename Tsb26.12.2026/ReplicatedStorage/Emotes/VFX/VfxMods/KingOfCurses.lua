-- ModuleScript: KingOfCurses
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses

-- Decompiled with Potassium's decompiler.

local v1 = {};
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Kit = script:WaitForChild("Kit");
local u2 = { { 15, "F15" }, { 90, "F90" }, { 487, "F487" }, { 698, "F698" }, { 840, "F840" } };
local u3 = { "Left Arm", "Right Arm", "Left Leg", "Right Leg" };
local u4 = {};

local function frameFunction(p5) -- Line: 25
    -- upvalues: u4 (copy), Kit (copy)
    if not u4[p5] then
        u4[p5] = require(Kit.Sukuna[p5]);
    end;

    return u4[p5];
end;

local function setEnabled(p6, p7) -- Line: 32
    for _, v in ipairs(p6) do
        if v.Parent then
            v.Enabled = p7;
        end;
    end;
end;

local function buildOverlay(p8, p9) -- Line: 40
    local v10 = p8:FindFirstChildOfClass("PlayerGui");

    if not v10 then
        return nil;
    end;

    local KingOfCursesFrames = v10:FindFirstChild("KingOfCursesFrames");

    if KingOfCursesFrames then
        KingOfCursesFrames:Destroy();
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "KingOfCursesFrames";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 1000;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local Frame = Instance.new("Frame");
    Frame.Name = "Holder";
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame.BorderSizePixel = 0;
    Frame.Visible = false;
    Frame.ZIndex = 1;
    Frame.Parent = ScreenGui;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Frame";
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ScaleType = Enum.ScaleType.Stretch;
    ImageLabel.ZIndex = 2;
    ImageLabel.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Pins";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromOffset(2, 2);
    Frame2.Position = UDim2.fromOffset(0, 0);
    Frame2.Parent = ScreenGui;

    for _, v in ipairs(p9.ids) do
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Size = UDim2.fromOffset(2, 2);
        ImageLabel2.ImageTransparency = 0.995;
        ImageLabel2.Image = "rbxassetid://" .. tostring(v);
        ImageLabel2.Parent = Frame2;
    end;

    ScreenGui.Parent = v10;

    return {
        shown = 0,
        gui = ScreenGui,
        holder = Frame,
        label = ImageLabel
    };
end;

function v1.FirstEvent(p11) -- Line: 95
    -- upvalues: Players (copy), Kit (copy), u3 (copy), setEnabled (copy), buildOverlay (copy), RunService (copy), u2 (copy), u4 (copy)
    local Char = p11.Char;
    local RealAnim = p11.RealAnim;
    local Bind = p11.Bind;
    local u12;

    if Char then
        u12 = Char:FindFirstChild("HumanoidRootPart");
    else
        u12 = Char;
    end;

    if not (u12 and RealAnim) then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local u13;

    if LocalPlayer == nil then
        u13 = false;
    else
        u13 = Char == LocalPlayer.Character;
    end;

    local ZLib = require(Kit.Utils.ZLib);
    local Folder = Instance.new("Folder");
    Folder.Name = "KingOfCursesFX";
    Folder.Parent = workspace:WaitForChild("Thrown");
    local u14 = {
        alive = true,
        root = u12,
        effects = Folder,
        isme = u13
    };
    local u15 = {};
    local u16 = {};

    local function track(p17) -- Line: 121
        -- upvalues: u15 (copy)
        if typeof(p17) == "Instance" then
            table.insert(u15, p17);
        end;

        return p17;
    end;

    function u14.CCFlash(p18) -- Line: 128
        -- upvalues: u13 (copy), u14 (copy), ZLib (copy), u15 (copy)
        if u13 and u14.alive then
            local v19 = ZLib.Lighting.CCFlash(p18);

            if typeof(v19) == "Instance" then
                table.insert(u15, v19);
            end;

            return v19;
        end;
    end;

    u14.Lighting = setmetatable({}, {
        __index = function(p20, u21) -- Line: 135, Name: __index
            -- upvalues: u14 (copy), ZLib (copy), u15 (copy)
            return function(p22) -- Line: 136
                -- upvalues: u14 (ref), u21 (copy), ZLib (ref), u15 (ref)
                if not u14.alive then
                    return nil;
                end;

                if u21 == "CCFlash" then
                    return u14.CCFlash(p22);
                end;

                local v23 = ZLib.Lighting[u21](p22);

                if typeof(v23) == "Instance" then
                    table.insert(u15, v23);
                end;

                return v23;
            end;
        end
    });

    function u14.GroupEmit(p24, p25) -- Line: 148
        -- upvalues: u14 (copy), Folder (copy), ZLib (copy)
        if u14.alive and Folder.Parent then
            return ZLib.MeshEmit:GroupEmit(p24, p25, Folder);
        end;
    end;

    function u14.shake(p26, p27) -- Line: 154
        -- upvalues: u13 (copy), u14 (copy)
        if u13 and u14.alive then
            shared.repfire({
                Effect = "Camshake",
                Intensity = p26,
                Last = p27
            });
        end;
    end;

    function u14.rumble(u28, u29) -- Line: 160
        -- upvalues: u13 (copy), u14 (copy)
        if not u13 then
            return;
        end;

        task.spawn(function() -- Line: 164
            -- upvalues: u14 (ref), u29 (copy), u28 (copy)
            local os_clock_ret = os.clock();

            while u14.alive and os.clock() - os_clock_ret < u29 do
                u14.shake(u28, 0.2);
                task.wait(0.2);
            end;
        end);
    end;

    local u30 = nil;

    function u14.slashes() -- Line: 174
        -- upvalues: u30 (ref), Folder (copy)
        if not (u30 and u30.Parent) then
            u30 = Instance.new("Model");
            u30.Name = "Slashes";
            local Highlight = Instance.new("Highlight");
            Highlight.FillColor = Color3.new(0, 0, 0);
            Highlight.FillTransparency = 0;
            Highlight.OutlineColor = Color3.new(1, 1, 1);
            Highlight.OutlineTransparency = 0;
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.Parent = u30;
            u30.Parent = Folder;
        end;

        return u30;
    end;

    function u14.clearSlashes() -- Line: 190
        -- upvalues: u30 (ref)
        if u30 then
            u30:Destroy();
            u30 = nil;
        end;
    end;

    u14.Particles = {};

    for _, v in ipairs({ "Emit", "Enable", "Disable" }) do
        u14.Particles[v] = function(p31, p32, ...) -- Line: 199
            -- upvalues: u14 (copy), ZLib (copy), v (copy)
            if u14.alive and p32 ~= nil then
                return ZLib.Particles[v](ZLib.Particles, p32, ...);
            end;
        end;
    end;

    function u14.find(...) -- Line: 206
        -- upvalues: Char (copy)
        local v33 = Char;

        for _, v in ipairs({ ... }) do
            if v33 then
                v33 = v33:FindFirstChild(v);
            end;
        end;

        return v33;
    end;

    function u14.EnableLimbFx(p34, p35) -- Line: 214
        -- upvalues: u3 (ref), Char (copy), setEnabled (ref)
        local v36 = {};

        for _, v in ipairs(u3) do
            local v37 = Char:FindFirstChild(v);

            if v37 then
                for _, child in ipairs(v37:GetChildren()) do
                    if child:GetAttribute("KOCFX") then
                        local v38 = child;
                        local v39 = { child };

                        for _, descendant in ipairs(child:GetDescendants()) do
                            table.insert(v39, descendant);
                        end;

                        for _, v2 in ipairs(v39) do
                            local v40 = v2:IsA("Trail") or v2:IsA("Beam");

                            if p34 == "aura" and (v2:IsA("ParticleEmitter") or v40) or p34 == "trail" and (v40 and v38.Name == "Trail") then
                                table.insert(v36, v2);
                            end;
                        end;
                    end;
                end;
            end;
        end;

        for _, v in ipairs(v36) do
            if v.Parent then
                v.Enabled = true;
            end;
        end;

        if p35 and p35 > 0 then
            task.delay(p35, setEnabled, v36, false);
        end;
    end;

    local u41 = nil;

    local function findCamRig() -- Line: 242
        -- upvalues: u41 (ref), Char (copy)
        if u41 and u41.Parent == Char then
            return u41;
        end;

        u41 = nil;

        for _, child in ipairs(Char:GetChildren()) do
            if child:IsA("Model") and child:GetAttribute("CameraModel") then
                u41 = child;
                break;
            end;
        end;

        return u41;
    end;

    local u42 = nil;

    local function findCamTrack() -- Line: 257
        -- upvalues: u42 (ref), findCamRig (copy)
        if u42 and u42.IsPlaying then
            return u42;
        end;

        u42 = nil;
        local v43 = findCamRig();

        if v43 then
            v43 = v43:FindFirstChildOfClass("AnimationController");
        end;

        if v43 then
            v43 = v43:FindFirstChildOfClass("Animator");
        end;

        if v43 then
            for _, v in ipairs(v43:GetPlayingAnimationTracks()) do
                if string.find(v.Animation.AnimationId, "92851175279950", 1, true) then
                    u42 = v;
                    break;
                end;
            end;
        end;

        return u42;
    end;

    local u44 = nil;
    local u45 = nil;

    if u13 then
        local Frames = script:FindFirstChild("Frames");

        if Frames then
            u45 = require(Frames);
            u44 = buildOverlay(LocalPlayer, u45);
        end;
    end;

    local u46 = nil;

    if u13 then
        local v47 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v47 then
            local KingOfCursesFade = v47:FindFirstChild("KingOfCursesFade");

            if KingOfCursesFade then
                KingOfCursesFade:Destroy();
            end;

            local ScreenGui = Instance.new("ScreenGui");
            ScreenGui.Name = "KingOfCursesFade";
            ScreenGui.IgnoreGuiInset = true;
            ScreenGui.ResetOnSpawn = false;
            ScreenGui.DisplayOrder = 1001;
            local Frame = Instance.new("Frame");
            Frame.Name = "Black";
            Frame.Size = UDim2.fromScale(1, 1);
            Frame.BackgroundColor3 = Color3.new(0, 0, 0);
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.Parent = ScreenGui;
            ScreenGui.Parent = v47;
            u46 = {
                gui = ScreenGui,
                black = Frame
            };
        end;
    end;

    local function holdCameraSnap() -- Line: 311
        -- upvalues: u46 (ref), Char (copy)
        if u46 and not u46.marker then
            local Folder2 = Instance.new("Folder");
            Folder2.Name = "NoSmoothTransition";
            Folder2.Parent = Char;
            u46.marker = Folder2;
        end;
    end;

    local function releaseFade() -- Line: 320
        -- upvalues: u46 (ref), Char (copy), findCamRig (copy)
        if not u46 or u46.released then
            return;
        end;

        u46.released = true;

        if u46 and not u46.marker then
            local Folder2 = Instance.new("Folder");
            Folder2.Name = "NoSmoothTransition";
            Folder2.Parent = Char;
            u46.marker = Folder2;
        end;

        u46.black.BackgroundTransparency = 0;
        local v48 = findCamRig();

        if v48 then
            v48:SetAttribute("ForceDestroy", true);
        end;

        local u49 = u46;
        task.delay(0.1, function() -- Line: 332
            -- upvalues: u49 (copy)
            if not u49.gui.Parent then
                return;
            end;

            local v50 = game:GetService("TweenService"):Create(u49.black, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            });
            v50:Play();
            v50.Completed:Wait();
            u49.gui:Destroy();

            if u49.marker then
                u49.marker:Destroy();
            end;
        end);
    end;

    local function updateFade(p51) -- Line: 346
        -- upvalues: u46 (ref), u45 (ref), releaseFade (copy)
        if not u46 or u46.released then
            return;
        end;

        local v52 = 0;

        if u45 and (p51 >= 232 and p51 < u45.first) then
            v52 = (p51 - 232) / (u45.first - 232);
        elseif p51 >= 1008 then
            v52 = math.clamp((p51 - 1008) / 18, 0, 1);
        end;

        local v53 = v52 * v52 * (3 - v52 * 2);
        u46.black.BackgroundTransparency = 1 - v53;

        if p51 >= 1008 and v53 >= 1 then
            releaseFade();
        end;
    end;

    local function updateOverlay(p54) -- Line: 363
        -- upvalues: u44 (ref), u45 (ref)
        if not u44 then
            return;
        end;

        if u45.first <= p54 and p54 < u45.last then
            local v55 = #u45.ids;
            local hold = u45.hold;
            local see = u45.see;
            local v56;

            if hold and (see and p54 < hold) then
                local v57 = math.floor((p54 - u45.first) / (hold - u45.first) * (see - 1)) + 1;
                v56 = math.clamp(v57, 1, see - 1);
            elseif hold and see then
                local v58 = see + math.floor((p54 - hold) / (u45.last - hold) * (v55 - see + 1));
                v56 = math.clamp(v58, see, v55);
            else
                local v59 = math.floor((p54 - u45.first) / (u45.last - u45.first) * v55) + 1;
                v56 = math.clamp(v59, 1, v55);
            end;

            if u44.shown ~= v56 then
                u44.shown = v56;
                u44.label.Image = "rbxassetid://" .. tostring(u45.ids[v56]);
                local v60 = u45.edges and u45.edges[v56];

                if v60 then
                    u44.holder.BackgroundColor3 = v60;
                end;

                u44.holder.BackgroundTransparency = u45.see and u45.see <= v56 and 1 or 0;
            end;

            if not u44.holder.Visible then
                u44.holder.Visible = true;
            end;
        elseif u44.holder.Visible then
            u44.holder.Visible = false;
        end;
    end;

    local u61 = false;
    local u62 = false;

    local function revealMask() -- Line: 397
        -- upvalues: Char (copy)
        local Mask = Char:FindFirstChild("Mask");

        if not (Mask and Mask:IsA("BasePart")) then
            return false;
        end;

        Mask.Transparency = 0;

        return true;
    end;

    local function revealArms() -- Line: 405
        -- upvalues: Char (copy)
        local v63 = Char:FindFirstChild("ArmsSkin") or Char:FindFirstChild("Arms");

        if not v63 then
            return false;
        end;

        for _, v in ipairs({ "Right Arm", "Left Arm" }) do
            local v64 = v63:FindFirstChild(v);

            if v64 then
                v64.Transparency = 0;
            end;
        end;

        for _, child in ipairs(v63:GetChildren()) do
            if child:GetAttribute("Shown") then
                child.Transparency = child:GetAttribute("Shown");
            end;
        end;

        local Mask = Char:FindFirstChild("Mask");

        if Mask and Mask:IsA("BasePart") then
            Mask.Transparency = 0;
        end;

        return true;
    end;

    local u65 = {};
    local u66 = nil;
    local u67 = 0;
    local u68 = false;

    local function stop() -- Line: 432
        -- upvalues: u68 (ref), u66 (ref), u44 (ref), RealAnim (copy), u67 (ref), Folder (copy), u46 (ref), releaseFade (copy), u14 (copy), u16 (copy), u15 (copy)
        if u68 then
            return;
        end;

        u68 = true;

        if u66 then
            u66:Disconnect();
            u66 = nil;
        end;

        if u44 then
            u44.gui:Destroy();
            u44 = nil;
        end;

        local Length = RealAnim.Length;
        local v69;

        if Length > 0 then
            v69 = u67 >= Length - 0.2;
        else
            v69 = false;
        end;

        if v69 then
            task.delay(16, function() -- Line: 448
                -- upvalues: Folder (ref)
                Folder:Destroy();
            end);

            if u46 then
                releaseFade();
                u46 = nil;
            end;

            return;
        end;

        if u46 then
            u46.gui:Destroy();

            if u46.marker then
                u46.marker:Destroy();
            end;

            u46 = nil;
        end;

        u14.alive = false;

        for _, v in ipairs(u16) do
            if coroutine.status(v) ~= "dead" then
                pcall(task.cancel, v);
            end;
        end;

        for _, v in ipairs(u15) do
            pcall(function() -- Line: 471
                -- upvalues: v (copy)
                v:Destroy();
            end);
        end;

        table.clear(u15);
        Folder:Destroy();
    end;

    u66 = RunService.RenderStepped:Connect(function() -- Line: 479
        -- upvalues: RealAnim (copy), Bind (copy), Char (copy), u12 (copy), stop (copy), u67 (ref), u13 (copy), findCamTrack (copy), updateOverlay (copy), updateFade (copy), u62 (ref), u61 (ref), revealArms (copy), u2 (ref), u65 (copy), u14 (copy), findCamRig (copy), u41 (ref), u16 (copy), u4 (ref), Kit (ref)
        if not (RealAnim.IsPlaying and (not Bind or Bind.Parent) and (Char.Parent and u12.Parent)) then
            stop();

            return;
        end;

        u67 = math.max(u67, RealAnim.TimePosition);
        local v70 = RealAnim.TimePosition * 60;

        if u13 then
            local v71 = findCamTrack();

            if v71 then
                if math.abs(v71.Speed - RealAnim.Speed) > 0.001 then
                    v71:AdjustSpeed(RealAnim.Speed);
                end;

                if v71.Length > 0 and (RealAnim.TimePosition < v71.Length - 0.05 and math.abs(v71.TimePosition - RealAnim.TimePosition) > 0.025) then
                    v71.TimePosition = RealAnim.TimePosition;
                end;
            end;

            updateOverlay(v70);
            updateFade(v70);
        end;

        if not u62 and v70 >= 146 then
            local Mask = Char:FindFirstChild("Mask");
            local v72;

            if Mask and Mask:IsA("BasePart") then
                Mask.Transparency = 0;
                v72 = true;
            else
                v72 = false;
            end;

            u62 = v72;
        end;

        if not u61 and v70 >= 692 then
            u61 = revealArms();
        end;

        for _, v in ipairs(u2) do
            local u73 = v[2];

            if not u65[u73] and v[1] <= v70 then
                u65[u73] = true;
                local v74 = findCamRig() and u41:FindFirstChild("CamPart");
                u14.cam = v74;
                table.insert(u16, task.spawn(function() -- Line: 512
                    -- upvalues: u73 (copy), u4 (ref), Kit (ref), u14 (ref)
                    local v75 = u73;

                    if not u4[v75] then
                        u4[v75] = require(Kit.Sukuna[v75]);
                    end;

                    local success, result = pcall(u4[v75], u14);

                    if not success and u14.alive then
                        warn("[King of Curses] " .. u73 .. ": " .. tostring(result));
                    end;
                end));
            end;
        end;
    end);
    local v76 = p11.CleanupTable or p11.cleanup;

    if v76 then
        table.insert(v76, u66);

        if u44 then
            table.insert(v76, u44.gui);
        end;
    end;

    if Bind then
        Bind.AncestryChanged:Connect(function() -- Line: 530
            -- upvalues: Bind (copy), stop (copy)
            if not Bind:IsDescendantOf(game) then
                stop();
            end;
        end);
    end;
end;

return v1;