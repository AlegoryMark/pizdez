-- ModuleScript: EffectBezier
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectBezier

-- Decompiled with Potassium's decompiler.

game:GetService("CollectionService");
local EffectMath = require(script.Parent.EffectMath);
local Get = require(script.Parent.Runtime.Attributes).Get;
local EffectPath = require(script.Parent.EffectPath);
local EffectFlipbook = require(script.Parent.EffectFlipbook);
local Driven = require(script.Parent.Runtime.Driven);
local RayFilter = require(script.Parent.Runtime.RayFilter);
local u1 = {
    Kit = nil
};
local NumberRange_new_ret = NumberRange.new(1, 1);
local NumberRange_new_ret2 = NumberRange.new(0, 0);

local function attr(p2, p3, p4) -- Line: 16
    -- upvalues: Get (copy)
    local v5 = Get(p2, p3);

    if v5 == nil then
        return p4;
    end;

    return v5;
end;

local function ramping(p6, p7) -- Line: 22
    -- upvalues: EffectMath (copy)
    if p6.stream and p6.stream.ramping ~= nil then
        return p6.stream.ramping == true;
    end;

    local v8;

    if EffectMath.Number(p7, "Speed_Start", 1) == EffectMath.Number(p7, "Speed_End", 1) then
        v8 = false;
    else
        v8 = (p6.elapsed or 0) < EffectMath.Number(p7, "Speed_Duration", 0.1);
    end;

    return v8;
end;

local function waited(p9) -- Line: 27
    local v10;

    if p9.kind == "Randomizer" then
        v10 = false;
    else
        local v11;

        if p9.kind == "Native" then
            v11 = p9.source:IsA("Trail");
        else
            v11 = false;
        end;

        v10 = not v11;
    end;

    return v10;
end;

local function playing(p12) -- Line: 30
    -- upvalues: u1 (copy)
    local LiveChildren = u1.Kit.LiveChildren;

    if LiveChildren and not LiveChildren(p12) then
        return false;
    end;

    for _, v in p12.env.records do
        if v.parentRecord == p12 and not v.dead then
            local v13;

            if v.kind == "Randomizer" then
                v13 = false;
            else
                local v14;

                if v.kind == "Native" then
                    v14 = v.source:IsA("Trail");
                else
                    v14 = false;
                end;

                v13 = not v14;
            end;

            if v13 then
                return true;
            end;
        end;
    end;

    for _, v in p12.env.schedules do
        if v.parentRecord == p12 and not v.dead then
            return true;
        end;
    end;

    return false;
end;

function u1.Template(p15) -- Line: 42
    local v16 = p15:FindFirstChildOfClass("Part");

    if v16 then
        return v16;
    end;

    for _, child in p15:GetChildren() do
        if child:IsA("BasePart") and (child.Name ~= "End" and child.Name ~= "HitVFX") then
            return child;
        end;
    end;

    return nil;
end;

local function drawDuration(p17, p18) -- Line: 51
    -- upvalues: Get (copy), EffectMath (copy)
    local v19 = Get(p17, "Duration");

    if typeof(v19) ~= "NumberRange" and typeof(v19) ~= "number" then
        v19 = Get(p17, "EffectDuration");
    end;

    if typeof(v19) == "number" then
        return math.max(0, EffectMath.Finite(v19, 1));
    end;

    return typeof(v19) ~= "NumberRange" and 1 or math.max(0, p18:NextNumber(v19.Min, v19.Max));
end;

function u1.Duration(p20) -- Line: 59
    -- upvalues: Get (copy), EffectMath (copy)
    local v21 = Get(p20, "Duration");

    if typeof(v21) ~= "NumberRange" and typeof(v21) ~= "number" then
        v21 = Get(p20, "EffectDuration");
    end;

    local v22 = typeof(v21) == "number" and v21 and v21 or (typeof(v21) == "NumberRange" and v21.Max or 1);
    local v23 = Get(p20, "ProjectileEnabled");

    if v23 == nil then
        v23 = false;
    end;

    if v23 == true then
        local v24 = Get(p20, "ProjectileLifetime");
        v22 = v22 + (typeof(v24) == "NumberRange" and v24.Max or (typeof(v24) == "number" and v24 and v24 or 1));
    end;

    return math.max(0.01, v22) + math.max(0, EffectMath.Number(p20, "DestroyDelay", 0));
end;

local function overlapParams(u25, p26) -- Line: 70
    -- upvalues: RayFilter (copy), Get (copy)
    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.MaxParts = 1;
    OverlapParams_new_ret.FilterType = RayFilter.Type(u25, "Hitbox");
    pcall(function() -- Line: 74
        -- upvalues: OverlapParams_new_ret (copy), u25 (copy), Get (ref)
        local v27 = Get(u25, "HitboxCollisionGroup");
        OverlapParams_new_ret.CollisionGroup = v27 == nil and "Default" or v27;
    end);
    local v28 = Get(u25, "HitboxIgnoreCanCollide");

    if v28 == nil then
        v28 = false;
    end;

    OverlapParams_new_ret.RespectCanCollide = not v28;
    local Points = u25:FindFirstChild("Points");

    if Points then
        Points = Points:FindFirstAncestorOfClass("Part");
    end;

    OverlapParams_new_ret.FilterDescendantsInstances = RayFilter.List(u25, "Hitbox", {
        workspace.Terrain,
        workspace:FindFirstChild("Thrown") or workspace.Terrain,
        workspace:FindFirstChild("Live") or workspace.Terrain,
        p26,
        Points
    });

    return OverlapParams_new_ret;
end;

local function rayParams(p29, p30) -- Line: 82
    -- upvalues: RayFilter (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = RayFilter.Type(p29, "Hitbox");
    local v31 = { p29, p30, (p29:FindFirstAncestorWhichIsA("BasePart")) };
    RaycastParams_new_ret.FilterDescendantsInstances = RayFilter.List(p29, "Hitbox", v31);
    RaycastParams_new_ret.IgnoreWater = true;

    return RaycastParams_new_ret;
end;

function u1.Create(p32) -- Line: 92
    -- upvalues: u1 (copy), EffectMath (copy), NumberRange_new_ret2 (copy), drawDuration (copy), Get (copy), NumberRange_new_ret (copy), EffectPath (copy), rayParams (copy), overlapParams (copy)
    local source = p32.source;
    local Kit = u1.Kit;
    local v33 = u1.Template(source);
    assert(v33, "Bezier needs a Part to move");
    p32.managed = true;
    p32.template = v33;
    p32.copyRoot = v33;
    local Random_new_ret = Random.new(math.floor(p32.seed * 1000000) + 7);
    local v34 = EffectMath.Range(source, "RotSpeed_Start", NumberRange_new_ret2, Random_new_ret);
    local v35 = EffectMath.Range(source, "RotSpeed_End", NumberRange_new_ret2, Random_new_ret);
    p32.spinFrom = v34;
    p32.spinTo = v35;
    local v36 = EffectMath.Vector(source, "MinInitRot");
    local v37 = EffectMath.Vector(source, "MaxInitRot");
    local v38 = Random_new_ret:NextNumber(v36.X, v37.X);
    local v39 = Random_new_ret:NextNumber(v36.Y, v37.Y);
    local Vector3_new_ret = Vector3.new(v38, v39, Random_new_ret:NextNumber(v36.Z, v37.Z));
    p32.turn = CFrame.fromOrientation(Vector3_new_ret.X, Vector3_new_ret.Y, Vector3_new_ret.Z);
    local math_sign_ret = math.sign(Vector3_new_ret.X);
    local math_sign_ret2 = math.sign(Vector3_new_ret.Y);
    local math_sign_ret3 = math.sign(Vector3_new_ret.Z);
    p32.spinAxes = Vector3.new(math_sign_ret, math_sign_ret2, math_sign_ret3);
    p32.motion = drawDuration(source, Random_new_ret);
    local v40 = Get(source, "ProjectileEnabled");

    if v40 == nil then
        v40 = false;
    end;

    p32.projectile = v40 == true;
    p32.lifetime = p32.projectile and (math.max(0, EffectMath.Range(source, "ProjectileLifetime", NumberRange_new_ret, Random_new_ret)) or 0) or 0;
    p32.pathSeed = math.floor(p32.seed * 1000000) + 11;
    p32.path = EffectPath.New(source, Random.new(p32.pathSeed));

    if Get(source, "RaycastTarget") == true then
        EffectPath.RaycastTarget(p32.path, source, Random.new(p32.pathSeed + 1), (rayParams(source, p32.folder)));
    end;

    local v41 = Get(source, "HitboxEnabled");

    if v41 == nil then
        v41 = false;
    end;

    local v42;

    if v41 == true then
        v42 = overlapParams(source, p32.path.Parent) or nil;
    else
        v42 = nil;
    end;

    p32.hitbox = v42;
    local v43, v44 = Kit.Clone(v33, p32.folder);
    p32.visual = v43;
    p32.map = v44;
    p32.holder = p32.visual;
    local EmitOnFinish = p32.visual:FindFirstChild("EmitOnFinish");

    if EmitOnFinish then
        EmitOnFinish:Destroy();
    end;

    local CFrame_identity = CFrame.identity;
    p32.phase = "path";
    p32.facing = CFrame_identity;
    p32.lastPosition = nil;
    p32.velocity = Vector3.new(0, 0, 0);
    Kit.Place(p32.visual, CFrame.new(p32.path.Curve:At(0)));
end;

local function follow(p45, p46, p47) -- Line: 119
    -- upvalues: Get (copy), EffectMath (copy)
    local v48 = Get(p45.source, "SyncPosition");

    if v48 == nil then
        v48 = false;
    end;

    if v48 == true and (p45.path.Parent and p45.path.Parent.Parent) then
        return EffectMath.Origin(p45.path.Parent) * p47:ToObjectSpace(p46);
    end;

    return p46;
end;

local function finish(p49) -- Line: 124
    if p49.stopped then
        return;
    end;

    local CFrame2 = p49.visual.CFrame;
    p49.stopped = true;
    p49.finishCFrame = CFrame2;

    if p49.EmitFinish then
        p49.EmitFinish(p49.visual.CFrame, p49.visual.Size, p49.visual);
    end;
end;

local function stop(p50) -- Line: 130
    -- upvalues: EffectMath (copy)
    if not p50.stopped then
        local CFrame2 = p50.visual.CFrame;
        p50.stopped = true;
        p50.finishCFrame = CFrame2;

        if p50.EmitFinish then
            p50.EmitFinish(p50.visual.CFrame, p50.visual.Size, p50.visual);
        end;
    end;

    p50.phase = "hold";
    local CFrame2 = p50.visual.CFrame;
    local v51;

    if p50.path.Parent and p50.path.Parent.Parent then
        v51 = EffectMath.Origin(p50.path.Parent) or nil;
    else
        v51 = nil;
    end;

    p50.holdFrame = CFrame2;
    p50.holdOrigin = v51;
end;

local function overlapping(p52) -- Line: 136
    if not p52.hitbox then
        return false;
    end;

    local success, result = pcall(workspace.GetPartsInPart, workspace, p52.visual, p52.hitbox);

    if success then
        success = result[1] ~= nil;
    end;

    return success;
end;

local function flight(p53) -- Line: 142
    -- upvalues: Get (copy), EffectMath (copy)
    local source = p53.source;
    local v54 = p53.velocity.Magnitude > 1e-6 and (p53.velocity.Unit or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
    local End = p53.path.End;
    local v55 = Get(source, "MatchEndDirection");

    if v55 == nil then
        v55 = false;
    end;

    if v55 == true and (End and End:IsA("Attachment")) then
        v54 = End.WorldCFrame.LookVector;
    end;

    local Position = p53.visual.Position;
    p53.phase = "flight";
    p53.flightStart = Position;
    p53.flightAge = 0;
    local v56 = v54 * EffectMath.Number(source, "ProjectileSpeed", 30);
    local Rotation = p53.visual.CFrame.Rotation;
    p53.flightVelocity = v56;
    p53.flightTurn = Rotation;
    local v57;

    if p53.path.Parent and p53.path.Parent.Parent then
        v57 = EffectMath.Origin(p53.path.Parent) or nil;
    else
        v57 = nil;
    end;

    p53.flightOrigin = v57;
end;

function u1.Update(p58, p59, p60, p61) -- Line: 152
    -- upvalues: u1 (copy), Driven (copy), EffectPath (copy), Get (copy), rayParams (copy), overlapParams (copy), ramping (copy), EffectMath (copy), follow (copy), flight (copy), EffectFlipbook (copy), playing (copy)
    local source = p58.source;
    local Kit = u1.Kit;
    local v62 = p61 or p59;
    local v63 = Driven.Scaling(source);
    local v64 = v63 or p58.spinScaled;
    p58.spinScaled = v63;

    if (p60 or p58.moved and not v64) and source.Parent then
        local path = p58.path;

        if p60 or not path then
            p58.path = EffectPath.New(source, Random.new(p58.pathSeed));

            if Get(source, "RaycastTarget") == true then
                EffectPath.RaycastTarget(p58.path, source, Random.new(p58.pathSeed + 1), (rayParams(source, p58.folder)));
            end;
        else
            p58.path = EffectPath.New(source, Random.new(p58.pathSeed), nil, path.Origin, path.Mirrored);
            EffectPath.Rebase(p58.path, path);
        end;

        local v65 = Get(source, "HitboxEnabled");

        if v65 == nil then
            v65 = false;
        end;

        local v66;

        if v65 == true then
            v66 = overlapParams(source, p58.path.Parent) or nil;
        else
            v66 = nil;
        end;

        p58.hitbox = v66;
    end;

    local v67 = Get(source, "SharedEnd");

    if v67 == nil then
        v67 = false;
    end;

    if v67 == true then
        EffectPath.FollowEnd(p58.path);
    end;

    p58.childClock = p58.realAge;
    local v68 = ramping(p58, source);
    local v69;

    if (p58.speed or 1) <= 1e-9 then
        v69 = not v68 and not p58.timeScaleRamping;
    else
        v69 = false;
    end;

    if p58.phase == "path" then
        local math_max_ret = math.max(1e-6, p58.motion);
        local math_clamp_ret = math.clamp(p58.age / math_max_ret, 0, 1);
        local v70 = EffectMath.Ease(Get(source, "Easing_Curve"), math_clamp_ret, source, "Easing");
        local Curve = p58.path.Curve;
        local v71 = Curve:At(v70);
        local CFrame_new_ret = CFrame.new(v71);
        local v72 = Get(source, "FacePath");

        if v72 == nil then
            v72 = false;
        end;

        if v72 == true then
            local v73 = Curve:At((math.clamp((p58.age + 0.016666666666666666) / math_max_ret, 0, 1)));
            CFrame_new_ret = v73 ~= v71 and CFrame.lookAt(v71, v73) or CFrame_new_ret * p58.facing.Rotation;
        end;

        p58.facing = CFrame_new_ret;
        local spinFrom = p58.spinFrom;

        if p58.spinFrom ~= p58.spinTo then
            spinFrom = EffectMath.Lerp(p58.spinFrom, p58.spinTo, EffectMath.Curve(source, "RotSpeed", math_clamp_ret, EffectMath.OUT_CUBIC));
        end;

        local v74 = p58.spinAxes * math.rad(spinFrom) * v62 * (p58.timeScale or 1);
        p58.turn = p58.turn * CFrame.fromOrientation(v74.X, v74.Y, v74.Z);
        Kit.Place(p58.visual, (follow(p58, CFrame_new_ret * p58.turn, p58.path.Origin)));

        if p58.lastPosition and v62 > 0 then
            p58.velocity = (v71 - p58.lastPosition) / v62;
        end;

        p58.lastPosition = v71;
        local v75;

        if p58.hitbox then
            local v76;
            v75, v76 = pcall(workspace.GetPartsInPart, workspace, p58.visual, p58.hitbox);

            if v75 then
                v75 = v76[1] ~= nil;
            end;
        else
            v75 = false;
        end;

        if v75 then
            if not p58.stopped then
                local CFrame2 = p58.visual.CFrame;
                p58.stopped = true;
                p58.finishCFrame = CFrame2;

                if p58.EmitFinish then
                    p58.EmitFinish(p58.visual.CFrame, p58.visual.Size, p58.visual);
                end;
            end;

            p58.phase = "hold";
            local CFrame2 = p58.visual.CFrame;
            local v77;

            if p58.path.Parent and p58.path.Parent.Parent then
                v77 = EffectMath.Origin(p58.path.Parent) or nil;
            else
                v77 = nil;
            end;

            p58.holdFrame = CFrame2;
            p58.holdOrigin = v77;
        elseif v69 then
            if p58.projectile then
                flight(p58);
            else
                if not p58.stopped then
                    local CFrame2 = p58.visual.CFrame;
                    p58.stopped = true;
                    p58.finishCFrame = CFrame2;

                    if p58.EmitFinish then
                        p58.EmitFinish(p58.visual.CFrame, p58.visual.Size, p58.visual);
                    end;
                end;

                p58.phase = "hold";
                local CFrame2 = p58.visual.CFrame;
                local v78;

                if p58.path.Parent and p58.path.Parent.Parent then
                    v78 = EffectMath.Origin(p58.path.Parent) or nil;
                else
                    v78 = nil;
                end;

                p58.holdFrame = CFrame2;
                p58.holdOrigin = v78;
            end;
        elseif p58.projectile and v70 * p58.motion >= p58.lifetime then
            if not p58.stopped then
                local CFrame2 = p58.visual.CFrame;
                p58.stopped = true;
                p58.finishCFrame = CFrame2;

                if p58.EmitFinish then
                    p58.EmitFinish(p58.visual.CFrame, p58.visual.Size, p58.visual);
                end;
            end;

            flight(p58);
        elseif math_clamp_ret >= 1 and not v68 then
            if p58.projectile then
                flight(p58);
            else
                if not p58.stopped then
                    local CFrame2 = p58.visual.CFrame;
                    p58.stopped = true;
                    p58.finishCFrame = CFrame2;

                    if p58.EmitFinish then
                        p58.EmitFinish(p58.visual.CFrame, p58.visual.Size, p58.visual);
                    end;
                end;

                p58.phase = "hold";
                local CFrame2 = p58.visual.CFrame;
                local v79;

                if p58.path.Parent and p58.path.Parent.Parent then
                    v79 = EffectMath.Origin(p58.path.Parent) or nil;
                else
                    v79 = nil;
                end;

                p58.holdFrame = CFrame2;
                p58.holdOrigin = v79;
            end;
        end;
    elseif p58.phase == "flight" then
        p58.flightAge = p58.flightAge + p59;
        local v80 = p58.flightStart + p58.flightVelocity * math.min(p58.flightAge, p58.lifetime);
        local v81 = Get(source, "SyncPosition");

        if v81 == nil then
            v81 = false;
        end;

        local v82;

        if v81 == true and (p58.flightOrigin and (p58.path.Parent and p58.path.Parent.Parent)) then
            v82 = EffectMath.Origin(p58.path.Parent) * p58.flightOrigin:ToObjectSpace(CFrame.new(v80));
        else
            v82 = CFrame.new(v80) * p58.flightTurn;
        end;

        Kit.Place(p58.visual, v82);
        local v83;

        if p58.hitbox then
            local v84;
            v83, v84 = pcall(workspace.GetPartsInPart, workspace, p58.visual, p58.hitbox);

            if v83 then
                v83 = v84[1] ~= nil;
            end;
        else
            v83 = false;
        end;

        if v83 or (p58.flightAge >= p58.lifetime or v69) then
            if not p58.stopped then
                local CFrame2 = p58.visual.CFrame;
                p58.stopped = true;
                p58.finishCFrame = CFrame2;

                if p58.EmitFinish then
                    p58.EmitFinish(p58.visual.CFrame, p58.visual.Size, p58.visual);
                end;
            end;

            p58.phase = "hold";
            local CFrame2 = p58.visual.CFrame;
            local v85;

            if p58.path.Parent and p58.path.Parent.Parent then
                v85 = EffectMath.Origin(p58.path.Parent) or nil;
            else
                v85 = nil;
            end;

            p58.holdFrame = CFrame2;
            p58.holdOrigin = v85;
        end;
    elseif p58.phase == "hold" and p58.holdOrigin then
        local v86 = Get(source, "SyncPosition");

        if v86 == nil then
            v86 = false;
        end;

        if v86 == true and (p58.path.Parent and p58.path.Parent.Parent) then
            Kit.Place(p58.visual, EffectMath.Origin(p58.path.Parent) * p58.holdOrigin:ToObjectSpace(p58.holdFrame));
        end;
    end;

    if Get(source, "Transparency_Start") ~= nil or Get(source, "Transparency_End") ~= nil then
        p58.visual.Transparency = EffectMath.Animated(source, "Transparency", p58.age, p58.motion, p58.template.Transparency, p58.seed);
    end;

    if Get(source, "Scale_Start") ~= nil or Get(source, "Scale_End") ~= nil then
        p58.visual.Size = EffectMath.Size(p58.template.Size * EffectMath.Animated(source, "Scale", p58.age, p58.motion, 1, p58.seed));
    end;

    EffectFlipbook.Apply(source, p58.visual, p58.age, p58.motion);
    local v87;

    if p58.phase == "hold" and p58.realAge >= Kit.Tail(p58) then
        v87 = not playing(p58);
    else
        v87 = false;
    end;

    p58.ready = v87;
end;

function u1.Remove(p88) -- Line: 224
end;

return u1;