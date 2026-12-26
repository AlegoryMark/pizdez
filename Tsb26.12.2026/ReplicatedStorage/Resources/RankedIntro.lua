-- ModuleScript: RankedIntro
-- Path: ReplicatedStorage/Resources/RankedIntro

-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local TweenService = game:GetService("TweenService");
local u1 = {
    { 0, CFrame.new(
            11.1801,
            -0.820135,
            -7.243896,
            -0.994158864,
            0.0947807804,
            -0.0516212508,
            0.0861839131,
            0.985087991,
            0.148909643,
            0.0649652407,
            0.143590927,
            -0.987502515
        ) },
    { 6, CFrame.new(
            3.565018,
            0.292529,
            -8.953063,
            -0.99502033,
            0.09965951,
            0.00171401934,
            0.0992841646,
            0.989459574,
            0.105415761,
            0.00880972948,
            0.10506098,
            -0.994426966
        ) },
    { 14, CFrame.new(
            1.354798,
            0.611681,
            -9.415527,
            -0.994874358,
            0.0996956602,
            0.0169092976,
            0.100841276,
            0.990562916,
            0.0928232819,
            -0.00749564497,
            0.0940526575,
            -0.995539069
        ) },
    { 24, CFrame.new(
            0.782532,
            0.690988,
            -9.505737,
            -0.994955063,
            0.0981805176,
            0.0206289366,
            0.0996475816,
            0.990968704,
            0.0897295922,
            -0.0116329342,
            0.0913325101,
            -0.995752811
        ) },
    { 37, CFrame.new(
            0.344834,
            0.747317,
            -9.536315,
            -0.995206118,
            0.0950089991,
            0.0232004747,
            0.0966926515,
            0.991452515,
            0.0875927359,
            -0.0146800699,
            0.0894161314,
            -0.995886266
        ) },
    { 46, CFrame.new(
            0.088227,
            0.777104,
            -9.525512,
            -0.995490432,
            0.091642268,
            0.0245050471,
            0.0934376195,
            0.991859317,
            0.0865135416,
            -0.0163772609,
            0.088413097,
            -0.995949268
        ) },
    { 60, CFrame.new(
            -0.192749,
            0.794893,
            -9.42926,
            -0.99607873,
            0.0850095972,
            0.0245050434,
            0.0868290886,
            0.992459774,
            0.0865135044,
            -0.0169657897,
            0.0883020163,
            -0.995949268
        ) }
};
local v2 = {};
local LocalPlayer = Players.LocalPlayer;
local u3 = nil;
local u4 = nil;
local u5 = nil;

local function poseAt(p6) -- Line: 34
    -- upvalues: u1 (copy)
    local v7 = p6 * 60;

    for i = 2, #u1 do
        local v8 = u1[i - 1];
        local v9 = u1[i];

        if v7 <= v9[1] then
            return v8[2]:Lerp(v9[2], (v7 - v8[1]) / (v9[1] - v8[1]));
        end;

        local _ = i;
    end;

    local v10 = u1[#u1 - 1];
    local v11 = u1[#u1];

    return v11[2] + (v11[2].Position - v10[2].Position) * 60 / (v11[1] - v10[1]) * 0.5 * (1 - math.exp(-(p6 - v11[1] / 60) / 0.5));
end;

local function upright(p12) -- Line: 47
    local v13 = p12.LookVector * Vector3.new(1, 0, 1);

    return CFrame.lookAlong(p12.Position, v13.Magnitude > 0.001 and v13.Unit or Vector3.new(0, 0, 1));
end;

local function unpin() -- Line: 52
    -- upvalues: u4 (ref)
    if u4 then
        u4.con:Disconnect();
        u4 = nil;
    end;
end;

local function holdSpot() -- Line: 59
    -- upvalues: u4 (ref)
    local root = u4.root;
    local v14 = u4.ending and (os.clock() > u4.ending and true or not workspace:GetAttribute("GlobalStun"));

    if v14 or (os.clock() > u4.limit or not root:IsDescendantOf(workspace)) then
        if u4 then
            u4.con:Disconnect();
            u4 = nil;
        end;

        return;
    end;

    root.CFrame = u4.ending and root.CFrame.Rotation + u4.spot.Position or u4.spot;
    root.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
    root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
end;

local function darken() -- Line: 71
    -- upvalues: u5 (ref), LocalPlayer (copy), TweenService (copy)
    if u5 then
        return;
    end;

    u5 = Instance.new("ScreenGui");
    u5.Name = "RankedIntroFade";
    u5.DisplayOrder = 1000;
    u5.ResetOnSpawn = false;
    u5.ScreenInsets = Enum.ScreenInsets.None;
    local Frame = Instance.new("Frame");
    Frame.Name = "Black";
    Frame.BackgroundColor3 = Color3.new();
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = u5;
    u5.Parent = LocalPlayer:WaitForChild("PlayerGui");
    TweenService:Create(Frame, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
        BackgroundTransparency = 0
    }):Play();
end;

local function reveal() -- Line: 91
    -- upvalues: u5 (ref), TweenService (copy)
    if not u5 then
        return;
    end;

    local v15 = u5;
    u5 = nil;
    v15.Black.BackgroundTransparency = 0;
    TweenService:Create(v15.Black, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
        BackgroundTransparency = 1
    }):Play();
    task.delay(0.25, v15.Destroy, v15);
end;

local function loudness(p16, p17) -- Line: 102
    local RollOffMinDistance = p16.RollOffMinDistance;
    local RollOffMaxDistance = p16.RollOffMaxDistance;
    local RollOffMode = p16.RollOffMode;

    if RollOffMaxDistance <= p17 then
        return 0;
    end;

    if RollOffMode ~= Enum.RollOffMode.Linear and RollOffMode ~= Enum.RollOffMode.LinearSquare then
        return p16.Volume * math.min(RollOffMinDistance / p17, 1);
    end;

    local math_clamp_ret = math.clamp((RollOffMaxDistance - p17) / (RollOffMaxDistance - RollOffMinDistance), 0, 1);

    return p16.Volume * (RollOffMode == Enum.RollOffMode.Linear and math_clamp_ret and math_clamp_ret or math_clamp_ret * math_clamp_ret);
end;

local function fadeSound(p18, p19) -- Line: 113
    -- upvalues: loudness (copy), SoundService (copy), TweenService (copy)
    local v20 = loudness(p18, p19);
    local v21;

    if v20 > 0 then
        v21 = p18:Clone();
    else
        v21 = false;
    end;

    if not v21 then
        return;
    end;

    for _, v in ipairs(v21:GetTags()) do
        v21:RemoveTag(v);
    end;

    v21.PlayOnRemove = false;
    v21.Volume = v20;
    v21.Parent = SoundService;
    v21.TimePosition = p18.TimePosition;
    v21:Play();
    TweenService:Create(v21, TweenInfo.new(1.25, Enum.EasingStyle.Linear), {
        Volume = 0
    }):Play();
    task.delay(1.25, v21.Destroy, v21);
end;

local function keepSounds(p22) -- Line: 131
    -- upvalues: LocalPlayer (copy), fadeSound (copy)
    if not p22.chars or table.find(p22.chars, LocalPlayer.Character) then
        return;
    end;

    local Position = p22.base.Position;
    local Magnitude = (workspace.CurrentCamera.CFrame.Position - Position).Magnitude;
    local u23 = {};

    local function scan(p24, p25) -- Line: 138
        -- upvalues: u23 (copy), Position (copy), fadeSound (ref), Magnitude (copy)
        for _, descendant in ipairs(p24:GetDescendants()) do
            if descendant:IsA("Sound") and (descendant.IsPlaying and not u23[descendant]) then
                local Parent = descendant.Parent;
                local v26 = Parent:IsA("Attachment") and Parent.WorldPosition;

                if not v26 then
                    v26 = Parent:IsA("BasePart");

                    if v26 then
                        if Parent == workspace.Terrain then
                            v26 = false;
                        else
                            v26 = Parent.Position;
                        end;
                    end;
                end;

                if v26 and (not p25 or (v26 - Position).Magnitude < 25) then
                    u23[descendant] = true;
                    fadeSound(descendant, Magnitude);
                end;
            end;
        end;
    end;

    for _, v in p22.chars do
        scan(v);
    end;

    scan(workspace.Thrown, true);
    scan(workspace.Terrain, true);
end;

local function finish() -- Line: 158
    -- upvalues: u4 (ref), reveal (copy), u3 (ref), keepSounds (copy), LocalPlayer (copy), RunService (copy)
    if u4 and not u4.ending then
        u4.ending = os.clock() + 2.8;
    end;

    reveal();

    if not u3 then
        return;
    end;

    task.spawn(keepSounds, u3);
    LocalPlayer:SetAttribute("cameramode", u3.mode);
    u3 = nil;
    RunService:UnbindFromRenderStep("RankedIntroCamera");
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Character = LocalPlayer.Character;
    local v27;

    if Character then
        v27 = Character:FindFirstChild("HumanoidRootPart");
    else
        v27 = Character;
    end;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    workspace_CurrentCamera.FieldOfView = LocalPlayer:GetAttribute("S_FOV") or 70;

    if v27 then
        local CFrame2 = v27.CFrame;
        local v28 = CFrame2.LookVector * Vector3.new(1, 0, 1);
        workspace_CurrentCamera.CFrame = CFrame.lookAlong(CFrame2.Position, v28.Magnitude > 0.001 and v28.Unit or Vector3.new(0, 0, 1)) * CFrame.new(0, 4.5, 12) * CFrame.Angles(-0.20943951023931956, 0, 0);
    end;

    workspace_CurrentCamera.CameraType = (shared.isconsole or shared.ismobile) and Enum.CameraType.Track or Enum.CameraType.Custom;

    if Character then
        workspace_CurrentCamera.CameraSubject = Character;
    end;

    shared.SetCore(true, nil, true);
end;

local function step() -- Line: 184
    -- upvalues: u3 (ref), finish (copy), darken (copy), poseAt (copy)
    local v29 = os.clock() - u3.start;

    if u3.length + 1.5 < v29 then
        finish();

        return;
    end;

    if u3.length < v29 and not u3.dark then
        u3.dark = true;
        darken();
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;

    if u3.still then
        workspace_CurrentCamera.CFrame = u3.still;

        return;
    end;

    local v30 = u3.base * poseAt(v29);
    local v31 = u3.base.Position + Vector3.new(0, 1.5, 0);
    local v32 = v30.Position - v31;
    local v33 = workspace:Raycast(v31, v32, u3.params);

    if v33 then
        v30 = v30.Rotation + v31 + v32.Unit * math.max(v33.Distance - 0.5, 1);
    end;

    workspace_CurrentCamera.CFrame = v30;
    workspace_CurrentCamera.FieldOfView = 70;
end;

local function solid(p34, p35) -- Line: 211
    local v36 = { workspace.Terrain };

    for _, v in ipairs(p34 and workspace:GetPartBoundsInRadius(p35, 16) or {}) do
        if v:IsDescendantOf(p34) and v.Transparency < 0.5 then
            table.insert(v36, v);
        end;
    end;

    return v36;
end;

local function begin(p37) -- Line: 221
    -- upvalues: u3 (ref), LocalPlayer (copy), keepSounds (copy), RunService (copy), step (copy)
    local v38 = not u3;
    p37.start = os.clock();
    local v39;

    if v38 then
        v39 = LocalPlayer:GetAttribute("cameramode");
    else
        v39 = u3.mode;
    end;

    p37.mode = v39;

    if not v38 then
        task.spawn(keepSounds, u3);
    end;

    u3 = p37;

    if v38 then
        LocalPlayer:SetAttribute("cameramode", true);
        shared.SetCore(false, nil, true);
        RunService:BindToRenderStep("RankedIntroCamera", Enum.RenderPriority.Camera.Value + 2, step);
    end;
end;

local function preload(p40) -- Line: 236
    -- upvalues: ContentProvider (copy)
    local v41 = {};

    for _, v in ipairs(p40) do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. v;
        table.insert(v41, Animation);
    end;

    ContentProvider:PreloadAsync(v41);
end;

function v2.run(p42) -- Line: 246
    -- upvalues: begin (copy), darken (copy), preload (copy), LocalPlayer (copy), u4 (ref), RunService (copy), holdSpot (copy), solid (copy), reveal (copy), finish (copy)
    if p42.Phase ~= "Hold" then
        if p42.Phase == "Stand" then
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:FindFirstChild("HumanoidRootPart");
            end;

            if u4 then
                u4.con:Disconnect();
                u4 = nil;
            end;

            if Character then
                u4 = {
                    root = Character,
                    spot = p42.Spot,
                    limit = os.clock() + 20,
                    con = RunService.Heartbeat:Connect(holdSpot)
                };
                holdSpot();

                return;
            end;
        else
            if p42.Phase == "Shot" then
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                RaycastParams_new_ret.FilterDescendantsInstances = solid(workspace:FindFirstChild("Map"), p42.Base.Position);
                begin({
                    length = p42.Time,
                    base = p42.Base,
                    params = RaycastParams_new_ret,
                    chars = p42.Chars
                });
                reveal();

                return;
            end;

            if p42.Phase == "End" then
                finish();
            end;
        end;

        return;
    end;

    begin({
        dark = true,
        length = p42.Time,
        still = workspace.CurrentCamera.CFrame
    });
    darken();
    task.spawn(preload, p42.Load);
end;

return v2;