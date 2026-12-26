-- ModuleScript: VFXPlayback
-- Path: ReplicatedStorage/RaceGame/KartShared/VFXPlayback

-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local Lighting = game:GetService("Lighting");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local u8 = {
    PlayTween = function(p1: userdata, p2: userdata, p3: table, u4: function?) -- Line: 10, Name: PlayTween
        -- upvalues: TweenService (copy)
        local u5 = TweenService:Create(p1, p2, p3);
        u5.Completed:Once(function() -- Line: 12
            -- upvalues: u4 (copy), u5 (copy)
            if u4 then
                u4();
            end;

            u5:Destroy();
        end);
        u5:Play();

        return u5;
    end,

    dtwait = function(p6: number) -- Line: 22, Name: dtwait
        -- upvalues: RunService (copy)
        local v7 = 0;

        while v7 < p6 do
            v7 = v7 + RunService.Heartbeat:Wait();
        end;

        return v7;
    end
};

function u8.PlayAttachment(p9: userdata, p10: number?, p11: table?) -- Line: 34
    -- upvalues: u8 (copy), TweenService (copy), Debris (copy)
    local v12 = p11 and p11.TweenTime or 0.5;

    for _, descendant in p9:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local Attributes = descendant:GetAttributes();
            local u13 = Attributes.EmitCount or 16;

            if Attributes.EmitDelay then
                task.delay(Attributes.EmitDelay, function() -- Line: 45
                    -- upvalues: descendant (copy), u13 (copy)
                    if descendant.Parent then
                        descendant:Emit(u13);
                    end;
                end);
            else
                descendant:Emit(u13);
            end;

            if Attributes.EmitDuration then
                descendant.Enabled = true;
                task.delay(Attributes.EmitDuration, function() -- Line: 56
                    -- upvalues: descendant (copy)
                    if descendant.Parent then
                        descendant.Enabled = false;
                    end;
                end);
            end;
        elseif descendant:IsA("PointLight") or (descendant:IsA("SpotLight") or descendant:IsA("SurfaceLight")) then
            if p10 then
                u8.PlayTween(descendant, TweenInfo.new(p10, Enum.EasingStyle.Sine), {
                    Brightness = 0
                });
            end;
        elseif descendant:IsA("Beam") then
            local Attributes = descendant:GetAttributes();
            local v14 = Attributes.Width0 or descendant.Width0;
            local v15 = Attributes.Width1 or descendant.Width1;
            local TweenInfo_new_ret = TweenInfo.new(v12, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            TweenService:Create(descendant, TweenInfo_new_ret, {
                Width0 = v14,
                Width1 = v15
            }):Play();

            if Attributes.Duration then
                task.delay(Attributes.Duration, function() -- Line: 77
                    -- upvalues: descendant (copy), TweenService (ref), TweenInfo_new_ret (copy)
                    if descendant.Parent then
                        TweenService:Create(descendant, TweenInfo_new_ret, {
                            Width0 = 0,
                            Width1 = 0
                        }):Play();
                    end;
                end);
            end;
        end;
    end;

    if p10 then
        Debris:AddItem(p9, p10);
    end;
end;

local function collectEmitters(p16: userdata) -- Line: 91
    if p16:IsA("ParticleEmitter") then
        return { p16 };
    end;

    local v17 = {};

    for _, descendant in p16:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            table.insert(v17, descendant);
        end;
    end;

    return v17;
end;

function u8.ChangeParticleColor(p18: table) -- Line: 112
    -- upvalues: collectEmitters (copy)
    local v19 = collectEmitters(p18.Particle);
    local Color = p18.Color;

    if not Color then
        local v20 = p18.Position or p18.Pos;

        if not v20 then
            return;
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = p18.GroundFilter or { workspace:FindFirstChild("World") or workspace };
        local v21 = workspace:Raycast(v20, Vector3.new(0, -100, 0), RaycastParams_new_ret);

        if not (v21 and v21.Instance:IsA("BasePart")) then
            return;
        end;

        Color = v21.Instance.Color;
    end;

    local ColorSequence_new_ret = ColorSequence.new(Color);

    for _, v in v19 do
        v.Color = ColorSequence_new_ret;
    end;
end;

function u8.Able(p22: table) -- Line: 139
    -- upvalues: collectEmitters (copy)
    for _, v in collectEmitters(p22.FX) do
        v.Enabled = p22.On;
    end;
end;

function u8.LifeScale(p23: table) -- Line: 145
    -- upvalues: collectEmitters (copy)
    for _, v in collectEmitters(p23.FX) do
        v.Lifetime = NumberRange.new(v.Lifetime.Min * p23.Scale, v.Lifetime.Max * p23.Scale);
    end;
end;

function u8.RaiseZIndex(p24: table) -- Line: 151
    -- upvalues: collectEmitters (copy)
    for _, v in collectEmitters(p24.FX) do
        v.ZOffset = v.ZOffset + p24.Count;
    end;
end;

function u8.BindScale(u25: table) -- Line: 157
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = u25.Init or 1;
    local v26 = NumberValue.Changed:Connect(function() -- Line: 161
        -- upvalues: u25 (copy), NumberValue (copy)
        if u25.FX.Parent then
            u25.FX:ScaleTo(NumberValue.Value);
        end;
    end);

    if u25.Maid then
        u25.Maid:giveTask(NumberValue);
        u25.Maid:giveTask(v26);
    end;

    return NumberValue;
end;

function u8.RandomRot() -- Line: 176
    local CFrame_Angles = CFrame.Angles;
    local math_random_ret = math.random(-360, 360);

    return CFrame_Angles(0, math.rad(math_random_ret), 0);
end;

function u8.Impact(p27: userdata, p28: number?) -- Line: 180
    -- upvalues: Lighting (copy), Debris (copy)
    local v29 = p27:Clone();
    v29.Parent = Lighting;
    Debris:AddItem(v29, p28 or 0.1);
end;

function u8.PlayMesh(u30: table) -- Line: 197
    -- upvalues: TweenService (copy), Debris (copy)
    task.spawn(function() -- Line: 198
        -- upvalues: u30 (copy), TweenService (ref), Debris (ref)
        local Model = u30.Model;
        local u31 = u30.Info or TweenInfo.new(1, Enum.EasingStyle.Sine);
        local Start = Model:FindFirstChild("Start");
        local End = Model:FindFirstChild("End");

        if not (Start and End) then
            warn("[VFXPlayback] PlayMesh needs parts named \'Start\' and \'End\' in " .. Model:GetFullName());

            return;
        end;

        Model.PrimaryPart = Start;

        if not u30.Skip then
            for _, child in Model:GetChildren() do
                if child:IsA("BasePart") then
                    child.CanCollide = false;
                    child.Anchored = true;
                end;
            end;
        end;

        if u30.Anchor then
            Model:PivotTo(u30.Anchor);
        end;

        if u30.T then
            Start.Transparency = u30.T;
        end;

        End.Transparency = 1;
        Model.Parent = workspace:FindFirstChild("Effects") or workspace;
        local u32 = u30.EndT or 1;
        local u33 = Start:FindFirstChildOfClass("SpecialMesh");
        local u34 = End:FindFirstChildOfClass("SpecialMesh");

        local function fadeDecals() -- Line: 234
            -- upvalues: Start (copy), TweenService (ref), u31 (copy), u32 (copy)
            for _, child in Start:GetChildren() do
                if child:IsA("Decal") then
                    TweenService:Create(child, u31, {
                        Transparency = u32
                    }):Play();
                end;
            end;
        end;

        TweenService:Create(Start, u31, {
            Size = End.Size,
            CFrame = End.CFrame
        }):Play();

        if u30.Del then
            task.delay(u30.Del, function() -- Line: 246
                -- upvalues: Start (copy), TweenService (ref), u31 (copy), u32 (copy), fadeDecals (copy), u33 (copy), u34 (copy)
                if not Start.Parent then
                    return;
                end;

                TweenService:Create(Start, u31, {
                    Transparency = u32
                }):Play();
                fadeDecals();

                if u33 and u34 then
                    TweenService:Create(u33, u31, {
                        Scale = u34.Scale
                    }):Play();
                end;
            end);
        else
            TweenService:Create(Start, u31, {
                Transparency = u32
            }):Play();
            fadeDecals();

            if u33 and u34 then
                TweenService:Create(u33, u31, {
                    Scale = u34.Scale
                }):Play();
            end;
        end;

        if not u30.Stay then
            Debris:AddItem(Model, u31.Time + (u30.Del or 0) + 0.1);
        end;
    end);
end;

function u8.PlayFlipBook(p35: table) -- Line: 279
    -- upvalues: RunService (copy), u8 (copy)
    local Mesh = p35.Mesh;
    local u36 = p35.Delta or 0.02;
    local u37 = p35.Repeat or 1;
    local u38 = p35.FPS or 1;
    local u39 = p35.DWC ~= false;
    local Folder = Mesh:FindFirstChild("Folder");
    local Decal = Mesh:FindFirstChild("Decal");

    if not (Folder and Decal) then
        return;
    end;

    task.spawn(function() -- Line: 292
        -- upvalues: Folder (copy), u37 (copy), Mesh (copy), u38 (copy), Decal (copy), u36 (copy), RunService (ref), u8 (ref), u39 (copy)
        local Children = Folder:GetChildren();
        local table_create_ret = table.create(#Children);

        for i = 1, #Children do
            local v40 = Folder:FindFirstChild((tostring(i))) or Children[i];
            local v41;

            if v40 and v40:IsA("Decal") then
                table_create_ret[i] = v40.Texture;
                v41 = i;
            else
                v41 = i;
            end;
        end;

        for i = 1, u37 do
            if not Mesh:IsDescendantOf(workspace) then
                break;
            end;

            local _ = i;

            for i2 = 1, #table_create_ret, u38 do
                if table_create_ret[i2] then
                    Decal.Texture = table_create_ret[i2];
                end;

                local v42;

                if u36 == "Step" then
                    RunService.RenderStepped:Wait();
                    v42 = i2;
                else
                    u8.dtwait(u36);
                    v42 = i2;
                end;
            end;
        end;

        if u39 and Mesh.Parent then
            Mesh:Destroy();
        end;
    end);
end;

return u8;