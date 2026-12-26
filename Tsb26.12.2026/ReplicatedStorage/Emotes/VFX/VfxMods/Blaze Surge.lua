-- ModuleScript: Blaze Surge
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Blaze Surge

-- Decompiled with Potassium's decompiler.

game:GetService("Players");
local Thrown = game.Workspace.Thrown;
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Utility = require(ReplicatedStorage.Utility);

local function safeDestroy(u1, p2) -- Line: 22
    if not u1 then
        return;
    end;

    task.delay(p2 or 10, function() -- Line: 27
        -- upvalues: u1 (copy)
        pcall(function() -- Line: 28
            -- upvalues: u1 (ref)
            if u1 and u1.Parent then
                u1:Destroy();
            end;
        end);
    end);
end;

local function bindRenderStep(u3, p4, p5) -- Line: 41
    -- upvalues: RunService (copy)
    RunService:BindToRenderStep(u3, p4, p5);
    task.delay(10, function() -- Line: 43
        -- upvalues: RunService (ref), u3 (copy)
        pcall(function() -- Line: 44
            -- upvalues: RunService (ref), u3 (ref)
            RunService:UnbindFromRenderStep(u3);
        end);
    end);
end;

local function destroyAfter(u6, p7) -- Line: 52
    if not u6 then
        return;
    end;

    task.delay(p7 or 10, function() -- Line: 27
        -- upvalues: u6 (copy)
        pcall(function() -- Line: 28
            -- upvalues: u6 (ref)
            if u6 and u6.Parent then
                u6:Destroy();
            end;
        end);
    end);
end;

local u8 = {
    Template = { "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" },
    Smoke = { "rbxassetid://13735994555", "rbxassetid://13735994329", "rbxassetid://13735994088", "rbxassetid://13735993891", "rbxassetid://13735993653", "rbxassetid://13735993408", "rbxassetid://13735993175", "rbxassetid://13735992929", "rbxassetid://13735992652", "rbxassetid://13735992472", "rbxassetid://13735992275", "rbxassetid://13735992130", "rbxassetid://13735992021", "rbxassetid://13735991916", "rbxassetid://13735991803" },
    Wind = { "rbxassetid://13742829638", "rbxassetid://13742829390", "rbxassetid://13742829165", "rbxassetid://13742828951", "rbxassetid://13742828717", "rbxassetid://13742828516", "rbxassetid://13742828321", "rbxassetid://13742828082", "rbxassetid://13742827785", "rbxassetid://13742827447", "rbxassetid://13742827222", "rbxassetid://13742826910", "rbxassetid://13742826580", "rbxassetid://13742826259", "rbxassetid://13742825975", "rbxassetid://13742825732" },
    WindLoop = { "rbxassetid://13805669985", "rbxassetid://13805669908", "rbxassetid://13805669781", "rbxassetid://13805669577", "rbxassetid://13805669433", "rbxassetid://13805669336", "rbxassetid://13805669241", "rbxassetid://13805669109", "rbxassetid://13805668976", "rbxassetid://13805668841", "rbxassetid://13805668724", "rbxassetid://13805668578", "rbxassetid://13805668443", "rbxassetid://13805668253", "rbxassetid://13805668132", "rbxassetid://13805668032", "rbxassetid://13805667915" },
    Wind2 = { "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" },
    Wind3 = { "rbxassetid://13816297914", "rbxassetid://13816297843", "rbxassetid://13816297756", "rbxassetid://13816297645", "rbxassetid://13816297535", "rbxassetid://13816297410", "rbxassetid://13816297304", "rbxassetid://13816297199", "rbxassetid://13816297107", "rbxassetid://13816297011", "rbxassetid://13816296882", "rbxassetid://13816296754", "rbxassetid://13816296647", "rbxassetid://13816296564", "rbxassetid://13816296367", "rbxassetid://13816296239", "rbxassetid://13816296108" },
    RadialCharge = { "rbxassetid://14865172329", "rbxassetid://14865171836", "rbxassetid://14865171296", "rbxassetid://14865170866", "rbxassetid://14865170494", "rbxassetid://14865170044", "rbxassetid://14865169629", "rbxassetid://14865169321", "rbxassetid://14865168985", "rbxassetid://14865168535", "rbxassetid://14865168119", "rbxassetid://14865167680", "rbxassetid://14865167367", "rbxassetid://14865167016", "rbxassetid://14865166635", "rbxassetid://14865166207", "rbxassetid://14865165861", "rbxassetid://14865165408", "rbxassetid://14865165069", "rbxassetid://14865164746", "rbxassetid://14865164380", "rbxassetid://14865163975", "rbxassetid://14865163588", "rbxassetid://14865163272" },
    RadialCharge2 = { "rbxassetid://14870367453", "rbxassetid://14870366710", "rbxassetid://14870366294", "rbxassetid://14870365808", "rbxassetid://14870365263", "rbxassetid://14870364775", "rbxassetid://14870364192", "rbxassetid://14870363807", "rbxassetid://14870362992", "rbxassetid://14870362589", "rbxassetid://14870362157", "rbxassetid://14870361548", "rbxassetid://14870360993", "rbxassetid://14870360357", "rbxassetid://14870359754", "rbxassetid://14870359204", "rbxassetid://14870358634", "rbxassetid://14870358002", "rbxassetid://14870357536", "rbxassetid://14870357089", "rbxassetid://14870356671", "rbxassetid://14870356209", "rbxassetid://14870356209", "rbxassetid://14870355338" },
    Slash = { "rbxassetid://14953159623", "rbxassetid://14953159136", "rbxassetid://14953158774", "rbxassetid://14953158458", "rbxassetid://14953158153", "rbxassetid://14953157758", "rbxassetid://14953157440", "rbxassetid://14953157019", "rbxassetid://14953156467", "rbxassetid://14953155971", "rbxassetid://14953155569", "rbxassetid://14953155328", "rbxassetid://14953155090" },
    SBWindRing = { "rbxassetid://15060477390", "rbxassetid://15060477211", "rbxassetid://15060477046", "rbxassetid://15060476918", "rbxassetid://15060476772", "rbxassetid://15060476587", "rbxassetid://15060476425", "rbxassetid://15060476227", "rbxassetid://15060475992", "rbxassetid://15060475789", "rbxassetid://15060475607", "rbxassetid://15060475461", "rbxassetid://15060475290" },
    SBGradWindRing = { "rbxassetid://15061587522", "rbxassetid://15061587101", "rbxassetid://15061586757", "rbxassetid://15061586410", "rbxassetid://15061586108", "rbxassetid://15061585751", "rbxassetid://15061585475", "rbxassetid://15061585138", "rbxassetid://15061584906", "rbxassetid://15061584637", "rbxassetid://15061584388", "rbxassetid://15061584150", "rbxassetid://15061583876", "rbxassetid://15061583632", "rbxassetid://15061583421", "rbxassetid://15061583250", "rbxassetid://15061583064", "rbxassetid://15061582885", "rbxassetid://15061582745", "rbxassetid://15061582564", "rbxassetid://15061582294", "rbxassetid://15061582148", "rbxassetid://15061582017", "rbxassetid://15061581873", "rbxassetid://15061581667" },
    WindRingGrad = { "rbxassetid://15090123805", "rbxassetid://15090123582", "rbxassetid://15090123292", "rbxassetid://15090123026", "rbxassetid://15090122812", "rbxassetid://15090122483", "rbxassetid://15090122275", "rbxassetid://15090122092", "rbxassetid://15090121872", "rbxassetid://15090121711", "rbxassetid://15090121515", "rbxassetid://15090121342", "rbxassetid://15090121110", "rbxassetid://15090120898", "rbxassetid://15090120750", "rbxassetid://15090120590", "rbxassetid://15090120408", "rbxassetid://15090120231", "rbxassetid://15090120032", "rbxassetid://15090119797", "rbxassetid://15090119647", "rbxassetid://15090119515", "rbxassetid://15090119390", "rbxassetid://15090119251" },
    GradientRing = { "rbxassetid://15090165930", "rbxassetid://15090165646", "rbxassetid://15090165373", "rbxassetid://15090165187", "rbxassetid://15090164937", "rbxassetid://15090164749", "rbxassetid://15090164564", "rbxassetid://15090164326", "rbxassetid://15090164086", "rbxassetid://15090163929", "rbxassetid://15090163779", "rbxassetid://15090163608", "rbxassetid://15090163385", "rbxassetid://15090163268", "rbxassetid://15090163081", "rbxassetid://15090162894", "rbxassetid://15090162651", "rbxassetid://15090162457", "rbxassetid://15090162325", "rbxassetid://15090162178", "rbxassetid://15090162030", "rbxassetid://15090161885", "rbxassetid://15090161738", "rbxassetid://15090161557" }
};
local BoatTween = require(game.ReplicatedStorage.BoatTween);
local u9 = script["Blaze Surge"];
local _ = workspace.CurrentCamera;
local v10 = {};

local function _(p11) -- Line: 366
    local sent = p11.sent;
    local Position = p11.pos.Position;
    local Character = game.Players.LocalPlayer.Character;

    if Character and Character.PrimaryPart then
        if Character == sent then
            return true;
        end;

        if (Character.PrimaryPart.Position - Position).Magnitude < 200 then
            return true;
        end;
    end;
end;

function v10.Charge(p12) -- Line: 382
    -- upvalues: u9 (copy), Thrown (copy), RunService (copy), TweenService (copy), BoatTween (copy)
    local Char = p12.Data.Char;
    local u13 = u9.EnergyBall:Clone();
    u13.CFrame = Char.HumanoidRootPart.CFrame * CFrame.new(0, 1, -2.5);
    u13.Parent = Thrown;
    local v14 = 15;

    if u13 then
        task.delay(v14 or 10, function() -- Line: 27
            -- upvalues: u13 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u13 (ref)
                if u13 and u13.Parent then
                    u13:Destroy();
                end;
            end);
        end);
    end;

    for _, descendant in pairs(u13:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant:Emit(1);
        end;
    end;

    local u15 = u9.ElectricityGround:Clone();
    u15.Parent = Thrown;
    local v16 = 15;

    if u15 then
        task.delay(v16 or 10, function() -- Line: 27
            -- upvalues: u15 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u15 (ref)
                if u15 and u15.Parent then
                    u15:Destroy();
                end;
            end);
        end);
    end;

    task.delay(1.5, function() -- Line: 403
        -- upvalues: u15 (copy)
        for _, descendant in pairs(u15:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;
    end);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { Thrown, Char, u15 };
    local v17 = workspace:Raycast(Char.HumanoidRootPart.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

    if v17 and v17.Position then
        u15.Position = v17.Position;
    end;

    RunService:BindToRenderStep("BeamSpin", Enum.RenderPriority.Camera.Value, function() -- Line: 427
        -- upvalues: u15 (copy), RunService (ref)
        if u15 and u15.Parent then
            u15.CFrame = u15.CFrame * CFrame.Angles(0, 0.08726646259971647, 0);

            return;
        end;

        RunService:UnbindFromRenderStep("BeamSpin");
    end);
    local u18 = "BeamSpin";
    task.delay(10, function() -- Line: 43
        -- upvalues: RunService (ref), u18 (copy)
        pcall(function() -- Line: 44
            -- upvalues: RunService (ref), u18 (ref)
            RunService:UnbindFromRenderStep(u18);
        end);
    end);
    local v19 = {};

    for _, descendant in pairs(u15:GetDescendants()) do
        if descendant:IsA("Beam") then
            local Attachment1 = descendant.Attachment1;
            table.insert(v19, {
                TheAtch = Attachment1,
                NewPos = Attachment1.Position,
                FirstPos = descendant.Attachment0.Position
            });
        end;
    end;

    for _, v in pairs(v19) do
        v.TheAtch.Position = v.FirstPos;
        TweenService:Create(v.TheAtch, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Position = v.NewPos
        }):Play();
    end;

    for _, descendant in pairs(u15:GetDescendants()) do
        if descendant:IsA("Beam") then
            descendant.CurveSize0 = 0;
            descendant.CurveSize1 = 3;
            local u20 = BoatTween:Create(descendant, {
                Time = 2,
                EasingStyle = "Sine",
                EasingDirection = "Out",
                StepType = "RenderStepped",
                Goal = {
                    Width0 = 5,
                    CurveSize0 = -1,
                    CurveSize1 = 3,
                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.936, 1), NumberSequenceKeypoint.new(1, 1) })
                }
            });
            u20:Play();
            local v21 = 2;

            if u20 then
                task.delay(v21 or 10, function() -- Line: 27
                    -- upvalues: u20 (copy)
                    pcall(function() -- Line: 28
                        -- upvalues: u20 (ref)
                        if u20 and u20.Parent then
                            u20:Destroy();
                        end;
                    end);
                end);
            end;
        end;
    end;

    shared.sfx({
        SoundId = "rbxassetid://121324904492006",
        Volume = 2.85,
        Parent = Char.PrimaryPart
    }):Play();
    task.wait(1);
    task.wait(1);

    if u15 and u15.Parent then
        u15.Smoke.Enabled = false;
        u15.Smoke2.Enabled = false;
        u15.Smoke3.Enabled = false;
        u15.Smoke4.Enabled = false;
    end;

    RunService:UnbindFromRenderStep("BeamSpin");
    local v22 = 0.05;

    if u13 then
        task.delay(v22 or 10, function() -- Line: 27
            -- upvalues: u13 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u13 (ref)
                if u13 and u13.Parent then
                    u13:Destroy();
                end;
            end);
        end);
    end;

    if not u15 then
        return;
    end;

    task.delay(2 or 10, function() -- Line: 27
        -- upvalues: u15 (copy)
        pcall(function() -- Line: 28
            -- upvalues: u15 (ref)
            if u15 and u15.Parent then
                u15:Destroy();
            end;
        end);
    end);
end;

function v10.Shoot(p23) -- Line: 521
    -- upvalues: u9 (copy), Thrown (copy), Utility (copy), RunService (copy), TweenService (copy), BoatTween (copy)
    local Data = p23.Data;
    local Anchor = Data.Anchor;
    local Char = Data.Char;
    local _ = Data.Bind;
    local Hitbox = Data.Hitbox;
    local _ = game.Players.LocalPlayer.Character == Char;
    shared.sfx({
        SoundId = "rbxassetid://94612607119590",
        Volume = 2.85,
        Parent = Char.PrimaryPart
    }):Play();
    local u24 = u9.EnergyShoot:Clone();
    local v25 = 15;

    if u24 then
        task.delay(v25 or 10, function() -- Line: 27
            -- upvalues: u24 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u24 (ref)
                if u24 and u24.Parent then
                    u24:Destroy();
                end;
            end);
        end);
    end;

    u24.CFrame = Anchor * CFrame.Angles(0, 3.141592653589793, 0);
    u24.Parent = Thrown;
    Utility.EmitAllParticles(u24);
    task.wait(0.05);
    local u26 = u9.EnergyBallProjectile:Clone();
    local v27 = 15;

    if u26 then
        task.delay(v27 or 10, function() -- Line: 27
            -- upvalues: u26 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u26 (ref)
                if u26 and u26.Parent then
                    u26:Destroy();
                end;
            end);
        end);
    end;

    task.delay(15, function() -- Line: 558
        -- upvalues: RunService (ref)
        pcall(function() -- Line: 559
            -- upvalues: RunService (ref)
            RunService:UnbindFromRenderStep("ProjectileBeam");
        end);
    end);
    u26.CFrame = Anchor * CFrame.Angles(0, 3.141592653589793, 0);
    u26.Anchored = true;
    u26.Parent = Thrown;
    local ObjectValue = Instance.new("ObjectValue");
    ObjectValue.Value = u26;
    ObjectValue.Parent = Char;
    local v28 = 15;

    if ObjectValue then
        task.delay(v28 or 10, function() -- Line: 27
            -- upvalues: ObjectValue (copy)
            pcall(function() -- Line: 28
                -- upvalues: ObjectValue (ref)
                if ObjectValue and ObjectValue.Parent then
                    ObjectValue:Destroy();
                end;
            end);
        end);
    end;

    local WorldCFrame = u26.Attachment1.WorldCFrame;

    for _, descendant in pairs(u26:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant:Emit(1);
        end;
    end;

    RunService:BindToRenderStep("ProjectileBeam", Enum.RenderPriority.Camera.Value, function() -- Line: 579
        -- upvalues: Hitbox (copy), RunService (ref), u26 (copy), WorldCFrame (copy)
        if not (Hitbox and Hitbox.Parent) then
            RunService:UnbindFromRenderStep("ProjectileBeam");

            if u26 and u26.Parent then
                u26:Destroy();
            end;

            return;
        end;

        if not (u26 and (u26.Parent and (Hitbox and (Hitbox.Parent and u26:FindFirstChild("Attachment1"))))) then
            RunService:UnbindFromRenderStep("ProjectileBeam");

            return;
        end;

        u26:PivotTo(u26:GetPivot():Lerp(Hitbox:GetPivot(), 0.1));
        u26.Attachment1.WorldCFrame = WorldCFrame;
    end);
    local u29 = "ProjectileBeam";
    task.delay(10, function() -- Line: 43
        -- upvalues: RunService (ref), u29 (copy)
        pcall(function() -- Line: 44
            -- upvalues: RunService (ref), u29 (ref)
            RunService:UnbindFromRenderStep(u29);
        end);
    end);
    TweenService:Create(u26.Attachment1.Beam, TweenInfo.new(1, Enum.EasingStyle.Linear), {
        Width1 = 2.5,
        TextureLength = 50
    }):Play();
    TweenService:Create(u26.AttachmentA2, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        WorldCFrame = Char.HumanoidRootPart.CFrame * CFrame.new(15, 5.25, 30)
    }):Play();
    TweenService:Create(u26.AttachmentB2, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        WorldCFrame = Char.HumanoidRootPart.CFrame * CFrame.new(-15, 5.25, 30)
    }):Play();
    BoatTween:Create(u26.Attachment1.Beam, {
        Time = 1,
        EasingStyle = "Quad",
        EasingDirection = "In",
        StepType = "RenderStepped",
        Goal = {
            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 1), NumberSequenceKeypoint.new(1, 1) })
        }
    }):Play();
    BoatTween:Create(u26.AttachmentA2.Beam1, {
        Time = 1.25,
        EasingStyle = "Quad",
        EasingDirection = "In",
        StepType = "RenderStepped",
        Goal = {
            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 1), NumberSequenceKeypoint.new(1, 1) })
        }
    }):Play();
    BoatTween:Create(u26.AttachmentA2.Beam2, {
        Time = 1.25,
        EasingStyle = "Quad",
        EasingDirection = "In",
        StepType = "RenderStepped",
        Goal = {
            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 1), NumberSequenceKeypoint.new(1, 1) })
        }
    }):Play();
    BoatTween:Create(u26.AttachmentB2.Beam1, {
        Time = 1.25,
        EasingStyle = "Quad",
        EasingDirection = "In",
        StepType = "RenderStepped",
        Goal = {
            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 1), NumberSequenceKeypoint.new(1, 1) })
        }
    }):Play();
    BoatTween:Create(u26.AttachmentB2.Beam2, {
        Time = 1.25,
        EasingStyle = "Quad",
        EasingDirection = "In",
        StepType = "RenderStepped",
        Goal = {
            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 1), NumberSequenceKeypoint.new(1, 1) })
        }
    }):Play();

    if Hitbox and Hitbox.Parent then
        Hitbox.Destroying:Wait();
    end;

    RunService:UnbindFromRenderStep("ProjectileBeam");

    if u24 and u24.Parent then
        u24:Destroy();
    end;

    if u26 and u26.Parent then
        u26.Anchored = true;

        for _, descendant in pairs(u26:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;

            if descendant:IsA("Beam") and (descendant.Parent.Name ~= "Attachment1" and (descendant.Parent.Name ~= "AttachmentA2" and descendant.Parent.Name ~= "AttachmentB2")) then
                descendant.Enabled = false;
            end;
        end;

        local Attachment1 = u26:FindFirstChild("Attachment1");

        if Attachment1 and Attachment1:FindFirstChild("Beam") then
            Attachment1.Beam.Enabled = false;
        end;

        u26:Destroy();
    end;
end;

function v10.Boom(p30) -- Line: 712
    -- upvalues: u9 (copy), Thrown (copy), TweenService (copy), Utility (copy), RunService (copy), u8 (copy), BoatTween (copy)
    local Data = p30.Data;
    local Char = Data.Char;
    local v31 = game.Players.LocalPlayer.Character == Char;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
    local v32 = {
        Position = Data.Pos
    };
    local u33 = u9.Blast1:Clone();
    local v34 = 15;

    if u33 then
        task.delay(v34 or 10, function() -- Line: 27
            -- upvalues: u33 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u33 (ref)
                if u33 and u33.Parent then
                    u33:Destroy();
                end;
            end);
        end);
    end;

    u33:SetPrimaryPartCFrame(CFrame.new(v32.Position));
    u33.Parent = Thrown;
    shared.sfx({
        SoundId = "rbxassetid://85479042220223",
        Volume = 1.85,
        RollOffMaxDistance = 1500,
        RollOffMinDistance = 100,
        CFrame = u33:GetPivot()
    }):Play();
    shared.sfx({
        SoundId = "rbxassetid://124079780435118",
        RollOffMaxDistance = 1500,
        RollOffMinDistance = 100,
        Volume = 1.85,
        CFrame = u33:GetPivot()
    }):Play();
    local v35 = {
        sent = Char,
        pos = v32
    };
    local sent = v35.sent;
    local Position = v35.pos.Position;
    local Character = game.Players.LocalPlayer.Character;
    local v36;

    if Character and Character.PrimaryPart then
        v36 = Character == sent and true or ((Character.PrimaryPart.Position - Position).Magnitude < 200 and true or nil);
    else
        v36 = nil;
    end;

    if v36 then
        local v37 = {
            sent = Char,
            pos = v32
        };
        local sent2 = v37.sent;
        local Position2 = v37.pos.Position;
        local Character2 = game.Players.LocalPlayer.Character;
        local v38;

        if Character2 and Character2.PrimaryPart then
            v38 = Character2 == sent2 and true or ((Character2.PrimaryPart.Position - Position2).Magnitude < 200 and true or nil);
        else
            v38 = nil;
        end;

        if v38 then
            task.spawn(function() -- Line: 766
                for i = 1, 3 do
                    shared.repfire({
                        Effect = "Camshake",
                        Intensity = 1,
                        Last = 3
                    });
                    task.wait(0.4);
                    local _ = i;
                end;
            end);
        end;
    end;

    u33.Blast1.Layer3.CFrame = CFrame.lookAt(u33.Blast1.Layer3.Position, Char.HumanoidRootPart.Position);
    u33.Blast1.Layer3.CFrame = u33.Blast1.Layer3.CFrame * CFrame.Angles(0, 0, -0.4363323129985824);
    u33.Blast1.Layer3.Transparency = 1;

    for _, descendant in pairs(u33:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local Size = descendant.Size;
            descendant.Size = Vector3.new(descendant.Size.X / 2, descendant.Size.Y * 3, descendant.Size.Z / 2);
            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                Size = Size
            }):Play();
        end;
    end;

    Utility.EmitAllParticles(u33);
    u33.Blast1.Attachment.Star:Emit(5);
    local u39;

    if v31 then
        u39 = Instance.new("ColorCorrectionEffect");
        u39.Brightness = 1;
        u39.Contrast = -5;
        u39.Saturation = -1;
        u39.TintColor = Color3.fromRGB(255, 25, 25);
        TweenService:Create(u39, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = 1,
            Contrast = -5,
            Saturation = -1,
            TintColor = Color3.fromRGB(255, 50, 50)
        }):Play();
        u39.Parent = game.Lighting;
        local v40 = 15;

        if u39 then
            task.delay(v40 or 10, function() -- Line: 27
                -- upvalues: u39 (copy)
                pcall(function() -- Line: 28
                    -- upvalues: u39 (ref)
                    if u39 and u39.Parent then
                        u39:Destroy();
                    end;
                end);
            end);
        end;
    else
        u39 = nil;
    end;

    task.wait(0.1);

    if u39 then
        u39.Enabled = false;
        u39.Brightness = 0;
        u39.Contrast = 0;
        u39.Saturation = 0;
        u39.TintColor = Color3.fromRGB(255, 255, 255);
    end;

    u33.Blast1.Layer3.Transparency = 0.05;
    RunService:BindToRenderStep("BlastSpin", Enum.RenderPriority.Camera.Value, function() -- Line: 828
        -- upvalues: u33 (copy), RunService (ref)
        if not (u33 and u33.Parent) then
            RunService:UnbindFromRenderStep("BlastSpin");

            return;
        end;

        u33.Blast1.Layer3.CFrame = u33.Blast1.Layer3.CFrame * CFrame.Angles(0, 0.4363323129985824, 0);
        local v41 = Random.new():NextNumber(13, 25);
        u33.Blast1.Size = Vector3.new(v41, v41, v41);
        local v42 = Random.new():NextNumber(33, 37);
        u33.Blast1.Layer2.Size = Vector3.new(v42, v42, v42);
        local v43 = Random.new():NextNumber(15, 19);
        u33.Blast1.Layer3.Mesh.Scale = Vector3.new(v43, v43, v43);
        local v44 = Random.new():NextNumber(38, 42);
        u33.Blast1.Layer4.Size = Vector3.new(v44, v44, v44);
    end);
    local u45 = "BlastSpin";
    task.delay(10, function() -- Line: 43
        -- upvalues: RunService (ref), u45 (copy)
        pcall(function() -- Line: 44
            -- upvalues: RunService (ref), u45 (ref)
            RunService:UnbindFromRenderStep(u45);
        end);
    end);
    task.wait(0.9);
    local u46 = u9.Blast1ImpactFrame:Clone();
    local v47 = 15;

    if u46 then
        task.delay(v47 or 10, function() -- Line: 27
            -- upvalues: u46 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u46 (ref)
                if u46 and u46.Parent then
                    u46:Destroy();
                end;
            end);
        end);
    end;

    u46.CFrame = u33.Blast1.CFrame;
    u46.Parent = Thrown;
    Utility.EmitAllParticles(u46);

    if u39 then
        u39.Enabled = true;
        TweenService:Create(u39, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = 1,
            Contrast = -5,
            Saturation = -1,
            TintColor = Color3.fromRGB(255, 50, 50)
        }):Play();
    end;

    RunService:UnbindFromRenderStep("BlastSpin");

    if u33 and u33.Parent then
        u33:Destroy();
    end;

    task.wait(0.1);

    if v31 and u39 then
        u39.Enabled = false;
        u39.Brightness = 0;
        u39.Contrast = 0;
        u39.Saturation = 0;
        u39.TintColor = Color3.fromRGB(255, 255, 255);
    end;

    if u46 and u46.Parent then
        u46:Destroy();
    end;

    local u48 = u9.Blast2:Clone();
    local v49 = 15;

    if u48 then
        task.delay(v49 or 10, function() -- Line: 27
            -- upvalues: u48 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u48 (ref)
                if u48 and u48.Parent then
                    u48:Destroy();
                end;
            end);
        end);
    end;

    u48:SetPrimaryPartCFrame(CFrame.new(v32.Position) * CFrame.new(0, 20, 0));
    u48.Layer5.CFrame = CFrame.lookAt(u48.Layer5.Position, Char.HumanoidRootPart.Position);
    u48.Parent = Thrown;
    Utility.EmitAllParticles(u48);
    local v50 = {
        sent = Char,
        pos = v32
    };
    local sent2 = v50.sent;
    local Position2 = v50.pos.Position;
    local Character2 = game.Players.LocalPlayer.Character;
    local v51;

    if Character2 and Character2.PrimaryPart then
        v51 = Character2 == sent2 and true or ((Character2.PrimaryPart.Position - Position2).Magnitude < 200 and true or nil);
    else
        v51 = nil;
    end;

    if v51 then
        task.spawn(function() -- Line: 889
            for i = 1, 3 do
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = 10,
                    Last = 3
                });
                task.wait(0.4);
                local _ = i;
            end;
        end);
    end;

    local u52 = u9.GroundWinds1:Clone();
    local v53 = 15;

    if u52 then
        task.delay(v53 or 10, function() -- Line: 27
            -- upvalues: u52 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u52 (ref)
                if u52 and u52.Parent then
                    u52:Destroy();
                end;
            end);
        end);
    end;

    u52.CFrame = u48.Layer1.CFrame * CFrame.new(0, -10, 0) * CFrame.Angles(3.141592653589793, 0, 0);
    u52.CFrame = CFrame.new(u52.Position, (Vector3.new(Char.HumanoidRootPart.Position.X, u52.Position.Y, Char.HumanoidRootPart.Position.Z))) * CFrame.Angles(3.141592653589793, 0, 0);
    u52.Parent = Thrown;
    local u54 = u9.WindMesh1:Clone();
    local v55 = 15;

    if u54 then
        task.delay(v55 or 10, function() -- Line: 27
            -- upvalues: u54 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u54 (ref)
                if u54 and u54.Parent then
                    u54:Destroy();
                end;
            end);
        end);
    end;

    local v56 = u48.PrimaryPart.CFrame * CFrame.new(0, 0, 0);
    local CFrame_Angles = CFrame.Angles;
    local v57 = Random.new():NextNumber(-180, 180);
    u54.CFrame = v56 * CFrame_Angles(0, math.rad(v57), 0);
    u54.Parent = Thrown;
    TweenService:Create(u54, TweenInfo.new(0.1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        CFrame = u54.CFrame * CFrame.new(0, 30, 0)
    }):Play();
    TweenService:Create(u54.Mesh, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = Vector3.new(-80, -80, -80)
    }):Play();
    local u58 = u9.WindMesh2:Clone();
    local v59 = 15;

    if u58 then
        task.delay(v59 or 10, function() -- Line: 27
            -- upvalues: u58 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u58 (ref)
                if u58 and u58.Parent then
                    u58:Destroy();
                end;
            end);
        end);
    end;

    local v60 = u48.PrimaryPart.CFrame * CFrame.new(0, 10, 0);
    local CFrame_Angles2 = CFrame.Angles;
    local v61 = Random.new():NextNumber(-180, 180);
    u58.CFrame = v60 * CFrame_Angles2(3.141592653589793, math.rad(v61), 0);
    u58.Parent = Thrown;
    TweenService:Create(u58, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        CFrame = u58.CFrame * CFrame.new(0, -60, 0)
    }):Play();
    TweenService:Create(u58.Mesh, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = Vector3.new(-50, -50, -50)
    }):Play();
    Utility.EmitAllParticles(u52);
    task.spawn(function() -- Line: 935
        -- upvalues: u52 (copy), u8 (ref), RunService (ref)
        local os_clock_ret = os.clock();
        pcall(function() -- Line: 937
            -- upvalues: u52 (ref), os_clock_ret (copy), u8 (ref), RunService (ref)
            while u52 and (u52.Parent and os.clock() - os_clock_ret < 15) do
                for i = 1, #u8.WindLoop do
                    if not (u52 and (u52.Parent and os.clock() - os_clock_ret < 15)) then
                        return;
                    end;

                    u52.Mesh.TextureId = u8.WindLoop[i];
                    RunService.RenderStepped:Wait();
                    local _ = i;
                end;
            end;
        end);
    end);

    for _, descendant in pairs(u48:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local Size = descendant.Size;
            descendant.Size = Vector3.new(descendant.Size.X / 3, descendant.Size.Y * 5, descendant.Size.Z / 3);
            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = Size
            }):Play();
        end;

        if descendant:IsA("SpecialMesh") then
            local Scale = descendant.Scale;
            descendant.Scale = Vector3.new(descendant.Scale.X / 3, descendant.Scale.Y * 5, descendant.Scale.Z / 3);
            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = Scale
            }):Play();
        end;
    end;

    task.wait(0.1);
    local TweenInfo_new_ret = TweenInfo.new(0.8, Enum.EasingStyle.Linear);
    local v62 = {};
    local v63 = u54.CFrame * CFrame.new(0, 10, 0);
    local CFrame_Angles3 = CFrame.Angles;
    local v64 = Random.new():NextNumber(180, 360);
    v62.CFrame = v63 * CFrame_Angles3(0, math.rad(v64), 0);
    TweenService:Create(u54, TweenInfo_new_ret, v62):Play();
    local TweenInfo_new_ret2 = TweenInfo.new(0.8, Enum.EasingStyle.Linear);
    local v65 = {};
    local v66 = u58.CFrame * CFrame.new(0, -15, 0);
    local CFrame_Angles4 = CFrame.Angles;
    local v67 = Random.new():NextNumber(180, 360);
    v65.CFrame = v66 * CFrame_Angles4(0, math.rad(v67), 0);
    TweenService:Create(u58, TweenInfo_new_ret2, v65):Play();
    TweenService:Create(u54.Mesh, TweenInfo.new(0.8, Enum.EasingStyle.Linear), {
        Scale = Vector3.new(-100, -85, -100)
    }):Play();
    TweenService:Create(u58.Mesh, TweenInfo.new(0.8, Enum.EasingStyle.Linear), {
        Scale = Vector3.new(-75, -50, -75)
    }):Play();
    RunService:BindToRenderStep("BlastSpin", Enum.RenderPriority.Camera.Value, function() -- Line: 973
        -- upvalues: u48 (copy), RunService (ref)
        if not (u48 and u48.Parent) then
            RunService:UnbindFromRenderStep("BlastSpin");

            return;
        end;

        u48.Layer5.CFrame = u48.Layer5.CFrame * CFrame.Angles(0.08726646259971647, 0, 0);
        local v68 = Random.new():NextNumber(37, 53);
        u48.Layer1.Size = Vector3.new(v68, v68, v68);
        local v69 = Random.new():NextNumber(84, 94);
        u48.Layer2.Size = Vector3.new(v69, v69, v69);
        local v70 = Random.new():NextNumber(100, 110);
        u48.Layer3.Size = Vector3.new(v70, v70, v70);
        local v71 = Random.new():NextNumber(103, 113);
        u48.Layer4.Size = Vector3.new(v71, v71, v71);
        local v72 = Random.new():NextNumber(42, 48);
        u48.Layer5.Mesh.Scale = Vector3.new(v72, v72, v72);
    end);
    local u73 = "BlastSpin";
    task.delay(10, function() -- Line: 43
        -- upvalues: RunService (ref), u73 (copy)
        pcall(function() -- Line: 44
            -- upvalues: RunService (ref), u73 (ref)
            RunService:UnbindFromRenderStep(u73);
        end);
    end);
    task.wait(0.8);

    if u54 and u54.Parent then
        u54:Destroy();
    end;

    if u58 and u58.Parent then
        u58:Destroy();
    end;

    RunService:UnbindFromRenderStep("BlastSpin");

    if u39 then
        u39.Enabled = true;
    end;

    if u48 and u48.Parent then
        for _, descendant in pairs(u48:GetDescendants()) do
            if descendant:IsA("BasePart") then
                TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Size = Vector3.new(descendant.Size.X * 10, descendant.Size.Y * 25, descendant.Size.Z * 10)
                }):Play();
            end;

            if descendant:IsA("SpecialMesh") then
                descendant.Parent:Destroy();
            end;

            if descendant:IsA("Beam") then
                descendant.Enabled = false;
            end;
        end;
    end;

    if u39 then
        TweenService:Create(u39, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = 1,
            Contrast = -5,
            Saturation = -1,
            TintColor = Color3.fromRGB(25, 0, 0)
        }):Play();
    end;

    task.wait(0.1);

    if u48 and u48.Parent then
        u48:Destroy();
    end;

    if u39 then
        u39.Enabled = false;
        u39.Brightness = 0;
        u39.Contrast = 0;
        u39.Saturation = 0;
        u39.TintColor = Color3.fromRGB(255, 255, 255);
    end;

    if u52 and u52.Parent then
        u52:Destroy();
    end;

    local v74 = {
        sent = Char,
        pos = v32
    };
    local sent3 = v74.sent;
    local Position3 = v74.pos.Position;
    local Character3 = game.Players.LocalPlayer.Character;
    local v75;

    if Character3 and Character3.PrimaryPart then
        v75 = Character3 == sent3 and true or ((Character3.PrimaryPart.Position - Position3).Magnitude < 200 and true or nil);
    else
        v75 = nil;
    end;

    if v75 then
        task.spawn(function() -- Line: 1043
            for i = 1, 3 do
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = 15,
                    Last = 3
                });
                task.wait(0.4);
                local _ = i;
            end;
        end);
    end;

    local u76;

    if v31 then
        u76 = Instance.new("BlurEffect");
        u76.Size = 10;
        u76.Parent = game.Lighting;
        local v77 = 15;

        if u76 then
            task.delay(v77 or 10, function() -- Line: 27
                -- upvalues: u76 (copy)
                pcall(function() -- Line: 28
                    -- upvalues: u76 (ref)
                    if u76 and u76.Parent then
                        u76:Destroy();
                    end;
                end);
            end);
        end;

        TweenService:Create(u76, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = 0
        }):Play();
        local BloomEffect = Instance.new("BloomEffect");
        BloomEffect.Parent = game.Lighting;
        BloomEffect.Intensity = 20;
        local v78 = 15;

        if BloomEffect then
            task.delay(v78 or 10, function() -- Line: 27
                -- upvalues: BloomEffect (copy)
                pcall(function() -- Line: 28
                    -- upvalues: BloomEffect (ref)
                    if BloomEffect and BloomEffect.Parent then
                        BloomEffect:Destroy();
                    end;
                end);
            end);
        end;

        TweenService:Create(BloomEffect, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Intensity = 0
        }):Play();
        local v79 = 0.8;

        if BloomEffect then
            task.delay(v79 or 10, function() -- Line: 27
                -- upvalues: BloomEffect (copy)
                pcall(function() -- Line: 28
                    -- upvalues: BloomEffect (ref)
                    if BloomEffect and BloomEffect.Parent then
                        BloomEffect:Destroy();
                    end;
                end);
            end);
        end;
    else
        u76 = nil;
    end;

    local u80 = u9.HUGEBEAM:Clone();
    local v81 = 15;

    if u80 then
        task.delay(v81 or 10, function() -- Line: 27
            -- upvalues: u80 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u80 (ref)
                if u80 and u80.Parent then
                    u80:Destroy();
                end;
            end);
        end);
    end;

    u80:SetPrimaryPartCFrame(CFrame.new(v32.Position) * CFrame.new(0, 500, 0) * CFrame.Angles(0, 0, -1.5707963267948966));
    u80.Parent = Thrown;

    for _, descendant in pairs(u80:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local Size = descendant.Size;
            descendant.Size = Vector3.new(descendant.Size.X / 2, descendant.Size.Y * 3, descendant.Size.Z / 2);
            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = Size
            }):Play();
        end;

        if descendant:IsA("Beam") then
            descendant.Enabled = false;
            task.delay(0.1, function() -- Line: 1093
                -- upvalues: descendant (copy)
                if descendant and descendant.Parent then
                    descendant.Enabled = true;
                end;
            end);
        end;
    end;

    local u82 = u9.GroundWinds2:Clone();
    local v83 = 15;

    if u82 then
        task.delay(v83 or 10, function() -- Line: 27
            -- upvalues: u82 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u82 (ref)
                if u82 and u82.Parent then
                    u82:Destroy();
                end;
            end);
        end);
    end;

    u82.CFrame = u80.Layer0.CFrame * CFrame.new(499, 0, 0) * CFrame.Angles(3.141592653589793, 0, 0);
    local v84 = CFrame.new(u82.Position, (Vector3.new(Char.HumanoidRootPart.Position.X, u52.Position.Y, Char.HumanoidRootPart.Position.Z))) * CFrame.Angles(3.141592653589793, 0, 0);
    local _, v85, _ = v84:ToOrientation();
    u82.CFrame = CFrame.new(v84.Position) * CFrame.Angles(0, v85, 0) * CFrame.Angles(3.141592653589793, 0, 0);
    u82.Parent = Thrown;
    Utility.EmitAllParticles(u82);
    task.spawn(function() -- Line: 1112
        -- upvalues: u82 (copy), u8 (ref), RunService (ref)
        local os_clock_ret = os.clock();
        pcall(function() -- Line: 1114
            -- upvalues: u82 (ref), os_clock_ret (copy), u8 (ref), RunService (ref)
            while u82 and (u82.Parent and os.clock() - os_clock_ret < 15) do
                for i = 1, #u8.WindLoop do
                    if not (u82 and (u82.Parent and os.clock() - os_clock_ret < 15)) then
                        return;
                    end;

                    u82.Mesh.TextureId = u8.WindLoop[i];
                    RunService.RenderStepped:Wait();
                    local _ = i;
                end;
            end;
        end);
    end);
    local u86 = u9.WindMesh3:Clone();
    local v87 = 15;

    if u86 then
        task.delay(v87 or 10, function() -- Line: 27
            -- upvalues: u86 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u86 (ref)
                if u86 and u86.Parent then
                    u86:Destroy();
                end;
            end);
        end);
    end;

    u86.Transparency = 0.05;
    u86.Mesh.Scale = Vector3.new(-100, -100, -100);
    u86.Mesh.VertexColor = Vector3.new(1, 1, 1);
    u86.CFrame = u80.Layer0.CFrame * CFrame.new(450, 0, 0);
    local v88 = u86.CFrame * CFrame.Angles(0, 0, 1.5707963267948966);
    local CFrame_Angles5 = CFrame.Angles;
    local v89 = Random.new():NextNumber(-180, 180);
    u86.CFrame = v88 * CFrame_Angles5(0, math.rad(v89), 0);
    u86.Parent = Thrown;
    TweenService:Create(u86.Mesh, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = Vector3.new(-150, -100, -150)
    }):Play();
    local TweenInfo_new_ret3 = TweenInfo.new(1, Enum.EasingStyle.Linear);
    local v90 = {};
    local CFrame2 = u86.CFrame;
    local CFrame_Angles6 = CFrame.Angles;
    local v91 = Random.new():NextNumber(-180, 180);
    v90.CFrame = CFrame2 * CFrame_Angles6(0, math.rad(v91), 0);
    TweenService:Create(u86, TweenInfo_new_ret3, v90):Play();
    Utility.PlayFlipbook(u86.Mesh, 1, u8.Wind3);
    local u92 = u9.WindMesh3:Clone();
    local v93 = 15;

    if u92 then
        task.delay(v93 or 10, function() -- Line: 27
            -- upvalues: u92 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u92 (ref)
                if u92 and u92.Parent then
                    u92:Destroy();
                end;
            end);
        end);
    end;

    u92.Name = "WindMesh4";
    u92.Transparency = 0.25;
    u92.CFrame = u80.Layer0.CFrame * CFrame.new(100, 0, 0);
    local v94 = u92.CFrame * CFrame.Angles(0, 0, 1.5707963267948966);
    local CFrame_Angles7 = CFrame.Angles;
    local v95 = Random.new():NextNumber(-180, 180);
    u92.CFrame = v94 * CFrame_Angles7(0, math.rad(v95), 0);
    u92.Mesh.Scale = Vector3.new(-100, -120, -130);
    u92.Mesh.VertexColor = Vector3.new(1, 1, 1);
    u92.Parent = Thrown;
    TweenService:Create(u92.Mesh, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = Vector3.new(-130, -110, -130)
    }):Play();
    local TweenInfo_new_ret4 = TweenInfo.new(1, Enum.EasingStyle.Linear);
    local v96 = {};
    local v97 = u92.CFrame * CFrame.new(-50, 0, 0);
    local CFrame_Angles8 = CFrame.Angles;
    local v98 = Random.new():NextNumber(-180, 180);
    v96.CFrame = v97 * CFrame_Angles8(0, math.rad(v98), 0);
    TweenService:Create(u92, TweenInfo_new_ret4, v96):Play();
    Utility.PlayFlipbook(u92.Mesh, 1, u8.Wind3);
    local u99 = u9.WindMesh3:Clone();
    local v100 = 15;

    if u99 then
        task.delay(v100 or 10, function() -- Line: 27
            -- upvalues: u99 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u99 (ref)
                if u99 and u99.Parent then
                    u99:Destroy();
                end;
            end);
        end);
    end;

    u99.Name = "WindMesh5";
    u99.Transparency = 0.25;
    u99.CFrame = u80.Layer0.CFrame * CFrame.new(150, 0, 0);
    local v101 = u99.CFrame * CFrame.Angles(0, 0, 1.5707963267948966);
    local CFrame_Angles9 = CFrame.Angles;
    local v102 = Random.new():NextNumber(-180, 180);
    u99.CFrame = v101 * CFrame_Angles9(0, math.rad(v102), 0);
    u99.Mesh.Scale = Vector3.new(-100, -100, -130);
    u99.Mesh.VertexColor = Vector3.new(1, 1, 1);
    u99.Parent = Thrown;
    TweenService:Create(u99.Mesh, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = Vector3.new(-103, -103, -103)
    }):Play();
    local TweenInfo_new_ret5 = TweenInfo.new(1, Enum.EasingStyle.Linear);
    local v103 = {};
    local v104 = u99.CFrame * CFrame.new(-30, 0, 0);
    local CFrame_Angles10 = CFrame.Angles;
    local v105 = Random.new():NextNumber(-180, 180);
    v103.CFrame = v104 * CFrame_Angles10(0, math.rad(v105), 0);
    TweenService:Create(u99, TweenInfo_new_ret5, v103):Play();
    Utility.PlayFlipbook(u99.Mesh, 1, u8.Wind3);
    local u106 = u9.WindMesh3:Clone();
    local v107 = 15;

    if u106 then
        task.delay(v107 or 10, function() -- Line: 27
            -- upvalues: u106 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u106 (ref)
                if u106 and u106.Parent then
                    u106:Destroy();
                end;
            end);
        end);
    end;

    u106.Name = "WindMesh6";
    u106.Transparency = 0.05;
    u106.CFrame = u80.Layer0.CFrame * CFrame.new(200, 0, 0);
    local v108 = u106.CFrame * CFrame.Angles(0, 0, 1.5707963267948966);
    local CFrame_Angles11 = CFrame.Angles;
    local v109 = Random.new():NextNumber(-180, 180);
    u106.CFrame = v108 * CFrame_Angles11(0, math.rad(v109), 0);
    u106.Mesh.Scale = Vector3.new(-100, -100, -130);
    u106.Mesh.VertexColor = Vector3.new(1, 1, 1);
    u106.Parent = Thrown;
    TweenService:Create(u106.Mesh, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = Vector3.new(-188, -188, -188)
    }):Play();
    local TweenInfo_new_ret6 = TweenInfo.new(1, Enum.EasingStyle.Linear);
    local v110 = {};
    local CFrame3 = u106.CFrame;
    local CFrame_Angles12 = CFrame.Angles;
    local v111 = Random.new():NextNumber(-180, 180);
    v110.CFrame = CFrame3 * CFrame_Angles12(0, math.rad(v111), 0);
    TweenService:Create(u106, TweenInfo_new_ret6, v110):Play();
    Utility.PlayFlipbook(u106.Mesh, 1.01, u8.Wind3, function() -- Line: 1185
        -- upvalues: u86 (copy), u92 (copy), u99 (copy), u106 (copy)
        if u86 and u86.Parent then
            u86:Destroy();
        end;

        if u92 and u92.Parent then
            u92:Destroy();
        end;

        if u99 and u99.Parent then
            u99:Destroy();
        end;

        if u106 and u106.Parent then
            u106:Destroy();
        end;
    end);
    task.wait(0.1);
    RunService:BindToRenderStep("BeamSize", Enum.RenderPriority.Camera.Value, function() -- Line: 1195
        -- upvalues: u80 (copy), RunService (ref)
        if not (u80 and u80.Parent) then
            RunService:UnbindFromRenderStep("BeamSize");

            return;
        end;

        local v112 = Random.new():NextNumber(38, 42);
        u80.Layer0.Size = Vector3.new(u80.Layer0.Size.X, v112, v112);
        local v113 = Random.new():NextNumber(93, 97);
        u80.Layer2.Size = Vector3.new(u80.Layer2.Size.X, v113, v113);
        local v114 = Random.new():NextNumber(98, 102);
        u80.Layer3.Size = Vector3.new(u80.Layer3.Size.X, v114, v114);
        local v115 = Random.new():NextNumber(78, 82);
        u80.Layer1.Size = Vector3.new(u80.Layer1.Size.X, v115, v115);
    end);
    local u116 = "BeamSize";
    task.delay(10, function() -- Line: 43
        -- upvalues: RunService (ref), u116 (copy)
        pcall(function() -- Line: 44
            -- upvalues: RunService (ref), u116 (ref)
            RunService:UnbindFromRenderStep(u116);
        end);
    end);
    task.wait(0.9);

    if u80 and u80.Parent then
        u80.Layer3.Wind.Enabled = false;
        u80.Layer3.Wind1.Enabled = false;
    end;

    if u76 then
        TweenService:Create(u76, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true), {
            Size = 24
        }):Play();
    end;

    if u82 and u82.Parent then
        for _, descendant in pairs(u82:GetDescendants()) do
            if descendant:IsA("Beam") then
                if descendant.Name == "Beam" then
                    descendant.TextureSpeed = 4;
                end;

                local v117 = descendant;
                local v118 = {};

                for i = 1, #descendant.Transparency.Keypoints do
                    table.insert(v118, NumberSequenceKeypoint.new(v117.Transparency.Keypoints[i].Time, 1));
                    local _ = i;
                end;

                local NumberSequence_new_ret = NumberSequence.new(v118);
                BoatTween:Create(v117, {
                    EasingStyle = "Sine",
                    EasingDirection = "Out",
                    StepType = "RenderStepped",
                    Time = v117.Name == "CartoonSmoke" and 0.1 or 2,
                    Goal = {
                        TextureSpeed = 0,
                        TextureLength = 1,
                        Transparency = NumberSequence_new_ret
                    }
                }):Play();
            elseif descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;
    end;

    if u80 and u80.Parent then
        for _, descendant in pairs(u80:GetDescendants()) do
            if descendant:IsA("BasePart") then
                TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Size = Vector3.new(descendant.Size.X, descendant.Size.Y * 3, descendant.Size.Z * 3)
                }):Play();
            end;

            if descendant:IsA("Beam") then
                descendant.Texture = "rbxassetid://13815517149";
                TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    TextureSpeed = 1
                }):Play();
            end;
        end;

        u80.Particles.P1.Lifetime = NumberRange.new(0.4, 0.4);
        u80.Particles.P1.Enabled = false;
        u80.Particles.P2.Lifetime = NumberRange.new(0.4, 0.4);
        u80.Particles.P2.Enabled = false;

        for _, descendant in pairs(u80.Layer1:GetDescendants()) do
            if descendant:IsA("Beam") then
                BoatTween:Create(descendant, {
                    Time = 1,
                    EasingStyle = "Quart",
                    EasingDirection = "Out",
                    StepType = "RenderStepped",
                    Goal = {
                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                    }
                }):Play();
            end;
        end;
    end;

    if u82 and u82.Parent then
        TweenService:Create(u82.Mesh, TweenInfo.new(0.75, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Scale = Vector3.new(-500, -300, -500)
        }):Play();
        TweenService:Create(u82, TweenInfo.new(0.75, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Transparency = 1
        }):Play();
    end;

    local u119 = u9.TH:Clone();
    local v120 = 15;

    if u119 then
        task.delay(v120 or 10, function() -- Line: 27
            -- upvalues: u119 (copy)
            pcall(function() -- Line: 28
                -- upvalues: u119 (ref)
                if u119 and u119.Parent then
                    u119:Destroy();
                end;
            end);
        end);
    end;

    u119.Parent = game.Workspace.Thrown;
    u119:ScaleTo(1.3);
    u119:PivotTo(CFrame.new(v32.Position));
    require(script.Parent.library).LifeScale({
        Scale = 2,
        FX = u119
    });
    require(script.Parent.library).PlayAttachment(u119);
    task.wait(0.4);

    if u39 and u39.Parent then
        u39:Destroy();
    end;

    if u76 and u76.Parent then
        u76:Destroy();
    end;

    RunService:UnbindFromRenderStep("BeamSize");
    task.wait(2);

    if Explosion and Explosion.Parent then
        Explosion:Destroy();
    end;

    if u80 and u80.Parent then
        u80:Destroy();
    end;

    if u82 and u82.Parent then
        u82:Destroy();
    end;
end;

return v10;