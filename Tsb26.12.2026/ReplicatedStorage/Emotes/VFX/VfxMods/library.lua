-- ModuleScript: library
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/library

-- Decompiled with Potassium's decompiler.

local u1 = {
    EFP = game.Workspace.Thrown
};
local script_BoatTween = require(script.BoatTween);
local TweenService = game:GetService("TweenService");

function u1.ProcessPart(p2) -- Line: 21
    local Maid = p2.Maid;
    local Part = p2.Part;
    local v3 = p2.Debri or 10;
    local v4 = Maid:give(p2.FX:Clone());

    for _, child in pairs(v4:GetChildren()) do
        Maid:give(child);
        game.Debris:AddItem(child, v3);
        child.Parent = Part;
    end;
end;

function u1.PlayTween(p5, p6, u7) -- Line: 35
    -- upvalues: script_BoatTween (copy)
    local u8 = script_BoatTween:Create(p5, p6);
    u8:Play();
    local u9 = u8.Completed:Once(function() -- Line: 39
        -- upvalues: u7 (copy), u8 (copy)
        if u7 then
            u7();
        end;

        u8:Destroy();
    end);
    task.delay(p6.Time, function() -- Line: 45
        -- upvalues: u9 (copy), u8 (copy)
        u9:Disconnect();
        u8:Destroy();
    end);
end;

u1.Maid = require(script.Maid);
u1.Bezier = require(script.Bezier);

function u1.Impact(p10) -- Line: 55
    local u11 = p10:Clone();
    u11.Parent = game.Lighting;
    delay(0.1, function() -- Line: 58
        -- upvalues: u11 (copy)
        u11:Destroy();
    end);
end;

function u1.ChangeParticleColor(p12) -- Line: 64
    local Particle = p12.Particle;
    local Color = p12.Color;
    local v13 = p12.Position or p12.Pos;
    local v14 = {};

    if Particle:IsA("ParticleEmitter") then
        table.insert(v14, Particle);
    else
        for _, descendant in pairs(Particle:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                table.insert(v14, descendant);
            end;
        end;
    end;

    for _, v in pairs(v14) do
        if Color then
            local v15 = { ColorSequenceKeypoint.new(0, Color), ColorSequenceKeypoint.new(1, Color) };
            v.Color = ColorSequence.new(v15);
        else
            local Ray_new_ret = Ray.new(v13, Vector3.new(0, -100, 0));
            local v16 = game.Workspace:FindPartOnRayWithWhitelist(Ray_new_ret, { game.Workspace.World });

            if v16 then
                local v17 = { ColorSequenceKeypoint.new(0, v16.Color), ColorSequenceKeypoint.new(1, v16.Color) };
                v.Color = ColorSequence.new(v17);
            end;
        end;
    end;
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Built, game.Workspace.Map };

function u1.SetSmoke(p18) -- Line: 108
    -- upvalues: RaycastParams_new_ret (copy)
    local FX = p18.FX;
    local v19 = game.Workspace:Raycast(p18.Anchor.Position, Vector3.new(0, -(p18.Dist or 20), 0), RaycastParams_new_ret);

    if v19 then
        local v20 = { ColorSequenceKeypoint.new(0, v19.Instance.Color), ColorSequenceKeypoint.new(1, v19.Instance.Color) };

        for _, descendant in pairs(FX:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Color = ColorSequence.new(v20);
            end;
        end;

        return v19;
    end;
end;

function u1.BindScale(p21) -- Line: 130
    local FX = p21.FX;
    local v22 = p21.Init or 1;
    local u23 = p21.Maid:give(Instance.new("NumberValue"));
    u23.Value = v22;
    u23:giveTask(u23.Changed:Connect(function() -- Line: 137
        -- upvalues: FX (copy), u23 (copy)
        FX:ScaleTo(u23.Value);
    end));

    return u23;
end;

function u1.Able(p24) -- Line: 144
    local FX = p24.FX;

    if p24.On then
        for _, descendant in pairs(FX:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                shared.vfxrate(descendant);
                descendant.Enabled = true;
            end;
        end;

        return;
    end;

    for _, descendant in pairs(FX:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
        end;
    end;
end;

function u1.WeldObject(...) -- Line: 164
    -- upvalues: TweenService (copy)
    local v25, v26, v27, v28, v29, v30 = ...;
    local u31 = v25:Clone();
    local Weld = Instance.new("Weld");
    Weld.Parent = v26;
    Weld.Part1 = u31.PrimaryPart;
    Weld.Part0 = v26;
    u31.Parent = v26.Parent;
    u31.Name = "ModuleWelded";

    if v27 then
        for _, descendant in pairs(u31:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                task.delay(v27, function() -- Line: 180
                    -- upvalues: descendant (copy), u31 (copy)
                    descendant.Enabled = false;
                    task.wait(2);
                    u31:Destroy();
                end);
            end;
        end;

        return;
    end;

    if v30 then
        task.delay(v29, function() -- Line: 190
            -- upvalues: u31 (copy)
            for _, descendant in pairs(u31:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Transparency = 1;
                end;
            end;

            for _, descendant in pairs(u31:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and descendant.Enabled == true or (descendant:IsA("Beam") or (descendant:IsA("Texture") or descendant:IsA("Decal"))) then
                    descendant:Destroy();
                end;
            end;

            for _, descendant in pairs(u31:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;

            task.wait(3);
            u31:Destroy();
        end);

        return;
    end;

    if v29 then
        task.delay(v29, function() -- Line: 204
            -- upvalues: u31 (copy)
            u31:Destroy();
        end);

        return;
    end;

    if v28 then
        task.delay(v28, function() -- Line: 209
            -- upvalues: Weld (copy), u31 (copy), TweenService (ref)
            Weld:Destroy();
            u31.Parent = workspace.Thrown;
            task.wait(0.08);

            for _, descendant in pairs(u31:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CanCollide = true;
                end;
            end;

            for _, descendant in pairs(u31:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;

            task.wait(1.5);

            for _, descendant in pairs(u31:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        Transparency = 1
                    }):Play();
                end;
            end;

            task.wait(0.5);
            u31:Destroy();
        end);
    end;
end;

function u1.QuickWeld(p32) -- Line: 230
    -- upvalues: u1 (copy)
    local FX = p32.FX;
    local v33 = p32.C0 or CFrame.new(0, 0, 0);
    local P = p32.P;
    local Maid = p32.Maid;
    local v34 = FX:Clone();
    local Weld = Instance.new("Weld");

    if v34:IsA("Model") then
        Weld.Part0 = v34.PrimaryPart;
    else
        Weld.Part0 = v34;
    end;

    Weld.Part1 = P;
    Weld.C0 = v33;
    Weld.Parent = v34;
    v34.Parent = u1.EFP;
    Maid:give(v34);

    return v34, Weld;
end;

function u1.QuickFX(p35) -- Line: 253
    -- upvalues: RaycastParams_new_ret (copy), u1 (copy)
    local FX = p35.FX;
    local Anchor = p35.Anchor;
    local Maid = p35.Maid;

    if p35.Ray then
        local v36 = game.Workspace:Raycast(Anchor.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

        if not v36 then
            return;
        end;

        local v37, v38, v39 = Anchor:ToOrientation();
        Anchor = CFrame.new(v36.Position) * CFrame.Angles(v37, v38, v39);
    end;

    local v40 = FX:Clone();

    if v40:IsA("Model") then
        v40:PivotTo(Anchor);
    elseif v40:IsA("BasePart") then
        v40.CFrame = Anchor;
    end;

    if v40:IsA("Attachment") then
        v40.Parent = Anchor;
    else
        v40.Parent = u1.EFP;
    end;

    Maid:give(v40);

    return v40;
end;

function u1.LifeScale(p41) -- Line: 290
    local Scale = p41.Scale;

    for _, descendant in pairs(p41.FX:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * Scale, descendant.Lifetime.Max * Scale);
        end;
    end;
end;

function u1.dtwait(p42) -- Line: 302
    local v43 = 0;

    while v43 < p42 do
        v43 = v43 + game:GetService("RunService").Heartbeat:Wait();
    end;

    return v43;
end;

function u1.RaiseZIndex(p44) -- Line: 312
    local Count = p44.Count;

    for _, descendant in pairs(p44.FX:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.ZOffset = descendant.ZOffset + Count;
        end;
    end;
end;

function u1.WeldObject(...) -- Line: 323
    -- upvalues: TweenService (copy)
    local v45, v46, v47, v48, v49, v50 = ...;
    local u51 = v45:Clone();
    local Weld = Instance.new("Weld");
    Weld.Parent = v46;
    Weld.Part1 = u51.PrimaryPart;
    Weld.Part0 = v46;
    u51.Parent = v46.Parent;
    u51.Name = "ModuleWelded";

    if v47 then
        for _, descendant in pairs(u51:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                task.delay(v47, function() -- Line: 339
                    -- upvalues: descendant (copy), u51 (copy)
                    descendant.Enabled = false;
                    task.wait(2);
                    u51:Destroy();
                end);
            end;
        end;

        return;
    end;

    if v50 then
        task.delay(v49, function() -- Line: 349
            -- upvalues: u51 (copy)
            for _, descendant in pairs(u51:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Transparency = 1;
                end;
            end;

            for _, descendant in pairs(u51:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and descendant.Enabled == true or (descendant:IsA("Beam") or (descendant:IsA("Texture") or descendant:IsA("Decal"))) then
                    descendant:Destroy();
                end;
            end;

            for _, descendant in pairs(u51:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                end;
            end;

            task.wait(3);
            u51:Destroy();
        end);

        return;
    end;

    if v49 then
        task.delay(v49, function() -- Line: 363
            -- upvalues: u51 (copy)
            u51:Destroy();
        end);

        return;
    end;

    if v48 then
        task.delay(v48, function() -- Line: 368
            -- upvalues: Weld (copy), u51 (copy), TweenService (ref)
            Weld:Destroy();
            u51.Parent = workspace.Thrown;
            task.wait(0.08);

            for _, descendant in pairs(u51:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CanCollide = true;
                end;
            end;

            for _, descendant in pairs(u51:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;

            task.wait(1.5);

            for _, descendant in pairs(u51:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        Transparency = 1
                    }):Play();
                end;
            end;

            task.wait(0.5);
            u51:Destroy();
        end);
    end;
end;

function u1.PlayAttachment(p52, p53, p54) -- Line: 389
    -- upvalues: RaycastParams_new_ret (copy), u1 (copy)
    local v55;

    if p52:IsA("Part") or not p52:IsA("Model") then
        v55 = nil;
    else
        v55 = p52.PrimaryPart;
    end;

    if v55 then
        game.Workspace:Raycast(v55.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);
    end;

    local v56 = nil;

    if p52:IsA("Attachment") then
        v56 = p52.WorldCFrame.Position;
    elseif p52:IsA("BasePart") then
        v56 = p52.Position;
    elseif p52:IsA("Model") then
        v56 = p52:GetPivot().Position;
    end;

    local v57 = game.Workspace:Raycast(v56, Vector3.new(0, -10, 0), RaycastParams_new_ret);

    for _, descendant in pairs(p52:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local Attributes = descendant:GetAttributes();
            local EmitDelay = Attributes.EmitDelay;
            local u58 = Attributes.RepeatCount or 1;
            local RepeatDelay = Attributes.RepeatDelay;

            if v57 and (string.match(string.lower(descendant.Name), "smoke") or string.match(string.lower(descendant.Name), "dust")) then
                descendant.Color = ColorSequence.new(v57.Instance.Color);
            end;

            task.spawn(function() -- Line: 435
                -- upvalues: u58 (copy), EmitDelay (copy), descendant (copy), Attributes (copy), RepeatDelay (copy)
                for i = 1, u58 do
                    if EmitDelay then
                        task.delay(EmitDelay, function() -- Line: 438
                            -- upvalues: descendant (ref), Attributes (ref)
                            shared.smartEmit(descendant, Attributes.EmitCount);
                        end);
                    else
                        shared.smartEmit(descendant, Attributes.EmitCount);
                    end;

                    if Attributes.EmitDuration then
                        shared.vfxrate(descendant);
                        descendant.Enabled = true;
                        task.delay(Attributes.EmitDuration, function() -- Line: 449
                            -- upvalues: descendant (ref)
                            descendant.Enabled = false;
                        end);
                    end;

                    local v59;

                    if RepeatDelay then
                        task.wait(RepeatDelay);
                        v59 = i;
                    else
                        v59 = i;
                    end;
                end;
            end);
        end;

        if descendant:IsA("PointLight") and p53 then
            u1.PlayTween(descendant, {
                EasingStyle = "Sine",
                Time = p53,
                Goal = {
                    Brightness = 0
                }
            });
        end;

        if descendant:IsA("Beam") then
            local Attributes = descendant:GetAttributes();
            local Duration = Attributes.Duration;
            local u60 = not (p54 and p54.TweenTime) and 0.5 or p54.TweenTime;

            local function Shut_OFF() -- Line: 481
                -- upvalues: descendant (copy), u60 (ref)
                game:GetService("TweenService"):Create(descendant, TweenInfo.new(u60, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Width1 = 0,
                    Width0 = 0
                }):Play();
            end;

            (function() -- Line: 485, Name: Turn_ON
                -- upvalues: descendant (copy), u60 (ref), Attributes (copy)
                game:GetService("TweenService"):Create(descendant, TweenInfo.new(u60, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Width1 = Attributes.Width1,
                    Width0 = Attributes.Width0
                }):Play();
            end)();

            if Duration then
                task.delay(Duration, function() -- Line: 493
                    -- upvalues: Shut_OFF (copy)
                    Shut_OFF();
                end);
            end;
        end;
    end;

    if p53 then
        game.Debris:AddItem(p52, p53);
    end;
end;

function u1.Yield(p61) -- Line: 509
    -- upvalues: u1 (copy)
    local v62 = p61.Time or 5;
    local Char = p61.Char;
    local Event = p61.Event;
    local v63 = tick();

    while tick() - v63 < v62 do
        local v64 = Char:FindFirstChild(Event);

        if v64 then
            return v64;
        end;

        u1.dtwait(0.01);
    end;
end;

u1.FastSpawn = require(script.FastSpawn);

function u1.RandomRot() -- Line: 593
    local CFrame_Angles = CFrame.Angles;
    local math_random_ret = math.random(-360, 360);

    return CFrame_Angles(0, math.rad(math_random_ret), 0);
end;

function u1.PlayMesh(u65) -- Line: 597
    -- upvalues: u1 (copy)
    task.spawn(function() -- Line: 598
        -- upvalues: u65 (copy), u1 (ref)
        local Model = u65.Model;
        local u66 = u65.Info or TweenInfo.new(1, Enum.EasingStyle.Sine);
        local Start = Model:FindFirstChild("Start");
        local End = Model:FindFirstChild("End");
        local Stay = u65.Stay;
        local Anchor = u65.Anchor;
        local u67 = u65.EndT or 1;
        local Del = u65.Del;
        local Skip = u65.Skip;

        if not (Start and End) then
            warn("NO START OR END");

            return;
        end;

        Model.PrimaryPart = Start;

        if not Skip then
            for _, child in pairs(Model:GetChildren()) do
                if child:IsA("BasePart") then
                    child.CanCollide = false;
                    child.Anchored = true;
                end;
            end;
        end;

        if Anchor then
            Model:SetPrimaryPartCFrame(Anchor);
        end;

        if u65.T then
            Start.Transparency = u65.T;
        end;

        End.Transparency = 1;
        Model.Parent = u1.EFP;
        local u68 = Start:FindFirstChildOfClass("Decal");
        local u69 = Start:FindFirstChildOfClass("SpecialMesh");
        local u70 = End:FindFirstChildOfClass("SpecialMesh");
        local v71 = End:FindFirstChildOfClass("Decal");

        if v71 and not Skip then
            v71.Transparency = 1;
        end;

        local u72 = nil;

        if Del then
            game:GetService("TweenService"):Create(Start, u66, {
                Size = End.Size,
                CFrame = End.CFrame
            }):Play();
            task.delay(Del, function() -- Line: 642
                -- upvalues: u72 (ref), Start (copy), u66 (copy), u67 (copy), u68 (copy), u69 (copy), u70 (copy)
                u72 = game:GetService("TweenService"):Create(Start, u66, {
                    Transparency = u67
                });
                u72:Play();

                if u68 then
                    for _, child in pairs(Start:GetChildren()) do
                        if child:IsA("Decal") then
                            game:GetService("TweenService"):Create(child, u66, {
                                Transparency = u67
                            }):Play();
                        end;
                    end;
                end;

                if u69 then
                    u72 = game:GetService("TweenService"):Create(u69, u66, {
                        Scale = u70.Scale
                    }):Play();
                end;
            end);
        else
            if u69 then
                game:GetService("TweenService"):Create(u69, u66, {
                    Scale = u70.Scale
                }):Play();
            end;

            if u68 then
                for _, child in pairs(Start:GetChildren()) do
                    if child:IsA("Decal") then
                        game:GetService("TweenService"):Create(child, u66, {
                            Transparency = u67
                        }):Play();
                    end;
                end;

                u72 = game:GetService("TweenService"):Create(Start, u66, {
                    Size = End.Size,
                    CFrame = End.CFrame
                });
                u72:Play();
            else
                u72 = game:GetService("TweenService"):Create(Start, u66, {
                    Size = End.Size,
                    Transparency = u67,
                    CFrame = End.CFrame
                });
                u72:Play();
            end;
        end;

        if not Stay then
            if Del then
                task.wait(Del + 0.1);
            end;

            u72.Completed:Connect(function() -- Line: 685
                -- upvalues: Model (copy)
                Model:Destroy();
            end);
        end;
    end);
end;

function u1.PlayFlipBook(p73) -- Line: 695
    -- upvalues: u1 (copy)
    local Mesh = p73.Mesh;
    local u74 = p73.Delta or 0.02;
    local DWC = p73.DWC;
    local u75 = p73.Repeat or 1;
    local u76 = p73.FPS or 1;
    local _ = p73.Loop;
    local Folder = Mesh:FindFirstChild("Folder");
    local Decal = Mesh:FindFirstChild("Decal");
    local u77 = DWC == nil and true or DWC;

    if Folder and Decal then
        u1.FastSpawn(function() -- Line: 712
            -- upvalues: u75 (copy), Mesh (copy), Folder (copy), u76 (copy), Decal (copy), u74 (copy), u1 (ref), u77 (ref)
            for i = 1, u75 do
                if not Mesh:IsDescendantOf(game.Workspace) then
                    break;
                end;

                local _ = i;

                for i2 = 1, #Folder:GetChildren(), u76 do
                    local v78 = Folder:FindFirstChild((tostring(i2))) or Folder:GetChildren()[#Folder:GetChildren()];

                    if v78 then
                        Decal.Texture = v78.Texture;
                    end;

                    local v79;

                    if u74 == "Step" then
                        game:GetService("RunService").RenderStepped:Wait();
                        v79 = i2;
                    else
                        u1.dtwait(u74);
                        v79 = i2;
                    end;
                end;
            end;

            if u77 and u77 ~= false then
                Mesh:Destroy();
            end;
        end);
    end;
end;

function u1.GlassLight(p80) -- Line: 741
    local Highlight = Instance.new("Highlight");
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.Parent = p80;
end;

return u1;