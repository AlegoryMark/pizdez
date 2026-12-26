-- ModuleScript: MovieeRockDebri
-- Path: ReplicatedStorage/RaceGame/KartShared/MovieeRockDebri

-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local TweenService = game:GetService("TweenService");
local u1 = require("@self/MovieeRockMethods");
local RayParams = u1.RayParams;
local workspace_Effects = workspace.Effects;
local Random_new_ret = Random.new();
local u2 = {};

local function FetchGround(p3: vector, p4: number?) -- Line: 12
    -- upvalues: RayParams (copy)
    local v5 = workspace:Raycast(p3, Vector3.new(0, 1, 0) * -(p4 or 8), RayParams);

    if v5 then
        return {
            Position = v5.Position,
            Normal = v5.Normal,
            Color = v5.Instance.Color,
            Material = v5.Instance.Material,
            Raw = v5
        };
    end;
end;

local function Lerp(p6: number, p7: number, p8: number) -- Line: 25
    return p6 + (p7 - p6) * p8;
end;

function u2.Crater(p9: userdata, p10: userdata) -- Line: 29
    -- upvalues: u2 (copy)
    local v11 = {};

    for i, v in p10 do
        v11["Row " .. i] = u2.Create_Crater(v[1], v[2]);
        task.wait(p9.Delay or 0);
    end;

    return {
        ReturnCache = v11
    };
end;

function u2.Create_Crater(u12, u13) -- Line: 43
    -- upvalues: RayParams (copy), u1 (copy), TweenService (copy)
    local Count = u13.Count;
    local Distance = u13.Distance;
    local AngleNumber = u13.AngleNumber;
    local CollisionGroup = u13.CollisionGroup;
    local _ = u13.Size or Vector3.new(3, 3, 3);
    local Orientation = u13.Orientation;
    local u14 = u13.HeightOffset or 0;
    local u15 = u13.LifeTime or 5;
    local _ = u13.MeshType or "Default";
    local Smoke = u13.Smoke;
    local u16 = u13.Top or false;
    local v17 = u13.SmokeSize or nil;
    local _ = u13.SmokeLifetime or nil;
    local u18 = u13.Tween or {
        TweenUp = {
            Style = "Sine",
            Direction = "Out",
            Time = 0.01
        },
        TweenDown = {
            Style = "Sine",
            Direction = "In",
            Time = 1
        }
    };
    local u19 = 0;

    local function CreatePart(p20, p21) -- Line: 66
        -- upvalues: u13 (copy), RayParams (ref), u1 (ref), CollisionGroup (copy), u14 (copy), TweenService (ref), u18 (copy), u16 (copy), Smoke (copy), u15 (copy)
        local v22 = u13;
        local v23 = workspace:Raycast(p20.Position, p20.UpVector * -20, RayParams);

        if v23 then
            local u24 = u1.CreatePart(p20, v22);

            for _, v in u24.ReturnedRock do
                if CollisionGroup then
                    v.CollisionGroup = CollisionGroup;
                end;

                v.Anchored = true;
                v.CanCollide = false;
                v.CanTouch = false;
                v.CanQuery = false;
                v.Massless = true;
                v.CastShadow = false;
                v.CollisionGroup = "Visuals";

                if v.Name == "Main" then
                    v.Position = v23.Position + Vector3.new(0, u14, 0) + Vector3.new(0, -v.Size.Y * 2, 0);
                    TweenService:Create(v, TweenInfo.new(u18.TweenUp.Time, Enum.EasingStyle[u18.TweenUp.Style], Enum.EasingDirection[u18.TweenUp.Direction]), {
                        Position = v.Position + Vector3.new(0, v.Size.Y * 2, 0)
                    }):Play();
                else
                    local v25 = v.Size.Y * 4;
                    v.Position = v23.Position + Vector3.new(0, u14, 0);
                    v.CFrame = v.CFrame * CFrame.new(0, v25 / 2 - v.Size.Y / 2.1, 0);
                    v.Position = v.Position + Vector3.new(0, -v.Size.Y * 2, 0);
                    TweenService:Create(v, TweenInfo.new(u18.TweenUp.Time, Enum.EasingStyle[u18.TweenUp.Style], Enum.EasingDirection[u18.TweenUp.Direction]), {
                        Position = v.Position + Vector3.new(0, v.Size.Y * 2, 0)
                    }):Play();
                end;

                if u16 then
                    if v.Name == "Main" then
                        local v26 = v23.Instance.CFrame * CFrame.new(0, -v23.Instance.Size / 2, 0);
                        local v27 = workspace:Raycast(v26.Position, v26.UpVector * -100, RayParams);

                        if v27 then
                            if u1.AllowedMateirals(v27.Instance.Material) then
                                v.Material = v27.Instance.Material;
                                v.MaterialVariant = v27.Instance.MaterialVariant;
                                v.Color = v27.Instance.Color;
                            end;
                        else
                            v.Material = Enum.Material.Slate;
                            v.Color = Color3.fromRGB(70, 70, 71);
                        end;
                    elseif v.Name == "Top" then
                        if Smoke then
                            u1.PlaceSmoke({
                                Part = v,
                                LifeTime = u13.LifeTime
                            });
                        end;

                        v.Material = v23.Instance.Material;
                        v.MaterialVariant = v23.Instance.MaterialVariant;
                        v.Color = v23.Instance.Color;
                    end;
                else
                    if Smoke then
                        u1.PlaceSmoke({
                            Part = v,
                            LifeTime = u13.LifeTime
                        });
                    end;

                    v.Material = v23.Instance.Material;
                    local v28;

                    if u13.Shade then
                        v28 = v23.Instance.Color:Lerp(u13.Shade.Color, u13.Shade.Share);
                    else
                        v28 = v23.Instance.Color;
                    end;

                    v.Color = v28;
                    v.Transparency = v23.Instance.Transparency;
                    v.MaterialVariant = v23.Instance.MaterialVariant;
                end;

                local v29 = u13.DespawnTick == nil and u15 or u15 + Random.new():NextInteger(u15 / u15, u15 / 1);
                local u30 = false;

                local function Sink() -- Line: 145
                    -- upvalues: u30 (ref), TweenService (ref), v (copy), u18 (ref), u24 (copy)
                    if u30 then
                        return;
                    end;

                    u30 = true;
                    TweenService:Create(v, TweenInfo.new(u18.TweenDown.Time, Enum.EasingStyle[u18.TweenDown.Style], Enum.EasingDirection[u18.TweenDown.Direction]), {
                        Position = v.Position + Vector3.new(0, -v.Size.Y * 2, 0)
                    }):Play();
                    task.delay(u18.TweenDown.Time, function() -- Line: 150
                        -- upvalues: u24 (ref)
                        u24.ReturnedToCache();
                    end);
                end;

                task.delay(v29, Sink);

                if u13.Sinks then
                    table.insert(u13.Sinks, Sink);
                end;
            end;

            return u24.ReturnedRock;
        end;
    end;

    if Smoke then
        local CreateSmoke = u1.CreateSmoke;

        if v17 == nil or not v17 then
            if typeof(Distance) == "table" then
                v17 = Distance.max or Distance;
            else
                v17 = Distance;
            end;
        end;

        CreateSmoke(u12, v17, u13);
    end;

    return (function() -- Line: 169, Name: CreateCrater
        -- upvalues: Count (copy), u19 (ref), Distance (copy), Orientation (copy), CreatePart (copy), u12 (copy), u13 (copy), u1 (ref), AngleNumber (copy)
        local v31 = {};

        for i = 1, Count do
            local v32 = nil;
            local v33 = CFrame.fromEulerAnglesXYZ(0, math.rad(u19), 0) * CFrame.new(Distance, 1, 0);

            if typeof(Distance) == "table" then
                v33 = CFrame.fromEulerAnglesXYZ(0, math.rad(u19), 0) * CFrame.new(math.random(Distance.min, Distance.max), 1, 0);
            end;

            local v34;

            if type(Orientation) == "table" then
                local min = Orientation.min;
                local max = Orientation.max;
                local CFrame_Angles_ret = CFrame.Angles(0, 0, (math.rad(Orientation.Base or 0)));
                v32 = CreatePart(u12 * v33 * CFrame_Angles_ret, u13);
                v34 = i;

                for _, v in v32 do
                    v.CFrame = v.CFrame * u1.GetRandomAngle(min, max);
                end;
            elseif typeof(Orientation) == "function" then
                v32 = CreatePart(u12 * v33 * Orientation(), u13);
                v34 = i;
            else
                CreatePart(u12 * CFrame.fromEulerAnglesXYZ(0, math.rad(u19), 0) * CFrame.new(Distance, 1, 0) * CFrame.Angles(0, 0, (math.rad(Orientation))), u13);
                v34 = i;
            end;

            v31["Rock" .. v34] = v32;

            if u13.Full then
                u19 = u19 + 360 / Count;
            elseif u13.Space then
                u19 = u19 + AngleNumber / 3.141592653589793 * u13.Space;
            else
                u19 = u19 + AngleNumber;
            end;
        end;

        return v31;
    end)();
end;

function u2.SideRocks(u35: any, u36: number, u37: boolean, u38: number, u39: number, u40: number?, u41: number?) -- Line: 212
    -- upvalues: u1 (copy), workspace_Effects (copy), TweenService (copy), Debris (copy)
    local u42 = true;
    local u43 = typeof(u35) == "function";

    local function RockTick(p44) -- Line: 217
        -- upvalues: u43 (copy), u35 (copy), u36 (copy), u37 (copy), u1 (ref), workspace_Effects (ref), TweenService (ref), u38 (copy), u41 (copy), Debris (ref)
        local v45 = u43 and u35() or u35.CFrame;
        local v46 = p44 == 1 and u36 or -u36;
        local v47 = v45 * CFrame.new(not u37 and v46, 0, u37 and v46);
        local v48 = u1.FetchGround(v47.Position);

        if not v48 then
            return;
        end;

        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        local Material = v48.Material;
        Part.Color = v48.Color;
        Part.Material = Material;
        Part.Size = Vector3.new(0, 0, 0);
        Part.Position = v48.Position;
        Part.Orientation = Part.Orientation + u1.GetRandomOrientation();
        Part.Parent = workspace_Effects;
        TweenService:Create(Part, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = Vector3.new(1, 1, 1) * u38
        }):Play();
        task.wait(u41 or 2);
        TweenService:Create(Part, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = Vector3.new(0, 0, 0)
        }):Play();
        Debris:AddItem(Part, 3);
    end;

    task.spawn(function() -- Line: 243
        -- upvalues: RockTick (copy), u1 (ref), u40 (copy), u35 (copy), u39 (copy), u42 (ref)
        repeat
            task.spawn(function() -- Line: 245
                -- upvalues: RockTick (ref), u1 (ref)
                for i = 1, 2 do
                    task.spawn(RockTick, i);
                    task.wait(u1.Ran:NextNumber(0.01, 0.04));
                    local _ = i;
                end;
            end);
            task.wait(u39 * (not u40 and 1 or 2 - u35.AssemblyLinearVelocity.Magnitude / u40) * u1.Ran:NextNumber(0.8, 1.2));
        until not u42;
    end);

    return {
        Fire = function() -- Line: 263, Name: Fire
            -- upvalues: u42 (ref)
            u42 = false;
        end
    };
end;

function u2.SideCrater(u49: userdata) -- Line: 269
    -- upvalues: Random_new_ret (copy), workspace_Effects (copy), TweenService (copy), Debris (copy), FetchGround (copy)
    local Origin = u49.Origin;
    local u50 = u49.Iterations or 10;
    local u51 = u49.Lifetime or 10;
    local u52 = u49.SpacedOut or 13;
    local u53 = u49.Scale or 1;
    local u54 = u49.DisappearTime or 1.5;
    local u55 = u49.AppearTime or 0.2;
    local u56 = u49.HideFactor or { 0.3, 0.4 };
    local u57 = u52 * 0.3;
    local IterationDelay = u49.IterationDelay;
    local u58 = Origin * CFrame.new(0, 0, -(u49.Distance or 35));

    local function CreateRock(p59: any, p60, p61: boolean, p62: number) -- Line: 289
        -- upvalues: u49 (copy), Random_new_ret (ref), u53 (copy), u56 (copy), workspace_Effects (ref), TweenService (ref), u55 (copy), u51 (copy), u54 (copy), Debris (ref)
        if u49.SpaceVariation then
            p62 = p62 * Random_new_ret:NextNumber(u49.SpaceVariation[1], u49.SpaceVariation[2]);
        end;

        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        local Material = p59.Material;
        Part.Color = p59.Color;
        Part.Material = Material;
        local v63 = Random_new_ret:NextNumber(0.9, 1.1);
        local v64 = Random_new_ret:NextNumber(0.9, 1.1);
        Part.Size = Vector3.new(v63, v64, Random_new_ret:NextNumber(0.9, 1.4)) * u53;
        local v65 = Random_new_ret:NextNumber(13, 20);

        if not p61 then
            v65 = -v65;
        end;

        local Position = (p60 * CFrame.new(p61 and p62 and p62 or -p62, 0, 0)).Position;
        local CFrame_new_ret = CFrame.new(Position, p60.Position);
        local CFrame_Angles = CFrame.Angles;
        local v66 = Random_new_ret:NextNumber(45, 60);
        local v67 = CFrame_new_ret * CFrame_Angles(math.rad(v66), 0, (math.rad(v65)));
        local v68 = Part.Size.Y * Random_new_ret:NextNumber(table.unpack(u56));
        local v69 = v67 - Vector3.new(0, v68, 0);
        Part.CFrame = v69;
        Part.Position = Part.Position - Vector3.new(0, Part.Size.Y * 2, 0);
        Part.Parent = workspace_Effects;
        TweenService:Create(Part, TweenInfo.new(u55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            CFrame = v69
        }):Play();
        task.wait(u51);
        TweenService:Create(Part, TweenInfo.new(u54, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Position = v69.Position - Vector3.new(0, Part.Size.Y * 2, 0)
        }):Play();
        Debris:AddItem(Part, u54);
    end;

    for i = 1, u50 do
        task.spawn(function() -- Line: 323
            -- upvalues: i (copy), u50 (copy), Origin (copy), u58 (copy), FetchGround (ref), u57 (copy), u52 (copy), CreateRock (copy)
            local v70 = i / u50;
            local v71 = Origin:Lerp(u58, v70);
            local v72 = FetchGround(v71.Position + Vector3.new(0, 2, 0), 10);

            if not v72 then
                return;
            end;

            local v73 = u57;
            local v74 = v73 + (u52 - v73) * v70;
            local v75 = v71 - v71.Position + v72.Position;
            task.spawn(CreateRock, v72, v75, true, v74);
            task.spawn(CreateRock, v72, v75, false, v74);
        end);
        local v76;

        if IterationDelay then
            task.wait(IterationDelay);
            v76 = i;
        else
            v76 = i;
        end;
    end;
end;

function u2.Explode(p77: any, p78: userdata) -- Line: 343
    -- upvalues: FetchGround (copy), Random_new_ret (copy), u1 (copy), workspace_Effects (copy), Debris (copy), TweenService (copy)
    local u79 = p78 or {};
    local v80;

    if typeof(p77) == "CFrame" then
        v80 = p77.Position or p77;
    else
        v80 = p77;
    end;

    local u81 = typeof(u79.Force) == "table" and (u79.Force or {
        X = { 0, 0 },
        Y = { 0, 0 },
        Z = { 0, 0 }
    }) or u79.Force;
    local u82 = FetchGround(v80 + Vector3.new(0, 2, 0), 10);

    if not u82 then
        return;
    end;

    local _ = typeof(p77) == "CFrame" and p77 - p77.Position + u82.Position or CFrame.new(u82.Position, u82.Position + u82.Normal);
    local u83 = u79.SizeMagnitude or 0.8;
    local u84 = u79.MaxDistance or 3;
    local _ = u79.HorizontalVelocity or 13;
    local _ = u79.VerticalVelocity or 10;
    local u85 = u79.Lifespan or 3;
    local v86 = (u79.Rocks or 10) + math.random(-3, 3);

    local function v98() -- Line: 362
        -- upvalues: u83 (copy), Random_new_ret (ref), u82 (copy), u84 (copy), u79 (ref), u1 (ref), u81 (copy), workspace_Effects (ref), Debris (ref), u85 (copy), TweenService (ref)
        local v87 = {};
        local v88 = u83 * Random_new_ret:NextNumber(0.8, 1.2);
        table.insert(v87, v88);
        local v89 = u83 * Random_new_ret:NextNumber(0.8, 1.2);
        table.insert(v87, v89);
        local v90 = u83 * Random_new_ret:NextNumber(0.8, 1.2);
        table.insert(v87, v90);
        local Vector3_new_ret = Vector3.new(table.unpack(v87));
        local Position = u82.Position;
        local v91 = Random_new_ret:NextNumber(-u84, u84);
        local v92 = Position + Vector3.new(v91, Vector3_new_ret.Y + 0.3, Random_new_ret:NextNumber(-u84, u84));
        local Part = Instance.new("Part");
        local v93 = not u79.NoCollide;
        Part.Anchored = false;
        Part.CanCollide = v93;
        local Material = u82.Material;
        Part.Color = u82.Color;
        Part.Material = Material;
        Part.Position = v92;
        Part.Size = Vector3_new_ret;
        Part.Orientation = u1.GetRandomOrientation();
        Part.CustomPhysicalProperties = PhysicalProperties.new(0.3, 0, 0, 0, 1);
        Part.CollisionGroup = "Entities";
        local v94;

        if typeof(u79.Force) == "table" then
            local v95 = Random_new_ret:NextNumber(u81.X[1], u81.X[2]);
            local v96 = Random_new_ret:NextNumber(u81.Y[1], u81.Y[2]);
            v94 = Vector3.new(v95, v96, Random_new_ret:NextNumber(u81.Z[1], u81.Z[2]));
        else
            v94 = u79.Force;
        end;

        Part.Parent = workspace_Effects;
        Part:ApplyImpulse(v94 * Vector3_new_ret);

        if u79.NoCollide then
            Debris:AddItem(Part, u79.Lifespan or 20);

            return;
        end;

        task.wait(u85 * Random_new_ret:NextNumber(0.8, 1.2));
        local v97 = Random_new_ret:NextNumber(0.7, 1.3);
        TweenService:Create(Part, TweenInfo.new(v97, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Size = Vector3.new(0, 0, 0)
        }):Play();
        Debris:AddItem(Part, v97);
    end;

    for i = 1, v86 do
        task.spawn(v98);
        local _ = i;
    end;
end;

function u2.KartCrater(p99: userdata) -- Line: 416
    -- upvalues: u1 (copy), u2 (copy)
    local Position = p99.Position;

    if typeof(Position) == "Vector3" then
        local v100 = math.max(p99.Radius or 12, 1) / 12;
        local v101 = (p99.ChunkScale or 1.35) / 1.35;
        local u102 = {};
        u1.RefreshRayParams(p99.IgnoreList);
        local task_spawn = task.spawn;
        local Crater = u2.Crater;
        local v103 = {};
        local v104 = {};
        local CFrame_new_ret = CFrame.new(Position);
        local v105 = {
            AngleNumber = 30,
            Space = 100,
            HeightOffset = -0.5
        };
        local math_floor_ret = math.floor(v100 * 5 + 0.5);
        v105.Count = math.max(5, math_floor_ret);
        v105.Distance = {
            min = v100 * 3,
            max = v100 * 12
        };
        v105.Size = Vector3.new(3.5, 1.5, 7) * v101;

        function v105.Orientation() -- Line: 431
            local CFrame_fromEulerAnglesXYZ = CFrame.fromEulerAnglesXYZ;
            local math_random_ret = math.random(2, 5);
            local math_rad_ret = math.rad(math_random_ret);
            local math_random_ret2 = math.random(2, 15);
            local math_rad_ret2 = math.rad(math_random_ret2);
            local math_random_ret3 = math.random(10, 45);

            return CFrame_fromEulerAnglesXYZ(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
        end;

        v105.LifeTime = p99.LifeTime or 2;
        v105.Shade = p99.Shade;
        v105.Sinks = u102;
        v105.Tween = {
            TweenUp = {
                Style = "Sine",
                Direction = "Out",
                Time = 0.01
            },
            TweenDown = {
                Style = "Sine",
                Direction = "In",
                Time = 1
            }
        };
        v104[1], v104[2] = CFrame_new_ret, v105;
        v103[1] = v104;
        task_spawn(Crater, {
            Delay = 0.0005
        }, v103);

        return function() -- Line: 450
            -- upvalues: u102 (copy)
            for _, v in u102 do
                v();
            end;
        end;
    end;
end;

return u2;