-- ModuleScript: Ego
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Ego

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local Debris = game:GetService("Debris");
    local Players = game:GetService("Players");
    local CollectionService = game:GetService("CollectionService");
    local TweenService = game:GetService("TweenService");
    local SoundService = game:GetService("SoundService");
    local Ego = script.RealAssets.Ego;
    local CloneGlow = script.Parent.CloneGlow;
    local u2 = {
        FeetBelowRoot = 3,
        ViewDistance = 90,
        MaxFov = 120,
        MinFov = 1.05,
        PixelsPerStud = 40,
        MaxPixels = 2048,
        FlashSize = Vector3.new(3, 5, 1),
        GlassVisible = 0.985,
        StripOverlap = 2,
        ColumnSlack = 0.01,
        SizeStep = 8,
        Margin = 2,
        Grow = 1.15,
        Shrink = 0.6,
        Ambient = Color3.fromRGB(150, 150, 150),
        Tint = Color3.fromRGB(225, 240, 255),
        RingOuter = Vector2.new(1.14, 1.085),
        PixelSteps = { 40, 32, 24, 16, 12, 8 }
    };
    local u3 = {};
    local u4 = false;
    local u5 = nil;
    local u6 = nil;

    local function round(p7) -- Line: 37
        return math.floor(p7 + 0.5);
    end;

    local function flash(p8) -- Line: 41
        -- upvalues: CloneGlow (copy), Debris (copy)
        local v9 = CloneGlow:Clone();
        v9.Parent = p8;
        v9:Emit(5);
        Debris:AddItem(v9, v9.Lifetime.Max + 1);
    end;

    local function flashAt(p10) -- Line: 48
        -- upvalues: u2 (copy), CloneGlow (copy), Debris (copy)
        local Part = Instance.new("Part");
        Part.Name = "EgoFlash";
        Part.Size = u2.FlashSize;
        Part.CFrame = p10;
        Part.Transparency = 1;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanTouch = false;
        Part.CanQuery = false;
        Part.Parent = workspace:FindFirstChild("Thrown") or workspace;
        local v11 = CloneGlow:Clone();
        v11.Parent = Part;
        v11:Emit(5);
        Debris:AddItem(v11, v11.Lifetime.Max + 1);
        Debris:AddItem(Part, CloneGlow.Lifetime.Max + 1);
    end;

    local function fresh(p12) -- Line: 63
        return workspace:GetServerTimeNow() - (p12:GetAttribute("SpawnedAt") or 0) < 1;
    end;

    local function hide(p13, u14) -- Line: 67
        -- upvalues: RunService (copy)
        local u15 = {};

        local function add(p16) -- Line: 69
            -- upvalues: u15 (copy)
            if u15[p16] ~= nil then
                return;
            end;

            if p16:IsA("BasePart") or p16:IsA("Decal") then
                u15[p16] = p16.LocalTransparencyModifier;

                return;
            end;

            if (p16:IsA("ParticleEmitter") or (p16:IsA("Beam") or p16:IsA("Trail"))) and p16.Enabled then
                u15[p16] = true;
                p16.Enabled = false;
            end;
        end;

        for _, descendant in p13:GetDescendants() do
            add(descendant);
        end;

        local u17 = p13.DescendantAdded:Connect(add);
        RunService:BindToRenderStep(u14, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 84
            -- upvalues: u15 (copy)
            for i, v in u15 do
                if v ~= true then
                    i.LocalTransparencyModifier = 1;
                end;
            end;
        end);

        return function() -- Line: 91
            -- upvalues: u17 (copy), RunService (ref), u14 (copy), u15 (copy)
            u17:Disconnect();
            RunService:UnbindFromRenderStep(u14);

            for i, v in u15 do
                if i.Parent then
                    if v == true then
                        i.Enabled = true;
                    else
                        i.LocalTransparencyModifier = v;
                    end;
                end;
            end;
        end;
    end;

    local function makeCovers() -- Line: 106
        -- upvalues: u2 (copy)
        local GlassVisible = u2.GlassVisible;
        local RingOuter = u2.RingOuter;
        local u18 = (GlassVisible + RingOuter.Y) / 2;

        local function ringHeight(p19) -- Line: 109
            -- upvalues: RingOuter (copy), u18 (copy)
            local Y = RingOuter.Y;
            local math_max_ret = math.max(1 - (p19 / RingOuter.X) ^ 2, 0);
            local v20 = Y * math.sqrt(math_max_ret);

            return math.min(v20, u18);
        end;

        local function ringWidth(p21) -- Line: 112
            -- upvalues: RingOuter (copy)
            local X = RingOuter.X;
            local math_max_ret = math.max(1 - (p21 / RingOuter.Y) ^ 2, 0);

            return X * math.sqrt(math_max_ret);
        end;

        local function glassSpan(p22) -- Line: 115
            -- upvalues: GlassVisible (copy)
            local math_max_ret = math.max(GlassVisible ^ 2 - p22 ^ 2, 0);

            return math.sqrt(math_max_ret);
        end;

        local v23 = 0;
        local v24 = {};
        local v25 = 0;

        while true do
            local v26;

            if true then
                local math_max_ret = math.max(GlassVisible ^ 2 - v23 ^ 2, 0);
                local math_sqrt_ret = math.sqrt(math_max_ret);
                local Y = RingOuter.Y;
                local math_max_ret2 = math.max(1 - (math_sqrt_ret / RingOuter.X) ^ 2, 0);
                local v27 = Y * math.sqrt(math_max_ret2);
                v26 = math.min(v27, u18);

                if v23 == 0 then
                    table.insert(v24, {
                        X0 = -math_sqrt_ret,
                        X1 = math_sqrt_ret,
                        Y0 = -v26,
                        Y1 = v26
                    });
                else
                    table.insert(v24, {
                        Inner = "Y1",
                        X0 = -math_sqrt_ret,
                        X1 = math_sqrt_ret,
                        Y0 = -v26,
                        Y1 = -v23
                    });
                    table.insert(v24, {
                        Inner = "Y0",
                        X0 = -math_sqrt_ret,
                        X1 = math_sqrt_ret,
                        Y0 = v23,
                        Y1 = v26
                    });
                end;
            end;

            v25 = v25 + 1;

            if GlassVisible <= v26 or v25 >= 12 then
                local v28 = {};
                local X = RingOuter.X;
                local math_max_ret = math.max(1 - ((GlassVisible + u2.ColumnSlack) / RingOuter.Y) ^ 2, 0);
                local v29 = X * math.sqrt(math_max_ret);
                local Y = RingOuter.Y;
                local math_max_ret2 = math.max(1 - (v29 / RingOuter.X) ^ 2, 0);
                local v30 = Y * math.sqrt(math_max_ret2);
                local math_min_ret = math.min(v30, u18);
                table.insert(v28, {
                    X0 = -v29,
                    X1 = v29,
                    Y0 = -math_min_ret,
                    Y1 = math_min_ret
                });

                while v29 < GlassVisible and #v28 < 23 do
                    local math_max_ret3 = math.max(GlassVisible ^ 2 - v29 ^ 2, 0);
                    local v31 = math.sqrt(math_max_ret3) + u2.ColumnSlack;
                    local X2 = RingOuter.X;
                    local math_max_ret4 = math.max(1 - (v31 / RingOuter.Y) ^ 2, 0);
                    local v32 = X2 * math.sqrt(math_max_ret4);
                    local math_min_ret2 = math.min(v32, GlassVisible);

                    if math_min_ret2 <= v29 then
                        break;
                    end;

                    local Y2 = RingOuter.Y;
                    local math_max_ret5 = math.max(1 - (math_min_ret2 / RingOuter.X) ^ 2, 0);
                    local v33 = Y2 * math.sqrt(math_max_ret5);
                    local math_min_ret3 = math.min(v33, u18);
                    table.insert(v28, {
                        Inner = "X1",
                        X0 = -math_min_ret2,
                        X1 = -v29,
                        Y0 = -math_min_ret3,
                        Y1 = math_min_ret3
                    });
                    table.insert(v28, {
                        Inner = "X0",
                        X0 = v29,
                        X1 = math_min_ret2,
                        Y0 = -math_min_ret3,
                        Y1 = math_min_ret3
                    });
                    v29 = math_min_ret2;
                end;

                return { v24, v28 };
            end;

            v23 = v26;
        end;
    end;

    local function makeCorners() -- Line: 150
        -- upvalues: Ego (copy)
        local King = Ego.King;
        local BoundingBox, v34 = King:GetBoundingBox();
        local v35 = King:GetPivot():ToObjectSpace(BoundingBox);
        local v36 = {};

        for _, v in { -1, 1 } do
            local v37 = v;

            for _, v2 in { -1, 1 } do
                local v38 = v2;

                for _, v3 in { -1, 1 } do
                    local v39 = v35 * (v34 / 2 * Vector3.new(v37, v38, v3));
                    table.insert(v36, v39);
                end;
            end;
        end;

        return v36;
    end;

    local function reflect(p40, p41) -- Line: 165
        return p40 - 2 * p40:Dot(p41) * p41;
    end;

    local function moved(p42, p43) -- Line: 169
        if p42 and p43 then
            return ((p42.Position - p43.Position).Magnitude > 0.001 or p42.LookVector:Dot(p43.LookVector) < 0.99999) and true or p42.UpVector:Dot(p43.UpVector) < 0.99999;
        end;

        return p42 ~= p43;
    end;

    local function onScreen(p44, p45, p46) -- Line: 177
        local v47 = p44.CFrame:PointToObjectSpace(p45);
        local v48 = -v47.Z;

        if v48 < -p46 then
            return false;
        end;

        local v49 = math.rad(p44.FieldOfView) / 2;
        local math_tan_ret = math.tan(v49);
        local ViewportSize = p44.ViewportSize;
        local v50 = math_tan_ret * ViewportSize.X / math.max(ViewportSize.Y, 1);
        local v51 = p46 * 1.5;
        local v52;

        if math.abs(v47.X) <= v48 * v50 + v51 then
            v52 = math.abs(v47.Y) <= v48 * math_tan_ret + v51;
        else
            v52 = false;
        end;

        return v52;
    end;

    local function layout(p53, p54) -- Line: 190
        -- upvalues: u2 (copy), u5 (ref)
        p53.Pixels = p54;
        p53.Gui.PixelsPerStud = p54;
        local Half = p53.Half;
        local v55 = Half.X * p54;
        local math_floor_ret = math.floor(Half.Y * p54 + 0.5);
        local StripOverlap = u2.StripOverlap;
        p53.Covers = {};

        for i, v in u5 do
            local v56 = {};

            for _, v2 in v do
                local math_floor_ret2 = math.floor(v55 + v2.X0 * v55 + 0.5);
                local math_floor_ret3 = math.floor(v55 + v2.X1 * v55 + 0.5);
                local math_floor_ret4 = math.floor(math_floor_ret + v2.Y0 * Half.Y * p54 + 0.5);
                local math_floor_ret5 = math.floor(math_floor_ret + v2.Y1 * Half.Y * p54 + 0.5);

                if v2.Inner == "Y0" then
                    math_floor_ret4 = math_floor_ret4 - StripOverlap;
                elseif v2.Inner == "Y1" then
                    math_floor_ret5 = math_floor_ret5 + StripOverlap;
                elseif v2.Inner == "X0" then
                    math_floor_ret2 = math_floor_ret2 - StripOverlap;
                elseif v2.Inner == "X1" then
                    math_floor_ret3 = math_floor_ret3 + StripOverlap;
                end;

                table.insert(v56, {
                    math_floor_ret2,
                    math_floor_ret3,
                    math_floor_ret4,
                    math_floor_ret5
                });
            end;

            p53.Covers[i] = v56;
        end;

        for _, v in p53.Slots do
            v.HalfWidth = nil;
            v.HalfHeight = nil;
        end;
    end;

    local function density(p57, p58, p59) -- Line: 220
        -- upvalues: u2 (copy)
        local math_max_ret = math.max((p57.Center - p59).Magnitude, 0.1);
        local Y = p58.ViewportSize.Y;
        local v60 = math.rad(p58.FieldOfView) / 2;
        local v61 = Y / (math_max_ret * 2 * math.tan(v60));
        local Pixels = p57.Pixels;

        if Pixels and (v61 <= Pixels and Pixels <= v61 * 1.6) then
            return Pixels;
        end;

        local v62 = u2.PixelSteps[1];

        for _, v in u2.PixelSteps do
            if v61 * 1.15 <= v then
                v62 = v;
            end;
        end;

        return v62;
    end;

    local function snap(p63) -- Line: 236
        -- upvalues: u2 (copy)
        return math.ceil(p63 / u2.SizeStep) * u2.SizeStep;
    end;

    local function touching(p64, p65, p66, p67, p68) -- Line: 240
        local v69 = 0;

        for _, v in p64 do
            if v[1] < p67 and (p65 < v[2] and (v[3] < p68 and p66 < v[4])) then
                v69 = v69 + 1;
            end;
        end;

        return v69;
    end;

    local function draw(p70, p71, p72) -- Line: 250
        -- upvalues: u2 (copy), onScreen (copy), density (copy), layout (copy), u6 (ref), touching (copy)
        local GlassCFrame = p70.GlassCFrame;
        local Half = p70.Half;
        local v73 = GlassCFrame:PointToObjectSpace(p72);
        local v74 = -v73.Z - Half.Z;

        if v74 < 0.1 or (u2.ViewDistance < v74 or not onScreen(p71, p70.Center, p70.Radius)) then
            return false;
        end;

        local v75 = Half.X + math.abs(v73.X);
        local v76 = Half.Y + math.abs(v73.Y);
        local v77 = math.atan(v76 / v74) * 2;

        if math.deg(v77) > u2.MaxFov or math.max(v75, v76) * 2 * u2.PixelsPerStud > u2.MaxPixels then
            return false;
        end;

        local v78 = density(p70, p71, p72);

        if v78 ~= p70.Pixels then
            layout(p70, v78);
            p70.Eye = nil;
        end;

        local Root = p70.Root;

        if not (Root and Root.Parent) then
            Root = p70.Char and p70.Char:FindFirstChild("HumanoidRootPart");
            p70.Root = Root;
        end;

        if Root then
            Root = Root.CFrame;
        end;

        if p70.Eye and (p72 - p70.Eye).Magnitude < 0.001 then
            local Owner = p70.Owner;
            local v79;

            if Root and Owner then
                v79 = ((Root.Position - Owner.Position).Magnitude > 0.001 or Root.LookVector:Dot(Owner.LookVector) < 0.99999) and true or Root.UpVector:Dot(Owner.UpVector) < 0.99999;
            else
                v79 = Root ~= Owner;
            end;

            if not v79 then
                return p70.Drawn;
            end;
        end;

        p70.Eye = p72;
        p70.Owner = Root;
        local Normal = p70.Normal;
        local Plane = p70.Plane;
        local v80;

        if Root and (Root.Position - Plane):Dot(Normal) > 0 then
            local v81 = Root.Position - Root.UpVector * u2.FeetBelowRoot - Plane;
            local v82 = Plane + (v81 - 2 * v81:Dot(Normal) * Normal);
            local CFrame_lookAt = CFrame.lookAt;
            local LookVector = Root.LookVector;
            local v83 = v82 + (LookVector - 2 * LookVector:Dot(Normal) * Normal);
            local UpVector = Root.UpVector;
            v80 = CFrame_lookAt(v82, v83, UpVector - 2 * UpVector:Dot(Normal) * Normal);
        else
            v80 = nil;
        end;

        local v84 = (1 / 0);
        local v85 = (1 / 0);
        local v86 = (-1 / 0);
        local v87 = (-1 / 0);

        if v80 then
            for _, v in u6 do
                local v88 = GlassCFrame:PointToObjectSpace(v80 * v);
                local v89 = v88.Z - v73.Z;

                if v89 < 0.05 then
                    v84 = (-1 / 0);
                    v85 = (-1 / 0);
                    v86 = (1 / 0);
                    v87 = (1 / 0);
                    break;
                end;

                local v90 = (-Half.Z - v73.Z) / v89;
                local v91 = (Half.X - (v73.X + (v88.X - v73.X) * v90)) * v78;
                local v92 = (Half.Y - (v73.Y + (v88.Y - v73.Y) * v90)) * v78;
                v84 = math.min(v84, v91);
                v86 = math.max(v86, v91);
                v85 = math.min(v85, v92);
                v87 = math.max(v87, v92);
            end;

            v84 = math.floor(v84) - u2.Margin;
            v85 = math.floor(v85) - u2.Margin;
            v86 = math.ceil(v86) + u2.Margin;
            v87 = math.ceil(v87) + u2.Margin;
        end;

        local math_floor_ret = math.floor((Half.X - v73.X) * v78 + 0.5);
        local math_floor_ret2 = math.floor((Half.Y - v73.Y) * v78 + 0.5);
        local math_rad_ret = math.rad(u2.MinFov / 2);
        local v93 = v74 * v78 * math.tan(math_rad_ret);
        local math_ceil_ret = math.ceil(v93);
        local math_rad_ret2 = math.rad(u2.MaxFov / 2);
        local v94 = v74 * v78 * math.tan(math_rad_ret2);
        local math_floor_ret3 = math.floor(v94);
        local CFrame_lookAt_ret = CFrame.lookAt(p72, p72 - GlassCFrame.LookVector, GlassCFrame.UpVector);
        local v95 = 0;

        if v80 then
            local v96 = p70.Covers[1];
            local v97 = p70.Covers[2];

            if touching(v97, v84, v85, v86, v87) >= touching(v96, v84, v85, v86, v87) then
                v97 = v96;
            end;

            for _, v in v97 do
                local math_max_ret = math.max(v[1], v84);
                local math_min_ret = math.min(v[2], v86);
                local math_max_ret2 = math.max(v[3], v85);
                local math_min_ret2 = math.min(v[4], v87);

                if math_max_ret < math_min_ret and math_max_ret2 < math_min_ret2 then
                    v95 = v95 + 1;
                    local v98 = p70.Slots[v95];
                    local Clip = v98.Clip;
                    Clip.Position = UDim2.fromOffset(math_max_ret, math_max_ret2);
                    Clip.Size = UDim2.fromOffset(math_min_ret - math_max_ret, math_min_ret2 - math_max_ret2);

                    if not Clip.Visible then
                        Clip.Visible = true;
                    end;

                    local v99 = math.max(math_floor_ret - math_max_ret, math_min_ret - math_floor_ret, 1) + u2.Margin;
                    local v100 = math.max(math_floor_ret2 - math_max_ret2, math_min_ret2 - math_floor_ret2, 1) + u2.Margin;
                    local math_max_ret3 = math.max(v100, math_ceil_ret);
                    local HalfWidth = v98.HalfWidth;
                    local HalfHeight = v98.HalfHeight;

                    if not (HalfWidth and (HalfWidth >= v99 and v99 >= HalfWidth * u2.Shrink)) then
                        HalfWidth = math.ceil(v99 * u2.Grow / u2.SizeStep) * u2.SizeStep;
                        v98.HalfWidth = HalfWidth;
                    end;

                    if not (HalfHeight and (HalfHeight >= math_max_ret3 and math_max_ret3 >= HalfHeight * u2.Shrink)) then
                        HalfHeight = math.ceil(math_max_ret3 * u2.Grow / u2.SizeStep) * u2.SizeStep;
                        v98.HalfHeight = HalfHeight;
                    end;

                    local math_min_ret3 = math.min(HalfHeight, math_floor_ret3);
                    v98.King:PivotTo(v80);
                    v98.Camera.CFrame = CFrame_lookAt_ret;
                    local Camera = v98.Camera;
                    local v101 = math.atan(math_min_ret3 / v78 / v74) * 2;
                    Camera.FieldOfView = math.deg(v101);
                    v98.Viewport.Position = UDim2.fromOffset(math_floor_ret - HalfWidth - math_max_ret, math_floor_ret2 - math_min_ret3 - math_max_ret2);
                    local UDim2_fromOffset_ret = UDim2.fromOffset(2 * HalfWidth, 2 * math_min_ret3);

                    if v98.Viewport.Size ~= UDim2_fromOffset_ret then
                        v98.Viewport.Size = UDim2_fromOffset_ret;
                    end;
                end;
            end;
        end;

        for i = v95 + 1, #p70.Slots do
            local Clip = p70.Slots[i].Clip;
            local v102;

            if Clip.Visible then
                Clip.Visible = false;
                v102 = i;
            else
                v102 = i;
            end;
        end;

        p70.Drawn = v95 > 0;

        return p70.Drawn;
    end;

    local function step() -- Line: 363
        -- upvalues: u3 (copy), draw (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local Position = workspace_CurrentCamera.CFrame.Position;

        for _, v in u3 do
            local v103 = draw(v, workspace_CurrentCamera, Position);

            if v103 ~= v.Gui.Enabled then
                v.Gui.Enabled = v103;
            end;
        end;
    end;

    local function remove(p104) -- Line: 374
        -- upvalues: u3 (copy), flashAt (copy), u4 (ref), RunService (copy)
        local v105 = u3[p104];

        if not v105 then
            return;
        end;

        u3[p104] = nil;
        v105.Connection:Disconnect();
        flashAt(v105.GlassCFrame);
        v105.Gui:Destroy();
        v105.Mirror:Destroy();

        if u4 and not next(u3) then
            u4 = false;
            RunService:UnbindFromRenderStep("EgoMirrors");
        end;
    end;

    local function mirrorVisuals(p106, u107) -- Line: 390
        -- upvalues: Players (copy), u3 (copy), u5 (ref), makeCovers (copy), u6 (ref), makeCorners (copy), Ego (copy), u2 (copy), layout (copy), remove (copy), flashAt (copy), u4 (ref), RunService (copy), step (copy)
        local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");

        if not u107:IsDescendantOf(game) or u3[u107] then
            return;
        end;

        local Attribute = u107:GetAttribute("MirrorCFrame");

        if typeof(Attribute) ~= "CFrame" then
            return;
        end;

        u5 = u5 or makeCovers();
        u6 = u6 or makeCorners();
        local v108 = Ego.Mirror:Clone();
        v108:PivotTo(Attribute);
        v108.Parent = workspace:FindFirstChild("Thrown") or workspace;
        local Glass = v108.Glass;
        local CFrame2 = Glass.CFrame;
        local v109 = Glass.Size / 2;
        local SurfaceGui = Instance.new("SurfaceGui");
        SurfaceGui.Name = "EgoMirror";
        SurfaceGui.Face = Enum.NormalId.Front;
        SurfaceGui.Adornee = Glass;
        SurfaceGui.ResetOnSpawn = false;
        SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
        SurfaceGui.PixelsPerStud = u2.PixelsPerStud;
        SurfaceGui.LightInfluence = 0;
        SurfaceGui.ClipsDescendants = true;
        SurfaceGui.Enabled = false;
        local v110 = {};

        for i = 1, math.max(#u5[1], #u5[2]) do
            local Frame = Instance.new("Frame");
            Frame.Name = "Strip";
            Frame.BackgroundTransparency = 1;
            Frame.ClipsDescendants = true;
            Frame.Visible = false;
            Frame.Parent = SurfaceGui;
            local ViewportFrame = Instance.new("ViewportFrame");
            ViewportFrame.BackgroundTransparency = 1;
            ViewportFrame.Ambient = u2.Ambient;
            ViewportFrame.LightColor = Color3.new(1, 1, 1);
            ViewportFrame.LightDirection = -CFrame2.LookVector - CFrame2.UpVector;
            ViewportFrame.ImageColor3 = u2.Tint;
            ViewportFrame.Parent = Frame;
            local Camera = Instance.new("Camera");
            Camera.Parent = ViewportFrame;
            ViewportFrame.CurrentCamera = Camera;
            local v111 = Ego.King:Clone();
            v111.Parent = ViewportFrame;
            table.insert(v110, {
                Clip = Frame,
                Viewport = ViewportFrame,
                Camera = Camera,
                King = v111
            });
            local _ = i;
        end;

        local v112 = CFrame2.LookVector * Vector3.new(1, 0, 1);
        local v113 = {
            Char = p106,
            Mirror = v108,
            GlassCFrame = CFrame2,
            Half = v109,
            Normal = v112.Magnitude > 0.01 and v112.Unit or CFrame2.LookVector,
            Plane = CFrame2 * Vector3.new(0, 0, -v109.Z),
            Center = CFrame2.Position,
            Radius = v109.Magnitude,
            Gui = SurfaceGui,
            Slots = v110
        };
        layout(v113, u2.PixelsPerStud);
        SurfaceGui.Parent = PlayerGui;
        u3[u107] = v113;
        v113.Connection = u107.AncestryChanged:Connect(function() -- Line: 462
            -- upvalues: u107 (copy), remove (ref)
            if not u107:IsDescendantOf(game) then
                remove(u107);
            end;
        end);

        if workspace:GetServerTimeNow() - (u107:GetAttribute("SpawnedAt") or 0) < 1 then
            flashAt(CFrame2);
        end;

        if not u4 then
            u4 = true;
            RunService:BindToRenderStep("EgoMirrors", Enum.RenderPriority.Camera.Value + 1, step);
        end;
    end;

    local u114 = {};

    local function pawnVisuals(p115, u116) -- Line: 478
        -- upvalues: u114 (copy), CloneGlow (copy), Debris (copy), hide (copy), Ego (copy), u2 (copy), SoundService (copy), CollectionService (copy), TweenService (copy)
        local u117;

        if p115 then
            u117 = p115:FindFirstChild("HumanoidRootPart");
        else
            u117 = p115;
        end;

        if not (u117 and (u116:IsDescendantOf(game) and not u114[u116])) then
            return;
        end;

        u114[u116] = true;

        if workspace:GetServerTimeNow() - (u116:GetAttribute("SpawnedAt") or 0) < 1 then
            local v118 = CloneGlow:Clone();
            v118.Parent = u117;
            v118:Emit(5);
            Debris:AddItem(v118, v118.Lifetime.Max + 1);
        end;

        local u119 = hide(p115, "EgoPawn_" .. u116.Name);
        local u120 = Ego.Pawn:Clone();
        u120.Name = "EgoPawn_" .. p115.Name;
        local CFrame_new_ret = CFrame.new(0, u120.Size.Y / 2 - u2.FeetBelowRoot, 0);
        u120.CFrame = u117.CFrame * CFrame_new_ret;
        local Weld = Instance.new("Weld");
        Weld.Part0 = u117;
        Weld.Part1 = u120;
        Weld.C0 = CFrame_new_ret;
        Weld.Parent = u120;
        u120.Parent = workspace:FindFirstChild("Thrown") or workspace;
        local u121 = Ego.Music:Clone();
        u121.SoundGroup = SoundService:FindFirstChild("Sounds");
        CollectionService:AddTag(u121, "EmoteMusic");
        u121.Parent = u117;
        u121:Play();
        local u122 = nil;
        u122 = u116.AncestryChanged:Connect(function() -- Line: 504
            -- upvalues: u116 (copy), u122 (ref), u114 (ref), u117 (copy), CloneGlow (ref), Debris (ref), u119 (copy), u120 (copy), TweenService (ref), u121 (copy)
            if u116:IsDescendantOf(game) then
                return;
            end;

            u122:Disconnect();
            u114[u116] = nil;

            if u117.Parent then
                local v123 = CloneGlow:Clone();
                v123.Parent = u117;
                v123:Emit(5);
                Debris:AddItem(v123, v123.Lifetime.Max + 1);
            end;

            u119();
            u120:Destroy();
            local v124 = TweenService:Create(u121, TweenInfo.new(0.4), {
                Volume = 0
            });
            v124.Completed:Once(function() -- Line: 516
                -- upvalues: u121 (ref)
                u121:Destroy();
            end);
            v124:Play();
        end);
    end;

    local function visuals(p125) -- Line: 523
        -- upvalues: mirrorVisuals (copy), pawnVisuals (copy)
        local Parent = p125.Parent;
        mirrorVisuals(Parent, p125);
        pawnVisuals(Parent, p125);
    end;

    local u126 = false;

    return {
        CanRotate = true,

        Watch = function() -- Line: 530, Name: watch
            -- upvalues: u126 (ref), RunService (copy), Ego (copy), CloneGlow (copy), CollectionService (copy), visuals (copy)
            if u126 or not RunService:IsClient() then
                return;
            end;

            u126 = true;
            task.spawn(function() -- Line: 535
                -- upvalues: Ego (ref), CloneGlow (ref)
                pcall(function() -- Line: 536
                    -- upvalues: Ego (ref), CloneGlow (ref)
                    local v127 = { Ego, CloneGlow };
                    game:GetService("ContentProvider"):PreloadAsync(v127);
                end);
            end);
            CollectionService:GetInstanceAddedSignal("EgoEmote"):Connect(function(p128) -- Line: 540
                -- upvalues: visuals (ref)
                task.spawn(visuals, p128);
            end);

            for _, v in CollectionService:GetTagged("EgoEmote") do
                task.spawn(visuals, v);
            end;
        end
    };
end;