-- ModuleScript: Bones
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Bones

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local CollectionService = game:GetService("CollectionService");
    local Debris = game:GetService("Debris");
    local SoundService = game:GetService("SoundService");
    local Bones = script.RealAssets.Bones;
    local CloneGlow = script.Parent.CloneGlow;
    local u2 = {
        Spin = 12,
        Settle = 1.4,
        RebuildJitter = 0.04,
        RebuildHop = 1.5,
        LockFlash = 0.3,
        Scatter = { 5, 10 },
        Pop = { 10, 18 },
        RebuildOrder = { "Left Leg", "Right Leg", "Torso", "Left Arm", "Right Arm", "Head" }
    };
    local u3 = { "FallDelay", "FallTime", "BreakTime", "StartSpeed", "Slowdown", "MinSpeed", "RebuildTravel", "RebuildStagger", "LastGap", "FlashBefore" };
    local u4 = {
        Head = "Neck",
        ["Left Arm"] = "Left Shoulder",
        ["Right Arm"] = "Right Shoulder",
        ["Left Leg"] = "Left Hip",
        ["Right Leg"] = "Right Hip"
    };

    local function rebuildTime(p5) -- Line: 24
        return p5.RebuildStagger + p5.LastGap + p5.RebuildTravel;
    end;

    local function cycleAt(p6, p7) -- Line: 28
        local v8 = 0;
        local v9 = 0;
        local v10;

        while true do
            v10 = math.max(p6.StartSpeed * p6.Slowdown ^ v8, p6.MinSpeed);
            local v11 = p6.FallDelay + (p6.FallTime + p6.BreakTime) / v10;

            if p7 < v9 + v11 then
                break;
            end;

            v9 = v9 + v11;
            v8 = v8 + 1;
        end;

        return v8, v9, v10;
    end;

    local function restPose(p12, p13, p14) -- Line: 41
        -- upvalues: u4 (copy)
        local RootJoint = p13:FindFirstChild("RootJoint");
        local v15 = RootJoint and RootJoint.C0 * RootJoint.C1:Inverse() or CFrame.identity;

        if p14 == "Torso" then
            return v15;
        end;

        local Torso = p12:FindFirstChild("Torso");
        local v16 = Torso and u4[p14] and Torso:FindFirstChild(u4[p14]);

        if v16 then
            v16 = v15 * v16.C0 * v16.C1:Inverse();
        end;

        return v16;
    end;

    local function lockFlash(p17) -- Line: 52
        -- upvalues: u2 (copy), TweenService (copy), Debris (copy)
        local Highlight = Instance.new("Highlight");
        local Color3_new_ret = Color3.new(1, 1, 1);
        local Color3_new_ret2 = Color3.new(1, 1, 1);
        Highlight.FillColor = Color3_new_ret;
        Highlight.OutlineColor = Color3_new_ret2;
        Highlight.FillTransparency = 0;
        Highlight.OutlineTransparency = 0;
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.Parent = p17;
        TweenService:Create(Highlight, TweenInfo.new(u2.LockFlash, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FillTransparency = 1,
            OutlineTransparency = 1
        }):Play();
        Debris:AddItem(Highlight, u2.LockFlash);
    end;

    local function lockSound(p18, p19) -- Line: 63
        -- upvalues: Bones (copy), SoundService (copy), Debris (copy)
        local u20 = Bones.LockSound:Clone();
        u20.PlaybackSpeed = p19;
        u20.SoundGroup = SoundService:FindFirstChild("Sounds");
        u20.Parent = p18;
        u20:Play();
        u20.Ended:Once(function() -- Line: 69
            -- upvalues: u20 (copy)
            u20:Destroy();
        end);
        Debris:AddItem(u20, 5);
    end;

    local function flash(p21) -- Line: 75
        -- upvalues: CloneGlow (copy), Debris (copy)
        local v22 = CloneGlow:Clone();
        v22.Parent = p21;
        v22:Emit(5);
        Debris:AddItem(v22, v22.Lifetime.Max + 1);
    end;

    local function hide(p23, u24) -- Line: 82
        -- upvalues: RunService (copy)
        local u25 = {};

        local function add(p26) -- Line: 84
            -- upvalues: u25 (copy)
            if u25[p26] ~= nil then
                return;
            end;

            if p26:IsA("BasePart") or p26:IsA("Decal") then
                u25[p26] = p26.LocalTransparencyModifier < 1 and (p26.LocalTransparencyModifier or 0) or 0;

                return;
            end;

            if p26:IsA("Beam") or p26:IsA("Trail") then
                u25[p26] = { p26.Attachment0 };
                p26.Attachment0 = nil;

                return;
            end;

            if not ((p26:IsA("ParticleEmitter") or (p26:IsA("BillboardGui") or p26:IsA("SurfaceGui"))) and p26.Enabled) then
                if p26:IsA("Humanoid") then
                    u25[p26] = p26.DisplayDistanceType;
                    p26.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                end;

                return;
            end;

            u25[p26] = true;
            p26.Enabled = false;
        end;

        for _, descendant in p23:GetDescendants() do
            add(descendant);
        end;

        local PlayerGui = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui");

        for _, v in { workspace:FindFirstChild("Cutscenes"), PlayerGui } do
            for _, descendant in v:GetDescendants() do
                if descendant:IsA("BillboardGui") and (descendant.Adornee and descendant.Adornee:IsDescendantOf(p23)) then
                    add(descendant);
                end;
            end;
        end;

        local u27 = p23.DescendantAdded:Connect(add);
        RunService:BindToRenderStep(u24, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 113
            -- upvalues: u25 (copy)
            for i, v in u25 do
                if type(v) == "number" then
                    i.LocalTransparencyModifier = 1;
                end;
            end;
        end);
        local u28 = false;

        return function() -- Line: 121
            -- upvalues: u28 (ref), u27 (copy), RunService (ref), u24 (copy), u25 (copy)
            if u28 then
                return;
            end;

            u28 = true;
            u27:Disconnect();
            RunService:UnbindFromRenderStep(u24);

            for i, v in u25 do
                if i.Parent then
                    if v == true then
                        i.Enabled = true;
                    elseif type(v) == "table" then
                        i.Attachment0 = v[1];
                    elseif typeof(v) == "EnumItem" then
                        i.DisplayDistanceType = v;
                    else
                        i.LocalTransparencyModifier = v;
                    end;
                end;
            end;
        end;
    end;

    local u29 = setmetatable({}, {
        __mode = "k"
    });
    local u30 = setmetatable({}, {
        __mode = "k"
    });

    local function visuals(u31) -- Line: 147
        -- upvalues: u29 (copy), u3 (copy), Bones (copy), CloneGlow (copy), Debris (copy), u30 (copy), hide (copy), SoundService (copy), u2 (copy), restPose (copy), cycleAt (copy), TweenService (copy), RunService (copy), lockSound (copy), lockFlash (copy)
        local Parent = u31.Parent;
        local u32;

        if Parent then
            u32 = Parent:FindFirstChild("HumanoidRootPart");
        else
            u32 = Parent;
        end;

        if not (u32 and (u31:IsDescendantOf(game) and not u29[u31])) then
            return;
        end;

        u29[u31] = true;
        local u33 = {};

        for _, v in u3 do
            u33[v] = u31:GetAttribute(v);
        end;

        if not u33.FallDelay then
            return;
        end;

        local Random_new_ret = Random.new(u31:GetAttribute("Seed") or 0);
        local Random_new_ret2 = Random.new((u31:GetAttribute("Seed") or 0) + 1);
        local u34 = Bones.LockSound:GetAttribute("Pitch") or NumberRange.new(0.9, 1.15);
        local u35 = u31:GetAttribute("StartedAt") or workspace:GetServerTimeNow();
        local v36 = CloneGlow:Clone();
        v36.Parent = u32;
        v36:Emit(5);
        Debris:AddItem(v36, v36.Lifetime.Max + 1);

        if u30[Parent] then
            u30[Parent]();
        end;

        local u37 = hide(Parent, "Bones_" .. u31.Name);
        u30[Parent] = u37;
        u31.Destroying:Once(u37);
        u31.AncestryChanged:Connect(function() -- Line: 173
            -- upvalues: u31 (copy), u37 (copy)
            if not u31:IsDescendantOf(game) then
                u37();
            end;
        end);
        local u38 = Bones.MainSound:Clone();
        u38.SoundGroup = SoundService:FindFirstChild("Sounds");
        u38.Parent = u32;

        local function startSound() -- Line: 181
            -- upvalues: u38 (copy)
            u38.TimePosition = 0;
            u38:Play();
        end;

        u38.TimePosition = 0;
        u38:Play();
        local u39 = Bones.Skeleton:Clone();
        u39.Name = "Bones_" .. Parent.Name;
        local Pivot = u39:GetPivot();
        local u40 = {};
        local u41 = (1 / 0);
        local v42 = (1 / 0);

        for _, child in u39:GetChildren() do
            if child:IsA("BasePart") then
                local v43 = Pivot:ToObjectSpace(child.CFrame);
                local v44 = Bones.Trail:Clone();
                local v45 = (v44:GetAttribute("Width") or 0.12) / 2;
                local TrailCore = child:FindFirstChild("TrailCore");
                local v46 = TrailCore and TrailCore.Position or Vector3.new(0, 0, 0);
                local Attachment = Instance.new("Attachment");
                local Attachment2 = Instance.new("Attachment");
                local v47 = v46 + Vector3.new(0, v45, 0);
                local v48 = v46 - Vector3.new(0, v45, 0);
                Attachment.Position = v47;
                Attachment2.Position = v48;
                Attachment.Parent = child;
                Attachment2.Parent = child;
                v44.Attachment0 = Attachment;
                v44.Attachment1 = Attachment2;
                v44.Enabled = false;
                v44.Parent = child;
                u40[child] = {
                    delay = 0,
                    offset = v43,
                    trail = v44
                };
                child.Anchored = true;
                child.CanCollide = false;
                child.CanTouch = false;
                child.CanQuery = false;
                child.CollisionGroup = "untouchable";
                local v49 = child.Size / 2;

                for _, v in { -1, 1 } do
                    local v50 = v;

                    for _, v2 in { -1, 1 } do
                        local v51 = v2;

                        for _, v3 in { -1, 1 } do
                            local v52 = v43 * (v49 * Vector3.new(v50, v51, v3));
                            u41 = math.min(u41, v52.Y);
                            v42 = math.min(v42, v52.Z);
                        end;
                    end;
                end;
            end;
        end;

        for i, v in u2.RebuildOrder do
            local v53 = u39:FindFirstChild(v);

            if v53 then
                local v54 = Random_new_ret:NextNumber(-u2.RebuildJitter, u2.RebuildJitter);

                if i == #u2.RebuildOrder then
                    u40[v53].delay = u33.RebuildStagger + u33.LastGap;
                else
                    local v55 = (i - 1) / math.max(#u2.RebuildOrder - 2, 1) * u33.RebuildStagger;
                    u40[v53].delay = math.clamp(v55 + v54, 0, u33.RebuildStagger);
                end;
            end;
        end;

        local CFrame_new_ret = CFrame.new(0, u41, v42);
        local v56 = { Parent };

        for _, v in { "Live", "Thrown" } do
            if workspace:FindFirstChild(v) then
                table.insert(v56, workspace[v]);
            end;
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v56;

        local function stand() -- Line: 242
            -- upvalues: u32 (copy), RaycastParams_new_ret (copy), u41 (ref)
            local v57 = u32.CFrame.LookVector * Vector3.new(1, 0, 1);
            local v58 = v57.Magnitude > 0.001 and CFrame.lookAt(Vector3.new(0, 0, 0), v57) or CFrame.identity;
            local v59 = workspace:Raycast(u32.Position, Vector3.new(0, -8, 0), RaycastParams_new_ret);

            return CFrame.new(u32.Position.X, v59 and v59.Position.Y - u41 or u32.Position.Y, u32.Position.Z) * v58;
        end;

        local function place(p60) -- Line: 249
            -- upvalues: u40 (copy)
            for i, v in u40 do
                i.CFrame = p60 * v.offset;
            end;
        end;

        for i, v in u40 do
            local v61 = Parent:FindFirstChild(i.Name);
            v61 = v61;
            local v62;

            if v61 then
                v62 = restPose(Parent, u32, i.Name);
            else
                v62 = v61;
            end;

            if v62 then
                local v63 = v62:Inverse() * v.offset;
                v.limb = v61;
                v.onLimb = v63;
            end;
        end;

        local function home(p64) -- Line: 262
            -- upvalues: Parent (copy), stand (copy)
            if p64.limb and p64.limb.Parent == Parent then
                return p64.limb.CFrame * p64.onLimb;
            end;

            return stand() * p64.offset;
        end;

        local u65 = stand();

        local function fallen(p66) -- Line: 270
            -- upvalues: u65 (copy), CFrame_new_ret (copy)
            return u65 * CFrame_new_ret * CFrame.Angles(-1.5707963267948966 * p66 * p66, 0, 0) * CFrame_new_ret:Inverse();
        end;

        for i, v in u40 do
            i.CFrame = u65 * v.offset;
        end;

        u39.Parent = workspace:FindFirstChild("Thrown") or workspace;
        local u67 = "standing";
        local u68 = nil;
        local u69 = nil;
        local u70 = 0;
        local u71 = 0;
        local u72 = select(3, cycleAt(u33, 0));

        local function fallApart() -- Line: 277
            -- upvalues: u67 (ref), u68 (ref), u40 (copy), Random_new_ret (copy), u2 (ref), u72 (ref)
            local os_clock_ret = os.clock();
            u67 = "loose";
            u68 = os_clock_ret;
            local v73 = Vector3.new(0, 0, 0);
            local v74 = 0;

            for i in u40 do
                v73 = v73 + i.Position;
                v74 = v74 + 1;
            end;

            local v75 = v73 / v74;

            for i in u40 do
                i.CFrame = i.CFrame + Vector3.new(0, 0.15, 0);
                i.CanCollide = true;
                i.CustomPhysicalProperties = PhysicalProperties.new(0.7, 0.6, 0.25);
                i.Anchored = false;
                local v76 = (i.Position - v75) * Vector3.new(1, 0, 1);
                local v77 = v76.Magnitude > 0.05 and v76.Unit or Vector3.new(1, 0, 0);
                local v78 = Random_new_ret:NextNumber(-0.6, 0.6);
                i.AssemblyLinearVelocity = ((v77 + Vector3.new(v78, 0, Random_new_ret:NextNumber(-0.6, 0.6))).Unit * Random_new_ret:NextNumber(u2.Scatter[1], u2.Scatter[2]) + Vector3.new(0, 1, 0) * Random_new_ret:NextNumber(u2.Pop[1], u2.Pop[2])) * u72;
                local v79 = Random_new_ret:NextNumber(-1, 1);
                local v80 = Random_new_ret:NextNumber(-1, 1);
                i.AssemblyAngularVelocity = Vector3.new(v79, v80, Random_new_ret:NextNumber(-1, 1)) * u2.Spin * u72;

                if u72 ~= 1 then
                    local Attachment = Instance.new("Attachment");
                    Attachment.Parent = i;
                    local VectorForce = Instance.new("VectorForce");
                    VectorForce.Attachment0 = Attachment;
                    VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World;
                    VectorForce.ApplyAtCenterOfMass = true;
                    VectorForce.Force = Vector3.new(0, 1, 0) * i.AssemblyMass * workspace.Gravity * (1 - u72 * u72);
                    VectorForce.Parent = i;
                    u40[i].lift = VectorForce;
                end;
            end;
        end;

        local function pin() -- Line: 309
            -- upvalues: u67 (ref), u40 (copy)
            u67 = "resting";

            for i, v in u40 do
                i.Anchored = true;
                i.CanCollide = false;

                if v.lift then
                    v.lift:Destroy();
                    v.lift = nil;
                end;
            end;
        end;

        local function startRebuild(p81) -- Line: 320
            -- upvalues: pin (copy), u69 (ref), u40 (copy), u67 (ref)
            pin();
            u69 = {
                at = p81
            };

            for i, v in u40 do
                v.from = i.CFrame;
            end;

            u67 = "rebuild";
        end;

        local u82 = nil;
        local u83 = nil;

        local function finish() -- Line: 330
            -- upvalues: u83 (ref), u37 (copy), u82 (ref), u39 (copy), TweenService (ref), u38 (copy), u32 (copy), Parent (copy), CloneGlow (ref), Debris (ref)
            if u83 then
                return;
            end;

            u83 = true;
            u37();
            u82:Disconnect();
            u39:Destroy();
            local v84 = TweenService:Create(u38, TweenInfo.new(0.25), {
                Volume = 0
            });
            v84.Completed:Once(function() -- Line: 339
                -- upvalues: u38 (ref)
                u38:Destroy();
            end);
            v84:Play();

            if u32.Parent == Parent and Parent:IsDescendantOf(workspace) then
                local v85 = CloneGlow:Clone();
                v85.Parent = u32;
                v85:Emit(5);
                Debris:AddItem(v85, v85.Lifetime.Max + 1);
            end;
        end;

        u82 = RunService.RenderStepped:Connect(function() -- Line: 347
            -- upvalues: u31 (copy), Parent (copy), finish (copy), u69 (ref), pin (copy), u40 (copy), u67 (ref), cycleAt (ref), u33 (copy), u35 (copy), u70 (ref), u71 (ref), u72 (ref), u65 (copy), u32 (copy), CloneGlow (ref), Debris (ref), u38 (copy), CFrame_new_ret (copy), fallApart (copy), u68 (ref), u2 (ref), lockSound (ref), Random_new_ret2 (copy), u34 (copy), stand (copy), TweenService (ref), lockFlash (ref)
            if not (u31:IsDescendantOf(game) and Parent:IsDescendantOf(workspace)) then
                return finish();
            end;

            local ServerTimeNow = workspace:GetServerTimeNow();
            local Attribute = u31:GetAttribute("RebuildAt");

            if Attribute and not u69 then
                pin();
                u69 = {
                    at = Attribute
                };

                for i, v in u40 do
                    v.from = i.CFrame;
                end;

                u67 = "rebuild";
            end;

            if u67 ~= "rebuild" then
                local v86, v87, v88 = cycleAt(u33, ServerTimeNow - u35);

                if v86 ~= u70 then
                    u70 = v86;
                    u71 = v87;
                    u72 = v88;
                    pin();
                    u67 = "standing";
                    local v89 = u65;

                    for i, v in u40 do
                        i.CFrame = v89 * v.offset;
                    end;

                    local v90 = CloneGlow:Clone();
                    v90.Parent = u32;
                    v90:Emit(5);
                    Debris:AddItem(v90, v90.Lifetime.Max + 1);
                    u38.TimePosition = 0;
                    u38:Play();
                end;
            end;

            if u67 == "standing" then
                local math_clamp_ret = math.clamp((ServerTimeNow - u35 - u71 - u33.FallDelay) / (u33.FallTime / u72), 0, 1);
                local v91 = u65 * CFrame_new_ret * CFrame.Angles(-1.5707963267948966 * math_clamp_ret * math_clamp_ret, 0, 0) * CFrame_new_ret:Inverse();

                for i, v in u40 do
                    i.CFrame = v91 * v.offset;
                end;

                if math_clamp_ret >= 1 then
                    fallApart();
                end;
            elseif u67 == "loose" then
                if os.clock() - u68 >= u2.Settle / u72 then
                    pin();
                end;
            elseif u67 == "rebuild" then
                local v92 = u33;

                if u69.at + (v92.RebuildStagger + v92.LastGap + v92.RebuildTravel) - u33.FlashBefore <= ServerTimeNow then
                    for _, v in u40 do
                        if not v.locked then
                            lockSound(v.limb or u32, Random_new_ret2:NextNumber(u34.Min, u34.Max));
                        end;
                    end;

                    return finish();
                end;

                local RebuildTravel = u33.RebuildTravel;

                for i, v in u40 do
                    local v93;

                    if v.limb and v.limb.Parent == Parent then
                        v93 = v.limb.CFrame * v.onLimb;
                    else
                        v93 = stand() * v.offset;
                    end;

                    if v.locked then
                        i.CFrame = v93;
                    else
                        local math_clamp_ret = math.clamp((ServerTimeNow - u69.at - v.delay) / RebuildTravel, 0, 1);
                        local Value = TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                        i.CFrame = v.from:Lerp(v93, Value) + Vector3.new(0, 1, 0) * u2.RebuildHop * math.sin(3.141592653589793 * math_clamp_ret);
                        local v94;

                        if math_clamp_ret > 0 then
                            v94 = math_clamp_ret < 1;
                        else
                            v94 = false;
                        end;

                        v.trail.Enabled = v94;

                        if math_clamp_ret >= 1 then
                            v.locked = true;
                            lockFlash(i);
                            lockSound(v.limb or u32, Random_new_ret2:NextNumber(u34.Min, u34.Max));
                        end;
                    end;
                end;
            end;
        end);
    end;

    local u95 = false;

    return {
        CanRotate = true,

        Watch = function() -- Line: 410, Name: watch
            -- upvalues: u95 (ref), RunService (copy), Bones (copy), CloneGlow (copy), CollectionService (copy), visuals (copy)
            if u95 or not RunService:IsClient() then
                return;
            end;

            u95 = true;
            task.spawn(function() -- Line: 415
                -- upvalues: Bones (ref), CloneGlow (ref)
                pcall(function() -- Line: 416
                    -- upvalues: Bones (ref), CloneGlow (ref)
                    local v96 = { Bones, CloneGlow };
                    game:GetService("ContentProvider"):PreloadAsync(v96);
                end);
            end);
            CollectionService:GetInstanceAddedSignal("BonesEmote"):Connect(function(p97) -- Line: 420
                -- upvalues: visuals (ref)
                task.spawn(visuals, p97);
            end);

            for _, v in CollectionService:GetTagged("BonesEmote") do
                task.spawn(visuals, v);
            end;
        end
    };
end;