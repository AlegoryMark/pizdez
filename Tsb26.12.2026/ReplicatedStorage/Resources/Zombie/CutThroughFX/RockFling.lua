-- ModuleScript: RockFling
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/RockFling

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local HttpService = game:GetService("HttpService");
local u1 = {
    TimeScale = 1
};
local FireCFrameChanged = Enum.BulkMoveMode.FireCFrameChanged;
local u2 = setmetatable({}, {
    __mode = "k"
});
local u3 = setmetatable({}, {
    __mode = "k"
});
local u4 = { Vector3.new(-1, -1, -1), Vector3.new(1, -1, -1), Vector3.new(-1, 1, -1), Vector3.new(1, 1, -1), Vector3.new(-1, -1, 1), Vector3.new(1, -1, 1), Vector3.new(-1, 1, 1), Vector3.new(1, 1, 1) };
local u5 = {
    Gravity = 196.2,
    Bounce = 0.3,
    Friction = 0.8,
    Life = 1,
    Shrink = 0.4,
    Chips = 8,
    Range = 40,
    Drag = 0,
    Falloff = 0,
    Speed = NumberRange.new(14, 22),
    Lift = NumberRange.new(42, 56),
    Spin = NumberRange.new(6, 12),
    ChipSize = NumberRange.new(0.35, 0.8)
};

local function Settings(p6) -- Line: 42
    -- upvalues: u5 (copy)
    local v7 = {};

    for i, v in u5 do
        local Attribute = script:GetAttribute(i);

        if type(p6) == "table" and p6[i] ~= nil then
            Attribute = p6[i];
        end;

        if typeof(v) == "NumberRange" and type(Attribute) == "number" then
            Attribute = NumberRange.new(Attribute);
        end;

        if typeof(Attribute) ~= typeof(v) then
            Attribute = v;
        end;

        v7[i] = Attribute;
    end;

    return v7;
end;

local function Pick(p8, p9) -- Line: 57
    return p8:NextNumber(p9.Min, p9.Max);
end;

local function Playing() -- Line: 61
    local shared_vfx = shared.vfx;
    local v10;

    if type(shared_vfx) == "table" then
        v10 = shared_vfx.getPlayingTimeScale;
    else
        v10 = false;
    end;

    if type(v10) == "function" then
        local success, result = pcall(v10);

        if success and type(result) == "number" then
            return math.max(result, 0);
        end;
    end;

    return 1;
end;

local function Origin(p11) -- Line: 74
    if typeof(p11) == "Vector3" then
        return p11, nil;
    end;

    if typeof(p11) ~= "Instance" then
        return nil, nil;
    end;

    if p11:IsA("Attachment") then
        return p11.WorldPosition, p11;
    end;

    for _, descendant in p11:GetDescendants() do
        if descendant:IsA("Attachment") and descendant:HasTag("Shockwave") then
            return descendant.WorldPosition, descendant;
        end;
    end;

    if p11:IsA("BasePart") then
        return p11.Position, nil;
    end;

    if p11:IsA("Model") then
        return p11:GetPivot().Position, nil;
    end;

    return nil, nil;
end;

local function Rocks(u12, u13) -- Line: 98
    local u14 = {};

    local function Scan(p15) -- Line: 100
        -- upvalues: u12 (copy), u13 (copy), u14 (copy)
        for _, descendant in p15:GetDescendants() do
            local v16 = descendant.Name == "VoidEmitterDebris";

            if v16 or descendant.Name == "RockFling" then
                for _, child in descendant:GetChildren() do
                    if child:IsA("BasePart") and (child.LocalTransparencyModifier < 0.5 and u13 >= (child.Position - u12).Magnitude) and not ((not v16 or child.Transparency >= 0.95) and (v16 or child.Name ~= "FlungRock")) then
                        table.insert(u14, child);
                    end;
                end;
            end;
        end;
    end;

    Scan(workspace:FindFirstChild("Thrown") or workspace.Terrain);

    if #u14 == 0 then
        Scan(workspace.Terrain);
    end;

    return u14;
end;

local function Filters(p17, p18) -- Line: 123
    local v19 = { p18, workspace:FindFirstChild("Thrown") or workspace.Terrain, workspace:FindFirstChild("Live") or workspace.Terrain };

    if p17 then
        for _, child in p17:GetChildren() do
            if child:IsA("ObjectValue") and (string.sub(child.Name, 1, 6) == "Filter" and child.Value) then
                table.insert(v19, child.Value);
            end;
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v19;
    RaycastParams_new_ret.RespectCanCollide = true;
    RaycastParams_new_ret.IgnoreWater = true;

    return RaycastParams_new_ret;
end;

local function Ground(p20, p21) -- Line: 140
    local v22 = workspace:Raycast(p20 + Vector3.new(0, 3, 0), Vector3.new(0, -80, 0), p21);

    return not v22 and (-1 / 0) or v22.Position.Y;
end;

local function Copy(p23, p24) -- Line: 146
    local Descendants = p23:GetDescendants();
    table.insert(Descendants, p23);
    local v25 = {};

    for _, v in Descendants do
        v25[v] = v.Archivable;
        v.Archivable = true;
    end;

    local v26 = p23:Clone();

    for i, v in v25 do
        i.Archivable = v;
    end;

    if not v26 then
        return nil;
    end;

    v26.Name = "FlungRock";
    v26.Archivable = false;
    v26.Anchored = true;
    v26.CanCollide = false;
    v26.CanQuery = false;
    v26.CanTouch = false;
    v26.LocalTransparencyModifier = 0;
    v26.Parent = p24;

    return v26;
end;

local function Hide(p27) -- Line: 172
    p27.LocalTransparencyModifier = 1;

    for _, descendant in p27:GetDescendants() do
        if descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 1;
        end;
    end;
end;

local function Body(p28, p29, p30, p31) -- Line: 182
    local Size = p28.Size;
    local v32 = {
        Age = 0,
        Still = 0,
        Topples = 0,
        Flip = false,
        Floor = (-1 / 0),
        Part = p28,
        Position = p28.Position,
        Rotation = p28.CFrame.Rotation,
        Velocity = p29,
        Spin = p30,
        Size = Size,
        Base = Size,
        Transparency = p28.Transparency
    };
    local v33 = 12 / math.max(Size.Y * Size.Y + Size.Z * Size.Z, 0.01);
    local v34 = 12 / math.max(Size.X * Size.X + Size.Z * Size.Z, 0.01);
    local v35 = 12 / math.max(Size.X * Size.X + Size.Y * Size.Y, 0.01);
    v32.Inverse = Vector3.new(v33, v34, v35);
    v32.Reach = Size.Magnitude / 2;
    v32.Slab = math.max(Size.X, Size.Y, Size.Z) >= math.min(Size.X, Size.Y, Size.Z) * 2;
    v32.Life = p31;
    v32.AnchorPosition = p28.Position;
    v32.AnchorRotation = p28.CFrame.Rotation;

    return v32;
end;

local function Half(p36, p37) -- Line: 211
    return (math.abs(p36.XVector.Y) * p37.X + math.abs(p36.YVector.Y) * p37.Y + math.abs(p36.ZVector.Y) * p37.Z) / 2;
end;

local function Thin(p38) -- Line: 215
    local Size = p38.Size;

    if Size.X <= Size.Y and Size.X <= Size.Z then
        return p38.Rotation.XVector, Size.X;
    end;

    if Size.Y <= Size.Z then
        return p38.Rotation.YVector, Size.Y;
    end;

    return p38.Rotation.ZVector, Size.Z;
end;

local function Standing(p39) -- Line: 225
    local Size = p39.Size;
    local v40;

    if Size.X <= Size.Y and Size.X <= Size.Z then
        local _ = p39.Rotation.XVector;
        v40 = Size.X;
    elseif Size.Y <= Size.Z then
        local _ = p39.Rotation.YVector;
        v40 = Size.Y;
    else
        local _ = p39.Rotation.ZVector;
        v40 = Size.Z;
    end;

    local Slab = p39.Slab;

    if Slab then
        local Rotation = p39.Rotation;
        local Size2 = p39.Size;
        Slab = (math.abs(Rotation.XVector.Y) * Size2.X + math.abs(Rotation.YVector.Y) * Size2.Y + math.abs(Rotation.ZVector.Y) * Size2.Z) / 2 * 2 > v40 * 1.5 + 0.1;
    end;

    return Slab;
end;

local function Motion(p41) -- Line: 230
    return p41.Velocity.Magnitude + p41.Spin.Magnitude * p41.Reach;
end;

local function Topple(p42, p43) -- Line: 234
    local Size = p42.Size;
    local v44;

    if Size.X <= Size.Y and Size.X <= Size.Z then
        v44 = p42.Rotation.XVector;
        local _ = Size.X;
    elseif Size.Y <= Size.Z then
        v44 = p42.Rotation.YVector;
        local _ = Size.Y;
    else
        v44 = p42.Rotation.ZVector;
        local _ = Size.Z;
    end;

    if v44.Y < 0 then
        v44 = -v44;
    end;

    local v45 = v44:Cross(Vector3.new(0, 1, 0));

    if v45.Magnitude < 0.001 then
        v45 = p43:NextUnitVector():Cross(Vector3.new(0, 1, 0));
    end;

    p42.Spin = v45.Unit * 3;
end;

local function Turn(p46, p47) -- Line: 246
    return p46.Rotation:VectorToWorldSpace(p46.Rotation:VectorToObjectSpace(p47) * p46.Inverse);
end;

local function Solve(p48, p49) -- Line: 250
    -- upvalues: u4 (copy)
    if p48.Position.Y - p48.Reach > p48.Floor then
        return false;
    end;

    local v50 = p48.Size / 2;
    p48.Flip = not p48.Flip;
    local v51 = 0;

    for i = 1, 2 do
        local _ = i;

        for i2 = 1, #u4 do
            local v52;

            if p48.Flip then
                v52 = i2;
            else
                v52 = #u4 + 1 - i2;
            end;

            local v53 = p48.Rotation:VectorToWorldSpace(u4[v52] * v50);
            local v54 = p48.Floor - (p48.Position.Y + v53.Y);
            local v55;

            if v54 <= 0 then
                v55 = i2;
            else
                v51 = math.max(v51, v54);
                local v56 = p48.Velocity + p48.Spin:Cross(v53);
                local Y = v56.Y;

                if Y >= 0 then
                    v55 = i2;
                else
                    local v57 = v53:Cross(Vector3.new(0, 1, 0));
                    local v58 = p48.Rotation:VectorToWorldSpace(p48.Rotation:VectorToObjectSpace(v57) * p48.Inverse);
                    local v59 = -(1 + (Y >= -4 and 0 or p49.Bounce)) * Y / (1 + (Vector3.new(0, 1, 0)):Dot(v58:Cross(v53)));
                    p48.Velocity = p48.Velocity + Vector3.new(0, 1, 0) * v59;
                    p48.Spin = p48.Spin + v58 * v59;
                    local Vector3_new_ret = Vector3.new(v56.X, 0, v56.Z);
                    local Magnitude = Vector3_new_ret.Magnitude;

                    if Magnitude > 0.0001 then
                        local v60 = Vector3_new_ret / Magnitude;
                        local v61 = v53:Cross(v60);
                        local v62 = p48.Rotation:VectorToWorldSpace(p48.Rotation:VectorToObjectSpace(v61) * p48.Inverse);
                        local v63 = Magnitude / (1 + v60:Dot(v62:Cross(v53)));
                        local math_min_ret = math.min(v63, p49.Friction * v59);
                        p48.Velocity = p48.Velocity - v60 * math_min_ret;
                        p48.Spin = p48.Spin - v62 * math_min_ret;
                        v55 = i2;
                    else
                        v55 = i2;
                    end;
                end;
            end;
        end;
    end;

    if v51 <= 0 then
        return false;
    end;

    p48.Position = p48.Position + Vector3.new(0, v51, 0);

    return true;
end;

local function Advance(p64, p65, p66) -- Line: 293
    -- upvalues: Solve (copy)
    p64.Velocity = p64.Velocity - Vector3.new(0, p65.Gravity * p66, 0);

    if p65.Drag > 0 then
        p64.Velocity = p64.Velocity * math.max(0, 1 - p65.Drag * p66);
    end;

    p64.Position = p64.Position + p64.Velocity * p66;
    local v67 = p64.Spin.Magnitude * p66;

    if v67 > 1e-6 then
        p64.Rotation = CFrame.fromAxisAngle(p64.Spin.Unit, v67) * p64.Rotation;
    end;

    if p64.Age < 0.08 and p64.Velocity.Y > 0 then
        return false;
    end;

    local v68 = Solve(p64, p65);

    if v68 then
        local v69;

        if p64.Velocity.Magnitude + p64.Spin.Magnitude * p64.Reach < 3 then
            local Size = p64.Size;
            local v70;

            if Size.X <= Size.Y and Size.X <= Size.Z then
                local _ = p64.Rotation.XVector;
                v70 = Size.X;
            elseif Size.Y <= Size.Z then
                local _ = p64.Rotation.YVector;
                v70 = Size.Y;
            else
                local _ = p64.Rotation.ZVector;
                v70 = Size.Z;
            end;

            local Slab = p64.Slab;

            if Slab then
                local Rotation = p64.Rotation;
                local Size2 = p64.Size;
                Slab = (math.abs(Rotation.XVector.Y) * Size2.X + math.abs(Rotation.YVector.Y) * Size2.Y + math.abs(Rotation.ZVector.Y) * Size2.Z) / 2 * 2 > v70 * 1.5 + 0.1;
            end;

            v69 = not Slab;
        else
            v69 = false;
        end;

        local v71 = 1 - math.min(1, (v69 and 6 or 1.5) * p66);
        p64.Velocity = Vector3.new(p64.Velocity.X * v71, p64.Velocity.Y, p64.Velocity.Z * v71);
        p64.Spin = p64.Spin * (1 - math.min(1, (v69 and 6 or 1.2) * p66));
    end;

    return v68;
end;

local function Toss(p72, u73, u74, p75, u76) -- Line: 316
    -- upvalues: u2 (copy), TweenService (copy), u3 (copy)
    local math_max_ret = math.max(u74.Gravity, 1);
    local math_sqrt_ret = math.sqrt(workspace.Gravity / math_max_ret);
    local u77 = #p72;

    local function finish(p78) -- Line: 320
        -- upvalues: u77 (ref), u2 (ref), u76 (copy), u73 (copy)
        u77 = u77 - 1;

        if p78.Parent and u2[p78] == u76 then
            p78:Destroy();
        end;

        if u77 <= 0 and (u73.Parent and #u73:GetChildren() == 0) then
            u73:Destroy();
        end;
    end;

    local function fade(p79) -- Line: 329
        -- upvalues: u2 (ref), u76 (copy), u77 (ref), u73 (copy), TweenService (ref), u74 (copy), u3 (ref)
        local Part = p79.Part;

        if not Part.Parent or u2[Part] ~= u76 then
            u77 = u77 - 1;

            if Part.Parent and u2[Part] == u76 then
                Part:Destroy();
            end;

            if u77 <= 0 and (u73.Parent and #u73:GetChildren() == 0) then
                u73:Destroy();
            end;

            return;
        end;

        local u80 = TweenService:Create(Part, TweenInfo.new(u74.Shrink, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = p79.Base * 0.02,
            Transparency = p79.Transparency + (1 - p79.Transparency) * 0.6
        });
        u3[Part] = u80;
        u80:Play();
        task.delay(u74.Shrink, function() -- Line: 341
            -- upvalues: u3 (ref), Part (copy), u80 (copy), u77 (ref), u2 (ref), u76 (ref), u73 (ref)
            if u3[Part] == u80 then
                u3[Part] = nil;
            end;

            local v81 = Part;
            u77 = u77 - 1;

            if v81.Parent and u2[v81] == u76 then
                v81:Destroy();
            end;

            if u77 <= 0 and (u73.Parent and #u73:GetChildren() == 0) then
                u73:Destroy();
            end;
        end);
    end;

    for _, v in p72 do
        local Part = v.Part;
        local Position = v.Position;
        local Velocity = v.Velocity;

        if u74.Drag > 0 then
            local v82 = -u74.Drag * math.max(Velocity.Y, 0) / math_max_ret;
            local math_exp_ret = math.exp(v82);
            Velocity = Vector3.new(Velocity.X * math_exp_ret, Velocity.Y, Velocity.Z * math_exp_ret);
        end;

        local u83 = (v.Base.X + v.Base.Y + v.Base.Z) / 6;

        local function timeTo(p84) -- Line: 356
            -- upvalues: Velocity (ref), math_max_ret (copy), Position (copy)
            local v85 = Velocity.Y * Velocity.Y + math_max_ret * 2 * (Position.Y - p84);

            if v85 >= 0 then
                return (Velocity.Y + math.sqrt(v85)) / math_max_ret;
            end;

            return nil;
        end;

        local v86 = workspace:Raycast(Position + Vector3.new(0, 3, 0), Vector3.new(0, -80, 0), p75);
        local u87 = not v86 and (-1 / 0) or v86.Position.Y;
        local v88;

        if u87 > (-1 / 0) then
            local v89 = Velocity.Y * Velocity.Y + math_max_ret * 2 * (Position.Y - (u87 + u83));

            if v89 >= 0 then
                v88 = (Velocity.Y + math.sqrt(v89)) / math_max_ret;
            else
                v88 = nil;
            end;
        else
            v88 = nil;
        end;

        if v88 then
            local v90 = Position + Vector3.new(Velocity.X, 0, Velocity.Z) * v88;
            local v91 = math.max(Position.Y, u87) + math.max(Velocity.Y, 0) ^ 2 / (math_max_ret * 2) + 3;
            local v92 = workspace:Raycast(Vector3.new(v90.X, v91, v90.Z), Vector3.new(0, u87 - v91 - 60, 0), p75);

            if v92 then
                u87 = v92.Position.Y;
                local v93 = Velocity.Y * Velocity.Y + math_max_ret * 2 * (Position.Y - (u87 + u83));
                local v94;

                if v93 >= 0 then
                    v94 = (Velocity.Y + math.sqrt(v93)) / math_max_ret;
                else
                    v94 = nil;
                end;

                v88 = v94 or v88;
            end;
        end;

        Part.Anchored = false;
        Part.AssemblyLinearVelocity = Velocity * math_sqrt_ret;
        Part.AssemblyAngularVelocity = v.Spin * math_sqrt_ret;
        local u95 = 0;

        local function land(p96) -- Line: 375
            -- upvalues: Part (copy), u2 (ref), u76 (copy), u77 (ref), u73 (copy), u95 (ref), u87 (ref), u83 (copy), u74 (copy), Velocity (ref), math_sqrt_ret (copy), v (copy), math_max_ret (copy), land (copy), fade (copy)
            if not Part.Parent or u2[Part] ~= u76 then
                local v97 = Part;
                u77 = u77 - 1;

                if v97.Parent and u2[v97] == u76 then
                    v97:Destroy();
                end;

                if u77 <= 0 and (u73.Parent and #u73:GetChildren() == 0) then
                    u73:Destroy();
                end;

                return;
            end;

            u95 = u95 + 1;
            Part.Anchored = true;
            Part.CFrame = CFrame.new(Part.Position.X, u87 + u83, Part.Position.Z) * Part.CFrame.Rotation;
            local v98 = -p96 * u74.Bounce;

            if u95 ~= 1 or v98 <= 6 then
                task.delay(v.Life, fade, v);

                return;
            end;

            local v99 = Vector3.new(Velocity.X, 0, Velocity.Z) * (1 - math.min(u74.Friction, 1) * 0.5);
            Part.Anchored = false;
            Part.AssemblyLinearVelocity = (v99 + Vector3.new(0, 1, 0) * v98) * math_sqrt_ret;
            Part.AssemblyAngularVelocity = v.Spin * 0.4 * math_sqrt_ret;
            task.delay(2 * v98 / math_max_ret / math_sqrt_ret, land, -v98);
        end;

        if v88 then
            task.delay(math.min(v88 / math_sqrt_ret, 4), land, Velocity.Y - math_max_ret * v88);
        else
            task.delay(4, fade, v);
        end;
    end;

    if u77 <= 0 then
        u73:Destroy();
    end;

    return #p72;
end;

local function Launch(p100, p101, p102, u103) -- Line: 407
    -- upvalues: HttpService (copy), Filters (copy), u2 (copy), u3 (copy), Copy (copy), Hide (copy), Body (copy), RunService (copy), Toss (copy), u1 (copy), Advance (copy), Topple (copy), FireCFrameChanged (copy)
    local Random_new_ret = Random.new();
    local u104 = HttpService:GenerateGUID(false);
    local Folder = Instance.new("Folder");
    Folder.Name = "RockFling";
    Folder.Archivable = false;
    Folder.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
    local u105 = Filters(p102, Folder);

    local function Own(p106) -- Line: 417
        -- upvalues: u104 (copy), u2 (ref), u3 (ref), Folder (copy)
        p106:SetAttribute("FlingOwner", u104);
        u2[p106] = u104;
        local v107 = u3[p106];

        if v107 then
            v107:Cancel();
            u3[p106] = nil;
        end;

        p106.Parent = Folder;
    end;

    local u108 = {};

    for _, v in p100 do
        local v109, v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121, v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133, v134, v135;

        if v.Name == "FlungRock" then
            local Attribute = v:GetAttribute("FlingSize");
            local Attribute2 = v:GetAttribute("FlingTransparency");

            if typeof(Attribute) == "Vector3" then
                v.Size = Attribute;
            end;

            if type(Attribute2) == "number" then
                v.Transparency = Attribute2;
                v109 = v;
            else
                v109 = v;
            end;

            v109:SetAttribute("FlingOwner", u104);
            u2[v109] = u104;
            v110 = u3[v109];

            if v110 then
                v110:Cancel();
                u3[v109] = nil;
            end;

            v109.Parent = Folder;
            v111 = v109.CFrame.Rotation;
            v112 = v109.Size;
            v113 = (math.abs(v111.XVector.Y) * v112.X + math.abs(v111.YVector.Y) * v112.Y + math.abs(v111.ZVector.Y) * v112.Z) / 2;
            v114 = workspace:Raycast(v109.Position + Vector3.new(0, v113 + 4, 0), Vector3.new(0, -(v113 * 2 + 8), 0), u105);

            if v114 and v109.Position.Y - v113 < v114.Position.Y then
                v109.CFrame = v109.CFrame + Vector3.new(0, v114.Position.Y - v109.Position.Y + v113 + 0.02, 0);
            end;

            v115 = (v109.Position - p101) * Vector3.new(1, 0, 1);
            v116 = u103.Falloff;
            v117 = v115.Magnitude / math.max(u103.Range, 1);
            v118 = 1 - v116 * math.clamp(v117, 0, 1);

            if v115.Magnitude < 0.05 then
                v119 = Random_new_ret:NextNumber(0, 6.283185307179586);
                v120 = math.cos(v119);
                v121 = math.sin(v119);
                v115 = Vector3.new(v120, 0, v121);
            end;

            v122 = CFrame.Angles;
            v123 = Random_new_ret:NextNumber(-15, 15);
            v124 = v122(0, math.rad(v123), 0):VectorToWorldSpace(v115.Unit);
            v125 = math.max(v109.Size.X, v109.Size.Y, v109.Size.Z);
            v126 = 2.5 / math.sqrt(v125);
            v127 = math.clamp(v126, 0.55, 1.15);
            v128 = u103.Speed;
            v129 = v124 * Random_new_ret:NextNumber(v128.Min, v128.Max) * v127;
            v130 = u103.Lift;
            v131 = (v129 + Vector3.new(0, 1, 0) * Random_new_ret:NextNumber(v130.Min, v130.Max) * math.sqrt(v127)) * v118;
            v132 = v124:Cross(Vector3.new(0, 1, 0)) + Random_new_ret:NextUnitVector() * 0.3;

            if v132.Magnitude > 0.001 then
                v133 = v132.Unit;
            else
                v133 = Random_new_ret:NextUnitVector();
            end;

            v134 = u103.Spin;
            v135 = Body(v109, v131, v133 * Random_new_ret:NextNumber(v134.Min, v134.Max) * v127, u103.Life + Random_new_ret:NextNumber(0, 0.3));
            table.insert(u108, v135);
        else
            v109 = Copy(v, Folder);

            if v109 then
                Hide(v);
                v109:SetAttribute("FlingSize", v109.Size);
                v109:SetAttribute("FlingTransparency", v109.Transparency);
                v109:SetAttribute("FlingOwner", u104);
                u2[v109] = u104;
                v110 = u3[v109];

                if v110 then
                    v110:Cancel();
                    u3[v109] = nil;
                end;

                v109.Parent = Folder;
                v111 = v109.CFrame.Rotation;
                v112 = v109.Size;
                v113 = (math.abs(v111.XVector.Y) * v112.X + math.abs(v111.YVector.Y) * v112.Y + math.abs(v111.ZVector.Y) * v112.Z) / 2;
                v114 = workspace:Raycast(v109.Position + Vector3.new(0, v113 + 4, 0), Vector3.new(0, -(v113 * 2 + 8), 0), u105);

                if v114 and v109.Position.Y - v113 < v114.Position.Y then
                    v109.CFrame = v109.CFrame + Vector3.new(0, v114.Position.Y - v109.Position.Y + v113 + 0.02, 0);
                end;

                v115 = (v109.Position - p101) * Vector3.new(1, 0, 1);
                v116 = u103.Falloff;
                v117 = v115.Magnitude / math.max(u103.Range, 1);
                v118 = 1 - v116 * math.clamp(v117, 0, 1);

                if v115.Magnitude < 0.05 then
                    v119 = Random_new_ret:NextNumber(0, 6.283185307179586);
                    v120 = math.cos(v119);
                    v121 = math.sin(v119);
                    v115 = Vector3.new(v120, 0, v121);
                end;

                v122 = CFrame.Angles;
                v123 = Random_new_ret:NextNumber(-15, 15);
                v124 = v122(0, math.rad(v123), 0):VectorToWorldSpace(v115.Unit);
                v125 = math.max(v109.Size.X, v109.Size.Y, v109.Size.Z);
                v126 = 2.5 / math.sqrt(v125);
                v127 = math.clamp(v126, 0.55, 1.15);
                v128 = u103.Speed;
                v129 = v124 * Random_new_ret:NextNumber(v128.Min, v128.Max) * v127;
                v130 = u103.Lift;
                v131 = (v129 + Vector3.new(0, 1, 0) * Random_new_ret:NextNumber(v130.Min, v130.Max) * math.sqrt(v127)) * v118;
                v132 = v124:Cross(Vector3.new(0, 1, 0)) + Random_new_ret:NextUnitVector() * 0.3;

                if v132.Magnitude > 0.001 then
                    v133 = v132.Unit;
                else
                    v133 = Random_new_ret:NextUnitVector();
                end;

                v134 = u103.Spin;
                v135 = Body(v109, v131, v133 * Random_new_ret:NextNumber(v134.Min, v134.Max) * v127, u103.Life + Random_new_ret:NextNumber(0, 0.3));
                table.insert(u108, v135);
            end;
        end;
    end;

    local math_floor_ret = math.floor(u103.Chips);

    for i = 1, math.max(math_floor_ret, 0) do
        local v136 = Copy(p100[Random_new_ret:NextInteger(1, #p100)], Folder);

        if not v136 then
            break;
        end;

        local ChipSize = u103.ChipSize;
        local v137 = Random_new_ret:NextNumber(ChipSize.Min, ChipSize.Max);
        local v138 = v137 * Random_new_ret:NextNumber(0.7, 1.3);
        local v139 = v137 * Random_new_ret:NextNumber(0.6, 1);
        local v140 = v137 * Random_new_ret:NextNumber(0.7, 1.3);
        v136.Size = Vector3.new(v138, v139, v140);
        v136:SetAttribute("FlingSize", v136.Size);
        v136:SetAttribute("FlingTransparency", v136.Transparency);
        v136:SetAttribute("FlingOwner", u104);
        u2[v136] = u104;
        local v141 = u3[v136];

        if v141 then
            v141:Cancel();
            u3[v136] = nil;
        end;

        v136.Parent = Folder;
        local v142 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local math_cos_ret = math.cos(v142);
        local math_sin_ret = math.sin(v142);
        local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
        v136.CFrame = CFrame.new(p101 + Vector3_new_ret * Random_new_ret:NextNumber(0, 1.5) + Vector3.new(0, 0.6, 0)) * CFrame.fromOrientation(Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793));
        local Speed = u103.Speed;
        local v143 = Vector3_new_ret * Random_new_ret:NextNumber(Speed.Min, Speed.Max) * Random_new_ret:NextNumber(0.55, 0.9);
        local Lift = u103.Lift;
        local v144 = Body(v136, v143 + Vector3.new(0, 1, 0) * Random_new_ret:NextNumber(Lift.Min, Lift.Max) * Random_new_ret:NextNumber(0.9, 1.15), Random_new_ret:NextUnitVector() * Random_new_ret:NextNumber(12, 22), Random_new_ret:NextNumber(0.3, 0.6));
        table.insert(u108, v144);
        local _ = i;
    end;

    if RunService:IsRunning() then
        return Toss(u108, Folder, u103, u105, u104);
    end;

    local u145 = nil;
    u145 = RunService.Heartbeat:Connect(function(p146) -- Line: 491
        -- upvalues: Folder (copy), u145 (ref), u1 (ref), u108 (copy), u2 (ref), u104 (copy), u105 (copy), Advance (ref), u103 (copy), Topple (ref), Random_new_ret (copy), FireCFrameChanged (ref)
        if not Folder.Parent then
            u145:Disconnect();

            return;
        end;

        local v147 = math.min(p146, 0.05) * u1.TimeScale;
        local shared_vfx = shared.vfx;
        local v148;

        if type(shared_vfx) == "table" then
            v148 = shared_vfx.getPlayingTimeScale;
        else
            v148 = false;
        end;

        local v149;

        if type(v148) == "function" then
            local success, result = pcall(v148);
            v149 = (not success or type(result) ~= "number") and 1 or math.max(result, 0);
        else
            v149 = 1;
        end;

        local v150 = v147 * v149;

        if v150 <= 0 then
            return;
        end;

        local math_ceil_ret = math.ceil(v150 / 0.008333333333333333);
        local math_clamp_ret = math.clamp(math_ceil_ret, 1, 4);
        local v151 = v150 / math_clamp_ret;
        local v152 = 0;
        local v153 = {};
        local v154 = {};

        for _, v in u108 do
            local Part = v.Part;

            if not v.Done then
                if Part.Parent and u2[Part] == u104 then
                    v152 = v152 + 1;
                    v.Age = v.Age + v150;
                    local v155, v156;

                    if v.Resting then
                        v155 = v;
                        v156 = false;
                    else
                        local Position = v.Position;
                        v.Skip = (v.Skip or 0) - 1;

                        if not (v.Seen and ((Position - v.Seen).Magnitude <= 0.25 or v.Skip > 0 and Position.Y - v.Reach - v.Floor >= 8)) then
                            local v157 = workspace:Raycast(Position + Vector3.new(0, 3, 0), Vector3.new(0, -80, 0), u105);
                            v.Floor = not v157 and (-1 / 0) or v157.Position.Y;
                            v.Seen = Position;
                            v.Skip = 4;
                        end;

                        v155 = v;
                        local v158 = false;

                        for i = 1, math_clamp_ret do
                            v158 = Advance(v155, u103, v151) or v158;
                            local _ = i;
                        end;

                        local v159 = v155.Position - Position;

                        if v159.Magnitude > 0.05 then
                            local v160 = workspace:Raycast(Position, v159, u105);

                            if v160 and v160.Normal.Y < 0.6 then
                                v155.Position = v160.Position + v160.Normal * math.min(v155.Reach, 2);
                                local v161 = v155.Velocity:Dot(v160.Normal);

                                if v161 < 0 then
                                    v155.Velocity = v155.Velocity - v160.Normal * v161 * (1 + u103.Bounce);
                                    v155.Spin = v155.Spin * 0.6;
                                end;
                            end;
                        end;

                        v155.Rotation = v155.Rotation:Orthonormalize();
                        v156 = true;
                        local _, v162 = v155.AnchorRotation:ToObjectSpace(v155.Rotation):ToAxisAngle();

                        if v158 and ((v155.Position - v155.AnchorPosition).Magnitude < 0.06 and math.abs(v162) < 0.04) then
                            v155.Still = v155.Still + v150;
                        else
                            v155.Still = 0;
                            v155.AnchorPosition = v155.Position;
                            v155.AnchorRotation = v155.Rotation;
                        end;

                        if v155.Still >= 0.25 and v155.Topples < 3 then
                            local Size = v155.Size;
                            local v163;

                            if Size.X <= Size.Y and Size.X <= Size.Z then
                                local _ = v155.Rotation.XVector;
                                v163 = Size.X;
                            elseif Size.Y <= Size.Z then
                                local _ = v155.Rotation.YVector;
                                v163 = Size.Y;
                            else
                                local _ = v155.Rotation.ZVector;
                                v163 = Size.Z;
                            end;

                            local Slab = v155.Slab;

                            if Slab then
                                local Rotation = v155.Rotation;
                                local Size2 = v155.Size;
                                Slab = (math.abs(Rotation.XVector.Y) * Size2.X + math.abs(Rotation.YVector.Y) * Size2.Y + math.abs(Rotation.ZVector.Y) * Size2.Z) / 2 * 2 > v163 * 1.5 + 0.1;
                            end;

                            if Slab then
                                v155.Topples = v155.Topples + 1;
                                v155.Still = 0;
                                Topple(v155, Random_new_ret);
                            elseif v155.Still >= 0.25 then
                                v155.Resting = true;
                                v155.RestAge = v155.Age;
                            end;
                        elseif v155.Still >= 0.25 then
                            v155.Resting = true;
                            v155.RestAge = v155.Age;
                        end;
                    end;

                    local v164 = 0;

                    if v155.Resting then
                        v164 = (v155.Age - v155.RestAge - v155.Life) / u103.Shrink;
                    elseif v155.Age >= 4 then
                        v164 = (v155.Age - 4) / u103.Shrink;
                    end;

                    if v164 >= 1 then
                        v155.Done = true;
                        Part:Destroy();
                    else
                        if v164 > 0 then
                            local v165 = v155.Base * math.max(1 - v164 * v164, 0.02);
                            Part.Size = v165;
                            v155.Size = v165;
                            Part.Transparency = v155.Transparency + (1 - v155.Transparency) * v164 * 0.6;

                            if v155.Resting and v155.Floor > (-1 / 0) then
                                local X = v155.Position.X;
                                local Rotation = v155.Rotation;
                                local v166 = v155.Floor + (math.abs(Rotation.XVector.Y) * v165.X + math.abs(Rotation.YVector.Y) * v165.Y + math.abs(Rotation.ZVector.Y) * v165.Z) / 2;
                                v155.Position = Vector3.new(X, v166, v155.Position.Z);
                                v156 = true;
                            else
                                v156 = true;
                            end;
                        end;

                        if v156 then
                            table.insert(v153, Part);
                            local v167 = CFrame.new(v155.Position) * v155.Rotation;
                            table.insert(v154, v167);
                        end;
                    end;
                else
                    v.Done = true;
                end;
            end;
        end;

        if #v153 > 0 and not pcall(workspace.BulkMoveTo, workspace, v153, v154, FireCFrameChanged) then
            for i, v in v153 do
                v.CFrame = v154[i];
            end;
        end;

        if v152 == 0 then
            u145:Disconnect();
            Folder:Destroy();
        end;
    end);

    return #u108;
end;

local u168 = {
    [Enum.Material.Grass] = true,
    [Enum.Material.LeafyGrass] = true
};
local u169 = { "WedgePart", "CornerWedgePart" };
local u170 = {
    Time = 1,
    Spawn = 0.6,
    Life = NumberRange.new(0.3, 0.5),
    Pebbles = 12,
    PebbleSize = NumberRange.new(0.5, 1.5),
    Flat = NumberRange.new(0.55, 0.85),
    Shards = 0.25,
    Slabs = 0.25,
    Facets = 2,
    Near = 2,
    Far = 6,
    Taper = 0,
    Rise = NumberRange.new(2.5, 4.5),
    Drift = NumberRange.new(2, 3.5),
    Settle = 3,
    Kick = NumberRange.new(7, 12),
    Spin = NumberRange.new(0.5, 1.2),
    Swirl = NumberRange.new(0.4, 0.9),
    Spread = NumberRange.new(0.3, 0.8),
    Shade = NumberRange.new(0.04, 0.18),
    Chips = 2,
    ChipSize = NumberRange.new(0.15, 0.35),
    ChipSpeed = NumberRange.new(5, 10),
    ChipLift = NumberRange.new(11, 17),
    ChipLife = NumberRange.new(0.3, 0.45),
    Dust = 2,
    DustTexture = "",
    DustSize = NumberRange.new(1.6, 3.6),
    DustLife = NumberRange.new(0.45, 0.8),
    Crumbs = 14,
    Speed = NumberRange.new(40, 70),
    Lift = NumberRange.new(15, 35),
    Gravity = 120,
    Tumble = NumberRange.new(8, 16),
    Gone = NumberRange.new(0.35, 0.6),
    TrailWidth = 1,
    TrailBoost = 3
};

local function Raise(p171) -- Line: 640
    -- upvalues: u170 (copy)
    local v172 = {};

    for i, v in u170 do
        local v173;

        if type(p171) == "table" then
            v173 = p171[i];
        else
            v173 = nil;
        end;

        if typeof(v) == "NumberRange" and type(v173) == "number" then
            v173 = NumberRange.new(v173);
        end;

        if typeof(v173) ~= typeof(v) then
            v173 = v;
        end;

        v172[i] = v173;
    end;

    return v172;
end;

local function Surface(p174, p175) -- Line: 652
    -- upvalues: u168 (copy)
    local v176 = workspace:Raycast(p174 + Vector3.new(0, 3, 0), Vector3.new(0, -80, 0), p175);

    if not v176 then
        return nil, nil;
    end;

    if not (u168[v176.Material] or v176.Instance:IsA("Terrain")) then
        return v176.Position.Y, v176.Instance.Color;
    end;

    local v177;

    if u168[v176.Material] then
        v177 = Enum.Material.Ground;
    else
        v177 = v176.Material;
    end;

    local success, result = pcall(workspace.Terrain.GetMaterialColor, workspace.Terrain, v177);
    local Y = v176.Position.Y;

    if success then
        return Y, result;
    end;

    return Y, nil;
end;

local function Piece(p178, p179, p180, p181, p182) -- Line: 664
    local Instance_new_ret = Instance.new(p178);
    Instance_new_ret.Name = "FlungRock";
    Instance_new_ret.Archivable = false;
    Instance_new_ret.Anchored = true;
    Instance_new_ret.CanCollide = false;
    Instance_new_ret.CanQuery = false;
    Instance_new_ret.CanTouch = false;
    Instance_new_ret.CastShadow = p181;
    Instance_new_ret.Material = Enum.Material.Slate;
    Instance_new_ret.Color = p180;
    Instance_new_ret.Size = p179;
    Instance_new_ret.Parent = p182;

    return Instance_new_ret;
end;

local function Emitter(p183, p184, p185, p186) -- Line: 680
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = p183.DustTexture;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.LightInfluence = 1;
    ParticleEmitter.Rotation = NumberRange.new(-180, 180);
    ParticleEmitter.RotSpeed = NumberRange.new(-40, 40);
    ParticleEmitter.Lifetime = p185;
    ParticleEmitter.Size = p184;
    ParticleEmitter.Color = ColorSequence.new(p186);

    return ParticleEmitter;
end;

function u1.Lift(p187, p188) -- Line: 693
    -- upvalues: Origin (copy), Raise (copy), Filters (copy), Surface (copy), Emitter (copy), u169 (copy), Pick (copy), RunService (copy), u1 (copy), FireCFrameChanged (copy)
    local u189, v190 = Origin(p187);
    local v191;

    if type(p188) == "table" then
        v191 = p188.Around;
    else
        v191 = nil;
    end;

    local v192 = {};

    for _, v in type(v191) ~= "table" and { v191 } or v191 do
        if typeof(v) == "Vector3" or typeof(v) == "Instance" and v:IsA("BasePart") then
            table.insert(v192, v);
        end;
    end;

    local function Where(p193) -- Line: 702
        if typeof(p193) == "Vector3" then
            return p193;
        end;

        if p193 and p193.Parent then
            return p193.Position;
        end;

        return nil;
    end;

    if v192[1] then
        local v194 = v192[1];

        if typeof(v194) ~= "Vector3" then
            if v194 and v194.Parent then
                v194 = v194.Position;
            else
                v194 = nil;
            end;
        end;

        u189 = v194 or u189;
    end;

    if not u189 then
        return 0;
    end;

    local u195 = Raise(p188);
    local u196;

    if type(p188) == "table" and (typeof(p188.Trail) == "Instance" and p188.Trail:IsA("Trail")) then
        u196 = p188.Trail;
    else
        u196 = nil;
    end;

    if u196 then
        local Archivable = u196.Archivable;
        u196.Archivable = true;
        u196 = u196:Clone();
        p188.Trail.Archivable = Archivable;
    end;

    if u196 and u195.TrailBoost ~= 1 then
        local v197 = {};

        for _, v in u196.Transparency.Keypoints do
            local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
            local Time = v.Time;
            local math_clamp_ret = math.clamp(1 - (1 - v.Value) * u195.TrailBoost, 0, 1);
            table.insert(v197, NumberSequenceKeypoint_new(Time, math_clamp_ret));
        end;

        u196.Transparency = NumberSequence.new(v197);
    end;

    local Random_new_ret = Random.new();
    local Folder = Instance.new("Folder");
    Folder.Name = "RockLift";
    Folder.Archivable = false;
    Folder.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
    local u198 = Filters(v190, Folder);

    for _, v in v192 do
        if typeof(v) == "Instance" and v.Parent then
            u198:AddToFilter(v.Parent);
        end;
    end;

    local _, v199 = Surface(u189, u198);
    local u200 = v199 or Color3.fromRGB(150, 148, 150);
    local u201, u202;

    if u195.DustTexture == "" then
        u201 = nil;
        u202 = nil;
    else
        u202 = Emitter(u195, NumberSequence.new(u195.DustSize.Min, u195.DustSize.Max), u195.DustLife, u200:Lerp(Color3.new(1, 1, 1), 0.2));
        u202.EmissionDirection = Enum.NormalId.Top;
        u202.SpreadAngle = Vector2.new(75, 75);
        u202.Speed = NumberRange.new(2, 6);
        u202.Drag = 4;
        u202.Acceleration = Vector3.new(0, 1.5, 0);
        u202.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.45), NumberSequenceKeypoint.new(1, 1) });
        u201 = Emitter(u195, NumberSequence.new(0.22, 0.06), NumberRange.new(0.35, 0.6), u200);
        u201.Rate = u195.Crumbs;
        u201.EmissionDirection = Enum.NormalId.Bottom;
        u201.SpreadAngle = Vector2.new(25, 25);
        u201.Speed = NumberRange.new(0, 1);
        u201.Acceleration = Vector3.new(0, -30, 0);
        u201.Transparency = NumberSequence.new(0.15, 1);
    end;

    local math_floor_ret = math.floor(u195.Pebbles);
    local math_max_ret = math.max(math_floor_ret, 0);
    local math_clamp_ret = math.clamp(u195.Taper, 0, 1);
    local v203 = u195.Time * math.clamp(u195.Spawn, 0, 1);
    local u204 = Random_new_ret:NextNumber() < 0.5 and -1 or 1;
    local u205 = {};
    local u206 = {};

    for i = 1, math_max_ret do
        local v207 = (i - Random_new_ret:NextNumber()) / math_max_ret;

        if math_clamp_ret > 0 then
            local math_max_ret2 = math.max(1 - math_clamp_ret * (2 - math_clamp_ret) * v207, 0);
            v207 = (1 - math.sqrt(math_max_ret2)) / math_clamp_ret;
        end;

        local v208 = {
            Start = v207 * v203
        };
        local v209;

        if #v192 > 0 then
            v209 = v192[(i - 1) % #v192 + 1];
        else
            v209 = nil;
        end;

        v208.Hub = v209;
        table.insert(u205, v208);
        local _ = i;
    end;

    local u210 = 0;

    local function Puff(p211, p212) -- Line: 775
        -- upvalues: u202 (ref), u195 (copy)
        if not u202 or p212 <= 0 then
            return;
        end;

        local Part = Instance.new("Part");
        Part.Name = "RockFlingPuff";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanTouch = false;
        Part.CanQuery = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.05, 0.05, 0.05);
        Part.CFrame = CFrame.new(p211);
        Part.Parent = workspace:FindFirstChild("Thrown") or workspace;
        local v213 = u202:Clone();
        v213.Parent = Part;
        v213:Emit(p212);
        task.delay(u195.DustLife.Max + 0.1, Part.Destroy, Part);
    end;

    local function Facet(p214) -- Line: 795
        -- upvalues: Random_new_ret (copy)
        local v215;

        if Random_new_ret:NextNumber() < 0.5 then
            v215 = Color3.new(0, 0, 0);
        else
            v215 = Color3.new(1, 1, 1);
        end;

        return p214:Lerp(v215, Random_new_ret:NextNumber(0.03, 0.09));
    end;

    local function Build(p216, p217) -- Line: 799
        -- upvalues: Random_new_ret (copy), u195 (copy), u169 (ref), Folder (copy), Facet (copy)
        local v218 = Random_new_ret:NextNumber();

        if v218 < u195.Shards then
            local v219 = p216 * Random_new_ret:NextNumber(1, 1.5);
            local v220 = p216 * Random_new_ret:NextNumber(0.45, 0.8);
            local v221 = p216 * Random_new_ret:NextNumber(0.5, 0.8);
            local Vector3_new_ret = Vector3.new(v219, v220, v221);
            local v222 = {};
            local v223 = {};
            local v224 = u169[Random_new_ret:NextInteger(1, #u169)];
            local Instance_new_ret = Instance.new(v224);
            Instance_new_ret.Name = "FlungRock";
            Instance_new_ret.Archivable = false;
            Instance_new_ret.Anchored = true;
            Instance_new_ret.CanCollide = false;
            Instance_new_ret.CanQuery = false;
            Instance_new_ret.CanTouch = false;
            Instance_new_ret.CastShadow = true;
            Instance_new_ret.Material = Enum.Material.Slate;
            Instance_new_ret.Color = p217;
            Instance_new_ret.Size = Vector3_new_ret;
            Instance_new_ret.Parent = Folder;
            v223.Part = Instance_new_ret;
            v223.Offset = CFrame.identity;
            v223.Size = Vector3_new_ret;
            v222[1] = v223;

            return v222;
        end;

        if v218 < u195.Shards + u195.Slabs then
            local v225 = p216 * Random_new_ret:NextNumber(0.9, 1.35);
            local v226 = p216 * Random_new_ret:NextNumber(0.25, 0.4);
            local v227 = p216 * Random_new_ret:NextNumber(0.8, 1.2);
            local Vector3_new_ret = Vector3.new(v225, v226, v227);
            local v228 = {};
            local v229 = {};
            local Part = Instance.new("Part");
            Part.Name = "FlungRock";
            Part.Archivable = false;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = true;
            Part.Material = Enum.Material.Slate;
            Part.Color = p217;
            Part.Size = Vector3_new_ret;
            Part.Parent = Folder;
            v229.Part = Part;
            v229.Offset = CFrame.identity;
            v229.Size = Vector3_new_ret;
            v228[1] = v229;

            return v228;
        end;

        local v230 = p216 * Random_new_ret:NextNumber(0.8, 1.1);
        local Flat = u195.Flat;
        local v231 = p216 * Random_new_ret:NextNumber(Flat.Min, Flat.Max);
        local v232 = p216 * Random_new_ret:NextNumber(0.8, 1.1);
        local Vector3_new_ret = Vector3.new(v230, v231, v232);
        local v233 = {};
        local v234 = {};
        local Part = Instance.new("Part");
        Part.Name = "FlungRock";
        Part.Archivable = false;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = true;
        Part.Material = Enum.Material.Slate;
        Part.Color = p217;
        Part.Size = Vector3_new_ret;
        Part.Parent = Folder;
        v234.Part = Part;
        v234.Offset = CFrame.identity;
        v234.Size = Vector3_new_ret;
        v233[1] = v234;
        local math_floor_ret2 = math.floor(u195.Facets);

        for i = 1, math.max(math_floor_ret2, 0) do
            local v235 = Random_new_ret:NextNumber(0.8, 0.95);
            local v236 = Random_new_ret:NextNumber(0.8, 0.95);
            local v237 = Vector3_new_ret * Vector3.new(v235, v236, Random_new_ret:NextNumber(0.8, 0.95));
            local CFrame_new = CFrame.new;
            local v238 = Random_new_ret:NextNumber(-0.08, 0.08);
            local v239 = Random_new_ret:NextNumber(-0.08, 0.08);
            local v240 = CFrame_new(Vector3_new_ret * Vector3.new(v238, v239, Random_new_ret:NextNumber(-0.08, 0.08))) * CFrame.fromOrientation(Random_new_ret:NextNumber(-0.55, 0.55), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-0.55, 0.55));
            local v241 = {};
            local v242 = Facet(p217);
            local Part2 = Instance.new("Part");
            Part2.Name = "FlungRock";
            Part2.Archivable = false;
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.CastShadow = true;
            Part2.Material = Enum.Material.Slate;
            Part2.Color = v242;
            Part2.Size = v237;
            Part2.Parent = Folder;
            v241.Part = Part2;
            v241.Offset = v240;
            v241.Size = v237;
            table.insert(v233, v241);
            local _ = i;
        end;

        return v233;
    end;

    local function Chip(p243, p244) -- Line: 820
        -- upvalues: Random_new_ret (copy), u195 (copy), u169 (ref), Facet (copy), Folder (copy), u206 (copy), u210 (ref)
        local ChipSize = u195.ChipSize;
        local v245 = Random_new_ret:NextNumber(ChipSize.Min, ChipSize.Max);
        local v246 = v245 * Random_new_ret:NextNumber(0.7, 1.3);
        local v247 = v245 * Random_new_ret:NextNumber(0.5, 0.9);
        local v248 = v245 * Random_new_ret:NextNumber(0.7, 1.3);
        local Vector3_new_ret = Vector3.new(v246, v247, v248);
        local v249 = Random_new_ret:NextNumber() < 0.5 and "Part" or u169[Random_new_ret:NextInteger(1, #u169)];
        local v250 = Facet(p244);
        local Instance_new_ret = Instance.new(v249);
        Instance_new_ret.Name = "FlungRock";
        Instance_new_ret.Archivable = false;
        Instance_new_ret.Anchored = true;
        Instance_new_ret.CanCollide = false;
        Instance_new_ret.CanQuery = false;
        Instance_new_ret.CanTouch = false;
        Instance_new_ret.CastShadow = false;
        Instance_new_ret.Material = Enum.Material.Slate;
        Instance_new_ret.Color = v250;
        Instance_new_ret.Size = Vector3_new_ret;
        Instance_new_ret.Parent = Folder;
        local CFrame_fromOrientation_ret = CFrame.fromOrientation(Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793));
        Instance_new_ret.CFrame = CFrame.new(p243) * CFrame_fromOrientation_ret;
        local v251 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local v252 = {
            Life = 0,
            Flown = 0,
            Pieces = {
                {
                    Part = Instance_new_ret,
                    Offset = CFrame.identity,
                    Size = Vector3_new_ret
                }
            },
            Born = u210
        };
        local math_cos_ret = math.cos(v251);
        local math_sin_ret = math.sin(v251);
        local Vector3_new_ret2 = Vector3.new(math_cos_ret, 0, math_sin_ret);
        local ChipSpeed = u195.ChipSpeed;
        local v253 = Vector3_new_ret2 * Random_new_ret:NextNumber(ChipSpeed.Min, ChipSpeed.Max);
        local ChipLift = u195.ChipLift;
        v252.Velocity = v253 + Vector3.new(0, 1, 0) * Random_new_ret:NextNumber(ChipLift.Min, ChipLift.Max);
        v252.Position = p243;
        v252.Rotation = CFrame_fromOrientation_ret;
        local v254 = Random_new_ret:NextUnitVector();
        local Tumble = u195.Tumble;
        v252.Turn = v254 * Random_new_ret:NextNumber(Tumble.Min, Tumble.Max);
        local ChipLife = u195.ChipLife;
        v252.Gone = Random_new_ret:NextNumber(ChipLife.Min, ChipLife.Max);
        table.insert(u206, v252);
    end;

    local function Spawn(p255) -- Line: 840
        -- upvalues: u189 (copy), Random_new_ret (copy), u195 (copy), Surface (ref), u198 (copy), u200 (ref), Pick (ref), Build (copy), u210 (ref), u204 (copy), u201 (ref), Puff (copy), Chip (copy)
        local Hub = p255.Hub;

        if typeof(Hub) ~= "Vector3" then
            if Hub and Hub.Parent then
                Hub = Hub.Position;
            else
                Hub = nil;
            end;
        end;

        local v256 = Hub or u189;
        local v257 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local v258 = Random_new_ret:NextNumber(u195.Near, (math.max(u195.Far, u195.Near)));
        local math_cos_ret = math.cos(v257);
        local math_sin_ret = math.sin(v257);
        local v259 = v256 + Vector3.new(math_cos_ret, 0, math_sin_ret) * v258;
        local v260, v261 = Surface(v259, u198);
        local v262 = v260 or v259.Y - 3;
        local v263 = (v261 or u200):Lerp(Color3.new(0, 0, 0), Pick(Random_new_ret, u195.Shade));
        local v264 = Build(u195.PebbleSize.Min + (u195.PebbleSize.Max - u195.PebbleSize.Min) * Random_new_ret:NextNumber() ^ 1.6, v263);
        local v265 = v264[1];
        p255.Pieces = v264;
        p255.Born = u210;
        local Life = u195.Life;
        p255.Life = Random_new_ret:NextNumber(Life.Min, Life.Max);
        p255.Ease = math.max(p255.Life, 0.05) / math.max(u195.Settle, 0.5);
        p255.Center = v256;
        p255.Angle = v257;
        p255.Radius = v258;
        local Swirl = u195.Swirl;
        p255.Swirl = Random_new_ret:NextNumber(Swirl.Min, Swirl.Max) * u204;
        local Spread = u195.Spread;
        p255.Spread = Random_new_ret:NextNumber(Spread.Min, Spread.Max);
        p255.Base = v262 - v265.Size.Y * 0.5;
        local Rise = u195.Rise;
        p255.Rise = Random_new_ret:NextNumber(Rise.Min, Rise.Max) + v265.Size.Y * 0.5;
        local Drift = u195.Drift;
        p255.Drift = Random_new_ret:NextNumber(Drift.Min, Drift.Max);
        local Kick = u195.Kick;
        p255.Kick = Random_new_ret:NextNumber(Kick.Min, Kick.Max);
        local Spin = u195.Spin;
        p255.Spin = Random_new_ret:NextNumber(Spin.Min, Spin.Max);
        p255.Axis = Random_new_ret:NextUnitVector();
        p255.Tilt = CFrame.fromOrientation(Random_new_ret:NextNumber(-0.4, 0.4), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-0.4, 0.4));
        p255.Frame = CFrame.new(v259.X, p255.Base, v259.Z) * p255.Tilt;

        for _, v in v264 do
            v.Part.CFrame = p255.Frame * v.Offset;
        end;

        if u201 and u195.Crumbs > 0 then
            local v266 = u201:Clone();
            v266.Color = ColorSequence.new(v263:Lerp(Color3.new(0, 0, 0), 0.15));
            v266.Parent = v265.Part;
            p255.Crumbs = v266;
        end;

        Puff(Vector3.new(v259.X, v262 + 0.2, v259.Z), u195.Dust);
        local math_floor_ret2 = math.floor(u195.Chips);

        for i = 1, math.max(math_floor_ret2, 0) do
            local v267 = v259.X + Random_new_ret:NextNumber(-0.3, 0.3);
            local v268 = v259.Z + Random_new_ret:NextNumber(-0.3, 0.3);
            Chip(Vector3.new(v267, v262 + 0.15, v268), v263:Lerp(Color3.new(0, 0, 0), 0.1));
            local _ = i;
        end;

        return true;
    end;

    local function Blast(p269) -- Line: 884
        -- upvalues: u189 (copy), Random_new_ret (copy), u195 (copy), u196 (ref)
        local v270 = p269.Pieces[1];
        local Hub = p269.Hub;

        if typeof(Hub) ~= "Vector3" then
            if Hub and Hub.Parent then
                Hub = Hub.Position;
            else
                Hub = nil;
            end;
        end;

        local v271 = (p269.Frame.Position - (Hub or (p269.Center or u189))) * Vector3.new(1, 0, 1);

        if v271.Magnitude < 0.05 then
            local v272 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local math_cos_ret = math.cos(v272);
            local math_sin_ret = math.sin(v272);
            v271 = Vector3.new(math_cos_ret, 0, math_sin_ret);
        end;

        local Speed = u195.Speed;
        local v273 = v271.Unit * Random_new_ret:NextNumber(Speed.Min, Speed.Max);
        local Lift = u195.Lift;
        p269.Velocity = v273 + Vector3.new(0, 1, 0) * Random_new_ret:NextNumber(Lift.Min, Lift.Max);
        p269.Position = p269.Frame.Position;
        p269.Rotation = p269.Frame.Rotation;
        local v274 = Random_new_ret:NextUnitVector();
        local Tumble = u195.Tumble;
        p269.Turn = v274 * Random_new_ret:NextNumber(Tumble.Min, Tumble.Max);
        local Gone = u195.Gone;
        p269.Gone = Random_new_ret:NextNumber(Gone.Min, Gone.Max);
        p269.Flown = 0;

        if p269.Crumbs then
            p269.Crumbs.Enabled = false;
        end;

        if u196 then
            local v275 = Vector3.new(1, 0, 0) * v270.Size.X * u195.TrailWidth * 0.5;
            local Attachment = Instance.new("Attachment");
            Attachment.Position = v275;
            Attachment.Parent = v270.Part;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Position = -v275;
            Attachment2.Parent = v270.Part;
            local v276 = u196:Clone();
            v276.Attachment0 = Attachment;
            v276.Attachment1 = Attachment2;
            v276.Enabled = true;
            v276.Parent = v270.Part;
            p269.Span = v275;
            p269.Ends = { Attachment, Attachment2 };
            p269.Trail = v276;
        end;
    end;

    local function Remove(p277) -- Line: 920
        p277.Done = true;

        for _, v in p277.Pieces do
            v.Part:Destroy();
        end;
    end;

    local u278 = nil;
    u278 = RunService.Heartbeat:Connect(function(p279) -- Line: 928
        -- upvalues: u1 (ref), u210 (ref), u205 (copy), u195 (copy), Folder (copy), Spawn (copy), Blast (copy), u206 (copy), FireCFrameChanged (ref), u278 (ref)
        local v280 = math.min(p279, 0.05) * u1.TimeScale;
        local shared_vfx = shared.vfx;
        local v281;

        if type(shared_vfx) == "table" then
            v281 = shared_vfx.getPlayingTimeScale;
        else
            v281 = false;
        end;

        local v282;

        if type(v281) == "function" then
            local success, result = pcall(v281);
            v282 = (not success or type(result) ~= "number") and 1 or math.max(result, 0);
        else
            v282 = 1;
        end;

        local v283 = v280 * v282;
        u210 = u210 + v283;
        local v284 = {};
        local v285 = {};
        local v286 = false;

        for _, v in u205 do
            if not v.Done then
                v286 = true;
                local v287, v288, v289, v290, v291, v292, v293, v294, v295, v296, v297, v298, v299, v300, v301;

                if v.Pieces then
                    if v.Pieces[1].Part.Parent then
                        if v.Velocity or (u210 >= u195.Time or u210 - v.Born >= v.Life) then
                            if not v.Velocity then
                                Blast(v);
                            end;

                            if v.Clear then
                                if u210 >= v.Clear then
                                    v.Done = true;

                                    for _, v2 in v.Pieces do
                                        v2.Part:Destroy();
                                    end;
                                end;
                            else
                                v.Flown = v.Flown + v283;

                                if v.Flown >= v.Gone then
                                    if v.Trail then
                                        v.Trail.Enabled = false;
                                        v287 = v;

                                        for _, v2 in v.Pieces do
                                            v2.Part.Transparency = 1;
                                        end;

                                        v287.Clear = u210 + v287.Trail.Lifetime;
                                    else
                                        v.Done = true;

                                        for _, v2 in v.Pieces do
                                            v2.Part:Destroy();
                                        end;
                                    end;
                                else
                                    v.Velocity = v.Velocity - Vector3.new(0, 1, 0) * u195.Gravity * v283;
                                    v.Position = v.Position + v.Velocity * v283;
                                    v.Rotation = CFrame.fromAxisAngle(v.Turn.Unit, v.Turn.Magnitude * v283) * v.Rotation;
                                    v288 = math.max(1 - (v.Flown / v.Gone) ^ 2, 0.02);
                                    v289 = CFrame.new(v.Position) * v.Rotation;
                                    v290 = v;

                                    for _, v2 in v.Pieces do
                                        v2.Part.Size = v2.Size * v288;
                                        table.insert(v284, v2.Part);
                                        v291 = v289 * CFrame.new(v2.Offset.Position * v288) * v2.Offset.Rotation;
                                        table.insert(v285, v291);
                                    end;

                                    if v290.Ends then
                                        v290.Ends[1].Position = v290.Span * v288;
                                        v290.Ends[2].Position = -v290.Span * v288;
                                    end;
                                end;
                            end;
                        else
                            v292 = u210 - v.Born;
                            v293 = 1 - math.exp(-v292 / v.Ease);
                            v294 = v.Angle + v.Swirl * v292;
                            v295 = v.Radius + v.Spread * v292;
                            v296 = v.Center.X + math.cos(v294) * v295;
                            v297 = v.Base + v.Rise * v293 + v.Drift * v292;
                            v298 = v.Center.Z + math.sin(v294) * v295;
                            v299 = Vector3.new(v296, v297, v298);
                            v300 = v.Spin * v292 + (v.Kick - v.Spin) * v.Ease * v293;
                            v.Frame = CFrame.new(v299) * CFrame.fromAxisAngle(v.Axis, v300) * v.Tilt;
                            v301 = v;

                            for _, v2 in v.Pieces do
                                table.insert(v284, v2.Part);
                                table.insert(v285, v301.Frame * v2.Offset);
                            end;
                        end;
                    else
                        v.Done = true;

                        for _, v2 in v.Pieces do
                            v2.Part:Destroy();
                        end;
                    end;
                elseif u210 >= v.Start then
                    if u210 >= u195.Time or not (Folder.Parent and Spawn(v)) then
                        v.Done = true;
                    elseif v.Pieces[1].Part.Parent then
                        if v.Velocity or (u210 >= u195.Time or u210 - v.Born >= v.Life) then
                            if not v.Velocity then
                                Blast(v);
                            end;

                            if v.Clear then
                                if u210 >= v.Clear then
                                    v.Done = true;

                                    for _, v2 in v.Pieces do
                                        v2.Part:Destroy();
                                    end;
                                end;
                            else
                                v.Flown = v.Flown + v283;

                                if v.Flown >= v.Gone then
                                    if v.Trail then
                                        v.Trail.Enabled = false;
                                        v287 = v;

                                        for _, v2 in v.Pieces do
                                            v2.Part.Transparency = 1;
                                        end;

                                        v287.Clear = u210 + v287.Trail.Lifetime;
                                    else
                                        v.Done = true;

                                        for _, v2 in v.Pieces do
                                            v2.Part:Destroy();
                                        end;
                                    end;
                                else
                                    v.Velocity = v.Velocity - Vector3.new(0, 1, 0) * u195.Gravity * v283;
                                    v.Position = v.Position + v.Velocity * v283;
                                    v.Rotation = CFrame.fromAxisAngle(v.Turn.Unit, v.Turn.Magnitude * v283) * v.Rotation;
                                    v288 = math.max(1 - (v.Flown / v.Gone) ^ 2, 0.02);
                                    v289 = CFrame.new(v.Position) * v.Rotation;
                                    v290 = v;

                                    for _, v2 in v.Pieces do
                                        v2.Part.Size = v2.Size * v288;
                                        table.insert(v284, v2.Part);
                                        v291 = v289 * CFrame.new(v2.Offset.Position * v288) * v2.Offset.Rotation;
                                        table.insert(v285, v291);
                                    end;

                                    if v290.Ends then
                                        v290.Ends[1].Position = v290.Span * v288;
                                        v290.Ends[2].Position = -v290.Span * v288;
                                    end;
                                end;
                            end;
                        else
                            v292 = u210 - v.Born;
                            v293 = 1 - math.exp(-v292 / v.Ease);
                            v294 = v.Angle + v.Swirl * v292;
                            v295 = v.Radius + v.Spread * v292;
                            v296 = v.Center.X + math.cos(v294) * v295;
                            v297 = v.Base + v.Rise * v293 + v.Drift * v292;
                            v298 = v.Center.Z + math.sin(v294) * v295;
                            v299 = Vector3.new(v296, v297, v298);
                            v300 = v.Spin * v292 + (v.Kick - v.Spin) * v.Ease * v293;
                            v.Frame = CFrame.new(v299) * CFrame.fromAxisAngle(v.Axis, v300) * v.Tilt;
                            v301 = v;

                            for _, v2 in v.Pieces do
                                table.insert(v284, v2.Part);
                                table.insert(v285, v301.Frame * v2.Offset);
                            end;
                        end;
                    else
                        v.Done = true;

                        for _, v2 in v.Pieces do
                            v2.Part:Destroy();
                        end;
                    end;
                end;
            end;
        end;

        if #u206 > 0 then
            v286 = true;

            for _, v in u206 do
                table.insert(u205, v);
            end;

            table.clear(u206);
        end;

        if #v284 > 0 and not pcall(workspace.BulkMoveTo, workspace, v284, v285, FireCFrameChanged) then
            for i, v in v284 do
                v.CFrame = v285[i];
            end;
        end;

        if not v286 then
            u278:Disconnect();
            Folder:Destroy();
        end;
    end);

    return math_max_ret;
end;

function u1.Fling(u302, p303) -- Line: 1024
    -- upvalues: Origin (copy), Settings (copy), Rocks (copy), Launch (copy)
    local u304, u305 = Origin(u302);

    if not u304 then
        warn("RockFling: nothing to fling from " .. tostring(u302));

        return 0;
    end;

    local u306 = Settings(p303);
    local v307 = Rocks(u304, u306.Range);

    if #v307 > 0 then
        return Launch(v307, u304, u305, u306);
    end;

    local shared_vfx = shared.vfx;

    if typeof(u302) == "Instance" and (type(shared_vfx) == "table" and type(shared_vfx.emit) == "function") then
        pcall(shared_vfx.emit, u302);
        task.delay(0.05, function() -- Line: 1038
            -- upvalues: Rocks (ref), u304 (copy), u306 (copy), Launch (ref), u305 (copy), u302 (copy)
            local v308 = Rocks(u304, u306.Range);

            if #v308 > 0 then
                Launch(v308, u304, u305, u306);

                return;
            end;

            warn("RockFling: no rocks found near " .. u302:GetFullName());
        end);
    end;

    return 0;
end;

return u1;