-- ModuleScript: Flight
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/Flight

-- Decompiled with Potassium's decompiler.

local PhysicsService = game:GetService("PhysicsService");
local RunService = game:GetService("RunService");
local u1 = {};
u1.__index = u1;
local FireCFrameChanged = Enum.BulkMoveMode.FireCFrameChanged;

local function registered(p2) -- Line: 18
    -- upvalues: PhysicsService (copy)
    if typeof(p2) ~= "string" or p2 == "" then
        return false;
    end;

    local success, result = pcall(PhysicsService.IsCollisionGroupRegistered, PhysicsService, p2);

    if success then
        success = result == true;
    end;

    return success;
end;

local function reachOf(p3) -- Line: 25
    return math.max(0.05, (p3.X + p3.Y + p3.Z) / 6);
end;

local function turnBetween(p4, p5) -- Line: 37
    local v6 = p4:Cross(p5);
    local Magnitude = v6.Magnitude;

    if Magnitude < 1e-6 then
        return CFrame.identity;
    end;

    local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
    local v7 = p4:Dot(p5);

    return CFrame_fromAxisAngle(v6 / Magnitude, (math.atan2(Magnitude, v7)));
end;

local function lyingFlat(p8, p9) -- Line: 45
    local v10 = { p8.XVector, p8.YVector, p8.ZVector };
    local v11 = -1;
    local v12 = 2;
    local v13 = 1;

    for i, v in v10 do
        local v14 = v:Dot(p9);

        if v11 < math.abs(v14) then
            v11 = math.abs(v14);

            if v14 < 0 then
                v12 = i;
                v13 = -1;
            else
                v12 = i;
                v13 = 1;
            end;
        end;
    end;

    local v15 = v10[v12] * v13;
    local v16 = v15:Cross(p9);
    local Magnitude = v16.Magnitude;
    local v17;

    if Magnitude < 1e-6 then
        v17 = CFrame.identity;
    else
        local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
        local v18 = v15:Dot(p9);
        v17 = CFrame_fromAxisAngle(v16 / Magnitude, (math.atan2(Magnitude, v18)));
    end;

    return v17 * p8, v12;
end;

local function apart(p19, p20) -- Line: 60
    local NoCollisionConstraint = Instance.new("NoCollisionConstraint");
    NoCollisionConstraint.Part0 = p19;
    NoCollisionConstraint.Part1 = p20;
    NoCollisionConstraint.Parent = p19;
end;

local function liftOf(p21) -- Line: 66
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "Lift";
    Attachment.Parent = p21;
    local VectorForce = Instance.new("VectorForce");
    VectorForce.Name = "Lift";
    VectorForce.Attachment0 = Attachment;
    VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World;
    VectorForce.ApplyAtCenterOfMass = true;
    VectorForce.Parent = p21;

    return VectorForce;
end;

function u1.new(p22) -- Line: 80
    -- upvalues: u1 (copy), RunService (copy), PhysicsService (copy)
    local v23 = setmetatable({}, u1);
    v23.live = RunService:IsRunning();
    v23.params = p22.params;
    v23.gravity = p22.gravity or workspace.Gravity;
    v23.bounce = math.clamp(p22.bounce or 0.3, 0, 1);
    v23.onLand = p22.onLand;
    local group = p22.group;
    local v24;

    if typeof(group) == "string" and group ~= "" then
        local v25;
        v24, v25 = pcall(PhysicsService.IsCollisionGroupRegistered, PhysicsService, group);

        if v24 then
            v24 = v25 == true;
        end;
    else
        v24 = false;
    end;

    local v26;

    if v24 then
        v26 = p22.group;
    else
        v26 = nil;
    end;

    v23.group = v26;
    local success, result = pcall(PhysicsService.IsCollisionGroupRegistered, PhysicsService, "ForgeDebris");

    if success then
        success = result == true;
    end;

    v23.forge = success;
    v23.bodies = {};
    v23.parts = {};
    v23.frames = {};

    return v23;
end;

function u1.SpinFor(p27, p28) -- Line: 95
    return p28 * 18 / math.max(0.01, p27.X * p27.X + p27.Y * p27.Y + p27.Z * p27.Z);
end;

function u1._release(p29, p30) -- Line: 100
    local part = p30.part;
    part.Anchored = false;
    part.CanCollide = true;
    local group = p29.group;

    if not group and part.CollisionGroup ~= "Default" then
        group = part.CollisionGroup;
    end;

    local v31 = not group and p29.forge and "ForgeDebris" or group;

    if v31 then
        part.CollisionGroup = v31;
    else
        for _, v in p29.bodies do
            local part2 = v.part;
            local NoCollisionConstraint = Instance.new("NoCollisionConstraint");
            NoCollisionConstraint.Part0 = part;
            NoCollisionConstraint.Part1 = part2;
            NoCollisionConstraint.Parent = part;
        end;
    end;

    local Density = PhysicalProperties.new(part.Material).Density;
    part.CustomPhysicalProperties = PhysicalProperties.new(Density, 0.5, p29.bounce, 100, 100);

    if math.abs(p29.gravity - workspace.Gravity) > 0.001 then
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "Lift";
        Attachment.Parent = part;
        local VectorForce = Instance.new("VectorForce");
        VectorForce.Name = "Lift";
        VectorForce.Attachment0 = Attachment;
        VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World;
        VectorForce.ApplyAtCenterOfMass = true;
        VectorForce.Parent = part;
        p30.lift = VectorForce;
    end;

    part.AssemblyLinearVelocity = p30.velocity;
    part.AssemblyAngularVelocity = p30.spin;
end;

function u1._lift(p32) -- Line: 127
    local v33 = p32.scale or 1;
    local v34 = p32.gravity * v33 * v33;

    for _, v in p32.bodies do
        local part = v.part;

        if not (v.lift or (not part.Parent or math.abs(v34 - workspace.Gravity) <= 0.001)) then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "Lift";
            Attachment.Parent = part;
            local VectorForce = Instance.new("VectorForce");
            VectorForce.Name = "Lift";
            VectorForce.Attachment0 = Attachment;
            VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World;
            VectorForce.ApplyAtCenterOfMass = true;
            VectorForce.Parent = part;
            v.lift = VectorForce;
        end;

        local lift = v.lift;

        if lift and lift.Parent then
            lift.Force = Vector3.new(0, 1, 0) * (part:GetMass() * (workspace.Gravity - v34));
        end;
    end;
end;

function u1._paceBody(p35, p36, p37, p38) -- Line: 142
    local part = p36.part;

    if p36.frozen then
        if p38 > 0 then
            p36.frozen = nil;
            part.Anchored = false;
            part.AssemblyLinearVelocity = p36.heldVelocity * p38;
            part.AssemblyAngularVelocity = p36.heldSpin * p38;
        end;
    elseif not part.Anchored and p37 > 0 then
        if p38 > 0 then
            part.AssemblyLinearVelocity = part.AssemblyLinearVelocity * (p38 / p37);
            part.AssemblyAngularVelocity = part.AssemblyAngularVelocity * (p38 / p37);

            return;
        end;

        p36.frozen = true;
        p36.heldVelocity = part.AssemblyLinearVelocity / p37;
        p36.heldSpin = part.AssemblyAngularVelocity / p37;
        part.Anchored = true;
    end;
end;

function u1._pace(p39, p40) -- Line: 164
    local v41 = p39.scale or 1;
    p39.scale = p40;

    for _, v in p39.bodies do
        if v.part.Parent then
            p39:_paceBody(v, v41, p40);
        end;
    end;
end;

function u1._settle(p42, p43, p44) -- Line: 175
    -- upvalues: lyingFlat (copy)
    local v45, v46 = lyingFlat(p43.rotation, p44.Normal);
    p43.resting = true;
    p43.velocity = Vector3.new(0, 0, 0);
    p43.spin = Vector3.new(0, 0, 0);
    p43.axis = v46;
    p43.ground = p44.Position;
    p43.normal = p44.Normal;
    p43.tipFrom = p43.rotation;
    p43.tipTo = v45;
    p43.tip = 0;
end;

function u1._bounce(p47, p48, p49, p50, p51, p52) -- Line: 188
    local Normal = p49.Normal;

    if not p48.landed then
        p48.landed = true;

        if p47.onLand then
            p47.onLand(p48);
        end;
    end;

    local v53 = p50:Dot(Normal);

    if v53 >= 0 then
        return p50;
    end;

    local v54 = p50 - Normal * v53;
    local v55 = -v53 * p47.bounce;

    if v55 > 3 then
        p48.spin = p48.spin * 0.5 + Normal:Cross(v54) / p51 * 0.5;

        return v54 * 0.8 + Normal * v55;
    end;

    local Magnitude = v54.Magnitude;
    local math_max_ret = math.max(0, Magnitude - 0.5 * p47.gravity * p52);

    if math_max_ret < 0.4 and Normal.Y > 0.5 then
        p47:_settle(p48, p49);

        return Vector3.new(0, 0, 0);
    end;

    if Magnitude < 1e-6 then
        return Vector3.new(0, 0, 0);
    end;

    local v56 = v54 * (math_max_ret / Magnitude);
    p48.spin = Normal:Cross(v56) / p51;

    return v56;
end;

function u1._fly(p57, p58, p59) -- Line: 220
    local Size = p58.part.Size;
    local math_max_ret = math.max(0.05, (Size.X + Size.Y + Size.Z) / 6);
    local v60 = p58.velocity - Vector3.new(0, 1, 0) * (p57.gravity * p59);
    local v61 = v60 * p59;
    local Magnitude = v61.Magnitude;
    local v62;

    if Magnitude > 1e-6 then
        v62 = workspace:Raycast(p58.position, v61 * ((Magnitude + math_max_ret) / Magnitude), p57.params);
    else
        v62 = nil;
    end;

    if not (v62 or (not p58.landed or v60.Y > 0)) then
        v62 = workspace:Raycast(p58.position + v61, Vector3.new(0, 1, 0) * -(math_max_ret + 0.2), p57.params);
    end;

    if v62 then
        v60 = p57:_bounce(p58, v62, v60, math_max_ret, p59);
        p58.position = v62.Position + v62.Normal * math_max_ret;
    else
        p58.position = p58.position + v61;
    end;

    p58.velocity = v60;
    local v63 = p58.spin.Magnitude * p59;

    if v63 > 0.00001 then
        p58.rotation = CFrame.fromAxisAngle(p58.spin.Unit, v63) * p58.rotation;
    end;

    return true;
end;

function u1._rest(p64, p65, p66) -- Line: 246
    local v67;

    if p65.tip < 1 then
        p65.tip = math.min(1, p65.tip + p66 / 0.12);
        p65.rotation = p65.tipFrom:Lerp(p65.tipTo, p65.tip);
        v67 = true;
    else
        v67 = false;
    end;

    local Size = p65.part.Size;

    if v67 or Size ~= p65.size then
        p65.size = Size;
        local axis = p65.axis;
        local v68;

        if axis == 1 then
            v68 = Size.X / 2;
        elseif axis == 2 then
            v68 = Size.Y / 2;
        else
            v68 = Size.Z / 2;
        end;

        p65.position = p65.ground + p65.normal * v68;
        v67 = true;
    end;

    return v67;
end;

function u1.Launch(p69, p70, p71, p72) -- Line: 263
    local v73 = {
        landed = false,
        resting = false,
        part = p70,
        position = p70.Position,
        rotation = p70.CFrame.Rotation,
        velocity = p71,
        spin = p72
    };

    if p69.live then
        p69:_release(v73);

        if (p69.scale or 1) ~= 1 then
            p69:_paceBody(v73, 1, p69.scale);
        end;
    else
        p70.Anchored = true;
        p70.CanCollide = false;
    end;

    table.insert(p69.bodies, v73);

    return v73;
end;

function u1.Step(p74, p75, p76) -- Line: 286
    -- upvalues: FireCFrameChanged (copy)
    if p74.live then
        if (p76 or 1) ~= (p74.scale or 1) then
            p74:_pace(p76 or 1);
        end;

        p74:_lift();

        return;
    end;

    if p75 <= 0 then
        return;
    end;

    local math_min_ret = math.min(p75, 0.03333333333333333);
    local parts = p74.parts;
    local frames = p74.frames;
    local v77 = 0;

    for _, v in p74.bodies do
        local part = v.part;

        if part.Parent then
            local v78;

            if v.resting then
                v78 = p74:_rest(v, math_min_ret);
            else
                v78 = p74:_fly(v, math_min_ret);
            end;

            if v78 then
                v77 = v77 + 1;
                parts[v77] = part;
                frames[v77] = CFrame.new(v.position) * v.rotation;
            end;
        end;
    end;

    if v77 == 0 then
        return;
    end;

    if not pcall(workspace.BulkMoveTo, workspace, parts, frames, FireCFrameChanged) then
        for i = 1, v77 do
            parts[i].CFrame = frames[i];
            local _ = i;
        end;
    end;

    table.clear(parts);
    table.clear(frames);
end;

u1.LyingFlat = lyingFlat;

function u1.HalfAlong(p79, p80) -- Line: 28
    if p80 == 1 then
        return p79.X / 2;
    end;

    if p80 == 2 then
        return p79.Y / 2;
    end;

    return p79.Z / 2;
end;

return u1;