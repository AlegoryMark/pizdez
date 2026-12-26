-- ModuleScript: library
-- Path: ReplicatedStorage/library

-- Decompiled with Potassium's decompiler.

local u1 = {
    EFP = game.Workspace.Thrown
};
local script_BoatTween = require(script.BoatTween);
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");

function u1.ProcessPart(p2) -- Line: 10
    -- upvalues: Debris (copy)
    local Maid = p2.Maid;
    local Part = p2.Part;
    local v3 = p2.Debri or 10;
    local Children = Maid:give(p2.FX:Clone()):GetChildren();

    for i = 1, #Children do
        local v4 = Children[i];
        Maid:give(v4);
        Debris:AddItem(v4, v3);
        v4.Parent = Part;
        local _ = i;
    end;
end;

function u1.PlayTween(p5, p6, u7) -- Line: 26
    -- upvalues: script_BoatTween (copy)
    local u8 = script_BoatTween:Create(p5, p6);
    u8:Play();
    local u9 = nil;
    local u10 = false;

    local function cleanup() -- Line: 32
        -- upvalues: u10 (ref), u9 (ref), u8 (copy)
        if u10 then
            return;
        end;

        u10 = true;

        if u9 then
            u9:Disconnect();
        end;

        u8:Destroy();
    end;

    u9 = u8.Completed:Once(function() -- Line: 39
        -- upvalues: u7 (copy), u10 (ref), u9 (ref), u8 (copy)
        if u7 then
            u7();
        end;

        if u10 then
            return;
        end;

        u10 = true;

        if u9 then
            u9:Disconnect();
        end;

        u8:Destroy();
    end);
    task.delay(p6.Time + 0.05, cleanup);

    return u8;
end;

u1.Maid = require(script.Maid);
u1.Bezier = require(script.Bezier);

function u1.Impact(p11) -- Line: 54
    local u12 = p11:Clone();
    u12.Parent = game.Lighting;
    task.delay(0.1, function() -- Line: 57
        -- upvalues: u12 (copy)
        u12:Destroy();
    end);
end;

local function collectEmitters(p13) -- Line: 62
    local v14 = {};
    local v15 = 0;

    if p13:IsA("ParticleEmitter") then
        v14[1] = p13;

        return v14, 1;
    end;

    local Descendants = p13:GetDescendants();

    for i = 1, #Descendants do
        local v16 = Descendants[i];
        local v17;

        if v16:IsA("ParticleEmitter") then
            v15 = v15 + 1;
            v14[v15] = v16;
            v17 = i;
        else
            v17 = i;
        end;
    end;

    return v14, v15;
end;

function u1.ChangeParticleColor(p18) -- Line: 80
    -- upvalues: collectEmitters (copy)
    local Color = p18.Color;
    local v19 = p18.Position or p18.Pos;
    local v20, v21 = collectEmitters(p18.Particle);

    if not Color and v19 then
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Built, workspace.Map };
        local v22 = workspace:Raycast(v19, Vector3.new(0, -100, 0), RaycastParams_new_ret);

        if v22 then
            Color = v22.Instance.Color;
        end;
    end;

    if not Color then
        return;
    end;

    local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color), ColorSequenceKeypoint.new(1, Color) });

    for i = 1, v21 do
        v20[i].Color = ColorSequence_new_ret;
        local _ = i;
    end;
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Built, workspace.Map };

function u1.SetSmoke(p23) -- Line: 114
    -- upvalues: RaycastParams_new_ret (copy), collectEmitters (copy)
    local FX = p23.FX;
    local v24 = workspace:Raycast(p23.Anchor.Position, Vector3.new(0, -(p23.Dist or 20), 0), RaycastParams_new_ret);

    if v24 then
        local Color = v24.Instance.Color;
        local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color), ColorSequenceKeypoint.new(1, Color) });
        local v25, v26 = collectEmitters(FX);

        for i = 1, v26 do
            v25[i].Color = ColorSequence_new_ret;
            local _ = i;
        end;

        return v24;
    end;
end;

function u1.BindScale(p27) -- Line: 136
    local FX = p27.FX;
    local v28 = p27.Init or 1;
    local u29 = p27.Maid:give(Instance.new("NumberValue"));
    u29.Value = v28;
    u29:giveTask(u29.Changed:Connect(function() -- Line: 143
        -- upvalues: FX (copy), u29 (copy)
        FX:ScaleTo(u29.Value);
    end));

    return u29;
end;

function u1.Able(p30) -- Line: 150
    local On = p30.On;
    local name = p30.name;
    local Descendants = p30.FX:GetDescendants();

    if On then
        if name then
            for i = 1, #Descendants do
                local v31 = Descendants[i];
                local v32;

                if v31:IsA("ParticleEmitter") and (not v31:GetAttribute("Cosmetic") and v31:GetAttribute(name)) then
                    shared.vfxrate(v31);
                    v31.Enabled = true;
                    v32 = i;
                else
                    v32 = i;
                end;
            end;

            return;
        end;

        for i = 1, #Descendants do
            local v33 = Descendants[i];
            local v34;

            if v33:IsA("ParticleEmitter") and not v33:GetAttribute("Cosmetic") then
                shared.vfxrate(v33);
                v33.Enabled = true;
                v34 = i;
            else
                v34 = i;
            end;
        end;

        return;
    end;

    if name then
        for i = 1, #Descendants do
            local v35 = Descendants[i];
            local v36;

            if v35:IsA("ParticleEmitter") and (not v35:GetAttribute("Cosmetic") and v35:GetAttribute(name)) then
                v35.Enabled = false;
                v36 = i;
            else
                v36 = i;
            end;
        end;

        return;
    end;

    for i = 1, #Descendants do
        local v37 = Descendants[i];
        local v38;

        if v37:IsA("ParticleEmitter") and not v37:GetAttribute("Cosmetic") then
            v37.Enabled = false;
            v38 = i;
        else
            v38 = i;
        end;
    end;
end;

function u1.WeldObject(...) -- Line: 194
    -- upvalues: TweenService (copy)
    local v39, v40, v41, v42, v43, v44 = ...;
    local u45 = v39:Clone();
    local Weld = Instance.new("Weld");
    Weld.Parent = v40;
    Weld.Part1 = u45.PrimaryPart;
    Weld.Part0 = v40;
    u45.Parent = v40.Parent;
    u45.Name = "ModuleWelded";

    if v41 then
        local Descendants = u45:GetDescendants();

        for i = 1, #Descendants do
            local u46 = Descendants[i];
            local v47;

            if u46:IsA("ParticleEmitter") or u46:IsA("Trail") then
                task.delay(v41, function() -- Line: 212
                    -- upvalues: u46 (copy), u45 (copy)
                    u46.Enabled = false;
                    task.wait(2);
                    u45:Destroy();
                end);
                v47 = i;
            else
                v47 = i;
            end;
        end;

        return;
    end;

    if v44 then
        task.delay(v43, function() -- Line: 221
            -- upvalues: u45 (copy)
            local Descendants = u45:GetDescendants();
            local v48 = 0;
            local v49 = {};

            for i = 1, #Descendants do
                local v50 = Descendants[i];
                local v51;

                if v50:IsA("BasePart") then
                    v50.Transparency = 1;
                    v51 = i;
                else
                    v51 = i;
                end;
            end;

            for i = 1, #Descendants do
                local v52 = Descendants[i];
                local v53;

                if v52:IsA("ParticleEmitter") and v52.Enabled or (v52:IsA("Beam") or (v52:IsA("Texture") or v52:IsA("Decal"))) then
                    if v52:IsA("ParticleEmitter") then
                        v48 = v48 + 1;
                        v49[v48] = {
                            emitter = v52,
                            count = v52:GetAttribute("EmitCount")
                        };
                    end;

                    v52:Destroy();
                    v53 = i;
                else
                    v53 = i;
                end;
            end;

            for i = 1, v48 do
                local v54 = v49[i];
                local v55;

                if v54.emitter and v54.count then
                    shared.smartEmit(v54.emitter, v54.count);
                    v55 = i;
                else
                    v55 = i;
                end;
            end;

            task.wait(3);
            u45:Destroy();
        end);

        return;
    end;

    if v43 then
        task.delay(v43, function() -- Line: 256
            -- upvalues: u45 (copy)
            u45:Destroy();
        end);

        return;
    end;

    if v42 then
        task.delay(v42, function() -- Line: 261
            -- upvalues: Weld (copy), u45 (copy), TweenService (ref)
            Weld:Destroy();
            u45.Parent = workspace.Thrown;
            task.wait(0.08);
            local Descendants = u45:GetDescendants();

            for i = 1, #Descendants do
                local v56 = Descendants[i];
                local v57;

                if v56:IsA("BasePart") then
                    v56.CanCollide = true;
                    v57 = i;
                elseif v56:IsA("ParticleEmitter") then
                    v56.Enabled = false;
                    v57 = i;
                else
                    v57 = i;
                end;
            end;

            task.wait(1.5);
            local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
            local Descendants2 = u45:GetDescendants();

            for i = 1, #Descendants2 do
                local v58 = Descendants2[i];
                local v59;

                if v58:IsA("BasePart") then
                    TweenService:Create(v58, TweenInfo_new_ret, {
                        Transparency = 1
                    }):Play();
                    v59 = i;
                else
                    v59 = i;
                end;
            end;

            task.wait(0.5);
            u45:Destroy();
        end);
    end;
end;

function u1.QuickWeld(p60) -- Line: 291
    -- upvalues: u1 (copy)
    local FX = p60.FX;
    local v61 = p60.C0 or CFrame.new(0, 0, 0);
    local P = p60.P;
    local Maid = p60.Maid;
    local u62 = FX:Clone();
    task.delay(35, function() -- Line: 299
        -- upvalues: u62 (ref)
        if u62 and u62.Parent then
            u62:Destroy();
        end;
    end);
    local Weld = Instance.new("Weld");

    if u62:IsA("Model") then
        Weld.Part0 = u62.PrimaryPart;
    else
        Weld.Part0 = u62;
        u62.CanCollide = false;
        u62.Massless = true;
        u62.Anchored = false;
    end;

    Weld.Part1 = P;
    Weld.C0 = v61;
    Weld.Parent = u62;
    u62.Parent = u1.EFP;
    Maid:give(u62);
    Weld.Name = "FXWELD";

    return u62, Weld;
end;

function u1.QuickFX(p63) -- Line: 327
    -- upvalues: RaycastParams_new_ret (copy), u1 (copy)
    local FX = p63.FX;
    local Anchor = p63.Anchor;
    local Maid = p63.Maid;

    if p63.Ray then
        local v64 = workspace:Raycast(Anchor.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

        if not v64 then
            return;
        end;

        local v65, v66, v67 = Anchor:ToOrientation();
        Anchor = CFrame.new(v64.Position) * CFrame.Angles(v65, v66, v67);
    end;

    local v68 = FX:Clone();

    if v68:IsA("Model") then
        v68:PivotTo(Anchor);
    elseif v68:IsA("BasePart") then
        v68.CFrame = Anchor;
    end;

    if v68:IsA("Attachment") then
        v68.Parent = Anchor;
    else
        v68.Parent = u1.EFP;
    end;

    Maid:give(v68);

    return v68;
end;

function u1.LifeScale(p69) -- Line: 361
    -- upvalues: collectEmitters (copy)
    local Scale = p69.Scale;
    local v70, v71 = collectEmitters(p69.FX);

    for i = 1, v71 do
        local v72 = v70[i];
        local Lifetime = v72.Lifetime;
        v72.Lifetime = NumberRange.new(Lifetime.Min * Scale, Lifetime.Max * Scale);
        local _ = i;
    end;
end;

function u1.dtwait(p73) -- Line: 373
    -- upvalues: RunService (copy)
    local v74 = 0;

    while v74 < p73 do
        v74 = v74 + RunService.Heartbeat:Wait();
    end;

    return v74;
end;

function u1.RaiseZIndex(p75) -- Line: 381
    -- upvalues: collectEmitters (copy)
    local Count = p75.Count;
    local v76, v77 = collectEmitters(p75.FX);

    for i = 1, v77 do
        local v78 = v76[i];
        v78.ZOffset = v78.ZOffset + Count;
        local _ = i;
    end;
end;

function u1.Yield(p79) -- Line: 391
    -- upvalues: u1 (copy)
    local v80 = p79.Time or 5;
    local Char = p79.Char;
    local Event = p79.Event;
    local v81 = tick();

    while tick() - v81 < v80 do
        local v82 = Char:FindFirstChild(Event);

        if v82 then
            return v82;
        end;

        u1.dtwait(0.01);
    end;
end;

local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);

function u1.PlayAttachment(p83, p84, p85) -- Line: 407
    -- upvalues: TweenInfo_new_ret (copy), RaycastParams_new_ret (copy), u1 (copy), TweenService (copy), Debris (copy)
    local v86 = nil;

    if p83:IsA("Attachment") then
        v86 = p83.WorldCFrame.Position;
    elseif p83:IsA("BasePart") then
        v86 = p83.Position;
    elseif p83:IsA("Model") then
        v86 = p83:GetPivot().Position;
    end;

    local Descendants = p83:GetDescendants();
    local v87 = nil;
    local v88 = false;
    local v89;

    if p85 then
        v89 = p85.Decrease;
    else
        v89 = p85;
    end;

    local v90 = p85 and p85.TweenTime or 0.5;
    local u91 = v90 == 0.5 and TweenInfo_new_ret or TweenInfo.new(v90, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);

    for i = 1, #Descendants do
        local u92 = Descendants[i];
        local v93;

        if u92:IsA("ParticleEmitter") then
            local string_lower_ret = string.lower(u92.Name);

            if string.match(string_lower_ret, "smoke") or string.match(string_lower_ret, "dust") then
                if not v88 then
                    v88 = true;

                    if v86 then
                        local v94 = workspace:Raycast(v86 + Vector3.new(0, 1, 0), Vector3.new(0, -10, 0), RaycastParams_new_ret);

                        if v94 then
                            v87 = ColorSequence.new(v94.Instance.Color);
                        end;
                    end;
                end;

                if v87 then
                    u92.Color = v87;
                end;
            end;

            local Attributes = u92:GetAttributes();
            local EmitDelay = Attributes.EmitDelay;
            local EmitCount = Attributes.EmitCount;
            local EmitDuration = Attributes.EmitDuration;
            local u95 = v89 or 1;

            if EmitDelay then
                task.delay(EmitDelay, function() -- Line: 454
                    -- upvalues: EmitCount (copy), u92 (copy), u95 (copy), EmitDuration (copy)
                    if EmitCount then
                        shared.smartEmit(u92, EmitCount / u95);
                    end;

                    if EmitDuration then
                        shared.vfxrate(u92);
                        u92.Enabled = true;
                        task.delay(EmitDuration, function() -- Line: 461
                            -- upvalues: u92 (ref)
                            u92.Enabled = false;
                        end);
                    end;
                end);
                v93 = i;
            else
                if EmitCount then
                    shared.smartEmit(u92, EmitCount / u95);
                end;

                if EmitDuration then
                    shared.vfxrate(u92);
                    u92.Enabled = true;
                    task.delay(EmitDuration, function() -- Line: 473
                        -- upvalues: u92 (copy)
                        u92.Enabled = false;
                    end);
                    v93 = i;
                else
                    v93 = i;
                end;
            end;
        elseif u92:IsA("PointLight") then
            if p84 then
                u1.PlayTween(u92, {
                    EasingStyle = "Sine",
                    Time = p84,
                    Goal = {
                        Brightness = 0
                    }
                });
                v93 = i;
            else
                v93 = i;
            end;
        elseif u92:IsA("Beam") then
            local Attributes = u92:GetAttributes();
            local Duration = Attributes.Duration;
            TweenService:Create(u92, u91, {
                Width0 = Attributes.Width0,
                Width1 = Attributes.Width1
            }):Play();

            if Duration then
                task.delay(Duration, function() -- Line: 493
                    -- upvalues: TweenService (ref), u92 (copy), u91 (copy)
                    TweenService:Create(u92, u91, {
                        Width0 = 0,
                        Width1 = 0
                    }):Play();
                end);
                v93 = i;
            else
                v93 = i;
            end;
        else
            v93 = i;
        end;
    end;

    if p84 then
        Debris:AddItem(p83, p84);
    end;
end;

u1.FastSpawn = require(script.FastSpawn);

function u1.RandomRot() -- Line: 507
    local CFrame_Angles = CFrame.Angles;
    local math_random_ret = math.random(-360, 360);

    return CFrame_Angles(0, math.rad(math_random_ret), 0);
end;

function u1.PlayMesh(u96) -- Line: 511
    -- upvalues: u1 (copy), TweenService (copy)
    task.spawn(function() -- Line: 512
        -- upvalues: u96 (copy), u1 (ref), TweenService (ref)
        local Model = u96.Model;
        local Start = Model:FindFirstChild("Start");
        local End = Model:FindFirstChild("End");

        if not (Start and End) then
            warn("NO START OR END");

            return;
        end;

        local u97 = u96.Info or TweenInfo.new(1, Enum.EasingStyle.Sine);
        local Stay = u96.Stay;
        local Anchor = u96.Anchor;
        local u98 = u96.EndT or 1;
        local Del = u96.Del;
        local Skip = u96.Skip;
        Model.PrimaryPart = Start;

        if not Skip then
            local Children = Model:GetChildren();

            for i = 1, #Children do
                local v99 = Children[i];
                local v100;

                if v99:IsA("BasePart") then
                    v99.CanCollide = false;
                    v99.Anchored = true;
                    v100 = i;
                else
                    v100 = i;
                end;
            end;
        end;

        if Anchor then
            Model:PivotTo(Anchor);
        end;

        if u96.T then
            Start.Transparency = u96.T;
        end;

        End.Transparency = 1;
        Model.Parent = u1.EFP;
        local u101 = Start:FindFirstChildOfClass("SpecialMesh");
        local u102 = End:FindFirstChildOfClass("SpecialMesh");
        local v103 = Start:FindFirstChildOfClass("Decal");
        local v104 = End:FindFirstChildOfClass("Decal");

        if v104 and not Skip then
            v104.Transparency = 1;
        end;

        local u105 = 0;
        local u106;

        if v103 then
            local Children = Start:GetChildren();
            u106 = {};

            for i = 1, #Children do
                local v107 = Children[i];
                local v108;

                if v107:IsA("Decal") then
                    u105 = u105 + 1;
                    u106[u105] = v107;
                    v108 = i;
                else
                    v108 = i;
                end;
            end;
        else
            u106 = nil;
        end;

        local Size = End.Size;
        local CFrame2 = End.CFrame;

        if u102 then
            u102 = u102.Scale;
        end;

        local u109 = nil;

        if Del then
            TweenService:Create(Start, u97, {
                Size = Size,
                CFrame = CFrame2
            }):Play();
            task.delay(Del, function() -- Line: 579
                -- upvalues: u109 (ref), TweenService (ref), Start (copy), u97 (copy), u98 (copy), u106 (ref), u105 (ref), u101 (copy), u102 (copy)
                u109 = TweenService:Create(Start, u97, {
                    Transparency = u98
                });
                u109:Play();

                if u106 then
                    for i = 1, u105 do
                        TweenService:Create(u106[i], u97, {
                            Transparency = u98
                        }):Play();
                        local _ = i;
                    end;
                end;

                if u101 and u102 then
                    TweenService:Create(u101, u97, {
                        Scale = u102
                    }):Play();
                end;
            end);
        else
            if u101 and u102 then
                TweenService:Create(u101, u97, {
                    Scale = u102
                }):Play();
            end;

            if u106 then
                for i = 1, u105 do
                    TweenService:Create(u106[i], u97, {
                        Transparency = u98
                    }):Play();
                    local _ = i;
                end;

                u109 = TweenService:Create(Start, u97, {
                    Size = Size,
                    CFrame = CFrame2
                });
            else
                u109 = TweenService:Create(Start, u97, {
                    Size = Size,
                    Transparency = u98,
                    CFrame = CFrame2
                });
            end;

            u109:Play();
        end;

        if not Stay then
            if Del then
                task.wait(Del + 0.1);
            end;

            if u109 then
                u109.Completed:Connect(function() -- Line: 614
                    -- upvalues: Model (copy)
                    Model:Destroy();
                end);
            else
                Model:Destroy();
            end;
        end;
    end);
end;

function u1.PlayFlipBook(p110) -- Line: 624
    -- upvalues: u1 (copy), RunService (copy)
    local Mesh = p110.Mesh;
    local u111 = p110.Delta or 0.02;
    local DWC = p110.DWC;
    local u112 = p110.Repeat or 1;
    local u113 = p110.FPS or 1;
    local _ = p110.Loop;
    local Folder = Mesh:FindFirstChild("Folder");
    local Decal = Mesh:FindFirstChild("Decal");
    local u114 = DWC == nil and true or DWC;

    if Folder and Decal then
        u1.FastSpawn(function() -- Line: 640
            -- upvalues: Folder (copy), u112 (copy), Mesh (copy), u113 (copy), Decal (copy), u111 (copy), RunService (ref), u1 (ref), u114 (ref)
            local Children = Folder:GetChildren();
            local v115 = #Children;
            local v116 = Children[v115];
            local v117 = {};

            for i = 1, v115 do
                v117[Children[i].Name] = Children[i];
                local _ = i;
            end;

            for i = 1, u112 do
                if not Mesh:IsDescendantOf(workspace) then
                    break;
                end;

                local _ = i;

                for i2 = 1, v115, u113 do
                    local v118 = v117[tostring(i2)] or v116;

                    if v118 then
                        Decal.Texture = v118.Texture;
                    end;

                    local v119;

                    if u111 == "Step" then
                        RunService.RenderStepped:Wait();
                        v119 = i2;
                    else
                        u1.dtwait(u111);
                        v119 = i2;
                    end;
                end;
            end;

            if u114 then
                Mesh:Destroy();
            end;
        end);
    end;
end;

function u1.CamShake() -- Line: 674
end;

function u1.GlassLight(p120) -- Line: 677
    local Highlight = Instance.new("Highlight");
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.Parent = p120;
end;

return u1;