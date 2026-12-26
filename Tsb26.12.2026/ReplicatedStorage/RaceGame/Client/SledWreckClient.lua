-- LocalScript: SledWreckClient
-- Path: ReplicatedStorage/RaceGame/Client/SledWreckClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local CollectionService = game:GetService("CollectionService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local Debris = game:GetService("Debris");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local Targeting = require(KartShared:WaitForChild("Targeting"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local SledParts = RaceGame:WaitForChild("SledAssets"):WaitForChild("SledParts");
local LocalPlayer = Players.LocalPlayer;
local Karts = workspace:WaitForChild("Karts");
local u1 = { "SledBreak1", "SledBreak2", "SledBreak3", "SledBreak4", "SledBreak5" };
local Folder = Instance.new("Folder");
Folder.Name = "SledWreckEffects";
Folder.Parent = workspace;
local Random_new_ret = Random.new();

local function between(p2) -- Line: 31
    -- upvalues: Random_new_ret (copy)
    return Random_new_ret:NextNumber(p2[1], p2[2]);
end;

local u3 = 0;

local function breakSound() -- Line: 36
    -- upvalues: Random_new_ret (copy), u1 (copy), u3 (ref)
    local v4 = Random_new_ret:NextInteger(1, #u1);

    if v4 == u3 and #u1 > 1 then
        v4 = v4 % #u1 + 1;
    end;

    u3 = v4;

    return u1[v4];
end;

local function sledOf(p5) -- Line: 45
    local Sled = p5:FindFirstChild("Sled");

    if Sled and Sled:IsA("BasePart") then
        return Sled;
    end;

    return nil;
end;

local function groundParams() -- Line: 50
    -- upvalues: Folder (copy), Karts (copy), Players (copy), CollectionService (copy), Targeting (copy)
    local v6 = { Folder, Karts };

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v6, v.Character);
        end;
    end;

    for _, v in CollectionService:GetTagged(Targeting.DummyTag) do
        table.insert(v6, v);
    end;

    for _, v in { "LightningEffects", "InkEffects", "IceEffects", "IceCubeEffects", "IceCubes" } do
        local v7 = workspace:FindFirstChild(v);

        if v7 then
            table.insert(v6, v7);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v6;
    RaycastParams_new_ret.RespectCanCollide = true;

    return RaycastParams_new_ret;
end;

local function lyingFlat(p8, p9, p10) -- Line: 73
    local Size = p8.Size;
    local v11 = { Size.X, Size.Y, Size.Z };
    local v12 = 1;
    local v13 = v11[2] < v11[v12] and 2 or v12;
    local v14 = v11[3] < v11[v13] and 3 or v13;
    local v15 = v14 == 1 and 2 or 1;
    local v16 = v14 ~= 1 and v11[1] > v11[v15] and 1 or v15;
    local v17 = v14 ~= 2 and v11[2] > v11[v16] and 2 or v16;
    local v18 = v14 ~= 3 and v11[3] > v11[v17] and 3 or v17;
    local v19 = 6 - v14 - v18;
    local v20 = p8.CFrame:VectorToWorldSpace(({ Vector3.new(1, 0, 0), Vector3.new(0, 1, 0), Vector3.new(0, 0, 1) })[v18]);
    local v21 = v20 - p10 * v20:Dot(p10);

    if v21.Magnitude < 0.01 then
        v21 = p10:Cross(Vector3.new(1, 0, 0));

        if v21.Magnitude < 0.01 then
            v21 = p10:Cross(Vector3.new(0, 0, 1));
        end;
    end;

    local v22 = {
        [v14] = p10,
        [v18] = v21.Unit
    };
    v22[v19] = v22[v19 % 3 + 1]:Cross(v22[(v19 + 1) % 3 + 1]);

    return CFrame.fromMatrix(p9 + p10 * (v11[v14] / 2), v22[1], v22[2], v22[3]);
end;

local u23 = {};

local function fadeAway(u24) -- Line: 110
    -- upvalues: KartConfig (copy), Random_new_ret (copy), TweenService (copy), Debris (copy)
    local SledPiecesLieFor = KartConfig.SledPiecesLieFor;
    task.delay(Random_new_ret:NextNumber(SledPiecesLieFor[1], SledPiecesLieFor[2]), function() -- Line: 111
        -- upvalues: u24 (copy), KartConfig (ref), TweenService (ref), Debris (ref)
        if not u24.Parent then
            return;
        end;

        TweenService:Create(u24, TweenInfo.new(KartConfig.SledPiecesFadeTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Transparency = 1
        }):Play();
        Debris:AddItem(u24, KartConfig.SledPiecesFadeTime + 0.05);
    end);
end;

local function settle(p25, p26) -- Line: 121
    -- upvalues: lyingFlat (copy), TweenService (copy), KartConfig (copy), Random_new_ret (copy), Debris (copy)
    local part = p25.part;
    local v27 = lyingFlat(part, p26.Position, p26.Normal);
    TweenService:Create(part, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        CFrame = v27
    }):Play();
    local SledPiecesLieFor = KartConfig.SledPiecesLieFor;
    task.delay(Random_new_ret:NextNumber(SledPiecesLieFor[1], SledPiecesLieFor[2]), function() -- Line: 111
        -- upvalues: part (copy), KartConfig (ref), TweenService (ref), Debris (ref)
        if not part.Parent then
            return;
        end;

        TweenService:Create(part, TweenInfo.new(KartConfig.SledPiecesFadeTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Transparency = 1
        }):Play();
        Debris:AddItem(part, KartConfig.SledPiecesFadeTime + 0.05);
    end);
end;

RunService.RenderStepped:Connect(function(p28) -- Line: 128, Name: stepPieces
    -- upvalues: KartConfig (copy), u23 (copy), settle (copy)
    local Vector3_new_ret = Vector3.new(0, -KartConfig.SledPiecesGravity, 0);

    for i = #u23, 1, -1 do
        local v29 = u23[i];
        local part = v29.part;
        local v30;

        if part.Parent then
            v29.velocity = v29.velocity + Vector3_new_ret * p28;
            local v31 = v29.velocity * p28;
            local v32;

            if v31.Y < 0 then
                v32 = v31 + Vector3.new(0, -v29.radius, 0);
            else
                v32 = v31;
            end;

            local v33 = workspace:Raycast(part.Position, v32, v29.params);

            if v33 then
                if v29.bounced or v29.velocity.Magnitude < 14 then
                    table.remove(u23, i);
                    settle(v29, v33);
                    v30 = i;
                else
                    v29.bounced = true;
                    local velocity = v29.velocity;
                    local Normal = v33.Normal;
                    v29.velocity = (velocity - 2 * velocity:Dot(Normal) * Normal) * 0.3;
                    v29.spinSpeed = v29.spinSpeed * 0.5;
                    part.Position = v33.Position + Normal * (v29.radius + 0.05);
                    v30 = i;
                end;
            else
                part.CFrame = (part.CFrame + v31) * CFrame.fromAxisAngle(v29.spinAxis, v29.spinSpeed * p28);
                v30 = i;
            end;
        else
            table.remove(u23, i);
            v30 = i;
        end;
    end;
end);
local u34 = {};

local function hideSled(p35) -- Line: 163
    -- upvalues: u34 (copy)
    if u34[p35] then
        u34[p35]:Cancel();
        u34[p35] = nil;
    end;

    p35.Transparency = 1;
end;

local function breakSled(p36, p37) -- Line: 171
    -- upvalues: u34 (copy), KartSfx (copy), Random_new_ret (copy), u1 (copy), u3 (ref), SledParts (copy), Folder (copy), KartConfig (copy), groundParams (copy), u23 (copy), Debris (copy)
    local Sled = p36:FindFirstChild("Sled");

    if not (Sled and Sled:IsA("BasePart")) then
        Sled = nil;
    end;

    if not Sled then
        return;
    end;

    local CFrame2 = Sled.CFrame;

    if u34[Sled] then
        u34[Sled]:Cancel();
        u34[Sled] = nil;
    end;

    Sled.Transparency = 1;

    if not p37 then
        return;
    end;

    local play = KartSfx.play;
    local v38 = Random_new_ret:NextInteger(1, #u1);

    if v38 == u3 and #u1 > 1 then
        v38 = v38 % #u1 + 1;
    end;

    u3 = v38;
    play(u1[v38], CFrame2.Position);

    if (CFrame2.Position - workspace.CurrentCamera.CFrame.Position).Magnitude > 400 then
        return;
    end;

    local v39 = SledParts:Clone();
    local _, v40 = v39:GetBoundingBox();

    if v40.X > 0.01 then
        local v41 = Sled.Size.X / v40.X;

        if math.abs(v41 - 1) > 0.005 then
            v39:ScaleTo(v41);
        end;
    end;

    v39:PivotTo(CFrame2);
    v39.Parent = Folder;
    local Attribute = p36:GetAttribute("WreckVelocity");
    local v42 = typeof(Attribute) ~= "Vector3" and Vector3.new(0, 0, 0) or Attribute * KartConfig.SledPiecesCarry;
    local v43 = groundParams();
    local Position = CFrame2.Position;

    for _, descendant in v39:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            local v44 = (descendant.Position - Position) * Vector3.new(1, 0, 1);

            if v44.Magnitude < 0.3 then
                local v45 = Random_new_ret:NextNumber(0, 6.283185307179586);
                local math_cos_ret = math.cos(v45);
                local math_sin_ret = math.sin(v45);
                v44 = Vector3.new(math_cos_ret, 0, math_sin_ret);
            end;

            local Size = descendant.Size;
            local v46 = {
                bounced = false,
                part = descendant
            };
            local SledPiecesOutward = KartConfig.SledPiecesOutward;
            local v47 = v44.Unit * Random_new_ret:NextNumber(SledPiecesOutward[1], SledPiecesOutward[2]);
            local SledPiecesUpward = KartConfig.SledPiecesUpward;
            local v48 = Random_new_ret:NextNumber(SledPiecesUpward[1], SledPiecesUpward[2]);
            v46.velocity = v47 + Vector3.new(0, v48, 0) + v42;
            v46.spinAxis = Random_new_ret:NextUnitVector();
            local SledPiecesSpin = KartConfig.SledPiecesSpin;
            v46.spinSpeed = Random_new_ret:NextNumber(SledPiecesSpin[1], SledPiecesSpin[2]);
            v46.radius = math.min(Size.X, Size.Y, Size.Z) / 2;
            v46.params = v43;
            table.insert(u23, v46);
        end;
    end;

    Debris:AddItem(v39, KartConfig.SledWreckTime + 3);
end;

local u49 = {};

local function arrived(u50) -- Line: 246
    -- upvalues: Karts (copy), u49 (copy)
    task.delay(1, function() -- Line: 247
        -- upvalues: u50 (copy), Karts (ref), u49 (ref)
        if u50.Parent == Karts then
            u49[u50] = true;
        end;
    end);
end;

local function restoreSled(p51) -- Line: 229
    -- upvalues: u34 (copy), TweenService (copy), KartConfig (copy)
    local Sled = p51:FindFirstChild("Sled");

    if not (Sled and Sled:IsA("BasePart")) then
        Sled = nil;
    end;

    if not Sled then
        return;
    end;

    if u34[Sled] then
        u34[Sled]:Cancel();
        u34[Sled] = nil;
    end;

    Sled.Transparency = 1;
    local u52 = TweenService:Create(Sled, TweenInfo.new(KartConfig.SledWreckFadeIn, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 0
    });
    u34[Sled] = u52;
    u52.Completed:Once(function() -- Line: 237
        -- upvalues: u34 (ref), Sled (copy), u52 (copy)
        if u34[Sled] == u52 then
            u34[Sled] = nil;
        end;
    end);
    u52:Play();
end;

for _, child in Karts:GetChildren() do
    task.delay(1, function() -- Line: 247
        -- upvalues: child (copy), Karts (copy), u49 (copy)
        if child.Parent == Karts then
            u49[child] = true;
        end;
    end);
end;

Karts.ChildAdded:Connect(arrived);
Karts.ChildRemoved:Connect(function(p53) -- Line: 257
    -- upvalues: u49 (copy)
    u49[p53] = nil;
end);
CollectionService:GetInstanceAddedSignal("SledWrecked"):Connect(function(p54) -- Line: 261
    -- upvalues: breakSled (copy), u49 (copy), Karts (copy)
    if not p54:GetAttribute("GapFall") then
        breakSled(p54, u49[p54] == true and true or p54.Parent ~= Karts);
    end;
end);
CollectionService:GetInstanceRemovedSignal("SledWrecked"):Connect(function(p55) -- Line: 266
    -- upvalues: restoreSled (copy)
    if not p55:GetAttribute("GapFall") then
        restoreSled(p55);
    end;
end);

for _, v in CollectionService:GetTagged("SledWrecked") do
    if not v:GetAttribute("GapFall") then
        local Sled = v:FindFirstChild("Sled");

        if not (Sled and Sled:IsA("BasePart")) then
            Sled = nil;
        end;

        if Sled then
            local _ = Sled.CFrame;

            if u34[Sled] then
                u34[Sled]:Cancel();
                u34[Sled] = nil;
            end;

            Sled.Transparency = 1;
        end;
    end;
end;

local u56 = { "rbxassetid://4086203738", "rbxassetid://4086203442", "rbxassetid://4086203142" };

local function onScreen(p57) -- Line: 282
    local _, v58 = workspace.CurrentCamera:WorldToScreenPoint(p57);

    return v58;
end;

CollectionService:GetInstanceAddedSignal("RagdollTime"):Connect(function(p59) -- Line: 287
    -- upvalues: LocalPlayer (copy), Karts (copy), Folder (copy), u56 (copy), Debris (copy)
    local Parent = p59.Parent;
    local v60;

    if Parent then
        v60 = Parent:FindFirstChild("Torso");
    else
        v60 = Parent;
    end;

    local v61 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");

    if v60 and (v61 and (v60.Position - v61.Position).Magnitude <= 100) then
        local _, v62 = workspace.CurrentCamera:WorldToScreenPoint(v60.Position);

        if v62 then
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = { Parent, Karts, Folder };
            local os_clock_ret = os.clock();

            while not workspace:Raycast(v60.Position, Vector3.new(0, -1.35, 0), RaycastParams_new_ret) do
                if os.clock() - os_clock_ret > 2 or not v60.Parent then
                    return;
                end;

                task.wait(0.075);
            end;

            local Sound = Instance.new("Sound");
            Sound.Name = "RagdollSfx";
            Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
            Sound.Volume = 1;
            Sound.SoundId = u56[math.random(1, #u56)];
            Sound.Parent = v60;
            Debris:AddItem(Sound, 1.25);
            Sound:Play();
        end;
    end;
end);