-- ModuleScript: Outside
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Atomic/Outside

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ContentProvider = game:GetService("ContentProvider");
local Debris = game:GetService("Debris");
local Workspace = game:GetService("Workspace");
local CFrame_new_ret = CFrame.new(0, 3, 0);
local script_Parent = script.Parent;
local Assets = script:WaitForChild("Assets");
local v1 = { Enum.EasingStyle.Cubic, Enum.EasingDirection.Out };
local v2 = { Enum.EasingStyle.Quad, Enum.EasingDirection.In };
local u3 = {
    { 0, 21.5 },
    { 597, 40, v1 },
    { 694, 1.2730120420455933, v2 },
    { 795, 2.9800000190734863 },
    { 1910, 0 }
};
local u4 = {
    { 0, 30 },
    { 597, 12, v1 },
    { 694, 64.28143310546875, v2 },
    { 795, 30 }
};
local CFrame_new_ret2 = CFrame.new(0, 8.430742263793945, 0);
local v5 = {
    CFrame.new(),
    CFrame.new(
        0,
        0,
        0,
        -0.8588518500328064,
        0,
        0.512224018573761,
        0,
        1,
        0,
        -0.512224018573761,
        0,
        -0.8588518500328064
    ),
    CFrame.new(
        0,
        0,
        0,
        0.6223731637001038,
        0,
        -0.7827205061912537,
        0,
        0.9999999403953552,
        0,
        0.7827205061912537,
        0,
        0.6223731637001038
    ),
    CFrame.new(
        0,
        0,
        0,
        -0.19746308028697968,
        0,
        0.980310320854187,
        0,
        0.9999999403953552,
        0,
        -0.980310320854187,
        0,
        -0.19746308028697968
    ),
    CFrame.new(
        0,
        0,
        0,
        -0.37232762575149536,
        0,
        -0.9281013011932373,
        0,
        1,
        0,
        0.9281013011932373,
        0,
        -0.37232762575149536
    ),
    CFrame.new(
        0,
        0,
        0,
        0.9285980463027954,
        0,
        0.3710872530937195,
        0,
        0.9999999403953552,
        0,
        -0.3710872530937195,
        0,
        0.9285980463027954
    )
};
local u6 = {};
local v7 = {};

for _, v in ipairs({ { 671, 1 }, { 690, 2 }, { 709, 3 }, { 726, 4 }, { 742, 5 }, { 758, 1 }, { 774, 1 }, { 793, 2 }, { 812, 3 }, { 829, 4 }, { 845, 5 }, { 861, 1 }, { 876, 1 }, { 895, 2 }, { 914, 3 }, { 931, 4 }, { 947, 5 }, { 963, 1 }, { 978, 1 }, { 997, 2 }, { 1016, 3 }, { 1033, 4 }, { 1055, 5 }, { 1065, 1 }, { 1081, 1 }, { 1100, 2 }, { 1119, 3 }, { 1136, 4 }, { 1152, 5 }, { 1168, 1 }, { 1182, 1 }, { 1201, 2 }, { 1220, 3 }, { 1237, 4 }, { 1253, 5 }, { 1269, 1 }, { 1318, 6 } }) do
    table.insert(u6, { v[1], CFrame_new_ret2 * v5[v[2]] });
end;

local u8 = { { 88, "emit", "slam1" }, { 301, "emit", "kick" }, { 309, "emit", "da" }, { 322, "emit", "da2" }, { 340, "emit", "da3" }, { 548, "sword", true }, { 621, "enable", "AuraChargeFx", true }, { 660, "emit", "SharedEndBezier" }, { 1045, "sword", false }, { 1079, "emit", "EyesFx" }, { 1204, "enable", "AuraChargeFx", false }, { 1210, "emit", "W1" }, { 1269, "emit", "W2" }, { 1288, "emit", "EX1" }, { 1288, "timescale", "EX1", 1 }, { 1298, "timescale", "EX1", 0.3 }, { 1302, "emit", "EX2" }, { 1321, "emit", "ez" }, { 1321, "emit", "EX3" } };

local function lerpNumber(p9, p10, p11) -- Line: 84
    return p9 + (p10 - p9) * p11;
end;

local function lerpCFrame(p12, p13, p14) -- Line: 88
    return p12:Lerp(p13, p14);
end;

local function sample(p15, p16, p17) -- Line: 92
    -- upvalues: TweenService (copy)
    local v18 = p15[1];

    if p16 <= v18[1] then
        return v18[2];
    end;

    for i = 2, #p15 do
        local v19 = p15[i];

        if p16 < v19[1] then
            local v20 = p15[i - 1];
            local v21 = (p16 - v20[1]) / (v19[1] - v20[1]);
            local v22 = v20[3];

            if v22 then
                v21 = TweenService:GetValue(v21, v22[1], v22[2]);
            end;

            return p17(v20[2], v19[2], v21);
        end;

        local _ = i;
    end;

    return p15[#p15][2];
end;

local function getPath(p23, ...) -- Line: 112
    for _, v in ipairs({ ... }) do
        if not p23 then
            return nil;
        end;

        p23 = p23:FindFirstChild(v);
    end;

    return p23;
end;

local function setEnabled(p24, p25) -- Line: 123
    if not p24 then
        return;
    end;

    for _, descendant in ipairs(p24:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
            descendant.Enabled = p25;
        end;
    end;
end;

local function emit(p26) -- Line: 134
    if not p26 then
        return;
    end;

    local shared_vfx = shared.vfx;

    if shared_vfx and type(shared_vfx.emit) == "function" then
        pcall(shared_vfx.emit, p26);

        return;
    end;

    for _, descendant in ipairs(p26:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            task.delay(descendant:GetAttribute("EmitDelay") or 0, function() -- Line: 145
                -- upvalues: descendant (copy)
                if descendant.Parent then
                    descendant:Emit(descendant:GetAttribute("EmitCount") or 1);
                end;
            end);
        end;
    end;
end;

local function tweenTimeScale(p27, p28) -- Line: 154
    -- upvalues: TweenService (copy)
    if not p27 then
        return;
    end;

    for _, descendant in ipairs(p27:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            TweenService:Create(descendant, TweenInfo.new(0.1), {
                TimeScale = p28
            }):Play();
        end;
    end;
end;

function v7.Play(p29) -- Line: 165
    -- upvalues: RunService (copy), CFrame_new_ret (copy), Assets (copy), getPath (copy), script_Parent (copy), sample (copy), u6 (copy), lerpCFrame (copy), u3 (copy), lerpNumber (copy), u4 (copy), u8 (copy), emit (copy), setEnabled (copy), tweenTimeScale (copy), TweenService (copy), Debris (copy), Workspace (copy), ContentProvider (copy)
    if not RunService:IsClient() then
        return;
    end;

    local Char = p29.Char;
    local RealAnim = p29.RealAnim;
    local Bind = p29.Bind;
    local v30;

    if Char then
        v30 = Char:FindFirstChild("HumanoidRootPart");
    else
        v30 = Char;
    end;

    if not (v30 and (RealAnim and RealAnim.IsPlaying)) then
        return;
    end;

    local v31 = v30.CFrame.LookVector * Vector3.new(1, 0, 1);
    local CFrame_lookAt_ret = CFrame.lookAt(v30.Position, v30.Position + (v31.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v31).Unit);
    local u32 = CFrame_lookAt_ret * CFrame_new_ret:Inverse();
    local Model = Instance.new("Model");
    Model.Name = "AtomicOutsideVFX";
    local u33 = {};

    for _, child in ipairs(Assets:GetChildren()) do
        local v34 = child:Clone();
        v34.Parent = Model;
        u33[v34.Name] = v34;
    end;

    local v35 = getPath(script_Parent, "VFX", "Trails");

    if v35 then
        local v36 = v35:Clone();
        v36.Parent = Model;
        u33.Trails = v36;
    end;

    Model.WorldPivot = CFrame_new_ret;
    Model:PivotTo(CFrame_lookAt_ret);

    for _, descendant in ipairs(Model:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
        end;
    end;

    local Head = Char:FindFirstChild("Head");
    local v37 = getPath(script_Parent, "Misc", "EyesFx");

    if Head and v37 then
        local v38 = v37:Clone();
        v38.Name = "EyesFx";
        v38.Parent = Head;
        u33.EyesFx = v38;
    end;

    local Trails = u33.Trails;
    local v39;

    if Trails then
        v39 = Trails:FindFirstChild("SharedEndBezier");
    else
        v39 = Trails;
    end;

    u33.SharedEndBezier = v39;
    local u40 = getPath(u33.AuraChargeFx, "ChargeFx", "P", "PointLight");
    local u41 = {};

    local function applyTracks(p42) -- Line: 222
        -- upvalues: Trails (copy), u32 (copy), sample (ref), u6 (ref), lerpCFrame (ref), u41 (copy), u40 (copy), u3 (ref), lerpNumber (ref), u4 (ref)
        if Trails then
            local v43 = u32 * sample(u6, p42, lerpCFrame);

            if v43 ~= u41.trail then
                u41.trail = v43;
                Trails.CFrame = v43;
            end;
        end;

        if u40 then
            local v44;

            if p42 >= 597 then
                v44 = p42 < 1910;
            else
                v44 = false;
            end;

            if v44 ~= u41.lightOn then
                u41.lightOn = v44;
                u40.Enabled = v44;
            end;

            if v44 then
                u40.Brightness = sample(u3, p42, lerpNumber);
                u40.Range = sample(u4, p42, lerpNumber);
            end;
        end;
    end;

    local u45 = false;
    local u46 = 1;

    local function runEvents(p47) -- Line: 245
        -- upvalues: u8 (ref), u46 (ref), emit (ref), u33 (copy), setEnabled (ref), u45 (ref), Char (copy), tweenTimeScale (ref)
        while u8[u46] and u8[u46][1] <= p47 do
            local v48 = u8[u46];
            u46 = u46 + 1;
            local v49 = v48[2];

            if v49 == "emit" then
                if v48[1] >= p47 - 60 then
                    emit(u33[v48[3]]);
                end;
            elseif v49 == "enable" then
                setEnabled(u33[v48[3]], v48[4]);
            elseif v49 == "sword" then
                u45 = v48[3];
                setEnabled(Char:FindFirstChild("Meshes/Shadow sword"), u45);
            elseif v49 == "timescale" then
                tweenTimeScale(u33[v48[3]], v48[4]);
            end;
        end;
    end;

    local u50 = false;
    local u51 = {};

    local function finish() -- Line: 267
        -- upvalues: u50 (ref), u51 (copy), setEnabled (ref), Model (copy), u33 (copy), u45 (ref), Char (copy), u40 (copy), TweenService (ref), Debris (ref)
        if u50 then
            return;
        end;

        u50 = true;

        for _, v in ipairs(u51) do
            v:Disconnect();
        end;

        setEnabled(Model, false);
        setEnabled(u33.EyesFx, false);

        if u45 then
            setEnabled(Char:FindFirstChild("Meshes/Shadow sword"), false);
        end;

        if u40 then
            TweenService:Create(u40, TweenInfo.new(0.6), {
                Brightness = 0
            }):Play();
        end;

        local v52 = 0;

        for _, descendant in ipairs(Model:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local v53 = descendant.Lifetime.Max / math.max(descendant.TimeScale, 0.1);
                v52 = math.max(v52, v53);
            end;
        end;

        local v54 = math.min(v52, 6) + 0.6;
        Debris:AddItem(Model, v54);

        if u33.EyesFx then
            Debris:AddItem(u33.EyesFx, v54);
        end;
    end;

    local os_clock_ret = os.clock();
    local u55 = os_clock_ret - RealAnim.TimePosition;

    local function step() -- Line: 299
        -- upvalues: RealAnim (copy), Char (copy), Bind (copy), os_clock_ret (copy), finish (copy), u55 (ref), applyTracks (copy), runEvents (copy)
        local os_clock_ret2 = os.clock();

        if not (RealAnim.IsPlaying and (Char.Parent and (not Bind or Bind.Parent))) or os_clock_ret2 - os_clock_ret > 40 then
            finish();

            return;
        end;

        if RealAnim.Length > 0 and math.abs(os_clock_ret2 - u55 - RealAnim.TimePosition) > 0.1 then
            u55 = os_clock_ret2 - RealAnim.TimePosition;
        end;

        local v56 = (os_clock_ret2 - u55) * 60;
        applyTracks(v56);
        runEvents(v56);
    end;

    applyTracks((os_clock_ret - u55) * 60);
    Model.Parent = Workspace:FindFirstChild("Thrown") or Workspace;
    task.spawn(function() -- Line: 315
        -- upvalues: ContentProvider (ref), Model (copy)
        pcall(ContentProvider.PreloadAsync, ContentProvider, { Model });
    end);
    table.insert(u51, RunService.RenderStepped:Connect(step));
    table.insert(u51, Char.AncestryChanged:Connect(function() -- Line: 319
        -- upvalues: Char (copy), finish (copy)
        if not Char.Parent then
            finish();
        end;
    end));
    step();
end;

return v7;