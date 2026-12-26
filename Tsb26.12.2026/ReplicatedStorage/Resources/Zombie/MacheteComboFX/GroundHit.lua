-- ModuleScript: GroundHit
-- Path: ReplicatedStorage/Resources/Zombie/MacheteComboFX/GroundHit

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");

return function(p1: userdata, u2: any, p3: string?, p4: table?) -- Line: 3, Name: GroundHit
    -- upvalues: TweenService (copy)
    local u5 = p4 and p4.VFX or script.Parent:FindFirstChild("VFX");
    local u6 = workspace:FindFirstChild("Thrown") or workspace.Terrain;

    if p4 then
        p4 = p4.Root;
    end;

    local v7;

    if p4 then
        v7 = p4.Parent;
    else
        v7 = p4;
    end;

    local v8 = { u5, u6, workspace.CurrentCamera };
    local Live = workspace:FindFirstChild("Live");

    if Live then
        table.insert(v8, Live);
    end;

    if v7 then
        table.insert(v8, v7);
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterDescendantsInstances = v8;
    RaycastParams_new_ret.RespectCanCollide = true;

    local function Cast(p9: vector, p10: vector) -- Line: 20
        -- upvalues: RaycastParams_new_ret (copy)
        for i = 1, 4 do
            local v11 = workspace:Raycast(p9, p10, RaycastParams_new_ret);

            if not (v11 and (v11.Instance ~= workspace.Terrain and v11.Instance.Transparency >= 0.95)) then
                return v11;
            end;

            RaycastParams_new_ret:AddToFilter(v11.Instance);
            local _ = i;
        end;

        return nil;
    end;

    local function Floor(p12: vector) -- Line: 30
        -- upvalues: Cast (copy)
        local v13 = Cast(p12 + Vector3.new(0, 8, 0), Vector3.new(0, -40, 0));

        if v13 then
            v13 = v13.Position;
        end;

        return v13;
    end;

    local function IsWall(p14: vector) -- Line: 34
        return math.abs(p14.Y) < 0.7;
    end;

    local function WallBetween(p15: vector, p16: vector) -- Line: 37
        -- upvalues: Cast (copy)
        local v17 = (p16 - p15) * Vector3.new(1, 0, 1);

        if v17.Magnitude < 0.05 then
            return nil;
        end;

        local v18 = Cast(p15 + Vector3.new(0, 1.2, 0), v17);

        if not v18 or math.abs(v18.Normal.Y) >= 0.7 then
            return nil;
        end;

        local v19 = Cast(p15 + Vector3.new(0, 4, 0), v17);

        if v19 and math.abs(v19.Normal.Y) < 0.7 then
            return v18;
        end;

        return nil;
    end;

    u5 = u5;
    local u20;

    if u5 then
        u20 = u5:FindFirstChild("Scorch");
    end;

    if u20 and not u20:IsA("BasePart") then
        u20 = nil;
    end;

    local function Setting(p21: string, p22: any) -- Line: 57
        -- upvalues: u20 (ref)
        local v23 = u20 and u20:GetAttribute(p21);

        if v23 == nil then
            return p22;
        end;

        return v23;
    end;

    local v24 = u20 and u20:GetAttribute("SweepTime");
    local math_max_ret = math.max(v24 == nil and 0.15 or v24, 0.03);
    local v25 = u20 and u20:GetAttribute("TrailRocks");
    local math_floor_ret = math.floor(v25 == nil and 0 or v25);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 6);
    local v26 = u20 and u20:GetAttribute("TrailRockSize");
    local u27 = v26 == nil and 0.6 or v26;
    local v28 = u20 and u20:GetAttribute("FloorRocks");
    local math_floor_ret2 = math.floor(v28 == nil and 0 or v28);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 8);
    local v29 = u20 and u20:GetAttribute("RingRocks");
    local math_floor_ret3 = math.floor(v29 == nil and 6 or v29);
    local math_clamp_ret3 = math.clamp(math_floor_ret3, 1, 16);
    local v30 = u20 and u20:GetAttribute("RingRadius");
    local u31 = v30 == nil and 1.2 or v30;
    local v32 = u20 and u20:GetAttribute("RingRockSize");
    local u33 = v32 == nil and 0.7 or v32;

    local function IsBurst(p34: userdata) -- Line: 71
        return p34:IsA("Folder") or p34:IsA("PVInstance");
    end;

    local function OnMark(p35: userdata) -- Line: 74
        -- upvalues: u20 (ref)
        local Parent = p35.Parent;

        while Parent and Parent ~= u20 do
            if Parent:IsA("Folder") or Parent:IsA("PVInstance") then
                return false;
            end;

            Parent = Parent.Parent;
        end;

        return true;
    end;

    local u36 = {};
    local u37 = {};

    if u20 then
        for _, child in u20:GetChildren() do
            if child.Name == "Path" and child:IsA("Folder") then
                u37 = child:GetChildren();
            elseif child:IsA("Folder") or child:IsA("PVInstance") then
                table.insert(u36, child);
            end;
        end;
    end;

    local function Burst(p38: table, u39: vector, p40: number, p41: number?) -- Line: 94
        -- upvalues: Cast (copy), u5 (copy), u6 (copy), u2 (copy)
        local CFrame_Angles_ret = CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0);

        for _, v in p38 do
            local v42 = v:Clone();

            local function Settle(p43: userdata) -- Line: 98
                -- upvalues: Cast (ref), u39 (copy), CFrame_Angles_ret (copy), Settle (copy)
                if not p43:IsA("PVInstance") then
                    for _, child in p43:GetChildren() do
                        Settle(child);
                    end;

                    return;
                end;

                local Pivot = p43:GetPivot();
                local v44 = Cast(Pivot.Position + Vector3.new(0, 8, 0), Vector3.new(0, -40, 0));

                if v44 then
                    v44 = v44.Position;
                end;

                local v45 = not v44 and 0.5 or math.clamp(Pivot.Y - v44.Y, 0, 6);
                p43:PivotTo(CFrame.new(u39 + Vector3.new(0, v45, 0)) * CFrame_Angles_ret * Pivot.Rotation);
            end;

            Settle(v42);

            for _, descendant in v42:GetDescendants() do
                if descendant:IsA("ObjectValue") and descendant.Name == "FilterScene" then
                    descendant.Value = u5;
                elseif (p40 ~= 1 or p41) and (descendant:IsA("Attachment") and descendant:GetAttribute("Velocity") ~= nil) then
                    local v46 = descendant;

                    for _, v2 in { "MinSize", "MaxSize", "MinRadius", "MaxRadius" } do
                        local Attribute = v46:GetAttribute(v2);

                        if typeof(Attribute) == "Vector3" then
                            v46:SetAttribute(v2, Attribute * p40);
                        end;
                    end;

                    local v47 = p41 and 0.15 or p40;

                    for _, v2 in p41 and { "Velocity" } or { "Velocity", "BreakVelocity" } do
                        local Attribute = v46:GetAttribute(v2);

                        if typeof(Attribute) == "NumberRange" then
                            v46:SetAttribute(v2, NumberRange.new(Attribute.Min * v47, Attribute.Max * v47));
                        end;
                    end;

                    if p41 then
                        v46:SetAttribute("EmitCount", 1);
                        v46:SetAttribute("BreakChance", 0);
                        v46:SetAttribute("Lifetime", NumberRange.new(p41 * 0.7, p41));
                    end;
                end;
            end;

            v42.Parent = u6;

            if u2 then
                u2.emit(v42);
            end;

            task.delay(6, v42.Destroy, v42);
        end;
    end;

    local function RockRing(p48: vector, p49: number) -- Line: 142
        -- upvalues: Cast (copy), math_clamp_ret3 (copy), u33 (copy), u31 (copy), u6 (copy), TweenService (ref)
        local v50 = Cast(p48 + Vector3.new(0, 4, 0), Vector3.new(0, -12, 0));

        if not v50 then
            return;
        end;

        local Material = v50.Material;
        local v51;

        if v50.Instance:IsA("Terrain") then
            v51 = v50.Instance:GetMaterialColor(v50.Material);
        else
            v51 = v50.Instance.Color;
        end;

        local v52 = math.random() * 3.141592653589793 * 2;

        for i = 1, math_clamp_ret3 do
            local v53 = v52 + i / math_clamp_ret3 * 3.141592653589793 * 2 + (math.random() - 0.5) * 0.6;
            local math_cos_ret = math.cos(v53);
            local math_sin_ret = math.sin(v53);
            local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
            local v54 = u33 * (0.75 + math.random() * 0.5);
            local Part = Instance.new("Part");
            Part.Name = "Rock";
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Material = Material;
            Part.Color = v51;
            local v55 = v54 * (0.9 + math.random() * 0.4);
            local v56 = v54 * (0.6 + math.random() * 0.4);
            local v57 = v54 * (0.9 + math.random() * 0.4);
            Part.Size = Vector3.new(v55, v56, v57);
            local v58 = v50.Position + Vector3_new_ret * u31 * (0.85 + math.random() * 0.3);
            local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
            local Unit = Vector3_new_ret:Cross(Vector3.new(0, 1, 0)).Unit;
            local v59 = 25 + math.random() * 15;
            local v60 = CFrame_fromAxisAngle(Unit, -math.rad(v59));
            local v61 = CFrame.new(v58) * v60 * CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0);
            local u62 = v61 - Vector3.new(0, Part.Size.Y, 0);
            Part.CFrame = u62;
            Part.Parent = u6;
            TweenService:Create(Part, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                CFrame = v61
            }):Play();
            task.delay(p49, function() -- Line: 170
                -- upvalues: Part (copy), TweenService (ref), u62 (copy)
                if not Part.Parent then
                    return;
                end;

                local v63 = TweenService:Create(Part, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    CFrame = u62
                });
                v63.Completed:Connect(function() -- Line: 175
                    -- upvalues: Part (ref)
                    Part:Destroy();
                end);
                v63:Play();
            end);
            local _ = i;
        end;
    end;

    local v64 = 0;

    if u20 then
        for _, descendant in u20:GetDescendants() do
            if descendant:IsA("Trail") then
                local Parent = descendant.Parent;
                local v65 = descendant;
                local v66;

                while true do
                    if not Parent or Parent == u20 then
                        v66 = true;
                        break;
                    end;

                    if Parent:IsA("Folder") or Parent:IsA("PVInstance") then
                        v66 = false;
                        break;
                    end;

                    Parent = Parent.Parent;
                end;

                if v66 and (v65.Attachment0 and v65.Attachment1) then
                    local v67 = 0;

                    for _, v in v65.WidthScale.Keypoints do
                        v67 = math.max(v67, v.Value);
                    end;

                    v64 = math.max(v64, (v65.Attachment0.WorldPosition - v65.Attachment1.WorldPosition).Magnitude * v67);
                end;
            end;
        end;
    end;

    local u68 = nil;

    local function DrawMark(u69: function, u70: number, u71: table?) -- Line: 195
        -- upvalues: math_max_ret (copy), math_clamp_ret (copy), math_clamp_ret2 (copy), u20 (ref), Cast (copy), WallBetween (copy), u68 (ref), u6 (copy), u36 (copy), Burst (copy), u27 (copy), u37 (ref), RockRing (copy), TweenService (ref)
        local v72 = u71 and u71.Time or math_max_ret;
        local v73 = u71 and u71.TrailRocks or math_clamp_ret;
        local v74 = u71 and u71.FloorRocks or math_clamp_ret2;
        local u75;

        if u71 then
            u75 = u71.Wall;
        else
            u75 = u71;
        end;

        if u71 then
            u71 = u71.Anchor;
        end;

        local u76 = u71 == nil;
        local u77 = u20:Clone();
        u77.Name = "ScorchMark";
        u77.Anchored = true;
        u77.CanCollide = false;
        u77.CanQuery = false;
        u77.CanTouch = false;
        local u78 = nil;
        local u79 = false;
        local u80 = nil;

        for _, child in u77:GetChildren() do
            if child:IsA("Folder") or child:IsA("PVInstance") then
                child:Destroy();
            end;
        end;

        local u81 = {};

        for _, descendant in u77:GetDescendants() do
            if descendant:IsA("Trail") then
                table.insert(u81, descendant);

                if not u76 then
                    descendant.Enabled = false;
                end;
            end;
        end;

        local function Place(p82: number) -- Line: 225
            -- upvalues: u79 (ref), u69 (copy), u75 (copy), Cast (ref), u77 (copy), u70 (copy), u80 (ref), u71 (copy), WallBetween (ref), u76 (ref), u81 (copy), u68 (ref), u78 (ref)
            if u79 then
                return;
            end;

            local v83, v84 = u69(p82);

            if u75 then
                local v85 = Cast(v83 + u75 * 3, -u75 * 6);
                local v86;

                if v85 and math.abs(v85.Normal.Y) < 0.7 then
                    v86 = v85.Normal;
                else
                    v86 = u75;
                end;

                local v87 = v84 - v86 * v84:Dot(v86);
                local v88;

                if v87.Magnitude > 0.01 then
                    v88 = v87.Unit;
                else
                    v88 = v86:Cross(Vector3.new(0, 1, 0)).Unit;
                end;

                if v85 then
                    v83 = v85.Position;
                end;

                u77.CFrame = CFrame.fromMatrix(v83 + v86 * u70, v88, v86);

                return;
            end;

            local v89 = Cast(v83 + Vector3.new(0, 8, 0), Vector3.new(0, -40, 0));

            if v89 then
                v89 = v89.Position;
            end;

            if v89 and (u80 == nil or math.abs(v89.Y - u80) < 3) then
                u80 = v89.Y;
            end;

            u80 = u80 or v83.Y;
            local Vector3_new_ret = Vector3.new(v83.X, u80, v83.Z);

            if u71 then
                local v90 = WallBetween(u71, Vector3_new_ret);

                if v90 and u76 then
                    u79 = true;

                    for _, v in u81 do
                        v.Enabled = false;
                    end;

                    u68(v90, v84, u80);

                    return;
                end;

                if not (v90 or u76) then
                    u76 = true;
                    u77.CFrame = CFrame.fromMatrix(Vector3_new_ret + Vector3.new(0, u70, 0), v84, Vector3.new(0, 1, 0));

                    for _, v in u81 do
                        v:Clear();
                        v.Enabled = true;
                    end;

                    local v91 = u78 and WallBetween(Vector3_new_ret, u78);

                    if v91 then
                        u68(v91, -v84, u80);
                    end;
                end;
            end;

            u77.CFrame = CFrame.fromMatrix(Vector3_new_ret + Vector3.new(0, u70, 0), v84, Vector3.new(0, 1, 0));
            u78 = Vector3_new_ret;
        end;

        Place(0);
        local u92 = 0;

        for _, v in u81 do
            u92 = math.max(u92, v.Lifetime);
        end;

        u77.Parent = u6;

        for _, v in u81 do
            v:Clear();
        end;

        local u93 = {};

        if #u36 > 0 then
            for i = 1, v73 do
                local v94 = {
                    Kind = "Pop",
                    At = (i - 0.7 + math.random() * 0.4) / v73
                };
                table.insert(u93, v94);
                local _ = i;
            end;
        end;

        for i = 1, v74 do
            local v95 = {
                Kind = "Floor",
                At = (i - 0.8 + math.random() * 0.6) / v74
            };
            table.insert(u93, v95);
            local _ = i;
        end;

        table.sort(u93, function(p96, p97) -- Line: 287
            return p96.At < p97.At;
        end);
        local u98 = 1;
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Changed:Connect(function(p99: number) -- Line: 292
            -- upvalues: Place (copy), u93 (copy), u98 (ref), u76 (ref), u79 (ref), u75 (copy), u77 (copy), u80 (ref), Burst (ref), u36 (ref), u27 (ref), u37 (ref), RockRing (ref), u92 (ref)
            Place(p99);

            while u93[u98] and u93[u98].At <= p99 do
                local v100 = u93[u98];
                u98 = u98 + 1;

                if u76 and not (u79 or u75) then
                    local Vector3_new_ret = Vector3.new(u77.Position.X, u80, u77.Position.Z);

                    if v100.Kind == "Pop" then
                        Burst(u36, Vector3_new_ret, u27);
                    elseif #u37 > 0 then
                        Burst(u37, Vector3_new_ret, 1);
                    else
                        RockRing(Vector3_new_ret, (math.max(u92, 0.5)));
                    end;
                end;
            end;
        end);
        TweenService:Create(NumberValue, TweenInfo.new(v72, Enum.EasingStyle.Linear), {
            Value = 1
        }):Play();
        task.delay(v72 + u92 + 0.1, function() -- Line: 310
            -- upvalues: NumberValue (copy), u77 (copy)
            NumberValue:Destroy();
            u77:Destroy();
        end);
    end;

    local v101 = u20 and u20:GetAttribute("WallLength");
    local math_max_ret2 = math.max(v101 == nil and 10 or v101, 1);

    local function WallMark(u102: vector, u103: vector, u104: number, p105: vector, p106: number?) -- Line: 316
        -- upvalues: DrawMark (copy)
        DrawMark(function(p107: number) -- Line: 317
            -- upvalues: u102 (copy), u103 (copy), u104 (copy)
            return u102 + u103 * (u104 * p107), u103;
        end, 0.06 + (p106 or 0), {
            TrailRocks = 0,
            FloorRocks = 0,
            Wall = p105
        });
    end;

    local u108 = 0;

    u68 = function(p109, p110: vector, p111: number) -- Line: 322
        -- upvalues: u108 (ref), math_max_ret2 (copy), DrawMark (copy)
        if u108 >= 2 then
            return;
        end;

        u108 = u108 + 1;
        local Normal = p109.Normal;
        local v112 = (p110 - Normal * p110:Dot(Normal)) * Vector3.new(1, 0, 1);
        local v113 = Vector3.new(0, 1, 0) - Normal * Normal.Y + (v112.Magnitude <= 0.01 and Vector3.new(0, 0, 0) or v112.Unit * 0.35);
        local Unit = (v113 - Normal * v113:Dot(Normal)).Unit;
        local Vector3_new_ret = Vector3.new(p109.Position.X, p111 + 0.25, p109.Position.Z);
        local u114 = math_max_ret2 * (0.6 + math.random() * 0.4);
        DrawMark(function(p115: number) -- Line: 317
            -- upvalues: Vector3_new_ret (copy), Unit (copy), u114 (copy)
            return Vector3_new_ret + Unit * (u114 * p115), Unit;
        end, 0.06, {
            TrailRocks = 0,
            FloorRocks = 0,
            Wall = Normal
        });
    end;

    if p3 ~= "X" then
        local UpVector = p1.CFrame.UpVector;

        if u20 then
            local v116;

            if p4 then
                v116 = p4.Position;
            else
                v116 = p1.Position;
            end;

            local v117 = v116 - UpVector * (v116 - p1.Position):Dot(UpVector);
            local v118 = UpVector:Cross(Vector3.new(0, 1, 0));
            local v119;

            if v118.Magnitude > 0.05 then
                v119 = v118.Unit;
            else
                v119 = UpVector:Cross(Vector3.new(1, 0, 0)).Unit;
            end;

            local Unit = UpVector:Cross(v119).Unit;
            local v120 = u20 and u20:GetAttribute("WallReach");
            local math_max_ret3 = math.max(v120 == nil and 12 or v120, 1);
            local v121 = nil;
            local v122 = nil;

            for i = 0, 15 do
                local v123 = i / 16 * 3.141592653589793 * 2;
                local v124 = (v119 * math.cos(v123) + Unit * math.sin(v123)) * math_max_ret3;
                local v125 = Cast(v117, v124);
                local v126 = v125 and math.abs(v125.Normal.Y) < 0.7 and Cast(v117 + Vector3.new(0, 2.5, 0), v124);
                local v127;

                if v126 and math.abs(v126.Normal.Y) < 0.7 then
                    local Magnitude = (v125.Position - v117).Magnitude;

                    if v121 and Magnitude >= v121 then
                        v127 = i;
                    else
                        v122 = v125;
                        v121 = Magnitude;
                        v127 = i;
                    end;
                else
                    v127 = i;
                end;
            end;

            if v122 then
                local Normal = v122.Normal;
                local v128 = Normal:Cross(UpVector);
                local u129;

                if v128.Magnitude > 0.05 then
                    u129 = v128.Unit;
                else
                    u129 = Normal:Cross(Vector3.new(0, 1, 0)).Unit;
                end;

                if math.random() < 0.5 then
                    u129 = -u129;
                end;

                local math_max_ret4 = math.max(math_max_ret3 * math_max_ret3 - v121 * v121, 0);
                local v130 = math.sqrt(math_max_ret4) * 2;
                local math_clamp_ret4 = math.clamp(v130, 3, math_max_ret2);
                local u131 = v122.Position - u129 * (math_clamp_ret4 / 2);
                DrawMark(function(p132: number) -- Line: 317
                    -- upvalues: u131 (copy), u129 (copy), math_clamp_ret4 (copy)
                    return u131 + u129 * (math_clamp_ret4 * p132), u129;
                end, 0.06, {
                    TrailRocks = 0,
                    FloorRocks = 0,
                    Wall = Normal
                });
                local v133 = u5.Spark:Clone();
                v133.Anchored = true;
                v133.CanCollide = false;
                v133.CanQuery = false;
                v133.CanTouch = false;
                v133.CFrame = CFrame.fromMatrix(v122.Position + Normal * (v133.Size.Y / 2), u129, Normal);
                v133.Parent = u6;

                if u2 then
                    u2.emit(v133);
                end;

                task.delay(2.5, v133.Destroy, v133);
                local v134 = Cast(v122.Position + Normal * 1.5 + Vector3.new(0, 8, 0), Vector3.new(0, -40, 0));

                if v134 then
                    v134 = v134.Position;
                end;

                if v134 and v122.Position.Y - v134.Y < 8 then
                    Burst(u36, v134, 0.7);
                end;
            end;
        end;

        local v135 = Cast(p1.Position + Vector3.new(0, 8, 0), Vector3.new(0, -40, 0));

        if v135 then
            v135 = v135.Position;
        end;

        if not v135 then
            return;
        end;

        local v136 = Vector3.new(0, -1, 0) + UpVector * UpVector.Y;

        if v136.Magnitude > 0.05 and v136.Unit.Y < -0.05 then
            local v137 = (p1.Position.Y - v135.Y) / -v136.Unit.Y;

            if v137 <= 12 then
                local v138 = Cast(p1.Position + v136.Unit * v137 + Vector3.new(0, 8, 0), Vector3.new(0, -40, 0));

                if v138 then
                    v138 = v138.Position;
                end;

                v135 = v138 or v135;
            end;
        end;

        if p4 and WallBetween(Vector3.new(p4.Position.X, v135.Y, p4.Position.Z), v135) then
            return;
        end;

        local CFrame_Angles_ret = CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0);
        local v139 = u5.Spark:Clone();
        v139.Anchored = true;
        v139.CanCollide = false;
        v139.CanQuery = false;
        v139.CanTouch = false;
        v139.CFrame = CFrame.new(v135 + Vector3.new(0, v139.Size.Y / 2, 0)) * CFrame_Angles_ret;

        for _, descendant in v139:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Acceleration = CFrame_Angles_ret:VectorToWorldSpace(descendant.Acceleration);
            end;
        end;

        v139.Parent = u6;

        if u2 then
            u2.emit(v139);
        end;

        task.delay(2.5, v139.Destroy, v139);

        if not u20 then
            return;
        end;

        Burst(u36, v135, 1);
        local v140 = u20 and u20:GetAttribute("Radius");
        local v141 = math.random() * 2 - 1;
        local v142 = u20 and u20:GetAttribute("RadiusRandom");
        local v143 = (v140 == nil and 15 or v140) * (1 + v141 * (v142 == nil and 0 or v142));
        local v144 = u20 and u20:GetAttribute("ArcDegrees");
        local math_clamp_ret4 = math.clamp(v144 == nil and 120 or v144, 1, 360);
        local math_rad_ret = math.rad(math_clamp_ret4);
        local v145 = u20 and u20:GetAttribute("Count");
        local math_floor_ret4 = math.floor(v145 == nil and 1 or v145);
        local math_clamp_ret5 = math.clamp(math_floor_ret4, 1, 8);
        local v146 = u20 and u20:GetAttribute("Gap");
        local v147 = v146 == nil and 1 or v146;
        local NumberRange_new_ret = NumberRange.new(1);
        local v148 = u20 and u20:GetAttribute("Size");

        if v148 == nil then
            v148 = NumberRange_new_ret;
        end;

        if typeof(v148) ~= "NumberRange" then
            v148 = NumberRange.new(1);
        end;

        local v149 = UpVector:Cross(Vector3.new(0, 1, 0));
        local u150;

        if v149.Magnitude > 0.05 then
            u150 = v149.Unit;
        else
            u150 = (p1.CFrame.RightVector * Vector3.new(1, 0, 1)).Unit;
        end;

        local v151 = (Vector3.new(0, 1, 0)):Cross(u150);
        local v152 = (p1.Position - v135) * Vector3.new(1, 0, 1);
        local v153 = v152:Dot(v151);

        if math.abs(v153) < 0.5 and p4 then
            v152 = (p4.Position - v135) * Vector3.new(1, 0, 1);
        end;

        local v154 = v152:Dot(v151);
        local v155;

        if math.abs(v154) >= 0.5 then
            v155 = math.sign(v154);
        else
            v155 = math.random() < 0.5 and 1 or -1;
        end;

        local u156 = v151 * v155;
        local u157 = v135 + u156 * v143;
        local v158 = {};

        for i = 1, math_clamp_ret5 do
            v158[i] = v143 * (v148.Min + math.random() * (v148.Max - v148.Min));
            local _ = i;
        end;

        table.sort(v158);

        for i = 2, math_clamp_ret5 do
            v158[i] = math.max(v158[i], v158[i - 1] + v64 + v147);
            local _ = i;
        end;

        for i, v in v158 do
            local u159 = (math.random() * 2 - 1) * math_rad_ret * 0.15;
            local u160 = math.random() < 0.5 and 1 or -1;
            DrawMark(function(p161: number) -- Line: 572
                -- upvalues: u159 (copy), math_rad_ret (copy), u160 (copy), u157 (copy), u150 (ref), u156 (ref), v (copy)
                local v162 = u159 + (p161 - 0.5) * math_rad_ret * u160;

                return u157 + (u150 * math.sin(v162) - u156 * math.cos(v162)) * v, (u150 * math.cos(v162) + u156 * math.sin(v162)) * u160;
            end, (i - 1) * 0.01, {
                Anchor = v135
            });
        end;

        return;
    end;

    if not u20 then
        return;
    end;

    local v163 = (not p4 and Vector3.new(0, 0, -1) or p4.CFrame.LookVector) * Vector3.new(1, 0, 1);
    local v164 = v163.Magnitude <= 0.05 and Vector3.new(0, 0, -1) or v163.Unit;
    local v165 = {};
    local v166 = {};

    for _, descendant in p1:GetDescendants() do
        if descendant:IsA("Beam") and (descendant.Attachment0 and descendant.Attachment1) then
            local v167 = descendant.Attachment0.WorldSecondaryAxis * Vector3.new(1, 0, 1);
            local v168 = descendant.Attachment1.WorldPosition - descendant.Attachment0.WorldPosition;

            if v167.Magnitude > 0.7 and (v168.Magnitude > 0.1 and math.abs(v168.Unit.Y) > 0.7) then
                local Unit = v167.Unit;
                local v169 = descendant;
                local v170 = nil;

                for _, v in v165 do
                    local v171 = v.Along:Dot(Unit);

                    if math.abs(v171) > 0.98 then
                        v170 = v;
                        break;
                    end;
                end;

                if not v170 then
                    v170 = {
                        Width = 0,
                        Along = Unit,
                        Points = {}
                    };
                    table.insert(v165, v170);
                end;

                table.insert(v170.Points, v169.Attachment0.WorldPosition);
                v170.Width = math.max(v170.Width, v169.Width0, v169.Width1);
            end;
        end;
    end;

    for _, v in v165 do
        if #v.Points >= 2 then
            local v172 = v;
            local v173 = Vector3.new(0, 0, 0);

            for _, v2 in v.Points do
                v173 = v173 + v2;
            end;

            local v174 = v173 / #v172.Points;
            local v175 = (1 / 0);
            local v176 = (-1 / 0);

            for _, v2 in v172.Points do
                local v177 = (v2 - v174):Dot(v172.Along);
                v175 = math.min(v175, v177);
                v176 = math.max(v176, v177);
            end;

            table.insert(v166, {
                Middle = v174 + v172.Along * ((v175 + v176) / 2),
                Along = v172.Along,
                Length = v176 - v175 + v172.Width
            });
        end;
    end;

    for _, v in #v166 ~= 0 and {} or p1:GetDescendants() do
        if v:IsA("BasePart") then
            local Size = v.Size;
            local X = Size.X;
            local RightVector = v.CFrame.RightVector;

            if X < Size.Y then
                X = Size.Y;
                RightVector = v.CFrame.UpVector;
            end;

            if X < Size.Z then
                X = Size.Z;
                RightVector = v.CFrame.LookVector;
            end;

            local v178 = RightVector * Vector3.new(1, 0, 1);

            if X >= 20 and ((Size.X + Size.Y + Size.Z - X) / 2 * 4 <= X and v178.Magnitude > 0.7) then
                table.insert(v166, {
                    Middle = v.Position,
                    Along = v178.Unit,
                    Length = X
                });
            end;
        end;
    end;

    if #v166 == 0 then
        local v179;

        if p4 then
            v179 = p4.Position;
        elseif p1:IsA("PVInstance") then
            v179 = p1:GetPivot().Position;
        else
            v179 = nil;
        end;

        if not v179 then
            return;
        end;

        for _, v in { 1, -1 } do
            local v180 = {
                Middle = v179,
                Along = CFrame.Angles(0, 0.7853981633974483 * v, 0):VectorToWorldSpace(v164)
            };
            local v181 = u20 and u20:GetAttribute("XLength");
            v180.Length = math.max(v181 == nil and 75 or v181, 2);
            table.insert(v166, v180);
        end;
    end;

    local v182 = Vector3.new(0, 0, 0);

    for _, v in v166 do
        v182 = v182 + v.Middle;
    end;

    local v183 = v182 / #v166;
    local v184 = Cast(v183 + Vector3.new(0, 8, 0), Vector3.new(0, -40, 0));
    Burst(u36, v184 and v184.Position or v183, 1);
    local v185 = u20 and u20:GetAttribute("XBend");
    local math_max_ret3 = math.max(v185 == nil and 0 or v185, 0);
    local v186 = u20 and u20:GetAttribute("XLines");
    local math_floor_ret4 = math.floor(v186 == nil and 2 or v186);
    local math_clamp_ret4 = math.clamp(math_floor_ret4, 1, 4);
    local v187 = u20 and u20:GetAttribute("XGap");
    local v188 = v64 + (v187 == nil and 3 or v187);
    local v189 = 0;

    for _, v in v166 do
        local u190;

        if v.Along:Dot(v164) < 0 then
            u190 = -v.Along;
        else
            u190 = v.Along;
        end;

        local u191 = (Vector3.new(0, 1, 0)):Cross(u190);

        if u191:Dot(v164) < 0 then
            u191 = -u191;
        end;

        local v192 = Cast(v.Middle + Vector3.new(0, 8, 0), Vector3.new(0, -40, 0));

        if v192 then
            v192 = v192.Position;
        end;

        local u193 = v192 or v.Middle;
        local Length = v.Length;
        local v194;

        if math_max_ret3 > 0.05 then
            v194 = (Length * Length / 4 + math_max_ret3 * math_max_ret3) / (math_max_ret3 * 2);
        else
            v194 = nil;
        end;

        local u195;

        if v194 then
            local math_min_ret = math.min(Length / 2 / v194, 1);
            u195 = math.asin(math_min_ret) * 2;
        else
            u195 = 0;
        end;

        local u196;

        if v194 then
            u196 = u193 - u191 * v194;
        else
            u196 = u193;
        end;

        for i = 1, math_clamp_ret4 do
            local u197 = (i - (math_clamp_ret4 + 1) / 2) * v188;
            local v198;

            if v194 then
                local u199 = v194 + u197;

                v198 = function(p200: number) -- Line: 439
                    -- upvalues: u195 (copy), u196 (copy), u191 (ref), u190 (copy), u199 (copy)
                    local v201 = (p200 - 0.5) * u195;

                    return u196 + (u191 * math.cos(v201) + u190 * math.sin(v201)) * u199, u190 * math.cos(v201) - u191 * math.sin(v201);
                end;
            else
                v198 = function(p202: number) -- Line: 445
                    -- upvalues: u193 (copy), u191 (ref), u197 (copy), u190 (copy), Length (copy)
                    return u193 + u191 * u197 + u190 * (Length * (p202 - 0.5)), u190;
                end;
            end;

            local v203 = u193 + u191 * u197;
            local v204 = {};
            local X = v203.X;
            local v205 = Cast(v203 + Vector3.new(0, 8, 0), Vector3.new(0, -40, 0));

            if v205 then
                v205 = v205.Position;
            end;

            v204.Anchor = Vector3.new(X, (v205 or v203).Y, v203.Z);
            DrawMark(v198, v189 * 0.01, v204);
            v189 = v189 + 1;
            local _ = i;
        end;
    end;
end;