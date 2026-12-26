-- ModuleScript: Virtual clones
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Virtual clones

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local Debris = game:GetService("Debris");
    local u2 = script.RealAssets.OctoberEmotes["Virtual clones"];

    local function emit(p3, p4) -- Line: 8
        for _, descendant in ipairs(p3:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant:Emit(descendant:GetAttribute("EmitCount") or 1);
                local v5;

                if p4 then
                    v5 = descendant:GetAttribute("EmitDuration");
                else
                    v5 = p4;
                end;

                if v5 and v5 > 0 then
                    descendant.Enabled = true;
                    task.delay(v5, function() -- Line: 15
                        -- upvalues: descendant (copy)
                        if descendant.Parent then
                            descendant.Enabled = false;
                        end;
                    end);
                end;
            elseif descendant:IsA("Trail") then
                local v6;

                if p4 then
                    v6 = descendant:GetAttribute("EmitDuration");
                else
                    v6 = p4;
                end;

                if v6 and v6 > 0 then
                    descendant.Enabled = true;
                    task.delay(v6, function() -- Line: 21
                        -- upvalues: descendant (copy)
                        if descendant.Parent then
                            descendant.Enabled = false;
                        end;
                    end);
                end;
            end;
        end;
    end;

    local function transparency(p7, p8) -- Line: 27
        if p8 <= p7[1][1] then
            return p7[1][2];
        end;

        for i = 2, #p7 do
            local v9 = p7[i - 1];
            local v10 = p7[i];

            if p8 <= v10[1] then
                return v9[2] + (v10[2] - v9[2]) * (p8 - v9[1]) / (v10[1] - v9[1]);
            end;

            local _ = i;
        end;

        return p7[#p7][2];
    end;

    return {
        CanRotate = true,

        StartupFunction = function(u11) -- Line: 37, Name: StartupFunction
            -- upvalues: RunService (copy), u2 (copy), TweenService (copy), emit (copy), Debris (copy), transparency (copy)
            task.spawn(function() -- Line: 38
                -- upvalues: u11 (copy), RunService (ref), u2 (ref), TweenService (ref), emit (ref), Debris (ref), transparency (ref)
                local Char = u11.Char;
                local u12;

                if Char then
                    u12 = Char:FindFirstChild("HumanoidRootPart");
                else
                    u12 = Char;
                end;

                if not u12 then
                    return;
                end;

                local v13 = os.clock() + 2;

                while Char.Parent and (not Char:GetAttribute("VirtualClonesStarted") and os.clock() < v13) do
                    RunService.Heartbeat:Wait();
                end;

                local Attribute = Char:GetAttribute("VirtualClonesStarted");

                if not Attribute then
                    return;
                end;

                local Bind = u11.Bind;
                local targChar = u11.targChar;
                local u14;

                if targChar then
                    u14 = targChar:FindFirstChildOfClass("Humanoid");
                else
                    u14 = targChar;
                end;

                local u15;

                if u14 then
                    u15 = u14.EvaluateStateMachine;
                else
                    u15 = u14;
                end;

                if u14 then
                    u14.EvaluateStateMachine = false;
                end;

                local function restoreVictim() -- Line: 51
                    -- upvalues: u14 (copy), u15 (copy)
                    if u14 and u14.Parent then
                        u14.EvaluateStateMachine = u15;
                    end;
                end;

                if Bind then
                    Bind.Destroying:Once(restoreVictim);
                end;

                local Folder = Instance.new("Folder");
                Folder.Name = "VirtualClonesEffects";
                local Archivable = Char.Archivable;
                Char.Archivable = true;
                local u16 = {};
                local u17 = {};
                local u18 = {};
                local u19 = {};

                for i = 1, 3 do
                    local v20 = Char:Clone();
                    v20.Name = "VirtualClone" .. i;
                    local v21 = i;

                    for _, descendant in ipairs(v20:GetDescendants()) do
                        local v22 = descendant;

                        for _, v in ipairs(game.CollectionService:GetTags(descendant)) do
                            game.CollectionService:RemoveTag(v22, v);
                        end;

                        if v22:IsA("LuaSourceContainer") or (v22:IsA("Sound") or (v22:IsA("BodyMover") or (v22:IsA("ForceField") or (v22:GetAttribute("EmoteProperty") or (v22.Name == "DoingEmote" or v22.Name == "VirtualClonesScene"))))) then
                            v22:Destroy();
                        end;
                    end;

                    local v23 = {};

                    for _, descendant in ipairs(v20:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            v23[descendant] = descendant.Transparency;
                            descendant.Anchored = descendant.Name == "HumanoidRootPart";
                            descendant.CanCollide = false;
                            descendant.CanTouch = false;
                            descendant.CanQuery = false;
                            descendant.Massless = true;
                            descendant.CollisionGroup = "nocol";
                            descendant.Transparency = 1;
                        elseif descendant:IsA("Decal") then
                            v23[descendant] = descendant.Transparency;
                            descendant.Transparency = 1;
                        end;
                    end;

                    v20.PrimaryPart = v20.HumanoidRootPart;
                    v20:PivotTo(u12.CFrame);
                    v20.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                    v20.Humanoid.AutoRotate = false;
                    v20.Humanoid.EvaluateStateMachine = false;
                    v20.Parent = Folder;
                    local v24 = v20.Humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", v20.Humanoid);
                    u18[v21] = v20;
                    u19[v21] = v23;
                    local v25 = u2.vfx["Aura0" .. v21]:Clone();
                    v25.Name = "AuthoredAura" .. v21;
                    local v26 = {
                        ra = "Right Arm",
                        la = "Left Arm",
                        rl = "Right Leg",
                        ll = "Left Leg"
                    };

                    for _, child in ipairs(v25:GetChildren()) do
                        if child:IsA("BasePart") then
                            local v27 = v20[v26[child.Name] or "Torso"];
                            child.CFrame = v27.CFrame;
                            child.Anchored = false;
                            child.CanCollide = false;
                            child.CanQuery = false;
                            child.CanTouch = false;
                            child.Massless = true;
                            local Weld = Instance.new("Weld", child);
                            Weld.Part0 = v27;
                            Weld.Part1 = child;
                        end;
                    end;

                    for _, descendant in ipairs(v25:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                            descendant.Enabled = false;
                        end;

                        if descendant:IsA("PointLight") then
                            descendant.Brightness = 0;
                        end;
                    end;

                    v25.Parent = v20;
                    u16[v21] = v25;
                    u17[v21] = {
                        animator = v24,
                        animation = u2["Decoy" .. v21]
                    };
                end;

                Char.Archivable = Archivable;

                if not (Char.Parent and (not Bind or Bind.Parent) and Char:GetAttribute("VirtualClonesStarted")) then
                    Folder:Destroy();

                    if u14 and u14.Parent then
                        u14.EvaluateStateMachine = u15;
                    end;

                    return;
                end;

                Folder.Parent = workspace.Thrown;

                for _, v in ipairs(u18) do
                    for _, descendant in ipairs(v:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CanCollide = false;
                            descendant.CanTouch = false;
                            descendant.CanQuery = false;
                            descendant.CollisionGroup = "nocol";
                        end;
                    end;
                end;

                for i, v in ipairs(u17) do
                    local v28 = v.animator:LoadAnimation(v.animation);
                    local Action4 = Enum.AnimationPriority.Action4;
                    v28.Looped = false;
                    v28.Priority = Action4;
                    v28:Play(0);
                    v28:AdjustSpeed(0);
                    u17[i] = v28;
                end;

                local u29 = { { { 0, 1 }, { 7, 0 }, { 15, 0 }, { 45, 1 } }, { { 0, 1 }, { 21, 1 }, { 29, 0 }, { 39, 0 }, { 73, 1 } }, { { 0, 1 }, { 44, 1 }, { 55, 0 }, { 69, 0 }, { 95, 1 } } };
                local u30 = {};
                local u31 = nil;
                local u32 = false;

                local function once(p33, p34, p35, p36) -- Line: 122
                    -- upvalues: u30 (copy)
                    if not u30[p33] and p34 <= p35 then
                        u30[p33] = true;
                        p36();
                    end;
                end;

                local function light(p37, p38, p39) -- Line: 125
                    -- upvalues: u16 (copy), TweenService (ref)
                    for _, descendant in ipairs(u16[p37]:GetDescendants()) do
                        if descendant:IsA("PointLight") then
                            descendant.Brightness = p38;
                            TweenService:Create(descendant, TweenInfo.new(p39, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Brightness = 1
                            }):Play();
                        end;
                    end;
                end;

                local function fadeLight(p40) -- Line: 133
                    -- upvalues: u16 (copy), TweenService (ref)
                    for _, descendant in ipairs(u16[p40]:GetDescendants()) do
                        if descendant:IsA("PointLight") then
                            TweenService:Create(descendant, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Brightness = 0
                            }):Play();
                        end;
                    end;
                end;

                local function impact(p41) -- Line: 138
                    -- upvalues: u2 (ref), Char (copy), targChar (copy), u12 (copy), Folder (copy), emit (ref), Attribute (copy)
                    local v42 = u2.vfx[p41];
                    local v43 = v42:Clone();
                    v43.CanCollide = false;
                    v43.CanTouch = false;
                    v43.CanQuery = false;
                    v43.Massless = true;
                    local VirtualClonesProps = Char:FindFirstChild("VirtualClonesProps");
                    local v44 = p41 == "Shot" and VirtualClonesProps and VirtualClonesProps:FindFirstChild("Handle", true);

                    if not v44 then
                        if p41 == "Hit" then
                            v44 = targChar and targChar:FindFirstChild("Head");
                        else
                            v44 = false;
                        end;
                    end;

                    v43.Anchored = not v44;
                    v43.CFrame = v44 and v44.CFrame or u12.CFrame * v42:GetAttribute("SceneOffset");

                    if v44 then
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = v44;
                        Weld.Part1 = v43;
                        Weld.Parent = v43;
                    end;

                    v43.Parent = Folder;
                    emit(v43);

                    if p41 == "Shot" and v43:FindFirstChild("Smoke") then
                        for _, descendant in ipairs(v43.Smoke:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitDuration") then
                                descendant.Enabled = true;
                                task.delay(descendant:GetAttribute("EmitDuration"), function() -- Line: 156
                                    -- upvalues: descendant (copy)
                                    if descendant.Parent then
                                        descendant.Enabled = false;
                                    end;
                                end);
                            end;
                        end;
                    end;

                    v43:SetAttribute("CueTime", workspace:GetServerTimeNow() - Attribute);
                end;

                local function finish() -- Line: 162
                    -- upvalues: u32 (ref), u14 (copy), u15 (copy), u31 (ref), u18 (copy), u17 (copy), Folder (copy), Debris (ref)
                    if u32 then
                        return;
                    end;

                    u32 = true;

                    if u14 and u14.Parent then
                        u14.EvaluateStateMachine = u15;
                    end;

                    if u31 then
                        u31:Disconnect();
                    end;

                    for i, v in ipairs(u18) do
                        u17[i]:Stop(0);
                        v:Destroy();
                    end;

                    for _, descendant in ipairs(Folder:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                            descendant.Enabled = false;
                        end;
                    end;

                    Debris:AddItem(Folder, 2);
                end;

                u31 = RunService.RenderStepped:Connect(function() -- Line: 173
                    -- upvalues: Char (copy), Bind (copy), finish (copy), Attribute (copy), u18 (copy), u12 (copy), transparency (ref), u29 (copy), u19 (copy), u17 (copy), light (copy), emit (ref), u16 (copy), u30 (copy), fadeLight (copy), impact (copy), u2 (ref), Folder (copy)
                    if not (Char.Parent and (not Bind or Bind.Parent) and Char:GetAttribute("VirtualClonesStarted")) then
                        finish();

                        return;
                    end;

                    local v45 = workspace:GetServerTimeNow() - Attribute;

                    for i, v in ipairs(u18) do
                        v:PivotTo(u12.CFrame);
                        local v46 = transparency(u29[i], v45 * 60);

                        for i2, v2 in pairs(u19[i]) do
                            if i2.Parent then
                                i2.Transparency = v2 + (1 - v2) * v46;
                            end;
                        end;

                        local v47 = u17[i];

                        if v47.Length > 0 then
                            v47.TimePosition = math.clamp(v45, 0, v47.Length - 0.001);
                        end;
                    end;

                    local function _() -- Line: 183
                        -- upvalues: light (ref), emit (ref), u16 (ref)
                        light(1, 3, 0.5);
                        emit(u16[1], true);
                    end;

                    if not u30.Aura1 and v45 >= 0 then
                        u30.Aura1 = true;
                        light(1, 3, 0.5);
                        emit(u16[1], true);
                    end;

                    local function _() -- Line: 184
                        -- upvalues: light (ref), emit (ref), u16 (ref)
                        light(2, 5, 0.7);
                        emit(u16[2], true);
                    end;

                    if not u30.Aura2 and v45 >= 0.35 then
                        u30.Aura2 = true;
                        light(2, 5, 0.7);
                        emit(u16[2], true);
                    end;

                    local function _() -- Line: 185
                        -- upvalues: light (ref), emit (ref), u16 (ref)
                        light(3, 5, 0.7);
                        emit(u16[3], true);
                    end;

                    if not u30.Aura3 and v45 >= 0.7333333333333333 then
                        u30.Aura3 = true;
                        light(3, 5, 0.7);
                        emit(u16[3], true);
                    end;

                    local function _() -- Line: 186
                        -- upvalues: fadeLight (ref)
                        fadeLight(1);
                    end;

                    if not u30.Fade1 and v45 >= 0.45 then
                        u30.Fade1 = true;
                        fadeLight(1);
                    end;

                    local function _() -- Line: 187
                        -- upvalues: fadeLight (ref)
                        fadeLight(2);
                    end;

                    if not u30.Fade2 and v45 >= 0.8 then
                        u30.Fade2 = true;
                        fadeLight(2);
                    end;

                    local function _() -- Line: 188
                        -- upvalues: fadeLight (ref)
                        fadeLight(3);
                    end;

                    if not u30.Fade3 and v45 >= 1.5166666666666666 then
                        u30.Fade3 = true;
                        fadeLight(3);
                    end;

                    local function _() -- Line: 189
                        -- upvalues: impact (ref)
                        impact("Shot");
                    end;

                    if not u30.Shot and v45 >= 1.95 then
                        u30.Shot = true;
                        impact("Shot");
                    end;

                    local function _() -- Line: 190
                        -- upvalues: impact (ref)
                        impact("Hit");
                    end;

                    if not u30.Hit and v45 >= 2 then
                        u30.Hit = true;
                        impact("Hit");
                    end;

                    local function _() -- Line: 191
                        -- upvalues: u2 (ref), Char (ref), u12 (ref), Folder (ref), emit (ref), Attribute (ref)
                        local Fall = u2.vfx.Fall;
                        local v48 = Fall:Clone();
                        v48.CanCollide = false;
                        v48.CanTouch = false;
                        v48.CanQuery = false;
                        v48.Massless = true;
                        Char:FindFirstChild("VirtualClonesProps");
                        v48.Anchored = true;
                        v48.CFrame = u12.CFrame * Fall:GetAttribute("SceneOffset");
                        v48.Parent = Folder;
                        emit(v48);
                        v48:SetAttribute("CueTime", workspace:GetServerTimeNow() - Attribute);
                    end;

                    if not u30.Fall and v45 >= 2.9 then
                        u30.Fall = true;
                        local Fall = u2.vfx.Fall;
                        local v49 = Fall:Clone();
                        v49.CanCollide = false;
                        v49.CanTouch = false;
                        v49.CanQuery = false;
                        v49.Massless = true;
                        Char:FindFirstChild("VirtualClonesProps");
                        v49.Anchored = true;
                        v49.CFrame = u12.CFrame * Fall:GetAttribute("SceneOffset");
                        v49.Parent = Folder;
                        emit(v49);
                        v49:SetAttribute("CueTime", workspace:GetServerTimeNow() - Attribute);
                    end;

                    local function _() -- Line: 192
                        -- upvalues: u2 (ref), Char (ref), u12 (ref), Folder (ref), emit (ref), Attribute (ref)
                        local Fall2 = u2.vfx.Fall2;
                        local v50 = Fall2:Clone();
                        v50.CanCollide = false;
                        v50.CanTouch = false;
                        v50.CanQuery = false;
                        v50.Massless = true;
                        Char:FindFirstChild("VirtualClonesProps");
                        v50.Anchored = true;
                        v50.CFrame = u12.CFrame * Fall2:GetAttribute("SceneOffset");
                        v50.Parent = Folder;
                        emit(v50);
                        v50:SetAttribute("CueTime", workspace:GetServerTimeNow() - Attribute);
                    end;

                    if not u30.Fall2 and v45 >= 3.5 then
                        u30.Fall2 = true;
                        local Fall2 = u2.vfx.Fall2;
                        local v51 = Fall2:Clone();
                        v51.CanCollide = false;
                        v51.CanTouch = false;
                        v51.CanQuery = false;
                        v51.Massless = true;
                        Char:FindFirstChild("VirtualClonesProps");
                        v51.Anchored = true;
                        v51.CFrame = u12.CFrame * Fall2:GetAttribute("SceneOffset");
                        v51.Parent = Folder;
                        emit(v51);
                        v51:SetAttribute("CueTime", workspace:GetServerTimeNow() - Attribute);
                    end;

                    if v45 >= 3.8833334446 then
                        finish();
                    end;
                end);
            end);
        end
    };
end;