-- ModuleScript: Popper
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/CameraModule/ZoomController/Popper

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local CurrentCamera = game.Workspace.CurrentCamera;
local math_min = math.min;
local math_tan = math.tan;
local math_rad = math.rad;

local function getTotalTransparency(p1) -- Line: 16
    return 1 - (1 - p1.Transparency) * (1 - p1.LocalTransparencyModifier);
end;

local u2 = nil;
local u3 = nil;

local function updateProjection() -- Line: 21
    -- upvalues: CurrentCamera (copy), math_rad (copy), u3 (ref), math_tan (copy), u2 (ref)
    local v4 = math_rad(CurrentCamera.FieldOfView);
    local ViewportSize = CurrentCamera.ViewportSize;
    local v5 = ViewportSize.X / ViewportSize.Y;
    u3 = math_tan(v4 / 2) * 2;
    u2 = v5 * u3;
end;

CurrentCamera:GetPropertyChangedSignal("FieldOfView"):Connect(updateProjection);
CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateProjection);
local v6 = math_rad(CurrentCamera.FieldOfView);
local ViewportSize = CurrentCamera.ViewportSize;
local v7 = ViewportSize.X / ViewportSize.Y;
u3 = math_tan(v6 / 2) * 2;
u2 = v7 * u3;
local NearPlaneZ = CurrentCamera.NearPlaneZ;
CurrentCamera:GetPropertyChangedSignal("NearPlaneZ"):Connect(function() -- Line: 36
    -- upvalues: NearPlaneZ (ref), CurrentCamera (copy)
    NearPlaneZ = CurrentCamera.NearPlaneZ;
end);
local u8 = {};
local u9 = {};

local function refreshIgnoreList() -- Line: 44
    -- upvalues: u8 (ref), u9 (copy)
    local v10 = 1;
    u8 = {};

    for _, v in pairs(u9) do
        u8[v10] = v;
        v10 = v10 + 1;
    end;
end;

local function playerAdded(u11) -- Line: 53
    -- upvalues: u9 (copy), u8 (ref)
    local function characterRemoving() -- Line: 58
        -- upvalues: u9 (ref), u11 (copy), u8 (ref)
        u9[u11] = nil;
        local v12 = 1;
        u8 = {};

        for _, v in pairs(u9) do
            u8[v12] = v;
            v12 = v12 + 1;
        end;
    end;

    u11.CharacterAdded:Connect(function(p13) -- Line: 54, Name: characterAdded
        -- upvalues: u9 (ref), u11 (copy), u8 (ref)
        u9[u11] = p13;
        local v14 = 1;
        u8 = {};

        for _, v in pairs(u9) do
            u8[v14] = v;
            v14 = v14 + 1;
        end;
    end);
    u11.CharacterRemoving:Connect(characterRemoving);

    if u11.Character then
        u9[u11] = u11.Character;
        local v15 = 1;
        u8 = {};

        for _, v in pairs(u9) do
            u8[v15] = v;
            v15 = v15 + 1;
        end;
    end;
end;

local function playerRemoving(p16) -- Line: 70
    -- upvalues: u9 (copy), u8 (ref)
    u9[p16] = nil;
    local v17 = 1;
    u8 = {};

    for _, v in pairs(u9) do
        u8[v17] = v;
        v17 = v17 + 1;
    end;
end;

Players.PlayerAdded:Connect(playerAdded);
Players.PlayerRemoving:Connect(playerRemoving);

for _, v in ipairs(Players:GetPlayers()) do
    playerAdded(v);
end;

local v18 = 1;
u8 = {};

for _, v in pairs(u9) do
    u8[v18] = v;
    v18 = v18 + 1;
end;

local u19 = nil;
local u20 = nil;

local function updateSubject() -- Line: 104
    -- upvalues: CurrentCamera (copy), u20 (ref)
    local CameraSubject = CurrentCamera.CameraSubject;

    if CameraSubject and CameraSubject:IsA("Humanoid") then
        u20 = CameraSubject.RootPart;

        return;
    end;

    if CameraSubject and CameraSubject:IsA("BasePart") then
        u20 = CameraSubject;

        return;
    end;

    u20 = nil;
end;

CurrentCamera:GetPropertyChangedSignal("CameraSubject"):Connect(updateSubject);
local CameraSubject = CurrentCamera.CameraSubject;

if CameraSubject and CameraSubject:IsA("Humanoid") then
    u20 = CameraSubject.RootPart;
elseif CameraSubject and CameraSubject:IsA("BasePart") then
    u20 = CameraSubject;
else
    u20 = nil;
end;

local u21 = 0;
local u22 = {};
local u23 = {};
local u24 = false;

local function istree(p25) -- Line: 122
    if p25:GetAttribute("IsTree") or string.find(p25.Name, "TreeRoot", 1, true) then
        return true;
    end;

    local Parent = p25.Parent;

    return Parent and (Parent:IsA("Model") and (Parent:FindFirstChild("TreeRoot") or Parent:FindFirstChild("breakedmodelTreeRoot"))) and true or false;
end;

local function restoretrees() -- Line: 128
    -- upvalues: u22 (copy)
    for i, v in pairs(u22) do
        i.LocalTransparencyModifier = v[1];
    end;

    table.clear(u22);
end;

local function canOcclude(p26) -- Line: 135
    -- upvalues: u19 (ref)
    if p26:GetAttribute("CameraWall") then
        return true;
    end;

    local v27;

    if 1 - (1 - p26.Transparency) * (1 - p26.LocalTransparencyModifier) < 0.25 then
        v27 = p26.CanCollide;

        if v27 then
            if p26.CollisionGroup == "nocol" or (p26.CollisionGroup == "untouchable" or (p26.CollisionGroup == "DestructionDebris" or (p26.CollisionGroup == "DestructionFresh" or p26.CollisionGroup == "DestructionDust"))) then
                v27 = false;
            else
                v27 = u19 ~= (p26:GetRootPart() or p26);
            end;
        end;
    else
        v27 = false;
    end;

    return v27;
end;

local u28 = {
    Vector2.new(0.4, 0),
    Vector2.new(-0.4, 0),
    Vector2.new(0, -0.4),
    Vector2.new(0, 0.4),
    Vector2.new(0, 0.2)
};
local u29 = 0;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.IgnoreWater = true;
RaycastParams_new_ret.RespectCanCollide = false;
local RaycastParams_new_ret2 = RaycastParams.new();
RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret2.IgnoreWater = true;
RaycastParams_new_ret2.RespectCanCollide = false;
local RaycastParams_new_ret3 = RaycastParams.new();
RaycastParams_new_ret3.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret3.IgnoreWater = true;
RaycastParams_new_ret3.RespectCanCollide = false;
local u30 = {};
local u31 = nil;
local u32 = {
    params = RaycastParams_new_ret,
    children = {}
};
local u33 = u32;
local u34 = 0;
local u35 = 0;
local u36 = false;
local u37 = {};
local RaycastParams_new_ret4 = RaycastParams.new();
RaycastParams_new_ret4.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret4.IgnoreWater = true;
RaycastParams_new_ret4.RespectCanCollide = false;
local u38 = {};
local u39 = nil;
local u40 = {};
local u41 = true;
local u42 = nil;

local function clearFilterCache() -- Line: 203
    -- upvalues: u32 (copy), u34 (ref), u36 (ref)
    table.clear(u32.children);
    u34 = 0;
    u36 = false;
end;

local function beginCollisionFrame() -- Line: 209
    -- upvalues: u29 (ref), u35 (ref), u38 (copy), u36 (ref), u32 (copy), u34 (ref), u31 (ref), u8 (ref), u30 (copy)
    u29 = 128;
    u35 = 0;
    table.clear(u38);

    if u36 then
        table.clear(u32.children);
        u34 = 0;
        u36 = false;
    end;

    if u31 ~= u8 then
        table.clear(u30);

        for _, v in ipairs(u8) do
            u30[#u30 + 1] = v;
        end;

        u31 = u8;
        u32.params.FilterDescendantsInstances = u30;
        table.clear(u32.children);
        u34 = 0;
        u36 = false;
    end;
end;

local function beginQuery() -- Line: 225
    -- upvalues: u33 (ref), u32 (copy), RaycastParams_new_ret (ref), u37 (copy)
    u33 = u32;
    RaycastParams_new_ret = u32.params;
    table.clear(u37);
end;

local function ignorePart(p43) -- Line: 231
    -- upvalues: u37 (copy), u33 (ref), RaycastParams_new_ret (ref), u34 (ref), u35 (ref), u30 (copy), u36 (ref), RaycastParams_new_ret4 (copy)
    u37[#u37 + 1] = p43;
    local v44 = u33 and u33.children[p43];

    if v44 then
        u33 = v44;
        RaycastParams_new_ret = v44.params;

        return;
    end;

    if not (u33 and (u34 < 32 and u35 < 2)) then
        if u34 >= 32 then
            u36 = true;
        end;

        if RaycastParams_new_ret == RaycastParams_new_ret4 then
            RaycastParams_new_ret4:AddToFilter(p43);
        else
            RaycastParams_new_ret4.FilterDescendantsInstances = u30;
            RaycastParams_new_ret4:AddToFilter(u37);
        end;

        u33 = nil;
        RaycastParams_new_ret = RaycastParams_new_ret4;

        return;
    end;

    local RaycastParams_new_ret5 = RaycastParams.new();
    RaycastParams_new_ret5.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret5.IgnoreWater = true;
    RaycastParams_new_ret5.RespectCanCollide = false;
    RaycastParams_new_ret5.FilterDescendantsInstances = u30;
    RaycastParams_new_ret5:AddToFilter(u37);
    local v45 = {
        params = RaycastParams_new_ret5,
        children = {}
    };
    u33.children[p43] = v45;
    u33 = v45;
    RaycastParams_new_ret = RaycastParams_new_ret5;
    u34 = u34 + 1;
    u35 = u35 + 1;
end;

local function cachedCanOcclude(p46) -- Line: 265
    -- upvalues: u38 (copy), istree (copy), u24 (ref), u23 (copy), canOcclude (copy)
    local v47 = u38[p46];

    if v47 == nil then
        if istree(p46) then
            v47 = false;

            if u24 then
                u23[p46] = true;
            end;
        else
            v47 = canOcclude(p46);
        end;

        u38[p46] = v47;
    end;

    return v47;
end;

local function cast(p48, p49, p50) -- Line: 280
    -- upvalues: u29 (ref)
    if p49.Magnitude <= 1e-6 then
        return nil, true;
    end;

    if u29 <= 0 then
        return nil, false;
    end;

    u29 = u29 - 1;

    return workspace:Raycast(p48, p49, p50), true;
end;

local function getCollisionPoint(p51, p52) -- Line: 291
    -- upvalues: u41 (ref), u42 (ref), u8 (ref), RaycastParams_new_ret3 (copy), u29 (ref)
    if u41 or u42 ~= u8 then
        RaycastParams_new_ret3.FilterDescendantsInstances = u8;
        u42 = u8;
        u41 = false;
    end;

    local v53 = p51;

    for i = 1, 64 do
        local v54 = RaycastParams_new_ret3;
        local v55, v56;

        if p52.Magnitude <= 1e-6 then
            v55 = true;
            v56 = nil;
        elseif u29 <= 0 then
            v55 = false;
            v56 = nil;
        else
            u29 = u29 - 1;
            v56 = workspace:Raycast(p51, p52, v54);
            v55 = true;
        end;

        if not v55 then
            return v53, true;
        end;

        if not v56 then
            return p51 + p52, false;
        end;

        v53 = v56.Position;

        if v56.Instance.CanCollide then
            return v53, true;
        end;

        RaycastParams_new_ret3:AddToFilter(v56.Instance);
        u41 = true;
        local _ = i;
    end;

    return v53, true;
end;

local function queryPoint(p57, p58, p59, p60) -- Line: 316
    -- upvalues: u33 (ref), u32 (copy), RaycastParams_new_ret (ref), u37 (copy), NearPlaneZ (ref), u29 (ref), u38 (copy), istree (copy), u24 (ref), u23 (copy), canOcclude (copy), u39 (ref), u40 (copy), RaycastParams_new_ret2 (copy), ignorePart (copy)
    debug.profilebegin("queryPoint");
    u33 = u32;
    RaycastParams_new_ret = u32.params;
    table.clear(u37);
    local v61 = p59 + NearPlaneZ;
    local v62 = p57 + p58 * v61;
    local v63 = p57;
    local v64 = (1 / 0);
    local v65 = (1 / 0);

    for i = 1, 64 do
        local v66 = v62 - p57;
        local v67 = RaycastParams_new_ret;
        local v68, v69;

        if v66.Magnitude <= 1e-6 then
            v68 = true;
            v69 = nil;
        elseif u29 <= 0 then
            v68 = false;
            v69 = nil;
        else
            u29 = u29 - 1;
            v69 = workspace:Raycast(p57, v66, v67);
            v68 = true;
        end;

        if not v68 then
            v65 = (p57 - v63).Magnitude;
            break;
        end;

        if not v69 then
            break;
        end;

        local Instance = v69.Instance;
        local Position = v69.Position;
        local Magnitude = (Position - v63).Magnitude;

        if i >= 64 then
            v65 = Magnitude;
            break;
        end;

        local v70 = u38[Instance];

        if v70 == nil then
            if istree(Instance) then
                v70 = false;

                if u24 then
                    u23[Instance] = true;
                end;
            else
                v70 = canOcclude(Instance);
            end;

            u38[Instance] = v70;
        end;

        if v70 then
            if u39 ~= Instance then
                u39 = Instance;
                u40[1] = Instance;
                RaycastParams_new_ret2.FilterDescendantsInstances = u40;
            end;

            local v71 = Position - v62;
            local v72 = RaycastParams_new_ret2;
            local v73, v74;

            if v71.Magnitude <= 1e-6 then
                v73 = true;
                v74 = nil;
            elseif u29 <= 0 then
                v73 = false;
                v74 = nil;
            else
                u29 = u29 - 1;
                v74 = workspace:Raycast(v62, v71, v72);
                v73 = true;
            end;

            if not (v73 and v74) then
                v65 = Magnitude;
                break;
            end;

            local v75;

            if p60 then
                local v76 = v62 - p60;
                local v77 = RaycastParams_new_ret2;
                local v78, v79;

                if v76.Magnitude <= 1e-6 then
                    v78 = true;
                    v79 = nil;
                elseif u29 <= 0 then
                    v78 = false;
                    v79 = nil;
                else
                    u29 = u29 - 1;
                    v79 = workspace:Raycast(p60, v76, v77);
                    v78 = true;
                end;

                if not v78 then
                    v65 = Magnitude;
                    break;
                end;

                v75 = v79 ~= nil;

                if not v75 then
                    local v80 = p60 - v62;
                    local v81 = RaycastParams_new_ret2;
                    local v82, v83;

                    if v80.Magnitude <= 1e-6 then
                        v82 = true;
                        v83 = nil;
                    elseif u29 <= 0 then
                        v82 = false;
                        v83 = nil;
                    else
                        u29 = u29 - 1;
                        v83 = workspace:Raycast(v62, v80, v81);
                        v82 = true;
                    end;

                    if not v82 then
                        v65 = Magnitude;
                        break;
                    end;

                    v75 = v83 ~= nil;
                end;
            else
                v75 = false;
            end;

            if v75 then
                v65 = Magnitude;
                break;
            end;

            if v61 >= v64 then
                Magnitude = v64;
            end;
        else
            Magnitude = v64;
        end;

        ignorePart(Instance);
        p57 = Position - p58 * 0.001;
        v64 = Magnitude;
        local _ = i;
    end;

    debug.profileend();

    return v64 - NearPlaneZ, v65 - NearPlaneZ;
end;

local function queryViewport(p84, p85) -- Line: 390
    -- upvalues: CurrentCamera (copy), u2 (ref), u3 (ref), NearPlaneZ (ref), queryPoint (copy)
    debug.profilebegin("queryViewport");
    local p = p84.p;
    local rightVector = p84.rightVector;
    local upVector = p84.upVector;
    local v86 = -p84.lookVector;
    local ViewportSize2 = CurrentCamera.ViewportSize;
    local v87 = (1 / 0);
    local v88 = (1 / 0);

    for i = 0, 1 do
        local v89 = rightVector * ((i - 0.5) * u2);
        local v90 = i;

        for i2 = 0, 1 do
            local v91, v92 = queryPoint(p + NearPlaneZ * (v89 + upVector * ((i2 - 0.5) * u3)), v86, p85, CurrentCamera:ViewportPointToRay(ViewportSize2.x * v90, ViewportSize2.y * i2).Origin);

            if v92 >= v88 then
                v92 = v88;
            end;

            local v93;

            if v91 < v87 then
                v93 = i2;
                v88 = v92;
                v87 = v91;
            else
                v93 = i2;
                v88 = v92;
            end;
        end;
    end;

    debug.profileend();

    return v87, v88;
end;

local function testPromotion(p94, p95, p96) -- Line: 431
    -- upvalues: getCollisionPoint (copy), math_min (copy), u29 (ref), queryPoint (copy), u28 (copy)
    debug.profilebegin("testPromotion");
    local p = p94.p;
    local rightVector = p94.rightVector;
    local upVector = p94.upVector;
    local v97 = -p94.lookVector;
    debug.profilebegin("extrapolate");
    local Magnitude = (getCollisionPoint(p, p96.posVelocity * 1.25) - p).Magnitude;
    local v98 = nil;
    local v99 = nil;

    for i = 0, math_min(1.25, p96.rotVelocity.magnitude + Magnitude / p96.posVelocity.magnitude), 0.0625 do
        if u29 <= 0 then
            debug.profileend();
            debug.profileend();

            return true;
        end;

        local v100 = p96.extrapolate(i);
        local p2 = v100.p;
        local v101 = -v100.lookVector;
        local v102;

        if p2 == v98 and v101 == v99 then
            v102 = i;
        else
            local v103, _ = queryPoint(p2, v101, p95);

            if u29 <= 0 then
                debug.profileend();
                debug.profileend();

                return true;
            end;

            if p95 <= v103 then
                debug.profileend();
                debug.profileend();

                return false;
            end;

            v99 = v101;
            v98 = p2;
            v102 = i;
        end;
    end;

    debug.profileend();
    debug.profilebegin("testOffsets");

    for _, v in ipairs(u28) do
        local v104 = getCollisionPoint(p, rightVector * v.x + upVector * v.y);
        local v105, _ = queryPoint(v104, (p + v97 * p95 - v104).Unit, p95);

        if u29 <= 0 then
            debug.profileend();
            debug.profileend();

            return true;
        end;

        if v105 == (1 / 0) then
            debug.profileend();
            debug.profileend();

            return false;
        end;
    end;

    debug.profileend();
    debug.profileend();

    return true;
end;

local function Popper(p106, p107, p108) -- Line: 507
    -- upvalues: beginCollisionFrame (copy), u19 (ref), u20 (ref), u24 (ref), queryViewport (copy), testPromotion (copy), u23 (copy), u22 (copy), u21 (ref)
    debug.profilebegin("popper");
    beginCollisionFrame();
    u19 = u20 and u20:GetRootPart() or u20;
    u24 = true;
    local v109, v110 = queryViewport(p106, p107);
    u24 = false;

    if v110 >= p107 then
        v110 = p107;
    end;

    if v109 < v110 then
        if not testPromotion(p106, p107, p108) then
            v109 = v110;
        end;
    else
        v109 = v110;
    end;

    local os_clock_ret = os.clock();

    if next(u23) or next(u22) then
        local v111 = math.min(os_clock_ret - u21, 0.1) * 8;

        for i in pairs(u23) do
            local v112 = u22[i];

            if v112 then
                v112[2] = os_clock_ret;
            else
                u22[i] = { i.LocalTransparencyModifier, os_clock_ret };
            end;
        end;

        table.clear(u23);

        for i, v in pairs(u22) do
            local v113;

            if os_clock_ret - v[2] < 0.15 then
                v113 = math.max(0.85, v[1]);
            else
                v113 = v[1];
            end;

            local LocalTransparencyModifier = i.LocalTransparencyModifier;

            if LocalTransparencyModifier < v113 then
                i.LocalTransparencyModifier = math.min(v113, LocalTransparencyModifier + v111);
            elseif v113 < LocalTransparencyModifier then
                i.LocalTransparencyModifier = math.max(v113, LocalTransparencyModifier - v111);
            elseif v113 == v[1] then
                u22[i] = nil;
            end;
        end;
    end;

    u21 = os_clock_ret;
    u19 = nil;
    debug.profileend();

    return v109;
end;

local task_spawn_ret = task.spawn(function() -- Line: 556
    -- upvalues: u21 (ref), u22 (copy), u32 (copy), u34 (ref), u36 (ref), u38 (copy), u37 (copy), u39 (ref), u40 (copy), RaycastParams_new_ret2 (copy), RaycastParams_new_ret4 (copy), RaycastParams_new_ret (ref), u33 (ref)
    while task.wait(0.5) do
        if os.clock() - u21 > 0.5 then
            for i, v in pairs(u22) do
                i.LocalTransparencyModifier = v[1];
            end;

            table.clear(u22);
            table.clear(u32.children);
            u34 = 0;
            u36 = false;
            table.clear(u38);
            table.clear(u37);
            u39 = nil;
            table.clear(u40);
            RaycastParams_new_ret2.FilterDescendantsInstances = u40;
            RaycastParams_new_ret4.FilterDescendantsInstances = {};
            RaycastParams_new_ret = u32.params;
            u33 = u32;
        end;
    end;
end);
script.Destroying:Connect(function() -- Line: 573
    -- upvalues: task_spawn_ret (copy), u22 (copy), u32 (copy), u34 (ref), u36 (ref), u30 (copy), u38 (copy), u37 (copy), u40 (copy), u39 (ref), RaycastParams_new_ret2 (copy), RaycastParams_new_ret4 (copy), RaycastParams_new_ret3 (copy), RaycastParams_new_ret (ref), u33 (ref)
    task.cancel(task_spawn_ret);

    for i, v in pairs(u22) do
        i.LocalTransparencyModifier = v[1];
    end;

    table.clear(u22);
    table.clear(u32.children);
    u34 = 0;
    u36 = false;
    table.clear(u30);
    table.clear(u38);
    table.clear(u37);
    table.clear(u40);
    u39 = nil;
    u32.params.FilterDescendantsInstances = u30;
    RaycastParams_new_ret2.FilterDescendantsInstances = u40;
    RaycastParams_new_ret4.FilterDescendantsInstances = u30;
    RaycastParams_new_ret3.FilterDescendantsInstances = u30;
    RaycastParams_new_ret = u32.params;
    u33 = u32;
end);

return Popper;