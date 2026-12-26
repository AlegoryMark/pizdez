-- ModuleScript: Lightning
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/LightningEmote/Lightning

-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");

local function scheduleDestroy(u1) -- Line: 4
    task.delay(15, function() -- Line: 5
        -- upvalues: u1 (copy)
        if u1 and u1.Parent then
            u1:Destroy();
        end;
    end);
end;

local Random_new_ret = Random.new();
local workspace_Thrown = workspace.Thrown;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };

return function(p2: table) -- Line: 44
    -- upvalues: workspace_Thrown (copy), Random_new_ret (copy), RaycastParams_new_ret (copy), TweenService (copy), Debris (copy)
    local segments = p2.segments;
    local v3 = p2.offset or 1;
    local v4 = p2.move_offset or 1;
    local u5 = p2.move_dur or 0.1;
    local u6 = p2.animate_dur or 0.1;
    local dur = p2.dur;
    local size = p2.size;
    local v7 = p2.mode or "part";
    local start_pos = p2.start_pos;
    local end_pos = p2.end_pos;
    local v8 = p2.outline_transparency or 1;
    local outline_color = p2.outline_color;
    local v9 = p2.material or Enum.Material.SmoothPlastic;
    local v10 = p2.start_color or Color3.fromRGB(255, 255, 255);
    local v11 = p2.end_color or Color3.fromRGB(255, 255, 255);
    local v12 = p2.ground_chance or 0;
    local Model = Instance.new("Model", workspace_Thrown);
    task.delay(15, function() -- Line: 5
        -- upvalues: Model (copy)
        if Model and Model.Parent then
            Model:Destroy();
        end;
    end);
    local u13 = {};
    local v14 = {};

    if Random_new_ret:NextInteger(0, 100) < v12 then
        local v15 = Random_new_ret:NextInteger(-1, 1);
        local v16 = start_pos + Vector3.new(v15, -1, Random_new_ret:NextInteger(-1, 1));
        local LookVector = CFrame.new(start_pos, v16).LookVector;
        local v17 = workspace:Raycast(start_pos, LookVector * (start_pos - end_pos).Magnitude, RaycastParams_new_ret);

        if v17 then
            end_pos = v17.Position;
        end;
    end;

    for i = 0, segments do
        local v18 = Random_new_ret:NextInteger(-v3, v3);
        local v19 = Random_new_ret:NextInteger(-v3, v3);
        local Vector3_new_ret = Vector3.new(v18, v19, Random_new_ret:NextInteger(-v3, v3));
        local v20 = start_pos + (end_pos - start_pos).Unit * i * (end_pos - start_pos).Magnitude / segments;
        local v21 = (i == 0 or i == segments) and Vector3.new(0, 0, 0) or Vector3_new_ret;
        table.insert(u13, v20 + v21);
        local v22 = math.random(1, 2) == 1 and 1 or -1;
        table.insert(v14, v20 + v21 * (v4 * v22));
        local _ = i;
    end;

    for i = 1, #u13 do
        local u23 = u13[i];
        local u24 = u13[i + 1] or end_pos;
        local u25 = v14[i];
        local u26 = v14[i + 1] or end_pos;
        local Magnitude = (u23 - u24).Magnitude;
        local Magnitude2 = (u25 - u26).Magnitude;
        local v27;

        if v7 == "part" then
            local v28 = v10:Lerp(v11, i / #u13);
            local Part = Instance.new("Part", Model);
            task.delay(15, function() -- Line: 5
                -- upvalues: Part (copy)
                if Part and Part.Parent then
                    Part:Destroy();
                end;
            end);
            Part.Anchored = true;
            Part.CFrame = CFrame.new(u23, u24);
            Part.Size = Vector3.new(size, size, 0);
            Part.Material = v9;
            Part.Color = v28;
            Part.Locked = true;
            Part.Transparency = 1;
            task.delay(u6 * (i / #u13), function() -- Line: 112
                -- upvalues: Part (copy), TweenService (ref), u6 (copy), u13 (copy), size (copy), Magnitude (copy), u23 (copy), u24 (copy)
                Part.Transparency = 0;
                TweenService:Create(Part, TweenInfo.new(u6 * (1 / #u13) / 2), {
                    Size = Vector3.new(size, size, Magnitude + 1),
                    CFrame = CFrame.new((u23 + u24) / 2, u24)
                }):Play();
            end);
            task.delay(u6 * (i / #u13) * 2, function() -- Line: 120
                -- upvalues: TweenService (ref), Part (copy), u5 (copy), u25 (copy), u26 (copy), size (copy), Magnitude2 (copy), dur (copy), i (copy), u13 (copy)
                TweenService:Create(Part, TweenInfo.new(u5, Enum.EasingStyle.Sine), {
                    CFrame = CFrame.new((u25 + u26) / 2, u26),
                    Size = Vector3.new(size, size, Magnitude2 + 1)
                }):Play();
                task.delay(dur * (i / #u13), function() -- Line: 126
                    -- upvalues: TweenService (ref), Part (ref)
                    TweenService:Create(Part, TweenInfo.new(0.5), {
                        Size = Part.Size * Vector3.new(0, 0, 1)
                    }):Play();
                end);
            end);
            v27 = i;
        elseif v7 == "beam" then
            local v29 = v10:Lerp(v11, (i - 1) / #u13);
            local v30 = v10:Lerp(v11, i / #u13);
            local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, v29), ColorSequenceKeypoint.new(1, v30) });
            local u31 = script.Beam:Clone();
            task.delay(15, function() -- Line: 5
                -- upvalues: u31 (copy)
                if u31 and u31.Parent then
                    u31:Destroy();
                end;
            end);
            local A1 = u31.A1;
            local Beam = A1.Beam;
            u31.Anchored = true;
            u31.CFrame = CFrame.new(u23, u24);
            u31.Material = v9;
            u31.Locked = false;
            u31.Transparency = 1;
            u31.Parent = Model;
            Beam.Color = ColorSequence_new_ret;
            Beam.Width0 = (size - 0) * (i - 1) / #u13 + 0;
            Beam.Width1 = (size - 0) * i / #u13 + 0;
            task.delay(u5 * (i / #u13), function() -- Line: 158
                -- upvalues: TweenService (ref), A1 (copy), u5 (copy), u13 (copy), Magnitude (copy)
                TweenService:Create(A1, TweenInfo.new(u5 / #u13), {
                    CFrame = CFrame.new(0, 0, -(Magnitude + 0.5)) * CFrame.Angles(0, -0, 0)
                }):Play();
            end);
            task.delay(u6 + u5, function() -- Line: 164
                -- upvalues: TweenService (ref), u31 (copy), u6 (copy), u13 (copy), u25 (copy), u26 (copy), A1 (copy), Magnitude2 (copy), Beam (copy)
                TweenService:Create(u31, TweenInfo.new(u6 / #u13, Enum.EasingStyle.Sine), {
                    CFrame = CFrame.new(u25, u26)
                }):Play();
                TweenService:Create(A1, TweenInfo.new(u6 / #u13, Enum.EasingStyle.Sine), {
                    CFrame = CFrame.new(0, 0, -(Magnitude2 + 0.5)) * CFrame.Angles(0, -0, 0)
                }):Play();
                TweenService:Create(Beam, TweenInfo.new(u6 / #u13, Enum.EasingStyle.Sine), {
                    Width0 = 0,
                    Width1 = 0
                }):Play();
            end);
            v27 = i;
        else
            v27 = i;
        end;
    end;

    if outline_color and (v7 == "part" and v8 < 1) then
        local Highlight = Instance.new("Highlight", Model);
        task.delay(15, function() -- Line: 5
            -- upvalues: Highlight (copy)
            if Highlight and Highlight.Parent then
                Highlight:Destroy();
            end;
        end);
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.FillTransparency = 1;
        Highlight.OutlineColor = outline_color;
        Highlight.OutlineTransparency = v8;
    end;

    Debris:AddItem(Model, dur + u5 + u6 + 0.5);
end;