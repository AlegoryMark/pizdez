-- ModuleScript: Sparks
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Sparks

-- Decompiled with Potassium's decompiler.

local CFrame_new_ret = CFrame.new(-49914.388, -68206.557, -30686.899);
local v1 = {
    pool = {},
    active = {},
    _notCached = true
};
local pool = v1.pool;
local active = v1.active;
local RunService = game:GetService("RunService");
local Sparks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Caches")).Sparks;
local Sparks2 = script:WaitForChild("Sparks");

if v1._notCached then
    v1._notCached = nil;
    local u2 = RunService:IsStudio() and 1 or 50;
    task.spawn(function() -- Line: 23
        -- upvalues: u2 (ref), Sparks2 (copy), CFrame_new_ret (copy), Sparks (copy), pool (copy)
        for i = 1, u2 do
            local v3 = Sparks2:Clone();
            v3.CFrame = CFrame_new_ret;
            v3.Parent = Sparks;
            table.insert(pool, v3);
            local v4;

            if i % 25 == 0 then
                task.wait();
                v4 = i;
            else
                v4 = i;
            end;
        end;
    end);
end;

local u5 = {};
local u6 = {};
local u7 = nil;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { workspace:WaitForChild("Map") };

local function GetPart() -- Line: 42
    -- upvalues: pool (copy), Sparks2 (copy), CFrame_new_ret (copy), Sparks (copy), active (copy)
    local v8;

    if #pool > 0 then
        v8 = table.remove(pool);
    else
        v8 = Sparks2:Clone();
        v8.CFrame = CFrame_new_ret;
        v8.Parent = Sparks;
    end;

    active[v8] = true;

    return v8;
end;

local function ReturnPart(p9: userdata) -- Line: 57
    -- upvalues: active (copy), CFrame_new_ret (copy), pool (copy)
    if active[p9] then
        p9.CFrame = CFrame_new_ret;
        table.insert(pool, p9);
        active[p9] = nil;
    end;
end;

local function reflect(p10, p11, p12) -- Line: 65
    local v13 = p10:Dot(p11);

    return p10 - (1 + p12) * v13 * p11;
end;

local function StartMasterLoop() -- Line: 70
    -- upvalues: u7 (ref), RunService (copy), u5 (copy), u6 (copy), RaycastParams_new_ret (copy), active (copy), CFrame_new_ret (copy), pool (copy)
    if u7 then
        return;
    end;

    u7 = true;
    RunService:BindToRenderStep("SparkSimulation", Enum.RenderPriority.Character.Value + 1, function(p14) -- Line: 73
        -- upvalues: u5 (ref), u6 (ref), RaycastParams_new_ret (ref), active (ref), CFrame_new_ret (ref), pool (ref), u7 (ref), RunService (ref)
        for i = #u5, 1, -1 do
            local v15 = u5[i];
            v15.age = v15.age + p14;
            local v16;

            if v15.p and v15.p.Parent then
                if v15.age >= v15.life then
                    table.remove(u5, i);
                    v15.p.A.Trail.Enabled = false;
                    table.insert(u6, { v15.p, v15.fade, 0 });
                    v16 = i;
                else
                    local v16;
                    local v17 = 0;

                    while true do
                        if v17 == 0 then
                            v17 = -1;
                            v15.vel = v15.vel + vector.create(0, -v15.gravity, 0) * p14;
                            v15.vel = v15.vel * math.max(0, 1 - v15.drag * p14);
                            local v18 = v15.pos + v15.vel * p14;
                            local v19 = v18 - v15.pos;
                            local v20;

                            if v19.Magnitude > 0 then
                                v20 = workspace:Raycast(v15.pos, v19, RaycastParams_new_ret);
                            else
                                v20 = nil;
                            end;

                            if not v20 then
                                v15.pos = v18;
                                v17 = 1;
                                continue;
                            end;

                            local Normal = v20.Normal;
                            v15.pos = v20.Position + Normal * 0.02;
                            local vel = v15.vel;
                            local bounciness = v15.bounciness;
                            local v21 = vel:Dot(Normal);
                            v15.vel = vel - (1 + bounciness) * v21 * Normal;
                            local v22 = v15.vel:Dot(Normal);
                            v15.vel = Normal * v22 + (v15.vel - Normal * v22) * (1 - v15.friction);
                            v15.bounces = v15.bounces + 1;

                            if v15.bounces >= v15.maxBounces then
                                v17 = 2;
                                continue;
                            end;

                            v17 = 1;
                            continue;
                        elseif v17 == 1 then
                            v17 = -1;

                            if v15.vel.Magnitude < v15.minSpeed then
                                table.remove(u5, i);
                                table.insert(u6, { v15.p, v15.fade, 0 });
                                v16 = i;
                            else
                                v15.p.CFrame = CFrame.new(v15.pos, v15.pos + (v15.vel.Magnitude > 0 and (v15.vel.Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0)));
                                v16 = i;
                            end;

                            v17 = 3;
                            continue;
                        elseif v17 == 2 then
                            v17 = -1;
                            table.remove(u5, i);
                            table.insert(u6, { v15.p, v15.fade, 0 });
                            v16 = i;
                            v17 = 3;
                            continue;
                        elseif v17 == 3 then
                            v17 = -1;
                            break;
                        else
                            break;
                        end;
                    end;
                end;
            else
                table.remove(u5, i);
                v16 = i;
            end;
        end;

        for i = #u6, 1, -1 do
            local v23 = u6[i];
            local v24 = v23[1];
            local v25;

            if v24.Parent then
                v23[3] = v23[3] + p14;

                if v23[3] >= v23[2] then
                    if active[v24] then
                        v24.CFrame = CFrame_new_ret;
                        table.insert(pool, v24);
                        active[v24] = nil;
                    end;

                    table.remove(u6, i);
                    v25 = i;
                else
                    v25 = i;
                end;
            else
                table.remove(u6, i);
                v25 = i;
            end;
        end;

        if #u5 == 0 and (#u6 == 0 and u7) then
            RunService:UnbindFromRenderStep("SparkSimulation");
            u7 = nil;
        end;
    end);
end;

local function emitOne(p26, p27, p28) -- Line: 144
    -- upvalues: pool (copy), Sparks2 (copy), CFrame_new_ret (copy), Sparks (copy), active (copy), u5 (copy), u7 (ref), RunService (copy), u6 (copy), RaycastParams_new_ret (copy)
    if typeof(p28) == "string" then
        local v29 = p28:lower();

        if v29 == "up" then
            p28 = Vector3.new(0, 1, 0);
        elseif v29 == "down" then
            p28 = Vector3.new(0, -1, 0);
        elseif v29 == "left" then
            p28 = Vector3.new(-1, 0, 0);
        elseif v29 == "right" then
            p28 = Vector3.new(1, 0, 0);
        elseif v29 == "front" then
            p28 = Vector3.new(0, 0, -1);
        elseif v29 == "back" then
            p28 = Vector3.new(0, 0, 1);
        elseif v29 == "all" then
            local v30 = math.random() - 0.5;
            local v31 = math.random() - 0.5;
            local v32 = math.random() - 0.5;
            p28 = vector.create(v30, v31, v32).Unit;
        else
            p28 = Vector3.new(0, 1, 0);
        end;
    end;

    local v33 = math.random() * ((p26.SpeedMax or 55) - (p26.SpeedMin or 35)) + (p26.SpeedMin or 35);
    local math_rad_ret = math.rad(p26.SpreadAngle or 25);
    local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ((math.random() - 0.5) * math_rad_ret, (math.random() - 0.5) * math_rad_ret, (math.random() - 0.5) * math_rad_ret);
    local LookVector = (CFrame.lookAt(Vector3.new(0, 0, 0), p28) * CFrame_fromEulerAnglesXYZ_ret).LookVector;
    local v34;

    if #pool > 0 then
        v34 = table.remove(pool);
    else
        v34 = Sparks2:Clone();
        v34.CFrame = CFrame_new_ret;
        v34.Parent = Sparks;
    end;

    active[v34] = true;
    v34.CFrame = p27;
    v34.A.Trail.Enabled = true;
    table.insert(u5, {
        age = 0,
        bounces = 0,
        p = v34,
        pos = p27.Position,
        vel = LookVector * v33,
        life = p26.Lifetime or 0.6,
        gravity = p26.Gravity or workspace.Gravity,
        drag = p26.Drag or 1.5,
        bounciness = p26.Bounciness or 0.45,
        friction = p26.Friction or 0.2,
        minSpeed = p26.MinSpeed or 1.5,
        maxBounces = p26.MaxBounces or 5,
        fade = p26.FadeTime or 0.1
    });

    if u7 then
        return;
    end;

    u7 = true;
    RunService:BindToRenderStep("SparkSimulation", Enum.RenderPriority.Character.Value + 1, function(p35) -- Line: 73
        -- upvalues: u5 (ref), u6 (ref), RaycastParams_new_ret (ref), active (ref), CFrame_new_ret (ref), pool (ref), u7 (ref), RunService (ref)
        for i = #u5, 1, -1 do
            local v36 = u5[i];
            v36.age = v36.age + p35;
            local v37;

            if v36.p and v36.p.Parent then
                if v36.age >= v36.life then
                    table.remove(u5, i);
                    v36.p.A.Trail.Enabled = false;
                    table.insert(u6, { v36.p, v36.fade, 0 });
                    v37 = i;
                else
                    local v37;
                    local v38 = 0;

                    while true do
                        if v38 == 0 then
                            v38 = -1;
                            v36.vel = v36.vel + vector.create(0, -v36.gravity, 0) * p35;
                            v36.vel = v36.vel * math.max(0, 1 - v36.drag * p35);
                            local v39 = v36.pos + v36.vel * p35;
                            local v40 = v39 - v36.pos;
                            local v41;

                            if v40.Magnitude > 0 then
                                v41 = workspace:Raycast(v36.pos, v40, RaycastParams_new_ret);
                            else
                                v41 = nil;
                            end;

                            if not v41 then
                                v36.pos = v39;
                                v38 = 1;
                                continue;
                            end;

                            local Normal = v41.Normal;
                            v36.pos = v41.Position + Normal * 0.02;
                            local vel = v36.vel;
                            local bounciness = v36.bounciness;
                            local v42 = vel:Dot(Normal);
                            v36.vel = vel - (1 + bounciness) * v42 * Normal;
                            local v43 = v36.vel:Dot(Normal);
                            v36.vel = Normal * v43 + (v36.vel - Normal * v43) * (1 - v36.friction);
                            v36.bounces = v36.bounces + 1;

                            if v36.bounces >= v36.maxBounces then
                                v38 = 2;
                                continue;
                            end;

                            v38 = 1;
                            continue;
                        elseif v38 == 1 then
                            v38 = -1;

                            if v36.vel.Magnitude < v36.minSpeed then
                                table.remove(u5, i);
                                table.insert(u6, { v36.p, v36.fade, 0 });
                                v37 = i;
                            else
                                v36.p.CFrame = CFrame.new(v36.pos, v36.pos + (v36.vel.Magnitude > 0 and (v36.vel.Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0)));
                                v37 = i;
                            end;

                            v38 = 3;
                            continue;
                        elseif v38 == 2 then
                            v38 = -1;
                            table.remove(u5, i);
                            table.insert(u6, { v36.p, v36.fade, 0 });
                            v37 = i;
                            v38 = 3;
                            continue;
                        elseif v38 == 3 then
                            v38 = -1;
                            break;
                        else
                            break;
                        end;
                    end;
                end;
            else
                table.remove(u5, i);
                v37 = i;
            end;
        end;

        for i = #u6, 1, -1 do
            local v44 = u6[i];
            local v45 = v44[1];
            local v46;

            if v45.Parent then
                v44[3] = v44[3] + p35;

                if v44[3] >= v44[2] then
                    if active[v45] then
                        v45.CFrame = CFrame_new_ret;
                        table.insert(pool, v45);
                        active[v45] = nil;
                    end;

                    table.remove(u6, i);
                    v46 = i;
                else
                    v46 = i;
                end;
            else
                table.remove(u6, i);
                v46 = i;
            end;
        end;

        if #u5 == 0 and (#u6 == 0 and u7) then
            RunService:UnbindFromRenderStep("SparkSimulation");
            u7 = nil;
        end;
    end);
end;

function v1.Emit(p47) -- Line: 193
    -- upvalues: emitOne (copy), RunService (copy)
    local v48 = p47.Origin or CFrame.new();
    local v49 = p47.Direction or Vector3.new(0, 1, 0);

    if p47.Duration and p47.Duration > 0 then
        local _ = p47.Rate or 50;
        local v50 = os.clock() + p47.Duration;

        while os.clock() < v50 do
            emitOne(p47, v48, v49);
            RunService.Heartbeat:Wait();
        end;
    else
        for i = 1, p47.Amount or 30 do
            emitOne(p47, v48, v49);
            local _ = i;
        end;
    end;
end;

return v1;