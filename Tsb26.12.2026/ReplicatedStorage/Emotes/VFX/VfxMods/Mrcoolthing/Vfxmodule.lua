-- ModuleScript: Vfxmodule
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Mrcoolthing/Vfxmodule

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local script_Bezier = require(script.Bezier);

return {
    worldpreload = function() -- Line: 12, Name: worldpreload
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

    Closebeam = function(p1: userdata, p2: number) -- Line: 35, Name: Closebeam
        -- upvalues: TweenService (copy)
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
    end,

    CloseAndMovebeam = function(p3: userdata, p4: number, p5: number) -- Line: 55, Name: CloseAndMovebeam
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

    tweenbeamtransparency = function(u6, u7, u8) -- Line: 81, Name: tweenbeamtransparency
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
        u11 = RunService.Heartbeat:Connect(function(p12) -- Line: 91
            -- upvalues: u6 (copy), u11 (ref), u10 (ref), u9 (copy), u8 (copy), u7 (copy)
            if not (u6 and u6.Parent) then
                u11:Disconnect();

                return;
            end;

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

    TweenTrailLifetime = function(u16, u17, u18) -- Line: 128, Name: TweenTrailLifetime
        -- upvalues: RunService (copy)
        local u19;

        if typeof(u16.Lifetime) == "NumberRange" then
            u19 = u16.Lifetime.Min;
        else
            u19 = u16.Lifetime;
        end;

        local u20 = 0;
        local u21 = nil;
        u21 = RunService.Heartbeat:Connect(function(p22) -- Line: 139
            -- upvalues: u16 (copy), u21 (ref), u20 (ref), u17 (copy), u19 (ref), u18 (copy)
            if not (u16 and u16.Parent) then
                u21:Disconnect();

                return;
            end;

            u20 = u20 + p22;
            local math_clamp_ret = math.clamp(u20 / u17, 0, 1);
            u16.Lifetime = u19 + (u18 - u19) * math_clamp_ret;

            if u17 <= u20 then
                u16.Lifetime = u18;
                u21:Disconnect();
            end;
        end);
    end,

    EmitAttributes = function(p23) -- Line: 159, Name: EmitAttributes
        for _, descendant in pairs(p23:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitCount") then
                local Attribute = descendant:GetAttribute("EmitDelay");
                local Attribute2 = descendant:GetAttribute("EmitCount");
                local Attribute3 = descendant:GetAttribute("EmitDuration");

                if Attribute3 and Attribute3 > 0 then
                    if Attribute and Attribute > 0 then
                        task.delay(Attribute, function() -- Line: 168
                            -- upvalues: descendant (copy), Attribute3 (copy)
                            descendant.Enabled = true;
                            task.delay(Attribute3, function() -- Line: 170
                                -- upvalues: descendant (ref)
                                descendant.Enabled = false;
                            end);
                        end);
                    else
                        descendant.Enabled = true;
                        task.delay(Attribute3, function() -- Line: 176
                            -- upvalues: descendant (copy)
                            descendant.Enabled = false;
                        end);
                    end;
                elseif Attribute and Attribute > 0 then
                    task.delay(Attribute, function() -- Line: 183
                        -- upvalues: descendant (copy), Attribute2 (copy)
                        descendant:Emit(Attribute2);
                    end);
                else
                    descendant:Emit(Attribute2);
                end;
            end;
        end;
    end,

    Crater = function(p24: any, p25: any, p26: any, p27: any, p28: any, p29: userdata) -- Line: 195, Name: Crater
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
            Part.Parent = workspace.Thrown;
            Part.Material = p29.Material;
            Part.Color = p29.Color;
            Part.CFrame = p24 * CFrame.Angles(0, math.rad(math_random_ret), 0) * CFrame.Angles(0, math.rad(v31), 0) * CFrame.new(0, 0, p26) * CFrame.Angles(0.7853981633974483, 0, 0);
            v31 = v31 + v30;
            Part.CFrame = Part.CFrame * CFrame.new(0, -2, 0);
            local v33 = TweenService:Create(Part, TweenInfo_new_ret, {
                CFrame = Part.CFrame * CFrame.new(0, 1.7, 0)
            });
            v33:Play();
            local u34 = nil;
            u34 = v33.Completed:Connect(function() -- Line: 229
                -- upvalues: u34 (ref), Part (copy), TweenService (ref), Debris (ref)
                u34:Disconnect();
                local u35 = math.random(2700, 3300) * 0.001;
                task.spawn(function() -- Line: 232
                    -- upvalues: u35 (copy), Part (ref), TweenService (ref), Debris (ref)
                    task.wait(u35);

                    if not (Part and Part.Parent) then
                        return;
                    end;

                    local v36 = math.random(750, 1250) * 0.001;
                    TweenService:Create(Part, TweenInfo.new(4 * v36, Enum.EasingStyle.Circular, Enum.EasingDirection.In), {
                        CFrame = Part.CFrame * CFrame.new(0, 0, -5)
                    }):Play();
                    Debris:AddItem(Part, 5);
                end);
            end);
            local _ = i;
        end;
    end,

    textureflipbook = function(u37: userdata, u38: table, u39: number, u40: function?) -- Line: 258, Name: textureflipbook
        if not (u37 and (u37:IsA("Decal") or (u37:IsA("Beam") or u37:IsA("ParticleEmitter")))) then
            warn("Flipbook only works with instances that have a \'Texture\' property");

            return;
        end;

        if type(u38) ~= "table" or #u38 == 0 then
            warn("Flipbook requires a non-empty texture table");

            return;
        end;

        if u39 <= 0 then
            warn("Flipbook requires duration > 0");

            return;
        end;

        local os_clock_ret = os.clock();
        local u41 = #u38;
        local u42 = u39 / u41;
        task.spawn(function() -- Line: 277
            -- upvalues: u37 (copy), os_clock_ret (copy), u39 (copy), u40 (copy), u38 (copy), u41 (copy), u42 (copy)
            while u37 and u37.Parent do
                local v43 = os.clock() - os_clock_ret;

                if u39 <= v43 then
                    if u40 then
                        pcall(u40);

                        return;
                    end;

                    u37.Texture = u38[u41];

                    return;
                end;

                u37.Texture = u38[math.floor(v43 / u42) + 1];
                task.wait(0.01);
            end;
        end);
    end,

    textureflipbookLoop = function(u44: userdata, u45: table, p46: number) -- Line: 306, Name: textureflipbookLoop
        -- upvalues: RunService (copy)
        if not (u44 and (u44:IsA("Decal") or (u44:IsA("Beam") or u44:IsA("ParticleEmitter")))) then
            warn("Flipbook only works with instances that have a \'Texture\' property");

            return;
        end;

        if type(u45) ~= "table" or #u45 == 0 then
            warn("Flipbook requires a non-empty texture table");

            return;
        end;

        if p46 > 0 then
            local u47 = #u45;
            local u48 = u47 / p46;
            local u50 = {
                _running = true,

                Stop = function(p49) -- Line: 326, Name: Stop
                    p49._running = false;
                end
            };
            task.spawn(function() -- Line: 330
                -- upvalues: u50 (copy), u44 (copy), RunService (ref), u48 (copy), u47 (copy), u45 (copy)
                local v51 = 0;
                local v52 = 1;

                while u50._running do
                    if not (u44 and u44.Parent) then
                        u50._running = false;

                        return;
                    end;

                    v51 = v51 + RunService.Heartbeat:Wait();
                    local math_floor_ret = math.floor(v51 * u48);

                    if math_floor_ret > 0 then
                        v52 = v52 + math_floor_ret;
                        v51 = v51 - math_floor_ret / u48;

                        if u47 < v52 then
                            v52 = (v52 - 1) % u47 + 1;
                        end;

                        u44.Texture = u45[v52];
                    end;
                end;
            end);

            return u50;
        end;

        warn("Flipbook requires duration > 0");
    end,

    TexturePreload = function(p53) -- Line: 364, Name: TexturePreload
        local Workspace = game:GetService("Workspace");
        local Folder = Instance.new("Folder");
        Folder.Name = "TextureParts";
        Folder.Parent = Workspace;
        print("Generating " .. #p53 .. " texture parts...");

        local function createPartWithDecal(p54, p55) -- Line: 380
            -- upvalues: Folder (copy)
            local Part = Instance.new("Part");
            Part.Name = "TexturePart_" .. tostring(p54):gsub("rbxassetid://", ""):gsub("rbxasset://textures/", "");
            Part.Size = Vector3.new(4, 4, 0.2);
            Part.Position = Vector3.new(0, -300, 0);
            Part.Anchored = true;
            Part.BrickColor = BrickColor.new("Medium stone grey");
            Part.Material = Enum.Material.SmoothPlastic;
            Part.Parent = Folder;
            local Decal = Instance.new("Decal");
            Decal.Name = "TextureDecal";
            Decal.Texture = p54;
            Decal.Face = Enum.NormalId.Front;
            Decal.Parent = Part;

            return Part;
        end;

        for i, v in ipairs(p53) do
            local math_floor_ret = math.floor((i - 1) / 5);
            createPartWithDecal(v, (Vector3.new((i - 1) % 5 * 1, 5, -math_floor_ret * 1)));
        end;

        print("Finished creating all texture parts!");
        print("Parts are organized in the \'" .. Folder.Name .. "\' folder in Workspace");
    end,

    RandomCFrame = function() -- Line: 426, Name: RandomCFrame
        local math_random_ret = math.random(-360, 360);
        local math_rad_ret = math.rad(math_random_ret);
        local math_random_ret2 = math.random(-360, 360);
        local math_rad_ret2 = math.rad(math_random_ret2);
        local math_random_ret3 = math.random(-360, 360);
        local math_rad_ret3 = math.rad(math_random_ret3);

        return CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3);
    end,

    beziertrailpart = function(p56: userdata, p57: vector, p58: number, p59: number) -- Line: 436, Name: beziertrailpart
        -- upvalues: script_Bezier (copy)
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
        local v60 = math.random(600, 800) / 1000;
        local u61 = p56:Clone();
        CFrame.new(p57);
        u61.CFrame = CFrame.new(p57) * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3) * CFrame.new(0, p59, 0);
        u61.CFrame = CFrame.lookAt(u61.Position, p57);
        local v62 = u61.CFrame * CFrame.Angles(math_rad_ret4, math_rad_ret5, math_rad_ret6) * CFrame.new(math.random(-10, 10), math.random(-10, 10), p59 * -1 / v60);
        local v63 = script_Bezier.new(u61.Position, v62.Position, p57);
        local v64 = p58 * (math.random(800, 1200) / 1000);
        local v65 = v63:CreateCFrameTween(u61, { "CFrame" }, (TweenInfo.new(v64, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)));
        u61.Parent = workspace.Thrown;
        task.delay(v64 + 0.4, function() -- Line: 456
            -- upvalues: u61 (copy)
            if u61 and u61.Parent then
                u61:Destroy();
            end;
        end);
        v65:Play();
    end,

    TimeScaleTween = function(p66: userdata, p67: number, u68: number, p69: number) -- Line: 466, Name: TimeScaleTween
        -- upvalues: TweenService (copy)
        local TweenInfo_new_ret = TweenInfo.new(p67, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);
        local TweenInfo_new_ret2 = TweenInfo.new(p69, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);
        local v70 = TweenService:Create(p66, TweenInfo_new_ret, {
            TimeScale = 0
        });
        local u71 = TweenService:Create(p66, TweenInfo_new_ret2, {
            TimeScale = 1
        });
        v70:Play();
        v70.Completed:Connect(function() -- Line: 481
            -- upvalues: u68 (copy), u71 (copy)
            task.wait(u68);
            u71:Play();
        end);
    end,

    WindringPreset = function(p72, p73, p74, p75) -- Line: 488, Name: WindringPreset
        -- upvalues: TweenService (copy)
        TweenService:Create(p72, TweenInfo.new(p73, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0), {
            Transparency = 1,
            Size = p74,
            CFrame = p72.CFrame * p75
        }):Play();
    end,

    MakeFlyingDebrispart = function(p76: userdata, p77, p78: number, p79: userdata, p80: number) -- Line: 502, Name: MakeFlyingDebrispart
        -- upvalues: Debris (copy)
        local v81 = p76:Clone();
        v81.CFrame = p77;
        v81.Parent = p79;
        local math_random_ret = math.random(p80 * -1, p80);
        local CFrame_Angles = CFrame.Angles;
        local math_rad_ret = math.rad(math_random_ret);
        local math_random_ret2 = math.random(-360, 360);
        local v82 = (p77 * CFrame_Angles(math_rad_ret, math.rad(math_random_ret2), (math.rad(math_random_ret)))).UpVector * 100;
        v81.Anchored = false;
        v81.AssemblyLinearVelocity = v82 * p78;
        Debris:AddItem(v81, 5);
    end
};