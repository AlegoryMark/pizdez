-- ModuleScript: GunSmoke
-- Path: ReplicatedStorage/Resources/Zombie/GunSmoke

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local ContentProvider = game:GetService("ContentProvider");
local u1 = { "rbxassetid://85794159672644", "rbxassetid://120624385814003", "rbxassetid://70788066282377", "rbxassetid://118756463644959", "rbxassetid://95978331343752", "rbxassetid://85243016772410", "rbxassetid://119531152912473", "rbxassetid://88517171391422", "rbxassetid://95175762152711", "rbxassetid://85533442091147", "rbxassetid://129743381058570", "rbxassetid://122850766530745", "rbxassetid://138388503638529", "rbxassetid://128185612535855", "rbxassetid://77212510422429", "rbxassetid://134362830189625", "rbxassetid://95262112777626", "rbxassetid://86437427026855", "rbxassetid://94666500950830", "rbxassetid://120642268329034", "rbxassetid://106810046254344", "rbxassetid://110032765207229", "rbxassetid://85881304744454", "rbxassetid://124425962941525" };
local u2 = {};
local v3 = {};

for _, v in ipairs(u1) do
    local Decal = Instance.new("Decal");
    Decal.Texture = v;
    table.insert(u2, Decal);
end;

task.spawn(function() -- Line: 64
    -- upvalues: ContentProvider (copy), u2 (copy)
    pcall(function() -- Line: 65
        -- upvalues: ContentProvider (ref), u2 (ref)
        ContentProvider:PreloadAsync(u2);
    end);
end);

local function axisCF(p4, p5) -- Line: 70
    local v6 = p5.Magnitude > 0.0001 and p5.Unit or Vector3.new(0, 1, 0);
    local Unit = v6:Cross(math.abs(v6.Y) < 0.9 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;

    return CFrame.fromMatrix(p4, v6, Unit:Cross(v6));
end;

local function fadeSeq(p7, p8) -- Line: 77
    local v9 = {};

    for _, v in ipairs(p7.Keypoints) do
        table.insert(v9, NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * p8, v.Envelope));
    end;

    return NumberSequence.new(v9);
end;

local function sample(p10, p11) -- Line: 85
    local v12 = #p10;

    if p11 <= p10[1].age then
        return p10[1].p;
    end;

    for i = 1, v12 - 1 do
        local v13 = p10[i];
        local v14 = p10[i + 1];

        if p11 <= v14.age then
            return v13.p:Lerp(v14.p, (p11 - v13.age) / math.max(v14.age - v13.age, 0.0001));
        end;

        local _ = i;
    end;

    return p10[v12].p;
end;

local u15 = 0;

function v3.puff(u16, p17) -- Line: 101
    -- upvalues: u15 (ref), RunService (copy), sample (copy), axisCF (copy), u1 (copy), fadeSeq (copy)
    local v18 = {};
    local u19 = p17 or {};

    for _, child in ipairs(script:GetChildren()) do
        if child:IsA("Beam") and child.Enabled then
            table.insert(v18, child);
        end;
    end;

    if not (u16 and (u16:IsA("BasePart") and #v18 ~= 0)) then
        return;
    end;

    local u20 = u19.scale or u16.Size.Z / 0.5638;
    local frame = u19.frame;
    local hidden = u19.hidden;
    local retarget = u19.retarget;
    local hold = u19.hold;
    local wind = u19.wind;
    local u21 = u19.length or 2.5;
    local u22 = 0;
    u15 = u15 + 1;
    local u23 = "GunSmoke" .. u15;
    local Part = Instance.new("Part");
    Part.Name = "GunSmoke";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.05, 0.05, 0.05);
    Part.CFrame = CFrame.new();
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = Part;
    local u24 = {};

    for _, v in ipairs(v18) do
        local v25 = v:Clone();
        v25.Attachment0 = Attachment;
        v25.Attachment1 = Attachment2;
        v25.Enabled = false;
        v25.Parent = Part;
        table.insert(u24, {
            beam = v25,
            t = v
        });
    end;

    Part.Parent = workspace:FindFirstChild("Thrown") or workspace;
    local u26 = {};
    local u27 = math.random() * 1000;
    local os_clock_ret = os.clock();
    local u28 = os_clock_ret;
    local u29 = 0;
    local u30 = 0;
    local u31 = true;
    local u32 = 2.4;
    local u33 = nil;
    local u34 = nil;
    local u35 = nil;

    local function stop() -- Line: 160
        -- upvalues: RunService (ref), u23 (copy), Part (copy), u19 (ref)
        RunService:UnbindFromRenderStep(u23);
        Part:Destroy();

        if u19.ended then
            u19.ended();
        end;
    end;

    RunService:BindToRenderStep(u23, Enum.RenderPriority.Camera.Value + 3, function() -- Line: 168
        -- upvalues: u28 (ref), os_clock_ret (copy), frame (copy), u16 (ref), retarget (copy), u32 (ref), u33 (ref), u35 (ref), hold (copy), u31 (ref), u34 (ref), u29 (ref), u20 (copy), u26 (copy), wind (copy), u27 (copy), RunService (ref), u23 (copy), Part (copy), u19 (ref), u22 (ref), u21 (copy), sample (ref), hidden (copy), u24 (copy), Attachment (copy), axisCF (ref), Attachment2 (copy), u1 (ref), fadeSeq (ref), u30 (ref)
        local os_clock_ret2 = os.clock();
        local math_min_ret = math.min(os_clock_ret2 - u28, 0.05);
        u28 = os_clock_ret2;
        local v36 = os_clock_ret2 - os_clock_ret;
        local v37 = frame and frame() or CFrame.new();
        local v38 = v37:VectorToObjectSpace(Vector3.new(0, 1, 0));
        local Unit = v38:Cross(math.abs(v38.Z) < 0.9 and Vector3.new(0, 0, 1) or Vector3.new(1, 0, 0)).Unit;
        local v39 = Unit:Cross(v38);

        if not u16.Parent and retarget then
            local v40 = retarget();

            if v40 and (v40:IsA("BasePart") and v40.Parent) then
                u16 = v40;
                u32 = math.max(u32, v36 + 2.5);
                u33 = u33 or v36;
            end;
        end;

        local v41 = u16.Parent ~= nil;

        if frame and not (v41 or u35) then
            u35 = os_clock_ret2;
        end;

        if hold and (v41 and (u31 and hold())) then
            u32 = math.max(u32, v36 + 2.4);
        end;

        if u31 and (u32 < v36 or not v41) then
            u31 = false;
            u34 = os_clock_ret2;
        end;

        local v42, v43;

        if v41 then
            local CFrame2 = u16.CFrame;
            v42 = v37:PointToObjectSpace(CFrame2.Position + CFrame2.ZVector * u16.Size.Z / 2);
            v43 = v37:VectorToObjectSpace(CFrame2.ZVector);
        else
            v42 = nil;
            v43 = nil;
        end;

        if u31 and v42 then
            u29 = u29 + math_min_ret * 40;
            local math_max_ret = math.max(1 - v36 / 0.6, 0);

            while u29 >= 1 do
                u29 = u29 - 1;
                local v44 = v38 * 1.1 * u20 + v43 * 0.5 * u20 * math_max_ret;

                if not frame then
                    local v45 = u16.AssemblyLinearVelocity * 0.15;

                    if v45.Magnitude > 3 * u20 then
                        v45 = v45.Unit * 3 * u20;
                    end;

                    v44 = v44 + v45;
                end;

                table.insert(u26, 1, {
                    age = 0,
                    p = v42,
                    v = v44
                });
            end;
        end;

        local v46 = wind and v37:VectorToObjectSpace(wind()) * (1 + 0.5 * math.noise(v36 * 1.7, u27, 4.1));

        for i = #u26, 1, -1 do
            local v47 = u26[i];
            v47.age = v47.age + math_min_ret;
            local v48;

            if v47.age > 1.25 then
                table.remove(u26, i);
                v48 = i;
            else
                local v49 = v47.p / u20;
                local v50 = v36 * 1.1;
                local math_noise_ret = math.noise(v49.X * 0.9, v49.Y * 0.9 - v50, u27);
                local math_noise_ret2 = math.noise(v49.Z * 0.9 + 31.7, v49.Y * 0.9 - v50, u27 + 17.3);
                local v51;

                if v46 then
                    v51 = v38 * (2.2 + math_noise_ret * 2.2 * 3) * u20 + (Unit * math_noise_ret + v39 * math_noise_ret2) * 2.2 * 3 * u20 + (v46 - v47.v) * 5;
                else
                    v51 = v38 * 2.2 * u20 + (Unit * math_noise_ret + v39 * math_noise_ret2) * 2.2 * u20 - v47.v * 2.2;
                end;

                v47.v = v47.v + v51 * math_min_ret;
                v47.p = v47.p + v47.v * math_min_ret;
                v48 = i;
            end;
        end;

        local v52 = #u26;

        if not u31 and u32 <= v36 then
            RunService:UnbindFromRenderStep(u23);
            Part:Destroy();

            if u19.ended then
                u19.ended();
            end;

            return;
        end;

        if v52 == 0 and not u31 then
            RunService:UnbindFromRenderStep(u23);
            Part:Destroy();

            if u19.ended then
                u19.ended();
            end;

            return;
        end;

        local v53 = math.clamp(v36 / 0.06, 0, 1) * (1 - math.clamp(v36 / 2, 0, 1) * 0.4) * math.clamp((u32 - v36) / 0.8, 0, 1);

        if u34 then
            v53 = v53 * math.clamp(1 - (os_clock_ret2 - u34) / 1.1, 0, 1);
        end;

        if u35 then
            v53 = v53 * math.clamp(1 - (os_clock_ret2 - u35) / 0.15, 0, 1);

            if os_clock_ret2 - u35 > 0.15 then
                RunService:UnbindFromRenderStep(u23);
                Part:Destroy();

                if u19.ended then
                    u19.ended();
                end;

                return;
            end;
        end;

        if hold then
            u22 = math.min(v53, u22 + math_min_ret * 2.5);
            v53 = u22;
        end;

        local v54 = v52 > 0 and (math.min(1.1, u26[v52].age) or 0) or 0;
        local v55 = u31 and v42 ~= nil;
        local v56 = (v55 or v52 == 0) and 0 or u26[1].age;

        if v52 >= 2 then
            local v57 = u21 * u20;
            local v58 = v55 and v42 and v42 or sample(u26, v56);

            for i = 1, v52 do
                local v59 = u26[i];
                local v60;

                if v56 < v59.age then
                    if v54 <= v59.age then
                        break;
                    end;

                    local Magnitude = (v59.p - v58).Magnitude;

                    if v57 <= Magnitude then
                        local v61;

                        if i > 1 then
                            v61 = math.max(u26[i - 1].age, v56) or v56;
                        else
                            v61 = v56;
                        end;

                        v54 = v61 + (v59.age - v61) * (v57 / math.max(Magnitude, 0.0001));
                        break;
                    end;

                    v57 = v57 - Magnitude;
                    v58 = v59.p;
                    v60 = i;
                else
                    v60 = i;
                end;
            end;
        end;

        local v62;

        if v52 >= 2 and (v53 > 0.01 and v54 - v56 > 0.03) then
            local v63 = hidden and hidden();
            v62 = not v63;
        else
            v62 = false;
        end;

        for _, v in ipairs(u24) do
            v.beam.Enabled = v62;
        end;

        if not v62 then
            return;
        end;

        local v64 = v54 - v56;
        local v65 = sample(u26, v54);
        local v66 = v55 and v42 and v42 or sample(u26, v56);
        local v67 = sample(u26, v54 - v64 / 3);
        local v68 = sample(u26, v56 + v64 / 3);
        local v69 = v37:VectorToWorldSpace(v67 - v65);
        local v70 = v37:VectorToWorldSpace(v66 - v68);
        Attachment.WorldCFrame = axisCF(v37 * v65, v69);
        Attachment2.WorldCFrame = axisCF(v37 * v66, v70);
        local v71 = u33 and (1 - math.clamp((v36 - u33) / 2.5, 0, 1) * 0.65 or 1) or 1;

        if hold then
            v71 = v71 * math.clamp(v36 / 0.9, 0.25, 1);
        end;

        local v72 = (1 + 0.5 * v54 / 1.1) * v71;
        local v73 = (1 + 0.5 * v56 / 1.1) * v71;
        local v74 = math.floor(v36 * 24) % #u1 + 1;

        for _, v in ipairs(u24) do
            local beam = v.beam;
            local t = v.t;
            beam.CurveSize0 = v69.Magnitude;
            beam.CurveSize1 = v70.Magnitude;
            beam.Width0 = t.Width0 * u20 * v72;
            beam.Width1 = t.Width1 * u20 * v73;
            beam.Transparency = fadeSeq(t.Transparency, v53);

            if v74 ~= u30 then
                beam.Texture = u1[v74];
            end;
        end;

        u30 = v74;
    end);
end;

function v3.warm(p75) -- Line: 333
    -- upvalues: u1 (copy), RunService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Part = Instance.new("Part");
    Part.Name = "GunSmokeWarm";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.05, 0.05, 0.05);
    local v76 = { Instance.new("Attachment") };
    v76[1].Position = Vector3.new(0, -0.001, 0);
    v76[1].Parent = Part;
    v76[2] = Instance.new("Attachment");
    v76[2].Position = Vector3.new(0, 0.001, 0);
    v76[2].Parent = Part;

    for _, v in ipairs(u1) do
        local Beam = Instance.new("Beam");
        local v77 = v76[2];
        Beam.Attachment0 = v76[1];
        Beam.Attachment1 = v77;
        Beam.Width0 = 0.002;
        Beam.Width1 = 0.002;
        Beam.TextureSpeed = 0;
        Beam.Segments = 1;
        Beam.FaceCamera = true;
        Beam.Transparency = NumberSequence.new(0.99);
        Beam.Texture = v;
        Beam.Parent = Part;
    end;

    Part.CFrame = workspace_CurrentCamera.CFrame * CFrame.new(0, 0, -4);
    Part.Parent = workspace:FindFirstChild("Thrown") or workspace;
    local u78 = RunService.PreRender:Connect(function() -- Line: 363
        -- upvalues: Part (copy)
        Part.CFrame = workspace.CurrentCamera.CFrame * CFrame.new(0, 0, -4);
    end);
    task.delay(p75, function() -- Line: 366
        -- upvalues: u78 (copy), Part (copy)
        u78:Disconnect();
        Part:Destroy();
    end);
end;

return v3;