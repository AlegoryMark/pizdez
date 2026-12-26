-- ModuleScript: ImpactDisk
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Lightning/ImpactDisk

-- Decompiled with Potassium's decompiler.

local Fade = require(script.Parent.Parent.Container.Fade);
local Graph = require(script.Parent.Parent.Graph);
local Events = require(script.Parent.Parent.Events);
local u1 = {};
local Color3_new_ret = Color3.new(1, 1, 1);

local function buildRayFn(u2, p3) -- Line: 35
    -- upvalues: Events (copy)
    local u4 = Events.makeHitParams(p3);
    u4.RespectCanCollide = true;
    pcall(function() -- Line: 38
        -- upvalues: u4 (copy), u2 (copy)
        u4:AddToFilter(u2:GetFolder());
        u4:AddToFilter(u2:GetPoolFolder());
    end);

    function p3._diskRayFn(p5, p6) -- Line: 42
        -- upvalues: u4 (copy)
        return workspace:Raycast(p5, p6, u4);
    end;
end;

local function resolveSurface(p7, p8, p9) -- Line: 47
    if p7._endpointMode == "Seek" then
        local _seekHit = p7._seekHit;

        if _seekHit then
            return _seekHit.Normal, p9;
        end;

        return nil;
    end;

    local _diskRayPos = p7._diskRayPos;

    if _diskRayPos and (p9 - _diskRayPos).Magnitude < 0.5 then
        return p7._diskNormal, p7._diskHitPos;
    end;

    p7._diskRayPos = p9;
    local v10 = p9 - p8;
    local v11 = p7._seekRayFn or p7._diskRayFn;
    local v12 = v11 and (v10.Magnitude > 0.0001 and v11(p8, v10 * 1.05)) or nil;
    local v13;

    if v12 then
        v13 = v12.Normal or nil;
    else
        v13 = nil;
    end;

    p7._diskNormal = v13;
    p7._diskHitPos = v12 and v12.Position or nil;

    return p7._diskNormal, p7._diskHitPos;
end;

local function surfaceOf(p14) -- Line: 66
    return p14._impactDecal or p14._impactDisk;
end;

function u1.place(p15, p16, p17) -- Line: 70
    -- upvalues: resolveSurface (copy), u1 (copy)
    local _impactDisk = p15._impactDisk;

    if not (_impactDisk and (p16 and p17)) then
        return;
    end;

    local v18, v19 = resolveSurface(p15, p16, p17);

    if not v18 then
        if not p15._diskHidden then
            p15._diskHidden = true;
            (p15._impactDecal or p15._impactDisk).Transparency = 1;
        end;

        return;
    end;

    local v20 = v19 + v18 * (p15._diskOffset or 0.05);
    _impactDisk.CFrame = CFrame.lookAt(v20, v20 + v18) * CFrame.Angles(0, 1.5707963267948966, 0);

    if p15._diskHidden then
        p15._diskHidden = false;
        u1.write(p15, p15._diskLastT or 0);
    end;
end;

function u1.write(p21, p22) -- Line: 89
    -- upvalues: Graph (copy), Color3_new_ret (copy), Fade (copy)
    local _impactDisk = p21._impactDisk;

    if not _impactDisk then
        return;
    end;

    p21._diskLastT = p22;

    if p21._diskHidden then
        return;
    end;

    local Graphs = p21.Graphs;
    local Seeds = p21.Seeds;
    local v23 = Graphs.DiskSize and (Graph.QueryPointsWithTime(p22, Graphs.DiskSize, Seeds.DiskSize) or 2) or 2;
    local v24, v25;

    if p21._diskMode == "Manual" then
        v24 = Graphs.DiskTransparency and (Graph.QueryPointsWithTime(p22, Graphs.DiskTransparency, Seeds.DiskTransparency) or 0) or 0;
        v25 = Graphs.DiskBrightness and (Graph.QueryPointsWithTime(p22, Graphs.DiskBrightness, Seeds.DiskBrightness) or 1) or 1;
    else
        v24 = p21._curTrans or 0;
        v25 = p21._curBright or 1;
        local v26 = p21._diskThick0 or 0;
        v23 = v23 * (v26 > 0.0001 and ((p21._curThick or v26) / v26 or 1) or 1) * math.clamp(1 - v24, 0, 1);
    end;

    local math_max_ret = math.max(0.05, v23);
    local math_max_ret2 = math.max(0.05, v23);
    _impactDisk.Size = Vector3.new(0.05, math_max_ret, math_max_ret2);
    local v27 = Graphs.Color and Graph.QueryColorPointWithTime(p22, Graphs.Color) or (p21._diskBaseColor or Color3_new_ret);
    local _diskTipTint = p21._diskTipTint;
    local v28 = v27.R * v25;
    local v29 = v27.G * v25;
    local v30 = v27.B * v25;

    if _diskTipTint then
        v28 = v28 * _diskTipTint.R;
        v29 = v29 * _diskTipTint.G;
        v30 = v30 * _diskTipTint.B;
    end;

    local Color3_new_ret2 = Color3.new(math.min(v28, 1), math.min(v29, 1), (math.min(v30, 1)));
    local v31 = Fade.number(v24, Fade.of(p21._drive));
    local _impactDecal = p21._impactDecal;

    if _impactDecal then
        _impactDecal.Transparency = v31;
        _impactDecal.Color3 = Color3_new_ret2;

        return;
    end;

    _impactDisk.Transparency = v31;
    _impactDisk.Color = Color3_new_ret2;
end;

function u1.attach(p32, p33, u34) -- Line: 125
    -- upvalues: Color3_new_ret (copy), Graph (copy), buildRayFn (copy), u1 (copy)
    if not u34.DiskEnabled or p33._impactDisk then
        return;
    end;

    local VisualPart = p33.VisualPart;

    if not (VisualPart and VisualPart.Parent) then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "ImpactDisk";
    Part.Shape = Enum.PartType.Cylinder;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Massless = true;
    Part.CastShadow = false;
    Part.Locked = true;
    Part.Archivable = false;
    Part.Size = Vector3.new(0.05, 1, 1);
    local u35 = Color3_new_ret;
    pcall(function() -- Line: 142
        -- upvalues: Part (copy), u34 (copy), u35 (ref)
        Part.Material = u34.RenderTemplate.Material;
        u35 = u34.RenderTemplate.Color;
    end);
    local DiskTexture = u34.DiskTexture;

    if type(DiskTexture) == "string" and DiskTexture ~= "" then
        local Decal = Instance.new("Decal");
        Decal.Name = "Face";
        Decal.Face = Enum.NormalId.Right;
        Decal.Texture = DiskTexture;
        Decal.Parent = Part;
        Part.Transparency = 1;
        p33._impactDecal = Decal;
    end;

    if p33._matteCarried then
        Part.LocalTransparencyModifier = 1;

        if p33._impactDecal then
            p33._impactDecal.LocalTransparencyModifier = 1;
        end;
    end;

    p33._impactDisk = Part;
    p33._diskMode = u34.DiskMode or "Follow";
    p33._diskOffset = u34.DiskOffset or 0.05;
    p33._diskThick0 = p33._curThick or 0.15;
    p33._diskBaseColor = u35;
    local Gradient = p33.Graphs.Gradient;
    p33._diskTipTint = Gradient and Graph.QueryColorPointWithTime(1, Gradient) or nil;
    p33._diskHidden = false;
    p33._diskLastT = 0;
    p33._diskRayPos = nil;
    p33._diskNormal = nil;
    p33._diskHitPos = nil;
    p33.Graphs.DiskSize = u34.DiskSize;
    p33.Graphs.DiskTransparency = u34.DiskTransparency;
    p33.Graphs.DiskBrightness = u34.DiskBrightness;
    p33.Seeds.DiskSize = u34.DiskSize and (Graph.GenerateSeed(u34.DiskSize) or {}) or {};
    p33.Seeds.DiskTransparency = u34.DiskTransparency and (Graph.GenerateSeed(u34.DiskTransparency) or {}) or {};
    p33.Seeds.DiskBrightness = u34.DiskBrightness and Graph.GenerateSeed(u34.DiskBrightness) or {};

    if p33._endpointMode ~= "Seek" then
        buildRayFn(p32, p33);
    end;

    Part.Parent = VisualPart.Parent;
    u1.place(p33, p33._lastStartPos, p33._lastEndPos);
    u1.write(p33, 0);
end;

function u1.detach(p36) -- Line: 186
    local _impactDisk = p36._impactDisk;

    if _impactDisk then
        pcall(function() -- Line: 188
            -- upvalues: _impactDisk (copy)
            _impactDisk:Destroy();
        end);
    end;

    p36._impactDisk = nil;
    p36._impactDecal = nil;
    p36._diskRayFn = nil;
    p36._diskTipTint = nil;
end;

function u1.refresh(p37, p38, p39) -- Line: 195
    -- upvalues: u1 (copy)
    u1.detach(p38);
    u1.attach(p37, p38, p39);
end;

return u1;