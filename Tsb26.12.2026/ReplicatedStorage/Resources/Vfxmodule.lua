-- ModuleScript: Vfxmodule
-- Path: ReplicatedStorage/Resources/Vfxmodule

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local u101 = {
    worldpreload = function() -- Line: 11, Name: worldpreload
        local Folder = Instance.new("Folder");
        Folder.Name = "worldpreload";
        Folder.Parent = game.Workspace;
        local Part = Instance.new("Part", Folder);
        Part.Position = Vector3.new(0, -200, 0);
        Part.Anchored = true;

        for _, descendant in game.Workspace:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                Instance.new("Decal", Part).Texture = descendant.Texture;
            end;
        end;
    end,

    Closebeam = function(p1: userdata, p2: number) -- Line: 34, Name: Closebeam
        -- upvalues: TweenService (copy), Debris (copy)
        local TweenInfo_new_ret = TweenInfo.new(p2, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);

        for _, descendant in p1:GetDescendants() do
            if descendant:IsA("Beam") then
                TweenService:Create(descendant, TweenInfo_new_ret, {
                    Width0 = 0,
                    Width1 = 0
                }):Play();
            end;
        end;

        task.wait(p2 + 0.1);
        Debris:AddItem(p1, 0.01);
    end,

    CloseAndMovebeam = function(p3: userdata, p4: number, p5: number) -- Line: 54, Name: CloseAndMovebeam
        -- upvalues: TweenService (copy), Debris (copy)
        local TweenInfo_new_ret = TweenInfo.new(p4, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);

        for _, descendant in p3:GetDescendants() do
            if descendant:IsA("Beam") then
                TweenService:Create(descendant, TweenInfo_new_ret, {
                    Width0 = 0,
                    Width1 = 0
                }):Play();
            end;
        end;

        TweenService:Create(p3, TweenInfo_new_ret, {
            CFrame = p3.CFrame * CFrame.new(0, p5, 0)
        }):Play();
        task.wait(p4 + 0.1);
        Debris:AddItem(p3, 0.01);
    end,

    tweenbeamtransparency = function(u6, u7, u8) -- Line: 80, Name: tweenbeamtransparency
        -- upvalues: RunService (copy)
        local u9 = {};

        for _, v in ipairs(u6.Transparency.Keypoints) do
            table.insert(u9, {
                Time = v.Time,
                Value = v.Value
            });
        end;

        local u10 = 0;
        local u11 = nil;
        u11 = RunService.Heartbeat:Connect(function(p12) -- Line: 90
            -- upvalues: u10 (ref), u9 (copy), u8 (copy), u7 (copy), u6 (copy), u11 (ref)
            u10 = u10 + p12;
            local v13 = {};

            for _, v in ipairs(u9) do
                local Value = v.Value;
                local v14 = u8;
                local math_abs_ret = math.abs(v14 - Value);
                local math_clamp_ret = math.clamp(u10 / u7 * (math_abs_ret == 0 and 0 or 1 / math_abs_ret) * math_abs_ret, 0, 1);
                table.insert(v13, NumberSequenceKeypoint.new(v.Time, Value + (v14 - Value) * math_clamp_ret));
            end;

            u6.Transparency = NumberSequence.new(v13);

            if u7 <= u10 then
                local v15 = {};

                for _, v in ipairs(u9) do
                    table.insert(v15, NumberSequenceKeypoint.new(v.Time, u8));
                end;

                u6.Transparency = NumberSequence.new(v15);
                u11:Disconnect();
            end;
        end);
    end,

    TweenTrailLifetime = function(u16, u17, u18) -- Line: 119, Name: TweenTrailLifetime
        -- upvalues: RunService (copy)
        local u19;

        if typeof(u16.Lifetime) == "NumberRange" then
            u19 = u16.Lifetime.Min;
        else
            u19 = u16.Lifetime;
        end;

        local u20 = 0;
        local u21 = nil;
        u21 = RunService.Heartbeat:Connect(function(p22) -- Line: 130
            -- upvalues: u20 (ref), u17 (copy), u19 (ref), u18 (copy), u16 (copy), u21 (ref)
            u20 = u20 + p22;
            local math_clamp_ret = math.clamp(u20 / u17, 0, 1);
            u16.Lifetime = u19 + (u18 - u19) * math_clamp_ret;

            if u17 <= u20 then
                u16.Lifetime = u18;
                u21:Disconnect();
            end;
        end);
    end,

    EmitAttributes = function(p23) -- Line: 146, Name: EmitAttributes
        for _, descendant in pairs(p23:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitCount") then
                local Attribute = descendant:GetAttribute("EmitDelay");
                local Attribute2 = descendant:GetAttribute("EmitCount");
                local Attribute3 = descendant:GetAttribute("EmitDuration");

                if Attribute3 and Attribute3 > 0 then
                    if Attribute and Attribute > 0 then
                        task.delay(Attribute, function() -- Line: 155
                            -- upvalues: descendant (copy), Attribute3 (copy)
                            descendant.Enabled = true;
                            task.delay(Attribute3, function() -- Line: 157
                                -- upvalues: descendant (ref)
                                descendant.Enabled = false;
                            end);
                        end);
                    else
                        descendant.Enabled = true;
                        task.delay(Attribute3, function() -- Line: 163
                            -- upvalues: descendant (copy)
                            descendant.Enabled = false;
                        end);
                    end;
                elseif Attribute and Attribute > 0 then
                    task.delay(Attribute, function() -- Line: 170
                        -- upvalues: descendant (copy), Attribute2 (copy)
                        descendant:Emit(Attribute2);
                    end);
                else
                    descendant:Emit(Attribute2);
                end;
            end;
        end;
    end,

    Crater = function(p24: any, p25: any, p26: any, p27: any, p28: any, p29: userdata) -- Line: 182, Name: Crater
        -- upvalues: TweenService (copy), Debris (copy)
        local math_random_ret = math.random(0, 360);
        local v30 = 360 / p25;
        local v31 = 0;

        for i = 1, p25 do
            local Part = Instance.new("Part");
            local v32 = math.random(900, 1100) * 0.001;
            local TweenInfo_new_ret = TweenInfo.new(1 * v32, Enum.EasingStyle.Circular, Enum.EasingDirection.Out);
            Part.Size = p27;
            Part.Anchored = true;
            Part.Parent = workspace;
            Part.Material = p29.Material;
            Part.Color = p29.Color;
            Part.CFrame = p24 * CFrame.Angles(0, math.rad(math_random_ret), 0) * CFrame.Angles(0, math.rad(v31), 0) * CFrame.new(0, 0, p26) * CFrame.Angles(0.7853981633974483, 0, 0);
            v31 = v31 + v30;
            Part.CFrame = Part.CFrame * CFrame.new(0, -2, 0);
            local v33 = TweenService:Create(Part, TweenInfo_new_ret, {
                CFrame = Part.CFrame * CFrame.new(0, 1.7, 0)
            });
            v33:Play();
            v33.Completed:Connect(function() -- Line: 215
                -- upvalues: Part (copy), TweenService (ref), Debris (ref)
                local u34 = math.random(2700, 3300) * 0.001;
                task.spawn(function() -- Line: 217
                    -- upvalues: u34 (copy), Part (ref), TweenService (ref), Debris (ref)
                    task.wait(u34);
                    local v35 = math.random(750, 1250) * 0.001;
                    TweenService:Create(Part, TweenInfo.new(4 * v35, Enum.EasingStyle.Circular, Enum.EasingDirection.In), {
                        CFrame = Part.CFrame * CFrame.new(0, 0, -5)
                    }):Play();
                    Debris:AddItem(Part, 5);
                end);
            end);
            local _ = i;
        end;
    end,

    textureflipbook = function(u36: userdata, u37: table, u38: number) -- Line: 236, Name: textureflipbook
        if not (u36 and (u36:IsA("Decal") or (u36:IsA("Beam") or u36:IsA("ParticleEmitter")))) then
            warn("Flipbook only works with instances that have a \'Texture\' property");

            return;
        end;

        if type(u37) ~= "table" or #u37 == 0 then
            warn("Flipbook requires a non-empty texture table");

            return;
        end;

        if u38 <= 0 then
            warn("Flipbook requires duration > 0");

            return;
        end;

        local os_clock_ret = os.clock();
        local u39 = #u37;
        local u40 = u38 / u39;
        task.spawn(function() -- Line: 257
            -- upvalues: os_clock_ret (copy), u38 (copy), u36 (copy), u37 (copy), u39 (copy), u40 (copy)
            while true do
                local v41 = os.clock() - os_clock_ret;

                if u38 <= v41 then
                    break;
                end;

                u36.Texture = u37[math.floor(v41 / u40) + 1];
                task.wait(0.01);
            end;

            u36.Texture = u37[u39];
        end);
    end,

    textureflipbookLoop = function(u42: userdata, u43: table, p44: number) -- Line: 276, Name: textureflipbookLoop
        -- upvalues: RunService (copy)
        if not (u42 and (u42:IsA("Decal") or (u42:IsA("Beam") or u42:IsA("ParticleEmitter")))) then
            warn("Flipbook only works with instances that have a \'Texture\' property");

            return;
        end;

        if type(u43) ~= "table" or #u43 == 0 then
            warn("Flipbook requires a non-empty texture table");

            return;
        end;

        if p44 > 0 then
            local u45 = #u43;
            local u46 = u45 / p44;
            local u48 = {
                _running = true,

                Stop = function(p47) -- Line: 296, Name: Stop
                    p47._running = false;
                end
            };
            task.spawn(function() -- Line: 300
                -- upvalues: u48 (copy), RunService (ref), u46 (copy), u45 (copy), u42 (copy), u43 (copy)
                local v49 = 0;
                local v50 = 1;

                while u48._running do
                    v49 = v49 + RunService.Heartbeat:Wait();
                    local math_floor_ret = math.floor(v49 * u46);

                    if math_floor_ret > 0 then
                        v50 = v50 + math_floor_ret;
                        v49 = v49 - math_floor_ret / u46;

                        if u45 < v50 then
                            v50 = (v50 - 1) % u45 + 1;
                        end;

                        u42.Texture = u43[v50];
                    end;
                end;
            end);

            return u48;
        end;

        warn("Flipbook requires duration > 0");
    end,

    TexturePreload = function(p51) -- Line: 328, Name: TexturePreload
        local Workspace = game:GetService("Workspace");
        local Folder = Instance.new("Folder");
        Folder.Name = "TextureParts";
        Folder.Parent = Workspace;
        print("Generating " .. #p51 .. " texture parts...");

        local function createPartWithDecal(p52, p53) -- Line: 344
            -- upvalues: Folder (copy)
            local Part = Instance.new("Part");
            Part.Name = "TexturePart_" .. tostring(p52):gsub("rbxassetid://", ""):gsub("rbxasset://textures/", "");
            Part.Size = Vector3.new(4, 4, 0.2);
            Part.Position = Vector3.new(0, -300, 0);
            Part.Anchored = true;
            Part.BrickColor = BrickColor.new("Medium stone grey");
            Part.Material = Enum.Material.SmoothPlastic;
            Part.Parent = Folder;
            local Decal = Instance.new("Decal");
            Decal.Name = "TextureDecal";
            Decal.Texture = p52;
            Decal.Face = Enum.NormalId.Front;
            Decal.Parent = Part;

            return Part;
        end;

        for i, v in ipairs(p51) do
            local math_floor_ret = math.floor((i - 1) / 5);
            createPartWithDecal(v, (Vector3.new((i - 1) % 5 * 1, 5, -math_floor_ret * 1)));
        end;

        print("Finished creating all texture parts!");
        print("Parts are organized in the \'" .. Folder.Name .. "\' folder in Workspace");
    end,

    RandomCFrame = function() -- Line: 390, Name: RandomCFrame
        local math_random_ret = math.random(-360, 360);
        local math_rad_ret = math.rad(math_random_ret);
        local math_random_ret2 = math.random(-360, 360);
        local math_rad_ret2 = math.rad(math_random_ret2);
        local math_random_ret3 = math.random(-360, 360);
        local math_rad_ret3 = math.rad(math_random_ret3);

        return CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3);
    end,

    beziertrailpart = function(p54: userdata, u55: vector, p56: number, p57: number) -- Line: 400, Name: beziertrailpart
        -- upvalues: TweenService (copy), Debris (copy)
        local math_random_ret = math.random(-75, 75);
        local math_rad_ret = math.rad(math_random_ret);
        local math_random_ret2 = math.random(-360, 360);
        local math_rad_ret2 = math.rad(math_random_ret2);
        local math_random_ret3 = math.random(-75, 75);
        local math_rad_ret3 = math.rad(math_random_ret3);
        local math_random_ret4 = math.random(-70, 70);
        local math_rad_ret4 = math.rad(math_random_ret4);
        local math_random_ret5 = math.random(-70, 70);
        local math_rad_ret5 = math.rad(math_random_ret5);
        local math_random_ret6 = math.random(-70, 70);
        local math_rad_ret6 = math.rad(math_random_ret6);
        local v58 = math.random(600, 800) / 1000;
        local u59 = p54:Clone();
        u59.CFrame = CFrame.new(u55) * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3) * CFrame.new(0, p57, 0);
        u59.CFrame = CFrame.lookAt(u59.Position, u55);
        local v60 = u59.CFrame * CFrame.Angles(math_rad_ret4, math_rad_ret5, math_rad_ret6) * CFrame.new(math.random(-10, 10), math.random(-10, 10), p57 * -1 / v58);
        local Position = u59.Position;
        local Position2 = v60.Position;
        local v61 = p56 * (math.random(800, 1200) / 1000);
        local TweenInfo_new_ret = TweenInfo.new(v61, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0);
        local NumberValue = Instance.new("NumberValue");
        local u62 = TweenService:Create(NumberValue, TweenInfo_new_ret, {
            Value = 1
        });
        NumberValue.Changed:Connect(function(p63) -- Line: 415
            -- upvalues: Position (copy), Position2 (copy), u55 (copy), u59 (copy)
            local v64 = 1 - p63;
            local v65 = v64 * v64 * Position + 2 * v64 * p63 * Position2 + p63 * p63 * u55;
            u59.CFrame = CFrame.new(v65, v65 + 2 * v64 * (Position2 - Position) + 2 * p63 * (u55 - Position2));
        end);
        u62.Completed:Once(function() -- Line: 420
            -- upvalues: NumberValue (copy), u62 (copy)
            NumberValue:Destroy();
            u62:Destroy();
        end);
        u59.Parent = workspace;
        u62:Play();
        local v66 = u59:FindFirstChildWhichIsA("Trail", true);
        Debris:AddItem(u59, v61 + (v66 and v66.Lifetime or 0) + 0.1);
    end,

    TimeScaleTween = function(p67: userdata, p68: number, u69: number, p70: number) -- Line: 430, Name: TimeScaleTween
        -- upvalues: TweenService (copy)
        local TweenInfo_new_ret = TweenInfo.new(p68, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);
        local TweenInfo_new_ret2 = TweenInfo.new(p70, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);
        local v71 = TweenService:Create(p67, TweenInfo_new_ret, {
            TimeScale = 0
        });
        local u72 = TweenService:Create(p67, TweenInfo_new_ret2, {
            TimeScale = 1
        });
        v71:Play();
        v71.Completed:Connect(function() -- Line: 445
            -- upvalues: u69 (copy), u72 (copy)
            task.wait(u69);
            u72:Play();
        end);
    end,

    MakeFlyingDebrispart = function(p73: userdata, p74, p75: number, p76: userdata, p77: number) -- Line: 453, Name: MakeFlyingDebrispart
        -- upvalues: Debris (copy)
        local v78 = p73:Clone();
        v78.CFrame = p74;
        v78.Parent = p76;
        local math_random_ret = math.random(p77 * -1, p77);
        local CFrame_Angles = CFrame.Angles;
        local math_rad_ret = math.rad(math_random_ret);
        local math_random_ret2 = math.random(-360, 360);
        local v79 = (p74 * CFrame_Angles(math_rad_ret, math.rad(math_random_ret2), (math.rad(math_random_ret)))).UpVector * 100;
        v78.Anchored = false;
        v78.AssemblyLinearVelocity = v79 * p75;
        Debris:AddItem(v78, 5);
    end,

    beamcrescent = function(p80: userdata, p81: number, p82: number, p83: number, p84: any) -- Line: 466, Name: beamcrescent
        -- upvalues: TweenService (copy), Debris (copy)
        p80.Parent = game.Workspace.Thrown;
        local TweenInfo_new_ret = TweenInfo.new(p81, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);
        local v85 = {
            CFrame = p80.CFrame * CFrame.Angles(0, math.rad(p83), 0) * CFrame.new(0, 0, p84)
        };
        local Descendants = p80:GetDescendants();

        for i = 1, #Descendants do
            local v86 = Descendants[i];
            local v87;

            if v86:IsA("Beam") then
                TweenService:Create(v86, TweenInfo_new_ret, {
                    Width0 = 0,
                    Width1 = 0,
                    CurveSize0 = v86.CurveSize0 * p82,
                    CurveSize1 = v86.CurveSize1 * p82
                }):Play();
                v87 = i;
            elseif v86:IsA("Attachment") then
                local CFrame2 = v86.CFrame;
                TweenService:Create(v86, TweenInfo_new_ret, {
                    CFrame = CFrame.new(CFrame2.Position * p82) * CFrame2.Rotation
                }):Play();
                v87 = i;
            else
                v87 = i;
            end;
        end;

        TweenService:Create(p80, TweenInfo_new_ret, v85):Play();
        Debris:AddItem(p80, 5);
    end,

    HighlightTween = function(p88: userdata, p89, p90, p91, p92, p93: number, p94: number) -- Line: 496, Name: HighlightTween
        -- upvalues: TweenService (copy), Debris (copy)
        local Highlight = Instance.new("Highlight", p88);
        Highlight.FillColor = p89;
        Highlight.OutlineColor = p90;
        Highlight.FillTransparency = p94;
        Highlight.OutlineTransparency = p94;
        TweenService:Create(Highlight, TweenInfo.new(p93, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out, 0, false, 0), {
            FillTransparency = 1,
            OutlineTransparency = 1,
            FillColor = p92,
            OutlineColor = p91
        }):Play();
        Debris:AddItem(Highlight, p93 + 0.1);
    end,

    RaycastBelow = function(p95, p96: any) -- Line: 515, Name: RaycastBelow
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = p96;

        return workspace:Raycast(p95.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);
    end,

    recolor = function(p97: userdata, u98) -- Line: 527, Name: recolor
        for _, descendant in ipairs(p97:GetDescendants()) do
            local success, result = pcall(function() -- Line: 530
                -- upvalues: descendant (copy)
                return descendant.Color;
            end);

            if success then
                if typeof(result) == "Color3" then
                    pcall(function() -- Line: 533
                        -- upvalues: descendant (copy), u98 (copy)
                        descendant.Color = u98;
                    end);
                elseif typeof(result) == "ColorSequence" then
                    local u99 = descendant;
                    local u100 = {};

                    for _, v in ipairs(result.Keypoints) do
                        table.insert(u100, ColorSequenceKeypoint.new(v.Time, u98));
                    end;

                    pcall(function() -- Line: 540
                        -- upvalues: u99 (copy), u100 (copy)
                        u99.Color = ColorSequence.new(u100);
                    end);
                end;
            end;
        end;
    end
};

function u101.WindBeams(p102: userdata, p103: number) -- Line: 548
    -- upvalues: TweenService (copy), u101 (copy)
    local Descendants = p102:GetDescendants();
    local TweenInfo_new_ret = TweenInfo.new(p103 * 0.75, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);
    local TweenInfo_new_ret2 = TweenInfo.new(p103, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out, 0, false, 0);

    for _, v in Descendants do
        if v:IsA("Attachment") then
            local CFrame2 = v.CFrame;
            v.CFrame = CFrame.new(0, 0, 0);
            TweenService:Create(v, TweenInfo_new_ret, {
                CFrame = CFrame2
            }):Play();
        end;
    end;

    for _, v in Descendants do
        if v:IsA("Beam") then
            local CurveSize0 = v.CurveSize0;
            local CurveSize1 = v.CurveSize1;
            local TextureSpeed = v.TextureSpeed;
            v.TextureSpeed = v.TextureSpeed * 2;
            TweenService:Create(v, TweenInfo_new_ret2, {
                TextureSpeed = TextureSpeed * 0.3,
                CurveSize0 = CurveSize0,
                CurveSize1 = CurveSize1
            }):Play();
            u101.tweenbeamtransparency(v, p103, 1);
        end;
    end;
end;

function u101.Modelscale(p104: userdata, p105: any) -- Line: 580
    local Model = Instance.new("Model");
    local Parent = p104.Parent;
    p104.Parent = Model;
    Model:ScaleTo(p105);
    p104.Parent = Parent;
    Model:Destroy();
end;

function u101.BeamScaleTween(p106: userdata, p107: number, p108: number) -- Line: 590
    -- upvalues: TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(p108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0);
    local Descendants = p106:GetDescendants();

    for _, v in Descendants do
        if v:IsA("Beam") then
            TweenService:Create(v, TweenInfo_new_ret, {
                CurveSize0 = v.CurveSize0 * p107,
                CurveSize1 = v.CurveSize1 * p107,
                Width0 = v.Width0 * p107,
                Width1 = v.Width1 * p107
            }):Play();
        end;
    end;

    for _, v in Descendants do
        if v:IsA("Attachment") then
            TweenService:Create(v, TweenInfo_new_ret, {
                CFrame = CFrame.new(v.Position * p107) * v.CFrame.Rotation
            }):Play();
        end;
    end;
end;

return u101;