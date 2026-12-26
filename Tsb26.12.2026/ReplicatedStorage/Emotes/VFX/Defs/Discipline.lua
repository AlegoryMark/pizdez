-- ModuleScript: Discipline
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Discipline

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local ts = p1.ts;

    return {
        CutsceneData = {
            Anim = 85604362925702,
            From = "HumanoidRootPart",
            NoLerp = true,
            Time = true,
            EndShake = 11,
            Offset = CFrame.Angles(0, 3.141592653589793, 0),
            Fov = script.Fovs.DisciplineFOV
        },

        Startup = function(p2) -- Line: 17, Name: Startup
            -- upvalues: script (copy), ts (copy)
            local Discipline = script.RealAssets.Discipline;
            local Char = p2.Char;
            local targChar = p2.targChar;
            local Character = game.Players.LocalPlayer.Character;
            local u3 = (Character == Char or Character == targChar) and true or Character == p2.CutsceneBind;
            local Folder = Instance.new("Folder");
            Folder.Name = "DisciplineVFX";
            Folder.Parent = workspace.Thrown;
            table.insert(p2.cleanup, Folder);
            local u4 = {};

            local function attach(p5, p6, p7) -- Line: 29
                -- upvalues: Folder (copy), u4 (copy)
                local v8 = p5:Clone();
                v8.Anchored = true;
                v8.CanCollide = false;
                v8.CanQuery = false;
                v8.CanTouch = false;
                v8.Parent = Folder;

                if p6 then
                    v8.CFrame = p6.CFrame * p7;
                    table.insert(u4, { v8, p6, p7 });
                end;

                return v8;
            end;

            local v9;

            if targChar then
                v9 = targChar:FindFirstChild("Head");
            else
                v9 = targChar;
            end;

            local u10 = attach(Discipline.Hit, Char:FindFirstChild("Left Arm"), CFrame.new(1.5, 0, -3, -1, 0, 0, 0, 1, 0, 0, 0, -1));
            local u11 = attach(Discipline.GettingHit, v9, CFrame.new(0, -1.5, 0));
            local u12 = attach(Discipline.Stars, v9, CFrame.new(
                -0.096,
                0.088,
                -0.02,
                0.997616172,
                -0.0417242423,
                -0.0549649484,
                0.0495636091,
                -0.120978378,
                0.99141705,
                -0.0480156913,
                -0.991777897,
                -0.118621975
            ));
            local cleanup = p2.cleanup;
            local RenderStepped = game:GetService("RunService").RenderStepped;
            table.insert(cleanup, RenderStepped:Connect(function() -- Line: 46
                -- upvalues: u4 (copy)
                for _, v in ipairs(u4) do
                    if v[2].Parent then
                        v[1].CFrame = v[2].CFrame * v[3];
                    end;
                end;
            end));
            local u13 = {};

            if v9 then
                for _, child in ipairs(Discipline.HeadFX:GetChildren()) do
                    local v14 = child:Clone();
                    v14.Parent = v9;
                    table.insert(p2.cleanup, v14);
                    table.insert(u13, v14);
                end;
            end;

            local u15 = {};

            local function emit(p16) -- Line: 63
                for _, descendant in ipairs(p16:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount") or 1);
                    end;
                end;
            end;

            local function enable(p17, p18) -- Line: 70
                for _, descendant in ipairs(p17:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = p18;
                    end;
                end;
            end;

            local function enableEmit(p19) -- Line: 77
                for _, v in ipairs(p19) do
                    for _, descendant in ipairs(v:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            local v20 = descendant:GetAttribute("EmitDelay") or 0.001;
                            local Attribute = descendant:GetAttribute("EmitCount");
                            local Attribute2 = descendant:GetAttribute("EmitDuration");

                            if Attribute then
                                task.delay(v20, function() -- Line: 85
                                    -- upvalues: descendant (copy), Attribute (copy)
                                    if descendant.Parent then
                                        descendant:Emit(Attribute);
                                    end;
                                end);
                            end;

                            if Attribute2 then
                                task.delay(v20, function() -- Line: 90
                                    -- upvalues: descendant (copy), Attribute2 (copy)
                                    if not descendant.Parent then
                                        return;
                                    end;

                                    descendant.Enabled = true;
                                    task.wait(Attribute2);

                                    if descendant.Parent then
                                        descendant.Enabled = false;
                                    end;
                                end);
                            end;
                        end;
                    end;
                end;
            end;

            for _, v in ipairs({ Char, targChar }) do
                if v then
                    local Highlight = Instance.new("Highlight");
                    Highlight.Name = "DisciplineHighlight";
                    Highlight.FillColor = Color3.new(0, 0, 0);
                    Highlight.OutlineColor = Color3.new(1, 1, 1);
                    Highlight.FillTransparency = 0;
                    Highlight.OutlineTransparency = 0.85;
                    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                    Highlight.Parent = v;
                    table.insert(p2.cleanup, Highlight);
                    table.insert(u15, Highlight);
                end;
            end;

            local u21 = {};
            local u22 = {};
            local u23, u24;

            if u3 then
                u23 = Instance.new("ScreenGui");
                u23.Name = "DisciplineLetterbox";
                u23.IgnoreGuiInset = true;
                u23.DisplayOrder = 50;
                u23.ResetOnSpawn = false;

                for _, v in ipairs({ 0, 1 }) do
                    local Frame = Instance.new("Frame");
                    Frame.Name = v == 0 and "Top" or "Bottom";
                    Frame.AnchorPoint = Vector2.new(0, v);
                    Frame.Position = UDim2.fromScale(0, v);
                    Frame.Size = UDim2.fromScale(1, 0);
                    Frame.BorderSizePixel = 0;
                    Frame.BackgroundColor3 = Color3.fromRGB(17, 17, 17);
                    Frame.Parent = u23;
                end;

                u23.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui");
                table.insert(p2.cleanup, u23);

                for _, child in ipairs(Discipline.ColorCorrections:GetChildren()) do
                    local v25 = child:Clone();
                    v25.Name = "DisciplineCC" .. child.Name;
                    v25.Enabled = false;
                    v25.Parent = game:GetService("Lighting");
                    table.insert(p2.cleanup, v25);
                    u21[child.Name] = v25;
                end;

                local v26 = Discipline.Kanji:Clone();
                v26.Anchored = true;
                v26.CanCollide = false;
                v26.CanQuery = false;
                v26.CanTouch = false;
                v26.Parent = Folder;
                u24 = v26;

                for _, child in ipairs(u24:GetChildren()) do
                    if child:IsA("Decal") then
                        local SurfaceGui = Instance.new("SurfaceGui");
                        SurfaceGui.Name = child.Name;
                        SurfaceGui.Face = child.Face;
                        SurfaceGui.LightInfluence = 0;
                        SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
                        SurfaceGui.PixelsPerStud = 20;
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
                        ImageLabel.Rotation = 90;
                        ImageLabel.Size = UDim2.fromScale(u24.Size.X / u24.Size.Z, u24.Size.Z / u24.Size.X);
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.Image = child.Texture;
                        ImageLabel.ImageColor3 = child.Color3;
                        ImageLabel.ImageTransparency = 1;
                        ImageLabel.Parent = SurfaceGui;
                        child:Destroy();
                        SurfaceGui.Parent = u24;
                    end;
                end;

                for _, v in ipairs({ -2, -1, 1, 2 }) do
                    local v27 = u24:Clone();
                    v27.Name = "KanjiTile";
                    v27.Parent = Folder;
                    table.insert(u22, { v27, v });
                end;
            else
                u24 = nil;
                u23 = nil;
            end;

            local u28 = {};
            local u29 = {};
            local u30 = false;

            local function hideMap(p31) -- Line: 181
                -- upvalues: u3 (copy), u30 (ref), u28 (copy), u29 (copy)
                if not u3 or u30 == p31 then
                    return;
                end;

                u30 = p31;

                if p31 then
                    local Map = workspace:FindFirstChild("Map");

                    if not Map then
                        return;
                    end;

                    for _, descendant in ipairs(Map:GetDescendants()) do
                        if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                            u28[descendant] = descendant.LocalTransparencyModifier;
                            descendant.LocalTransparencyModifier = 1;
                        elseif (descendant:IsA("SurfaceGui") or descendant:IsA("BillboardGui")) and descendant.Enabled then
                            u29[descendant] = true;
                            descendant.Enabled = false;
                        end;
                    end;

                    return;
                end;

                for i, v in pairs(u28) do
                    if i.Parent then
                        i.LocalTransparencyModifier = v;
                    end;
                end;

                table.clear(u28);

                for i in pairs(u29) do
                    if i.Parent then
                        i.Enabled = true;
                    end;
                end;

                table.clear(u29);
            end;

            local Folder2 = Instance.new("Folder");
            Folder2.Destroying:Connect(function() -- Line: 208
                -- upvalues: u3 (copy), u30 (ref), u28 (copy), u29 (copy)
                if u3 then
                    if u30 == false then
                        return;
                    end;

                    u30 = false;

                    for i, v in pairs(u28) do
                        if i.Parent then
                            i.LocalTransparencyModifier = v;
                        end;
                    end;

                    table.clear(u28);

                    for i in pairs(u29) do
                        if i.Parent then
                            i.Enabled = true;
                        end;
                    end;

                    table.clear(u29);
                end;
            end);
            table.insert(p2.cleanup, Folder2);
            local PrimaryPart = Char.PrimaryPart;
            local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(-1.5707963267948966, 0, -1.5707963267948966);

            local function kanjiAt(p32, p33) -- Line: 213
                -- upvalues: PrimaryPart (copy), CFrame_fromEulerAnglesXYZ_ret (copy)
                return PrimaryPart.CFrame * CFrame.new(p33 or -20.251, 0.272, p32) * CFrame_fromEulerAnglesXYZ_ret;
            end;

            local function cc(p34, p35) -- Line: 217
                -- upvalues: u21 (copy)
                if u21[p34] then
                    u21[p34].Enabled = p35;
                end;
            end;

            local function showKanji(p36, p37) -- Line: 220
                -- upvalues: u24 (ref), u22 (copy), hideMap (copy)
                if not u24 then
                    return;
                end;

                u24[p36].ImageLabel.ImageTransparency = p37 and 0 or 1;

                for _, v in ipairs(u22) do
                    v[1][p36].ImageLabel.ImageTransparency = p37 and 0 or 1;
                end;

                hideMap(p37);
            end;

            local function sample(p38, p39, p40) -- Line: 228
                -- upvalues: ts (ref)
                if p39 <= p38[1][1] then
                    return p38[1][p40];
                end;

                for i = 1, #p38 - 1 do
                    local v41 = p38[i];
                    local v42 = p38[i + 1];

                    if p39 < v42[1] then
                        local v43 = (p39 - v41[1]) / (v42[1] - v41[1]);

                        if v41.style then
                            v43 = ts:GetValue(v43, v41.style, v41.dir or Enum.EasingDirection.Out);
                        end;

                        return v41[p40] + (v42[p40] - v41[p40]) * v43;
                    end;

                    local _ = i;
                end;

                return p38[#p38][p40];
            end;

            local u44 = {
                { 0, -20.251, -2.483 },
                { 88, -20.251, -2.99 },
                { 103, -20.251, -2.483 },
                {
                    509,
                    -20.251,
                    -0.557,
                    style = Enum.EasingStyle.Back
                },
                { 512, -20.155, -1.425 },
                { 586, -19.892, -3.49 },
                { 588, -19.892, -9.2 },
                { 590, -19.892, -10.061 }
            };
            local Cubic = Enum.EasingStyle.Cubic;
            local InOut = Enum.EasingDirection.InOut;
            local u45 = {
                {
                    77,
                    0,
                    style = Cubic,
                    dir = InOut
                },
                {
                    93,
                    1,
                    style = Cubic,
                    dir = InOut
                },
                {
                    505,
                    1,
                    style = Cubic,
                    dir = InOut
                },
                {
                    506,
                    0,
                    style = Cubic,
                    dir = InOut
                },
                {
                    585,
                    0,
                    style = Cubic,
                    dir = InOut
                },
                {
                    588,
                    1,
                    style = Cubic,
                    dir = InOut
                }
            };
            local u46 = {
                {
                    0,
                    0,
                    style = Enum.EasingStyle.Sine
                },
                { 2, 0.14 },
                { 88, 0.14 },
                { 89, 0 },
                { 506, 0 },
                { 507, 0.14 },
                { 586, 0.14 },
                { 587, 0 }
            };
            local u47 = {};

            local function at(p48, p49) -- Line: 258
                -- upvalues: u47 (copy)
                table.insert(u47, { p48, p49 });
            end;

            table.insert(u47, { 0, function() -- Line: 261
                    -- upvalues: u21 (copy), u24 (ref), u22 (copy), hideMap (copy)
                    if u21["1"] then
                        u21["1"].Enabled = true;
                    end;

                    if not u24 then
                        return;
                    end;

                    u24.Decal.ImageLabel.ImageTransparency = 0;

                    for _, v in ipairs(u22) do
                        v[1].Decal.ImageLabel.ImageTransparency = 0;
                    end;

                    hideMap(true);
                end });
            table.insert(u47, { 87, function() -- Line: 262
                    -- upvalues: u24 (ref), u22 (copy), u3 (copy), u30 (ref), u28 (copy), u29 (copy)
                    if not u24 then
                        return;
                    end;

                    u24.Decal.ImageLabel.ImageTransparency = 1;

                    for _, v in ipairs(u22) do
                        v[1].Decal.ImageLabel.ImageTransparency = 1;
                    end;

                    if u3 then
                        if u30 == false then
                            return;
                        end;

                        u30 = false;

                        for i, v in pairs(u28) do
                            if i.Parent then
                                i.LocalTransparencyModifier = v;
                            end;
                        end;

                        table.clear(u28);

                        for i in pairs(u29) do
                            if i.Parent then
                                i.Enabled = true;
                            end;
                        end;

                        table.clear(u29);
                    end;
                end });
            table.insert(u47, { 89, function() -- Line: 263
                    -- upvalues: u21 (copy)
                    if u21["1"] then
                        u21["1"].Enabled = false;
                    end;
                end });
            table.insert(u47, { 91, function() -- Line: 264
                    -- upvalues: u21 (copy)
                    if u21["2"] then
                        u21["2"].Enabled = true;
                    end;
                end });
            table.insert(u47, { 92, function() -- Line: 265
                    -- upvalues: u21 (copy)
                    if u21["2"] then
                        u21["2"].Enabled = false;
                    end;

                    if u21["3"] then
                        u21["3"].Enabled = true;
                    end;
                end });
            table.insert(u47, { 93, function() -- Line: 266
                    -- upvalues: u21 (copy)
                    if u21["3"] then
                        u21["3"].Enabled = false;
                    end;

                    if u21["4"] then
                        u21["4"].Enabled = true;
                    end;
                end });
            table.insert(u47, { 94, function() -- Line: 267
                    -- upvalues: u21 (copy)
                    if u21["4"] then
                        u21["4"].Enabled = false;
                    end;
                end });
            table.insert(u47, { 506, function() -- Line: 268
                    -- upvalues: u21 (copy)
                    if u21["1"] then
                        u21["1"].Enabled = true;
                    end;
                end });
            table.insert(u47, { 507, function() -- Line: 269
                    -- upvalues: u24 (ref), u22 (copy), hideMap (copy)
                    if not u24 then
                        return;
                    end;

                    u24.Decal2.ImageLabel.ImageTransparency = 0;

                    for _, v in ipairs(u22) do
                        v[1].Decal2.ImageLabel.ImageTransparency = 0;
                    end;

                    hideMap(true);
                end });
            table.insert(u47, { 586, function() -- Line: 270
                    -- upvalues: u21 (copy)
                    if u21["1"] then
                        u21["1"].Enabled = false;
                    end;
                end });
            table.insert(u47, { 588, function() -- Line: 271
                    -- upvalues: u21 (copy)
                    if u21["2"] then
                        u21["2"].Enabled = true;
                    end;
                end });
            table.insert(u47, { 591, function() -- Line: 272
                    -- upvalues: u21 (copy)
                    if u21["2"] then
                        u21["2"].Enabled = false;
                    end;

                    if u21["3"] then
                        u21["3"].Enabled = true;
                    end;
                end });
            table.insert(u47, { 594, function() -- Line: 273
                    -- upvalues: u21 (copy), u24 (ref), u22 (copy), u3 (copy), u30 (ref), u28 (copy), u29 (copy)
                    if u21["3"] then
                        u21["3"].Enabled = false;
                    end;

                    if u21["4"] then
                        u21["4"].Enabled = true;
                    end;

                    if not u24 then
                        return;
                    end;

                    u24.Decal2.ImageLabel.ImageTransparency = 1;

                    for _, v in ipairs(u22) do
                        v[1].Decal2.ImageLabel.ImageTransparency = 1;
                    end;

                    if u3 then
                        if u30 == false then
                            return;
                        end;

                        u30 = false;

                        for i, v in pairs(u28) do
                            if i.Parent then
                                i.LocalTransparencyModifier = v;
                            end;
                        end;

                        table.clear(u28);

                        for i in pairs(u29) do
                            if i.Parent then
                                i.Enabled = true;
                            end;
                        end;

                        table.clear(u29);
                    end;
                end });
            table.insert(u47, { 597, function() -- Line: 274
                    -- upvalues: u21 (copy)
                    if u21["4"] then
                        u21["4"].Enabled = false;
                    end;
                end });
            local u50 = { { 506, 40, 20 }, { 507, 55, 25 } };

            for _, v in ipairs({ { 94, 156 }, { 194, 281 }, { 506, 516 } }) do
                table.insert(u47, { v[1], function() -- Line: 276
                        -- upvalues: emit (copy), u10 (copy), enable (copy)
                        emit(u10);
                        enable(u10, true);
                    end });
                table.insert(u47, { v[2], function() -- Line: 277
                        -- upvalues: enable (copy), u10 (copy)
                        enable(u10, false);
                    end });
            end;

            for _, v in ipairs({ 94, 96, 98, 100, 103, 105, 107, 109, 111, 115, 117, 119, 121, 125, 127, 129, 131, 133, 135, 137, 139, 141, 144, 146, 148, 150, 154, 156, 194, 199, 204, 209, 214, 216, 218, 220, 225, 230, 234, 236, 239, 244, 246, 251, 255, 259, 264, 266, 268, 272, 276, 280, 284, 507 }) do
                table.insert(u47, { v, function() -- Line: 280
                        -- upvalues: emit (copy), u11 (copy)
                        emit(u11);
                    end });
            end;

            table.insert(u47, { 386, function() -- Line: 282
                    -- upvalues: enableEmit (copy), u12 (copy)
                    enableEmit({ u12 });
                end });
            table.insert(u47, { 506, function() -- Line: 283
                    -- upvalues: enableEmit (copy), u12 (copy)
                    enableEmit({ u12 });
                end });
            table.insert(u47, { 530, function() -- Line: 284
                    -- upvalues: enableEmit (copy), u13 (copy), targChar (copy)
                    enableEmit(u13);
                    task.delay(0.87, function() -- Line: 294
                        -- upvalues: targChar (ref)
                        if targChar and targChar.Parent then
                            local Head = targChar:FindFirstChild("Head");

                            if Head and Head.Parent then
                                Head.Transparency = 1;
                                local v51 = Head:FindFirstChildOfClass("Decal");

                                if v51 then
                                    v51.Transparency = 1;
                                end;

                                local v52 = tostring(targChar) == "Weakest Dummy" and targChar:FindFirstChild("Hair");

                                if v52 then
                                    v52:FindFirstChildOfClass("MeshPart").Transparency = 1;
                                end;

                                for _, descendant in pairs(targChar:GetDescendants()) do
                                    if descendant:IsA("Accessory") then
                                        local Handle = descendant:FindFirstChild("Handle");

                                        if Handle and descendant:FindFirstChild("HatAttachment") then
                                            Handle.Transparency = 1;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end);
                end });
            table.sort(u47, function(p53, p54) -- Line: 327
                return p53[1] < p54[1];
            end);
            local RealAnim = p2.RealAnim;
            local u55 = nil;
            local u56 = 1;
            local cleanup2 = p2.cleanup;
            local RenderStepped2 = game:GetService("RunService").RenderStepped;
            table.insert(cleanup2, RenderStepped2:Connect(function() -- Line: 332
                -- upvalues: RealAnim (copy), u55 (ref), Char (copy), u47 (copy), u56 (ref), u24 (ref), sample (copy), u44 (copy), PrimaryPart (copy), CFrame_fromEulerAnglesXYZ_ret (copy), u50 (copy), u22 (copy), u45 (copy), u15 (copy), u23 (ref), u46 (copy)
                if not RealAnim.IsPlaying then
                    return;
                end;

                local TimePosition = RealAnim.TimePosition;
                local v57 = TimePosition * 60;

                if not (u55 and u55.IsPlaying) then
                    for _, child in ipairs(Char:GetChildren()) do
                        local v58 = child:GetAttribute("CameraModel") and child:FindFirstChildOfClass("AnimationController");

                        if v58 then
                            v58 = v58:GetPlayingAnimationTracks()[1];
                        end;

                        if v58 then
                            u55 = v58;
                        end;
                    end;
                end;

                if u55 and (u55.IsPlaying and (u55.Length > 0 and (TimePosition < u55.Length and math.abs(u55.TimePosition - TimePosition) > 0.016666666666666666))) then
                    u55.TimePosition = TimePosition;
                end;

                while u47[u56] and u47[u56][1] <= v57 do
                    u47[u56][2]();
                    u56 = u56 + 1;
                end;

                if u24 then
                    local v59 = sample(u44, v57, 3);
                    local v60 = sample(u44, v57, 2);
                    u24.CFrame = PrimaryPart.CFrame * CFrame.new(v60 or -20.251, 0.272, v59) * CFrame_fromEulerAnglesXYZ_ret;
                    local v61 = sample(u50, v57, 2);
                    local v62 = sample(u50, v57, 3);
                    local Vector3_new_ret = Vector3.new(v61, 1, v62);

                    if u24.Size ~= Vector3_new_ret then
                        u24.Size = Vector3_new_ret;

                        for _, child in ipairs(u24:GetChildren()) do
                            if child:IsA("SurfaceGui") then
                                child.ImageLabel.Size = UDim2.fromScale(Vector3_new_ret.X / Vector3_new_ret.Z, Vector3_new_ret.Z / Vector3_new_ret.X);
                            end;
                        end;
                    end;

                    for _, v in ipairs(u22) do
                        local v63 = v[1];
                        v63.CFrame = u24.CFrame * CFrame.new(v[2] * Vector3_new_ret.X, 0, 0);

                        if v63.Size ~= Vector3_new_ret then
                            v63.Size = Vector3_new_ret;

                            for _, child in ipairs(v63:GetChildren()) do
                                if child:IsA("SurfaceGui") then
                                    child.ImageLabel.Size = UDim2.fromScale(Vector3_new_ret.X / Vector3_new_ret.Z, Vector3_new_ret.Z / Vector3_new_ret.X);
                                end;
                            end;
                        end;
                    end;
                end;

                local v64 = sample(u45, v57, 2);
                local v65 = v57 >= 1 and v57 < 93 and true or v57 >= 506;

                for _, v in ipairs(u15) do
                    v.Enabled = v65;
                    v.FillTransparency = v64;
                    v.OutlineTransparency = 0.85 + 0.15 * v64;
                end;

                if u23 then
                    local v66 = sample(u46, v57, 2);
                    u23.Top.Size = UDim2.fromScale(1, v66);
                    u23.Bottom.Size = UDim2.fromScale(1, v66);
                end;
            end));
        end
    };
end;