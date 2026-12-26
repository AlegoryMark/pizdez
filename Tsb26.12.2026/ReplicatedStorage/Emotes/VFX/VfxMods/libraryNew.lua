-- ModuleScript: libraryNew
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/libraryNew

-- Decompiled with Potassium's decompiler.

local u1 = {
    EFP = game.Workspace.Thrown
};
local BoatTween = require(game.ReplicatedStorage.library.BoatTween);
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
u1.MeshEmit = require(script.MeshEmit);

function u1.ProcessPart(p2) -- Line: 12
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

function u1.PlayTween(p5, p6, u7) -- Line: 28
    -- upvalues: BoatTween (copy)
    local u8 = BoatTween:Create(p5, p6);
    u8:Play();
    local u9 = nil;
    local u10 = false;

    local function cleanup() -- Line: 34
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

    u9 = u8.Completed:Once(function() -- Line: 41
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
end;

u1.Maid = require(game.ReplicatedStorage.library.Maid);
u1.Bezier = require(game.ReplicatedStorage.library.Bezier);

function u1.Impact(p11) -- Line: 54
    local u12 = p11:Clone();
    u12.Parent = game.Lighting;
    task.delay(0.1, function() -- Line: 57
        -- upvalues: u12 (copy)
        u12:Destroy();
    end);
end;

local function collectEmitters(p13) -- Line: 64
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

function u1.ChangeParticleColor(p18) -- Line: 82
    -- upvalues: collectEmitters (copy)
    local Particle = p18.Particle;
    local Color = p18.Color;
    local v19 = p18.Position or p18.Pos;
    local IsSmoke = p18.IsSmoke;
    local v20, v21 = collectEmitters(Particle);

    if not v19 then
        if Particle:IsA("Model") or Particle:IsA("BasePart") then
            v19 = Particle:GetPivot().Position;
        elseif Instance:IsA("Attachment") then
            v19 = Particle.WorldCFrame.Position;
        end;
    end;

    if not Color and v19 then
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
        local v22 = game.Workspace:Raycast(v19, Vector3.new(0, -100, 0), RaycastParams_new_ret);

        if v22 then
            Color = v22.Instance.Color;
        end;
    end;

    if not Color then
        return;
    end;

    local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color), ColorSequenceKeypoint.new(1, Color) });

    local function isSmokeName(p23) -- Line: 121
        local string_lower_ret = string.lower(p23.Name);

        return string.match(string_lower_ret, "smoke") or string.match(string_lower_ret, "dust") or p23.Name == "s";
    end;

    for i = 1, v21 do
        local v24 = v20[i];
        local v25;

        if IsSmoke then
            local string_lower_ret = string.lower(v24.Name);

            if string.match(string_lower_ret, "smoke") or (string.match(string_lower_ret, "dust") or v24.Name == "s") then
                v24.Color = ColorSequence_new_ret;
                v25 = i;
            else
                v25 = i;
            end;
        else
            v24.Color = ColorSequence_new_ret;
            v25 = i;
        end;
    end;
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map };

function u1.SetSmoke(p26) -- Line: 138
    -- upvalues: RaycastParams_new_ret (copy), collectEmitters (copy)
    local FX = p26.FX;
    local v27 = game.Workspace:Raycast(p26.Anchor.Position, Vector3.new(0, -(p26.Dist or 20), 0), RaycastParams_new_ret);

    if v27 then
        local Color = v27.Instance.Color;
        local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color), ColorSequenceKeypoint.new(1, Color) });
        local v28, v29 = collectEmitters(FX);

        for i = 1, v29 do
            v28[i].Color = ColorSequence_new_ret;
            local _ = i;
        end;

        return v27;
    end;
end;

function u1.BindScale(p30) -- Line: 160
    local FX = p30.FX;
    local v31 = p30.Init or 1;
    local u32 = p30.Maid:give(Instance.new("NumberValue"));
    u32.Value = v31;
    u32:giveTask(u32.Changed:Connect(function() -- Line: 167
        -- upvalues: FX (copy), u32 (copy)
        FX:ScaleTo(u32.Value);
    end));

    return u32;
end;

function u1.Able(p33) -- Line: 174
    local FX = p33.FX;
    local On = p33.On;

    if not FX then
        warn("Able called with nil FX");

        return;
    end;

    local Descendants = FX:GetDescendants();

    if On then
        for i = 1, #Descendants do
            local v34 = Descendants[i];
            local v35;

            if v34:IsA("ParticleEmitter") then
                shared.vfxrate(v34);
                v34.Enabled = true;
                v35 = i;
            elseif v34:IsA("ObjectValue") and v34:HasTag("MeshEmitter") then
                v34:SetAttribute("Enabled", true);
                v35 = i;
            else
                v35 = i;
            end;
        end;

        return;
    end;

    for i = 1, #Descendants do
        local v36 = Descendants[i];
        local v37;

        if v36:IsA("ParticleEmitter") then
            v36.Enabled = false;
            v37 = i;
        elseif v36:IsA("ObjectValue") and v36:HasTag("MeshEmitter") then
            v36:SetAttribute("Enabled", false);
            v37 = i;
        else
            v37 = i;
        end;
    end;
end;

function u1.WeldObject(...) -- Line: 206
    -- upvalues: TweenService (copy)
    local v38, v39, v40, v41, v42, v43 = ...;
    local u44 = v38:Clone();
    local Weld = Instance.new("Weld");
    Weld.Parent = v39;
    Weld.Part1 = u44.PrimaryPart;
    Weld.Part0 = v39;
    u44.Parent = v39.Parent;
    u44.Name = "ModuleWelded";

    if v40 then
        local Descendants = u44:GetDescendants();

        for i = 1, #Descendants do
            local u45 = Descendants[i];
            local v46;

            if u45:IsA("ParticleEmitter") or u45:IsA("Trail") then
                task.delay(v40, function() -- Line: 224
                    -- upvalues: u45 (copy), u44 (copy)
                    u45.Enabled = false;
                    task.wait(2);
                    u44:Destroy();
                end);
                v46 = i;
            else
                v46 = i;
            end;
        end;

        return;
    end;

    if v43 then
        task.delay(v42, function() -- Line: 233
            -- upvalues: u44 (copy)
            local Descendants = u44:GetDescendants();
            local v47 = 0;
            local v48 = {};

            for i = 1, #Descendants do
                local v49 = Descendants[i];
                local v50;

                if v49:IsA("BasePart") then
                    v49.Transparency = 1;
                    v50 = i;
                else
                    v50 = i;
                end;
            end;

            for i = 1, #Descendants do
                local v51 = Descendants[i];
                local v52;

                if v51:IsA("ParticleEmitter") and v51.Enabled or (v51:IsA("Beam") or (v51:IsA("Texture") or v51:IsA("Decal"))) then
                    if v51:IsA("ParticleEmitter") then
                        v47 = v47 + 1;
                        v48[v47] = {
                            emitter = v51,
                            count = v51:GetAttribute("EmitCount")
                        };
                    end;

                    v51:Destroy();
                    v52 = i;
                else
                    v52 = i;
                end;
            end;

            for i = 1, v47 do
                local v53 = v48[i];
                local v54;

                if v53.emitter and v53.count then
                    shared.smartEmit(v53.emitter, v53.count);
                    v54 = i;
                else
                    v54 = i;
                end;
            end;

            task.wait(3);
            u44:Destroy();
        end);

        return;
    end;

    if v42 then
        task.delay(v42, function() -- Line: 268
            -- upvalues: u44 (copy)
            u44:Destroy();
        end);

        return;
    end;

    if v41 then
        task.delay(v41, function() -- Line: 273
            -- upvalues: Weld (copy), u44 (copy), TweenService (ref)
            Weld:Destroy();
            u44.Parent = workspace.Thrown;
            task.wait(0.08);
            local Descendants = u44:GetDescendants();

            for i = 1, #Descendants do
                local v55 = Descendants[i];
                local v56;

                if v55:IsA("BasePart") then
                    v55.CanCollide = true;
                    v56 = i;
                elseif v55:IsA("ParticleEmitter") then
                    v55.Enabled = false;
                    v56 = i;
                else
                    v56 = i;
                end;
            end;

            task.wait(1.5);
            local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
            local Descendants2 = u44:GetDescendants();

            for i = 1, #Descendants2 do
                local v57 = Descendants2[i];
                local v58;

                if v57:IsA("BasePart") then
                    TweenService:Create(v57, TweenInfo_new_ret, {
                        Transparency = 1
                    }):Play();
                    v58 = i;
                else
                    v58 = i;
                end;
            end;

            task.wait(0.5);
            u44:Destroy();
        end);
    end;
end;

function u1.QuickWeld(p59) -- Line: 303
    -- upvalues: u1 (copy)
    local FX = p59.FX;
    local v60 = p59.C0 or CFrame.new(0, 0, 0);
    local P = p59.P;
    local Maid = p59.Maid;
    local v61 = FX:Clone();
    local Weld = Instance.new("Weld");

    if v61:IsA("Model") then
        Weld.Part0 = v61.PrimaryPart;
    else
        Weld.Part0 = v61;
    end;

    Weld.Part1 = P;
    Weld.C0 = v60;
    Weld.Parent = v61;
    v61.Parent = u1.EFP;
    Maid:give(v61);

    return v61, Weld;
end;

function u1.QuickFX(p62) -- Line: 326
    -- upvalues: RaycastParams_new_ret (copy), u1 (copy)
    local FX = p62.FX;
    local Anchor = p62.Anchor;
    local Maid = p62.Maid;

    if p62.Ray then
        local v63 = game.Workspace:Raycast(Anchor.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

        if not v63 then
            return;
        end;

        local v64, v65, v66 = Anchor:ToOrientation();
        Anchor = CFrame.new(v63.Position) * CFrame.Angles(v64, v65, v66);
    end;

    local v67 = FX:Clone();

    if v67:IsA("Model") then
        v67:PivotTo(Anchor);
    elseif v67:IsA("BasePart") then
        v67.CFrame = Anchor;
    end;

    if v67:IsA("Attachment") then
        v67.Parent = Anchor;
    else
        v67.Parent = u1.EFP;
    end;

    Maid:give(v67);

    return v67;
end;

function u1.LifeScale(p68) -- Line: 360
    local Scale = p68.Scale;
    local Descendants = p68.FX:GetDescendants();

    for i = 1, #Descendants do
        local v69 = Descendants[i];
        local v70;

        if v69:IsA("ParticleEmitter") then
            local Lifetime = v69.Lifetime;
            v69.Lifetime = NumberRange.new(Lifetime.Min * Scale, Lifetime.Max * Scale);
            v70 = i;
        elseif v69:IsA("ObjectValue") and v69:HasTag("MeshEmitter") then
            local Attribute = v69:GetAttribute("Lifetime");
            v69:SetAttribute("Lifetime", NumberRange.new(Attribute.Min * Scale, Attribute.Max * Scale));
            v70 = i;
        else
            v70 = i;
        end;
    end;
end;

function u1.dtwait(p71) -- Line: 377
    -- upvalues: RunService (copy)
    local v72 = 0;

    while v72 < p71 do
        v72 = v72 + RunService.Heartbeat:Wait();
    end;

    return v72;
end;

function u1.RaiseZIndex(p73) -- Line: 385
    -- upvalues: collectEmitters (copy)
    local Count = p73.Count;
    local v74, v75 = collectEmitters(p73.FX);

    for i = 1, v75 do
        local v76 = v74[i];
        v76.ZOffset = v76.ZOffset + Count;
        local _ = i;
    end;
end;

local function getColorMatchPercentage(p77, p78) -- Line: 395
    local v79 = (1 - math.sqrt((p77.R - p78.R) ^ 2 + (p77.G - p78.G) ^ 2 + (p77.B - p78.B) ^ 2) / 1.7320508) * 100;

    return math.clamp(v79, 0, 100);
end;

local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);

function u1.PlayAttachment(p80, p81, p82) -- Line: 407
    -- upvalues: RaycastParams_new_ret (copy), TweenInfo_new_ret (copy), u1 (copy), TweenService (copy), Debris (copy)
    if not p80:IsA("Part") and p80:IsA("Model") then
        local _ = p80.PrimaryPart;
    end;

    local u83;

    if p82 then
        u83 = p82.MeshIgnore;
    else
        u83 = p82;
    end;

    local v84 = nil;

    if p80:IsA("Attachment") then
        v84 = p80.WorldCFrame.Position;
    elseif p80:IsA("BasePart") then
        v84 = p80.Position;
    elseif p80:IsA("Model") then
        v84 = p80:GetPivot().Position;
    end;

    local Descendants = p80:GetDescendants();
    local v85 = false;

    for i = 1, #Descendants do
        local v86 = Descendants[i];
        local v87;

        if v86:IsA("ParticleEmitter") or v86:IsA("ObjectValue") and v86:HasTag("MeshEmitter") then
            local string_lower_ret = string.lower(v86.Name);

            if string.match(string_lower_ret, "smoke") or (string.match(string_lower_ret, "dust") or v86.Name == "s") then
                v85 = true;
                break;
            end;

            v87 = i;
        else
            v87 = i;
        end;
    end;

    local v88 = nil;

    if v85 and v84 then
        local v89 = game.Workspace:Raycast(v84 + Vector3.new(0, 1, 0), Vector3.new(0, -11, 0), RaycastParams_new_ret);

        if v89 then
            v88 = v89.Instance.Color;

            if v89.Instance.Material == Enum.Material.Grass then
                v88 = Color3.fromRGB(106, 57, 9);
            end;
        end;
    end;

    local v90;

    if v88 then
        v90 = ColorSequence.new(v88);
    else
        v90 = nil;
    end;

    local u91;

    if p82 then
        u91 = p82.Decrease;
    else
        u91 = p82;
    end;

    local v92 = p82 and p82.TweenTime or 0.5;
    local u93 = v92 == 0.5 and TweenInfo_new_ret or TweenInfo.new(v92, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);

    for i = 1, #Descendants do
        local u94 = Descendants[i];
        local u95 = u94:IsA("ParticleEmitter");
        local u96 = u94:IsA("ObjectValue") and u94:HasTag("MeshEmitter");
        local v97;

        if u95 or u96 then
            local Attributes = u94:GetAttributes();
            local EmitDelay = Attributes.EmitDelay;
            local u98 = Attributes.RepeatCount or 1;
            local RepeatDelay = Attributes.RepeatDelay;
            local EmitCount = Attributes.EmitCount;
            local EmitDuration = Attributes.EmitDuration;

            if v90 then
                local string_lower_ret = string.lower(u94.Name);

                if string.match(string_lower_ret, "smoke") or (string.match(string_lower_ret, "dust") or u94.Name == "s") then
                    if u96 then
                        u94:SetAttribute("Color", v90);
                    else
                        u94.Color = v90;
                    end;
                end;
            end;

            task.spawn(function() -- Line: 487
                -- upvalues: u98 (copy), EmitDelay (copy), u95 (copy), EmitCount (copy), u94 (copy), u91 (copy), u96 (copy), u83 (copy), EmitDuration (copy), RepeatDelay (copy)
                for i2 = 1, u98 do
                    if EmitDelay then
                        task.delay(EmitDelay, function() -- Line: 490
                            -- upvalues: u95 (ref), EmitCount (ref), u94 (ref), u91 (ref), u96 (ref), u83 (ref)
                            if u95 and EmitCount then
                                shared.smartEmit(u94, EmitCount / (u91 or 1));

                                return;
                            end;

                            if u96 and not u83 then
                                u94:SetAttribute("EMIT", true);
                            end;
                        end);
                    elseif u95 and EmitCount then
                        shared.smartEmit(u94, EmitCount / (u91 or 1));
                    elseif u96 and not u83 then
                        u94:SetAttribute("EMIT", true);
                    end;

                    if EmitDuration then
                        if u95 then
                            shared.vfxrate(u94);
                            u94.Enabled = true;
                        elseif not u83 then
                            u94:SetAttribute("Enabled", true);
                        end;

                        task.delay(EmitDuration, function() -- Line: 512
                            -- upvalues: u95 (ref), u94 (ref), u83 (ref)
                            if u95 then
                                u94.Enabled = false;

                                return;
                            end;

                            if not u83 then
                                u94:SetAttribute("Enabled", false);
                            end;
                        end);
                    end;

                    local v99;

                    if RepeatDelay then
                        task.wait(RepeatDelay);
                        v99 = i2;
                    else
                        v99 = i2;
                    end;
                end;
            end);
            v97 = i;
        elseif u94:IsA("PointLight") then
            if p81 then
                u1.PlayTween(u94, {
                    EasingStyle = "Sine",
                    Time = p81,
                    Goal = {
                        Brightness = 0
                    }
                });
                v97 = i;
            else
                v97 = i;
            end;
        elseif u94:IsA("Beam") then
            local Attributes = u94:GetAttributes();
            local Duration = Attributes.Duration;
            TweenService:Create(u94, u93, {
                Width0 = Attributes.Width0,
                Width1 = Attributes.Width1
            }):Play();

            if Duration then
                task.delay(Duration, function() -- Line: 541
                    -- upvalues: TweenService (ref), u94 (copy), u93 (copy)
                    TweenService:Create(u94, u93, {
                        Width0 = 0,
                        Width1 = 0
                    }):Play();
                end);
                v97 = i;
            else
                v97 = i;
            end;
        else
            v97 = i;
        end;
    end;

    if p81 then
        Debris:AddItem(p80, p81);
    end;
end;

function u1.Yield(p100) -- Line: 553
    -- upvalues: u1 (copy)
    local v101 = p100.Time or 5;
    local Char = p100.Char;
    local Event = p100.Event;
    local v102 = tick();

    while tick() - v102 < v101 do
        local v103 = Char:FindFirstChild(Event);

        if v103 then
            return v103;
        end;

        u1.dtwait(0.01);
    end;
end;

u1.FastSpawn = require(game.ReplicatedStorage.library.FastSpawn);

function u1.RandomRot() -- Line: 569
    local CFrame_Angles = CFrame.Angles;
    local math_random_ret = math.random(-360, 360);

    return CFrame_Angles(0, math.rad(math_random_ret), 0);
end;

function u1.PlayMesh(u104) -- Line: 573
    -- upvalues: u1 (copy), TweenService (copy)
    task.spawn(function() -- Line: 574
        -- upvalues: u104 (copy), u1 (ref), TweenService (ref)
        local Model = u104.Model;
        local Start = Model:FindFirstChild("Start");
        local End = Model:FindFirstChild("End");

        if not (Start and End) then
            warn("NO START OR END");

            return;
        end;

        local u105 = u104.Info or TweenInfo.new(1, Enum.EasingStyle.Sine);
        local Stay = u104.Stay;
        local Anchor = u104.Anchor;
        local u106 = u104.EndT or 1;
        local Del = u104.Del;
        local Skip = u104.Skip;
        Model.PrimaryPart = Start;

        if not Skip then
            local Children = Model:GetChildren();

            for i = 1, #Children do
                local v107 = Children[i];
                local v108;

                if v107:IsA("BasePart") then
                    v107.CanCollide = false;
                    v107.Anchored = true;
                    v108 = i;
                else
                    v108 = i;
                end;
            end;
        end;

        if Anchor then
            Model:PivotTo(Anchor);
        end;

        if u104.T then
            Start.Transparency = u104.T;
        end;

        End.Transparency = 1;
        Model.Parent = u1.EFP;
        local u109 = Start:FindFirstChildOfClass("SpecialMesh");
        local u110 = End:FindFirstChildOfClass("SpecialMesh");
        local v111 = Start:FindFirstChildOfClass("Decal");
        local v112 = End:FindFirstChildOfClass("Decal");

        if v112 and not Skip then
            v112.Transparency = 1;
        end;

        local u113 = 0;
        local u114;

        if v111 then
            local Children = Start:GetChildren();
            u114 = {};

            for i = 1, #Children do
                local v115 = Children[i];
                local v116;

                if v115:IsA("Decal") then
                    u113 = u113 + 1;
                    u114[u113] = v115;
                    v116 = i;
                else
                    v116 = i;
                end;
            end;
        else
            u114 = nil;
        end;

        local Size = End.Size;
        local CFrame2 = End.CFrame;

        if u110 then
            u110 = u110.Scale;
        end;

        local u117 = nil;

        if Del then
            TweenService:Create(Start, u105, {
                Size = Size,
                CFrame = CFrame2
            }):Play();
            task.delay(Del, function() -- Line: 641
                -- upvalues: u117 (ref), TweenService (ref), Start (copy), u105 (copy), u106 (copy), u114 (ref), u113 (ref), u109 (copy), u110 (copy)
                u117 = TweenService:Create(Start, u105, {
                    Transparency = u106
                });
                u117:Play();

                if u114 then
                    for i = 1, u113 do
                        TweenService:Create(u114[i], u105, {
                            Transparency = u106
                        }):Play();
                        local _ = i;
                    end;
                end;

                if u109 and u110 then
                    TweenService:Create(u109, u105, {
                        Scale = u110
                    }):Play();
                end;
            end);
        else
            if u109 and u110 then
                TweenService:Create(u109, u105, {
                    Scale = u110
                }):Play();
            end;

            if u114 then
                for i = 1, u113 do
                    TweenService:Create(u114[i], u105, {
                        Transparency = u106
                    }):Play();
                    local _ = i;
                end;

                u117 = TweenService:Create(Start, u105, {
                    Size = Size,
                    CFrame = CFrame2
                });
            else
                u117 = TweenService:Create(Start, u105, {
                    Size = Size,
                    Transparency = u106,
                    CFrame = CFrame2
                });
            end;

            u117:Play();
        end;

        if not Stay then
            if Del then
                task.wait(Del + 0.1);
            end;

            if u117 then
                u117.Completed:Connect(function() -- Line: 676
                    -- upvalues: Model (copy)
                    Model:Destroy();
                end);
            else
                Model:Destroy();
            end;
        end;
    end);
end;

function u1.PlayFlipBook(p118) -- Line: 686
    -- upvalues: u1 (copy), RunService (copy)
    local Mesh = p118.Mesh;
    local u119 = p118.Delta or 0.02;
    local DWC = p118.DWC;
    local u120 = p118.Repeat or 1;
    local u121 = p118.FPS or 1;
    local _ = p118.Loop;
    local Folder = Mesh:FindFirstChild("Folder");
    local Decal = Mesh:FindFirstChild("Decal");
    local u122 = DWC == nil and true or DWC;

    if Folder and Decal then
        u1.FastSpawn(function() -- Line: 702
            -- upvalues: Folder (copy), u120 (copy), Mesh (copy), u121 (copy), Decal (copy), u119 (copy), RunService (ref), u1 (ref), u122 (ref)
            local Children = Folder:GetChildren();
            local v123 = #Children;
            local v124 = Children[v123];
            local v125 = {};

            for i = 1, v123 do
                v125[Children[i].Name] = Children[i];
                local _ = i;
            end;

            for i = 1, u120 do
                if not Mesh:IsDescendantOf(game.Workspace) then
                    break;
                end;

                local _ = i;

                for i2 = 1, v123, u121 do
                    local v126 = v125[tostring(i2)] or v124;

                    if v126 then
                        Decal.Texture = v126.Texture;
                    end;

                    local v127;

                    if u119 == "Step" then
                        RunService.RenderStepped:Wait();
                        v127 = i2;
                    else
                        u1.dtwait(u119);
                        v127 = i2;
                    end;
                end;
            end;

            if u122 then
                Mesh:Destroy();
            end;
        end);
    end;
end;

function u1.GlassLight(p128) -- Line: 736
    local Highlight = Instance.new("Highlight");
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.Parent = p128;
end;

return u1;