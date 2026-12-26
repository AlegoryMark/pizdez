-- ModuleScript: E16_E19
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Effects/E16_E19

-- Decompiled with Potassium's decompiler.

local v1 = {};

for _, v in ipairs({
    (function(...) -- Line: 3
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local rnum = Shared.rnum;
        local ray = Shared.ray;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local PlayAttachment = Shared.PlayAttachment;

        return {
            PinpointFinisher = function(p2, p3, p4, p5) -- Line: 21, Name: PinpointFinisher
                -- upvalues: Shared (copy), smartEmit (copy), rnum (copy), PlayTween (copy), plr (copy), CONTINUE (copy)
                local Bind = p2.Bind;
                local root = p2.root;
                local char = p2.char;
                shared.sfx({
                    SoundId = "rbxassetid://15436803519",
                    Volume = 2,
                    Parent = root
                }):Play();
                local PlayFlipBook = Shared.PlayFlipBook;

                local function u7(p6) -- Line: 35
                    -- upvalues: smartEmit (ref)
                    for _, descendant in pairs(p6:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            task.delay(descendant:GetAttribute("EmitDelay") or 0, function() -- Line: 38
                                -- upvalues: smartEmit (ref), descendant (copy)
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end);
                        end;
                    end;
                end;

                local function Slash(p8, p9, p10, p11) -- Line: 45
                    -- upvalues: u7 (copy), rnum (ref), PlayTween (ref)
                    local v12 = game.ReplicatedStorage.Resources.PinpointFinisher.SlashMesh:Clone();
                    game.Debris:AddItem(v12, 0.24);
                    v12.CFrame = p9;
                    local Mesh = v12.Mesh;
                    Mesh.Scale = Vector3.new(0.1, 1, 0.1) * p8;

                    if p10 then
                        local v13 = game.ReplicatedStorage.Resources.PinpointFinisher.Bruh:Clone();
                        game:GetService("Debris"):AddItem(v13, 1);
                        v13:SetPrimaryPartCFrame(p9);
                        v13.Parent = workspace.Thrown;
                        v13:ScaleTo(p8 * 0.8);
                        u7(v13);
                        local v14 = game.ReplicatedStorage.Resources.PinpointFinisher.Bruh2:Clone();
                        game:GetService("Debris"):AddItem(v14, 1);
                        v14:SetPrimaryPartCFrame(p9);
                        v14.Parent = workspace.Thrown;
                        v14:ScaleTo(p8 * 0.8);
                        u7(v14);
                    end;

                    v12.Parent = workspace.Thrown;

                    if p11 then
                        v12.Size = v12.Size + Vector3.new(0, p11, 0);
                    end;

                    local v15 = rnum(0.03, 0.08);
                    PlayTween(Mesh, {
                        EasingStyle = "StandardProductive",
                        EasingDirection = "Out",
                        Time = v15,
                        Goal = {
                            Scale = Vector3.new(0, 7, 0) * p8
                        }
                    });

                    if false then
                        local v16 = game.ReplicatedStorage.Resources.PinpointFinisher.SlashWind:Clone();
                        game.Debris:AddItem(v16, v15 * 3);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(-360, 360);
                        local math_rad_ret = math.rad(math_random_ret);
                        local math_random_ret2 = math.random(-360, 360);
                        local math_rad_ret2 = math.rad(math_random_ret2);
                        local math_random_ret3 = math.random(-360, 360);
                        v16.CFrame = p9 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                        v16.Parent = workspace.Thrown;
                        PlayTween(v16, {
                            EasingStyle = "StandardProductive",
                            EasingDirection = "Out",
                            Time = v15 * 3,
                            Goal = {
                                Transparency = 1,
                                Size = v16.Size + Vector3.new(15, 4, 15) * p8
                            }
                        });
                    end;
                end;

                local function SlashGlass(p17, p18, p19, p20) -- Line: 90
                    -- upvalues: u7 (copy), rnum (ref), PlayTween (ref)
                    local v21 = game.ReplicatedStorage.Resources.PinpointFinisher.SlashMeshGL:Clone();
                    game.Debris:AddItem(v21, 0.24);
                    local v22 = game.ReplicatedStorage.Resources.PinpointFinisher.SlashWindGL:Clone();
                    game.Debris:AddItem(v22, 0.24);
                    v21.CFrame = p18;
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(-360, 360);
                    local math_rad_ret = math.rad(math_random_ret);
                    local math_random_ret2 = math.random(-360, 360);
                    local math_rad_ret2 = math.rad(math_random_ret2);
                    local math_random_ret3 = math.random(-360, 360);
                    v22.CFrame = p18 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                    local Mesh = v21.Mesh;
                    Mesh.Scale = Vector3.new(0.1, 1, 0.1) * p17;

                    if p19 then
                        local v23 = game.ReplicatedStorage.Resources.PinpointFinisher.Bruh:Clone();
                        game.Debris:AddItem(v23, 1);
                        v23:SetPrimaryPartCFrame(p18);
                        v23.Parent = workspace.Thrown;
                        v23:ScaleTo(p17 * 0.3);
                        u7(v23);
                        local v24 = game.ReplicatedStorage.Resources.PinpointFinisher.Bruh2:Clone();
                        game.Debris:AddItem(v24, 1);
                        v24:SetPrimaryPartCFrame(p18);
                        v24.Parent = workspace.Thrown;
                        v24:ScaleTo(p17 * 0.3);
                        u7(v24);
                    end;

                    v22.Parent = workspace.Thrown;
                    v21.Parent = workspace.Thrown;

                    if p20 then
                        v21.Size = v21.Size + Vector3.new(0, p20, 0);
                    end;

                    local v25 = rnum(0.03, 0.08);
                    PlayTween(Mesh, {
                        EasingStyle = "StandardProductive",
                        EasingDirection = "Out",
                        Time = v25,
                        Goal = {
                            Scale = Vector3.new(0, 7, 0) * p17
                        }
                    });
                    PlayTween(v22, {
                        EasingStyle = "StandardProductive",
                        EasingDirection = "Out",
                        Time = v25 * 3,
                        Goal = {
                            Transparency = 1,
                            Size = v22.Size + Vector3.new(15, 4, 15) * p17
                        }
                    });
                end;

                task.wait(0.8);

                if not Bind.Parent then
                    return;
                end;

                local v26 = char:FindFirstChild("#KATANAWEAPON");

                if v26 then
                    v26 = v26:FindFirstChild("Cube.001");
                end;

                local v27 = game.ReplicatedStorage.Resources.Windy:Clone();
                game:GetService("Debris"):AddItem(v27, 10);
                v27:SetPrimaryPartCFrame(root.CFrame * CFrame.new(0, -root.Size.Y * rnum(1.1, 1.5), 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                v27.Parent = workspace.Thrown;
                v27:ScaleTo(2);
                u7(v27);
                local u28 = {};
                task.delay(6, function() -- Line: 146
                    -- upvalues: u28 (copy)
                    for _, v in pairs(u28) do
                        v:Destroy();
                    end;
                end);
                local v29 = game.ReplicatedStorage.Resources.PinpointFinisher.NewSlash:Clone();
                table.insert(u28, v29);
                local Folder = v29.NewSlash.Folder;
                local u30 = {};

                for i = 1, #Folder:GetChildren(), 3 do
                    local v31 = Folder:FindFirstChild((tostring(i))) or Folder:GetChildren()[#Folder:GetChildren()];
                    table.insert(u30, v31.Texture);
                    local _ = i;
                end;

                Folder:Destroy();
                local v32 = tick();

                while Bind.Parent do
                    local v33 = tick() - v32;

                    if v33 > 1.2 or not Bind.Parent then
                        break;
                    end;

                    local v34 = 1;

                    if v33 > 0.1 then
                        v34 = v34 + math.random(1, 2);
                    end;

                    for i = 1, v34 do
                        local v35 = v29:Clone();
                        table.insert(u28, v35);
                        v35:ScaleTo(rnum(0.5, 1.1));

                        if math.random(1, 2) == 1 then
                            local v36 = root.CFrame * CFrame.new(rnum(-0.5, 0.5), 0, math.random(-4, -1.5));
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(-15, 15);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(-90, -45);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(-80, 80);
                            v35:SetPrimaryPartCFrame(v36 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                        else
                            local v37 = root.CFrame * CFrame.new(rnum(-0.5, 0.5), 0, math.random(-4, -1.5));
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(-15, 15);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(45, 90);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(-80, 80);
                            v35:SetPrimaryPartCFrame(v37 * CFrame_Angles(math_rad_ret, math_rad_ret2, math.rad(math_random_ret3) + 3.141592653589793));
                        end;

                        v35.Parent = workspace.Thrown;

                        if math.random(1, 2) == 1 then
                            Slash(rnum(2, 3), v35.PrimaryPart.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0), true);

                            if math.random(1, 5) == 1 then
                                SlashGlass(rnum(3, 4), v35.PrimaryPart.CFrame, true);
                                local v38 = game.ReplicatedStorage.Resources.PinpointFinisher.Slash:Clone();
                                table.insert(u28, v38);
                                game:GetService("Debris"):AddItem(v38, 1);
                                v38:SetPrimaryPartCFrame(v35.PrimaryPart.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0));
                                v38.Parent = workspace.Thrown;
                                v38:ScaleTo(rnum(0.5, 1.5));
                                u7(v38);
                            end;
                        end;

                        if root and root.Parent == plr.Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 0.75
                            });
                        end;

                        local NewSlash = v35.NewSlash;
                        task.spawn(function() -- Line: 205
                            -- upvalues: u30 (copy), NewSlash (copy)
                            for _, v in pairs(u30) do
                                NewSlash.Decal.Texture = v;
                                game:GetService("RunService").RenderStepped:Wait();
                            end;

                            NewSlash:Destroy();
                        end);
                        local _ = i;
                    end;

                    task.wait(0.02);
                end;

                if not Bind.Parent then
                    return;
                end;

                u7(v27);

                for _, descendant in pairs(v27:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                local v39 = game.ReplicatedStorage.Resources.PinpointFinisher.GlintTime:Clone();
                table.insert(u28, v39);
                local Weld = Instance.new("Weld");
                Weld.Part0 = v39;
                Weld.Part1 = v26;
                Weld.Parent = v39;
                v39.Parent = workspace.Thrown;
                u7(v39);
                task.wait(0.25);

                if not Bind.Parent then
                    return;
                end;

                local v40 = game.ReplicatedStorage.Resources.PinpointFinisher.MeshTest:Clone();
                table.insert(u28, v40);
                v40.CFrame = root.CFrame * CFrame.new(3.5, -10, -2.5) * CFrame.Angles(0, 0, -1.3089969389957472);
                v40.Parent = workspace.Thrown;
                PlayFlipBook({
                    DWC = true,
                    FPS = 1,
                    Delta = "Step",
                    Mesh = v40
                });
                SlashGlass(4, v40.CFrame, true);
                Slash(4, v40.CFrame, true);
                v27:ScaleTo(2.5);
                u7(v27);

                if root and root.Parent == plr.Character then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 1,
                        Last = 1
                    });
                end;

                task.wait(0.15);

                if Bind.Parent then
                    if root and root.Parent == plr.Character then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = 8
                        });
                    end;

                    (function(p41) -- Line: 272, Name: CoolSlash
                        -- upvalues: u28 (copy), rnum (ref), PlayTween (ref)
                        local Anchor = p41.Anchor;
                        local v42 = p41.Offset or 10;

                        for i = 1, p41.Itterations or 15 do
                            local _ = i;

                            for i2 = 1, math.random(1, 3) do
                                local v43 = game.ReplicatedStorage.Resources.PinpointFinisher.CoolSlash:Clone();
                                table.insert(u28, v43);
                                v43.A1.CFrame = v43.A0.CFrame;
                                local v44 = Anchor * CFrame.new(rnum(-v42, v42), rnum(-v42, v42), rnum(-v42, v42));
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(-360, 360);
                                local math_rad_ret = math.rad(math_random_ret);
                                local math_random_ret2 = math.random(-360, 360);
                                local math_rad_ret2 = math.rad(math_random_ret2);
                                local math_random_ret3 = math.random(-360, 360);
                                local v45 = v44 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                                local v46 = rnum(v42 * 1.5, v42 * 2);
                                v43.CFrame = v45;
                                v43.Beam.Width0 = rnum(0.1, 0.6);
                                v43.Beam.Width1 = rnum(0.1, 0.6);
                                v43.A0.CFrame = CFrame.new(0, -v46 * 2.5, 0);
                                v43.A1.CFrame = CFrame.new(0, v46 * 2.5, 0);
                                v43.Parent = workspace.Thrown;
                                PlayTween(v43.Beam, {
                                    EasingStyle = "Linear",
                                    Time = rnum(0.1, 0.15),
                                    Goal = {
                                        Width0 = 0,
                                        Width1 = 0
                                    }
                                });
                                PlayTween(v43.A1, {
                                    EasingStyle = "Linear",
                                    Time = rnum(0.05, 0.1),
                                    Goal = {
                                        CFrame = CFrame.new(0, v46 * 2.5, 0)
                                    }
                                });
                                PlayTween(v43.A0, {
                                    EasingStyle = "Linear",
                                    Time = rnum(0.05, 0.1),
                                    Goal = {
                                        CFrame = CFrame.new(0, -v46 * 2.5, 0)
                                    }
                                });
                                game.Debris:AddItem(v43, 0.1);
                                local _ = i2;
                            end;
                        end;
                    end)({
                        Offset = 5,
                        Itterations = 5,
                        Anchor = root.CFrame * CFrame.new(0, 0, -5)
                    });
                    u7(v27);
                    SlashGlass(2, v40.CFrame, false);
                    Slash(2, v40.CFrame, false);
                    local u47 = game.ReplicatedStorage.Resources.PinpointFinisher.BallGl:Clone();
                    table.insert(u28, u47);
                    u47.CFrame = root.CFrame * CFrame.new(0, 0, -5);
                    u47.Parent = workspace.Thrown;
                    u47.Size = Vector3.new(15, 15, 15);
                    PlayTween(u47, {
                        Time = 0.3,
                        EasingStyle = "StandardProductive",
                        Goal = {
                            Size = Vector3.new(35, 35, 35)
                        }
                    });
                    PlayTween(u47, {
                        Time = 0.2,
                        EasingStyle = "StandardProductive",
                        Goal = {
                            Transparency = 1
                        }
                    });
                    delay(0.2, function() -- Line: 316
                        -- upvalues: u47 (copy)
                        if not u47.Parent then
                            return;
                        end;

                        local v48 = u47:FindFirstChildOfClass("Highlight");

                        if v48 then
                            v48:Destroy();
                        end;

                        u47.Material = Enum.Material.Neon;
                    end);

                    return CONTINUE;
                end;
            end,

            QuickSlashes = function(p49, p50, p51, p52) -- Line: 331, Name: QuickSlashes
                -- upvalues: smartEmit (copy), rnum (copy), plr (copy), Shared (copy), CONTINUE (copy)
                local Bind = p49.Bind;
                local root = p49.root;
                local QuickSlash = game.ReplicatedStorage.Resources.QuickSlash;

                local function u64(p53, p54, p55) -- Line: 337
                    -- upvalues: QuickSlash (copy), smartEmit (ref), rnum (ref)
                    local v56 = QuickSlash.SlashMesh:Clone();
                    local v57 = QuickSlash.Wind:Clone();
                    local v58 = p54 * CFrame.new(math.random(-5, 5), 0, math.random(-8, -3));
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(-360, 360);
                    local math_rad_ret = math.rad(math_random_ret);
                    local math_random_ret2 = math.random(-360, 360);
                    local math_rad_ret2 = math.rad(math_random_ret2);
                    local math_random_ret3 = math.random(-360, 360);
                    local v59 = v58 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                    local v60 = p54 * CFrame.new(math.random(-5, 5), 0, math.random(-8, -3));
                    local CFrame_Angles2 = CFrame.Angles;
                    local math_random_ret4 = math.random(-360, 360);
                    local math_rad_ret3 = math.rad(math_random_ret4);
                    local math_random_ret5 = math.random(-360, 360);
                    local math_rad_ret4 = math.rad(math_random_ret5);
                    local math_random_ret6 = math.random(-360, 360);
                    local _ = v60 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(math_random_ret6)));
                    v56.CFrame = v59;
                    v57.CFrame = v59;
                    v56.Mesh.Scale = Vector3.new(0.1, 1, 0.1) * p53;

                    if p55 then
                        local v61 = QuickSlash.Bruh:Clone();
                        v61:SetPrimaryPartCFrame(v59);
                        v61.Parent = workspace.Thrown;
                        v61:ScaleTo(p53 * 0.8);

                        for _, descendant in pairs(v61:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        local v62 = QuickSlash.Bruh2:Clone();
                        v62:SetPrimaryPartCFrame(v59);
                        v62.Parent = workspace.Thrown;
                        v62:ScaleTo(p53 * 0.8);

                        for _, descendant in pairs(v62:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        game.Debris:AddItem(v61, 0.1);
                        game.Debris:AddItem(v62, 0.1);
                    end;

                    local v63 = rnum(0.03, 0.08);
                    v57.Name = "QuickWind";
                    v57:SetAttribute("Time", v63);
                    v57:SetAttribute("Scale", p53);
                    v56.Name = "QuickSlashMesh";
                    v56:SetAttribute("Time", v63);
                    v56:SetAttribute("Scale", p53);
                    v57.Parent = workspace.Thrown;
                    v56.Parent = workspace.Thrown;
                    game.Debris:AddItem(v56, v63);
                    game.Debris:AddItem(v57, v63 * 3);
                    task.wait(0.01);
                end;

                for i = 1, 14 do
                    if not Bind.Parent then
                        break;
                    end;

                    task.spawn(function() -- Line: 394
                        -- upvalues: Bind (copy), u64 (copy), rnum (ref), root (copy), plr (ref), Shared (ref)
                        for i2 = 1, 7 do
                            if not Bind.Parent then
                                break;
                            end;

                            local v65;

                            if math.random(1, 2) == 1 then
                                task.wait(Random.new():NextNumber(0.01, 0.09));
                                u64(rnum(1.5, 3), root.CFrame * CFrame.new(0, 0, -15), true);

                                if math.random(1, 2) == 1 then
                                    u64(rnum(0.8, 1.4), root.CFrame * CFrame.new(0, 0, -3), true);
                                end;

                                if root and root.Parent == plr.Character then
                                    Shared.repfire({
                                        Effect = "Camshake",
                                        Intensity = 0.75
                                    });
                                end;

                                task.wait(0.01);
                                v65 = i2;
                            else
                                v65 = i2;
                            end;
                        end;
                    end);
                    task.wait(0.04);
                    local _ = i;
                end;

                return CONTINUE;
            end,

            AccurateDashCheck = function(p66, p67, p68, p69) -- Line: 425, Name: AccurateDashCheck
                -- upvalues: plr (copy), CONTINUE (copy)
                local RaycastParams_new_ret = RaycastParams.new();
                local v70 = {};

                for _, child in pairs(workspace.Live:GetChildren()) do
                    if child ~= plr.Character then
                        table.insert(v70, child);
                    end;
                end;

                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                RaycastParams_new_ret.FilterDescendantsInstances = v70;
                local root = p66.root;
                local bv = p66.bv;
                local Parent = root.Parent;

                if not bv.Parent then
                    return;
                end;

                local v71, v72;

                if p66.size then
                    v71 = p66.size;
                    v72 = v71.Z / 2;
                else
                    v71 = Vector3.new(8, 9, 12);
                    v72 = 6;
                end;

                if not p66.Confirm then
                    while task.wait() do
                        if p66.SkipIframes then
                            local v73 = {};

                            for _, child in ipairs(workspace.Live:GetChildren()) do
                                local v74;

                                if child == plr.Character then
                                    v74 = false;
                                else
                                    v74 = child:FindFirstChildOfClass("Humanoid");
                                end;

                                if v74 and (v74.Health > 0 and (v74.Name ~= "FakeHumanoid" and not (child:FindFirstChildOfClass("ForceField") or (child:FindFirstChild("RootAnchor") or child:GetAttribute("InMech"))))) then
                                    table.insert(v73, child);
                                end;
                            end;

                            RaycastParams_new_ret.FilterDescendantsInstances = v73;
                        end;

                        local v75 = workspace:Blockcast(root.CFrame, v71, root.CFrame.lookVector * v72, RaycastParams_new_ret);

                        if not bv.Parent then
                            break;
                        end;

                        if v75 and v75.Instance then
                            if Parent == plr.Character then
                                Parent.Communicate:FireServer({
                                    Goal = p66.x or "Adjust Pinpoint",
                                    bv = bv
                                });
                            end;

                            bv:SetAttribute("Goto", nil);
                            bv:SetAttribute("Fallout", p66.Fallout or 0.85);

                            if p66.x == "Adjust DoubleShot" and p66.sfx then
                                game:GetService("TweenService"):Create(p66.sfx, TweenInfo.new(1.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Volume = 0
                                }):Play();
                            end;

                            break;
                        end;
                    end;

                    return CONTINUE;
                end;

                local v76 = 0.3 + plr:GetNetworkPing() * 1.5;
                local math_clamp_ret = math.clamp(v76, 0.3, 0.8);
                local v77 = nil;
                local v78 = {};

                local function open(p79) -- Line: 457
                    local v80 = p79:FindFirstChildOfClass("Humanoid");

                    if p79.Parent == workspace.Live and (v80 and (v80.Health > 0 and (v80.Name ~= "FakeHumanoid" and not (p79:FindFirstChildOfClass("ForceField") or (p79:FindFirstChild("RootAnchor") or p79:GetAttribute("InMech")))))) then
                        return p79:FindFirstChild("HumanoidRootPart");
                    end;
                end;

                local v81 = nil;
                local v82 = 0;

                while true do
                    if not (bv.Parent and (root.Parent and not bv:GetAttribute("Missed"))) then
                        bv:SetAttribute("Cap", nil);

                        return CONTINUE;
                    end;

                    if not v77 then
                        local v83 = {};

                        for _, child in ipairs(workspace.Live:GetChildren()) do
                            if child ~= Parent and (not v78[child] and open(child)) then
                                table.insert(v83, child);
                            end;
                        end;

                        RaycastParams_new_ret.FilterDescendantsInstances = v83;
                        local v84 = workspace:Blockcast(root.CFrame, v71, root.CFrame.LookVector * v72, RaycastParams_new_ret);

                        for _, v in ipairs(v84 and v83 and v83 or {}) do
                            if v84.Instance:IsDescendantOf(v) then
                                v81 = os.clock();
                                v77 = v;
                                break;
                            end;
                        end;
                    end;

                    local v85;

                    if v77 then
                        v85 = open(v77);
                    else
                        v85 = v77;
                    end;

                    local v86;

                    if v85 then
                        v86 = root.CFrame:PointToObjectSpace(v85.Position);
                    else
                        v86 = v85;
                    end;

                    if v86 and math_clamp_ret < os.clock() - v81 then
                        v78[v77] = true;
                        v86 = nil;
                    end;

                    if v86 and (math.abs(v86.X) <= v71.X / 2 + 2 and (math.abs(v86.Y) <= v71.Y and (v86.Z < 4 and -v86.Z <= v71.Z + 3))) then
                        if os.clock() - v82 > 0.06 then
                            v82 = os.clock();
                            Parent.Communicate:FireServer({
                                Goal = p66.x,
                                bv = bv
                            });
                        end;

                        local LookVector = root.CFrame.LookVector;
                        local v87 = v85.AssemblyLinearVelocity * Vector3.new(1, 0, 1);
                        local v88 = v87:Dot(LookVector);
                        bv:SetAttribute("Cap", (v87 - LookVector * math.min(v88, 0)).Magnitude + math.max(-v86.Z - 4, 0) * 12);
                    else
                        bv:SetAttribute("Cap", nil);
                        v77 = nil;
                    end;

                    task.wait();
                end;
            end,

            SunblitzReady = function(p89, p90, p91, p92) -- Line: 550, Name: SunblitzReady
                -- upvalues: PlayMesh (copy), PlayAttachment (copy), CONTINUE (copy)
                local Character = p89.Character;
                local PrimaryPart = Character.PrimaryPart;
                local Sunblitz = game.ReplicatedStorage.Resources.Sunblitz;
                local CFrame2 = PrimaryPart.CFrame;
                local u93 = require(game.ReplicatedStorage.Destruction).RideKeep(CFrame2);
                local u94 = nil;
                local u95 = true;
                local u96 = {};

                for _, v in pairs(Character.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. p89.Id then
                        u94 = v;
                    end;
                end;

                if not u94 then
                    return;
                end;

                task.delay(10, function() -- Line: 571
                    -- upvalues: u95 (ref), u96 (copy)
                    u95 = false;

                    for _, v in pairs(u96) do
                        if typeof(v) == "RBXScriptConnection" then
                            v:Disconnect();
                        else
                            v:Destroy();
                        end;
                    end;

                    table.clear(u96);
                end);
                local v97 = Sunblitz.StompMesh:Clone();
                table.insert(u96, v97);
                v97:ScaleTo(0.4);
                local v98 = {
                    T = 0.7,
                    Rider = PrimaryPart,
                    Model = v97
                };
                local v99 = CFrame2 * CFrame.new(0, -PrimaryPart.Size.Y * 1.6, 3);
                local CFrame_Angles = CFrame.Angles;
                local math_random_ret = math.random(0, 360);
                v98.Anchor = v99 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                v98.Info = TweenInfo.new(0.4, Enum.EasingStyle.Exponential);
                PlayMesh(v98);
                local v100 = Sunblitz.Stomp:Clone();
                table.insert(u96, v100);
                v100:SetPrimaryPartCFrame(CFrame2 * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 3));
                v100:ScaleTo(2);
                v100.Parent = workspace.Thrown;
                PlayAttachment(v100);
                task.wait(0.2);

                if u94.IsPlaying then
                    task.delay(0.2, function() -- Line: 597
                        -- upvalues: u94 (ref), Sunblitz (copy), u96 (copy), u93 (copy), PrimaryPart (copy), PlayAttachment (ref)
                        if not u94.IsPlaying then
                            return;
                        end;

                        local v101 = Sunblitz.TP:Clone();
                        table.insert(u96, v101);
                        v101:SetPrimaryPartCFrame(require(game.ReplicatedStorage.Destruction).RideGet(u93) * CFrame.new(0, -PrimaryPart.Size.Y, 0));
                        v101:ScaleTo(0.8);
                        v101.Parent = workspace.Thrown;
                        PlayAttachment(v101);
                    end);

                    return CONTINUE;
                end;
            end,

            SunblitzEffects = function(u102, p103, p104, p105) -- Line: 620, Name: SunblitzEffects
                -- upvalues: Shared (copy), PlayAttachment (copy), rnum (copy), ts (copy), PlayMesh (copy), ray (copy), CONTINUE (copy)
                local Character = u102.Character;
                local PrimaryPart = Character.PrimaryPart;
                local Sunblitz = game.ReplicatedStorage.Resources.Sunblitz;
                local AttackCF = u102.AttackCF;
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u106 = Destruction.RideKeep(AttackCF);
                local v107 = Destruction.RideKeep(AttackCF * CFrame.new(0, 0, -85));
                local u108 = nil;
                local u109 = true;
                local u110 = {};

                for _, v in pairs(Character.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. u102.Id then
                        u108 = v;
                    end;
                end;

                if not u108 then
                    return;
                end;

                task.delay(10, function() -- Line: 643
                    -- upvalues: u109 (ref), u110 (copy)
                    u109 = false;

                    for _, v in pairs(u110) do
                        if typeof(v) == "RBXScriptConnection" then
                            v:Disconnect();
                        else
                            v:Destroy();
                        end;
                    end;

                    table.clear(u110);
                end);
                task.spawn(function() -- Line: 655
                    -- upvalues: u102 (copy), PrimaryPart (copy), PrimaryPart (copy), Shared (ref)
                    local _ = u102.AttackCF;
                    shared.sfx({
                        SoundId = "rbxassetid://15675412942",
                        Volume = 3,
                        Parent = PrimaryPart
                    }):Play();
                    local Destruction2 = require(game.ReplicatedStorage.Destruction);
                    local v111 = Destruction2.RideKeep(u102.Goal);
                    game:GetService("RunService").Heartbeat:Wait();
                    local v112 = Destruction2.RideGet(v111);

                    if Destruction2.RideOf(PrimaryPart) or Destruction2.RidePart(v112.Position) then
                        Shared.repfire({
                            Effect = "Tween Root",
                            Time = 0.35,
                            KeepRotation = true,
                            Exit = true,
                            Root = PrimaryPart,
                            CFrame = v112,
                            TweenStyle = Enum.EasingStyle.Quad,
                            Style = Enum.EasingDirection.Out
                        });

                        return;
                    end;

                    game:GetService("TweenService"):Create(PrimaryPart, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
                        CFrame = u102.Goal
                    }):Play();
                end);

                local function TP() -- Line: 676
                    -- upvalues: Character (copy)
                    for i = 1, 3 do
                        local v113 = {};

                        for _, descendant in pairs(Character:GetDescendants()) do
                            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                v113[descendant] = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                descendant.Transparency = 1;
                            end;
                        end;

                        if i < 3 then
                            task.wait(0.05);
                        else
                            task.wait(0.325);
                        end;

                        for _, descendant in pairs(Character:GetDescendants()) do
                            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                descendant.Transparency = v113[descendant];
                            end;
                        end;

                        task.wait(0.05);
                    end;
                end;

                local u114 = Sunblitz.Move:Clone();
                table.insert(u110, u114);
                u114:SetPrimaryPartCFrame(AttackCF * CFrame.Angles(1.5707963267948966, 0, 0));
                u114:ScaleTo(1.5);
                u114.Parent = workspace.Thrown;

                for _, descendant in pairs(u114:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        local v115 = 0.3;
                        descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * v115, descendant.Lifetime.Max * v115);

                        if descendant.Name == "Embers" then
                            descendant.Lifetime = NumberRange.new(0.2, 0.4);
                        end;
                    end;
                end;

                Shared.RideTween(u114.PrimaryPart, TweenInfo.new(0.35, Enum.EasingStyle.Sine), {
                    CFrame = u114.PrimaryPart.CFrame * CFrame.new(0, -155, 0)
                }, PrimaryPart);
                task.delay(0.3, function() -- Line: 718
                    -- upvalues: u114 (copy)
                    for _, descendant in pairs(u114:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end);
                local u116 = tick();
                local u117 = {};
                spawn(function() -- Line: 728
                    -- upvalues: u109 (ref), u116 (copy), u117 (copy)
                    local v118 = 0;

                    while u109 do
                        v118 = v118 + 3;

                        if tick() - u116 > 7 then
                            break;
                        end;

                        for _, v in pairs(u117) do
                            v.CFrame = v.CFrame * CFrame.Angles(0, math.rad(v118), 0);
                        end;

                        game:GetService("RunService").RenderStepped:Wait();
                    end;
                end);
                spawn(function() -- Line: 742
                    -- upvalues: u108 (ref), PlayAttachment (ref), u114 (copy), Character (copy), rnum (ref), Sunblitz (copy), ts (ref), u117 (copy)
                    local v119 = tick();

                    while true do
                        local v120 = tick() - v119;

                        if v120 > 0.15 or not u108.IsPlaying then
                            break;
                        end;

                        PlayAttachment(u114);
                        local v121 = { -5, 5 };
                        local v122 = Character.Torso.CFrame * CFrame.new(rnum(v121[1], v121[2]), 0, rnum(v121[1], v121[2]));
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        local math_rad_ret = math.rad(math_random_ret);
                        local math_random_ret2 = math.random(0, 360);
                        local math_rad_ret2 = math.rad(math_random_ret2);
                        local math_random_ret3 = math.random(0, 360);
                        local v123 = v122 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                        local u124 = Sunblitz.WhirySlash:Clone();
                        u124.CFrame = v123;
                        u124.Parent = workspace.Thrown;
                        u124.Size = u124.Size * rnum(0.3, 0.6);

                        if v120 > 0.05 then
                            ts:Create(u124, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                Transparency = 1,
                                Size = u124.Size * rnum(2, 3)
                            }):Play();
                        else
                            ts:Create(u124, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                Size = u124.Size * rnum(2, 3)
                            }):Play();
                        end;

                        table.insert(u117, u124);
                        task.delay(0.05, function() -- Line: 767
                            -- upvalues: u124 (copy)
                            u124:Destroy();
                        end);
                        game:GetService("RunService").RenderStepped:Wait();
                    end;
                end);
                local v125 = Sunblitz.New.NewLaunch1:Clone();
                table.insert(u110, v125);
                v125:ScaleTo(1);
                PlayMesh({
                    EndT = 0,
                    T = 0,
                    Rider = PrimaryPart,
                    Model = v125,
                    Anchor = AttackCF * CFrame.new(0, 0, 8) * CFrame.Angles(1.5707963267948966, 0, 0),
                    Info = TweenInfo.new(0.09100000000000001, Enum.EasingStyle.Sine)
                });
                task.spawn(function() -- Line: 781
                    -- upvalues: u108 (ref), Sunblitz (copy), u110 (copy), PlayMesh (ref), PrimaryPart (copy), Destruction (copy), u106 (ref)
                    game:GetService("RunService").Heartbeat:Wait();

                    if not u108.IsPlaying then
                        return;
                    end;

                    local v126 = Sunblitz.New.NewLaunch2:Clone();
                    table.insert(u110, v126);
                    v126:ScaleTo(1);
                    PlayMesh({
                        EndT = 0,
                        T = 0,
                        Rider = PrimaryPart,
                        Model = v126,
                        Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 8) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.09100000000000001, Enum.EasingStyle.Sine)
                    });
                    local v127 = Sunblitz.New.NewLaunch2:Clone();
                    table.insert(u110, v127);
                    v127:ScaleTo(0.5);
                    PlayMesh({
                        EndT = 0,
                        T = 0,
                        Rider = PrimaryPart,
                        Model = v127,
                        Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 12) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.09100000000000001, Enum.EasingStyle.Sine)
                    });
                    game:GetService("RunService").Heartbeat:Wait();

                    if not u108.IsPlaying then
                        return;
                    end;

                    local v128 = Sunblitz.New.AnotherWave:Clone();
                    table.insert(u110, v128);
                    v128:ScaleTo(2.5);
                    PlayMesh({
                        Rider = PrimaryPart,
                        Model = v128,
                        Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 8) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.09100000000000001, Enum.EasingStyle.Sine)
                    });
                    local v129 = Sunblitz.New.NewStart:Clone();
                    table.insert(u110, v129);
                    v129:ScaleTo(2);
                    PlayMesh({
                        EndT = 1,
                        Rider = PrimaryPart,
                        Model = v129,
                        Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 8) * CFrame.Angles(-1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.10400000000000001, Enum.EasingStyle.Sine)
                    });
                    local v130 = Sunblitz.New.NewStart:Clone();
                    table.insert(u110, v130);
                    v130:ScaleTo(1);
                    PlayMesh({
                        EndT = 1,
                        Rider = PrimaryPart,
                        Model = v130,
                        Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 8) * CFrame.Angles(-1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.10400000000000001, Enum.EasingStyle.Sine)
                    });
                    local v131 = Sunblitz.New.Black:Clone();
                    table.insert(u110, v131);
                    v131:ScaleTo(1);
                    PlayMesh({
                        EndT = 1,
                        Rider = PrimaryPart,
                        Model = v131,
                        Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, -15) * CFrame.Angles(0, -1.5707963267948966, 0),
                        Info = TweenInfo.new(0.13, Enum.EasingStyle.Sine)
                    });
                end);
                task.wait(0.125);

                if not u108.IsPlaying then
                    return;
                end;

                local _ = AttackCF * CFrame.new(0, 0, -85);
                u106 = v107;
                local v132 = Sunblitz.Travel:Clone();
                table.insert(u110, v132);
                v132:ScaleTo(1.5);
                PlayMesh({
                    EndT = 0,
                    T = 0,
                    Rider = PrimaryPart,
                    Model = v132,
                    Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 8) * CFrame.Angles(1.5707963267948966, 0, 0),
                    Info = TweenInfo.new(0.07, Enum.EasingStyle.Sine)
                });
                local v133 = Sunblitz.Travel2:Clone();
                table.insert(u110, v133);
                v133:ScaleTo(1);
                PlayMesh({
                    EndT = 0,
                    T = 0,
                    Rider = PrimaryPart,
                    Model = v133,
                    Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 8) * CFrame.Angles(1.5707963267948966, 0, 0),
                    Info = TweenInfo.new(0.07, Enum.EasingStyle.Sine)
                });
                task.delay(0.01, function() -- Line: 837
                    -- upvalues: u108 (ref), Sunblitz (copy), u110 (copy), PlayMesh (ref), PrimaryPart (copy), Destruction (copy), u106 (ref)
                    if not u108.IsPlaying then
                        return;
                    end;

                    local v134 = Sunblitz.Travel3:Clone();
                    table.insert(u110, v134);
                    v134:ScaleTo(1);
                    PlayMesh({
                        EndT = 0,
                        T = 0,
                        Rider = PrimaryPart,
                        Model = v134,
                        Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 5) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine)
                    });
                end);
                spawn(function() -- Line: 846
                    -- upvalues: Sunblitz (copy), u110 (copy), PlayMesh (ref), PrimaryPart (copy), Destruction (copy), u106 (ref), u117 (copy), u108 (ref)
                    local v135 = Sunblitz.Shockwave1:Clone();
                    table.insert(u110, v135);
                    v135:ScaleTo(1);
                    PlayMesh({
                        EndT = 0,
                        T = 0,
                        Rider = PrimaryPart,
                        Model = v135,
                        Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 8) * CFrame.Angles(-1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine)
                    });
                    table.insert(u117, v135.PrimaryPart);
                    task.wait(0.05);

                    if not u108.IsPlaying then
                        return;
                    end;

                    local v136 = Sunblitz.Shockwave2:Clone();
                    table.insert(u110, v136);
                    v136:ScaleTo(1);
                    PlayMesh({
                        EndT = 0,
                        T = 0,
                        Rider = PrimaryPart,
                        Model = v136,
                        Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 5) * CFrame.Angles(-1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.08, Enum.EasingStyle.Sine)
                    });
                    table.insert(u117, v136.PrimaryPart);
                end);
                local v137 = Sunblitz.Shockwave1:Clone();
                table.insert(u110, v137);
                v137:ScaleTo(1);
                PlayMesh({
                    EndT = 1,
                    Del = 0.02,
                    T = 0,
                    Rider = PrimaryPart,
                    Model = v137,
                    Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 8) * CFrame.Angles(-1.5707963267948966, 0, 0),
                    Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine)
                });
                table.insert(u117, v137.PrimaryPart);
                local v138 = Sunblitz.GroundTime:Clone();
                table.insert(u110, v138);
                local v139 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, 30);
                local v140, v141 = ray({
                    dir = Vector3.new(0, -17, 0),
                    orig = v139.Position
                });

                if v140 then
                    local v142 = {
                        v139:GetComponents(),
                        [2] = v141.Y + 0.2
                    };
                    v139 = CFrame.new(unpack(v142));
                end;

                v138:SetPrimaryPartCFrame(v139 * CFrame.Angles(0, 1.5707963267948966, 0));
                v138.Parent = workspace.Thrown;
                shared.sfx({
                    SoundId = "rbxassetid://15675484300",
                    Volume = 3,
                    CFrame = v138.PrimaryPart.CFrame
                }):Play();

                for _, descendant in pairs(v138:GetDescendants()) do
                    if descendant:IsA("Decal") then
                        descendant.Transparency = 0;

                        if descendant.Name == "Crack" then
                            ts:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Linear), {
                                Transparency = 1
                            }):Play();
                        else
                            ts:Create(descendant, TweenInfo.new(7, Enum.EasingStyle.Linear), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;
                end;

                task.wait(0.05);

                if u108.IsPlaying then
                    local v143 = Sunblitz.Shockwave2:Clone();
                    table.insert(u110, v143);
                    v143:ScaleTo(1);
                    PlayMesh({
                        Del = 0.02,
                        EndT = 1,
                        T = 0,
                        Rider = PrimaryPart,
                        Model = v143,
                        Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 5) * CFrame.Angles(-1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.08, Enum.EasingStyle.Sine)
                    });
                    table.insert(u117, v143.PrimaryPart);
                    local v144 = 0;

                    for i = 1, 4 do
                        v144 = i == 4 and 1 or v144;
                        local v145 = Sunblitz.Shockwave3:Clone();
                        table.insert(u110, v145);
                        v145:ScaleTo(i * 1);
                        local v146 = Destruction.RideGet(u106) * CFrame.new(0, 0, rnum(-39, -15));
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        PlayMesh({
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v145,
                            EndT = v144,
                            Anchor = v146 * CFrame_Angles(-1.5707963267948966, math.rad(math_random_ret), 0),
                            Info = TweenInfo.new(i * 0.5 * 0.05 * 1, Enum.EasingStyle.Sine)
                        });
                        local _ = i;
                    end;

                    local v147 = Sunblitz.FinalLaunch:Clone();
                    table.insert(u110, v147);
                    v147:ScaleTo(1.3);
                    PlayMesh({
                        EndT = 1,
                        Del = 0.02,
                        T = 0,
                        Rider = PrimaryPart,
                        Model = v147,
                        Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, 2) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine)
                    });
                    table.insert(u117, v147.PrimaryPart);
                    local v148 = Sunblitz.FinalStart:Clone();
                    table.insert(u110, v148);
                    v148:ScaleTo(1);
                    PlayMesh({
                        EndT = 1,
                        Del = 0.02,
                        T = 0,
                        Rider = PrimaryPart,
                        Model = v148,
                        Anchor = Destruction.RideGet(u106) * CFrame.new(0, 0, -15) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine)
                    });
                    table.insert(u117, v148.PrimaryPart);
                    (function() -- Line: 930, Name: SlashStage1
                        -- upvalues: u108 (ref), Sunblitz (copy), u110 (copy), Destruction (copy), u106 (ref), ts (ref), PrimaryPart (copy), PlayAttachment (ref), rnum (ref), PlayMesh (ref)
                        if not u108.IsPlaying then
                            return;
                        end;

                        task.wait(0.2);

                        if not u108.IsPlaying then
                            return;
                        end;

                        local v149 = Sunblitz.SlashMesh:Clone();
                        table.insert(u110, v149);
                        v149.CFrame = Destruction.RideGet(u106) * CFrame.new(0, 0, -55) * CFrame.Angles(0, 0, 0.7853981633974483);
                        v149.Parent = workspace.Thrown;
                        ts:Create(v149.Mesh, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                            Scale = Vector3.new(0, 100, 0)
                        }):Play();
                        game:GetService("Debris"):AddItem(v149, 0.3);
                        shared.sfx({
                            SoundId = "rbxassetid://15675413506",
                            Volume = 8.5,
                            CFrame = v149.CFrame
                        }):Play();
                        local v150 = Sunblitz.Stomp:Clone();
                        table.insert(u110, v150);
                        v150:SetPrimaryPartCFrame(Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, -45));
                        v150:ScaleTo(4);
                        v150.Parent = workspace.Thrown;
                        PlayAttachment(v150);
                        task.wait(0.1);

                        if not u108.IsPlaying then
                            return;
                        end;

                        local v151 = Sunblitz.SlashMesh:Clone();
                        table.insert(u110, v151);
                        v151.Color = Color3.fromRGB(156, 248, 194);
                        v151.CFrame = Destruction.RideGet(u106) * CFrame.new(0, 0, -55) * CFrame.Angles(0, 0, 0.7853981633974483);
                        v151.Parent = workspace.Thrown;
                        ts:Create(v151.Mesh, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                            Scale = Vector3.new(0.03, 30, 0.03)
                        }):Play();

                        for i = 1, 9 do
                            local v152 = Sunblitz.SlashMesh:Clone();
                            table.insert(u110, v152);
                            v152.CFrame = Destruction.RideGet(u106) * CFrame.new(rnum(-3, 3), 0, -55) * CFrame.Angles(0, 0, 0.7853981633974483);
                            v152.CFrame = v152.CFrame * CFrame.new(0, rnum(0, 45), 0);
                            v152.Parent = workspace.Thrown;
                            local Mesh = v152.Mesh;
                            local v153 = rnum(15, 25);
                            Mesh.Scale = Vector3.new(0.5, v153, 0.5);
                            local v154 = rnum(0.1, 0.21);
                            local Mesh2 = v152.Mesh;
                            local TweenInfo_new_ret = TweenInfo.new(v154, Enum.EasingStyle.Sine);
                            local v155 = {};
                            local v156 = rnum(35, 65);
                            v155.Scale = Vector3.new(0, v156, 0);
                            ts:Create(Mesh2, TweenInfo_new_ret, v155):Play();
                            game:GetService("Debris"):AddItem(v152, v154);
                            local _ = i;
                        end;

                        local v157 = Sunblitz.StompMesh2:Clone();
                        table.insert(u110, v157);
                        v157:ScaleTo(1.2);
                        local v158 = {
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v157
                        };
                        local v159 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 3, -45);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        v158.Anchor = v159 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                        v158.Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential);
                        PlayMesh(v158);
                        local v160 = Sunblitz.Swirly1:Clone();
                        table.insert(u110, v160);
                        v160:ScaleTo(0.35);
                        local v161 = {
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v160
                        };
                        local v162 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 5, -45);
                        local CFrame_Angles2 = CFrame.Angles;
                        local math_random_ret2 = math.random(0, 360);
                        v161.Anchor = v162 * CFrame_Angles2(0, math.rad(math_random_ret2), 0);
                        v161.Info = TweenInfo.new(0.25, Enum.EasingStyle.Exponential);
                        PlayMesh(v161);
                        local v163 = Sunblitz.StompMesh2:Clone();
                        table.insert(u110, v163);
                        v163:ScaleTo(0.9);
                        local v164 = {
                            EndT = 0,
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v163
                        };
                        local v165 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 3, -45);
                        local CFrame_Angles3 = CFrame.Angles;
                        local math_random_ret3 = math.random(0, 360);
                        v164.Anchor = v165 * CFrame_Angles3(0, math.rad(math_random_ret3), 0);
                        v164.Info = TweenInfo.new(0.05, Enum.EasingStyle.Exponential);
                        PlayMesh(v164);
                        local v166 = Sunblitz.Swirly1:Clone();
                        table.insert(u110, v166);
                        v166:ScaleTo(0.25);
                        local v167 = {
                            EndT = 0,
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v166
                        };
                        local v168 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 5, -45);
                        local CFrame_Angles4 = CFrame.Angles;
                        local math_random_ret4 = math.random(0, 360);
                        v167.Anchor = v168 * CFrame_Angles4(0, math.rad(math_random_ret4), 0);
                        v167.Info = TweenInfo.new(0.06, Enum.EasingStyle.Exponential);
                        PlayMesh(v167);
                        task.wait(0.4);

                        if not u108.IsPlaying then
                            return;
                        end;

                        local v169 = Sunblitz.Final:Clone();
                        table.insert(u110, v169);
                        v169:SetPrimaryPartCFrame(Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, -45));
                        v169:ScaleTo(8);
                        v169.Parent = workspace.Thrown;
                        PlayAttachment(v169);
                        ts:Create(v151.Mesh, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                            Scale = Vector3.new(0, 50, 0)
                        }):Play();
                        game:GetService("Debris"):AddItem(v151, 0.1);
                        local v170 = Sunblitz.SlashMesh:Clone();
                        table.insert(u110, v170);
                        v170.Mesh.Scale = Vector3.new(2, 10, 2);
                        v170.Color = Color3.fromRGB(156, 248, 194);
                        v170.CFrame = Destruction.RideGet(u106) * CFrame.new(0, 0, -55) * CFrame.Angles(0, 0, 0.7853981633974483);
                        v170.Parent = workspace.Thrown;
                        ts:Create(v170.Mesh, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                            Scale = Vector3.new(0.2, 60, 0.2)
                        }):Play();
                        PlayAttachment(v170);
                        local v171 = Sunblitz.Floor:Clone();
                        table.insert(u110, v171);
                        v171:ScaleTo(0.7);
                        v171.Start.Size = v171.Start.Size * 0.5;
                        local v172 = {
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v171
                        };
                        local v173 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -45);
                        local CFrame_Angles5 = CFrame.Angles;
                        local math_random_ret5 = math.random(0, 360);
                        v172.Anchor = v173 * CFrame_Angles5(0, math.rad(math_random_ret5), 0);
                        v172.Info = TweenInfo.new(0.25, Enum.EasingStyle.Exponential);
                        PlayMesh(v172);
                        local v174 = Sunblitz.Floor:Clone();
                        table.insert(u110, v174);
                        v174:ScaleTo(0.7);
                        v174.Start.Size = v174.Start.Size * 0.5;
                        local v175 = {
                            EndT = 0,
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v174
                        };
                        local v176 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, -45);
                        local CFrame_Angles6 = CFrame.Angles;
                        local math_random_ret6 = math.random(0, 360);
                        v175.Anchor = v176 * CFrame_Angles6(0, math.rad(math_random_ret6), 0);
                        v175.Info = TweenInfo.new(0.07, Enum.EasingStyle.Exponential);
                        PlayMesh(v175);
                        local v177 = Sunblitz.Wave1:Clone();
                        table.insert(u110, v177);
                        v177:ScaleTo(0.5);
                        v177.Start.Size = v177.Start.Size * 0.5;
                        local v178 = {
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v177
                        };
                        local v179 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -45);
                        local CFrame_Angles7 = CFrame.Angles;
                        local math_random_ret7 = math.random(0, 360);
                        v178.Anchor = v179 * CFrame_Angles7(0, math.rad(math_random_ret7), 0);
                        v178.Info = TweenInfo.new(0.15, Enum.EasingStyle.Exponential);
                        PlayMesh(v178);
                        local v180 = Sunblitz.Wave1:Clone();
                        table.insert(u110, v180);
                        v180:ScaleTo(0.5);
                        v180.Start.Size = v180.Start.Size * 0.5;
                        local v181 = {
                            EndT = 0,
                            T = 0.5,
                            Rider = PrimaryPart,
                            Model = v180
                        };
                        local v182 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, -45);
                        local CFrame_Angles8 = CFrame.Angles;
                        local math_random_ret8 = math.random(0, 360);
                        v181.Anchor = v182 * CFrame_Angles8(0, math.rad(math_random_ret8), 0);
                        v181.Info = TweenInfo.new(0.05, Enum.EasingStyle.Exponential);
                        PlayMesh(v181);
                        local v183 = Sunblitz.Wave2:Clone();
                        table.insert(u110, v183);
                        v183:ScaleTo(0.65);
                        v183.Start.Size = v183.Start.Size * 0.5;
                        local v184 = {
                            T = 0.5,
                            Rider = PrimaryPart,
                            Model = v183
                        };
                        local v185 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 2, -45);
                        local CFrame_Angles9 = CFrame.Angles;
                        local math_random_ret9 = math.random(0, 360);
                        v184.Anchor = v185 * CFrame_Angles9(0, math.rad(math_random_ret9), 0);
                        v184.Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine);
                        PlayMesh(v184);
                        local v186 = Sunblitz.StompMesh2:Clone();
                        table.insert(u110, v186);
                        v186:ScaleTo(2);
                        v186.Start.Size = v186.Start.Size * 0.5;
                        local v187 = {
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v186
                        };
                        local v188 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 3, -45);
                        local CFrame_Angles10 = CFrame.Angles;
                        local math_random_ret10 = math.random(0, 360);
                        v187.Anchor = v188 * CFrame_Angles10(0, math.rad(math_random_ret10), 0);
                        v187.Info = TweenInfo.new(0.35, Enum.EasingStyle.Exponential);
                        PlayMesh(v187);
                        local v189 = Sunblitz.StompMesh2:Clone();
                        table.insert(u110, v189);
                        v189:ScaleTo(2);
                        v189.Start.Size = v189.Start.Size * 0.5;
                        local v190 = {
                            EndT = 0,
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v189
                        };
                        local v191 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 3, -45);
                        local CFrame_Angles11 = CFrame.Angles;
                        local math_random_ret11 = math.random(0, 360);
                        v190.Anchor = v191 * CFrame_Angles11(0, math.rad(math_random_ret11), 0);
                        v190.Info = TweenInfo.new(0.05, Enum.EasingStyle.Exponential);
                        PlayMesh(v190);
                        local v192 = Sunblitz.NextWave:Clone();
                        table.insert(u110, v192);
                        v192:ScaleTo(1);
                        v192.Start.Size = v192.Start.Size * 0.5;
                        local v193 = {
                            T = 0.5,
                            Rider = PrimaryPart,
                            Model = v192
                        };
                        local v194 = Destruction.RideGet(u106) * CFrame.new(0, -PrimaryPart.Size.Y * 2, -45);
                        local CFrame_Angles12 = CFrame.Angles;
                        local math_random_ret12 = math.random(0, 360);
                        v193.Anchor = v194 * CFrame_Angles12(0, math.rad(math_random_ret12), 0);
                        v193.Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine);
                        PlayMesh(v193);
                        local v195 = Sunblitz.New.Lower:Clone();
                        table.insert(u110, v195);
                        v195:ScaleTo(1.25);
                        v195.Start.Size = v195.Start.Size * 0.5;
                        local v196 = {
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v195
                        };
                        local v197 = Destruction.RideGet(u106) * CFrame.new(0, 0, -45);
                        local CFrame_Angles13 = CFrame.Angles;
                        local math_random_ret13 = math.random(0, 360);
                        v196.Anchor = v197 * CFrame_Angles13(0, math.rad(math_random_ret13), 0);
                        v196.Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine);
                        PlayMesh(v196);
                        local v198 = Sunblitz.New.Lower2:Clone();
                        table.insert(u110, v198);
                        v198:ScaleTo(1.5);
                        v198.Start.Size = v198.Start.Size * 0.5;
                        local v199 = {
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v198
                        };
                        local v200 = Destruction.RideGet(u106) * CFrame.new(0, 0, -45);
                        local CFrame_Angles14 = CFrame.Angles;
                        local math_random_ret14 = math.random(0, 360);
                        v199.Anchor = v200 * CFrame_Angles14(0, math.rad(math_random_ret14), 0);
                        v199.Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine);
                        PlayMesh(v199);
                        local v201 = Sunblitz.New.Upper:Clone();
                        table.insert(u110, v201);
                        v201:ScaleTo(1.5);
                        v201.Start.Size = v201.Start.Size * 0.5;
                        local v202 = {
                            T = 0.5,
                            Rider = PrimaryPart,
                            Model = v201
                        };
                        local v203 = Destruction.RideGet(u106) * CFrame.new(0, PrimaryPart.Size.Y * 5, -45);
                        local CFrame_Angles15 = CFrame.Angles;
                        local math_random_ret15 = math.random(0, 360);
                        v202.Anchor = v203 * CFrame_Angles15(0, math.rad(math_random_ret15), 0);
                        v202.Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine);
                        PlayMesh(v202);
                        local v204 = Sunblitz.New.Upper:Clone();
                        table.insert(u110, v204);
                        v204:ScaleTo(1.5);
                        v204.Start.Size = v204.Start.Size * 0.5;
                        local v205 = {
                            T = 0.5,
                            Rider = PrimaryPart,
                            Model = v204
                        };
                        local v206 = Destruction.RideGet(u106) * CFrame.new(0, 5, -45);
                        local CFrame_Angles16 = CFrame.Angles;
                        local math_random_ret16 = math.random(0, 360);
                        v205.Anchor = v206 * CFrame_Angles16(3.141592653589793, math.rad(math_random_ret16), 0);
                        v205.Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine);
                        PlayMesh(v205);
                        task.wait(0.6);
                        ts:Create(v170.Mesh, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                            Scale = Vector3.new(0, 65, 0)
                        }):Play();
                        game:GetService("Debris"):AddItem(v170, 0.4);
                    end)();

                    return CONTINUE;
                end;
            end
        };
    end)(),
    (function(...) -- Line: 1105
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local cutscenes = Shared.cutscenes;
        local smartEmit = Shared.smartEmit;
        local rnum = Shared.rnum;
        local ray = Shared.ray;
        local lerp = Shared.lerp;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local PlayAttachment = Shared.PlayAttachment;
        local PlayFlipBook = Shared.PlayFlipBook;

        return {
            AtomicSlashEffects = function(u207, p208, p209, p210) -- Line: 1127, Name: AtomicSlashEffects
                -- upvalues: PlayAttachment (copy), rnum (copy), PlayTween (copy), plr (copy), Shared (copy), PlayMesh (copy), ray (copy), ts (copy), cutscenes (copy), smartEmit (copy), lerp (copy), PlayFlipBook (copy), CONTINUE (copy)
                local Character = u207.Character;
                local PrimaryPart = Character.PrimaryPart;
                local u211 = nil;
                local u212 = {};
                task.delay(21, function() -- Line: 1134
                    -- upvalues: u212 (copy), u211 (ref)
                    for _, v in pairs(u212) do
                        if typeof(v) == "Instance" then
                            v:Destroy();
                        elseif typeof(v) == "RBXScriptConnection" then
                            v:Disconnect();
                        end;
                    end;

                    u211 = true;
                end);
                local AtomicSlash = game.ReplicatedStorage.Resources.AtomicSlash;

                local function _(p213, p214, p215, p216) -- Line: 1146
                    -- upvalues: AtomicSlash (copy), u212 (copy), PlayAttachment (ref), rnum (ref), PlayTween (ref)
                    local v217 = AtomicSlash.SlashMesh:Clone();
                    table.insert(u212, v217);
                    local v218 = AtomicSlash.SlashWind:Clone();
                    table.insert(u212, v218);
                    v217.CFrame = p214;
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(-360, 360);
                    local math_rad_ret = math.rad(math_random_ret);
                    local math_random_ret2 = math.random(-360, 360);
                    local math_rad_ret2 = math.rad(math_random_ret2);
                    local math_random_ret3 = math.random(-360, 360);
                    v218.CFrame = p214 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                    local Mesh = v217.Mesh;
                    Mesh.Scale = Vector3.new(0.1, 1, 0.1) * p213;

                    if p215 then
                        local v219 = AtomicSlash.Bruh:Clone();
                        table.insert(u212, v219);
                        v219:SetPrimaryPartCFrame(p214);
                        v219.Parent = workspace.Thrown;
                        v219:ScaleTo(p213 * 0.8);
                        PlayAttachment(v219);
                        local v220 = AtomicSlash.Bruh2:Clone();
                        table.insert(u212, v220);
                        v220:SetPrimaryPartCFrame(p214);
                        v220.Parent = workspace.Thrown;
                        v220:ScaleTo(p213 * 0.8);
                        PlayAttachment(v220);
                        game.Debris:AddItem(v219, 1);
                        game.Debris:AddItem(v220, 1);
                    end;

                    v218.Parent = workspace.Thrown;
                    v217.Parent = workspace.Thrown;

                    if p216 then
                        v217.Size = v217.Size + Vector3.new(0, p216, 0);
                    end;

                    local v221 = rnum(0.03, 0.08);
                    PlayTween(Mesh, {
                        EasingStyle = "StandardProductive",
                        EasingDirection = "Out",
                        Time = v221,
                        Goal = {
                            Scale = Vector3.new(0, 7, 0) * p213
                        }
                    });
                    game.Debris:AddItem(v217, v221 * 3);
                    PlayTween(v218, {
                        EasingStyle = "StandardProductive",
                        EasingDirection = "Out",
                        Time = v221 * 3,
                        Goal = {
                            Transparency = 1,
                            Size = v218.Size + Vector3.new(15, 4, 15) * p213
                        }
                    });
                    game.Debris:AddItem(v218, v221 * 3);
                    task.wait(Random.new():NextNumber(0.01, 0.03));
                end;

                tick();

                local function _(p222, p223, p224, p225) -- Line: 1193
                    -- upvalues: AtomicSlash (copy), u212 (copy), PlayAttachment (ref), rnum (ref), PlayTween (ref)
                    local v226 = AtomicSlash.SlashMeshGL:Clone();
                    table.insert(u212, v226);
                    local v227 = AtomicSlash.SlashWindGL:Clone();
                    table.insert(u212, v227);
                    v226.CFrame = p223;
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(-360, 360);
                    local math_rad_ret = math.rad(math_random_ret);
                    local math_random_ret2 = math.random(-360, 360);
                    local math_rad_ret2 = math.rad(math_random_ret2);
                    local math_random_ret3 = math.random(-360, 360);
                    v227.CFrame = p223 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                    local Mesh = v226.Mesh;
                    Mesh.Scale = Vector3.new(0.1, 1, 0.1) * p222;

                    if p224 then
                        local v228 = AtomicSlash.Bruh:Clone();
                        table.insert(u212, v228);
                        v228:SetPrimaryPartCFrame(p223);
                        v228.Parent = workspace.Thrown;
                        v228:ScaleTo(p222 * 0.8);
                        PlayAttachment(v228);
                        local v229 = AtomicSlash.Bruh2:Clone();
                        table.insert(u212, v229);
                        v229:SetPrimaryPartCFrame(p223);
                        v229.Parent = workspace.Thrown;
                        v229:ScaleTo(p222 * 0.8);
                        PlayAttachment(v229);
                        game.Debris:AddItem(v228, 1);
                        game.Debris:AddItem(v229, 1);
                    end;

                    v227.Parent = workspace.Thrown;
                    v226.Parent = workspace.Thrown;

                    if p225 then
                        v226.Size = v226.Size + Vector3.new(0, p225, 0);
                    end;

                    local v230 = rnum(0.08, 0.12);
                    PlayTween(Mesh, {
                        EasingStyle = "StandardProductive",
                        EasingDirection = "Out",
                        Time = v230,
                        Goal = {
                            Scale = Vector3.new(0, 7, 0) * p222
                        }
                    });
                    game.Debris:AddItem(v226, v230 * 3);
                    PlayTween(v227, {
                        EasingStyle = "StandardProductive",
                        EasingDirection = "Out",
                        Time = v230 * 3,
                        Goal = {
                            Transparency = 1,
                            Size = v227.Size + Vector3.new(15, 4, 15) * p222
                        }
                    });
                    game.Debris:AddItem(v227, v230 * 3);
                    task.wait(Random.new():NextNumber(0.01, 0.03));
                end;

                local function explode() -- Line: 1238
                    -- upvalues: PrimaryPart (copy), plr (ref), u207 (copy), Shared (ref), AtomicSlash (copy), u212 (copy), PlayAttachment (ref), PlayMesh (ref), ray (ref), ts (ref), rnum (ref)
                    local v231 = PrimaryPart.CFrame * CFrame.new(0, 0, -12);
                    shared.sfx({
                        SoundId = "rbxassetid://16054947177",
                        Volume = 10,
                        CFrame = v231
                    }):Play();

                    if plr.Character == u207.Character or (u207.Hit == plr.Character or (plr.Character.PrimaryPart.Position - v231.Position).magnitude <= 75) then
                        Shared.repfire({
                            Effect = "Camshake",
                            Last = 3,
                            Intensity = 15
                        });
                    end;

                    local v232 = AtomicSlash.FloorNew:Clone();
                    table.insert(u212, v232);
                    v232:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                    v232.Parent = workspace.Thrown;
                    Shared.RidePin(v232, PrimaryPart, 3, true);

                    for i = 1, 2 do
                        local v233 = AtomicSlash.AtomicSlash:Clone();
                        table.insert(u212, v233);
                        v233:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, i * -4));
                        v233.Parent = workspace.Thrown;
                        local v234;

                        if i == 2 then
                            v234 = i;

                            for _, descendant in pairs(v233:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 1.4, descendant.Lifetime.Max * 1.4);
                                end;
                            end;
                        else
                            v234 = i;

                            for _, descendant in pairs(v233:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 2, descendant.Lifetime.Max * 2);
                                end;
                            end;
                        end;

                        v233:ScaleTo(v234 * 6);
                        Shared.RidePin(v233, PrimaryPart, 3);
                        PlayAttachment(v233);
                        task.wait(0.1);

                        for _, descendant in pairs(v232:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 1.4, descendant.Lifetime.Max * 1.4);
                            end;
                        end;

                        v232:ScaleTo(2.4);
                        PlayAttachment(v232);
                    end;

                    task.spawn(function() -- Line: 1302
                        -- upvalues: AtomicSlash (ref), u212 (ref), PrimaryPart (ref), PlayMesh (ref)
                        for i = 1, 5 do
                            local v235 = AtomicSlash.ItsWindTime:Clone();
                            table.insert(u212, v235);
                            local v236 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            v235:SetPrimaryPartCFrame(v236 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                            v235:ScaleTo(2);
                            v235.Parent = workspace.Thrown;
                            PlayMesh({
                                T = 1,
                                EndT = 1,
                                Rider = PrimaryPart,
                                Model = v235,
                                Info = TweenInfo.new(0.7, Enum.EasingStyle.Sine)
                            });
                            task.wait(0.05);
                            local _ = i;
                        end;
                    end);
                    local v237 = AtomicSlash.SmokeRing:Clone();
                    table.insert(u212, v237);
                    v237:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                    v237.Parent = workspace.Thrown;
                    v237:ScaleTo(3);
                    Shared.RidePin(v237, PrimaryPart, 7, true);
                    PlayAttachment(v237);
                    local v238, v239 = ray({
                        dir = Vector3.new(0, -30, 0),
                        orig = PrimaryPart.Position
                    });

                    if v238 then
                        local v240 = AtomicSlash.FloorBlack:Clone();
                        table.insert(u212, v240);
                        v240:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -15) * CFrame.Angles(0, 1.5707963267948966, 0));
                        v240.PrimaryPart.Position = Vector3.new(v240.PrimaryPart.Position.X, v239.Y - 2, v240.PrimaryPart.Position.Z);
                        v240:ScaleTo(0.5);
                        v240.Parent = workspace.Thrown;
                        Shared.RidePin(v240, PrimaryPart, 8);

                        for _, descendant in pairs(v240:GetDescendants()) do
                            if descendant:IsA("Decal") then
                                if descendant.Parent.Parent.Name == "Black" then
                                    delay(3, function() -- Line: 1333
                                        -- upvalues: ts (ref), descendant (copy)
                                        ts:Create(descendant, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                                            Transparency = 1
                                        }):Play();
                                    end);
                                else
                                    delay(1.5, function() -- Line: 1337
                                        -- upvalues: ts (ref), descendant (copy)
                                        ts:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                            Transparency = 1
                                        }):Play();
                                    end);
                                end;
                            end;
                        end;
                    end;

                    for i = 1, 8 do
                        local v241 = AtomicSlash.WindTime:Clone();
                        table.insert(u212, v241);
                        v241:ScaleTo(rnum(1.5, 3));
                        local v242 = {
                            T = 0.9,
                            Rider = PrimaryPart,
                            Model = v241
                        };
                        local v243 = PrimaryPart.CFrame * CFrame.new(0, rnum(0, 0.5), 0);
                        local CFrame_Angles = CFrame.Angles;
                        local v244 = rnum(-25, 25);
                        local math_rad_ret = math.rad(v244);
                        local v245 = rnum(0, 360);
                        local math_rad_ret2 = math.rad(v245);
                        local v246 = rnum(-25, 25);
                        v242.Anchor = v243 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v246)));
                        v242.Info = TweenInfo.new(rnum(0.3, 0.5), Enum.EasingStyle.Sine);
                        PlayMesh(v242);
                        task.wait(0.05);
                        local _ = i;
                    end;
                end;

                if u207.Explode then
                    return explode();
                end;

                if u207.Camera and (u207.Character ~= plr.Character and u207.Hit ~= plr.Character) then
                    u207.Camera = nil;

                    return task.delay(5.18, explode);
                end;

                if u207.Camera then
                    local shared_sfx_ret = shared.sfx({
                        SoundId = "rbxassetid://16056232769",
                        Volume = 3,
                        Parent = workspace
                    });
                    shared_sfx_ret:Play();
                    ts:Create(shared_sfx_ret, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        Volume = 2
                    }):Play();
                    local u247 = {};

                    for _, child in pairs(game.ReplicatedStorage.Resources.AtomicSlash.ImpactFrame:GetChildren()) do
                        local v248 = child:Clone();
                        v248.Visible = true;
                        v248.Size = UDim2.new(0, 1, 0, 1);
                        v248.Position = UDim2.new(0, 0, 0, 0);
                        v248.Parent = plr.PlayerGui.ShiftLock;
                        table.insert(u247, v248);
                    end;

                    for _, child in pairs(game.ReplicatedStorage.Resources.AtomicSlash.ImpactFrame2:GetChildren()) do
                        local v249 = child:Clone();
                        v249.Visible = true;
                        v249.Size = UDim2.new(0, 1, 0, 1);
                        v249.Position = UDim2.new(0, 0, 0, 0);
                        v249.Parent = plr.PlayerGui.ShiftLock;
                        table.insert(u247, v249);
                    end;

                    task.delay(10, function() -- Line: 1396
                        -- upvalues: u247 (copy)
                        for _, v in pairs(u247) do
                            v:Destroy();
                        end;
                    end);
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local Hit = u207.Hit;
                    local CFrame2 = workspace_CurrentCamera.CFrame;
                    local CFrameValue = Instance.new("CFrameValue");
                    local sphere = workspace.Cutscenes.Atoms.sphere;
                    local blade = workspace.Cutscenes.Atoms.blade;
                    local Model = sphere.Model;
                    local atom = Model.atom;
                    local root = atom.root;
                    tick();
                    shared.SetCore(false, nil, true);
                    CFrameValue.Value = CFrame2;
                    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u250, u251 = Destruction.RideOf(Hit.PrimaryPart);
                    local v253 = CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 1420
                        -- upvalues: u250 (copy), Destruction (copy), u251 (copy), CFrameValue (copy)
                        local v252 = u250 and Destruction.RideFrame(u250);
                        workspace.CurrentCamera.CFrame = v252 and v252 * u251:Inverse() * CFrameValue.Value or CFrameValue.Value;
                    end);
                    ts:Create(CFrameValue, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        Value = CFrame.new(Hit.Torso.Position, Hit.Torso.Position + CFrame.new(CFrame2.Position, Hit.Torso.Position).lookVector * ((Hit.Torso.Position - CFrame2.Position).magnitude + 15))
                    }):Play();
                    ts:Create(workspace_CurrentCamera, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        FieldOfView = 15
                    }):Play();
                    root.PointLight.Range = 0;

                    for _, descendant in pairs(atom:GetDescendants()) do
                        if descendant:IsA("Decal") and (descendant.Parent.Name == "hollow" and descendant.Name == "color") then
                            descendant.Color3 = Color3.fromRGB(165, 74, 74);
                        end;

                        if descendant.Name == "glowthree" or (descendant.Name == "glowtwo" or descendant.Name == "glow") then
                            descendant.Transparency = 1;
                            descendant.Color3 = Color3.fromRGB(750, 200, 0);

                            if descendant.Name ~= "glow" then
                                descendant.Color3 = descendant.Parent.color.Color3;
                            end;
                        end;
                    end;

                    for _, child in pairs(Model:GetChildren()) do
                        if child:IsA("Part") then
                            child.Transparency = 0;
                        end;
                    end;

                    task.wait(0.43);
                    v253:Disconnect();
                    local u254 = 0;
                    local u255 = nil;
                    local u256 = 0;
                    local u257 = Shared.g_ATOMICSLASH or require(cutscenes["Atomic Slash"]);

                    if not Shared.g_ATOMICSLASH then
                        Shared.g_ATOMICSLASH = u257;
                    end;

                    local workspace_CurrentCamera2 = workspace.CurrentCamera;
                    ts:Create(workspace_CurrentCamera2, TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        FieldOfView = 120
                    }):Play();
                    workspace_CurrentCamera2.FieldOfView = 120;
                    local u258 = tick();
                    local Animation = Instance.new("Animation");
                    Animation.AnimationId = "rbxassetid://16050032822";
                    blade.AnimationController:LoadAnimation(Animation):Play();
                    local Animation2 = Instance.new("Animation");
                    Animation2.AnimationId = "rbxassetid://16050052625";
                    local u259 = atom.AnimationController:LoadAnimation(Animation2);
                    u259:Play();
                    local u260 = false;
                    local Character2 = plr.Character;
                    local u261 = false;
                    local u262 = false;
                    local u263 = false;
                    local u264 = false;
                    u255 = game:GetService("RunService").RenderStepped:Connect(function(p265) -- Line: 1492
                        -- upvalues: u254 (ref), u257 (copy), Character2 (copy), u259 (copy), ts (ref), root (copy), u260 (ref), smartEmit (ref), atom (copy), u263 (ref), sphere (copy), AtomicSlash (copy), u262 (ref), plr (ref), u264 (ref), u261 (ref), Model (copy), rnum (ref), workspace_CurrentCamera2 (copy), u256 (ref), u258 (copy), lerp (ref), u255 (ref), PrimaryPart (copy), explode (copy)
                        local v266 = p265 * 60;
                        u254 = u254 + v266;
                        local math_ceil_ret = math.ceil(u254);
                        local v267 = u257[tonumber(math_ceil_ret)];

                        if not (v267 and Character2.Parent) then
                            u255:Disconnect();
                            task.delay(0.035, function() -- Line: 1688
                                -- upvalues: PrimaryPart (ref), workspace_CurrentCamera2 (ref), ts (ref)
                                local v268 = PrimaryPart.CFrame * CFrame.new(
                                    0.121032715,
                                    4.415802,
                                    15.8661346,
                                    0.999988973,
                                    -0.000791892409,
                                    0.00464361906,
                                    -2.88034645e-8,
                                    0.985767841,
                                    0.168112651,
                                    -0.00471064448,
                                    -0.168110803,
                                    0.985756874
                                );
                                local Destruction2 = require(game.ReplicatedStorage.Destruction);
                                local u269 = Destruction2.RideKeep(v268);
                                workspace_CurrentCamera2.CFrame = CFrame.new(v268.Position, (PrimaryPart.CFrame + PrimaryPart.CFrame.lookVector * 10).Position + Vector3.new(0, 2, 0));
                                workspace_CurrentCamera2.CameraType = Enum.CameraType.Custom;
                                workspace_CurrentCamera2.FieldOfView = 60;
                                ts:Create(workspace_CurrentCamera2, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                    FieldOfView = 70
                                }):Play();
                                local u270 = tick();
                                local u271 = nil;
                                u271 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 1700
                                    -- upvalues: u270 (copy), u271 (ref), workspace_CurrentCamera2 (ref), Destruction2 (copy), u269 (copy), PrimaryPart (ref)
                                    if tick() - u270 > 0.15 then
                                        return u271:Disconnect();
                                    end;

                                    workspace_CurrentCamera2.CFrame = CFrame.new(Destruction2.RideGet(u269).Position, (PrimaryPart.CFrame + PrimaryPart.CFrame.lookVector * 10).Position);
                                end);
                                shared.SetCore(true, nil, true);
                            end);
                            explode();

                            return;
                        end;

                        if u259.TimePosition >= 0.7 and u259.TimePosition <= 0.73 then
                            ts:Create(root.PointLight, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                Range = 30
                            }):Play();
                        end;

                        if u259.TimePosition >= 2.61 and (u259.TimePosition <= 2.62 and not u260) then
                            u260 = true;
                            smartEmit(root.Attachment.Shards, 14);
                            smartEmit(root.Attachment.specs, 10);

                            for _, descendant in pairs(atom:GetDescendants()) do
                                if descendant:IsA("Decal") and (descendant.Parent.Name == "hollow" and descendant.Name == "color") then
                                    descendant.Color3 = Color3.fromRGB(98, 43, 43);
                                end;

                                if descendant.Name == "glowthree" or (descendant.Name == "glowtwo" or descendant.Name == "glow") then
                                    descendant.Transparency = 0.99;

                                    if descendant.Name == "glow" then
                                        descendant.Transparency = 0;
                                    end;

                                    descendant.Color3 = Color3.fromRGB(750, 200, 0);
                                end;
                            end;
                        end;

                        if u259.TimePosition >= 4.2 and (u259.TimePosition <= 4.24 and not u263) then
                            u263 = true;
                            local v272 = sphere.CFrame * CFrame.new(
                                -20.0560303,
                                8.92892456,
                                7.9296875,
                                0.160172313,
                                0.374019504,
                                -0.913484752,
                                0.000177487731,
                                0.925421953,
                                0.378938258,
                                0.987089097,
                                -0.0608575791,
                                0.148160577
                            );
                            local v273 = AtomicSlash.Explosion2:Clone();
                            v273:PivotTo(v272 * CFrame.new(0, 0, -8));
                            v273:ScaleTo(1);
                            v273.Parent = workspace.Thrown;
                            game:GetService("Debris"):AddItem(v273, 4);

                            for _, descendant in pairs(v273:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                                    descendant.Enabled = true;
                                end;
                            end;
                        end;

                        if u259.TimePosition >= 1.65 and (u259.TimePosition <= 1.69 and not u262) then
                            u262 = true;
                            task.spawn(function() -- Line: 1541
                                -- upvalues: plr (ref)
                                local v274 = game.ReplicatedStorage.Resources.AtomicSlash.ImpactFrame:Clone();
                                v274.Parent = plr.PlayerGui;
                                v274[1].ZIndex = 2;
                                v274[1].Visible = true;
                                task.wait(0.046);
                                v274[2].ZIndex = 3;
                                v274[2].Visible = true;
                                task.wait(0.046);
                                v274[3].ZIndex = 4;
                                v274[3].Visible = true;
                                task.wait(0.046);
                                v274:Destroy();
                            end);
                        end;

                        if u259.TimePosition >= 3.574 and (u259.TimePosition <= 3.65 and not u264) then
                            u264 = true;
                            task.spawn(function() -- Line: 1554
                                -- upvalues: plr (ref)
                                local v275 = game.ReplicatedStorage.Resources.AtomicSlash.ImpactFrame2:Clone();
                                v275.Parent = plr.PlayerGui;
                                v275[1].ZIndex = 2;
                                v275[1].Visible = true;
                                task.wait(0.046);
                                v275[2].ZIndex = 3;
                                v275[2].Visible = true;
                                task.wait(0.046);
                                v275:Destroy();
                            end);
                        end;

                        if u259.TimePosition >= 2.86 and (u259.TimePosition <= 2.88 and not u261) then
                            u261 = true;

                            for _, descendant in pairs(atom:GetDescendants()) do
                                if descendant:IsA("Decal") and (descendant.Parent.Name == "hollow" and descendant.Name == "glowthree") then
                                    descendant.Color3 = descendant.Parent.color.Color3;
                                    descendant.Transparency = 0;
                                    ts:Create(descendant, TweenInfo.new(1.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Color3 = Color3.fromRGB(750, 200, 0)
                                    }):Play();
                                    task.delay(0.7, function() -- Line: 1576
                                        -- upvalues: root (ref), atom (ref), AtomicSlash (ref), smartEmit (ref), sphere (ref), Model (ref), rnum (ref)
                                        for _, v in pairs({ root, atom.Top, atom.Bottom }) do
                                            local v276 = AtomicSlash.Explosion2:Clone();
                                            v276:PivotTo(v.CFrame);
                                            v276:ScaleTo(0.25);
                                            v276.Parent = workspace.Thrown;
                                            game:GetService("Debris"):AddItem(v276, 4);

                                            for _, descendant2 in pairs(v276:GetDescendants()) do
                                                if descendant2:IsA("ParticleEmitter") then
                                                    smartEmit(descendant2, descendant2:GetAttribute("EmitCount") or 1);
                                                end;
                                            end;

                                            task.wait(0.05);
                                        end;

                                        task.wait(0.2);
                                        local u277 = sphere.CFrame * CFrame.new(
                                            -20.0560303,
                                            8.92892456,
                                            7.9296875,
                                            0.160172313,
                                            0.374019504,
                                            -0.913484752,
                                            0.000177487731,
                                            0.925421953,
                                            0.378938258,
                                            0.987089097,
                                            -0.0608575791,
                                            0.148160577
                                        );
                                        local v278 = 1;
                                        local u279 = {};
                                        local v280 = {};

                                        for _, child in pairs(Model:GetChildren()) do
                                            if child:IsA("Part") and (child.Position - u277.Position).magnitude <= (root.Position - u277.Position).magnitude then
                                                if v278 % 3 == 0 then
                                                    table.insert(v280, child);
                                                end;

                                                v278 = v278 + 1;
                                            end;

                                            if child:IsA("Part") then
                                                table.insert(u279, child);
                                            end;
                                        end;

                                        local u281 = root;
                                        table.sort(u279, function(p282, p283) -- Line: 1611
                                            -- upvalues: u277 (copy)
                                            return (p282.Position - u277.Position).magnitude < (p283.Position - u277.Position).magnitude;
                                        end);
                                        table.sort(v280, function(p284, p285) -- Line: 1614
                                            -- upvalues: u281 (copy)
                                            return (p284.Position - u281.Position).magnitude < (p285.Position - u281.Position).magnitude;
                                        end);
                                        local u286 = false;
                                        task.spawn(function() -- Line: 1619
                                            -- upvalues: u279 (copy), u286 (ref)
                                            for _, v in pairs(u279) do
                                                v.Transparency = 1;

                                                if u286 then
                                                    break;
                                                end;

                                                task.wait();
                                            end;
                                        end);

                                        for _, v in pairs(v280) do
                                            local v287 = AtomicSlash.Explosion2:Clone();
                                            v287:PivotTo(v.CFrame);
                                            v287:ScaleTo(rnum(0.5, 0.9));
                                            v287.Parent = workspace.Thrown;
                                            game:GetService("Debris"):AddItem(v287, 4);

                                            for _, descendant2 in pairs(v287:GetDescendants()) do
                                                if descendant2:IsA("ParticleEmitter") then
                                                    local v288 = descendant2:GetAttribute("EmitCount") or 1;

                                                    if v288 > 2 then
                                                        v288 = v288 / 2;
                                                    end;

                                                    smartEmit(descendant2, v288);
                                                end;
                                            end;

                                            v.Transparency = 1;
                                            task.wait(rnum(0.02, 0.05));
                                        end;

                                        u286 = true;
                                    end);
                                end;
                            end;
                        end;

                        if workspace_CurrentCamera2.CameraType ~= Enum.CameraType.Scriptable then
                            workspace_CurrentCamera2.CameraType = Enum.CameraType.Scriptable;
                        end;

                        tonumber(v267.Name);
                        u256 = u256 + v266;
                        local fov = v267.fov;

                        if fov then
                            workspace_CurrentCamera2.FieldOfView = fov;

                            if tick() - u258 > 1.8 then
                                workspace_CurrentCamera2.FieldOfView = fov;
                            else
                                workspace_CurrentCamera2.FieldOfView = lerp(workspace_CurrentCamera2.FieldOfView, fov, 0.25);
                            end;
                        end;

                        if tick() - u258 < 0.3 then
                            workspace_CurrentCamera2.CFrame = sphere.CFrame * v267.cframe;

                            return;
                        end;

                        if tick() - u258 > 1.8 then
                            workspace_CurrentCamera2.CFrame = workspace_CurrentCamera2.CFrame:lerp(sphere.CFrame * v267.cframe, 0.9);

                            return;
                        end;

                        workspace_CurrentCamera2.CFrame = workspace_CurrentCamera2.CFrame:lerp(sphere.CFrame * v267.cframe, 0.25);
                    end);
                end;

                if not u207.Camera then
                    local u289 = nil;

                    for _, v in pairs(Character.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://16082123712" then
                            u289 = v;
                        end;
                    end;

                    table.insert(u212, Character.Humanoid.AnimationPlayed:Connect(function(p290) -- Line: 1728
                        -- upvalues: u289 (ref)
                        if p290.Animation.AnimationId == "rbxassetid://16057411888" then
                            u289 = p290;
                        end;
                    end));
                    local u291 = nil;
                    task.delay(0.7, function() -- Line: 1735
                        -- upvalues: u289 (ref), Character (copy), AtomicSlash (copy), u212 (copy), PlayAttachment (ref), PrimaryPart (copy), PlayMesh (ref), plr (ref), Shared (ref), u291 (ref), rnum (ref), PlayFlipBook (ref), ts (ref)
                        if not u289.IsPlaying then
                            return;
                        end;

                        local Main = Character:FindFirstChild("#KATANAWEAPON"):FindFirstChild("Main");

                        if Main then
                            local u292 = AtomicSlash.IgnitionV2:Clone();
                            table.insert(u212, u292);
                            u292:SetPrimaryPartCFrame(Main.CFrame * CFrame.new(0, -0.5, 0));
                            u292.Parent = workspace.Thrown;
                            task.spawn(function() -- Line: 1744
                                -- upvalues: u292 (copy), u289 (ref), Main (copy)
                                local v293 = tick();

                                while u292 and (u292.Parent and (task.wait() and (u292.Parent and (tick() - v293 <= 10 and u289.IsPlaying)))) do
                                    u292:SetPrimaryPartCFrame(Main.CFrame * CFrame.new(0, -0.5, 0));
                                end;
                            end);

                            for _, descendant in pairs(u292:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") and descendant.Parent.Name == "On" then
                                    descendant:GetAttribute("EmitDuration");
                                    descendant:SetAttribute("EmitDuration", 3);
                                end;
                            end;

                            PlayAttachment(u292);
                            local NumberValue = Instance.new("NumberValue");
                            table.insert(u212, NumberValue);
                            table.insert(u212, NumberValue.Changed:Connect(function() -- Line: 1765
                                -- upvalues: u292 (copy), NumberValue (copy)
                                u292:ScaleTo(NumberValue.Value);
                            end));
                            NumberValue.Value = 0.5;
                            task.spawn(function() -- Line: 1772
                                -- upvalues: u289 (ref), AtomicSlash (ref), u212 (ref), PrimaryPart (ref), PlayMesh (ref)
                                task.wait(0.1);

                                if not u289.IsPlaying then
                                    return;
                                end;

                                for i = 1, 5 do
                                    if not u289.IsPlaying then
                                        return;
                                    end;

                                    local v294 = AtomicSlash.ItsWindTime:Clone();
                                    table.insert(u212, v294);
                                    local v295 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    v294:SetPrimaryPartCFrame(v295 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                                    v294:ScaleTo(0.6);
                                    v294.Parent = workspace.Thrown;
                                    PlayMesh({
                                        T = 1,
                                        EndT = 1,
                                        Rider = PrimaryPart,
                                        Model = v294,
                                        Info = TweenInfo.new(0.7, Enum.EasingStyle.Sine)
                                    });
                                    task.wait(0.2);
                                    local _ = i;
                                end;
                            end);

                            for i = 1, 3 do
                                if not u289.IsPlaying then
                                    return;
                                end;

                                if plr.Character == Character then
                                    Shared.repfire({
                                        Effect = "Camshake",
                                        Intensity = i * 2
                                    });
                                end;

                                u291 = AtomicSlash.FloorNew:Clone();
                                table.insert(u212, u291);
                                u291:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                                u291:ScaleTo(i * 0.3);
                                u291.Parent = workspace.Thrown;
                                Shared.RidePin(u291, PrimaryPart, 3, true);

                                for _, descendant in pairs(u291:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 0.9, descendant.Lifetime.Max * 0.9);
                                    end;
                                end;

                                NumberValue.Value = NumberValue.Value + 0.9;
                                PlayAttachment(u291);
                                local v296 = AtomicSlash.SmokeRing:Clone();
                                table.insert(u212, v296);
                                v296:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                                v296.Parent = workspace.Thrown;
                                v296:ScaleTo(i * 0.3);
                                Shared.RidePin(v296, PrimaryPart, 7, true);
                                PlayAttachment(v296);

                                for _, descendant in pairs(v296:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 0.3, descendant.Lifetime.Max * 0.3);

                                        if descendant.Name == "Embers" then
                                            descendant.Lifetime = NumberRange.new(0.2, 0.4);
                                        end;
                                    end;
                                end;

                                task.wait(0.4);
                            end;

                            task.delay(0.3, function() -- Line: 1841
                                -- upvalues: u289 (ref), u212 (ref), Character (ref), AtomicSlash (ref), PlayAttachment (ref)
                                if not u289.IsPlaying then
                                    return;
                                end;

                                for _, v in pairs(u212) do
                                    if typeof(v) == "Instance" and v.Name == "IgnitionV2" then
                                        for _, descendant in pairs(v:GetDescendants()) do
                                            if descendant:IsA("ParticleEmitter") then
                                                if descendant.Name == "Blacker" and descendant.Parent.Name == "WW" then
                                                    descendant:Destroy();
                                                end;

                                                descendant.Enabled = false;
                                            end;
                                        end;
                                    end;
                                end;

                                task.wait(0.2);

                                if not u289.IsPlaying then
                                    return;
                                end;

                                local v297 = Character:FindFirstChild("Cube.001", true);

                                if v297 then
                                    local v298 = AtomicSlash.Begin3:Clone();
                                    table.insert(u212, v298);
                                    local Weld = Instance.new("Weld");
                                    Weld.Part0 = v298.PrimaryPart;
                                    Weld.Part1 = v297;
                                    Weld.C0 = CFrame.new(0, 1.3, 0);
                                    v298:ScaleTo(2);
                                    Weld.Parent = v298;
                                    v298.Parent = workspace.Thrown;
                                    PlayAttachment(v298);
                                end;
                            end);
                            task.delay(0.5, function() -- Line: 1877
                                -- upvalues: u289 (ref), AtomicSlash (ref), u212 (ref), PlayMesh (ref), PrimaryPart (ref), rnum (ref), Shared (ref), PlayAttachment (ref)
                                if not u289.IsPlaying then
                                    return;
                                end;

                                local v299 = AtomicSlash.Wind2:Clone();
                                table.insert(u212, v299);
                                v299:ScaleTo(1.2);
                                local v300 = {
                                    T = 0.7,
                                    Rider = PrimaryPart,
                                    Model = v299
                                };
                                local v301 = PrimaryPart.CFrame * CFrame.new(0, 0, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v302 = rnum(0, 360);
                                v300.Anchor = v301 * CFrame_Angles(0, math.rad(v302), 0);
                                v300.Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine);
                                PlayMesh(v300);
                                local v303 = AtomicSlash.BigWind:Clone();
                                table.insert(u212, v303);
                                v303:ScaleTo(0.3);
                                local v304 = {
                                    T = 0.7,
                                    Rider = PrimaryPart,
                                    Model = v303
                                };
                                local v305 = PrimaryPart.CFrame * CFrame.new(0, 0, 0);
                                local CFrame_Angles2 = CFrame.Angles;
                                local v306 = rnum(0, 360);
                                v304.Anchor = v305 * CFrame_Angles2(3.141592653589793, math.rad(v306), 0);
                                v304.Info = TweenInfo.new(0.35, Enum.EasingStyle.Sine);
                                PlayMesh(v304);
                                task.spawn(function() -- Line: 1890
                                    -- upvalues: u289 (ref), AtomicSlash (ref), u212 (ref), PrimaryPart (ref), Shared (ref), PlayAttachment (ref)
                                    for i = 1, 3 do
                                        if not u289.IsPlaying then
                                            return;
                                        end;

                                        local v307 = AtomicSlash.NewSmokey:Clone();
                                        table.insert(u212, v307);
                                        v307:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, i, 0));
                                        v307.Parent = workspace.Thrown;
                                        v307:ScaleTo(i * 0.7);
                                        Shared.RidePin(v307, PrimaryPart, 2, true);
                                        PlayAttachment(v307);
                                        local v308 = AtomicSlash.NewSmokey:Clone();
                                        table.insert(u212, v308);
                                        v308:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, i, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                                        v308.Parent = workspace.Thrown;
                                        v308:ScaleTo(i * 0.7);
                                        Shared.RidePin(v308, PrimaryPart, 2, true);
                                        PlayAttachment(v308);
                                        task.wait(0.05);
                                        local _ = i;
                                    end;

                                    local v309 = AtomicSlash.SmokeArea:Clone();
                                    table.insert(u212, v309);
                                    v309:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                                    v309.Parent = workspace.Thrown;
                                    v309:ScaleTo(4);
                                    Shared.RidePin(v309, PrimaryPart, 5, true);
                                    PlayAttachment(v309);
                                end);
                                local v310 = AtomicSlash.Floor:Clone();
                                table.insert(u212, v310);
                                v310:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                                v310:ScaleTo(3);
                                v310.Parent = workspace.Thrown;
                                Shared.RidePin(v310, PrimaryPart, 2, true);
                                PlayAttachment(v310);

                                for _, descendant in pairs(v310:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = true;
                                    end;
                                end;

                                task.wait(0.1);

                                if not u289.IsPlaying then
                                    return;
                                end;

                                for i = 1, 3 do
                                    local v311 = AtomicSlash.WindTime:Clone();
                                    table.insert(u212, v311);
                                    v311:ScaleTo(rnum(0.5, 0.8));
                                    local v312 = {
                                        T = 0.9,
                                        Rider = PrimaryPart,
                                        Model = v311
                                    };
                                    local v313 = PrimaryPart.CFrame * CFrame.new(0, rnum(0, 0.5), 0);
                                    local CFrame_Angles3 = CFrame.Angles;
                                    local v314 = rnum(0, 360, 0);
                                    local math_rad_ret = math.rad(v314);
                                    local v315 = rnum(0, 360, 0);
                                    local math_rad_ret2 = math.rad(v315);
                                    local v316 = rnum(0, 360, 0);
                                    v312.Anchor = v313 * CFrame_Angles3(math_rad_ret, math_rad_ret2, (math.rad(v316)));
                                    v312.Info = TweenInfo.new(rnum(0.3, 0.5), Enum.EasingStyle.Sine);
                                    PlayMesh(v312);
                                    local _ = i;
                                end;

                                task.wait(0.1);

                                if not u289.IsPlaying then
                                    return;
                                end;

                                for _, descendant in pairs(v310:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;
                            end);
                            task.wait(0.8);

                            if not u289.IsPlaying then
                                return;
                            end;

                            local u317 = Character:FindFirstChild("Cube.001", true);
                            spawn(function() -- Line: 1980
                                -- upvalues: u289 (ref), AtomicSlash (ref), u212 (ref), u317 (copy), PlayAttachment (ref)
                                wait(0.1);

                                if not u289.IsPlaying then
                                    return;
                                end;

                                local v318 = AtomicSlash.SwordWeld2:Clone();
                                table.insert(u212, v318);
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = v318;
                                Weld.Part1 = u317;
                                Weld.C0 = CFrame.Angles(0, 0, 1.5707963267948966);
                                Weld.Parent = v318;

                                if u317 then
                                    v318.CFrame = u317.CFrame * Weld.C0:Inverse();
                                end;

                                v318.Parent = workspace.Thrown;
                                local v319 = AtomicSlash.Ray2:Clone();
                                table.insert(u212, v319);
                                local Weld2 = Instance.new("Weld");
                                Weld2.Part0 = v319;
                                Weld2.Part1 = u317;
                                Weld2.C0 = CFrame.Angles(0, 0, 1.5707963267948966);
                                Weld2.Parent = v319;
                                v319.Parent = workspace.Thrown;
                                local v320 = AtomicSlash.Rayey:Clone();
                                table.insert(u212, v320);
                                local Weld3 = Instance.new("Weld");
                                Weld3.Part0 = v320;
                                Weld3.Part1 = u317;
                                Weld3.C0 = CFrame.Angles(0, 0, 1.5707963267948966);
                                Weld3.Parent = v320;
                                v320.Parent = workspace.Thrown;
                                wait(0.65);

                                for _, descendant in pairs(v318:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;

                                for _, descendant in pairs(v320:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;

                                if not u289.IsPlaying then
                                    return;
                                end;

                                PlayAttachment(v318);
                            end);
                            task.spawn(function() -- Line: 2048
                                -- upvalues: u289 (ref), Character (ref), AtomicSlash (ref), u212 (ref), PlayFlipBook (ref)
                                if not u289.IsPlaying then
                                    return;
                                end;

                                local v321 = Character:FindFirstChild("#KATANAWEAPON");

                                if v321 then
                                    local WeaponHold = v321:FindFirstChild("WeaponHold");
                                    local u322 = {};

                                    for _, descendant in pairs(v321:GetDescendants()) do
                                        if descendant:IsA("BasePart") then
                                            u322[descendant] = descendant.Transparency;
                                            descendant.Transparency = 1;
                                        end;
                                    end;

                                    local u323 = AtomicSlash.Red:Clone();
                                    table.insert(u212, u323);
                                    local Weld = Instance.new("Weld");
                                    Weld.Part0 = u323;
                                    Weld.Part1 = WeaponHold;
                                    Weld.C0 = CFrame.new(0.08, -2.27, 0);
                                    Weld.Parent = u323;
                                    u323.Parent = workspace.Thrown;
                                    u323:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 2070
                                        -- upvalues: u323 (copy), u322 (copy)
                                        if not u323.Parent then
                                            for i, v in pairs(u322) do
                                                i.Transparency = v;
                                            end;
                                        end;
                                    end);
                                    PlayFlipBook({
                                        Delta = 0.01,
                                        Repeat = 4,
                                        FPS = 3,
                                        Mesh = u323
                                    });
                                    task.wait(1.2);
                                    u323:Destroy();
                                end;
                            end);
                            ts:Create(NumberValue, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                Value = 3.5
                            }):Play();
                        end;
                    end);
                    tick();
                    task.delay(3.7, function() -- Line: 2092
                        -- upvalues: u289 (ref), AtomicSlash (copy), u212 (copy), PrimaryPart (copy), Shared (ref), PlayAttachment (ref), PlayMesh (ref)
                        if not u289.IsPlaying then
                            return;
                        end;

                        local v324 = AtomicSlash.PreSlash:Clone();
                        table.insert(u212, v324);
                        v324:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -8));
                        v324.Parent = workspace.Thrown;
                        Shared.RidePin(v324, PrimaryPart, 2);
                        PlayAttachment(v324);
                        task.spawn(function() -- Line: 2101
                            -- upvalues: u289 (ref), AtomicSlash (ref), u212 (ref), PrimaryPart (ref), PlayMesh (ref)
                            for i = 1, 5 do
                                if not u289.IsPlaying then
                                    return;
                                end;

                                local v325 = AtomicSlash.ItsWindTime:Clone();
                                table.insert(u212, v325);
                                local v326 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                v325:SetPrimaryPartCFrame(v326 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                                v325:ScaleTo(2);
                                v325.Parent = workspace.Thrown;
                                PlayMesh({
                                    T = 1,
                                    EndT = 1,
                                    Rider = PrimaryPart,
                                    Model = v325,
                                    Info = TweenInfo.new(0.7, Enum.EasingStyle.Sine)
                                });
                                task.wait(0.05);
                                local _ = i;
                            end;
                        end);
                        local v327 = AtomicSlash.FloorNew:Clone();
                        table.insert(u212, v327);
                        v327:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                        v327.Parent = workspace.Thrown;
                        Shared.RidePin(v327, PrimaryPart, 3, true);
                        v327:ScaleTo(1.5);
                        PlayAttachment(v327);
                    end);

                    return CONTINUE;
                end;
            end,

            SunriseEffects = function(u328, p329, p330, p331) -- Line: 2128, Name: SunriseEffects
                -- upvalues: plr (copy), Shared (copy), cutscenes (copy), lerp (copy), ts (copy), Lib (copy), PlayAttachment (copy), PlayMesh (copy), smartEmit (copy), rnum (copy), CONTINUE (copy)
                local function _(p332, p333, p334) -- Line: 2130
                    p333.EasingStyle = "Sine";
                    game:GetService("TweenService"):Create(p332, TweenInfo.new(p333.Time, Enum.EasingStyle[p333.EasingStyle]), p333.Goal):Play();
                end;

                local Character = u328.Character;
                local PrimaryPart = Character.PrimaryPart;
                local Hit = u328.Hit;
                local Character2 = plr.Character;
                Character:FindFirstChild("#KATANAWEAPON"):FindFirstChild("Cube.001");
                local u335 = {};
                local u336 = false;
                task.delay(14, function() -- Line: 2144
                    -- upvalues: u335 (copy), u336 (ref)
                    for _, v in pairs(u335) do
                        if typeof(v) == "Instance" then
                            v:Destroy();
                        elseif typeof(v) == "RBXScriptConnection" then
                            v:Disconnect();
                        end;
                    end;

                    u336 = true;
                end);
                local u337 = nil;

                for _, v in pairs(Character.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://16062712948" then
                        u337 = v;
                    end;
                end;

                if not u337 then
                    return;
                end;

                local u338 = false;
                local u339;

                if u328.Character == plr.Character or plr.Character == u328.Hit then
                    u339 = true;
                    shared.SetCore(false, nil, true);
                    local u340 = 0;
                    local u341 = nil;
                    local u342 = 0;
                    local u343 = nil;
                    local PrimaryPart2 = Character.PrimaryPart;

                    if u328.Character == plr.Character then
                        u343 = Shared.g_SUNRISEUSER or require(cutscenes["Sunrise User"]);

                        if not Shared.g_SUNRISEUSER then
                            Shared.g_SUNRISEUSER = u343;
                        end;
                    elseif u328.Hit == plr.Character then
                        u343 = Shared.g_SUNRISEVICTIM or require(cutscenes["Sunrise Victim"]);

                        if not Shared.g_SUNRISEVICTIM then
                            Shared.g_SUNRISEVICTIM = u343;
                        end;
                    end;

                    local Bind = u328.Bind;
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local _ = u328.Char;
                    local u344 = tick();

                    if plr.Character == u328.Character then
                        local Torso = plr.Character:FindFirstChild("Torso");
                        local u345;

                        if Torso then
                            u345 = Torso:FindFirstChild("Left Hip");
                        else
                            u345 = nil;
                        end;

                        task.spawn(function() -- Line: 2203
                            -- upvalues: u337 (ref), Bind (copy), u345 (ref)
                            tick();

                            while task.wait() and u337.IsPlaying do
                                if not Bind.Parent and u345 then
                                    u345.C0 = CFrame.new(-1, -1, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0) * CFrame.new(0, 0.001, 0);
                                    u345.C0 = CFrame.new(-1, -1, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0);
                                end;
                            end;
                        end);
                    end;

                    local Character3 = plr.Character;
                    local Character4 = plr.Character;
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u346 = nil;
                    local u347 = nil;
                    u341 = game:GetService("RunService").RenderStepped:Connect(function(p348) -- Line: 2223
                        -- upvalues: u340 (ref), u343 (ref), Character3 (copy), u338 (ref), u337 (ref), workspace_CurrentCamera (copy), u342 (ref), u344 (copy), lerp (ref), Character4 (copy), PrimaryPart2 (copy), Destruction (copy), u346 (ref), u347 (ref), u341 (ref), ts (ref)
                        local v349 = p348 * 60;
                        u340 = u340 + v349;
                        local math_ceil_ret = math.ceil(u340);
                        local v350 = u343[tonumber(math_ceil_ret)];

                        if v350 and (Character3.Parent and (not u338 and u337.IsPlaying)) then
                            if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                                workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                            end;

                            u342 = u342 + v349;

                            if v350 then
                                if tick() - u344 > 1.8 then
                                    workspace_CurrentCamera.FieldOfView = v350.fov;
                                else
                                    workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, v350.fov, 0.125);
                                end;
                            end;

                            if Character4:FindFirstChild("NoRotate") then
                                local v351 = PrimaryPart2.CFrame * v350.cframe;
                                local v352 = tick() - u344 > 1.8 and 0.9 or 0.125;
                                local v353, v354 = Destruction.RideOf(PrimaryPart2);

                                if not (v353 and v354) then
                                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(v351, v352);
                                    u346 = nil;

                                    return;
                                end;

                                workspace_CurrentCamera.CFrame = (u346 == v353 and u347 and v354 * u347 or workspace_CurrentCamera.CFrame):lerp(v351, v352);
                                local v355 = v354:ToObjectSpace(workspace_CurrentCamera.CFrame);
                                u346 = v353;
                                u347 = v355;
                            end;
                        else
                            u341:Disconnect();
                            shared.SetCore(true, nil, true);
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                            ts:Create(workspace_CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                            }):Play();
                        end;
                    end);
                else
                    u339 = nil;
                end;

                local Sunrise = game.ReplicatedStorage.Resources.Sunrise;
                local v356 = tick();
                local v357 = Sunrise.Stomp:Clone();
                table.insert(u335, v357);
                v357:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.25, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                v357.Parent = workspace.Thrown;
                Shared.RidePin(v357, PrimaryPart, 4);
                v357:ScaleTo(0.7);
                PlayAttachment(v357);
                task.wait(0.6);

                if not u337.IsPlaying then
                    return;
                end;

                for i = 1, 2 do
                    if not u337.IsPlaying then
                        return;
                    end;

                    local v358 = Sunrise.HitUp:Clone();
                    table.insert(u335, v358);
                    v358:SetPrimaryPartCFrame(CFrame.new(Hit.Torso.Position + Vector3.new(0, i + -1, 0)));
                    v358.Parent = workspace.Thrown;
                    v358:ScaleTo(i * 0.8);
                    Shared.RidePin(v358, Hit.PrimaryPart, 2, true);
                    PlayAttachment(v358);

                    if i == 2 then
                        local v359 = Sunrise.SolidWind:Clone();
                        table.insert(u335, v359);
                        v359:ScaleTo(0.5);
                        local v360 = v358.PrimaryPart.CFrame * CFrame.new(0, 0, 0);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        v359:SetPrimaryPartCFrame(v360 * CFrame_Angles(0, math.rad(math_random_ret), -1.5707963267948966));
                        PlayMesh({
                            T = 1,
                            Rider = PrimaryPart,
                            Model = v359,
                            Info = TweenInfo.new(0.35, Enum.EasingStyle.Exponential)
                        });
                    else
                        local v361 = Sunrise.AnotherWind:Clone();
                        table.insert(u335, v361);
                        v361:ScaleTo(1.4);
                        local v362 = v358.PrimaryPart.CFrame * CFrame.new(0, 0, 0);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        v361:SetPrimaryPartCFrame(v362 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                        PlayMesh({
                            T = 0,
                            Rider = PrimaryPart,
                            Model = v361,
                            Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                        });
                    end;

                    task.wait(0.05);
                    local _ = i;
                end;

                task.wait(0.35);

                if not u337.IsPlaying then
                    return;
                end;

                local u363 = Sunrise.Stomp:Clone();
                table.insert(u335, u363);
                u363:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                u363.Parent = workspace.Thrown;
                Shared.RidePin(u363, PrimaryPart, 4);
                PlayAttachment(u363);
                local v364 = Sunrise.Stomp:Clone();
                table.insert(u335, v364);
                v364:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                v364.Parent = workspace.Thrown;
                Shared.RidePin(v364, PrimaryPart, 4);
                PlayAttachment(v364);

                local function FireFeet(u365) -- Line: 2332
                    -- upvalues: Sunrise (copy), u335 (copy), Lib (ref), Character (copy), PrimaryPart (copy), PlayAttachment (ref)
                    task.spawn(function() -- Line: 2333
                        -- upvalues: Sunrise (ref), u335 (ref), Lib (ref), Character (ref), PrimaryPart (ref), u365 (copy), PlayAttachment (ref)
                        local v366 = Sunrise.FireStuff:Clone();
                        table.insert(u335, v366);
                        v366:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                        v366.Parent = workspace.Thrown;

                        if u365 then
                            v366:ScaleTo(u365);
                        end;

                        local v367 = tick();
                        PlayAttachment(v366);

                        while tick() - v367 < 1 and v366.PrimaryPart do
                            v366:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                            game:GetService("RunService").RenderStepped:Wait();
                        end;
                    end);
                end;

                local u368 = Sunrise.Stomp:Clone();
                table.insert(u335, u368);
                u368:ScaleTo(1);
                PlayAttachment(u368);
                u368:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                u368.Parent = workspace.Thrown;
                task.spawn(function() -- Line: 2361
                    -- upvalues: u337 (ref), u368 (copy), Lib (ref), Character (copy), PrimaryPart (copy)
                    local v369 = tick();

                    while tick() - v369 < 3 and u337.IsPlaying do
                        u368:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                        game:GetService("RunService").RenderStepped:Wait();
                    end;
                end);

                for _, descendant in pairs(u368:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;

                task.delay(1, function() -- Line: 2379
                    -- upvalues: u368 (copy)
                    for _, descendant in pairs(u368:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end);
                task.delay(0.2, function() -- Line: 2389
                    -- upvalues: u337 (ref), Sunrise (copy), u335 (copy), Lib (ref), Character (copy), PrimaryPart (copy), PlayMesh (ref), PrimaryPart (copy)
                    if not u337.IsPlaying then
                        return;
                    end;

                    local v370 = Sunrise.BackWind2:Clone();
                    table.insert(u335, v370);
                    v370:ScaleTo(0.3);
                    v370:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0) * CFrame.Angles(0, 0, 0));
                    PlayMesh({
                        T = 0.8,
                        Rider = PrimaryPart,
                        Model = v370,
                        Info = TweenInfo.new(0.35, Enum.EasingStyle.Sine)
                    });
                    local v371 = Sunrise.AnotherBack:Clone();
                    table.insert(u335, v371);
                    v371:ScaleTo(0.7);
                    v371:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                    PlayMesh({
                        T = 0.8,
                        Rider = PrimaryPart,
                        Model = v371,
                        Info = TweenInfo.new(0.45, Enum.EasingStyle.Sine)
                    });
                    task.wait(0.15);

                    if not u337.IsPlaying then
                        return;
                    end;

                    local v372 = Sunrise.AnotherOMG:Clone();
                    table.insert(u335, v372);
                    v372:ScaleTo(0.7);
                    v372:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, -5) * CFrame.Angles(-1.5707963267948966, 0, 0));
                    PlayMesh({
                        T = 0.8,
                        Rider = PrimaryPart,
                        Model = v372,
                        Info = TweenInfo.new(0.35, Enum.EasingStyle.Quad)
                    });
                end);
                task.wait(0.65);

                if not u337.IsPlaying then
                    return;
                end;

                local v373 = Sunrise.Stomp:Clone();
                table.insert(u335, v373);
                v373:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.25, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                v373.Parent = workspace.Thrown;
                Shared.RidePin(v373, PrimaryPart, 4);
                v373:ScaleTo(0.7);
                PlayAttachment(v373);

                local function Trail() -- Line: 2426
                    -- upvalues: Character (copy), Sunrise (copy), u335 (copy)
                    local v374 = Character:FindFirstChild("Cube.001", true);

                    if v374 then
                        local v375 = Sunrise.Trail.A0:Clone();
                        table.insert(u335, v375);
                        v375.Parent = v374;
                        local v376 = Sunrise.Trail.A1:Clone();
                        table.insert(u335, v376);
                        v376.Parent = v374;

                        for _, child in pairs(Sunrise.Trail:GetChildren()) do
                            if child:IsA("Trail") then
                                local v377 = child:Clone();
                                v377.Attachment0 = v375;
                                v377.Attachment1 = v376;
                                v377.Parent = workspace.Thrown;
                                game.Debris:AddItem(v377, 2);
                            end;
                        end;
                    end;
                end;

                task.wait(0.25);

                if not u337.IsPlaying then
                    return;
                end;

                local v378 = Sunrise.Stomp:Clone();
                table.insert(u335, v378);
                v378:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.25, 2) * CFrame.Angles(1.5707963267948966, 0, 0));
                v378.Parent = workspace.Thrown;
                Shared.RidePin(v378, PrimaryPart, 4);
                v378:ScaleTo(1);
                PlayAttachment(v378);
                local v379 = Sunrise.FootWind:Clone();
                table.insert(u335, v379);
                v379:ScaleTo(0.7);
                v379:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                PlayMesh({
                    T = 0.8,
                    Rider = PrimaryPart,
                    Model = v379,
                    Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                });
                task.delay(0.1, function() -- Line: 2468
                    -- upvalues: u337 (ref), Sunrise (copy), u335 (copy), Lib (ref), Character (copy), PrimaryPart (copy), PlayMesh (ref), PrimaryPart (copy), Shared (ref), u363 (copy), PlayAttachment (ref)
                    if not u337.IsPlaying then
                        return;
                    end;

                    local v380 = Sunrise.WindTime:Clone();
                    table.insert(u335, v380);
                    v380:ScaleTo(0.7);
                    v380:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0) * CFrame.Angles(0, 0, 0));
                    PlayMesh({
                        T = 0.8,
                        Rider = PrimaryPart,
                        Model = v380,
                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                    });
                    task.wait(0.1);

                    if not u337.IsPlaying then
                        return;
                    end;

                    local v381 = Sunrise.WindTime:Clone();
                    table.insert(u335, v381);
                    v381:ScaleTo(0.5);
                    v381:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0));
                    PlayMesh({
                        T = 0.8,
                        Rider = PrimaryPart,
                        Model = v381,
                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                    });
                    task.wait(0.1);

                    if not u337.IsPlaying then
                        return;
                    end;

                    local v382 = Sunrise.WindTime:Clone();
                    table.insert(u335, v382);
                    v382:ScaleTo(0.5);
                    v382:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, 0, 0) * CFrame.Angles(0, -1.5707963267948966, 0));
                    PlayMesh({
                        T = 0.8,
                        Rider = PrimaryPart,
                        Model = v382,
                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                    });
                    local v383 = Sunrise.FootWind:Clone();
                    table.insert(u335, v383);
                    v383:ScaleTo(1);
                    v383:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0) * CFrame.Angles(0, 0, 0));
                    PlayMesh({
                        T = 0.8,
                        Rider = PrimaryPart,
                        Model = v383,
                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                    });
                    local v384 = Sunrise.Stomp:Clone();
                    table.insert(u335, v384);
                    v384:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.25, 2) * CFrame.Angles(1.5707963267948966, 0, 0));
                    v384.Parent = workspace.Thrown;
                    Shared.RidePin(v384, PrimaryPart, 4);
                    u363:ScaleTo(0.7);
                    PlayAttachment(v384);
                end);
                task.wait(0.2);

                if u337.IsPlaying then
                    if Character:FindFirstChild("#KATANAWEAPON"):FindFirstChild("Main") then
                        task.delay(3.05 - (tick() - v356), function() -- Line: 2514
                            -- upvalues: u337 (ref), Character (copy), Sunrise (copy), u335 (copy), smartEmit (ref), Lib (ref), PrimaryPart (copy), Shared (ref), PrimaryPart (copy), PlayAttachment (ref), rnum (ref), PlayMesh (ref)
                            if not u337.IsPlaying then
                                return;
                            end;

                            local Main = Character:FindFirstChild("#KATANAWEAPON"):FindFirstChild("Main");
                            local v385 = Sunrise.WeaponHold.BurstEmit:Clone();
                            table.insert(u335, v385);
                            v385.Parent = Main.Parent.WeaponHold;

                            for _, descendant in pairs(v385:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount") or 0);
                                end;
                            end;

                            local u386 = Sunrise.WeaponHold.StrongFlame:Clone();
                            table.insert(u335, u386);
                            u386.Parent = Main.Parent.WeaponHold;
                            task.delay(2, function() -- Line: 2529
                                -- upvalues: u386 (copy)
                                for _, child in pairs(u386:GetChildren()) do
                                    child.Enabled = false;
                                end;
                            end);
                            local v387 = Sunrise.Stomp:Clone();
                            table.insert(u335, v387);
                            v387:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.25, 2) * CFrame.Angles(1.5707963267948966, 0, 0));
                            v387.Parent = workspace.Thrown;
                            Shared.RidePin(v387, PrimaryPart, 4);
                            v387:ScaleTo(3);
                            PlayAttachment(v387);

                            for _, descendant in pairs(v387:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 1.5, descendant.Lifetime.Max * 1.5);
                                end;
                            end;

                            local v388 = Sunrise.FloorAdjusted:Clone();
                            table.insert(u335, v388);
                            v388:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 0, 0));
                            v388:ScaleTo(2);
                            v388.Parent = workspace.Thrown;
                            Shared.RidePin(v388, PrimaryPart, 3, true);
                            PlayAttachment(v388);

                            for _, descendant in pairs(v388:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 0.2, descendant.Lifetime.Max * 0.2);
                                end;
                            end;

                            local v389 = Sunrise.WeaponHold.Burst:Clone();
                            table.insert(u335, v389);
                            v389.Parent = Character.PrimaryPart;

                            for _, descendant in pairs(v389:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount") or 0);
                                end;
                            end;

                            task.wait(0.4);

                            if not u337.IsPlaying then
                                return;
                            end;

                            task.spawn(function() -- Line: 2575
                                -- upvalues: u337 (ref), Sunrise (ref), u335 (ref), rnum (ref), Lib (ref), Character (ref), PrimaryPart (ref), PlayMesh (ref), PrimaryPart (ref)
                                for i = 1, 5 do
                                    if not u337.IsPlaying then
                                        return;
                                    end;

                                    local v390 = Sunrise.WindTime:Clone();
                                    table.insert(u335, v390);
                                    v390:ScaleTo(rnum(0.7, 1.5));
                                    local v391 = Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(-35, 35);
                                    local math_rad_ret = math.rad(math_random_ret);
                                    local math_random_ret2 = math.random(0, 360);
                                    local math_rad_ret2 = math.rad(math_random_ret2);
                                    local math_random_ret3 = math.random(-35, 35);
                                    v390:SetPrimaryPartCFrame(v391 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                    PlayMesh({
                                        T = 0.8,
                                        Rider = PrimaryPart,
                                        Model = v390,
                                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                                    });
                                    task.wait(0.05);
                                    local _ = i;
                                end;
                            end);
                        end);
                        task.wait(0.4);

                        if not u337.IsPlaying then
                            return;
                        end;

                        task.delay(3.65 - (tick() - v356), function() -- Line: 2595
                            -- upvalues: u337 (ref), Sunrise (copy), u335 (copy), rnum (ref), Lib (ref), Character (copy), PlayMesh (ref), PrimaryPart (copy), u368 (copy), PrimaryPart (copy), Shared (ref), PlayAttachment (ref)
                            if not u337.IsPlaying then
                                return;
                            end;

                            task.spawn(function() -- Line: 2599
                                -- upvalues: u337 (ref), Sunrise (ref), u335 (ref), rnum (ref), Lib (ref), Character (ref), PlayMesh (ref), PrimaryPart (ref)
                                for i = 1, 4 do
                                    if not u337.IsPlaying then
                                        return;
                                    end;

                                    local v392 = Sunrise.Blitz:Clone();
                                    table.insert(u335, v392);
                                    v392:ScaleTo(rnum(0.6, 1));
                                    local v393 = Lib.getTorsoCF(Character) * CFrame.new(0, 0, 7);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    v392:SetPrimaryPartCFrame(v393 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0));
                                    PlayMesh({
                                        T = 1,
                                        Rider = PrimaryPart,
                                        Model = v392,
                                        Info = TweenInfo.new(0.3, Enum.EasingStyle.Quad)
                                    });
                                    task.wait(0.05);
                                    local _ = i;
                                end;
                            end);
                            u368:ScaleTo(2);
                            task.spawn(function() -- Line: 2614
                                -- upvalues: u337 (ref), u368 (ref), Lib (ref), Character (ref), PrimaryPart (ref)
                                local v394 = tick();

                                while tick() - v394 < 3 and u337.IsPlaying do
                                    u368:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1, -1) * CFrame.Angles(1.5707963267948966, 0, 0));
                                    game:GetService("RunService").RenderStepped:Wait();
                                end;
                            end);

                            for _, descendant in pairs(u368:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = true;
                                end;
                            end;

                            task.delay(1.4, function() -- Line: 2633
                                -- upvalues: u368 (ref)
                                for _, descendant in pairs(u368:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;
                            end);
                            task.delay(0, function() -- Line: 2642
                                -- upvalues: Sunrise (ref), u335 (ref), Lib (ref), Character (ref), PrimaryPart (ref), PlayMesh (ref), PrimaryPart (ref), Shared (ref), PlayAttachment (ref), u337 (ref)
                                local v395 = Sunrise.BackWind2:Clone();
                                table.insert(u335, v395);
                                v395:ScaleTo(0.5);
                                v395:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, -15) * CFrame.Angles(0, 0, 0));
                                PlayMesh({
                                    T = 0.8,
                                    Rider = PrimaryPart,
                                    Model = v395,
                                    Info = TweenInfo.new(0.35, Enum.EasingStyle.Sine)
                                });
                                local v396 = Sunrise.BigWind:Clone();
                                table.insert(u335, v396);
                                v396:ScaleTo(0.35);
                                v396:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                                PlayMesh({
                                    T = 0.5,
                                    Rider = PrimaryPart,
                                    Model = v396,
                                    Info = TweenInfo.new(0.3, Enum.EasingStyle.Quad)
                                });
                                local v397 = Sunrise.Stomp:Clone();
                                table.insert(u335, v397);
                                v397:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.25, 2) * CFrame.Angles(1.5707963267948966, 0, 0));
                                v397.Parent = workspace.Thrown;
                                Shared.RidePin(v397, PrimaryPart, 4);
                                v397:ScaleTo(3);
                                PlayAttachment(v397);
                                task.wait(0.15);

                                if not u337.IsPlaying then
                                    return;
                                end;

                                local v398 = Sunrise.AnotherOMG:Clone();
                                v398:ScaleTo(1);
                                v398:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, -5) * CFrame.Angles(1.5707963267948966, 0, 0));
                                PlayMesh({
                                    T = 0.8,
                                    Rider = PrimaryPart,
                                    Model = v398,
                                    Info = TweenInfo.new(0.35, Enum.EasingStyle.Quad)
                                });
                            end);
                        end);
                        task.delay(0.8, function() -- Line: 2675
                            -- upvalues: u337 (ref), Sunrise (copy), u335 (copy), Lib (ref), Character (copy), PlayMesh (ref), PrimaryPart (copy)
                            if not u337.IsPlaying then
                                return;
                            end;

                            local v399 = Sunrise.Up1:Clone();
                            table.insert(u335, v399);
                            v399:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, 0, -4) * CFrame.Angles(1.5707963267948966, 0, 0));
                            v399:ScaleTo(1);
                            PlayMesh({
                                T = 0.5,
                                EndT = 1,
                                Rider = PrimaryPart,
                                Model = v399,
                                Info = TweenInfo.new(0.8, Enum.EasingStyle.Sine)
                            });
                            task.wait(0.6);

                            if u337.IsPlaying then
                            end;
                        end);
                        task.delay(1.5, function() -- Line: 2700
                            -- upvalues: u337 (ref), Sunrise (copy), u335 (copy), rnum (ref), Hit (copy), Shared (ref), PlayAttachment (ref), Lib (ref), Character (copy), PrimaryPart (copy), u339 (ref), plr (ref), smartEmit (ref), Character2 (copy), u338 (ref), u328 (copy), PrimaryPart (copy), PlayMesh (ref)
                            task.spawn(function() -- Line: 2701
                                -- upvalues: u337 (ref), Sunrise (ref), u335 (ref), rnum (ref), Hit (ref), Shared (ref), PlayAttachment (ref)
                                for i = 1, 16 do
                                    if not u337.IsPlaying then
                                        return;
                                    end;

                                    local v400 = Sunrise.AtomicSlash2:Clone();
                                    table.insert(u335, v400);
                                    v400:ScaleTo(rnum(1, 2));
                                    local CFrame2 = Hit.Torso.CFrame;
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    local math_rad_ret = math.rad(math_random_ret);
                                    local math_random_ret2 = math.random(0, 360);
                                    local math_rad_ret2 = math.rad(math_random_ret2);
                                    local math_random_ret3 = math.random(0, 360);
                                    v400:SetPrimaryPartCFrame(CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                    v400.Parent = workspace.Thrown;
                                    Shared.RidePin(v400, Hit.PrimaryPart, 1);
                                    game.Debris:AddItem(v400, 0.4);
                                    PlayAttachment(v400);
                                    task.wait(0.05);
                                    local _ = i;
                                end;
                            end);
                            task.wait(0.97);

                            if not u337.IsPlaying then
                                return;
                            end;

                            local v401 = Sunrise.AtomicSlash2:Clone();
                            table.insert(u335, v401);
                            v401:ScaleTo(4);
                            v401:SetPrimaryPartCFrame(Hit.Torso.CFrame);
                            v401.Parent = workspace.Thrown;
                            Shared.RidePin(v401, Hit.PrimaryPart, 1);
                            game.Debris:AddItem(v401, 0.4);
                            PlayAttachment(v401);
                            task.wait(0.1);

                            if not u337.IsPlaying then
                                return;
                            end;

                            local u402 = Sunrise.Constant2:Clone();
                            table.insert(u335, u402);
                            u402:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, 2, -5));
                            u402:ScaleTo(2);
                            u402.Parent = workspace.Thrown;
                            Shared.RidePin(u402, PrimaryPart, 4);

                            if u339 then
                                local u403 = {};

                                for _, child in pairs(game.ReplicatedStorage.Resources.Sunrise.ImpactFrame:GetChildren()) do
                                    local v404 = child:Clone();
                                    v404.Visible = true;
                                    v404.Size = UDim2.new(0, 1, 0, 1);
                                    v404.Position = UDim2.new(0, 0, 0, 0);
                                    v404.Parent = plr.PlayerGui.ShiftLock;
                                    table.insert(u403, v404);
                                end;

                                task.delay(10, function() -- Line: 2760
                                    -- upvalues: u403 (copy)
                                    for _, v in pairs(u403) do
                                        v:Destroy();
                                    end;
                                end);
                            end;

                            task.delay(0.5, function() -- Line: 2767
                                -- upvalues: Hit (ref)
                                shared.sfx({
                                    SoundId = "rbxassetid://16063559623",
                                    Volume = 10,
                                    CFrame = Hit.Torso.CFrame
                                }):Play();
                            end);
                            task.delay(1, function() -- Line: 2778
                                -- upvalues: u337 (ref), u402 (copy), Sunrise (ref), u335 (ref), Character (ref), Shared (ref), PrimaryPart (ref), smartEmit (ref), u339 (ref), Character2 (ref), plr (ref), u338 (ref), u328 (ref)
                                if not u337.IsPlaying then
                                    return;
                                end;

                                tick();
                                task.delay(0.35, function() -- Line: 2785
                                    -- upvalues: u402 (ref)
                                    for _, descendant in pairs(u402:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant.Enabled = false;
                                        end;
                                    end;
                                end);
                                task.delay(0.398773193359375, function() -- Line: 2792
                                    -- upvalues: Sunrise (ref), u335 (ref), Character (ref), Shared (ref), PrimaryPart (ref), smartEmit (ref)
                                    local v405 = Sunrise.FinalFX:Clone();
                                    table.insert(u335, v405);
                                    v405:SetPrimaryPartCFrame(Character.PrimaryPart.CFrame * CFrame.new(0, 3, -6));
                                    v405.Parent = workspace.Thrown;
                                    Shared.RidePin(v405, PrimaryPart, 3);

                                    for _, descendant in pairs(v405:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                                        end;
                                    end;
                                end);

                                if u339 then
                                    task.delay(0.05, function() -- Line: 2804
                                        -- upvalues: u337 (ref), Character2 (ref), plr (ref), u338 (ref), u328 (ref), Shared (ref)
                                        if not (u337.IsPlaying and Character2.Parent) then
                                            return;
                                        end;

                                        local v406 = game.ReplicatedStorage.Resources.Sunrise.ImpactFrame:Clone();
                                        v406.Parent = plr.PlayerGui;

                                        for i = 1, 12 do
                                            v406[i].ZIndex = i + 1;
                                            v406[i].Visible = true;
                                            task.wait(0.02);
                                            local _ = i;
                                        end;

                                        u338 = true;
                                        u337.TimePosition = 7.117;
                                        v406:Destroy();

                                        if plr.Character == u328.Character or (u328.Hit == plr.Character or (plr.Character.PrimaryPart.Position - u328.Hit.PrimaryPart.Position).magnitude <= 75) then
                                            Shared.repfire({
                                                Effect = "Camshake",
                                                Last = 3,
                                                Intensity = 18
                                            });
                                        end;
                                    end);
                                end;
                            end);
                            task.spawn(function() -- Line: 2838
                                -- upvalues: u337 (ref), Sunrise (ref), rnum (ref), Lib (ref), Character (ref), PrimaryPart (ref), PlayMesh (ref), PrimaryPart (ref)
                                for i = 1, 5 do
                                    if not u337.IsPlaying then
                                        return;
                                    end;

                                    local v407 = Sunrise.WindTime:Clone();
                                    v407:ScaleTo(rnum(2, 3));
                                    local v408 = Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(-35, 35);
                                    local math_rad_ret = math.rad(math_random_ret);
                                    local math_random_ret2 = math.random(0, 360);
                                    local math_rad_ret2 = math.rad(math_random_ret2);
                                    local math_random_ret3 = math.random(-35, 35);
                                    v407:SetPrimaryPartCFrame(v408 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                    PlayMesh({
                                        T = 0.8,
                                        Rider = PrimaryPart,
                                        Model = v407,
                                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                                    });
                                    task.wait(0.05);
                                    local _ = i;
                                end;
                            end);
                            local v409 = Sunrise.Stomp:Clone();
                            table.insert(u335, v409);
                            v409:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 1.25, 2) * CFrame.Angles(0, 0, 0));
                            v409.Parent = workspace.Thrown;
                            Shared.RidePin(v409, PrimaryPart, 4);
                            v409:ScaleTo(8);
                            PlayAttachment(v409);
                            local v410 = Sunrise.FootWind:Clone();
                            v410:ScaleTo(5);
                            v410:SetPrimaryPartCFrame(Lib.getTorsoCF(Character) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0) * CFrame.Angles(0, 0, 0));
                            PlayMesh({
                                T = 0.8,
                                Rider = PrimaryPart,
                                Model = v410,
                                Info = TweenInfo.new(0.5, Enum.EasingStyle.Sine)
                            });
                        end);
                    end;

                    return CONTINUE;
                end;
            end
        };
    end)(),
    (function(...) -- Line: 2871
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local rnum = Shared.rnum;
        local incam = Shared.incam;
        local getavailablepart = Shared.getavailablepart;
        local flips = Shared.flips;
        local ray = Shared.ray;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local PlayAttachment = Shared.PlayAttachment;

        return {
            SunsetCage = function(p411, p412, p413, p414) -- Line: 2891, Name: SunsetCage
                -- upvalues: ts (copy), plr (copy), incam (copy), Shared (copy), smartEmit (copy), ray (copy), CONTINUE (copy)
                local Char = p411.Char;
                local u415;

                if Char then
                    u415 = Char:FindFirstChild("HumanoidRootPart");
                else
                    u415 = Char;
                end;

                local Map = workspace:FindFirstChild("Map");
                local RunService = game:GetService("RunService");
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                RaycastParams_new_ret.FilterDescendantsInstances = { Map or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain };
                RaycastParams_new_ret.RespectCanCollide = true;

                local function ground(u416, p417) -- Line: 2903
                    -- upvalues: RaycastParams_new_ret (copy)
                    local function level(p418, p419) -- Line: 2904
                        -- upvalues: u416 (copy), RaycastParams_new_ret (ref)
                        local v420 = workspace:Raycast(u416 + Vector3.new(p418, 12, p419), Vector3.new(0, -40, 0), RaycastParams_new_ret);

                        if v420 then
                            v420 = v420.Position.Y;
                        end;

                        return v420;
                    end;

                    local v421 = {};

                    for i = 0, 7 do
                        local v422 = math.cos(i * 3.141592653589793 / 4) * p417;
                        local v423 = math.sin(i * 3.141592653589793 / 4) * p417;
                        local v424 = workspace:Raycast(u416 + Vector3.new(v422, 12, v423), Vector3.new(0, -40, 0), RaycastParams_new_ret);

                        if v424 then
                            v424 = v424.Position.Y;
                        end;

                        table.insert(v421, v424);
                        local _ = i;
                    end;

                    table.sort(v421);
                    local v425 = v421[math.ceil(#v421 / 2)];
                    local v426 = workspace:Raycast(u416 + Vector3.new(0, 12, 0), Vector3.new(0, -40, 0), RaycastParams_new_ret);

                    if v426 then
                        v426 = v426.Position.Y;
                    end;

                    local v427 = v426 or v425;

                    if v427 then
                        if v425 and v425 + 3 < v427 then
                            local v428 = 0;

                            for _, v in ipairs(v421) do
                                if math.abs(v - v427) < 1 then
                                    v428 = v428 + 1;
                                end;
                            end;

                            if v428 >= 2 then
                                v425 = v427;
                            end;
                        else
                            v425 = v427;
                        end;

                        local v429 = v425;

                        for _, v in ipairs(v421) do
                            if v <= v425 + 3 then
                                v429 = math.max(v429, v);
                            end;
                        end;

                        return Vector3.new(u416.X, v429 + 0.05, u416.Z);
                    end;
                end;

                local function spread(p430, u431, p432) -- Line: 2938
                    -- upvalues: ground (copy), ts (ref)
                    local Parent = u431.Parent;
                    local Attribute = u431:GetAttribute("FloorCount");
                    local Attribute2 = u431:GetAttribute("FloorRate");
                    local v433 = -u431:GetAttribute("FloorDelay");
                    local Part = Instance.new("Part");
                    Part.Name = "Ground";
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.Transparency = 1;
                    Part.Size = Vector3.new(0.05, 0.05, 0.05);
                    Part.CFrame = Parent.CFrame;
                    Part.Parent = p430;

                    local function put(p434, p435) -- Line: 2952
                        -- upvalues: ground (ref), Parent (copy), u431 (copy), Part (copy)
                        local v436 = math.random() * 3.141592653589793 * 2;
                        local Position = Parent.Position;
                        local v437 = math.cos(v436) * p434;
                        local v438 = math.sin(v436) * p434;
                        local v439 = ground(Position + Vector3.new(v437, 0, v438), u431.Size.Keypoints[#u431.Size.Keypoints].Value * 0.4);

                        if v439 then
                            local Attachment = Instance.new("Attachment");
                            Attachment.CFrame = Part.CFrame:ToObjectSpace(CFrame.new(v439));
                            Attachment.Parent = Part;
                            local v440 = u431:Clone();
                            v440:SetAttribute("FloorCount", nil);
                            v440.TimeScale = p435 and 1 or v440.TimeScale;
                            v440.Parent = Attachment;
                            v440:Emit(1);
                            task.delay(v440.Lifetime.Max / math.max(v440.TimeScale, 0.1) + 0.5, Attachment.Destroy, Attachment);
                        end;
                    end;

                    local v441 = (1 - u431.ShapePartial) ^ 2;
                    local math_ceil_ret = math.ceil(Attribute2 * (u431.Lifetime.Min + u431.Lifetime.Max) / 2 * v441 / (1 - v441));
                    local v442 = 0;
                    local v443 = 0;

                    while p432() and u431:IsDescendantOf(p430) do
                        local task_wait_ret = task.wait();
                        local v444 = task_wait_ret * u431.TimeScale;
                        v433 = v433 + v444;

                        if v433 >= 0 then
                            local v445 = Parent.Size.X / 2;
                            local v446 = Attribute + Attribute2 * v444;

                            for i = 1, math.floor(v446) do
                                local v447 = v441 + (1 - v441) * math.random();
                                put(v445 * math.sqrt(v447));
                                local _ = i;
                            end;

                            Attribute = v446 % 1;
                            v442 = math.min(v442 + task_wait_ret / 0.4, 1);

                            while v443 < math.floor(math_ceil_ret * v442 ^ 2) do
                                local v448 = v441 * (v443 + math.random()) / math_ceil_ret;
                                put(v445 * math.sqrt(v448), true);
                                v443 = v443 + 1;
                            end;
                        end;
                    end;

                    if u431:IsDescendantOf(p430) then
                        for _, descendant in ipairs(Part:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                ts:Create(descendant, TweenInfo.new(0.8), {
                                    TimeScale = math.max(descendant.TimeScale, 0.75)
                                }):Play();
                            end;
                        end;
                    end;

                    while u431:IsDescendantOf(p430) do
                        task.wait();
                    end;

                    Part:Destroy();
                end;

                local function play(u449, u450, p451) -- Line: 3001
                    -- upvalues: spread (copy), Map (copy)
                    local Folder = Instance.new("Folder");
                    Folder.Name = "SunsetCage";
                    Folder.Parent = workspace.Thrown;
                    task.delay(p451, Folder.Destroy, Folder);
                    local u452 = nil;
                    Folder.DescendantAdded:Connect(function(p453) -- Line: 3007
                        -- upvalues: spread (ref), Folder (copy), u452 (ref)
                        if p453:IsA("ParticleEmitter") and p453:GetAttribute("FloorCount") then
                            task.spawn(spread, Folder, p453, function() -- Line: 3009
                                -- upvalues: u452 (ref)
                                return not (u452 and u452.Released);
                            end);
                        end;
                    end);
                    local VFXCore = game.ReplicatedStorage.VFXCore;
                    local success, result = pcall(function() -- Line: 3015
                        -- upvalues: VFXCore (copy), u450 (copy), u449 (copy), Folder (copy), Map (ref)
                        return require(VFXCore.VFXCorePlayer).play(VFXCore.Skills["Sunset Cage"], {
                            whitelistOverride = true,
                            origin = u450,
                            branch = u449,
                            parent = Folder,
                            whitelist = { Map or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
                        });
                    end);
                    u452 = success and result and result or nil;

                    return u452;
                end;

                local function looking(p454) -- Line: 3028
                    -- upvalues: plr (ref), Char (copy), incam (ref)
                    local Character = plr.Character;

                    if Character and Character == Char then
                        return true;
                    end;

                    local v455 = Character and Character.PrimaryPart and (Character.PrimaryPart.Position - p454).Magnitude;

                    if v455 then
                        if v455 <= 68 then
                            v455 = true;
                        elseif v455 <= 130 then
                            v455 = incam(p454);
                        else
                            v455 = false;
                        end;
                    end;

                    return v455;
                end;

                local function shake(p456, p457, p458) -- Line: 3037
                    -- upvalues: plr (ref), Char (copy), incam (ref), Shared (ref)
                    local Character = plr.Character;
                    local v459;

                    if Character and Character == Char then
                        v459 = true;
                    else
                        v459 = Character and Character.PrimaryPart and (Character.PrimaryPart.Position - p456).Magnitude;

                        if v459 then
                            if v459 <= 68 then
                                v459 = true;
                            elseif v459 <= 130 then
                                v459 = incam(p456);
                            else
                                v459 = false;
                            end;
                        end;
                    end;

                    if v459 then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = p457,
                            Last = p458
                        });
                    end;
                end;

                if p411.End then
                    local v460 = workspace.Thrown:FindFirstChild("SunsetRing" .. p411.End);

                    if v460 then
                        v460:Destroy();
                    end;

                    return;
                end;

                if not p411.Ring then
                    local u461 = u415 and Char:FindFirstChildOfClass("Humanoid") and Char.Humanoid:FindFirstChildOfClass("Animator");

                    if u461 then
                        task.spawn(function() -- Line: 3136
                            local v462 = { game.ReplicatedStorage.Resources.AtomicFX.particleswephold };

                            for _, child in ipairs(game.ReplicatedStorage.VFXCore.Assets:GetChildren()) do
                                if string.find(child:GetAttribute("UsedBy") or "", "Sunset Cage", 1, true) then
                                    table.insert(v462, child);
                                end;
                            end;

                            for _, v in ipairs({ "120412563693302", "105245951639577", "104329977451678" }) do
                                local Sound = Instance.new("Sound");
                                Sound.Name = "SunsetCageSfxPark";
                                Sound.SoundId = "rbxassetid://" .. v;
                                Sound.Volume = 0;
                                Sound.Parent = workspace.Terrain;
                                game:GetService("Debris"):AddItem(Sound, 16);
                            end;

                            game:GetService("ContentProvider"):PreloadAsync(v462);
                        end);
                        task.spawn(function() -- Line: 3153
                            -- upvalues: u461 (copy), u415 (copy), Char (copy), smartEmit (ref), plr (ref), incam (ref), Shared (ref), ray (ref), play (copy), ts (ref)
                            local os_clock_ret = os.clock();
                            local v463 = nil;

                            while not v463 do
                                for _, v in ipairs(u461:GetPlayingAnimationTracks()) do
                                    if v.Animation and string.find(v.Animation.AnimationId, "93506280610226", 1, true) then
                                        v463 = v;
                                    end;
                                end;

                                if not v463 then
                                    if os.clock() - os_clock_ret > 1 or not u415:IsDescendantOf(workspace) then
                                        return;
                                    end;

                                    task.wait();
                                end;
                            end;

                            local shared_sfx_ret = shared.sfx({
                                SoundId = "rbxassetid://104329977451678",
                                Volume = 2.8,
                                Parent = u415,
                                TimePosition = v463.TimePosition
                            });
                            shared_sfx_ret:Resume();
                            local u464 = Char:FindFirstChild("#KATANAWEAPON");

                            if u464 then
                                u464 = u464:FindFirstChild("WeaponHold");
                            end;

                            local u465 = nil;
                            local u466 = nil;

                            local function blast() -- Line: 3180
                                -- upvalues: u465 (ref), u464 (copy), u466 (ref), smartEmit (ref), u415 (ref), plr (ref), Char (ref), incam (ref), Shared (ref)
                                local particleswephold = game.ReplicatedStorage.Resources.AtomicFX.particleswephold;
                                u465 = Instance.new("Part");
                                u465.Name = "SunsetCageFire";
                                u465.Size = u464.Size;
                                u465.CFrame = u464.CFrame;
                                u465.Transparency = 1;
                                u465.Massless = true;
                                u465.CanCollide = false;
                                u465.CanQuery = false;
                                u465.CanTouch = false;
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = u464;
                                Weld.Part1 = u465;
                                Weld.Parent = u465;
                                u465.Parent = workspace.Thrown;
                                u466 = particleswephold.StrongFlame:Clone();
                                u466.Parent = u465;

                                for _, child in ipairs(u466:GetChildren()) do
                                    child.Enabled = true;
                                end;

                                local v467 = particleswephold.BurstEmit:Clone();
                                v467.Parent = u465;

                                for _, child in ipairs(v467:GetChildren()) do
                                    if tonumber(child.Name) > 1 then
                                        smartEmit(child, child.Name);
                                    end;
                                end;

                                local Position = u415.Position;
                                local Character = plr.Character;
                                local v468;

                                if Character and Character == Char then
                                    v468 = true;
                                else
                                    v468 = Character and Character.PrimaryPart and (Character.PrimaryPart.Position - Position).Magnitude;

                                    if v468 then
                                        if v468 <= 68 then
                                            v468 = true;
                                        elseif v468 <= 130 then
                                            v468 = incam(Position);
                                        else
                                            v468 = false;
                                        end;
                                    end;
                                end;

                                if v468 then
                                    Shared.repfire({
                                        Effect = "Camshake",
                                        Intensity = 5,
                                        Last = nil
                                    });
                                end;
                            end;

                            local function calm() -- Line: 3210
                                -- upvalues: u466 (ref)
                                for _, v in ipairs(u466 and u466:GetChildren() or {}) do
                                    v.Enabled = false;
                                end;

                                u466 = nil;
                            end;

                            local v469 = nil;
                            local v470 = { 1.9, 2.34, 2.77 };

                            while v463.IsPlaying and u415:IsDescendantOf(workspace) do
                                if not v469 and v463.TimePosition >= 1.85 then
                                    local v471, v472 = ray({
                                        dir = Vector3.new(0, -25, 0),
                                        orig = u415.Position
                                    });
                                    local v473 = v471 and v472 + Vector3.new(0, 3, 0) or u415.Position;
                                    v469 = play("Pulses", CFrame.lookAt(v473, v473 + u415.CFrame.LookVector * Vector3.new(1, 0, 1)), 8) or true;
                                end;

                                if shared_sfx_ret.IsPlaying and math.abs(shared_sfx_ret.TimePosition - v463.TimePosition) > 0.12 then
                                    shared_sfx_ret.TimePosition = v463.TimePosition;
                                end;

                                if u464 and (not u465 and v463.TimePosition >= 2.9) then
                                    blast();
                                end;

                                if u466 and v463.TimePosition >= 3.09 then
                                    for _, v in ipairs(u466 and u466:GetChildren() or {}) do
                                        v.Enabled = false;
                                    end;

                                    u466 = nil;
                                end;

                                if v470[1] and v463.TimePosition >= v470[1] then
                                    table.remove(v470, 1);
                                    local Position = u415.Position;
                                    local Character = plr.Character;
                                    local v474;

                                    if Character and Character == Char then
                                        v474 = true;
                                    else
                                        v474 = Character and Character.PrimaryPart and (Character.PrimaryPart.Position - Position).Magnitude;

                                        if v474 then
                                            if v474 <= 68 then
                                                v474 = true;
                                            elseif v474 <= 130 then
                                                v474 = incam(Position);
                                            else
                                                v474 = false;
                                            end;
                                        end;
                                    end;

                                    if v474 then
                                        Shared.repfire({
                                            Effect = "Camshake",
                                            Intensity = 7.5,
                                            Last = nil
                                        });
                                    end;
                                end;

                                task.wait();
                            end;

                            for _, v in ipairs(u466 and u466:GetChildren() or {}) do
                                v.Enabled = false;
                            end;

                            u466 = nil;

                            if u465 then
                                task.delay(3, u465.Destroy, u465);
                            end;

                            if v469 and (v469 ~= true and v463.TimePosition < 3.09) then
                                v469:Release(0.2);
                            end;

                            if shared_sfx_ret and shared_sfx_ret.Parent then
                                ts:Create(shared_sfx_ret, TweenInfo.new(0.4), {
                                    Volume = 0
                                }):Play();
                                task.delay(0.4, shared_sfx_ret.Destroy, shared_sfx_ret);
                            end;
                        end);

                        return CONTINUE;
                    end;

                    return;
                end;

                local Position = p411.Ring.Position;
                local Radius = p411.Radius;
                local Folder = Instance.new("Folder");
                Folder.Name = "SunsetRing" .. p411.Id;
                Folder.Parent = workspace.Thrown;
                task.delay(p411.Time, Folder.Destroy, Folder);
                local u475 = play("Slash", p411.Ring, p411.Time + 7.5);
                local Character = plr.Character;
                local v476;

                if Character and Character == Char then
                    v476 = true;
                else
                    v476 = Character and Character.PrimaryPart and (Character.PrimaryPart.Position - Position).Magnitude;

                    if v476 then
                        if v476 <= 68 then
                            v476 = true;
                        elseif v476 <= 130 then
                            v476 = incam(Position);
                        else
                            v476 = false;
                        end;
                    end;
                end;

                if v476 then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 12.5,
                        Last = 1
                    });
                end;

                local shared_sfx_ret, u477 = shared.sfx({
                    SoundId = "rbxassetid://105245951639577",
                    Volume = 1.6,
                    Looped = true,
                    CFrame = p411.Ring,
                    RollOffMinDistance = Radius / 2
                });

                local function nearest() -- Line: 3071
                    -- upvalues: plr (ref), Position (copy), u477 (copy), Radius (copy)
                    local Character2 = plr.Character;

                    if Character2 then
                        Character2 = Character2:FindFirstChild("HumanoidRootPart");
                    end;

                    local v478 = Character2 and Character2.Position or workspace.CurrentCamera.CFrame.Position;
                    local v479 = (v478 - Position) * Vector3.new(1, 0, 1);
                    local v480 = v479.Magnitude > 0.01 and v479.Unit or Vector3.new(1, 0, 0);
                    u477.WorldPosition = Vector3.new(Position.X, v478.Y, Position.Z) + v480 * Radius;
                end;

                nearest();
                shared.sfx({
                    SoundId = "rbxassetid://120412563693302",
                    Volume = 3.2,
                    Parent = u477,
                    RollOffMinDistance = Radius
                }):Play();
                shared_sfx_ret:Play();
                local u481 = nil;
                local u482 = nil;
                local u490 = RunService.Heartbeat:Connect(function(p483) -- Line: 3089
                    -- upvalues: u477 (copy), nearest (copy), plr (ref), Position (copy), u482 (ref), Radius (copy), u481 (ref)
                    if u477.Parent then
                        nearest();
                    end;

                    local Character2 = plr.Character;
                    local v484;

                    if Character2 then
                        v484 = Character2:FindFirstChild("HumanoidRootPart");
                    else
                        v484 = Character2;
                    end;

                    if not v484 then
                        return;
                    end;

                    local v485 = (v484.Position - Position) * Vector3.new(1, 0, 1);
                    local Magnitude = v485.Magnitude;
                    local v486 = Magnitude > 0.01 and v485.Unit or Vector3.new(1, 0, 0);
                    local v487 = u482 and Magnitude - Radius + 3 or Radius + 3 - Magnitude;

                    if Character2 == u481 and 40 + v484.AssemblyLinearVelocity.Magnitude * p483 >= v487 then
                        if v487 > 0 and not (v484.Anchored or Character2:FindFirstChild("RootAnchor")) then
                            local v488 = u482 and v486 and v486 or -v486;
                            Character2:PivotTo(Character2:GetPivot() - v488 * v487);
                            local AssemblyLinearVelocity = v484.AssemblyLinearVelocity;
                            local v489 = v484.AssemblyLinearVelocity:Dot(v488);
                            v484.AssemblyLinearVelocity = AssemblyLinearVelocity - v488 * math.max(v489, 0);
                        end;

                        return;
                    end;

                    u481 = Character2;
                    u482 = Magnitude <= Radius;
                end);
                task.spawn(function() -- Line: 3112
                    -- upvalues: Folder (copy), u490 (ref), u475 (copy), ts (ref), shared_sfx_ret (copy)
                    while Folder.Parent do
                        task.wait();
                    end;

                    u490:Disconnect();

                    if u475 then
                        u475:Release(7, 1);
                    end;

                    ts:Create(shared_sfx_ret, TweenInfo.new(1), {
                        Volume = 0
                    }):Play();
                    task.delay(1, function() -- Line: 3121
                        -- upvalues: shared_sfx_ret (ref)
                        local Parent = shared_sfx_ret.Parent;
                        shared_sfx_ret:Destroy();

                        if Parent and Parent:IsA("Attachment") then
                            Parent:Destroy();
                        end;
                    end);
                end);
            end,

            SunsetEffects = function(u491, p492, p493, p494) -- Line: 3261, Name: SunsetEffects
                -- upvalues: Shared (copy), smartEmit (copy), ts (copy), incam (copy), flips (copy), rnum (copy), ray (copy), plr (copy), CONTINUE (copy)
                local function _(p495, p496, p497) -- Line: 3263
                    -- upvalues: Shared (ref), u491 (copy)
                    p496.EasingStyle = "Sine";
                    Shared.RideTween(p495, TweenInfo.new(p496.Time, Enum.EasingStyle[p496.EasingStyle]), p496.Goal, u491.Character.PrimaryPart);
                end;

                local Character = u491.Character;
                local PrimaryPart = Character.PrimaryPart;
                local u498 = Character:FindFirstChild("#KATANAWEAPON"):FindFirstChild("Cube.001");
                local u499 = {};
                local u500 = false;
                task.delay(11, function() -- Line: 3275
                    -- upvalues: u499 (copy), u500 (ref)
                    for _, v in pairs(u499) do
                        if typeof(v) == "Instance" then
                            v:Destroy();
                        elseif typeof(v) == "RBXScriptConnection" then
                            v:Disconnect();
                        end;
                    end;

                    u500 = true;
                end);
                local SunsetEffects = game.ReplicatedStorage.Resources.SunsetEffects;

                local function u502(p501) -- Line: 3289
                    -- upvalues: smartEmit (ref)
                    for _, descendant in pairs(p501:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            task.delay(descendant:GetAttribute("EmitDelay") or 0, function() -- Line: 3292
                                -- upvalues: smartEmit (ref), descendant (copy)
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end);
                        end;
                    end;
                end;

                local u503 = nil;
                local u504 = nil;

                for _, v in pairs(Character.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. u491.Id then
                        u503 = v;
                    end;
                end;

                if not u503 then
                    return;
                end;

                table.insert(u499, u503.Stopped:Connect(function() -- Line: 3310
                    -- upvalues: u500 (ref), u499 (copy), ts (ref)
                    if u500 then
                        return;
                    end;

                    for _, v in pairs(u499) do
                        if typeof(v) == "Instance" then
                            local v505 = v;

                            for _, descendant in pairs(v:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                elseif descendant:IsA("PointLight") then
                                    descendant.Range = 0;
                                    descendant.Brightness = 0;
                                end;
                            end;

                            if v505:IsA("BodyVelocity") then
                                v505:Destroy();
                            elseif v505:IsA("Sound") then
                                ts:Create(v505, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Volume = 0
                                }):Play();
                            end;
                        end;
                    end;
                end));
                local NumberValue = Instance.new("NumberValue");
                table.insert(u499, NumberValue);
                NumberValue.Value = 4.5;
                local u506 = {};
                spawn(function() -- Line: 3342
                    -- upvalues: u500 (ref), u503 (ref), u506 (copy)
                    local v507 = tick();

                    while not (u500 or (tick() - v507 > 10 or (u500 or not u503.IsPlaying))) do
                        for _, v in pairs(u506) do
                            if v.Name == "Stars" then
                                v.CFrame = v.CFrame * CFrame.Angles(0, 0.03490658503988659, 0);
                            else
                                v.CFrame = v.CFrame * CFrame.Angles(0, 0.3490658503988659, 0);
                            end;
                        end;

                        task.wait(0.01);
                    end;
                end);

                local function u511(p508) -- Line: 3359
                    -- upvalues: Shared (ref), u491 (copy), u499 (copy)
                    local Model = p508.Model;
                    local v509 = p508.Info or TweenInfo.new(1, Enum.EasingStyle.Sine);
                    local Start = Model:FindFirstChild("Start");
                    local End = Model:FindFirstChild("End");
                    local Stay = p508.Stay;
                    local Anchor = p508.Anchor;

                    if Start and End then
                        Model.PrimaryPart = Start;

                        for _, child in pairs(Model:GetChildren()) do
                            if child:IsA("BasePart") then
                                child.CanCollide = false;
                                child.Anchored = true;
                            end;
                        end;

                        if Anchor then
                            Model:SetPrimaryPartCFrame(Anchor);
                        end;

                        if p508.T then
                            Start.Transparency = p508.T;
                        end;

                        End.Transparency = 1;
                        Model.Parent = workspace.Thrown;
                        local v510 = Shared.RideTween(Start, v509, {
                            Transparency = 1,
                            Size = End.Size,
                            CFrame = End.CFrame
                        }, u491.Character.PrimaryPart);

                        if not Stay then
                            table.insert(u499, v510.Completed:Connect(function() -- Line: 3381
                                -- upvalues: Model (copy)
                                Model:Destroy();
                            end));
                        end;
                    end;
                end;

                local u512 = {};
                local u513 = {};

                local function createflip(p514) -- Line: 3392
                    -- upvalues: incam (ref), PrimaryPart (copy), u512 (copy), flips (ref), u499 (copy), u513 (copy), SunsetEffects (copy)
                    if incam(PrimaryPart.Position) then
                        if u512[p514] then
                            return u512[p514];
                        end;

                        local v515 = flips[p514];
                        local Part = Instance.new("Part");
                        u512[p514] = Part;
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanTouch = false;
                        Part.CanQuery = false;
                        Part.Transparency = 1;
                        Part.Size = v515.size;
                        local SpecialMesh = Instance.new("SpecialMesh");
                        SpecialMesh.MeshId = "rbxassetid://14392585539";
                        SpecialMesh.Parent = Part;
                        SpecialMesh.Scale = v515.scale;
                        local Decal = Instance.new("Decal");
                        Decal.Texture = "rbxassetid://14405023458";
                        Decal.Color3 = Color3.fromRGB(v515.color.R * 255, v515.color.G * 255, v515.color.B * 255);
                        Decal.Parent = Part;
                        table.insert(u499, Part);
                        u513[Part] = v515.folder;
                        Part.Parent = SunsetEffects.Flips;

                        return Part;
                    end;
                end;

                local u516 = 0.1;

                local function CreateWave(p517, p518) -- Line: 3424
                    -- upvalues: incam (ref), PrimaryPart (copy), PrimaryPart (copy), u499 (copy), rnum (ref), NumberValue (copy), u516 (ref), Shared (ref), u491 (copy), u513 (copy), u506 (copy)
                    if not (incam(PrimaryPart.Position) and p517) then
                        return;
                    end;

                    local v519 = { 0, 6 };
                    local v520 = { 1.5, 2.2 };
                    local v521 = p518 or PrimaryPart.CFrame;
                    local u522 = p517:Clone();
                    table.insert(u499, u522);
                    local v523 = v521 * CFrame.new(0, rnum(v519[1], v519[2]), 0);
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(-5, 5);
                    local math_rad_ret = math.rad(math_random_ret);
                    local math_random_ret2 = math.random(-360, 360);
                    local math_rad_ret2 = math.rad(math_random_ret2);
                    local math_random_ret3 = math.random(-5, 5);
                    u522.CFrame = v523 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                    local Scale = u522.Mesh.Scale;
                    u522.Mesh.Scale = u522.Mesh.Scale * 0.8 * NumberValue.Value;
                    u522.Decal.Transparency = 1;
                    local v524 = {
                        EasingStyle = "Sine",
                        Time = u516,
                        Goal = {
                            Transparency = 0
                        },
                        EasingStyle = "Sine"
                    };
                    Shared.RideTween(u522.Decal, TweenInfo.new(v524.Time, Enum.EasingStyle[v524.EasingStyle]), v524.Goal, u491.Character.PrimaryPart);
                    u522.Mesh.Scale = Scale;
                    local v525 = {
                        Time = 1.3,
                        EasingStyle = "Sine",
                        Goal = {
                            Scale = Scale * rnum(v520[1], v520[2]) * NumberValue.Value
                        },
                        EasingStyle = "Sine"
                    };
                    Shared.RideTween(u522.Mesh, TweenInfo.new(v525.Time, Enum.EasingStyle[v525.EasingStyle]), v525.Goal, u491.Character.PrimaryPart);
                    u522.Parent = workspace.Thrown;
                    local u526 = u513[p517];
                    local Decal = u522.Decal;
                    local u527 = u516 / 10;
                    task.spawn(function() -- Line: 3451
                        -- upvalues: u526 (copy), Decal (copy), u527 (copy), u522 (copy)
                        for _, v in pairs(u526) do
                            Decal.Texture = v[1];
                            task.wait(u527);
                        end;

                        u522:Destroy();
                    end);
                    table.insert(u506, u522);
                end;

                local function Floor() -- Line: 3461
                    -- upvalues: PrimaryPart (copy), ray (ref), SunsetEffects (copy), u499 (copy), rnum (ref), Shared (ref), u491 (copy), PrimaryPart (copy), u502 (copy)
                    local v528, v529 = ray({
                        dir = Vector3.new(0, -10, 0),
                        orig = (PrimaryPart.CFrame * CFrame.new(0, 0, -7)).Position
                    });

                    if v528 then
                        local u530 = SunsetEffects.FloorBurn:Clone();
                        table.insert(u499, u530);
                        local CFrame_new_ret = CFrame.new(v529);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(-360, 360);
                        u530:SetPrimaryPartCFrame(CFrame_new_ret * CFrame_Angles(0, math.rad(math_random_ret), 0));
                        u530:ScaleTo(rnum(0.4, 0.6));
                        spawn(function() -- Line: 3471
                            -- upvalues: u530 (copy), Shared (ref), u491 (ref)
                            for _, descendant in pairs(u530:GetDescendants()) do
                                if descendant:IsA("Decal") then
                                    delay(0.1, function() -- Line: 3478
                                        -- upvalues: descendant (copy), Shared (ref), u491 (ref)
                                        if descendant.Name == "Crack" then
                                            local v531 = {
                                                Time = 1,
                                                EasingStyle = "Linear",
                                                Goal = {
                                                    Transparency = 1
                                                },
                                                EasingStyle = "Sine"
                                            };
                                            Shared.RideTween(descendant, TweenInfo.new(v531.Time, Enum.EasingStyle[v531.EasingStyle]), v531.Goal, u491.Character.PrimaryPart);

                                            return;
                                        end;

                                        local v532 = {
                                            Time = 1,
                                            EasingStyle = "Linear",
                                            Goal = {
                                                Transparency = 1
                                            },
                                            EasingStyle = "Sine"
                                        };
                                        Shared.RideTween(descendant, TweenInfo.new(v532.Time, Enum.EasingStyle[v532.EasingStyle]), v532.Goal, u491.Character.PrimaryPart);
                                    end);
                                end;
                            end;

                            u530.Parent = workspace.Thrown;
                        end);
                    end;

                    local v533 = SunsetEffects.JustSmoke2:Clone();
                    table.insert(u499, v533);
                    v533:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, 0));
                    v533:ScaleTo(2);
                    v533.Parent = workspace.Thrown;
                    u502(v533);
                end;

                local v534 = plr.Character == Character and Character.PrimaryPart:FindFirstChildOfClass("BodyVelocity");

                if v534 then
                    v534:Destroy();
                end;

                local BodyVelocity = Instance.new("BodyVelocity");

                local function go(p535, p536) -- Line: 3508
                    -- upvalues: Character (copy), plr (ref), BodyVelocity (copy)
                    if Character ~= plr.Character then
                        return;
                    end;

                    BodyVelocity:SetAttribute("Speed", 400);
                end;

                local _ = PrimaryPart.CFrame;
                BodyVelocity.Name = "moveme";
                BodyVelocity.MaxForce = Vector3.new(40000, 0, 40000);
                BodyVelocity:SetAttribute("Speed", 0);
                BodyVelocity:SetAttribute("End", -1);
                BodyVelocity:SetAttribute("Fallout", 1);

                if Character == plr.Character then
                    BodyVelocity.Parent = Character.PrimaryPart;
                end;

                table.insert(u499, BodyVelocity);

                local function osfx(...) -- Line: 3529
                    -- upvalues: u499 (copy)
                    local shared_sfx_ret = shared.sfx(...);
                    table.insert(u499, shared_sfx_ret);

                    return shared_sfx_ret;
                end;

                local function douse(u537) -- Line: 3535
                    -- upvalues: Character (copy), u499 (copy)
                    local SunsetWindup = Character:FindFirstChild("SunsetWindup");

                    if not SunsetWindup then
                        return;
                    end;

                    local function off() -- Line: 3540
                        -- upvalues: SunsetWindup (copy), u537 (copy)
                        if not SunsetWindup:GetAttribute("Cage") then
                            return;
                        end;

                        for _, descendant in ipairs(u537:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") or descendant:IsA("Light") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;

                    local AttributeChangedSignal = SunsetWindup:GetAttributeChangedSignal("Cage");
                    table.insert(u499, AttributeChangedSignal:Connect(off));
                    off();
                end;

                local u538 = nil;
                local u539 = nil;
                local u540 = nil;
                delay(0.15, function() -- Line: 3557
                    -- upvalues: u503 (ref), osfx (copy), PrimaryPart (copy), u540 (ref), SunsetEffects (copy), u499 (copy), u498 (copy), douse (copy), u502 (copy), plr (ref), Character (copy), Shared (ref), PrimaryPart (copy), u539 (ref), u538 (ref)
                    if not u503.IsPlaying then
                        return;
                    end;

                    osfx({
                        SoundId = "rbxassetid://15514353641",
                        Volume = 4,
                        Parent = PrimaryPart
                    }):Play();
                    u540 = SunsetEffects.Ignition:Clone();
                    table.insert(u499, u540);
                    local Weld = Instance.new("Weld");
                    table.insert(u499, Weld);
                    Weld.Part0 = u540.PrimaryPart;
                    Weld.Part1 = u498;
                    Weld.C0 = CFrame.new(0, 1.3, 0);
                    Weld.Parent = u540;
                    u540.Parent = workspace.Thrown;
                    douse(u540);
                    u502(u540);
                    task.wait(0.25);

                    if not u503.IsPlaying then
                        return;
                    end;

                    if plr.Character == Character then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = 5,
                            Last = 1
                        });
                    end;

                    for _, descendant in pairs(u540:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    task.wait(0.1);

                    if not u503.IsPlaying then
                        return;
                    end;

                    local v541 = SunsetEffects.Floor:Clone();
                    table.insert(u499, v541);
                    v541:ScaleTo(1.6);
                    v541:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, 0));
                    v541.Parent = workspace.Thrown;
                    u539 = v541;
                    u502(v541);
                    u538 = SunsetEffects.On:Clone();
                    table.insert(u499, u538);
                    local Weld2 = Instance.new("Weld");
                    table.insert(u499, Weld2);
                    Weld2.Part0 = u538;
                    Weld2.Part1 = u498;
                    Weld2.C0 = CFrame.new(0, 2, 0);
                    Weld2.Parent = u538;

                    if u498 then
                        u538.CFrame = u498.CFrame * Weld2.C0:Inverse();
                    end;

                    u538.Parent = workspace.Thrown;
                    douse(u538);
                end);
                task.wait(1.2);

                if not u503.IsPlaying then
                    return;
                end;

                osfx({
                    SoundId = "rbxassetid://15514353397",
                    Volume = 4,
                    Parent = PrimaryPart
                }):Play();

                if plr.Character == Character then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 3
                    });
                end;

                BodyVelocity:SetAttribute("Fallout", 0.85);

                if Character == plr.Character then
                    BodyVelocity:SetAttribute("Speed", 400);
                end;

                BodyVelocity:SetAttribute("Goto", 2);
                BodyVelocity:SetAttribute("End", 1);
                local v542 = SunsetEffects.Slash1Part:Clone();
                table.insert(u499, v542);
                v542:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(0, 0, 1.5707963267948966));
                v542.Parent = workspace.Thrown;
                u502(v542);
                Floor();
                local u543 = SunsetEffects.NormalWind:Clone();
                table.insert(u499, u543);
                u543:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                u543.Parent = workspace.Thrown;
                u543:ScaleTo(0.8);
                u502(u543);
                task.wait(0.4);

                if not u503.IsPlaying then
                    return;
                end;

                local v544 = SunsetEffects.Slash2:Clone();
                table.insert(u499, v544);
                v544:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -2) * CFrame.Angles(0, -1.5707963267948966, 3.141592653589793));
                v544.Parent = workspace.Thrown;
                u543:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                u502(v544);
                u502(u543);

                if Character == plr.Character then
                    BodyVelocity:SetAttribute("Speed", 400);
                end;

                if plr.Character == Character then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 4
                    });
                end;

                Floor();
                task.wait(0.6);

                if not u503.IsPlaying then
                    return;
                end;

                local v545 = SunsetEffects.Slash3:Clone();
                table.insert(u499, v545);
                v545:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -2) * CFrame.Angles(0, -1.5707963267948966, 0));
                v545.Parent = workspace.Thrown;
                u543:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                u502(v545);
                u502(u543);
                Floor();

                if plr.Character == Character then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 5
                    });
                end;

                if Character == plr.Character then
                    BodyVelocity:SetAttribute("Speed", 400);
                end;

                task.wait(0.52);

                if not u503.IsPlaying then
                    return;
                end;

                local v546 = SunsetEffects.Slash4:Clone();
                table.insert(u499, v546);
                v546:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -2) * CFrame.Angles(0, -1.5707963267948966, 0));
                v546.Parent = workspace.Thrown;
                u543:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                u502(v546);
                u502(u543);
                Floor();

                if Character == plr.Character then
                    BodyVelocity:SetAttribute("Speed", 400);
                end;

                if plr.Character == Character then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 5
                    });
                end;

                task.wait(0.3);

                if not u503.IsPlaying then
                    return;
                end;

                task.delay(0.2, function() -- Line: 3721
                    -- upvalues: u503 (ref), u538 (ref), Shared (ref), u491 (copy)
                    if not u503.IsPlaying then
                        return;
                    end;

                    for _, descendant in pairs(u538:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("PointLight") then
                            local v547 = {
                                Time = 0.4,
                                EasingStyle = "Sine",
                                Goal = {
                                    Brightness = 0
                                },
                                EasingStyle = "Sine"
                            };
                            Shared.RideTween(descendant, TweenInfo.new(v547.Time, Enum.EasingStyle[v547.EasingStyle]), v547.Goal, u491.Character.PrimaryPart);
                        end;
                    end;
                end);
                task.delay(0.15, function() -- Line: 3732
                    -- upvalues: u503 (ref), osfx (copy), PrimaryPart (copy)
                    if not u503.IsPlaying then
                        return;
                    end;

                    osfx({
                        SoundId = "rbxassetid://15513083749",
                        Volume = 2,
                        Parent = PrimaryPart
                    }):Play();
                end);
                task.wait(0.45);

                if u503.IsPlaying then
                    BodyVelocity:Destroy();
                    local v548 = SunsetEffects.Begin:Clone();
                    table.insert(u499, v548);
                    local Weld = Instance.new("Weld");
                    table.insert(u499, Weld);
                    Weld.Part0 = v548.PrimaryPart;
                    Weld.Part1 = u498;
                    Weld.C0 = CFrame.new(0, 1.3, 0);
                    v548:ScaleTo(2);
                    Weld.Parent = u540;
                    v548.Parent = workspace.Thrown;
                    u502(v548);
                    local u549 = nil;
                    task.delay(0.2, function() -- Line: 3756
                        -- upvalues: u503 (ref), SunsetEffects (copy), u499 (copy), PrimaryPart (copy), plr (ref), Character (copy), Shared (ref), u502 (copy), u549 (ref)
                        if not u503.IsPlaying then
                            return;
                        end;

                        local v550 = SunsetEffects.JustSmoke2:Clone();
                        table.insert(u499, v550);
                        v550:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, 0));
                        v550:ScaleTo(1.3);
                        v550.Parent = workspace.Thrown;

                        if plr.Character == Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 1
                            });
                        end;

                        u502(v550);
                        u549 = SunsetEffects.Stary:Clone();
                        table.insert(u499, u549);
                        u549:SetPrimaryPartCFrame(PrimaryPart.CFrame);
                        u549:ScaleTo(2);
                        u549.Parent = workspace.Thrown;

                        for _, descendant in pairs(u549:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = true;
                            end;
                        end;

                        task.wait(0.3);

                        if not u503.IsPlaying then
                            return;
                        end;

                        for _, descendant in pairs(u549:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        task.delay(1, function() -- Line: 3790
                            -- upvalues: u549 (ref)
                            u549:ScaleTo(17);
                        end);
                    end);
                    local u551 = nil;
                    task.delay(0.75, function() -- Line: 3796
                        -- upvalues: u503 (ref), osfx (copy), PrimaryPart (copy), ts (ref), plr (ref), Character (copy), Shared (ref), SunsetEffects (copy), u499 (copy), PrimaryPart (copy), u502 (copy), u543 (copy), u539 (ref), u551 (ref), u491 (copy), u504 (ref), NumberValue (copy), u500 (ref), CreateWave (copy), createflip (copy), u549 (ref)
                        if not u503.IsPlaying then
                            return;
                        end;

                        local v552 = osfx({
                            SoundId = "rbxassetid://15514353167",
                            TimePosition = 0.28,
                            Volume = 2,
                            Parent = PrimaryPart
                        });
                        v552:Resume();
                        ts:Create(v552, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Volume = 7
                        }):Play();

                        if plr.Character == Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 6,
                                Last = 1
                            });
                        end;

                        local v553 = SunsetEffects.SwordInGround:Clone();
                        table.insert(u499, v553);
                        v553:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -1.3));
                        v553.Parent = workspace.Thrown;
                        u502(v553);
                        local v554 = SunsetEffects.FlameWind:Clone();
                        table.insert(u499, v554);
                        v554:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                        v554.Parent = workspace.Thrown;
                        v554:ScaleTo(3);
                        u502(v554);
                        u543:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                        u543:ScaleTo(2.5);
                        u502(u543);
                        u539:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, 0));
                        u539:ScaleTo(2);
                        u502(u539);
                        local v555 = SunsetEffects.LandStars:Clone();
                        table.insert(u499, v555);
                        v555:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -1.3));
                        v555.Parent = workspace.Thrown;
                        u502(v555);
                        u551 = SunsetEffects.FloorOn:Clone();
                        table.insert(u499, u551);
                        u551:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, -1.3));
                        u551.Parent = workspace.Thrown;
                        local NumberValue2 = Instance.new("NumberValue");
                        table.insert(u499, NumberValue2);
                        table.insert(u499, NumberValue2.Changed:Connect(function() -- Line: 3844
                            -- upvalues: u551 (ref), NumberValue2 (copy)
                            u551:ScaleTo(NumberValue2.Value);
                        end));
                        local u556 = SunsetEffects.BallGl:Clone();
                        table.insert(u499, u556);
                        u556.CFrame = PrimaryPart.CFrame * CFrame.new(0, 0, -1);
                        u556.Parent = workspace.Thrown;
                        u556.Size = Vector3.new(15, 15, 15);
                        local v557 = {
                            Time = 0.3,
                            EasingStyle = "StandardProductive",
                            Goal = {
                                Size = Vector3.new(55, 55, 55)
                            },
                            EasingStyle = "Sine"
                        };
                        Shared.RideTween(u556, TweenInfo.new(v557.Time, Enum.EasingStyle[v557.EasingStyle]), v557.Goal, u491.Character.PrimaryPart);
                        local v558 = {
                            Time = 0.2,
                            EasingStyle = "StandardProductive",
                            Goal = {
                                Transparency = 1
                            },
                            EasingStyle = "Sine"
                        };
                        Shared.RideTween(u556, TweenInfo.new(v558.Time, Enum.EasingStyle[v558.EasingStyle]), v558.Goal, u491.Character.PrimaryPart);
                        local v559 = SunsetEffects.GroundWind1:Clone();
                        table.insert(u499, v559);
                        local CFrame2 = PrimaryPart.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(-360, 360);
                        v559.CFrame = CFrame2 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                        v559.Size = v559.Size * 1.1 * 0.5;
                        v559.Transparency = 0.95;
                        v559.Parent = workspace.Thrown;
                        local v560 = {
                            Time = 0.4,
                            EasingStyle = "MozillaCurve",
                            Goal = {
                                Transparency = 1,
                                CFrame = v559.CFrame * CFrame.Angles(0, 3.141592653589793, 0),
                                Size = v559.Size * 2.4 * 0.5
                            },
                            EasingStyle = "Sine"
                        };
                        Shared.RideTween(v559, TweenInfo.new(v560.Time, Enum.EasingStyle[v560.EasingStyle]), v560.Goal, u491.Character.PrimaryPart);
                        delay(0.2, function() -- Line: 3863
                            -- upvalues: u556 (copy)
                            local v561 = u556:FindFirstChildOfClass("Highlight");

                            if v561 then
                                v561:Destroy();
                            end;

                            u556.Material = Enum.Material.Neon;
                        end);
                        u504 = true;
                        NumberValue.Value = 3;
                        spawn(function() -- Line: 3873
                            -- upvalues: u504 (ref), u500 (ref), u503 (ref), plr (ref), Character (ref), Shared (ref), CreateWave (ref), createflip (ref), PrimaryPart (ref)
                            local v562 = tick();

                            while u504 and (tick() - v562 <= 10 and (not u500 and u503.IsPlaying)) do
                                if plr.Character == Character then
                                    Shared.repfire({
                                        Effect = "Camshake",
                                        Intensity = 0.8
                                    });
                                end;

                                if math.random(1, 3) == 1 then
                                    for i = 1, math.random(1, 3) do
                                        CreateWave(createflip(math.random(1, 12)), PrimaryPart.CFrame);
                                        local _ = i;
                                    end;
                                end;

                                task.wait(0.05);
                            end;
                        end);
                        NumberValue2.Value = 0.2;
                        local v563 = {
                            Time = 2,
                            EasingStyle = "Linear",
                            Goal = {
                                Value = 1.5
                            },
                            EasingStyle = "Sine"
                        };
                        Shared.RideTween(NumberValue2, TweenInfo.new(v563.Time, Enum.EasingStyle[v563.EasingStyle]), v563.Goal, u491.Character.PrimaryPart);
                        local v564 = {
                            Time = 1.5,
                            EasingStyle = "Linear",
                            Goal = {
                                Value = 4.5
                            },
                            EasingStyle = "Sine"
                        };
                        Shared.RideTween(NumberValue, TweenInfo.new(v564.Time, Enum.EasingStyle[v564.EasingStyle]), v564.Goal, u491.Character.PrimaryPart);
                        task.wait(1.3);

                        if not u503.IsPlaying then
                            return;
                        end;

                        u549:ScaleTo(12);

                        for _, descendant in pairs(u549:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = true;
                            end;
                        end;

                        task.wait(1.3);

                        for _, descendant in pairs(u549:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);
                    task.delay(2.9, function() -- Line: 3922
                        -- upvalues: u503 (ref), SunsetEffects (copy), u499 (copy), PrimaryPart (copy), u502 (copy)
                        if not u503.IsPlaying then
                            return;
                        end;

                        local v565 = SunsetEffects.Pre:Clone();
                        table.insert(u499, v565);
                        v565:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                        v565:ScaleTo(2.5);
                        v565.Parent = workspace.Thrown;
                        u502(v565);
                    end);
                    task.delay(2.8, function() -- Line: 3931
                        -- upvalues: u503 (ref), u551 (ref), Shared (ref), u491 (copy), u504 (ref), osfx (copy), PrimaryPart (copy), plr (ref), Character (copy), SunsetEffects (copy), u499 (copy), u502 (copy), u511 (copy), NumberValue (copy), u516 (ref), CreateWave (copy), createflip (copy), ray (ref)
                        if not u503.IsPlaying then
                            return;
                        end;

                        for _, descendant in pairs(u551:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            elseif descendant:IsA("PointLight") then
                                local v566 = {
                                    Time = 0.4,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Brightness = 0
                                    },
                                    EasingStyle = "Sine"
                                };
                                Shared.RideTween(descendant, TweenInfo.new(v566.Time, Enum.EasingStyle[v566.EasingStyle]), v566.Goal, u491.Character.PrimaryPart);
                            end;
                        end;

                        u504 = false;

                        for i = 1, 2 do
                            osfx({
                                SoundId = "rbxassetid://15520217082",
                                Volume = 10,
                                CFrame = PrimaryPart.CFrame
                            }):Play();
                            local _ = i;
                        end;

                        if plr.Character == Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 20,
                                Last = 1
                            });
                        end;

                        for i = 1, 4 do
                            local u567 = i * 1;
                            local v568 = SunsetEffects.FloorAdjusted:Clone();
                            table.insert(u499, v568);
                            v568:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -1));
                            v568.Parent = workspace.Thrown;

                            if u567 == 1 then
                                v568:ScaleTo(0.2);
                            else
                                v568:ScaleTo(u567 * 1);
                            end;

                            local v569 = SunsetEffects.Crescents:Clone();
                            table.insert(u499, v569);
                            v569:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -1));
                            v569.Parent = workspace.Thrown;
                            v569:ScaleTo(u567 * 2);
                            u502(v569);
                            local u570 = SunsetEffects.BallGl:Clone();
                            table.insert(u499, u570);
                            u570.CFrame = PrimaryPart.CFrame * CFrame.new(0, 0, -5);
                            u570.Parent = workspace.Thrown;
                            u570.Size = Vector3.new(15, 15, 15) * u567;
                            local v571 = {
                                Time = 0.3,
                                EasingStyle = "StandardProductive",
                                Goal = {
                                    Size = Vector3.new(35, 35, 35) * u567
                                },
                                EasingStyle = "Sine"
                            };
                            Shared.RideTween(u570, TweenInfo.new(v571.Time, Enum.EasingStyle[v571.EasingStyle]), v571.Goal, u491.Character.PrimaryPart);
                            local v572 = {
                                Time = 0.2,
                                EasingStyle = "StandardProductive",
                                Goal = {
                                    Transparency = 1
                                },
                                EasingStyle = "Sine"
                            };
                            Shared.RideTween(u570, TweenInfo.new(v572.Time, Enum.EasingStyle[v572.EasingStyle]), v572.Goal, u491.Character.PrimaryPart);
                            local v573 = SunsetEffects.LandStars:Clone();
                            table.insert(u499, v573);
                            v573:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -1.3));
                            v573:ScaleTo(u567);
                            v573.Parent = workspace.Thrown;
                            u502(v573);
                            spawn(function() -- Line: 3992
                                -- upvalues: u503 (ref), SunsetEffects (ref), u499 (ref), PrimaryPart (ref), Shared (ref), u491 (ref), u567 (ref), u511 (ref)
                                task.wait(0.05);

                                if not u503.IsPlaying then
                                    return;
                                end;

                                for i2 = 1, 2 do
                                    local v574 = SunsetEffects.GroundWind1:Clone();
                                    table.insert(u499, v574);
                                    local CFrame2 = PrimaryPart.CFrame;
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(-360, 360);
                                    v574.CFrame = CFrame2 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                                    v574.Size = v574.Size * 0.7 * i2 * 1.2 * 1;
                                    v574.Transparency = 0.95;
                                    v574.Parent = workspace.Thrown;
                                    local v575 = {
                                        Time = 1,
                                        EasingStyle = "MozillaCurve",
                                        Goal = {
                                            Transparency = 1,
                                            CFrame = v574.CFrame * CFrame.Angles(0, 3.141592653589793, 0),
                                            Size = v574.Size * 2.4 * i2 * 1.2 * 1
                                        },
                                        EasingStyle = "Sine"
                                    };
                                    Shared.RideTween(v574, TweenInfo.new(v575.Time, Enum.EasingStyle[v575.EasingStyle]), v575.Goal, u491.Character.PrimaryPart);
                                    local _ = i2;
                                end;

                                task.wait(0.1);
                                local v576 = SunsetEffects.Wind1:Clone();
                                table.insert(u499, v576);
                                v576:ScaleTo(u567 * 1.1);
                                local v577 = PrimaryPart.CFrame * CFrame.new(0, u567 * 15, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(-360, 360);
                                v576:SetPrimaryPartCFrame(v577 * CFrame_Angles(0, math.rad(math_random_ret), 0) * CFrame.Angles(3.141592653589793, 0, 0));
                                u511({
                                    T = 0.8,
                                    Model = v576,
                                    Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                                });
                                local v578 = SunsetEffects.Wind2:Clone();
                                v578:ScaleTo(u567 * 0.7);
                                local v579 = PrimaryPart.CFrame * CFrame.new(0, u567 * 4, 0);
                                local CFrame_Angles2 = CFrame.Angles;
                                local math_random_ret2 = math.random(-360, 360);
                                v578:SetPrimaryPartCFrame(v579 * CFrame_Angles2(0, math.rad(math_random_ret2), 0));
                                u511({
                                    T = 0.8,
                                    Model = v578,
                                    Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                                });
                            end);
                            delay(0.2, function() -- Line: 4016
                                -- upvalues: u570 (copy)
                                local v580 = u570:FindFirstChildOfClass("Highlight");

                                if v580 then
                                    v580:Destroy();
                                end;

                                u570.Material = Enum.Material.Neon;
                            end);
                            local _ = i;

                            for i2, descendant in pairs(v568:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    local v581 = i2 * 0.1;
                                    descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * v581, descendant.Lifetime.Max * v581);

                                    if descendant.Name == "Embers" then
                                        descendant.Lifetime = NumberRange.new(0.2, 0.4);
                                    elseif descendant.Name == "FlamesOut" then
                                        descendant.Lifetime = NumberRange.new(0.3, 0.5);
                                    elseif descendant.Name == "SmokeyUp" then
                                        descendant.Lifetime = NumberRange.new(0.5, 1);
                                    elseif descendant.Name == "Lines" then
                                        descendant.Lifetime = NumberRange.new(0.2, 0.3);
                                    end;
                                end;
                            end;

                            u502(v568);
                            task.wait(0.15);

                            if not u503.IsPlaying then
                                return;
                            end;

                            local v582 = SunsetEffects.NewPre:Clone();
                            table.insert(u499, v582);
                            v582:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 1.5707963267948966));
                            v582.Parent = workspace.Thrown;
                            v582:ScaleTo(u567 * 4);
                            u502(v582);

                            if u567 == 2 then
                                local v583 = SunsetEffects.NextPre:Clone();
                                table.insert(u499, v583);
                                v583:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                                v583.Parent = workspace.Thrown;
                                v583:ScaleTo(1.7);
                                u502(v583);
                            elseif u567 == 3 then
                                local v584 = SunsetEffects.Next:Clone();
                                table.insert(u499, v584);
                                v584:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                                v584.Parent = workspace.Thrown;
                                v584:ScaleTo(2.5);
                                u502(v584);
                                local v585 = SunsetEffects.UpCy:Clone();
                                table.insert(u499, v585);
                                v585:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 30, 0));
                                v585.Parent = workspace.Thrown;
                                v585:ScaleTo(1);
                                u502(v585);
                                NumberValue.Value = 5;
                                u516 = 0.3;

                                for i2 = 1, 9 do
                                    CreateWave(createflip(math.random(1, 12)), PrimaryPart.CFrame * CFrame.new(0, i2 * 5, 0));
                                    local _ = i2;
                                end;
                            elseif u567 == 4 then
                                local v586, v587 = ray({
                                    dir = Vector3.new(0, -10, 0),
                                    orig = (PrimaryPart.CFrame * CFrame.new(0, 0, -3)).Position
                                });

                                if v586 then
                                    local u588 = SunsetEffects.Ground:Clone();
                                    table.insert(u499, u588);
                                    local CFrame_new_ret = CFrame.new(v587);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(-360, 360);
                                    u588:SetPrimaryPartCFrame(CFrame_new_ret * CFrame_Angles(0, math.rad(math_random_ret), 0));
                                    u588:ScaleTo(2);
                                    spawn(function() -- Line: 4093
                                        -- upvalues: u588 (copy), Shared (ref), u491 (ref)
                                        for _, descendant in pairs(u588:GetDescendants()) do
                                            if descendant:IsA("Decal") then
                                                delay(0.1, function() -- Line: 4100
                                                    -- upvalues: descendant (copy), Shared (ref), u491 (ref)
                                                    if descendant.Name == "Crack" then
                                                        local v589 = {
                                                            Time = 3,
                                                            EasingStyle = "Linear",
                                                            Goal = {
                                                                Transparency = 1
                                                            },
                                                            EasingStyle = "Sine"
                                                        };
                                                        Shared.RideTween(descendant, TweenInfo.new(v589.Time, Enum.EasingStyle[v589.EasingStyle]), v589.Goal, u491.Character.PrimaryPart);

                                                        return;
                                                    end;

                                                    local v590 = {
                                                        Time = 2,
                                                        EasingStyle = "Linear",
                                                        Goal = {
                                                            Transparency = 1
                                                        },
                                                        EasingStyle = "Sine"
                                                    };
                                                    Shared.RideTween(descendant, TweenInfo.new(v590.Time, Enum.EasingStyle[v590.EasingStyle]), v590.Goal, u491.Character.PrimaryPart);
                                                end);
                                            end;
                                        end;

                                        u588.Parent = workspace.Thrown;
                                    end);
                                end;
                            end;
                        end;
                    end);
                    task.delay(0.35, function() -- Line: 4118
                        -- upvalues: u503 (ref), u540 (ref), u502 (copy), u538 (ref), Shared (ref), u491 (copy)
                        if not u503.IsPlaying then
                            return;
                        end;

                        u540:ScaleTo(0.65);
                        u502(u540);

                        for _, descendant in pairs(u538:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = true;
                            elseif descendant:IsA("PointLight") then
                                local v591 = {
                                    Time = 0.4,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Brightness = 4
                                    },
                                    EasingStyle = "Sine"
                                };
                                Shared.RideTween(descendant, TweenInfo.new(v591.Time, Enum.EasingStyle[v591.EasingStyle]), v591.Goal, u491.Character.PrimaryPart);
                            end;
                        end;
                    end);
                    task.wait(3.75);
                    u500 = true;

                    for _, descendant in pairs(u538:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("PointLight") then
                            local v592 = {
                                Time = 0.4,
                                EasingStyle = "Sine",
                                Goal = {
                                    Brightness = 0
                                },
                                EasingStyle = "Sine"
                            };
                            Shared.RideTween(descendant, TweenInfo.new(v592.Time, Enum.EasingStyle[v592.EasingStyle]), v592.Goal, u491.Character.PrimaryPart);
                        end;
                    end;

                    return CONTINUE;
                end;
            end,

            SplitSecondCounterFinisher = function(u593, p594, p595, p596) -- Line: 4146, Name: SplitSecondCounterFinisher
                -- upvalues: PlayAttachment (copy), rnum (copy), PlayTween (copy), Shared (copy), plr (copy), getavailablepart (copy), PlayMesh (copy), CONTINUE (copy)
                local char = u593.char;
                local PrimaryPart = char.PrimaryPart;
                local hit = u593.hit;
                local v597 = require(game.ReplicatedStorage.Destruction).RideKeep(u593.CFrame);
                local SplitCounter = game.ReplicatedStorage.Resources.SplitCounter;
                local u598 = char:FindFirstChild("#KATANAWEAPON"):FindFirstChild("Cube.001");
                local u599 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://15487418517" then
                        u599 = v;
                    end;
                end;

                shared.sfx({
                    SoundId = "rbxassetid://15319781329",
                    Volume = 2,
                    Parent = PrimaryPart
                }):Play();

                local function u609(p600, p601, p602, p603) -- Line: 4168
                    -- upvalues: u599 (ref), SplitCounter (copy), PlayAttachment (ref), rnum (ref), PlayTween (ref)
                    if u599.IsPlaying then
                        local v604 = SplitCounter.SlashMesh:Clone();
                        local v605 = SplitCounter.SlashWind:Clone();
                        game.Debris:AddItem(v604, 0.3);
                        game.Debris:AddItem(v605, 0.3);
                        v604.CFrame = p601;
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(-360, 360);
                        local math_rad_ret = math.rad(math_random_ret);
                        local math_random_ret2 = math.random(-360, 360);
                        local math_rad_ret2 = math.rad(math_random_ret2);
                        local math_random_ret3 = math.random(-360, 360);
                        v605.CFrame = p601 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                        local Mesh = v604.Mesh;
                        Mesh.Scale = Vector3.new(0.1, 1, 0.1) * p600;

                        if p602 then
                            local v606 = SplitCounter.Bruh:Clone();
                            game.Debris:AddItem(v606, 1);
                            v606:SetPrimaryPartCFrame(p601);
                            v606.Parent = workspace.Thrown;
                            v606:ScaleTo(p600 * 0.8);
                            PlayAttachment(v606);
                            local v607 = SplitCounter.Bruh2:Clone();
                            game.Debris:AddItem(v607, 1);
                            v607:SetPrimaryPartCFrame(p601);
                            v607.Parent = workspace.Thrown;
                            v607:ScaleTo(p600 * 0.8);
                            PlayAttachment(v607);
                        end;

                        v605.Parent = workspace.Thrown;
                        v604.Parent = workspace.Thrown;

                        if p603 then
                            v604.Size = v604.Size + Vector3.new(0, p603, 0);
                        end;

                        local v608 = rnum(0.03, 0.08);
                        PlayTween(Mesh, {
                            EasingStyle = "StandardProductive",
                            EasingDirection = "Out",
                            Time = v608,
                            Goal = {
                                Scale = Vector3.new(0, 7, 0) * p600
                            }
                        });
                        PlayTween(v605, {
                            EasingStyle = "StandardProductive",
                            EasingDirection = "Out",
                            Time = v608 * 3,
                            Goal = {
                                Transparency = 1,
                                Size = v605.Size + Vector3.new(15, 4, 15) * p600
                            }
                        });
                        task.wait(Random.new():NextNumber(0.01, 0.03));
                    end;
                end;

                local function v614() -- Line: 4210
                    -- upvalues: char (copy), SplitCounter (copy), PrimaryPart (copy), PlayAttachment (ref)
                    for i = 1, 3 do
                        local v610 = i;
                        local v611 = {};

                        for _, descendant in pairs(char:GetDescendants()) do
                            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                v611[descendant] = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                descendant.Transparency = 1;
                            end;
                        end;

                        if v610 < 3 then
                            task.wait(0.05);
                        else
                            task.wait(0.05);
                        end;

                        for _, descendant in pairs(char:GetDescendants()) do
                            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                descendant.Transparency = v611[descendant];
                            end;
                        end;

                        task.wait(0.05);

                        if v610 == 1 then
                            local v612 = SplitCounter.TPNEW:Clone();
                            game:GetService("Debris"):AddItem(v612, 5);
                            v612:SetPrimaryPartCFrame(char.Torso.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                            v612.Parent = workspace.Thrown;
                            PlayAttachment(v612);
                        end;

                        if v610 == 3 then
                            local u613 = SplitCounter.TPNEW:Clone();
                            game:GetService("Debris"):AddItem(u613, 5);
                            u613:SetPrimaryPartCFrame(char.Torso.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                            u613.Parent = workspace.Thrown;
                            PlayAttachment(u613);
                            delay(0.05, function() -- Line: 4245
                                -- upvalues: PlayAttachment (ref), u613 (copy)
                                PlayAttachment(u613);
                            end);
                        end;
                    end;
                end;

                local v615 = SplitCounter.Smoke:Clone();
                game:GetService("Debris"):AddItem(v615, 10);
                v615:SetPrimaryPartCFrame(hit.PrimaryPart.CFrame + CFrame.new(hit.PrimaryPart.Position * Vector3.new(1, 0, 1), PrimaryPart.Position * Vector3.new(1, 0, 1)).lookVector * 12);
                v615:SetPrimaryPartCFrame(CFrame.new(v615.PrimaryPart.Position, (Vector3.new(hit.PrimaryPart.Position.X, v615.PrimaryPart.Position.Y, hit.PrimaryPart.Position.Z))));
                v615.Parent = workspace.Thrown;
                PlayAttachment(v615);

                for _, v in pairs({ hit }) do
                    local Magnitude = (v.HumanoidRootPart.Position - PrimaryPart.Position).Magnitude;
                    local v616 = SplitCounter.CounterLand.Part.Attachment:Clone();
                    game:GetService("Debris"):AddItem(v616, 5);
                    v616.Parent = v.HumanoidRootPart;
                    PlayAttachment(v616);
                    u609(rnum(2, 3), CFrame.new(PrimaryPart.Position, v.HumanoidRootPart.Position), true, Magnitude);
                    delay(0.1, function() -- Line: 4264
                        -- upvalues: u609 (copy), rnum (ref), PrimaryPart (copy), v (copy)
                        u609(rnum(3, 4), CFrame.new(PrimaryPart.Position, v.HumanoidRootPart.Position) * CFrame.Angles(1.5707963267948966, 0, 0), true);
                    end);
                    delay(1.883, function() -- Line: 4268
                        -- upvalues: u599 (ref)
                        local _ = u599.IsPlaying;
                    end);
                end;

                spawn(v614);
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local v617 = Destruction.RideGet(v597);

                if Destruction.RideOf(PrimaryPart) or Destruction.RidePart(v617.Position) then
                    Shared.repfire({
                        Effect = "Tween Root",
                        Time = 0.1,
                        KeepRotation = true,
                        Exit = true,
                        Root = PrimaryPart,
                        CFrame = v617,
                        TweenStyle = Enum.EasingStyle.Linear,
                        Style = Enum.EasingDirection.Out
                    });
                else
                    PlayTween(PrimaryPart, {
                        Time = 0.1,
                        EasingStyle = "Linear",
                        Goal = {
                            CFrame = u593.CFrame
                        }
                    });
                end;

                task.wait(0.4);
                task.delay(0.1, function() -- Line: 4298
                    -- upvalues: u598 (copy), u593 (copy), PlayAttachment (ref), plr (ref), hit (copy), char (copy), getavailablepart (ref), rnum (ref), Shared (ref), PlayMesh (ref)
                    local SplitSecond = game.ReplicatedStorage.Resources.SplitSecond;
                    local v618 = SplitSecond.SwordWeld:Clone();
                    game:GetService("Debris"):AddItem(v618, 5);
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = v618;
                    Weld.Part1 = u598;
                    Weld.C0 = CFrame.Angles(0, 0, 1.5707963267948966);
                    Weld.Parent = v618;
                    v618.Parent = workspace.Thrown;
                    local v619 = SplitSecond.Ray2:Clone();
                    game:GetService("Debris"):AddItem(v619, 5);
                    local Weld2 = Instance.new("Weld");
                    Weld2.Part0 = v619;
                    Weld2.Part1 = u598;
                    Weld2.C0 = CFrame.Angles(0, 0, 1.5707963267948966);
                    Weld2.Parent = v619;
                    v619.Parent = workspace.Thrown;
                    local v620 = SplitSecond.Rayey:Clone();
                    game:GetService("Debris"):AddItem(v620, 5);
                    local Weld3 = Instance.new("Weld");
                    Weld3.Part0 = v620;
                    Weld3.Part1 = u598;
                    Weld3.C0 = CFrame.Angles(0, 0, 1.5707963267948966);
                    Weld3.Parent = v620;
                    v620.Parent = workspace.Thrown;
                    delay(2.1, function() -- Line: 4324
                        -- upvalues: u593 (ref), SplitSecond (copy), u598 (ref), PlayAttachment (ref), plr (ref), hit (ref), char (ref), getavailablepart (ref), rnum (ref), Shared (ref), PlayMesh (ref)
                        if u593.Countered then
                            return;
                        end;

                        local v621 = SplitSecond.Final:Clone();
                        game:GetService("Debris"):AddItem(v621, 5);
                        local CFrame2 = u598.CFrame;
                        local Destruction2 = require(game.ReplicatedStorage.Destruction);
                        local u622 = Destruction2.RideKeep(CFrame2);
                        v621:SetPrimaryPartCFrame(u598.CFrame);
                        v621.Parent = workspace.Thrown;
                        PlayAttachment(v621);
                        local Position = workspace.CurrentCamera.CFrame.Position;

                        if plr.Character and plr.Character.PrimaryPart then
                            Position = plr.Character.PrimaryPart.Position;
                        end;

                        local u623 = (hit.PrimaryPart.Position - Position).magnitude > 40;

                        if hit == plr.Character or char == plr.Character then
                            u623 = nil;
                        end;

                        if not u623 then
                            shared.sfx({
                                SoundId = "rbxassetid://15489559064",
                                Volume = 6,
                                CFrame = hit.PrimaryPart.CFrame
                            }):Play();
                        end;

                        task.delay(0.1, function() -- Line: 4359
                            -- upvalues: u598 (ref)
                            shared.sfx({
                                SoundId = "rbxassetid://15473802381",
                                Volume = 10,
                                Parent = u598
                            }):Play();
                        end);
                        local u624 = {};
                        task.delay(8, function() -- Line: 4369
                            -- upvalues: u624 (copy)
                            for _, v in pairs(u624) do
                                if typeof(v) == "Instance" then
                                    v:Destroy();
                                else
                                    v:Disconnect();
                                end;
                            end;
                        end);
                        local TweenService = game:GetService("TweenService");
                        local NumberValue = Instance.new("NumberValue");
                        NumberValue.Value = 1;
                        table.insert(u624, NumberValue);
                        local u625 = false;
                        local Part = Instance.new("Part");
                        table.insert(u624, Part);
                        Part.Parent = workspace.Camera;
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.Color = Color3.new(2, 2, 2);
                        Part.Material = Enum.Material.SmoothPlastic;
                        Part.Shape = Enum.PartType.Cylinder;
                        Part.Size = Vector3.new(0, 0, 0);
                        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                        table.insert(u624, ColorCorrectionEffect);
                        ColorCorrectionEffect.Parent = game.Lighting;
                        local SurfaceGui = Instance.new("SurfaceGui");
                        table.insert(u624, SurfaceGui);
                        SurfaceGui.LightInfluence = 0;
                        SurfaceGui.Brightness = 125;
                        SurfaceGui.Face = Enum.NormalId.Right;
                        local ImageLabel = Instance.new("ImageLabel");
                        table.insert(u624, ImageLabel);
                        ImageLabel.Size = UDim2.new(1, 0, 1, 1);
                        ImageLabel.ImageColor3 = Color3.new(1, 1, 1);
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.Image = "rbxassetid://9208578430";
                        ImageLabel.Parent = SurfaceGui;
                        SurfaceGui.Parent = Part;
                        local u626 = nil;
                        local u627 = nil;
                        local u628 = nil;
                        local Model = Instance.new("Model");
                        table.insert(u624, Model);
                        Model.Parent = workspace.Thrown;
                        Model.Name = "Slashes";
                        local Part2 = Instance.new("Part");
                        table.insert(u624, Part2);
                        Part2.Anchored = true;
                        Part2.CanCollide = false;
                        Part2.Transparency = 1;
                        Part2.Parent = Model;
                        Model.PrimaryPart = Part2;
                        Part2.CFrame = hit.PrimaryPart.CFrame;

                        local function slash() -- Line: 4430
                            -- upvalues: getavailablepart (ref), u624 (copy), rnum (ref), hit (ref), Model (copy), TweenService (copy)
                            local u629 = getavailablepart() or Instance.new("Part");
                            table.insert(u624, u629);
                            local v630 = rnum(7, 45) * 18;
                            u629.Anchored = true;
                            u629.CanCollide = false;
                            u629.CanTouch = false;
                            u629.CanQuery = false;
                            u629.Size = Vector3.new(0.75, 0.75, 0);
                            u629.Position = hit.PrimaryPart.Position;
                            local CFrame3 = u629.CFrame;
                            local CFrame_Angles = CFrame.Angles;
                            local v631 = rnum(-360, 360);
                            local math_rad_ret = math.rad(v631);
                            local v632 = rnum(-360, 360);
                            local math_rad_ret2 = math.rad(v632);
                            local v633 = rnum(-360, 360);
                            u629.CFrame = CFrame3 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v633)));
                            u629.CFrame = u629.CFrame * CFrame.new(rnum(-76, 76), rnum(-76, 76), -v630);
                            local _ = math.random(1, 3) == 1;
                            local v634 = true;

                            if v634 then
                                u629.Size = u629.Size * Vector3.new(5, 5, 1);
                            end;

                            u629.Parent = Model;
                            TweenService:Create(u629, TweenInfo.new(rnum(0.1, 0.175), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = Vector3.new(v634 and 0 or u629.Size.X, v634 and 0 or u629.Size.Y, v630),
                                CFrame = u629.CFrame * CFrame.new(0, 0, v630)
                            }):Play();
                            task.delay(0.175, function() -- Line: 4454
                                -- upvalues: u629 (copy)
                                u629:Destroy();
                            end);
                        end;

                        local u635 = false;
                        task.delay(0.32, function() -- Line: 4460
                            -- upvalues: plr (ref), hit (ref), char (ref), u626 (ref), u624 (copy), u627 (ref), Model (copy), u628 (ref), u625 (ref), TweenService (copy), Part (copy), u635 (ref), slash (copy), Shared (ref)
                            local Position2 = workspace.CurrentCamera.CFrame.Position;

                            if plr.Character and plr.Character.PrimaryPart then
                                Position2 = plr.Character.PrimaryPart.Position;
                            end;

                            local u636 = (hit.PrimaryPart.Position - Position2).magnitude > 40;

                            if hit == plr.Character or char == plr.Character then
                                u636 = nil;
                            end;

                            task.delay(0.03, function() -- Line: 4471
                                -- upvalues: u636 (ref), u626 (ref), u624 (ref), hit (ref), char (ref), u627 (ref), Model (ref), u628 (ref)
                                if u636 then
                                    return;
                                end;

                                u626 = Instance.new("Highlight");
                                table.insert(u624, u626);
                                u626.OutlineTransparency = 1;
                                u626.FillTransparency = 0;
                                u626.FillColor = Color3.new(0, 0, 0);
                                u626.Parent = hit;
                                local Highlight = Instance.new("Highlight");
                                table.insert(u624, Highlight);
                                Highlight.OutlineTransparency = 1;
                                Highlight.FillTransparency = 0;
                                Highlight.FillColor = Color3.new(0, 0, 0);
                                Highlight.Parent = char;
                                u627 = Highlight;
                                local Highlight2 = Instance.new("Highlight");
                                table.insert(u624, Highlight2);
                                Highlight2.OutlineTransparency = 1;
                                Highlight2.FillTransparency = 0;
                                Highlight2.FillColor = Color3.new(0, 0, 0);
                                Highlight2.Parent = Model;
                                u628 = Highlight2;
                            end);
                            u625 = true;
                            TweenService:Create(Part, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = Vector3.new(u636 and 0 or 0.1, u636 and 0 or 0.5, u636 and 0 or 0.5)
                            }):Play();
                            task.delay(0.025, function() -- Line: 4502
                                -- upvalues: u635 (ref), u636 (ref), char (ref), plr (ref), hit (ref), slash (ref), Shared (ref)
                                local u637 = tick();
                                local u638 = 0;
                                local u639 = 0;
                                local u640 = nil;
                                u640 = shared.loop(function() -- Line: 4507
                                    -- upvalues: u635 (ref), u637 (copy), u640 (ref), u636 (ref), char (ref), plr (ref), hit (ref), u638 (ref), slash (ref), u639 (ref), Shared (ref)
                                    if u635 or tick() - u637 > 1 then
                                        u640();
                                    end;

                                    if not (u636 and (char ~= plr.Character and hit ~= plr.Character)) and tick() - u638 > 0.01 then
                                        u638 = tick();
                                        slash();
                                        slash();
                                        slash();
                                        slash();
                                        slash();
                                        slash();
                                        slash();
                                        slash();
                                    end;

                                    u639 = u639 + 1;

                                    if (hit == char or plr.Character == char) and u639 % 7 == 0 then
                                        Shared.repfire({
                                            Effect = "Camshake",
                                            Intensity = 0.25
                                        });
                                    end;
                                end, 60);
                            end);

                            if hit == char or plr.Character == char then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 6
                                });
                            end;
                        end);
                        local u641 = game.ReplicatedStorage.Resources.Impact:Clone();
                        table.insert(u624, u641);
                        u641.Parent = workspace.Cutscenes.Billboard;
                        u641.Enabled = true;
                        u641.Adornee = hit.PrimaryPart;
                        task.delay(0.85, function() -- Line: 4543
                            -- upvalues: plr (ref), hit (ref), char (ref), u641 (copy), u635 (ref), TweenService (copy)
                            local Position2 = workspace.CurrentCamera.CFrame.Position;

                            if plr.Character and plr.Character.PrimaryPart then
                                Position2 = plr.Character.PrimaryPart.Position;
                            end;

                            local v642 = (hit.PrimaryPart.Position - Position2).magnitude > 40;

                            if plr.Character == char or plr.Character == hit then
                                v642 = nil;
                            end;

                            if v642 then
                                return;
                            end;

                            u641[1].Size = UDim2.new(2, 0, 2, 0);
                            task.wait(0.03);
                            u641[1].Size = UDim2.new(0, 0, 0, 0);
                            u641[2].Size = UDim2.new(3, 0, 3, 0);
                            u635 = true;
                            task.wait(0.03);
                            u641[2].Size = UDim2.new(0, 0, 0, 0);
                            u641[1].Size = UDim2.new(2.5, 0, 2.5, 0);
                            u641[1].Rotation = 60;
                            task.wait(0.03);
                            u641[1].Size = UDim2.new(0, 0, 0, 0);
                            u641[2].Size = UDim2.new(3.5, 0, 3.5, 0);
                            u641[2].Rotation = 50;
                            task.wait(0.03);
                            u641[2].Rotation = 100;
                            u641[2].Size = UDim2.new(4.25, 0, 4.25, 0);
                            task.wait(0.03);
                            u641[2].Size = UDim2.new(0, 0, 0, 0);
                            u641.Symbol.Size = UDim2.new(5.5, 0, 5.5, 0);
                            local u643 = u641.Symbol:Clone();
                            u643.ImageTransparency = 0.75;
                            u643.Size = UDim2.new(2, 0, 2, 0);
                            u643.Parent = u641;
                            task.delay(0.1, function() -- Line: 4582
                                -- upvalues: TweenService (ref), u641 (ref), u643 (copy)
                                TweenService:Create(u641.Symbol, TweenInfo.new(0.19999999999999998, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    ImageColor3 = Color3.new(0.6, 0, 0)
                                }):Play();
                                TweenService:Create(u643, TweenInfo.new(0.19999999999999998, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    ImageColor3 = Color3.new(0.6, 0, 0)
                                }):Play();
                            end);
                            TweenService:Create(u641.Symbol, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = UDim2.new(3, 0, 3, 0)
                            }):Play();
                            TweenService:Create(u643, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = UDim2.new(6, 0, 6, 0)
                            }):Play();
                            task.delay(0.25, function() -- Line: 4598
                                -- upvalues: TweenService (ref), u643 (copy), u641 (ref)
                                TweenService:Create(u643, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Size = UDim2.new(0, 0, 0, 0)
                                }):Play();
                                TweenService:Create(u641.Symbol, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Size = UDim2.new(0, 0, 0, 0)
                                }):Play();
                                task.wait(0.5);
                            end);
                        end);
                        task.delay(1, function() -- Line: 4610
                            -- upvalues: u625 (ref), TweenService (copy), Part (copy), NumberValue (copy), u624 (copy), Model (copy), plr (ref), hit (ref), char (ref), u626 (ref), ImageLabel (copy), u627 (ref), u628 (ref), SurfaceGui (copy), ColorCorrectionEffect (copy), Shared (ref), SplitSecond (ref), PlayAttachment (ref), PlayMesh (ref), u623 (copy), rnum (ref)
                            u625 = false;
                            TweenService:Create(Part, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                Size = Vector3.new(0.1, 0, 0)
                            }):Play();
                            TweenService:Create(NumberValue, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Value = 0
                            }):Play();
                            local NumberValue2 = Instance.new("NumberValue");
                            table.insert(u624, NumberValue2);
                            NumberValue2.Value = 1;
                            local PropertyChangedSignal = NumberValue2:GetPropertyChangedSignal("Value");
                            table.insert(u624, PropertyChangedSignal:Connect(function() -- Line: 4626
                                -- upvalues: NumberValue2 (copy), Model (ref)
                                if NumberValue2.Value <= 0 then
                                    return;
                                end;

                                Model:ScaleTo(NumberValue2.Value);
                            end));
                            TweenService:Create(NumberValue2, TweenInfo.new(0.425, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Value = 0
                            }):Play();
                            local u644 = nil;
                            u644 = Part:GetPropertyChangedSignal("Size"):Connect(function() -- Line: 4637
                                -- upvalues: Part (ref), u644 (ref), plr (ref), hit (ref), char (ref), TweenService (ref), u626 (ref), ImageLabel (ref), u627 (ref), u628 (ref), SurfaceGui (ref), ColorCorrectionEffect (ref), Shared (ref), SplitSecond (ref), u624 (ref), PlayAttachment (ref), PlayMesh (ref), u623 (ref), rnum (ref)
                                if Part.Size.Y <= 0.4 then
                                    u644:Disconnect();
                                    local u645 = false;
                                    local Position2 = workspace.CurrentCamera.CFrame.Position;

                                    if plr.Character and plr.Character.PrimaryPart then
                                        Position2 = plr.Character.PrimaryPart.Position;
                                    end;

                                    local u646 = (hit.PrimaryPart.Position - Position2).magnitude > 40;

                                    if plr.Character == char or plr.Character == hit then
                                        u646 = nil;
                                    end;

                                    if not u646 then
                                        game.Lighting.ExposureCompensation = 10;
                                        u645 = true;
                                    end;

                                    TweenService:Create(Part, TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                        Size = Part.Size
                                    }):Play();
                                    task.delay(0.045, function() -- Line: 4660
                                        -- upvalues: u645 (ref), Part (ref), u626 (ref), ImageLabel (ref), u627 (ref), u628 (ref), SurfaceGui (ref), u646 (ref), ColorCorrectionEffect (ref), hit (ref), char (ref), plr (ref), Shared (ref), SplitSecond (ref), u624 (ref), PlayAttachment (ref), TweenService (ref), PlayMesh (ref), u623 (ref), rnum (ref)
                                        if u645 then
                                            game.Lighting.ExposureCompensation = 0;
                                        end;

                                        task.wait(0.045);

                                        for i = 1, 5 do
                                            if i % 2 == 0 then
                                                Part.Color = Color3.new(0, 0, 0);

                                                if u626 then
                                                    u626.FillColor = Color3.new(1, 1, 1);
                                                end;
                                            else
                                                Part.Color = Color3.new(1, 1, 1);

                                                if u626 then
                                                    u626.FillColor = Color3.new(0, 0, 0);
                                                end;
                                            end;

                                            local v647 = Part;
                                            v647.Size = v647.Size * 0.7;
                                            Part:SetAttribute("RealSize", Part.Size);
                                            task.wait(0.018750000000000003);
                                            local _ = i;
                                        end;

                                        local v648 = Part;
                                        v648.Size = v648.Size * 0.95;
                                        Part:SetAttribute("RealSize", Part.Size);
                                        Part.Transparency = 1;
                                        ImageLabel.Image = "rbxassetid://298984512";
                                        Part.Color = Color3.new(0, 0, 0);

                                        if u626 then
                                            u626:Destroy();
                                            u627:Destroy();
                                            u628:Destroy();
                                        end;

                                        task.wait(0.045);
                                        SurfaceGui.AlwaysOnTop = true;

                                        if not u646 then
                                            Part.Shape = Enum.PartType.Block;
                                            Part.Size = Vector3.new(0.1, 0.0175, 5);
                                            Part:SetAttribute("RealSize", Part.Size);
                                            ColorCorrectionEffect.Contrast = -2;
                                        end;

                                        task.wait(0.045);
                                        SurfaceGui.Enabled = false;

                                        local function RandomRot() -- Line: 4704
                                            local CFrame_Angles = CFrame.Angles;
                                            local math_random_ret = math.random(-360, 360);

                                            return CFrame_Angles(0, math.rad(math_random_ret), 0);
                                        end;

                                        if hit == char or plr.Character == char then
                                            Shared.repfire({
                                                Effect = "Camshake",
                                                Intensity = 2.5,
                                                Last = 0.5
                                            });
                                        end;

                                        local u649 = SplitSecond.FlowerBlastNew:Clone();
                                        table.insert(u624, u649);
                                        u649:SetPrimaryPartCFrame(hit.PrimaryPart.CFrame * CFrame.new(0, -hit.PrimaryPart.Size.Y * 1.5, 0));
                                        u649.Parent = workspace.Thrown;
                                        u649:ScaleTo(1);
                                        PlayAttachment(u649, 4);
                                        local NumberValue3 = Instance.new("NumberValue");
                                        table.insert(u624, NumberValue3);
                                        NumberValue3.Changed:Connect(function() -- Line: 4722
                                            -- upvalues: u649 (copy), NumberValue3 (copy)
                                            u649:ScaleTo(NumberValue3.Value);
                                        end);
                                        NumberValue3.Value = 1;
                                        TweenService:Create(NumberValue3, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Value = 2.5
                                        }):Play();
                                        delay(0.14, function() -- Line: 4730
                                            -- upvalues: u649 (copy)
                                            for _, descendant in pairs(u649:GetDescendants()) do
                                                if descendant:IsA("ParticleEmitter") and descendant.RotSpeed.Max > 10 then
                                                    descendant.RotSpeed = NumberRange.new(5, 5);
                                                end;
                                            end;
                                        end);
                                        local v650 = SplitSecond.Wind1:Clone();
                                        table.insert(u624, v650);
                                        local v651 = hit.PrimaryPart.CFrame * CFrame.new(0, 1, 0);
                                        local CFrame_Angles = CFrame.Angles;
                                        local math_random_ret = math.random(-360, 360);
                                        v650:SetPrimaryPartCFrame(v651 * CFrame_Angles(0, math.rad(math_random_ret), 0) * CFrame.Angles(3.141592653589793, 0, 0));
                                        PlayMesh({
                                            T = 0.9,
                                            Model = v650,
                                            Info = TweenInfo.new(0.25, Enum.EasingStyle.Quad)
                                        });
                                        local v652 = SplitSecond.Wind2:Clone();
                                        table.insert(u624, v652);
                                        local v653 = hit.PrimaryPart.CFrame * CFrame.new(0, 0, 0);
                                        local CFrame_Angles2 = CFrame.Angles;
                                        local math_random_ret2 = math.random(-360, 360);
                                        v652:SetPrimaryPartCFrame(v653 * CFrame_Angles2(0, math.rad(math_random_ret2), 0));
                                        PlayMesh({
                                            T = 0.9,
                                            Model = v652,
                                            Info = TweenInfo.new(0.3, Enum.EasingStyle.Quad)
                                        });
                                        local u654 = game.ReplicatedStorage.Resources.PinpointFinisher.BallGl:Clone();
                                        table.insert(u624, u654);
                                        u654.CFrame = hit.PrimaryPart.CFrame * CFrame.new(0, 0, -1);
                                        u654.Parent = workspace.Thrown;
                                        u654.Size = Vector3.new(18, 18, 18);
                                        TweenService:Create(u654, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                            Size = Vector3.new(70, 70, 70)
                                        }):Play();
                                        TweenService:Create(u654, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Transparency = 1
                                        }):Play();
                                        delay(0.1, function() -- Line: 4759
                                            -- upvalues: u654 (copy)
                                            local Highlight = u654.Highlight;

                                            if Highlight then
                                                Highlight:Destroy();
                                            end;

                                            u654.Material = Enum.Material.Neon;
                                        end);
                                        shared.sfx({
                                            SoundId = "rbxassetid://15489227137",
                                            Volume = 10,
                                            CFrame = hit.Torso.CFrame
                                        }):Play();

                                        if u623 then
                                            shared.sfx({
                                                SoundId = "rbxassetid://15522989080",
                                                Volume = 10,
                                                CFrame = hit.Torso.CFrame
                                            }):Play();
                                        end;

                                        Shared.repfire({
                                            Effect = "BreakJoints",
                                            KeepLegs = true,
                                            Speed = 3,
                                            Name = hit.Name,
                                            Hit = hit,
                                            Break = hit.PrimaryPart.Position + Vector3.new(0, 15, 0),
                                            Add = rnum(35, 50) * 1.5
                                        });
                                        ColorCorrectionEffect.Contrast = 0;
                                    end);
                                end;
                            end);
                            table.insert(u624, u644);
                            task.delay(0.5, function() -- Line: 4797
                                -- upvalues: NumberValue2 (copy), NumberValue (ref), ColorCorrectionEffect (ref), Part (ref), Model (ref)
                                task.delay(1, function() -- Line: 4798
                                    -- upvalues: NumberValue2 (ref), NumberValue (ref), ColorCorrectionEffect (ref), Part (ref), Model (ref)
                                    NumberValue2:Destroy();
                                    NumberValue:Destroy();
                                    ColorCorrectionEffect:Destroy();
                                    Part:Destroy();
                                    Model:Destroy();
                                end);
                            end);
                        end);
                        local u655 = nil;
                        u655 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 4809
                            -- upvalues: Part (copy), hit (ref), u655 (ref), NumberValue (copy), ColorCorrectionEffect (copy), ImageLabel (copy), Destruction2 (copy), u622 (copy), u627 (ref), u626 (ref), u628 (ref)
                            if not (Part.Parent and (hit.Parent and (hit.PrimaryPart and hit.PrimaryPart.Parent))) then
                                u655:Disconnect();
                                NumberValue:Destroy();
                                ColorCorrectionEffect:Destroy();
                                Part:Destroy();

                                return;
                            end;

                            ImageLabel.ImageColor3 = Part.Color;
                            local _ = hit.PrimaryPart.Position;
                            local v656 = hit.PrimaryPart.CFrame:ToObjectSpace(Destruction2.RideGet(u622));
                            local Position2 = (hit.PrimaryPart.CFrame * CFrame.new(v656.X * NumberValue.Value, v656.Y * NumberValue.Value, v656.Z * NumberValue.Value)).Position;
                            local magnitude = (Position2 - workspace.Camera.CFrame.Position).magnitude;
                            local v657 = CFrame.new(Position2, workspace.Camera.CFrame.Position) * CFrame.new(0, 0, -magnitude + 0.2) * CFrame.Angles(0, 1.5707963267948966, 0);
                            local v658 = CFrame.new(v657.Position, workspace.Camera.CFrame.Position) * CFrame.Angles(0, 1.5707963267948966, 0);

                            if u627 then
                                u627.FillColor = u626.FillColor;
                            end;

                            if u628 and u626 then
                                u628.FillColor = u626.FillColor;
                            end;

                            Part.CFrame = v658;
                        end);
                        table.insert(u624, u655);

                        while task.wait(0.03) and (Part.Parent and (hit ~= plr.Character and char ~= plr.Character)) do
                            if u625 then
                                local Position2 = workspace.CurrentCamera.CFrame.Position;

                                if plr.Character and plr.Character.PrimaryPart then
                                    Position2 = plr.Character.PrimaryPart.Position;
                                end;

                                if (hit.PrimaryPart.Position - Position2).magnitude <= 40 then
                                    Part.Size = Part.Size:lerp(Vector3.new(0.1, 0.5, 0.5), 0.1);
                                else
                                    Part.Size = Part.Size:lerp(Vector3.new(0.1, 0, 0), 0.1);
                                end;
                            end;
                        end;
                    end);
                    wait(1.4);

                    for _, descendant in pairs(v618:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    for _, descendant in pairs(v620:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    PlayAttachment(v618);
                    task.wait(0.9);
                    PlayAttachment(v619);
                end);
                task.delay(0.6, function() -- Line: 4878
                    -- upvalues: SplitCounter (copy), u598 (copy), PlayAttachment (ref), PlayTween (ref)
                    local CFrame_new_ret = CFrame.new(0.299, -2.305, -0);
                    local CFrame_new_ret2 = CFrame.new(-0.201, 2.162, -0);
                    local u659 = SplitCounter.CounterGlint.A0:Clone();
                    game:GetService("Debris"):AddItem(u659, 5);
                    u659.Parent = u598;
                    u659.CFrame = CFrame_new_ret2;
                    PlayAttachment(u659);
                    delay(0.3, function() -- Line: 4887
                        -- upvalues: PlayAttachment (ref), u659 (copy)
                        PlayAttachment(u659);
                    end);
                    task.wait(0.1);
                    local u660 = SplitCounter.CounterGlint.A1New:Clone();
                    game:GetService("Debris"):AddItem(u660, 5);
                    u660.Parent = u598;
                    u660.CFrame = CFrame_new_ret;
                    PlayAttachment(u660);
                    PlayTween(u660, {
                        Time = 0.2,
                        EasingStyle = "EntranceExpressive",
                        Goal = {
                            CFrame = u660.CFrame * CFrame.Angles(3.141592653589793, 0, 0)
                        }
                    });
                    delay(0.5, function() -- Line: 4899
                        -- upvalues: u660 (copy), PlayAttachment (ref)
                        u660.CFrame = CFrame.new(-0.201, 2.162, -0);
                        PlayAttachment(u660);
                    end);
                end);

                return CONTINUE;
            end,

            NinjaBurstClones = function(p661, p662, p663, p664) -- Line: 4910, Name: NinjaBurstClones
                -- upvalues: CONTINUE (copy)
                local Char = p661.Char;
                local Root = p661.Root;

                for _, v in pairs(Char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == p661.EZ then
                        local _ = v.TimePosition;
                        break;
                    end;
                end;

                if Char and (Root and p661.Anims) then
                    local AppliedDescription = Char.Humanoid:GetAppliedDescription();

                    for i, v in pairs(p661.Anims) do
                        task.spawn(function() -- Line: 4929
                            -- upvalues: v (copy), i (copy), Root (copy), Char (copy), AppliedDescription (copy)
                            local u665 = game.ReplicatedStorage.Resources.NinjaUlt.Clone_Rig:Clone();
                            task.delay(3.5, function() -- Line: 4932
                                -- upvalues: u665 (copy)
                                if u665 and u665.Parent then
                                    u665:Destroy();
                                end;
                            end);
                            task.spawn(function() -- Line: 4934
                                -- upvalues: u665 (copy), v (ref)
                                local v666 = u665:FindFirstChildOfClass("Humanoid");

                                if v666 then
                                    v666.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                                    local v667 = v666:FindFirstChildOfClass("Animator");
                                    local Animation = Instance.new("Animation");
                                    Animation.AnimationId = "rbxassetid://" .. v;
                                    local v668 = v667:LoadAnimation(Animation);
                                    v668:Play(0);
                                    v668:AdjustSpeed(0.93);
                                end;
                            end);
                            u665.Name = "Clone" .. tonumber(i);

                            local function ez(u669) -- Line: 4949
                                -- upvalues: u665 (copy)
                                task.spawn(function() -- Line: 4950
                                    -- upvalues: u665 (ref), u669 (copy)
                                    for _, descendant in pairs(u665:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                                            descendant:Destroy("");
                                        end;

                                        if descendant:IsA("BasePart") then
                                            descendant.CollisionGroup = "untouchable";
                                            descendant.Massless = true;
                                            descendant.CanCollide = false;
                                            descendant.CanTouch = false;
                                            descendant.CanQuery = false;
                                            descendant.Anchored = false;

                                            if u669 and descendant.Name ~= "HumanoidRootPart" then
                                                descendant.Transparency = 0.7;
                                            end;
                                        end;
                                    end;
                                end);
                            end;

                            local u670 = i == 2;
                            task.spawn(function() -- Line: 4950
                                -- upvalues: u665 (copy), u670 (copy)
                                for _, descendant in pairs(u665:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                                        descendant:Destroy("");
                                    end;

                                    if descendant:IsA("BasePart") then
                                        descendant.CollisionGroup = "untouchable";
                                        descendant.Massless = true;
                                        descendant.CanCollide = false;
                                        descendant.CanTouch = false;
                                        descendant.CanQuery = false;
                                        descendant.Anchored = false;

                                        if u670 and descendant.Name ~= "HumanoidRootPart" then
                                            descendant.Transparency = 0.7;
                                        end;
                                    end;
                                end;
                            end);
                            local u671 = u665:FindFirstChild("HumanoidRootPart") or u665.PrimaryPart;
                            u665:PivotTo(CFrame.new(40000, 40000, 40000));
                            u671.Anchored = false;
                            u671.Massless = true;
                            u671.CanCollide = false;
                            u671.CollisionGroup = "nocol";
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = Root;
                            local u672 = nil;
                            task.spawn(function() -- Line: 4950
                                -- upvalues: u665 (copy), u672 (copy)
                                for _, descendant in pairs(u665:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                                        descendant:Destroy("");
                                    end;

                                    if descendant:IsA("BasePart") then
                                        descendant.CollisionGroup = "untouchable";
                                        descendant.Massless = true;
                                        descendant.CanCollide = false;
                                        descendant.CanTouch = false;
                                        descendant.CanQuery = false;
                                        descendant.Anchored = false;

                                        if u672 and descendant.Name ~= "HumanoidRootPart" then
                                            descendant.Transparency = 0.7;
                                        end;
                                    end;
                                end;
                            end);
                            Weld.Parent = u671;
                            u665.Parent = Char;
                            local u673 = nil;
                            task.spawn(function() -- Line: 4950
                                -- upvalues: u665 (copy), u673 (copy)
                                for _, descendant in pairs(u665:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                                        descendant:Destroy("");
                                    end;

                                    if descendant:IsA("BasePart") then
                                        descendant.CollisionGroup = "untouchable";
                                        descendant.Massless = true;
                                        descendant.CanCollide = false;
                                        descendant.CanTouch = false;
                                        descendant.CanQuery = false;
                                        descendant.Anchored = false;

                                        if u673 and descendant.Name ~= "HumanoidRootPart" then
                                            descendant.Transparency = 0.7;
                                        end;
                                    end;
                                end;
                            end);
                            u671.Anchored = false;
                            u671.Massless = true;
                            u671.CanCollide = false;
                            u671.CollisionGroup = "nocol";
                            local WeaponSkins = game.ReplicatedStorage.Resources:FindFirstChild("WeaponSkins");
                            local v674 = Char:FindFirstChild("#NinjaKATANA");

                            if v674 then
                                v674 = v674:GetAttribute("Skin");
                            end;

                            local v675 = (v674 and (WeaponSkins and WeaponSkins:FindFirstChild(v674)) or game.ReplicatedStorage.Resources.Katana):Clone();
                            v675:PivotTo(CFrame.new(40000, 40000, 40000));
                            v675.Name = "#NinjaKATANA";
                            local WeaponHold = u665["Right Arm"]:FindFirstChild("WeaponHold");
                            WeaponHold.Part0 = WeaponHold.Parent;
                            WeaponHold.Part1 = v675.WeaponHold;
                            v675.Parent = u665;
                            local u676 = nil;
                            task.spawn(function() -- Line: 4950
                                -- upvalues: u665 (copy), u676 (copy)
                                for _, descendant in pairs(u665:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                                        descendant:Destroy("");
                                    end;

                                    if descendant:IsA("BasePart") then
                                        descendant.CollisionGroup = "untouchable";
                                        descendant.Massless = true;
                                        descendant.CanCollide = false;
                                        descendant.CanTouch = false;
                                        descendant.CanQuery = false;
                                        descendant.Anchored = false;

                                        if u676 and descendant.Name ~= "HumanoidRootPart" then
                                            descendant.Transparency = 0.7;
                                        end;
                                    end;
                                end;
                            end);
                            task.delay(0.4, function() -- Line: 5000
                                -- upvalues: u665 (copy), Weld (copy), u671 (copy)
                                for i2, descendant in pairs(u665:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                                        descendant:Destroy("");
                                    end;

                                    if descendant:IsA("BasePart") then
                                        descendant.CollisionGroup = "untouchable";
                                        descendant.Massless = true;
                                        descendant.CanCollide = false;
                                        descendant.CanTouch = false;
                                        descendant.CanQuery = false;
                                        descendant.Anchored = false;

                                        if i2 == 2 and descendant.Name ~= "HumanoidRootPart" then
                                            descendant.Transparency = 0.7;
                                        end;
                                    end;
                                end;

                                Weld.Part1 = u671;
                                local u677 = nil;
                                task.spawn(function() -- Line: 4950
                                    -- upvalues: u665 (ref), u677 (copy)
                                    for _, descendant in pairs(u665:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                                            descendant:Destroy("");
                                        end;

                                        if descendant:IsA("BasePart") then
                                            descendant.CollisionGroup = "untouchable";
                                            descendant.Massless = true;
                                            descendant.CanCollide = false;
                                            descendant.CanTouch = false;
                                            descendant.CanQuery = false;
                                            descendant.Anchored = false;

                                            if u677 and descendant.Name ~= "HumanoidRootPart" then
                                                descendant.Transparency = 0.7;
                                            end;
                                        end;
                                    end;
                                end);
                            end);
                            task.delay(1.5, function() -- Line: 5024
                                -- upvalues: u665 (copy)
                                local u678 = nil;
                                task.spawn(function() -- Line: 4950
                                    -- upvalues: u665 (ref), u678 (copy)
                                    for _, descendant in pairs(u665:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                                            descendant:Destroy("");
                                        end;

                                        if descendant:IsA("BasePart") then
                                            descendant.CollisionGroup = "untouchable";
                                            descendant.Massless = true;
                                            descendant.CanCollide = false;
                                            descendant.CanTouch = false;
                                            descendant.CanQuery = false;
                                            descendant.Anchored = false;

                                            if u678 and descendant.Name ~= "HumanoidRootPart" then
                                                descendant.Transparency = 0.7;
                                            end;
                                        end;
                                    end;
                                end);
                            end);
                            u665.Humanoid:ApplyDescription(AppliedDescription);
                            local u679 = nil;
                            task.spawn(function() -- Line: 4950
                                -- upvalues: u665 (copy), u679 (copy)
                                for _, descendant in pairs(u665:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                                        descendant:Destroy("");
                                    end;

                                    if descendant:IsA("BasePart") then
                                        descendant.CollisionGroup = "untouchable";
                                        descendant.Massless = true;
                                        descendant.CanCollide = false;
                                        descendant.CanTouch = false;
                                        descendant.CanQuery = false;
                                        descendant.Anchored = false;

                                        if u679 and descendant.Name ~= "HumanoidRootPart" then
                                            descendant.Transparency = 0.7;
                                        end;
                                    end;
                                end;
                            end);
                            Char:WaitForChild("byeclone", 5);
                            u665:Destroy();
                        end);
                    end;
                end;

                return CONTINUE;
            end,

            SplitSecondCounter = function(p680, p681, p682, p683) -- Line: 5042, Name: SplitSecondCounter
                -- upvalues: smartEmit (copy), rnum (copy), PlayTween (copy), Shared (copy), CONTINUE (copy)
                local char = p680.char;
                local PrimaryPart = char.PrimaryPart;
                local hit = p680.hit;
                local v684 = require(game.ReplicatedStorage.Destruction).RideKeep(p680.CFrame);
                local SplitCounter = game.ReplicatedStorage.Resources.SplitCounter;
                local u685 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://15334974550" then
                        u685 = v;
                    end;
                end;

                local function u687(p686) -- Line: 5057
                    -- upvalues: u685 (ref), smartEmit (ref)
                    if u685.IsPlaying then
                        for _, descendant in pairs(p686:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                task.delay(descendant:GetAttribute("EmitDelay") or 0, function() -- Line: 5061
                                    -- upvalues: smartEmit (ref), descendant (copy)
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end);
                            end;
                        end;
                    end;
                end;

                shared.sfx({
                    SoundId = "rbxassetid://15319781329",
                    Volume = 2,
                    Parent = PrimaryPart
                }):Play();

                local function u697(p688, p689, p690, p691) -- Line: 5075
                    -- upvalues: u685 (ref), SplitCounter (copy), u687 (copy), rnum (ref), PlayTween (ref)
                    if u685.IsPlaying then
                        local v692 = SplitCounter.SlashMesh:Clone();
                        local v693 = SplitCounter.SlashWind:Clone();
                        game.Debris:AddItem(v692, 0.3);
                        game.Debris:AddItem(v693, 0.3);
                        v692.CFrame = p689;
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(-360, 360);
                        local math_rad_ret = math.rad(math_random_ret);
                        local math_random_ret2 = math.random(-360, 360);
                        local math_rad_ret2 = math.rad(math_random_ret2);
                        local math_random_ret3 = math.random(-360, 360);
                        v693.CFrame = p689 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                        local Mesh = v692.Mesh;
                        Mesh.Scale = Vector3.new(0.1, 1, 0.1) * p688;

                        if p690 then
                            local v694 = SplitCounter.Bruh:Clone();
                            game.Debris:AddItem(v694, 1);
                            v694:SetPrimaryPartCFrame(p689);
                            v694.Parent = workspace.Thrown;
                            v694:ScaleTo(p688 * 0.8);
                            u687(v694);
                            local v695 = SplitCounter.Bruh2:Clone();
                            game.Debris:AddItem(v695, 1);
                            v695:SetPrimaryPartCFrame(p689);
                            v695.Parent = workspace.Thrown;
                            v695:ScaleTo(p688 * 0.8);
                            u687(v695);
                        end;

                        v693.Parent = workspace.Thrown;
                        v692.Parent = workspace.Thrown;

                        if p691 then
                            v692.Size = v692.Size + Vector3.new(0, p691, 0);
                        end;

                        local v696 = rnum(0.03, 0.08);
                        PlayTween(Mesh, {
                            EasingStyle = "StandardProductive",
                            EasingDirection = "Out",
                            Time = v696,
                            Goal = {
                                Scale = Vector3.new(0, 7, 0) * p688
                            }
                        });
                        PlayTween(v693, {
                            EasingStyle = "StandardProductive",
                            EasingDirection = "Out",
                            Time = v696 * 3,
                            Goal = {
                                Transparency = 1,
                                Size = v693.Size + Vector3.new(15, 4, 15) * p688
                            }
                        });
                        task.wait(Random.new():NextNumber(0.01, 0.03));
                    end;
                end;

                local v698 = SplitCounter.Smoke:Clone();
                game:GetService("Debris"):AddItem(v698, 10);
                v698:SetPrimaryPartCFrame(hit.PrimaryPart.CFrame + CFrame.new(hit.PrimaryPart.Position * Vector3.new(1, 0, 1), PrimaryPart.Position * Vector3.new(1, 0, 1)).lookVector * 12);
                v698:SetPrimaryPartCFrame(CFrame.new(v698.PrimaryPart.Position, (Vector3.new(hit.PrimaryPart.Position.X, v698.PrimaryPart.Position.Y, hit.PrimaryPart.Position.Z))));
                v698.Parent = workspace.Thrown;
                u687(v698);

                local function v703() -- Line: 5117
                    -- upvalues: char (copy), SplitCounter (copy), PrimaryPart (copy), u687 (copy)
                    for i = 1, 3 do
                        local v699 = i;
                        local v700 = {};

                        for _, descendant in pairs(char:GetDescendants()) do
                            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                v700[descendant] = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                descendant.Transparency = 1;
                            end;
                        end;

                        if v699 < 3 then
                            task.wait(0.05);
                        else
                            task.wait(0.05);
                        end;

                        for _, descendant in pairs(char:GetDescendants()) do
                            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                descendant.Transparency = v700[descendant];
                            end;
                        end;

                        task.wait(0.05);

                        if v699 == 1 then
                            local v701 = SplitCounter.TPNEW:Clone();
                            game:GetService("Debris"):AddItem(v701, 5);
                            v701:SetPrimaryPartCFrame(char.Torso.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                            v701.Parent = workspace.Thrown;
                            u687(v701);
                        end;

                        if v699 == 3 then
                            local u702 = SplitCounter.TPNEW:Clone();
                            game:GetService("Debris"):AddItem(u702, 5);
                            u702:SetPrimaryPartCFrame(char.Torso.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                            u702.Parent = workspace.Thrown;
                            u687(u702);
                            delay(0.05, function() -- Line: 5152
                                -- upvalues: u687 (ref), u702 (copy)
                                u687(u702);
                            end);
                        end;
                    end;
                end;

                for _, v in pairs({ hit }) do
                    local Magnitude = (v.HumanoidRootPart.Position - PrimaryPart.Position).Magnitude;
                    local v704 = SplitCounter.CounterLand.Part.Attachment:Clone();
                    game:GetService("Debris"):AddItem(v704, 5);
                    v704.Parent = v.HumanoidRootPart;
                    u687(v704);
                    u697(rnum(2, 3), CFrame.new(PrimaryPart.Position, v.HumanoidRootPart.Position), true, Magnitude);
                    delay(0.1, function() -- Line: 5171
                        -- upvalues: u697 (copy), rnum (ref), PrimaryPart (copy), v (copy)
                        u697(rnum(3, 4), CFrame.new(PrimaryPart.Position, v.HumanoidRootPart.Position) * CFrame.Angles(1.5707963267948966, 0, 0), true);
                    end);
                    delay(1.883, function() -- Line: 5175
                        -- upvalues: u685 (ref), v (copy), u697 (copy), rnum (ref), SplitCounter (copy), u687 (copy)
                        if u685.IsPlaying then
                            for i = 1, 5 do
                                local CFrame_new_ret = CFrame.new(v.Torso.Position);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(-360, 360);
                                local math_rad_ret = math.rad(math_random_ret);
                                local math_random_ret2 = math.random(-360, 360);
                                local math_rad_ret2 = math.rad(math_random_ret2);
                                local math_random_ret3 = math.random(-360, 360);
                                local v705 = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                                u697(rnum(1, 3), v705, true);
                                local u706 = SplitCounter.Slash:Clone();
                                task.delay(5, function() -- Line: 5181
                                    -- upvalues: u706 (copy)
                                    u706:Destroy();
                                end);
                                u706:SetPrimaryPartCFrame(v705);
                                u706.Parent = workspace.Thrown;
                                u706:ScaleTo(rnum(0.4, 0.9));
                                u687(u706);
                                local _ = i;
                            end;
                        end;
                    end);
                end;

                spawn(v703);
                task.wait(0.05);
                task.delay(0.025, function() -- Line: 5194
                    -- upvalues: u685 (ref), hit (copy)
                    if not u685.IsPlaying then
                        return;
                    end;

                    shared.sfx({
                        SoundId = "rbxassetid://15334595959",
                        Volume = 1,
                        Parent = hit.PrimaryPart
                    }):Play();
                end);
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local v707 = Destruction.RideGet(v684);

                if Destruction.RideOf(PrimaryPart) or Destruction.RidePart(v707.Position) then
                    Shared.repfire({
                        Effect = "Tween Root",
                        Time = 0.1,
                        KeepRotation = true,
                        Exit = true,
                        Root = PrimaryPart,
                        CFrame = v707,
                        TweenStyle = Enum.EasingStyle.Linear,
                        Style = Enum.EasingDirection.Out
                    });
                else
                    PlayTween(PrimaryPart, {
                        Time = 0.1,
                        EasingStyle = "Linear",
                        Goal = {
                            CFrame = p680.CFrame
                        }
                    });
                end;

                task.wait(0.9);

                if not u685.IsPlaying then
                    return;
                end;

                local v708 = char:FindFirstChild("#KATANAWEAPON"):FindFirstChild("Cube.001");
                local CFrame_new_ret = CFrame.new(0.299, -2.305, -0);
                local CFrame_new_ret2 = CFrame.new(-0.201, 2.162, -0);
                local v709 = SplitCounter.CounterGlint.A0:Clone();
                game:GetService("Debris"):AddItem(v709, 5);
                v709.Parent = v708;
                v709.CFrame = CFrame_new_ret2;
                u687(v709);
                task.wait(0.1);

                if u685.IsPlaying then
                    local v710 = SplitCounter.CounterGlint.A1New:Clone();
                    game:GetService("Debris"):AddItem(v710, 5);
                    v710.Parent = v708;
                    v710.CFrame = CFrame_new_ret;
                    u687(v710);
                    PlayTween(v710, {
                        Time = 0.2,
                        EasingStyle = "EntranceExpressive",
                        Goal = {
                            CFrame = v710.CFrame * CFrame.Angles(3.141592653589793, 0, 0)
                        }
                    });

                    return CONTINUE;
                end;
            end,

            PinpointWind = function(p711, p712, p713, p714) -- Line: 5242, Name: PinpointWind
                -- upvalues: Shared (copy), PlayTween (copy), CONTINUE (copy)
                local Wind = p711.Wind;
                local Destruction = require(game.ReplicatedStorage.Destruction);

                if p711.Start and Destruction.RidePart(p711.Start.Position) then
                    Wind.CFrame = p711.Start;
                    Shared.RideTween(Wind, TweenInfo.new(0.4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        Transparency = 1,
                        CFrame = p711.Start * CFrame.new(0, 5, 0) * CFrame.Angles(0, 3.141592653589793, 0),
                        Size = Wind.Size * 2
                    });
                else
                    PlayTween(Wind, {
                        Time = 0.4,
                        EasingStyle = "EntranceExpressive",
                        Goal = {
                            Transparency = 1,
                            CFrame = Wind.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(0, 3.141592653589793, 0),
                            Size = Wind.Size * 2
                        }
                    });
                end;

                return CONTINUE;
            end,

            PinpointWave = function(p715, p716, p717, p718) -- Line: 5270, Name: PinpointWave
                -- upvalues: Shared (copy), PlayTween (copy), CONTINUE (copy)
                local Wave = p715.Wave;
                local AttackCF = p715.AttackCF;
                local Destruction = require(game.ReplicatedStorage.Destruction);

                if p715.Start and Destruction.RidePart(p715.Start.Position) then
                    Wave.CFrame = p715.Start;
                    Shared.RideTween(Wave, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                        Transparency = 1,
                        CFrame = AttackCF * CFrame.Angles(-1.5707963267948966, 0, 3.141592653589793) * CFrame.new(0, 0, 5),
                        Size = Wave.Size + Vector3.new(-5, -5, 22)
                    });
                else
                    PlayTween(Wave, {
                        Time = 0.2,
                        EasingStyle = "MozillaCurve",
                        Goal = {
                            Transparency = 1,
                            CFrame = AttackCF * CFrame.Angles(-1.5707963267948966, 0, 3.141592653589793) * CFrame.new(0, 0, 5),
                            Size = Wave.Size + Vector3.new(-5, -5, 22)
                        }
                    });
                end;

                return CONTINUE;
            end,

            PinpointLast = function(p719, p720, p721, p722) -- Line: 5294, Name: PinpointLast
                -- upvalues: Shared (copy), PlayTween (copy), plr (copy), smartEmit (copy), rnum (copy), CONTINUE (copy)
                local Folder = Instance.new("Folder");
                Folder.Name = "NoRotate";
                Folder.Parent = p719.root.Parent;
                task.delay(0.2, function() -- Line: 5299
                    -- upvalues: Folder (copy)
                    Folder:Destroy();
                end);
                local PlayFlipBook = Shared.PlayFlipBook;
                local root = p719.root;
                local v723 = p719.Goal or p719.Offset;
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u724 = Destruction.RideKeep(v723);
                local u725 = game.ReplicatedStorage.Resources.Pinpoint.Dash:Clone();
                game:GetService("Debris"):AddItem(u725, 10);
                u725:ScaleTo(2);
                u725:SetPrimaryPartCFrame(CFrame.new(root.Position, v723.Position));
                u725.Parent = workspace.Thrown;
                local Destruction2 = require(game.ReplicatedStorage.Destruction);

                if Destruction2.RideOf(root) or Destruction2.RidePart(v723.Position) then
                    Shared.repfire({
                        Effect = "Tween Root",
                        Time = 0.11,
                        KeepRotation = true,
                        Exit = true,
                        Root = root,
                        CFrame = v723,
                        TweenStyle = Enum.EasingStyle.Quad,
                        Style = Enum.EasingDirection.InOut
                    });
                else
                    PlayTween(root, {
                        Time = 0.11,
                        EasingStyle = "Standard",
                        Goal = {
                            CFrame = v723
                        }
                    });
                end;

                local v726 = game.ReplicatedStorage.Resources.Pinpoint.Windy1:Clone();
                game:GetService("Debris"):AddItem(v726, 10);
                v726.CFrame = u725.PrimaryPart.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(0, -20, 0);
                v726.Size = v726.Size * 0.8;
                v726.Transparency = 0.85;
                v726.Parent = workspace.Thrown;
                PlayTween(v726, {
                    Time = 0.2,
                    EasingStyle = "EntranceExpressive",
                    Goal = {
                        Transparency = 1,
                        CFrame = v726.CFrame * CFrame.new(0, 35, 0),
                        Size = v726.Size + Vector3.new(0, 40, 0)
                    }
                });
                local v727 = game.ReplicatedStorage.Resources.Pinpoint.Twirl:Clone();
                game:GetService("Debris"):AddItem(v727, 10);
                v727.CFrame = u725.PrimaryPart.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(0, -5, 0);
                v727.Size = v726.Size * 0.8;
                v727.Transparency = 0.85;
                v727.Parent = workspace.Thrown;
                PlayTween(v727, {
                    Time = 1,
                    EasingStyle = "EntranceExpressive",
                    Goal = {
                        Transparency = 1,
                        CFrame = v727.CFrame * CFrame.new(0, 35, 0) * CFrame.Angles(0, 0.9599310885968813, 0),
                        Size = v727.Size + Vector3.new(0, 40, 0)
                    }
                });
                local v728 = game.ReplicatedStorage.Resources.Pinpoint.Twirl:Clone();
                game:GetService("Debris"):AddItem(v728, 10);
                v728.CFrame = u725.PrimaryPart.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(0, -5, 0);
                v728.Size = v728.Size * 0.8;
                v728.Transparency = 0;
                v728.Parent = workspace.Thrown;
                PlayTween(v728, {
                    Time = 0.1,
                    EasingStyle = "Standard",
                    Goal = {
                        Transparency = 1,
                        CFrame = v727.CFrame * CFrame.new(0, 35, 0) * CFrame.Angles(0, 0.9599310885968813, 0),
                        Size = v728.Size + Vector3.new(0, 80, 0)
                    }
                });
                task.delay(0.1, function() -- Line: 5341
                    -- upvalues: root (copy), plr (ref), Shared (ref), Destruction (copy), u724 (copy), PlayFlipBook (copy), PlayTween (ref)
                    if root.Parent == plr.Character then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = 3
                        });
                    end;

                    local v729 = game.ReplicatedStorage.Resources.Pinpoint.MeshTest:Clone();
                    game:GetService("Debris"):AddItem(v729, 10);
                    v729.CFrame = Destruction.RideGet(u724) * CFrame.new(0, 0, -5);
                    v729.Parent = workspace.Thrown;
                    PlayFlipBook({
                        DWC = true,
                        Delta = "Step",
                        Mesh = v729
                    });
                    PlayTween(v729, {
                        Time = 0.2,
                        EasingStyle = "EntranceExpressive",
                        Goal = {
                            CFrame = v729.CFrame * CFrame.new(20, 0, 0)
                        }
                    });
                end);
                task.wait(0.1);
                local v730 = game.ReplicatedStorage.Resources.Pinpoint.GroundWind1:Clone();
                game:GetService("Debris"):AddItem(v730, 10);
                v730.CFrame = Destruction.RideGet(u724);
                v730.Size = v730.Size * 1.1;
                v730.Transparency = 0.95;
                v730.Parent = workspace.Thrown;
                PlayTween(v730, {
                    Time = 1,
                    EasingStyle = "MozillaCurve",
                    Goal = {
                        Transparency = 1,
                        CFrame = v730.CFrame * CFrame.Angles(0, 3.141592653589793, 0),
                        Size = v730.Size * 2.4
                    }
                });
                local v731 = game.ReplicatedStorage.Resources.Pinpoint.Ground:Clone();
                game:GetService("Debris"):AddItem(v731, 10);
                v731:SetPrimaryPartCFrame(Destruction.RideGet(u724) * CFrame.new(0, -root.Size.Y * 1.5, 0));
                v731.Parent = workspace.Thrown;

                for _, descendant in pairs(v731:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        task.delay(descendant:GetAttribute("EmitDelay") or 0, function() -- Line: 5370
                            -- upvalues: smartEmit (ref), descendant (copy)
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end);
                    end;
                end;

                for _, descendant in pairs(u725:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        task.delay(descendant:GetAttribute("EmitDelay") or 0, function() -- Line: 5378
                            -- upvalues: smartEmit (ref), descendant (copy)
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end);
                    end;
                end;

                task.delay(0.9, function() -- Line: 5384
                    -- upvalues: u725 (copy)
                    u725:Destroy();
                end);
                task.wait(0.11);
                local v732 = rnum(0.03, 0.08);
                local v733 = game.ReplicatedStorage.Resources.Pinpoint.SlashMesh:Clone();
                game.Debris:AddItem(v733, v732 * 3);
                local v734 = game.ReplicatedStorage.Resources.Pinpoint.Wind:Clone();
                game.Debris:AddItem(v734, v732 * 3);
                local v735 = u725.PrimaryPart.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(0, 15, 0);
                local Mesh = v733.Mesh;
                v733.CFrame = v735;
                v734.CFrame = v735;
                Mesh.Scale = Vector3.new(0.4, 4, 0.4);
                v734.Parent = workspace.Thrown;
                v733.Parent = workspace.Thrown;
                PlayTween(Mesh, {
                    EasingStyle = "StandardProductive",
                    EasingDirection = "Out",
                    Time = v732,
                    Goal = {
                        Scale = Vector3.new(0, 28, 0)
                    }
                });
                PlayTween(v734, {
                    EasingStyle = "StandardProductive",
                    EasingDirection = "Out",
                    Time = v732 * 3,
                    Goal = {
                        Transparency = 1,
                        Size = v734.Size + Vector3.new(60, 16, 60)
                    }
                });

                return CONTINUE;
            end,

            PinpointWind2 = function(p736, p737, p738, p739) -- Line: 5409, Name: PinpointWind2
                -- upvalues: rnum (copy), Shared (copy), PlayTween (copy), CONTINUE (copy)
                local Wind = p736.Wind;
                local root = p736.root;
                local v740 = rnum(0.1, 0.25);
                Wind.CFrame = root.CFrame * CFrame.Angles(0.8726646259971648, 0, 0);

                if require(game.ReplicatedStorage.Destruction).RidePart(Wind.Position) then
                    Shared.RideTween(Wind, TweenInfo.new(v740), {
                        CFrame = Wind.CFrame
                    });
                end;

                PlayTween(Wind, {
                    EasingStyle = "EntranceExpressive",
                    Time = v740,
                    Goal = {
                        Transparency = 1,
                        Size = Wind.Size * 2
                    }
                });

                return CONTINUE;
            end,

            PinpointCy = function(p741, p742, p743, p744) -- Line: 5424, Name: PinpointCy
                -- upvalues: Shared (copy), PlayTween (copy), CONTINUE (copy)
                local Cy = p741.Cy;
                local Destruction = require(game.ReplicatedStorage.Destruction);

                if p741.Start and Destruction.RidePart(p741.Start.Position) then
                    Cy.CFrame = p741.Start;
                    Shared.RideTween(Cy, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                        Transparency = 1,
                        CFrame = p741.AttackCF * CFrame.new(0, 2, -5) * CFrame.Angles(0, 3.141592653589793, 0),
                        Size = Cy.Size * 2.4
                    });
                else
                    PlayTween(Cy, {
                        Time = 1,
                        EasingStyle = "MozillaCurve",
                        Goal = {
                            Transparency = 1,
                            CFrame = p741.AttackCF * CFrame.new(0, 2, -5) * CFrame.Angles(0, 3.141592653589793, 0),
                            Size = Cy.Size * 2.4
                        }
                    });
                end;

                return CONTINUE;
            end
        };
    end)(),
    (function(...) -- Line: 5453
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local cs = Shared.cs;
        local ts = Shared.ts;
        local cutscenes = Shared.cutscenes;
        local photonDiveSwordScaleStates = Shared.photonDiveSwordScaleStates;
        local smartEmit = Shared.smartEmit;
        local clearPhotonDiveSwordScale = Shared.clearPhotonDiveSwordScale;
        local legacy = Shared.legacy;
        local rnum = Shared.rnum;
        local incam = Shared.incam;
        local getavailablepart = Shared.getavailablepart;
        local ray = Shared.ray;
        local lerp = Shared.lerp;
        local _playSkillBuilderDarkenEnvironment = Shared._playSkillBuilderDarkenEnvironment;
        local v836 = {
            CameraSpoof = function(u745, p746, p747, p748) -- Line: 5477, Name: CameraSpoof
                -- upvalues: plr (copy), CONTINUE (copy)
                local Character = plr.Character;
                Character:FindFirstChild("Head");
                local PrimaryPart = Character.PrimaryPart;
                local Bind = u745.Bind;

                if PrimaryPart then
                    local u749 = Character:FindFirstChildOfClass("Humanoid");
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local Part = Instance.new("Part");
                    Part.Anchored = true;
                    Part.Transparency = 1;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.Parent = workspace.Thrown;
                    game:GetService("Debris"):AddItem(Part, 10);
                    Part:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 5498
                        -- upvalues: Part (copy), workspace_CurrentCamera (copy), u749 (copy)
                        if not Part.Parent then
                            workspace_CurrentCamera.CameraSubject = u749;
                        end;
                    end);
                    local u750 = tick();
                    local u751 = u745.Spoof or PrimaryPart.CFrame;
                    Part.CFrame = u745.Spoof;
                    workspace_CurrentCamera.CameraSubject = Part;
                    local CFrame2 = Part.CFrame;
                    local _ = shared.shakes;
                    local u752 = nil;
                    u752 = game:GetService("RunService").Heartbeat:Connect(function(p753) -- Line: 5514
                        -- upvalues: Part (copy), Character (copy), workspace_CurrentCamera (copy), Bind (copy), PrimaryPart (copy), u750 (copy), u749 (copy), u752 (ref), u745 (copy), CFrame2 (ref), u751 (ref)
                        if not (Part.Parent and (Character.Parent and (workspace_CurrentCamera.Parent and (Character.PrimaryPart and (Bind.Parent and (PrimaryPart.Parent and tick() - u750 <= 60)))))) then
                            game:GetService("Debris"):AddItem(Part, 0);

                            if u749 then
                                workspace_CurrentCamera.CameraSubject = u749;
                            end;

                            return u752:Disconnect();
                        end;

                        local _ = PrimaryPart.CFrame;
                        local Spoof = u745.Spoof;
                        local v754 = Spoof * CFrame.new(Vector3.new(0, 1.5, 0) + u749.CameraOffset);

                        if (v754.Position - CFrame2.Position).magnitude < 3 then
                            Part.CFrame = v754;
                        else
                            u749.CameraOffset = Vector3.new(0, -1.25, 0);
                        end;

                        CFrame2 = v754;
                        u751 = Spoof;
                    end);

                    return CONTINUE;
                end;
            end,

            DelayedCamera = function(p755, p756, p757, p758) -- Line: 5542, Name: DelayedCamera
                -- upvalues: plr (copy), ts (copy), CONTINUE (copy)
                local Character = plr.Character;
                Character:FindFirstChild("Head");
                local PrimaryPart = Character.PrimaryPart;
                local Bind = p755.Bind;

                if PrimaryPart then
                    local v759 = PrimaryPart:FindFirstChildOfClass("BodyVelocity");

                    if v759 then
                        game:GetService("Debris"):AddItem(v759, 0);
                        v759:Destroy();
                    end;

                    local shared_repfire_ret = shared.repfire({
                        Effect = "Velocity Forward",
                        Distance = 0,
                        Time = 0.15,
                        Up = 100
                    });
                    local u760 = tick();
                    local u761 = nil;
                    u761 = shared.loop(function() -- Line: 5567
                        -- upvalues: shared_repfire_ret (copy), u760 (copy), u761 (ref)
                        if not (shared_repfire_ret and (shared_repfire_ret.Parent and tick() - u760 <= 5)) then
                            return u761();
                        end;

                        local v762 = shared_repfire_ret;
                        v762.Velocity = v762.Velocity * 0.875;
                    end, 60);
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local Part = Instance.new("Part");
                    Part.Anchored = true;
                    Part.Transparency = 1;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.Parent = workspace.Thrown;
                    game:GetService("Debris"):AddItem(Part, 10);
                    Part:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 5585
                        -- upvalues: Part (copy), workspace_CurrentCamera (copy), Character (copy)
                        if not Part.Parent then
                            workspace_CurrentCamera.CameraSubject = Character.Humanoid;
                        end;
                    end);
                    local u763 = tick();
                    local CFrame2 = PrimaryPart.CFrame;
                    Part.CFrame = CFrame2;
                    workspace_CurrentCamera.CameraSubject = Part;
                    local Vector3_new_ret = Vector3.new();
                    local u764 = false;
                    local u765 = 0;
                    local u766 = nil;
                    u766 = game:GetService("RunService").RenderStepped:Connect(function(p767) -- Line: 5600
                        -- upvalues: Part (copy), Character (copy), workspace_CurrentCamera (copy), Bind (copy), PrimaryPart (copy), u763 (copy), u766 (ref), CFrame2 (ref), u764 (ref), Vector3_new_ret (ref), ts (ref), u765 (ref)
                        if not (Part.Parent and (Character.Parent and (workspace_CurrentCamera.Parent and (Character.PrimaryPart and (Bind.Parent and (PrimaryPart.Parent and tick() - u763 <= 60)))))) then
                            game:GetService("Debris"):AddItem(Part, 0);
                            workspace_CurrentCamera.CameraSubject = Character.Humanoid;

                            return u766:Disconnect();
                        end;

                        if (CFrame2.Position - PrimaryPart.Position).Magnitude > 10 and not u764 then
                            local math_abs_ret = math.abs(PrimaryPart.Position.Y - CFrame2.Position.Y);
                            Vector3_new_ret = Vector3.new(0, math_abs_ret, 0);
                            local SavedQualityLevel = UserSettings():GetService("UserGameSettings").SavedQualityLevel;
                            local string_gsub_ret = string.gsub(SavedQualityLevel.Name, "QualityLevel", "");
                            local v768 = not tonumber(string_gsub_ret) and 6 or string_gsub_ret;

                            if tonumber(v768) > 7 then
                                local u769 = game.ReplicatedStorage.Resources.Inverted:Clone();
                                u769.Parent = workspace.Thrown;
                                u769.Transparency = 1;
                                local Highlight = Instance.new("Highlight");
                                Highlight.Enabled = false;
                                Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                                Highlight.FillTransparency = 1;
                                Highlight.OutlineTransparency = 1;
                                Highlight.Parent = u769;
                                u769.Highlight.Enabled = true;
                                u769.Size = Vector3.new(18, 6, 18);
                                u769.CFrame = CFrame2 + CFrame2.lookVector * 3 + Vector3.new(0, 32, 0);
                                ts:Create(u769, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Transparency = 3
                                }):Play();
                                local v770 = Vector3_new_ret;
                                ts:Create(u769, TweenInfo.new(0.375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    CFrame = CFrame.new((PrimaryPart.Position + CFrame2.Position) / 2) + CFrame2.lookVector * 3 - Vector3.new(0, v770.Y / 2 + 9, 0),
                                    Size = Vector3.new(0, v770.Y + 4, 0)
                                }):Play();
                                task.delay(0.1, function() -- Line: 5643
                                    -- upvalues: ts (ref), u769 (copy)
                                    ts:Create(u769, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Transparency = 1
                                    }):Play();
                                end);
                                task.delay(0.6, function() -- Line: 5649
                                    -- upvalues: u769 (copy)
                                    u769:Destroy();
                                end);
                            end;

                            u765 = tick();
                            u764 = true;
                        end;

                        Vector3_new_ret = Vector3_new_ret:lerp(Vector3.new(0, 0, 0), 1 - 0.01 ^ p767);
                        Part.CFrame = (PrimaryPart.CFrame + Vector3.new(0, Vector3_new_ret.Y, 0)) * CFrame.new(Vector3.new(0, 1.5, 0) + Character.Humanoid.CameraOffset);
                        CFrame2 = PrimaryPart.CFrame;
                    end);

                    return CONTINUE;
                end;
            end,

            Light = function(p771, p772, p773, p774) -- Line: 5673, Name: Light
                -- upvalues: ts (copy), CONTINUE (copy)
                local Attachment = Instance.new("Attachment");

                if p771.Ride and (p771.Ride.Parent and p771.Local) then
                    Attachment.CFrame = p771.Local;
                    Attachment.Parent = p771.Ride;
                else
                    Attachment.Parent = workspace.Terrain;

                    if p771.CFrame then
                        Attachment.WorldCFrame = p771.CFrame;
                    else
                        Attachment.WorldPosition = p771.Position;
                    end;
                end;

                local PointLight = Instance.new("PointLight");
                PointLight.Range = p771.Range or 60;
                PointLight.Brightness = p771.Brightness or 2.5;
                PointLight.Color = p771.Color or Color3.fromRGB(255, 119, 0);
                PointLight.Parent = Attachment;
                ts:Create(PointLight, TweenInfo.new(p771.Fade, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Range = 0
                }):Play();
                game:GetService("Debris"):AddItem(Attachment, p771.Fade or 1);

                return CONTINUE;
            end,

            TweenService1 = function(p775, p776, p777, p778) -- Line: 5703, Name: TweenService1
                -- upvalues: ts (copy), CONTINUE (copy)
                local Tween = p775.Tween;

                if p775.Spear then
                    Tween[1].CFrame = p775.Spear;
                end;

                local Destruction = require(game.ReplicatedStorage.Destruction);
                local v779 = Tween[1];
                local v780 = Tween[3];
                local v781, v782;

                if typeof(v779) == "Instance" and (v779:IsA("BasePart") and (type(v780) == "table" and typeof(v780.CFrame) == "CFrame")) then
                    if p775.Spear then
                        v781, v782 = Destruction.RidePart(v780.CFrame.Position);
                    else
                        v781, v782 = Destruction.RideOf(v779);
                    end;
                else
                    v781 = nil;
                    v782 = nil;
                end;

                if v781 then
                    if p775.Spear and (v779.Parent and v779.Parent:FindFirstChildOfClass("Humanoid")) then
                        v779.Parent = workspace.Thrown;
                    end;

                    local TweenInfo_new_ret = TweenInfo.new(unpack(Tween[2]));
                    local table_clone_ret = table.clone(v780);
                    table_clone_ret.CFrame = nil;
                    local CFrameValue = Instance.new("CFrameValue");
                    CFrameValue.Value = v779.CFrame;
                    ts:Create(CFrameValue, TweenInfo_new_ret, {
                        Value = v780.CFrame
                    }):Play();

                    if next(table_clone_ret) then
                        ts:Create(v779, TweenInfo_new_ret, table_clone_ret):Play();
                    end;

                    Destruction.RideFollow(v779, CFrameValue, v781, v782:Inverse(), TweenInfo_new_ret.Time + TweenInfo_new_ret.DelayTime);
                    task.delay(TweenInfo_new_ret.Time + TweenInfo_new_ret.DelayTime + 1, CFrameValue.Destroy, CFrameValue);
                else
                    ts:Create(Tween[1], TweenInfo.new(unpack(Tween[2])), Tween[3]):Play();
                end;

                return CONTINUE;
            end,

            TweenTo = function(p783, p784, p785, p786) -- Line: 5742, Name: TweenTo
                -- upvalues: ts (copy), CONTINUE (copy)
                ts:Create(p783.Pp, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    CFrame = p783.To
                }):Play();

                return CONTINUE;
            end,

            PhotonDiveSwordScale = function(u787, p788, p789, p790) -- Line: 5752, Name: PhotonDiveSwordScale
                -- upvalues: clearPhotonDiveSwordScale (copy), ts (copy), photonDiveSwordScaleStates (copy), CONTINUE (copy)
                local Char = u787.Char;

                if not Char then
                    return;
                end;

                if u787.Stop then
                    return clearPhotonDiveSwordScale(Char, "stop_packet");
                end;

                clearPhotonDiveSwordScale(Char, "replace_existing");
                local Mech = Char:FindFirstChild("Mech");

                if not Mech then
                    return;
                end;

                local v791 = tick();

                local function pickSword() -- Line: 5771
                    -- upvalues: Mech (copy)
                    local v792 = { Mech:FindFirstChild("Sword"), Mech:FindFirstChild("#Sword_") };

                    for _, v in ipairs(v792) do
                        if v and (v:IsA("BasePart") and (tonumber(v.Transparency) or 0) < 0.999) then
                            return v;
                        end;
                    end;

                    return v792[1] or v792[2];
                end;

                local u793;

                while true do
                    u793 = pickSword();

                    if u793 then
                        break;
                    end;

                    task.wait();

                    if tick() - v791 > 0.5 then
                        break;
                    end;
                end;

                if u793 and u793:IsA("BasePart") then
                    local Size = u793.Size;
                    local Parent = u793.Parent;
                    local Model = Instance.new("Model");
                    Model.Name = "_PhotonDiveScaleWrap";
                    Model.Parent = Mech;
                    u793.Parent = Model;
                    Model.PrimaryPart = u793;
                    local NumberValue = Instance.new("NumberValue");
                    NumberValue.Value = 1;
                    local u794 = 0;
                    local v795 = NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 5804
                        -- upvalues: Model (copy), u793 (ref), u794 (ref), NumberValue (copy), u787 (copy)
                        if Model.Parent and u793.Parent == Model then
                            u794 = u794 + 1;
                            pcall(function() -- Line: 5807
                                -- upvalues: Model (ref), NumberValue (ref)
                                Model:ScaleTo(NumberValue.Value);
                            end);

                            if u794 ~= 1 and u794 % 25 ~= 0 then
                                local _ = math.abs(NumberValue.Value - (u787.Scale or 1.8)) < 0.03;
                            end;
                        end;
                    end);
                    local v796 = ts:Create(NumberValue, TweenInfo.new(u787.Time or 3.75, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Value = u787.Scale or 1.8
                    });
                    local u797 = {
                        scaleConn = v795,
                        sword = u793,
                        model = Model,
                        originalParent = Parent,
                        baseSize = Size,
                        tween = v796
                    };
                    photonDiveSwordScaleStates[Char] = u797;
                    v796:Play();
                    task.delay((u787.Time or 3.75) + 4, function() -- Line: 5828
                        -- upvalues: photonDiveSwordScaleStates (ref), Char (copy), u797 (copy), clearPhotonDiveSwordScale (ref)
                        if photonDiveSwordScaleStates[Char] == u797 then
                            clearPhotonDiveSwordScale(Char, "failsafe_timeout");
                        end;
                    end);

                    return CONTINUE;
                end;
            end,

            PhotonDiveSlam = function(p798, p799, p800, p801) -- Line: 5838, Name: PhotonDiveSlam
                -- upvalues: ray (copy), plr (copy), Shared (copy), CONTINUE (copy)
                local Char = p798.Char;
                local GroundPos = p798.GroundPos;

                if not GroundPos and (Char and Char.PrimaryPart) then
                    local v802;
                    v802, GroundPos = ray({
                        dir = Vector3.new(0, -20, 0),
                        orig = Char.PrimaryPart.Position + Char.PrimaryPart.CFrame.lookVector * 3
                    });
                end;

                if GroundPos then
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local v803 = Destruction.RideKeep(GroundPos);

                    if plr.Character and (plr.Character.PrimaryPart and (plr.Character.PrimaryPart.Position - GroundPos).magnitude <= 60) then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = 20,
                            Last = 1
                        });
                    end;

                    for i = 1, 5 do
                        shared.repfire({
                            Effect = "Ground Crater",
                            Seed = math.random(1, 2000000000),
                            start = Destruction.RideGet(v803) + Vector3.new(0, 0.2, 0),
                            ["end"] = Vector3.new(0, -14, 0),
                            size = i * 3.35,
                            sizemult = i * 1.4,
                            amount = i + 3,
                            nodebris = i % 2 == 0,
                            stronger = {
                                size1 = 2,
                                size2 = 2,
                                speed1 = NumberRange.new(2, 30),
                                speed2 = NumberRange.new(1, 30)
                            }
                        });
                        task.wait(0.02235294117647059);
                        local _ = i;
                    end;

                    return CONTINUE;
                end;
            end,

            DeathBlowSlam = function(p804, p805, p806, p807) -- Line: 5918, Name: DeathBlowSlam
                -- upvalues: ray (copy), plr (copy), Shared (copy), CONTINUE (copy)
                local Char = p804.Char;
                local _, v808 = ray({
                    dir = Vector3.new(0, -20, 0),
                    orig = Char.PrimaryPart.Position + Char.PrimaryPart.CFrame.lookVector * 3
                });

                if plr.Character and (plr.Character.PrimaryPart.Position - v808).magnitude <= 60 then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 20,
                        Last = 1
                    });
                end;

                local Seed = p804.Seed;

                for i = 1, 4 do
                    Shared.repfire({
                        Effect = "Ground Crater",
                        Seed = Seed,
                        start = v808 + Vector3.new(0, 0.1, 0),
                        ["end"] = Vector3.new(0, -14, 0),
                        amount = i / 2 + 6,
                        nosound = true,
                        nosmoke = i > 2,
                        stronger = i <= 2 and {
                            minus = 0
                        } or false,
                        sizemult = i * 1.35,
                        size = i * 2.75
                    });
                    local _ = i;
                end;

                return CONTINUE;
            end,

            FoulBounce = function(p809, p810, p811, p812) -- Line: 5952, Name: FoulBounce
                -- upvalues: plr (copy), CONTINUE (copy)
                local Hit = p809.Hit;
                local Mark = p809.Mark;
                local v813;

                if Hit then
                    v813 = Hit.PrimaryPart;
                else
                    v813 = Hit;
                end;

                local v814;

                if Hit then
                    v814 = Hit:FindFirstChildOfClass("Humanoid");
                else
                    v814 = Hit;
                end;

                if v814 then
                    v814 = v814:FindFirstChildOfClass("Animator");
                end;

                if not (v813 and (Mark and v814)) then
                    return;
                end;

                local function v817(p815, p816) -- Line: 5962
                    for _, v in ipairs(p815:GetPlayingAnimationTracks()) do
                        if v.Animation and v.Animation.AnimationId:find(p816, 1, true) then
                            return v;
                        end;
                    end;
                end;

                local Lead = p809.Lead;
                local v818 = Lead and Lead.Char and Lead.Char:FindFirstChildOfClass("Humanoid");

                if v818 then
                    v818 = v818:FindFirstChildOfClass("Animator");
                end;

                local v819;

                if Hit == plr.Character then
                    v819 = nil;
                else
                    local Animation = Instance.new("Animation");
                    Animation.AnimationId = "rbxassetid://" .. p809.Anim;
                    v819 = v814:LoadAnimation(Animation);
                    v819.Priority = Enum.AnimationPriority.Action4;
                    v819.Looped = true;
                end;

                local os_clock_ret = os.clock();
                local v820 = nil;
                local v821 = nil;
                local v822 = 0;

                while Mark.Parent and v813.Parent do
                    local v823 = os.clock() - os_clock_ret;

                    if p809.Time + (Lead and 5 or 1) < v823 then
                        break;
                    end;

                    local math_min_ret = math.min(v823 / p809.Time, 1);

                    if Lead then
                        if not v821 then
                            if v818 then
                                v821 = v817(v818, Lead.Anim);
                            else
                                v821 = v818;
                            end;
                        end;

                        if v821 and v821.Length > 0 then
                            math_min_ret = math.min(v821.TimePosition / Lead.Time, 1);
                        end;

                        math_min_ret = math.max(v822, math_min_ret * Lead.Last);
                        v822 = math_min_ret;
                    end;

                    local Spot = p809.Spot;
                    local v824 = p809.Height * (1 - math.abs(math_min_ret * 2 - 1) ^ 3);
                    local v825 = Spot + Vector3.new(0, v824, 0);

                    if v823 < 0.05 then
                        v825 = p809.From:Lerp(v825, v823 / 0.05);
                    end;

                    v813.CFrame = v825;

                    if not (v820 and v820.IsPlaying) then
                        v820 = v817(v814, p809.Anim);
                    end;

                    local v826 = p809.Last * (math_min_ret + math.sin(6.283185307179586 * math_min_ret) * 0.4 / 6.283185307179586);

                    if v819 and v819.Length > 0 then
                        if not v819.IsPlaying then
                            v819:Play(0, 1, 0);
                        end;

                        v819.TimePosition = v826;

                        if v820 then
                            v820.Priority = Enum.AnimationPriority.Action3;
                        end;
                    elseif v820 and v820.Length > 0 then
                        v820.TimePosition = v826;
                    end;

                    game:GetService("RunService").RenderStepped:Wait();
                end;

                if v819 then
                    v819:Stop(0);
                    v819:Destroy();
                end;

                local os_clock_ret2 = os.clock();

                while true do
                    for _, descendant in ipairs(Hit:GetDescendants()) do
                        if descendant:IsA("Motor6D") and not descendant.Enabled then
                            descendant.Transform = CFrame.identity;
                        end;
                    end;

                    game:GetService("RunService").RenderStepped:Wait();

                    if os.clock() - os_clock_ret2 > 0.3 then
                        return CONTINUE;
                    end;
                end;
            end,

            RageAura = function(p827, p828, p829, p830) -- Line: 6042, Name: RageAura
                -- upvalues: ts (copy), plr (copy), CONTINUE (copy)
                local Char = p827.Char;
                local u831;

                if Char then
                    u831 = Char:FindFirstChild("Torso");
                else
                    u831 = Char;
                end;

                if u831 then
                    local u832 = game.ReplicatedStorage.Resources.RageWalkingAura:Clone();
                    local Wide = u832.Wide;
                    local Attribute = Wide:GetAttribute("Offset");
                    local u833 = {};

                    for _, child in ipairs(Wide:GetChildren()) do
                        if child:IsA("Beam") then
                            u833[child] = ts:Create(child, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                                Width0 = child.Width0,
                                Width1 = child.Width1
                            });
                            child.Width0 = 0;
                            child.Width1 = 0;
                        end;
                    end;

                    if plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode") then
                        for _, descendant in ipairs(u832:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Rate = descendant.Rate * 0.3;
                            end;
                        end;
                    end;

                    for _, child in ipairs(u832:GetChildren()) do
                        local v834 = Char:FindFirstChild(child.Name);

                        if v834 then
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = v834;
                            Weld.Part1 = child;
                            Weld.C0 = CFrame.new(child:GetAttribute("Offset") or Vector3.new(0, 0, 0));
                            Weld.Parent = child;
                        elseif child ~= Wide then
                            child:Destroy();
                        end;
                    end;

                    Wide.Position = u831.Position + Attribute;
                    u832.Parent = workspace.Thrown;

                    for _, v in pairs(u833) do
                        v:Play();
                    end;

                    local u835 = nil;
                    u835 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 6085
                        -- upvalues: u831 (copy), Char (copy), Wide (copy), Attribute (copy), u835 (ref), u832 (copy), u833 (copy), ts (ref)
                        if u831:IsDescendantOf(workspace) and (Char:GetAttribute("Raging") and not Char:GetAttribute("Ulted")) then
                            Wide.Position = u831.Position + Attribute;

                            return;
                        end;

                        u835:Disconnect();

                        for _, descendant in ipairs(u832:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        for i in pairs(u833) do
                            ts:Create(i, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Width0 = 0,
                                Width1 = 0
                            }):Play();
                        end;

                        task.delay(3, u832.Destroy, u832);
                    end);

                    return CONTINUE;
                end;
            end
        };
        task.spawn(function() -- Line: 6105
            pcall(function() -- Line: 6106
                local Sound = Instance.new("Sound");
                Sound.SoundId = "rbxassetid://98515457749314";
                Sound.Name = "ThrashingFinisherPreload";
                Sound.Parent = workspace.Terrain;
                game:GetService("ContentProvider"):PreloadAsync({ Sound });
            end);
        end);

        function v836.ThrashingFinisherSound(u837, p838, p839, p840) -- Line: 6115
            -- upvalues: CONTINUE (copy), plr (copy)
            local Char = u837.Char;
            local u841;

            if Char then
                u841 = Char:FindFirstChildOfClass("Humanoid");
            else
                u841 = Char;
            end;

            if u841 then
                u841 = u841:FindFirstChildOfClass("Animator");
            end;

            local u842;

            if Char then
                u842 = Char:FindFirstChild("Torso") or Char:FindFirstChild("HumanoidRootPart");
            else
                u842 = Char;
            end;

            if not (u841 and u842) then
                return CONTINUE;
            end;

            task.spawn(function() -- Line: 6124
                -- upvalues: u837 (copy), u842 (copy), u841 (copy), Char (copy), plr (ref)
                local v843 = tostring(u837.Id);
                local os_clock_ret = os.clock();
                local v844 = nil;

                while true do
                    if v844 or (not u842:IsDescendantOf(workspace) or os.clock() - os_clock_ret >= 1.5) then
                        if not v844 then
                            return;
                        end;

                        local v845;

                        if Char == plr.Character then
                            v845 = true;
                        elseif u837.Victim == nil then
                            v845 = false;
                        else
                            v845 = u837.Victim == plr.Character;
                        end;

                        local shared_sfx_ret = shared.sfx({
                            SoundId = "rbxassetid://98515457749314",
                            Name = "ThrashingFinisherSound",
                            Volume = 3,
                            RollOffMaxDistance = 85,
                            Parent = v845 and Char or u842
                        });
                        shared_sfx_ret:Play();
                        shared_sfx_ret.TimePosition = v844.TimePosition + 0.44;
                        local os_clock_ret2 = os.clock();
                        local TimePosition = v844.TimePosition;

                        while shared_sfx_ret.Parent and (v844.IsPlaying and Char.Parent) do
                            TimePosition = v844.TimePosition;

                            if os.clock() - os_clock_ret2 > 0.3 and (shared_sfx_ret.IsLoaded and math.abs(TimePosition + 0.44 - shared_sfx_ret.TimePosition) > 0.12) then
                                os_clock_ret2 = os.clock();
                                shared_sfx_ret.TimePosition = TimePosition + 0.44;
                            end;

                            task.wait();
                        end;

                        if not shared_sfx_ret.Parent then
                            return;
                        end;

                        if TimePosition < (v844.Length > 0 and v844.Length or 3.37) - 0.2 then
                            game:GetService("TweenService"):Create(shared_sfx_ret, TweenInfo.new(0.2), {
                                Volume = 0
                            }):Play();
                            task.delay(0.2, shared_sfx_ret.Destroy, shared_sfx_ret);
                        end;

                        return;
                    end;

                    for _, v in ipairs(u841:GetPlayingAnimationTracks()) do
                        if v.IsPlaying and (v.Animation and string.find(v.Animation.AnimationId, v843, 1, true)) then
                            v844 = v;
                            break;
                        end;
                    end;

                    if not v844 then
                        task.wait();
                    end;
                end;
            end);

            return CONTINUE;
        end;

        function v836.ThrashingGrabRoot(u846, p847, p848, p849) -- Line: 6175
            -- upvalues: plr (copy), CONTINUE (copy)
            local Char = u846.Char;

            if not Char or Char ~= plr.Character then
                return CONTINUE;
            end;

            task.spawn(function() -- Line: 6181
                -- upvalues: Char (copy), u846 (copy), plr (ref)
                local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");
                local v850 = Char:FindFirstChildOfClass("Humanoid");

                if v850 then
                    v850 = v850:FindFirstChildOfClass("Animator");
                end;

                if not (HumanoidRootPart and v850) then
                    return;
                end;

                local RunService = game:GetService("RunService");
                local v851 = tostring(u846.Id);
                local os_clock_ret = os.clock();
                local u852 = nil;

                while true do
                    if u852 or os.clock() - os_clock_ret >= 1.5 then
                        if not u852 then
                            return;
                        end;

                        local v853 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1);
                        local u854 = v853.Magnitude > 0.05 and v853.Unit or Vector3.new(0, 0, -1);
                        local CFrame_lookAlong_ret = CFrame.lookAlong(HumanoidRootPart.Position, u854);
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                        RaycastParams_new_ret.FilterDescendantsInstances = { Char, workspace.Live, workspace:FindFirstChild("Thrown") };
                        RaycastParams_new_ret.RespectCanCollide = true;
                        local u855 = u846.Carry or 0;
                        local math_max_ret = math.max(1, u846.CarryTo or 36);
                        local u856 = u846.Back or 0;
                        local u857 = u846.BackFrom or 0;
                        local math_max_ret2 = math.max(1, u846.BackSpan or 1);
                        local u858 = u846.Intro or 0;
                        local u859 = u846.IntroFrom or 0;
                        local math_max_ret3 = math.max(1, u846.IntroSpan or 1);

                        local function u862(p860) -- Line: 6221
                            -- upvalues: u846 (ref), math_max_ret (copy), u857 (copy), math_max_ret2 (copy), u859 (copy), math_max_ret3 (copy), u858 (copy), u855 (copy), u856 (copy)
                            local math_clamp_ret = math.clamp((p860 - u846.From) / u846.Span, 0, 1);
                            local v861 = math.clamp(p860, 0, math_max_ret) / 60;
                            local math_clamp_ret2 = math.clamp((p860 - u857) / math_max_ret2, 0, 1);

                            return u858 * math.clamp((p860 - u859) / math_max_ret3, 0, 1) + u846.Distance * math_clamp_ret + u855 * (v861 - v861 * v861 * 30 / math_max_ret) + u856 * math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
                        end;

                        local u863 = u862((1 / 0));
                        local v864 = workspace:Spherecast(HumanoidRootPart.Position, 1.25, u854 * (u863 + 1.5), RaycastParams_new_ret);

                        if v864 then
                            u863 = math.max(0, v864.Distance - 1.5);
                        end;

                        local u865 = nil;
                        u865 = RunService.RenderStepped:Connect(function() -- Line: 6234
                            -- upvalues: u852 (ref), HumanoidRootPart (copy), Char (ref), plr (ref), u865 (ref), u846 (ref), CFrame_lookAlong_ret (copy), u854 (ref), u862 (copy), u863 (ref)
                            if not (u852.IsPlaying and (HumanoidRootPart.Parent and Char == plr.Character)) then
                                u865:Disconnect();

                                return;
                            end;

                            local v866 = u852.TimePosition * 60;
                            local math_clamp_ret = math.clamp((v866 - u846.TurnFrom) / u846.TurnSpan, 0, 1);
                            local Position = CFrame_lookAlong_ret.Position;
                            local v867 = u862(v866);
                            local v868 = Position + u854 * math.min(v867, u863);
                            HumanoidRootPart.CFrame = CFrame.new(v868.X, HumanoidRootPart.Position.Y, v868.Z) * CFrame_lookAlong_ret.Rotation * CFrame.Angles(0, u846.Turn * math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2), 0);
                            HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, HumanoidRootPart.AssemblyLinearVelocity.Y, 0);
                        end);

                        return;
                    end;

                    for _, v in ipairs(v850:GetPlayingAnimationTracks()) do
                        if v.Animation and string.find(v.Animation.AnimationId, v851, 1, true) then
                            u852 = v;
                            break;
                        end;
                    end;

                    if not u852 then
                        RunService.RenderStepped:Wait();
                    end;
                end;
            end);

            return CONTINUE;
        end;

        function v836.HomerunHoldFx(u869, p870, p871, p872) -- Line: 6251
            -- upvalues: ray (copy), plr (copy), incam (copy), Shared (copy), CONTINUE (copy), ts (copy)
            local function u877(p873) -- Line: 6253
                -- upvalues: ray (ref)
                local v874 = { workspace.Live, workspace:FindFirstChild("Thrown") };

                for i = 1, 4 do
                    local v875, _, v876 = ray({
                        dir = Vector3.new(0, -14, 0),
                        orig = p873 + Vector3.new(0, 3, 0),
                        Ignore = v874
                    });

                    if not v875 then
                        return nil;
                    end;

                    if v875 == workspace.Terrain then
                        local success, result = pcall(workspace.Terrain.GetMaterialColor, workspace.Terrain, v876);

                        if not (success and (v876 ~= Enum.Material.Water and result)) then
                            result = Color3.fromRGB(227, 206, 157);
                        end;

                        return result;
                    end;

                    if v875.CanCollide and v875.Transparency < 1 then
                        local Attribute = v875:GetAttribute("CraterColor");

                        return typeof(Attribute) == "Color3" and Attribute and Attribute or v875.Color;
                    end;

                    table.insert(v874, v875);
                    local _ = i;
                end;

                return nil;
            end;

            local function u889(p878, p879, p880, p881) -- Line: 6276
                -- upvalues: u877 (copy)
                local HomerunHoldFX = game.ReplicatedStorage.Resources:FindFirstChild("HomerunHoldFX");

                if HomerunHoldFX then
                    HomerunHoldFX = HomerunHoldFX:FindFirstChild(p878);
                end;

                local Thrown = workspace:FindFirstChild("Thrown");

                if not (HomerunHoldFX and Thrown) then
                    return;
                end;

                local v882 = HomerunHoldFX:Clone();
                v882.CFrame = p879;
                local v883 = u877(p879.Position);
                local v884 = typeof(p880) == "Color3" and p880 and p880 or v883;
                local v885 = (p881 and 1 or -3) + math.random() * 0.02;
                local v886 = 0;
                local v887 = v883 or v884;

                for i, descendant in ipairs(v882:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        v886 = v886 + 1;
                        descendant.ZOffset = v885 + i * 0.05;

                        if p881 then
                            descendant:SetAttribute("EmitCount", (descendant:GetAttribute("EmitCount") or 1) * 3);
                            descendant.Speed = NumberRange.new(descendant.Speed.Min * 0.3, descendant.Speed.Max * 0.3);
                            descendant.Acceleration = Vector3.new(0, 0, 0);
                        end;

                        local v888 = v886 % 2 == 0 and v887 and v887 or v884;

                        if v888 then
                            descendant.Color = ColorSequence.new(v888);
                            descendant.LightEmission = 0;
                            descendant.LightInfluence = 1;
                        end;
                    end;
                end;

                v882.Parent = Thrown;

                if shared.vfx and shared.vfx.emit then
                    pcall(shared.vfx.emit, v882);
                else
                    for _, descendant in ipairs(v882:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant:Emit(descendant:GetAttribute("EmitCount") or 1);
                        end;
                    end;
                end;

                game.Debris:AddItem(v882, 4);
            end;

            local u890 = { 71999896280911, 91629260661674, 96634959944067, 109085032624131, 137571762178154 };

            local function u897(p891, p892, p893, p894, u895) -- Line: 6320
                local shared_sfx_ret, u896 = shared.sfx({
                    Volume = 1.6,
                    RollOffMinDistance = 20,
                    RollOffMaxDistance = 450,
                    SoundId = "rbxassetid://" .. p891,
                    CFrame = CFrame.new(p892),
                    PlaybackSpeed = p893
                });
                shared_sfx_ret:Play();
                task.delay(p894, function() -- Line: 6330
                    -- upvalues: shared_sfx_ret (copy), u895 (copy), u896 (copy)
                    if shared_sfx_ret.Parent then
                        game:GetService("TweenService"):Create(shared_sfx_ret, TweenInfo.new(u895), {
                            Volume = 0
                        }):Play();
                    end;

                    task.delay(u895, function() -- Line: 6334
                        -- upvalues: shared_sfx_ret (ref), u896 (ref)
                        shared_sfx_ret:Destroy();

                        if u896 then
                            u896:Destroy();
                        end;
                    end);
                end);
            end;

            local function u905(p898, p899, p900, p901, p902) -- Line: 6342
                -- upvalues: u889 (copy), u897 (copy), u890 (copy), plr (ref), incam (ref), Shared (ref)
                local v903 = typeof(p899) == "Vector3" and (p899 * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
                u889("RockSmokeBoom", CFrame.lookAlong(p898, (Vector3.new(0, 1, 0) + (v903.Magnitude > 0.05 and v903.Unit or Vector3.new(0.2, 0, 0)) * 0.45).Unit), p900, true);

                if p902 and not p902:GetAttribute("Landed") then
                    p902:SetAttribute("Landed", true);
                    local HomerunHoldFX = game.ReplicatedStorage.Resources:FindFirstChild("HomerunHoldFX");
                    local v904 = HomerunHoldFX and HomerunHoldFX:FindFirstChild("Sounds") and HomerunHoldFX.Sounds:FindFirstChild("Debris");

                    if v904 then
                        shared.sfx({
                            SoundId = v904.SoundId,
                            CFrame = CFrame.new(p898),
                            Volume = v904.Volume,
                            PlaybackSpeed = v904.PlaybackSpeed,
                            RollOffMinDistance = v904.RollOffMinDistance,
                            RollOffMaxDistance = v904.RollOffMaxDistance
                        }):Play();
                    end;
                end;

                if p901 then
                    u897(u890[math.random(1, #u890)], p898, 0.95 + math.random() * 0.1, 0.3, 0.2);
                end;

                local Character = plr.Character;

                if Character then
                    Character = Character.PrimaryPart;
                end;

                if Character then
                    Character = (Character.Position - p898).Magnitude;
                end;

                if Character and (Character <= 68 or Character <= 130 and incam(p898)) then
                    local math_clamp_ret = math.clamp(1 - Character / 40, 0, 1);
                    Shared.repfire({
                        Effect = "Camshake",
                        Fast = 5,
                        Intensity = math_clamp_ret * 15.4 + 3.6
                    });
                end;
            end;

            local function u932(p906, p907, p908, p909) -- Line: 6376
                -- upvalues: Shared (ref)
                local CFrame2 = p906.CFrame;
                local v910 = typeof(p907) == "Vector3" and (p907 * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);

                if v910.Magnitude < 0.05 then
                    v910 = CFrame2.LookVector * Vector3.new(1, 0, 1);
                end;

                local v911 = v910.Magnitude > 0.05 and v910.Unit or Vector3.new(0, 0, 1);
                local Vector3_new_ret = Vector3.new(-v911.Z, 0, v911.X);
                local v912 = { CFrame2.RightVector, CFrame2.UpVector, CFrame2.LookVector };
                local Size = p906.Size;
                local v913 = { Size.X, Size.Y, Size.Z };
                local v914 = 1;
                local v915 = v913[2] > v913[v914] and 2 or v914;
                local v916 = v913[3] > v913[v915] and 3 or v915;
                local v917 = v912[v916];
                local v918 = v913[v916];
                local v919 = v917 * Vector3.new(1, 0, 1);
                local v920;

                if v919.Magnitude > 0.35 then
                    v920 = v919.Unit or Vector3_new_ret;
                else
                    v920 = Vector3_new_ret;
                end;

                local v921 = 0.42 + math.random() * 0.16;

                for i = 1, Shared.takeLooseRocks(2, CFrame2.Position, 3.5) do
                    local v922 = i == 1 and v921 and v921 or 1 - v921;
                    local v923 = i == 1 and 1 or -1;
                    local u924 = p906:Clone();
                    u924.Name = "RockHalf";
                    u924.Size = Vector3.new(v916 == 1 and Size.X * v922 or Size.X, v916 == 2 and Size.Y * v922 or Size.Y, v916 == 3 and Size.Z * v922 or Size.Z);
                    local v925 = CFrame2 + v917 * v923 * (v918 - v918 * v922) / 2;

                    if p909 then
                        local Size2 = u924.Size;
                        local v926 = math.abs(v925.RightVector.Y) * Size2.X / 2 + math.abs(v925.UpVector.Y) * Size2.Y / 2 + math.abs(v925.LookVector.Y) * Size2.Z / 2;
                        local v927 = p909 + 0.1 - (v925.Position.Y - v926);

                        if v927 > 0 then
                            v925 = v925 + Vector3.new(0, v927, 0);
                        end;
                    end;

                    u924.CFrame = v925;
                    u924.Anchored = false;
                    u924.CanCollide = true;
                    u924.CanQuery = false;
                    u924.CanTouch = false;
                    u924.CollisionGroup = "nocol";
                    u924.Parent = p908;
                    game.Debris:AddItem(u924, 3.6);
                    local v928 = v911 * (22 + math.random() * 14) + v920 * v923 * (14 + math.random() * 8);
                    local v929 = 30 + math.random() * 12;
                    u924.AssemblyLinearVelocity = v928 + Vector3.new(0, v929, 0);
                    local v930 = -Vector3_new_ret * (6 + math.random() * 8) + v911 * v923 * (5 + math.random() * 7);
                    local v931 = math.random() * 6 - 3;
                    u924.AssemblyAngularVelocity = v930 + Vector3.new(0, v931, 0);
                    task.delay(2.7, function() -- Line: 6423
                        -- upvalues: u924 (copy)
                        if u924.Parent then
                            game:GetService("TweenService"):Create(u924, TweenInfo.new(0.8), {
                                Transparency = 1
                            }):Play();
                        end;
                    end);
                    local _ = i;
                end;
            end;

            local function u946(p933, p934) -- Line: 6430
                -- upvalues: Shared (ref)
                local Attribute = p933:GetAttribute("Vel");
                local v935 = typeof(Attribute) == "Vector3" and (Attribute * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
                local v936 = v935.Magnitude > 0.05 and v935.Unit or p933.CFrame.LookVector;
                local Vector3_new_ret = Vector3.new(-v936.Z, 0, v936.X);

                for i = -1, Shared.takeLooseRocks(2, p933.Position, 2.9) * 2 - 3, 2 do
                    local u937 = p933:Clone();
                    u937.Name = "RockShard";
                    local Size = p933.Size;
                    local v938 = 0.4 + math.random() * 0.35;
                    local v939 = 0.4 + math.random() * 0.35;
                    local v940 = 0.4 + math.random() * 0.35;
                    u937.Size = Size * Vector3.new(v938, v939, v940);
                    u937.CFrame = p933.CFrame + Vector3_new_ret * i * p933.Size.Magnitude * 0.15;
                    u937.Anchored = false;
                    u937.CanCollide = true;
                    u937.CollisionGroup = "nocol";
                    u937.Parent = p934;
                    game.Debris:AddItem(u937, 3);
                    local v941 = v936 * (math.random() * 16 - 6) + Vector3_new_ret * i * (10 + math.random() * 10);
                    local v942 = 16 + math.random() * 12;
                    u937.AssemblyLinearVelocity = v941 + Vector3.new(0, v942, 0);
                    local v943 = math.random() * 20 - 10;
                    local v944 = math.random() * 20 - 10;
                    local v945 = math.random() * 20 - 10;
                    u937.AssemblyAngularVelocity = Vector3.new(v943, v944, v945);
                    task.delay(2.2, function() -- Line: 6447
                        -- upvalues: u937 (copy)
                        if u937.Parent then
                            game:GetService("TweenService"):Create(u937, TweenInfo.new(0.7), {
                                Transparency = 1
                            }):Play();
                        end;
                    end);
                    local _ = i;
                end;
            end;

            if u869.RockBoom then
                local Thrown = workspace:FindFirstChild("Thrown");
                local u947;

                if Thrown then
                    u947 = Thrown:FindFirstChild("HomerunRocks" .. tostring(u869.RockBoom));
                else
                    u947 = Thrown;
                end;

                local u948;

                if u947 then
                    u948 = u947:FindFirstChild((tostring(u869.Index)));
                else
                    u948 = u947;
                end;

                local function v949() -- Line: 6458
                    -- upvalues: u948 (copy), u946 (copy), Thrown (copy), u905 (copy), u947 (copy)
                    if u948.Parent then
                        local Position = u948.Position;
                        local Color = u948.Color;
                        u946(u948, Thrown);
                        u948:Destroy();
                        u905(Position, nil, Color, true, u947);
                    end;
                end;

                local v950 = tonumber(u869.Lead) or 0;
                local math_clamp_ret = math.clamp(v950, 0, 0.3);

                if u948 and math_clamp_ret > 0.005 then
                    u948:SetAttribute("Struck", true);
                    task.delay(math_clamp_ret, v949);
                elseif u948 then
                    if u948.Parent then
                        local Position = u948.Position;
                        local Color = u948.Color;
                        u946(u948, Thrown);
                        u948:Destroy();
                        u905(Position, nil, Color, true, u947);
                    end;
                elseif not u947 and typeof(u869.At) == "Vector3" then
                    u905(u869.At, nil, nil, true);
                end;

                return CONTINUE;
            end;

            if type(u869.Rocks) == "table" then
                local Thrown = workspace:FindFirstChild("Thrown");

                if not Thrown then
                    return CONTINUE;
                end;

                local function v956(p951, p952) -- Line: 6482
                    -- upvalues: Thrown (copy), ray (ref)
                    local v953 = { workspace.Live, Thrown };

                    for i = 1, 4 do
                        local v954, _, v955 = ray({
                            dir = Vector3.new(0, -20, 0),
                            orig = p952 + Vector3.new(0, 3.5, 0),
                            Ignore = v953
                        });

                        if not v954 then
                            return;
                        end;

                        if v954 == workspace.Terrain then
                            local success, result = pcall(workspace.Terrain.GetMaterialColor, workspace.Terrain, v955);

                            if v955 == Enum.Material.Water or not success then
                                p951.Material = Enum.Material.Sand;
                                p951.Color = Color3.fromRGB(227, 206, 157);

                                return;
                            end;

                            p951.Material = v955;
                            p951.Color = result;

                            return;
                        end;

                        if v954.CanCollide and v954.Transparency < 1 then
                            local Attribute = v954:GetAttribute("CraterColor");
                            p951.Material = v954.Material == Enum.Material.Neon and Enum.Material.Concrete or v954.Material;
                            p951.Color = typeof(Attribute) == "Color3" and Attribute and Attribute or v954.Color;

                            return;
                        end;

                        table.insert(v953, v954);
                        local _ = i;
                    end;
                end;

                local v957 = tonumber(u869.Freeze) or 0;
                local math_clamp_ret = math.clamp(v957, 0, 0.6);
                local Folder = Instance.new("Folder");
                Folder.Name = "HomerunRocks" .. tostring(u869.RockId);
                Folder.Parent = Thrown;
                game.Debris:AddItem(Folder, math_clamp_ret + 3);
                local v958 = tonumber(u869.Fall) or workspace.Gravity;
                local Vector3_new_ret = Vector3.new(0, -v958, 0);
                local u959 = {};

                for i, v in ipairs(u869.Rocks) do
                    if type(v) == "table" and (typeof(v[1]) == "Vector3" and (typeof(v[2]) == "Vector3" and typeof(v[3]) == "Vector3")) then
                        local Part = Instance.new("Part");
                        Part.Name = tostring(i);
                        Part.Size = v[3];
                        Part.Material = Enum.Material.Slate;
                        Part.Color = Color3.fromRGB(120, 115, 110);
                        v956(Part, v[1]);
                        local CFrame_Angles_ret = CFrame.Angles(math.random() * 6.28, math.random() * 6.28, math.random() * 6.28);
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanTouch = false;
                        Part.CanQuery = false;
                        Part.CFrame = CFrame.new(v[1]) * CFrame_Angles_ret;
                        Part:SetAttribute("Vel", v[2]);
                        Part.Parent = Folder;
                        local v960 = {
                            Part,
                            v[1],
                            v[2],
                            typeof(v[4]) == "Vector3" and (v[4] or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0),
                            CFrame_Angles_ret,
                            v[1],
                            i
                        };
                        table.insert(u959, v960);
                    end;
                end;

                task.delay(0.08333333333333333, function() -- Line: 6539
                    -- upvalues: u959 (copy), u889 (copy)
                    for _, v in ipairs(u959) do
                        if v[1].Parent then
                            local v961 = v[3] * Vector3.new(1, 0, 1);
                            u889("RockSmokeExit", CFrame.lookAlong(v[1].Position, v961.Magnitude > 0.1 and v961 and v961 or Vector3.new(0, 0, 1)), v[1].Color);
                        end;
                    end;
                end);
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, Thrown };
                local os_clock_ret = os.clock();
                local u962 = nil;
                u962 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 6552
                    -- upvalues: os_clock_ret (copy), math_clamp_ret (copy), u959 (copy), Vector3_new_ret (copy), RaycastParams_new_ret (copy), u946 (copy), Thrown (copy), u905 (copy), Folder (copy), u932 (copy), u869 (copy), Shared (ref), u962 (ref)
                    local v963 = os.clock() - os_clock_ret;
                    local v964 = v963 < math_clamp_ret and v963 * 0.08 or math_clamp_ret * 0.08 + (v963 - math_clamp_ret);

                    for i = #u959, 1, -1 do
                        local v965 = u959[i];
                        local v966 = v965[1];
                        local v967 = v965[2] + v965[3] * v964 + Vector3_new_ret * (v964 * v964 / 2);
                        local v968 = nil;
                        local v969 = nil;
                        local v970;

                        if v966.Parent and v964 <= 1.5 then
                            v970 = i;

                            for i2 = 1, 3 do
                                local v971 = workspace:Raycast(v965[6], v967 - v965[6], RaycastParams_new_ret);

                                if not v971 then
                                    break;
                                end;

                                if v971.Instance == workspace.Terrain or v971.Instance.CanCollide and v971.Instance.Transparency < 1 then
                                    v968 = v971.Position;
                                    v969 = v971.Normal.Y > 0.5;
                                    break;
                                end;

                                RaycastParams_new_ret:AddToFilter(v971.Instance);
                                local _ = i2;
                            end;
                        else
                            v970 = i;
                        end;

                        if v966.Parent then
                            if v968 and v966:GetAttribute("Struck") then
                                local Position = v966.Position;
                                local Color = v966.Color;
                                u946(v966, Thrown);
                                v966:Destroy();
                                u905(Position, nil, Color, true, Folder);
                                table.remove(u959, v970);
                            elseif v968 then
                                local Position = v966.Position;
                                local Color = v966.Color;
                                local v972;

                                if v969 then
                                    v972 = v968.Y or nil;
                                else
                                    v972 = nil;
                                end;

                                u932(v966, v965[3], Thrown, v972);
                                v966:Destroy();
                                u905(Position, v965[3], Color, nil, Folder);

                                if v969 and (workspace.CurrentCamera.CFrame.Position - v968).Magnitude < 250 then
                                    local v973 = ((tonumber(u869.RockId) or 0) + v965[7] * 7919) % 2000000000 + 1;
                                    local v974 = tonumber(u869.Power) or 0.3;
                                    local math_clamp_ret2 = math.clamp(v974, 0, 1);
                                    local v975 = Random.new(v973):NextNumber() < math_clamp_ret2 * 0.4 + 0.2;
                                    local v976 = math_clamp_ret2 * 0.6 + 0.8;
                                    Shared.repfire({
                                        Effect = "Ground Crater",
                                        Seed = v973,
                                        start = v968 + Vector3.new(0, 2, 0),
                                        ["end"] = Vector3.new(0, -10, 0),
                                        size = (v975 and 0.6 or 0.4) * v976,
                                        sizemult = (v975 and 0.6 or 0.4) * v976,
                                        amount = math.floor((v975 and 8 or 6) * (math_clamp_ret2 * 0.35 + 0.85) + 0.5),
                                        single = true,
                                        nodebris = true,
                                        nosound = true,
                                        nosmoke = true,
                                        notiles = true
                                    });
                                end;

                                table.remove(u959, v970);
                            elseif v964 > 1.5 then
                                v966:Destroy();
                                table.remove(u959, v970);
                            else
                                v965[6] = v967;
                                v966.CFrame = CFrame.new(v967) * CFrame.Angles(v965[4].X * v964, v965[4].Y * v964, v965[4].Z * v964) * v965[5];
                            end;
                        else
                            table.remove(u959, v970);
                        end;
                    end;

                    if #u959 == 0 then
                        u962:Disconnect();
                    end;
                end);

                return CONTINUE;
            end;

            local Char = u869.Char;
            local u977;

            if Char then
                u977 = Char:FindFirstChildOfClass("Humanoid");
            else
                u977 = Char;
            end;

            local u978;

            if u977 then
                u978 = u977:FindFirstChildOfClass("Animator");
            else
                u978 = u977;
            end;

            local u979;

            if Char then
                u979 = Char:FindFirstChild("HumanoidRootPart");
            else
                u979 = Char;
            end;

            local HomerunHoldFX = game.ReplicatedStorage.Resources:FindFirstChild("HomerunHoldFX");
            local Thrown = workspace:FindFirstChild("Thrown");

            if u978 and (u979 and (HomerunHoldFX and Thrown)) then
                local function u981(p980) -- Line: 6632
                    -- upvalues: u978 (copy)
                    for _, v in ipairs(u978:GetPlayingAnimationTracks()) do
                        if v.IsPlaying and (v.Animation and string.find(v.Animation.AnimationId, p980, 1, true)) then
                            return v;
                        end;
                    end;
                end;

                if typeof(u869.Skull) ~= "Instance" then
                    task.spawn(function() -- Line: 6802
                        -- upvalues: Char (copy), u981 (copy), HomerunHoldFX (copy), u869 (copy), Thrown (copy), ray (ref), u979 (copy), Shared (ref), plr (ref), ts (ref)
                        local v982, u983, u984, u985, v986, u987, u988, u989, u990, u991, u992, u993, v994, v995, v996, v997, v998, v999, v1000, v1001, v1002;
                        local v1003 = 0;

                        while true do
                            if v1003 == 0 then
                                v1003 = -1;
                                v986 = os.clock();
                                v982 = nil;

                                while not (v982 or (not Char:IsDescendantOf(workspace) or os.clock() - v986 >= 1)) do
                                    v982 = u981("135779661645561");

                                    if not v982 then
                                        task.wait();
                                    end;
                                end;

                                if not v982 then
                                    return;
                                end;

                                local UltraEmit = require(HomerunHoldFX.UltraEmit);
                                local u1004 = Char:FindFirstChild("#BATWEAPON");
                                u983 = {};
                                local VFXCore = game.ReplicatedStorage:FindFirstChild("VFXCore");
                                local v1005 = VFXCore and VFXCore:FindFirstChild("Modules");

                                if v1005 then
                                    v1005 = v1005:FindFirstChild("FlyingRocks_042ca876");
                                end;

                                local u1006 = v1005;
                                local success, result = pcall(function() -- Line: 6822
                                    -- upvalues: u1006 (ref)
                                    local v1007 = u1006 and require(u1006);

                                    return v1007;
                                end);
                                local u1008 = success and result or nil;
                                local u1009 = u869.Seed or math.random(1, 2000000000);
                                local u1010 = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain };

                                local function u1015(p1011, p1012, u1013) -- Line: 6829
                                    -- upvalues: u1008 (ref), u1009 (ref), u1010 (copy), Thrown (ref)
                                    if not u1008 then
                                        return;
                                    end;

                                    for i, v in ipairs(p1012) do
                                        u1009 = u1009 + 7;
                                        local success2, result2 = pcall(u1008.CreateSim, {
                                            Direction = "Front",
                                            ShapeMode = "Chunks",
                                            Drag = 0.2,
                                            Origin = p1011,
                                            Amount = v[1],
                                            MinSize = v[2],
                                            MaxSize = v[3],
                                            SpeedMin = v[4],
                                            SpeedMax = v[5],
                                            SpreadAngle = v[6] or 25,
                                            Whitelist = u1010,
                                            Parent = Thrown,
                                            Seed = u1009 + i
                                        });

                                        if success2 and result2 then
                                            task.spawn(function() -- Line: 6851
                                                -- upvalues: result2 (copy), u1013 (copy)
                                                local os_clock_ret = os.clock();
                                                local v1014 = 0;

                                                while v1014 < result2.Length and os.clock() - os_clock_ret < 12 do
                                                    v1014 = v1014 + task.wait() * (u1013 and (u1013(v1014, os.clock() - os_clock_ret) or 1) or 1);
                                                    result2:Seek(v1014);
                                                end;

                                                result2:Destroy();
                                            end);
                                        end;
                                    end;
                                end;

                                local function _(p1016, p1017) -- Line: 6864
                                    return (p1016.CFrame * CFrame.new(0, p1017, 0)).Position;
                                end;

                                v1000 = function(u1018, u1019) -- Line: 6868
                                    -- upvalues: u1004 (copy), ray (ref), u979 (ref), u1015 (copy)
                                    local v1020 = u1004 and u1004:FindFirstChild("Head");

                                    if not v1020 then
                                        return;
                                    end;

                                    task.wait();
                                    task.wait();
                                    local v1021, v1022 = ray({
                                        dir = Vector3.new(0, -10, 0),
                                        orig = (v1020.CFrame * CFrame.new(0, 0.4, 0)).Position
                                    });

                                    if not v1021 then
                                        return;
                                    end;

                                    local v1023 = u979.CFrame.LookVector * Vector3.new(1, 0, 1);
                                    u1015(CFrame.lookAt(v1022, v1022 + (v1023.Magnitude > 0.05 and v1023.Unit or Vector3.new(0, 0, -1))) * CFrame.Angles(0.6108652381980153, 0, 0), { { 8, 0.5, 1, 60, 150 }, { 4, 1, 1.6, 110, 220 } }, function(p1024, p1025) -- Line: 6886
                                        -- upvalues: u1018 (copy), u1019 (copy)
                                        return (p1024 < 0.05 or p1025 > 1.5) and 1 or (u1018.IsPlaying and u1018.TimePosition < u1019 and 0.08 or 1);
                                    end);
                                end;

                                u993 = nil;
                                u990 = nil;

                                local function _() -- Line: 6898
                                    -- upvalues: u990 (ref)
                                    if u990 then
                                        u990.bind:Destroy();
                                        task.delay(1, u990.model.Destroy, u990.model);
                                        u990 = nil;
                                    end;
                                end;

                                local function u1027(p1026) -- Line: 6905
                                    -- upvalues: Thrown (ref), u990 (ref), Shared (ref)
                                    local Model = Instance.new("Model");
                                    Model.Name = "HomerunGrazeTrail";
                                    local Part = Instance.new("Part");
                                    Part.Name = "HumanoidRootPart";
                                    Part.Anchored = true;
                                    Part.CanCollide = false;
                                    Part.CanQuery = false;
                                    Part.CanTouch = false;
                                    Part.Transparency = 1;
                                    Part.Size = Vector3.new(0.2, 0.2, 0.2);
                                    Part.CFrame = CFrame.new(p1026 + Vector3.new(0, 0.5, 0));
                                    Part.Parent = Model;
                                    local Folder = Instance.new("Folder");
                                    Folder.Parent = Model;
                                    Model.Parent = Thrown;
                                    game.Debris:AddItem(Model, 3);
                                    u990 = {
                                        model = Model,
                                        root = Part,
                                        bind = Folder
                                    };
                                    Shared.repfire({
                                        Effect = "CutThroughGround",
                                        Step = 1.25,
                                        Last = 0.6,
                                        Char = Model,
                                        Bind = Folder
                                    });
                                end;

                                local function _(p1028) -- Line: 6931
                                    -- upvalues: u993 (ref), u990 (ref), Char (ref), plr (ref), Shared (ref)
                                    if u993 ~= "on" then
                                        return;
                                    end;

                                    u993 = "done";

                                    if u990 then
                                        u990.bind:Destroy();
                                        task.delay(1, u990.model.Destroy, u990.model);
                                        u990 = nil;
                                    end;

                                    if p1028 and Char == plr.Character then
                                        Shared.repfire({
                                            Effect = "Camshake",
                                            Intensity = 6
                                        });
                                    end;
                                end;

                                v997 = function(p1029) -- Line: 6944
                                    -- upvalues: u1004 (copy), u993 (ref), ray (ref), u990 (ref), Char (ref), plr (ref), Shared (ref), u979 (ref), u1027 (copy), u983 (copy), UltraEmit (copy), u1009 (ref)
                                    local v1030 = u1004 and u1004:FindFirstChild("Head");

                                    if not v1030 or u993 == "done" then
                                        return;
                                    end;

                                    local Position = (v1030.CFrame * CFrame.new(0, 2.5, 0)).Position;
                                    local v1031, v1032 = ray({
                                        dir = Vector3.new(0, -4, 0),
                                        orig = Position + Vector3.new(0, 2, 0)
                                    });
                                    local v1033 = v1031 and (Position.Y - v1032.Y or (1 / 0)) or (1 / 0);

                                    if u993 == "on" then
                                        if p1029 <= 0.95 and v1033 <= 1.5 then
                                            local v1034 = u979.CFrame:PointToObjectSpace(Position);

                                            if u990 then
                                                u990.root.CFrame = CFrame.new(v1032 + Vector3.new(0, 0.5, 0));

                                                return;
                                            end;

                                            if v1034.X < -2 and v1034.Z < 1.5 then
                                                u1027(v1032);
                                            end;

                                            return;
                                        end;

                                        if u993 ~= "on" then
                                            return;
                                        end;

                                        u993 = "done";

                                        if u990 then
                                            u990.bind:Destroy();
                                            task.delay(1, u990.model.Destroy, u990.model);
                                            u990 = nil;
                                        end;

                                        if Char == plr.Character then
                                            Shared.repfire({
                                                Effect = "Camshake",
                                                Intensity = 6
                                            });
                                        end;

                                        return;
                                    end;

                                    if p1029 < 0.74 or (p1029 > 0.95 or v1033 > 0.9) then
                                        return;
                                    end;

                                    u993 = "on";

                                    for _, v in ipairs(u983) do
                                        if v.Name == "SparkTrail" and v.Parent then
                                            UltraEmit.Emit(v);
                                        end;
                                    end;

                                    local v1035, v1036 = ray({
                                        dir = Vector3.new(0, -6, 0),
                                        orig = (u979.CFrame * CFrame.new(-2.5, 0, -0.5)).Position
                                    });

                                    if v1035 then
                                        v1032 = v1036 or v1032;
                                    end;

                                    local v1037 = (v1032 - u979.Position) * Vector3.new(1, 0, 1);
                                    Shared.repfire({
                                        Effect = "Ground Crater",
                                        Seed = u1009 + 101,
                                        start = v1032 + Vector3.new(0, 0.1, 0),
                                        ["end"] = Vector3.new(0, -14, 0),
                                        size = 0.25,
                                        sizemult = 0.3,
                                        amount = 8,
                                        single = true,
                                        nodebris = true,
                                        notiles = true,
                                        arcdir = v1037.Magnitude > 0.1 and v1037.Unit or -u979.CFrame.RightVector
                                    });

                                    if Char == plr.Character then
                                        task.spawn(function() -- Line: 6998
                                            -- upvalues: u993 (ref), Shared (ref)
                                            local os_clock_ret = os.clock();

                                            while u993 == "on" and os.clock() - os_clock_ret < 0.5 do
                                                Shared.repfire({
                                                    Effect = "Camshake",
                                                    Intensity = 1.5
                                                });
                                                task.wait();
                                            end;
                                        end);
                                    end;
                                end;

                                local function u1046(p1038, p1039) -- Line: 7011
                                    -- upvalues: HomerunHoldFX (ref), ray (ref), u979 (ref), Thrown (ref), UltraEmit (copy)
                                    local v1040 = HomerunHoldFX[p1038]:Clone();
                                    local v1041, _, v1042 = ray({
                                        dir = Vector3.new(0, -7, 0),
                                        orig = u979.Position
                                    });
                                    local v1043 = nil;

                                    if v1041 == workspace.Terrain then
                                        local success2, result2 = pcall(workspace.Terrain.GetMaterialColor, workspace.Terrain, v1042);
                                        v1043 = success2 and result2 and result2 or Color3.fromRGB(227, 206, 157);
                                    elseif v1041 then
                                        v1043 = v1041:GetAttribute("CraterColor") or v1041.Color;
                                    end;

                                    if v1043 then
                                        v1043 = v1043:Lerp(Color3.new(1, 1, 1), 0.2);
                                    end;

                                    for _, descendant in ipairs(v1040:GetDescendants()) do
                                        if descendant:IsA("BasePart") then
                                            descendant.Anchored = true;
                                        elseif v1043 and (descendant:IsA("ParticleEmitter") and (descendant.Name == "Smoke1" or descendant.Name == "Smoke1V")) then
                                            local R = descendant.Color.Keypoints[1].Value.R;
                                            local v1044 = {};

                                            for i, v in ipairs(descendant.Color.Keypoints) do
                                                local v1045 = R > 0 and (v.Value.R / R or 1) or 1;
                                                v1044[i] = ColorSequenceKeypoint.new(v.Time, Color3.new(v1043.R * v1045, v1043.G * v1045, v1043.B * v1045));
                                            end;

                                            descendant.Color = ColorSequence.new(v1044);
                                        end;
                                    end;

                                    if p1039 then
                                        v1040:ScaleTo(p1039);
                                    end;

                                    v1040:PivotTo(u979.CFrame);
                                    v1040.Parent = Thrown;
                                    UltraEmit.Emit(v1040);
                                    game.Debris:AddItem(v1040, 4);

                                    return v1040;
                                end;

                                local function v1052(p1047) -- Line: 7048
                                    -- upvalues: HomerunHoldFX (ref), u1004 (copy), Thrown (ref), u983 (copy)
                                    local v1048 = HomerunHoldFX[p1047];
                                    local v1049 = u1004 and u1004:FindFirstChild(v1048:GetAttribute("AttachTo") or "Head");

                                    if v1049 and v1049:IsA("BasePart") then
                                        local v1050 = v1048:GetAttribute("Attach") or CFrame.identity;
                                        local v1051 = v1048:Clone();
                                        v1051.Anchored = false;
                                        v1051.CFrame = v1049.CFrame * v1050;
                                        local Weld = Instance.new("Weld");
                                        Weld.Part0 = v1049;
                                        Weld.Part1 = v1051;
                                        Weld.C0 = v1050;
                                        Weld.Parent = v1051;
                                        v1051.Parent = Thrown;
                                        table.insert(u983, v1051);

                                        return v1051;
                                    end;
                                end;

                                local u1053 = v1052("MeshGhost");
                                local u1054 = v1052("SparkTrail");
                                u991 = {};
                                u984 = NumberSequence.new(1);

                                if u1053 and u1053:FindFirstChild("Shine") then
                                    for _, descendant in ipairs(u1053.Shine:GetDescendants()) do
                                        if descendant:IsA("Beam") then
                                            descendant.Transparency = u984;
                                            table.insert(u991, descendant);
                                        end;
                                    end;
                                end;

                                u988 = function(p1055) -- Line: 7081
                                    -- upvalues: u1054 (copy)
                                    if not u1054 then
                                        return;
                                    end;

                                    for _, descendant in ipairs(u1054:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                                            descendant.Enabled = p1055;
                                        end;
                                    end;
                                end;

                                u989 = function() -- Line: 7092
                                    -- upvalues: u1053 (copy)
                                    if not u1053 then
                                        return;
                                    end;

                                    for _, descendant in ipairs(u1053:GetDescendants()) do
                                        if descendant:IsA("Trail") then
                                            descendant.Enabled = false;
                                        end;
                                    end;
                                end;

                                local u1056 = false;
                                local u1057 = 0;
                                local os_clock_ret = os.clock();

                                v999 = function(p1058, p1059) -- Line: 7105
                                    -- upvalues: os_clock_ret (ref), u1057 (ref), u1056 (ref), u991 (copy), u984 (copy), ts (ref)
                                    local v1060 = os.clock() - os_clock_ret;
                                    os_clock_ret = os.clock();
                                    u1057 = math.clamp(u1057 + (p1059 and v1060 and v1060 or -v1060) / 0.08, 0, 1);
                                    local v1061 = (p1058 - 0.16666666666666666) / 0.6666666666666666;

                                    if u1057 <= 0 or (v1061 <= 0 or v1061 >= 1) then
                                        if u1056 then
                                            u1056 = false;

                                            for _, v in ipairs(u991) do
                                                v.Transparency = u984;
                                            end;
                                        end;

                                        return;
                                    end;

                                    u1056 = true;
                                    local v1062 = 1.4 - ts:GetValue(v1061, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut) * 1.8;
                                    local v1063 = {};

                                    for i = 0, 19 do
                                        local v1064 = i / 19;
                                        local v1065 = math.abs(v1064 - v1062) / 0.4;
                                        v1063[i + 1] = NumberSequenceKeypoint.new(v1064, 1 - u1057 * (v1065 < 1 and (math.cos(v1065 * 3.141592653589793) + 1) / 2 or 0));
                                        local _ = i;
                                    end;

                                    local NumberSequence_new_ret = NumberSequence.new(v1063);

                                    for _, v in ipairs(u991) do
                                        v.Transparency = NumberSequence_new_ret;
                                    end;
                                end;

                                u992 = 0;
                                v998 = os.clock();
                                u985 = nil;
                                u987 = 0;

                                local function _() -- Line: 7136
                                    -- upvalues: u985 (ref), u987 (ref)
                                    local v1066;

                                    if u985 == nil then
                                        v1066 = false;
                                    else
                                        v1066 = u985.IsPlaying and u985.TimePosition < u987;
                                    end;

                                    return v1066;
                                end;

                                local function u1072(u1067) -- Line: 7139
                                    -- upvalues: u985 (ref), u987 (ref)
                                    local u1068 = {};

                                    for _, descendant in ipairs(u1067:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            table.insert(u1068, descendant);
                                        end;
                                    end;

                                    local os_clock_ret2 = os.clock();
                                    local u1069 = 1;
                                    task.spawn(function() -- Line: 7147
                                        -- upvalues: u1067 (copy), os_clock_ret2 (copy), u985 (ref), u987 (ref), u1069 (ref), u1068 (copy)
                                        while u1067.Parent and os.clock() - os_clock_ret2 < 4 do
                                            local v1070;

                                            if os.clock() - os_clock_ret2 >= 0.05 then
                                                local v1071;

                                                if u985 == nil then
                                                    v1071 = false;
                                                else
                                                    v1071 = u985.IsPlaying and u985.TimePosition < u987;
                                                end;

                                                v1070 = v1071 and 0.08 or 1;
                                            else
                                                v1070 = 1;
                                            end;

                                            if v1070 ~= u1069 then
                                                u1069 = v1070;

                                                for _, v in ipairs(u1068) do
                                                    v.TimeScale = v1070;
                                                end;
                                            end;

                                            task.wait();
                                        end;
                                    end);
                                end;

                                v994 = {
                                    { 0, function() -- Line: 7162
                                            -- upvalues: u1046 (copy)
                                            u1046("Spin");
                                        end },
                                    { 0.5, function() -- Line: 7165
                                            -- upvalues: u1053 (copy), UltraEmit (copy)
                                            if u1053 then
                                                UltraEmit.Emit(u1053);
                                            end;
                                        end },
                                    { 0.75, function() -- Line: 7170
                                            -- upvalues: u1046 (copy)
                                            u1046("Spin1");
                                        end },
                                    { 0.8333333333333334, function() -- Line: 7173
                                            -- upvalues: u988 (copy)
                                            u988(true);
                                            task.delay(0.08333333333333333, u988, false);
                                        end },
                                    { 0.9, function() -- Line: 7177
                                            -- upvalues: u1072 (copy), u1046 (copy), u992 (ref)
                                            u1072((u1046("Emit", math.clamp(u992 / 2, 0, 1) * 0.8 + 0.6)));
                                        end },
                                    { 1, function() -- Line: 7180
                                            -- upvalues: u989 (copy)
                                            u989();
                                        end }
                                };
                                v995 = false;
                                v996 = nil;
                                v1003 = 1;
                                continue;
                            elseif v1003 == 1 then
                                v1003 = -1;

                                if not (Char.Parent and (u979.Parent and os.clock() - v986 < 8)) then
                                    if u993 == "on" then
                                        u993 = "done";

                                        if u990 then
                                            u990.bind:Destroy();
                                            task.delay(1, u990.model.Destroy, u990.model);
                                            u990 = nil;
                                        end;
                                    end;

                                    if u990 then
                                        u990.bind:Destroy();
                                        task.delay(1, u990.model.Destroy, u990.model);
                                        u990 = nil;
                                    end;

                                    for _, v in ipairs(u991) do
                                        v.Transparency = u984;
                                    end;

                                    u988(false);
                                    u989();
                                    task.delay(0.4, function() -- Line: 7232
                                        -- upvalues: u983 (copy)
                                        for _, v in ipairs(u983) do
                                            v:Destroy();
                                        end;
                                    end);

                                    return;
                                end;

                                v1001 = os.clock();

                                if not (v995 or (v982.Speed <= 0.05 or v982.Speed >= 0.5)) then
                                    u992 = u992 + (v1001 - v998);
                                end;

                                if v982.IsPlaying then
                                    v1002 = v982;
                                    v1003 = 3;
                                    continue;
                                end;

                                local v1073 = not v995 and u981("90699577252991");
                                local v1074 = not v995 and (u981("102333041128068") or v1073);
                                v1002 = not v995 and (u981("113882774489566") or v1074);

                                if v1002 then
                                    v995 = true;
                                    v996 = nil;
                                    u989();
                                    u985 = v1002;
                                    u987 = v1002 == v1073 and 1.1667 or (v1002 == v1074 and 1.2 or 1.13);
                                    task.spawn(v1000, v1002, u987);

                                    if u993 == "on" then
                                        u993 = "done";

                                        if u990 then
                                            u990.bind:Destroy();
                                            task.delay(1, u990.model.Destroy, u990.model);
                                            u990 = nil;
                                        end;
                                    end;

                                    v1003 = 3;
                                    continue;
                                end;

                                v996 = v996 or os.clock();

                                if v995 or os.clock() - v996 > 0.2 then
                                    v1003 = 3;
                                    continue;
                                end;

                                task.wait();
                                v1002 = v982;
                                v1003 = 2;
                                continue;
                            elseif v1003 == 2 then
                                v1003 = -1;
                                v998 = v1001;
                                v982 = v1002;
                                v1003 = 1;
                                continue;
                            elseif v1003 == 3 then
                                v1003 = -1;
                                local TimePosition = v1002.TimePosition;

                                if not v995 then
                                    v997(TimePosition);
                                end;

                                for _, v in ipairs(v994) do
                                    if not v.Done and v[1] - 0.001 <= TimePosition then
                                        v.Done = true;
                                        v[2]();
                                    end;
                                end;

                                local v1075 = not v995;

                                if v1075 then
                                    if v1002.Speed > 0.05 and (v1002.Speed < 0.5 and TimePosition >= 0.34) then
                                        v1075 = TimePosition < 0.9;
                                    else
                                        v1075 = false;
                                    end;
                                end;

                                v999(TimePosition, v1075);
                                task.wait();
                                v1003 = 2;
                                continue;
                            else
                                break;
                            end;
                        end;
                    end);

                    return CONTINUE;
                end;

                local Skull = u869.Skull;
                local Head = Skull:FindFirstChild("Head");
                local HomerunHoldFX2 = game.ReplicatedStorage.Resources:FindFirstChild("HomerunHoldFX");

                if not (Head and (HomerunHoldFX2 and (HomerunHoldFX2:FindFirstChild("Skull") and HomerunHoldFX2:FindFirstChild("SkullCracked")))) then
                    return CONTINUE;
                end;

                local u1076 = {};
                local u1077 = {};

                for _, v in ipairs({ "Skull", "SkullCracked" }) do
                    local v1078 = HomerunHoldFX2[v]:Clone();
                    local v1079 = v;

                    for _, descendant in ipairs(v1078:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.Anchored = false;
                            descendant.CanCollide = false;
                            descendant.CanQuery = false;
                            descendant.CanTouch = false;
                            descendant.Massless = true;
                        end;
                    end;

                    local Weld = Instance.new("Weld");
                    Weld.Part0 = v1078.PrimaryPart;
                    Weld.Part1 = Head;
                    Weld.Parent = v1078.PrimaryPart;
                    local Highlight = Instance.new("Highlight");
                    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                    Highlight.FillColor = Color3.new(1, 1, 1);
                    Highlight.FillTransparency = 0.9;
                    Highlight.OutlineColor = Color3.new(1, 1, 1);
                    Highlight.OutlineTransparency = 1;
                    Highlight.Enabled = v1079 == "Skull";
                    Highlight.Parent = v1078;

                    if v1079 == "SkullCracked" then
                        v1078.PrimaryPart.Transparency = 1;

                        for _, descendant in ipairs(v1078:GetDescendants()) do
                            if descendant:IsA("Decal") then
                                descendant.Transparency = 1;
                            end;
                        end;
                    end;

                    v1078.Parent = Thrown;
                    u1076[v1079] = v1078;
                end;

                local function v1083(p1080, p1081) -- Line: 6682
                    -- upvalues: ts (ref), u1077 (copy)
                    local v1082 = ts:Create(p1080, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                        Transparency = p1081
                    });
                    table.insert(u1077, { p1080, p1080.Transparency, v1082 });
                    v1082:Play();
                end;

                for _, child in ipairs(Skull:GetChildren()) do
                    local v1084 = child:IsA("Accessory") and child.AccessoryType;

                    if v1084 == Enum.AccessoryType.Face or (v1084 == Enum.AccessoryType.Hair or v1084 == Enum.AccessoryType.Hat) then
                        local Handle = child:FindFirstChild("Handle");

                        if Handle and Handle:IsA("BasePart") then
                            v1083(Handle, (math.max(Handle.Transparency, 0.8)));
                        end;
                    end;
                end;

                v1083(Head, (math.max(Head.Transparency, 0.8)));

                for _, child in ipairs(Head:GetChildren()) do
                    if child:IsA("Decal") then
                        v1083(child, 1);
                    end;
                end;

                local v1085 = tonumber(u869.Freeze) or 0.27;
                local math_clamp_ret = math.clamp(v1085, 0.1, 1);

                if Char == plr.Character then
                    local Accessory = Instance.new("Accessory");
                    Accessory.Name = "NoRotate";
                    Accessory.Parent = Char;
                    game:GetService("Debris"):AddItem(Accessory, 4);
                    local UserGameSettings = UserSettings():GetService("UserGameSettings");
                    local os_clock_ret = os.clock();
                    local u1086 = nil;
                    local u1087 = nil;
                    local u1088 = nil;
                    local u1089 = 0;
                    local u1090 = nil;
                    u1090 = game:GetService("RunService").RenderStepped:Connect(function(p1091) -- Line: 6713
                        -- upvalues: Accessory (copy), u979 (copy), Char (copy), u1086 (ref), u1090 (ref), os_clock_ret (copy), u1087 (ref), u1088 (ref), UserGameSettings (copy), u977 (copy), u1089 (ref)
                        local v1092 = false;
                        local v1093 = not (Accessory.Parent and u979.Parent);

                        for _, child in ipairs(Char:GetChildren()) do
                            if child.Name == "NoRotate" and child ~= Accessory then
                                v1092 = true;
                            elseif child.Name == "Ragdoll" or child.Name == "RootAnchor" then
                                v1093 = true;
                            end;
                        end;

                        if v1093 or u1086 and v1092 then
                            u1090:Disconnect();
                            Accessory:Destroy();

                            return;
                        end;

                        if not u1086 then
                            if v1092 or os.clock() - os_clock_ret < 0.1 then
                                return;
                            end;

                            u1086 = os.clock();
                            local _, v1094 = u979.CFrame:ToOrientation();
                            u1087 = v1094;
                            u1088 = v1094;
                        end;

                        if UserGameSettings.RotationType == Enum.RotationType.CameraRelative then
                            local _, v1095 = workspace.CurrentCamera.CFrame:ToOrientation();
                            u1088 = v1095;
                        elseif u977.MoveDirection.Magnitude > 0.1 then
                            u1088 = math.atan2(-u977.MoveDirection.X, -u977.MoveDirection.Z);
                        end;

                        local v1096 = os.clock() - u1086;
                        local v1097 = math.max(v1096 - 0.35, 0) * 60 + 12;
                        local v1098 = (u1087 - u1088 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
                        local v1099 = (u1089 + v1097 * v1098) * p1091;
                        local math_exp_ret = math.exp(-v1097 * p1091);
                        u1089 = (u1089 - v1097 * v1099) * math_exp_ret;
                        local v1100 = (v1098 + v1099) * math_exp_ret;
                        u1087 = u1088 + v1100;
                        u979.CFrame = CFrame.new(u979.Position) * CFrame.Angles(0, u1087, 0);

                        if v1096 > 1 or v1096 > 0.3 and math.abs(v1100) < 0.02 then
                            u1090:Disconnect();
                            Accessory:Destroy();
                        end;
                    end);
                end;

                task.spawn(function() -- Line: 6756
                    -- upvalues: u981 (copy), math_clamp_ret (copy), Skull (copy), Head (copy), u1076 (copy), u1077 (copy)
                    local os_clock_ret = os.clock();
                    local v1101 = nil;

                    while not v1101 and os.clock() - os_clock_ret < 0.4 do
                        v1101 = u981("90699577252991") or u981("102333041128068");

                        if not v1101 then
                            task.wait();
                        end;
                    end;

                    local v1102 = v1101 and string.find(v1101.Animation.AnimationId, "90699577252991", 1, true) and 1.1667 or 1.2;
                    local v1103 = false;

                    while v1101 and (v1101.IsPlaying and (v1101.TimePosition < v1102 and (os.clock() - os_clock_ret < math_clamp_ret + 0.5 and (Skull.Parent and Head.Parent)))) do
                        if not v1103 and os.clock() - os_clock_ret >= math_clamp_ret / 2 then
                            u1076.Skull.PrimaryPart.Transparency = 1;
                            u1076.SkullCracked.PrimaryPart.Transparency = 0;
                            v1103 = true;

                            for i, v in pairs(u1076) do
                                local v1104 = v:FindFirstChildOfClass("Highlight");

                                if v1104 then
                                    v1104.Enabled = i == "SkullCracked";
                                end;
                            end;

                            for _, descendant in ipairs(u1076.SkullCracked:GetDescendants()) do
                                if descendant:IsA("Decal") then
                                    descendant.Transparency = 0;
                                    task.delay(0.15, function() -- Line: 6781
                                        -- upvalues: descendant (copy)
                                        descendant.Color3 = Color3.new(0, 0, 0);
                                    end);
                                end;
                            end;
                        end;

                        task.wait();
                    end;

                    for _, v in ipairs(u1077) do
                        v[3]:Cancel();

                        if v[1].Parent then
                            v[1].Transparency = v[2];
                        end;
                    end;

                    for _, v in pairs(u1076) do
                        v:Destroy();
                    end;
                end);

                return CONTINUE;
            end;
        end;

        function v836.HeadBashSound(u1105, p1106, p1107, p1108) -- Line: 7242
            -- upvalues: plr (copy), ts (copy), CONTINUE (copy)
            local Char = u1105.Char;
            local u1109;

            if Char then
                u1109 = Char:FindFirstChildOfClass("Humanoid");
            else
                u1109 = Char;
            end;

            if u1109 then
                u1109 = u1109:FindFirstChildOfClass("Animator");
            end;

            if Char then
                Char = Char:FindFirstChild("Head");
            end;

            if u1109 and Char then
                task.spawn(function() -- Line: 7252
                    -- upvalues: Char (copy), u1109 (copy), plr (ref), u1105 (copy), ts (ref)
                    local function v1112(p1110, p1111) -- Line: 7253
                        -- upvalues: Char (ref), u1109 (ref)
                        local os_clock_ret = os.clock();

                        while Char:IsDescendantOf(workspace) and os.clock() - os_clock_ret < p1111 do
                            for _, v in ipairs(u1109:GetPlayingAnimationTracks()) do
                                if v.IsPlaying and (v.Animation and string.find(v.Animation.AnimationId, p1110, 1, true)) then
                                    return v;
                                end;
                            end;

                            task.wait();
                        end;
                    end;

                    local v1113 = v1112("105063842252951", 1);

                    if not v1113 then
                        return;
                    end;

                    local HeadBashSound = Char:FindFirstChild("HeadBashSound");

                    if HeadBashSound then
                        HeadBashSound:Destroy();
                    end;

                    if not (game:GetService("UserInputService").GamepadEnabled or game:GetService("GuiService"):IsTenFootInterface()) then
                        plr:GetAttribute("S_HideBlood");
                    end;

                    local shared_sfx_ret = shared.sfx({
                        SoundId = "rbxassetid://96552515537394",
                        Name = "HeadBashSound",
                        Volume = 3,
                        Parent = Char
                    });
                    shared_sfx_ret:Play();
                    shared_sfx_ret.TimePosition = v1113.TimePosition;
                    local os_clock_ret = os.clock();
                    local TimePosition = v1113.TimePosition;
                    local v1114 = { {
                            At = 2.42,
                            SoundId = "rbxassetid://114443342138310",
                            Volume = 4,
                            Floor = true
                        } };

                    while shared_sfx_ret.Parent and v1113.IsPlaying do
                        local TimePosition2 = shared_sfx_ret.TimePosition;

                        for _, v in ipairs(v1114) do
                            if not (v.Done or (TimePosition >= v.At or v.At > TimePosition2)) then
                                v.Done = true;
                                local RaycastParams_new_ret = RaycastParams.new();
                                RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };

                                if not v.Floor or workspace:Raycast(Char.Position, Vector3.new(0, -8.5, 0), RaycastParams_new_ret) then
                                    shared.sfx({
                                        SoundId = v.SoundId,
                                        Volume = v.Volume,
                                        Parent = Char
                                    }):Play();
                                end;
                            end;
                        end;

                        shared_sfx_ret.Volume = math.clamp((TimePosition2 - 2.36) / 0.05, 0, 1) * 3 * math.clamp((2.88 - TimePosition2) / 0.13, 0, 1) + 3;

                        if u1105.Full and (TimePosition2 > 0.5 and TimePosition2 < 2.3) then
                            shared_sfx_ret.Volume = 0;
                        end;

                        if os.clock() - os_clock_ret > 0.3 and math.abs(v1113.TimePosition - shared_sfx_ret.TimePosition) > 0.15 then
                            os_clock_ret = os.clock();
                            shared_sfx_ret.TimePosition = math.max(v1113.TimePosition - 0.09, 0);
                        end;

                        task.wait();
                        TimePosition = TimePosition2;
                    end;

                    if not shared_sfx_ret.Parent then
                        return;
                    end;

                    if shared_sfx_ret.TimePosition > 4.5 then
                        shared_sfx_ret.Volume = 3;
                        shared_sfx_ret.Ended:Once(function() -- Line: 7320
                            -- upvalues: shared_sfx_ret (copy)
                            shared_sfx_ret:Destroy();
                        end);
                        task.delay(math.max(shared_sfx_ret.TimeLength - shared_sfx_ret.TimePosition, 0) + 0.5, function() -- Line: 7323
                            -- upvalues: shared_sfx_ret (copy)
                            if shared_sfx_ret.Parent then
                                shared_sfx_ret:Destroy();
                            end;
                        end);

                        return;
                    end;

                    local v1115 = shared_sfx_ret.TimePosition < 2.9;
                    local v1116 = 0;
                    local u1117 = 99;

                    for _, v in ipairs({ 0.7167, 1.2333, 1.6, 1.9167, 2.1667, 2.5667 }) do
                        if v1113.TimePosition < v - 0.06 then
                            u1117 = v;
                            break;
                        end;

                        v1116 = v + 0.14;
                    end;

                    task.delay(math.clamp(v1116 - shared_sfx_ret.TimePosition, 0, 0.35), function() -- Line: 7340
                        -- upvalues: u1117 (ref), shared_sfx_ret (copy), ts (ref)
                        local math_clamp_ret = math.clamp(u1117 - 0.03 - shared_sfx_ret.TimePosition, 0.03, 0.2);
                        ts:Create(shared_sfx_ret, TweenInfo.new(math_clamp_ret), {
                            Volume = 0
                        }):Play();
                        task.delay(math_clamp_ret, shared_sfx_ret.Destroy, shared_sfx_ret);
                    end);

                    if not v1115 then
                        return;
                    end;

                    local v1118 = v1112("118228672048456", 0.5);
                    local v1119 = nil;
                    local v1120 = nil;

                    while v1118 and (v1118.IsPlaying and Char.Parent) do
                        if not v1119 and v1118.TimePosition >= 0.35 then
                            v1119 = shared.sfx({
                                SoundId = "rbxassetid://72738868011872",
                                Volume = 3,
                                Parent = Char
                            });
                            v1119:Play();
                        end;

                        if not v1120 and v1118.TimePosition >= 1.18 then
                            v1120 = shared.sfx({
                                SoundId = "rbxassetid://96236802223314",
                                Volume = 3,
                                Parent = Char
                            });
                            v1120:Play();
                            v1120.TimePosition = 3.85;
                        end;

                        task.wait();
                    end;

                    if v1120 and v1118.TimePosition < 1.7 then
                        ts:Create(v1120, TweenInfo.new(0.2), {
                            Volume = 0
                        }):Play();
                        task.delay(0.2, v1120.Destroy, v1120);
                    end;
                end);

                return CONTINUE;
            end;
        end;

        function v836.HeadBashGround(u1121, p1122, p1123, p1124) -- Line: 7380
            -- upvalues: plr (copy), ts (copy), smartEmit (copy), ray (copy), CONTINUE (copy)
            local v1125 = u1121.Char and u1121.Char.PrimaryPart;

            if v1125 then
                if u1121.Char == plr.Character then
                    local HeadBashBlur = workspace.CurrentCamera:FindFirstChild("HeadBashBlur");

                    if HeadBashBlur then
                        HeadBashBlur:Destroy();
                    end;

                    local BlurEffect = Instance.new("BlurEffect");
                    BlurEffect.Name = "HeadBashBlur";
                    BlurEffect.Size = 0;
                    BlurEffect.Parent = workspace.CurrentCamera;
                    ts:Create(BlurEffect, TweenInfo.new(0.05, Enum.EasingStyle.Linear), {
                        Size = 4
                    }):Play();
                    task.delay(0.07, function() -- Line: 7396
                        -- upvalues: ts (ref), BlurEffect (copy)
                        ts:Create(BlurEffect, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = 0
                        }):Play();
                    end);
                    task.delay(0.5, BlurEffect.Destroy, BlurEffect);
                end;

                local function v1131(p1126, p1127, p1128, p1129) -- Line: 7402
                    -- upvalues: u1121 (copy), smartEmit (ref)
                    local v1130 = game.ReplicatedStorage.Resources[p1126]:Clone();
                    v1130.CFrame = p1127;
                    v1130.Parent = workspace.Thrown;

                    for _, descendant in ipairs(v1130:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            if p1129 and (not p1128 or p1128[descendant.Name]) then
                                descendant.Color = p1129;
                                descendant.LightInfluence = 1;
                            end;

                            shared.resizeparticle(descendant, u1121.Scale);
                            shared.resizeparticle(descendant, u1121.Scale, "Speed");
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    task.delay(3, v1130.Destroy, v1130);
                end;

                local v1132, v1133, _, v1134 = ray({
                    dir = Vector3.new(0, -7, 0),
                    orig = v1125.Position
                });
                local v1135;

                if v1132 then
                    local v1136 = v1132 == workspace.Terrain and Color3.fromRGB(227, 206, 157) or (v1132:GetAttribute("CraterColor") or v1132.Color);
                    v1135 = ColorSequence.new(v1136:Lerp(Color3.new(1, 1, 1), 0.2));
                    v1131("HeadBashGround", CFrame.new(v1133 + v1134 * 0.15) * CFrame.fromRotationBetweenVectors(Vector3.new(0, 1, 0), v1134), nil, v1135);
                else
                    v1135 = nil;
                end;

                local Head = u1121.Char:FindFirstChild("Head");

                if Head then
                    v1131("HeadBashHit", CFrame.new(Head.Position + v1125.CFrame.LookVector * 0.5) * v1125.CFrame.Rotation, {
                        Smoke = true
                    }, v1135);
                end;

                return CONTINUE;
            end;
        end;

        local u1137 = {};
        local u1140 = {
            kit = function() -- Line: 7442, Name: kit
                return game.ReplicatedStorage.Resources:FindFirstChild("DeathBlowThrowFX");
            end,

            call = function(u1138, u1139) -- Line: 7446, Name: call
                local success, result = pcall(function() -- Line: 7447
                    -- upvalues: u1138 (copy), u1139 (copy)
                    return require(game.ReplicatedStorage.Resources.Zombie.CutThroughFX.VoidEmitter)[u1138](u1139);
                end);

                if success then
                    return result;
                end;

                warn("Death Blow Throw effect failed:", result);
            end
        };

        function u1140.play(p1141, p1142, p1143, p1144, p1145) -- Line: 7456
            -- upvalues: u1140 (copy)
            local v1146 = u1140.kit();

            if v1146 then
                v1146 = v1146:FindFirstChild(p1141);
            end;

            if not v1146 or p1144 < (workspace.CurrentCamera.CFrame.Position - p1142.Position).Magnitude then
                return;
            end;

            local v1147 = v1146:Clone();
            task.delay(p1143, v1147.Destroy, v1147);
            v1147:PivotTo(p1142);

            if p1145 then
                p1145(v1147);
            end;

            v1147.Parent = workspace.Thrown;
            u1140.call("emit", v1147);
        end;

        function u1140.windup(p1148) -- Line: 7472
            -- upvalues: u1140 (copy)
            local Char = p1148.Char;
            local Bind = p1148.Bind;
            local v1149 = u1140.kit();
            local v1150;

            if Char then
                v1150 = Char.PrimaryPart;
            else
                v1150 = Char;
            end;

            if not (v1149 and (v1150 and Bind)) then
                return;
            end;

            local os_clock_ret = os.clock();
            local v1151 = { 0.6166666666666667, 0.8833333333333333, 1.1833333333333333 };
            local v1152 = 1;
            local v1153 = nil;

            while v1151[v1152] and (Bind.Parent and (v1150.Parent and os.clock() - os_clock_ret < 6)) do
                if v1153 then
                    if v1153.TimePosition >= v1151[v1152] then
                        local v1154 = Char:FindFirstChild("#BATWEAPON");

                        if v1154 then
                            v1154 = v1154:FindFirstChild("Head");
                        end;

                        if v1152 == 3 then
                            u1140.play("Pre", CFrame.lookAlong(v1150.Position, v1150.CFrame.LookVector * Vector3.new(1, 0, 1)), 2, 450);
                        elseif v1154 then
                            local v1155 = v1149.Glint[v1152 == 1 and "First" or "Second"]:Clone();
                            task.delay(0.6, v1155.Destroy, v1155);
                            v1155.Parent = v1154;
                            u1140.call("emit", v1155);
                        end;

                        v1152 = v1152 + 1;
                    end;
                else
                    for _, v in ipairs(Char.Humanoid.Animator:GetPlayingAnimationTracks()) do
                        if v.Animation and v.Animation.AnimationId:match("%d+$") == tostring(p1148.Windup) then
                            v1153 = v;
                        end;
                    end;
                end;

                game:GetService("RunService").RenderStepped:Wait();
            end;
        end;

        function v836.BatThrow(u1156, p1157, p1158, p1159) -- Line: 7505
            -- upvalues: u1140 (copy), u1137 (copy), Shared (copy), plr (copy), rnum (copy), ts (copy), CONTINUE (copy)
            if u1156.Windup then
                return u1140.windup(u1156);
            end;

            if u1156.Meet then
                if u1137[u1156.Key] then
                    u1137[u1156.Key].meet = {
                        dist = u1156.Meet,
                        at = os.clock() + (tonumber(u1156.In) or 0)
                    };
                end;

                return;
            end;

            if u1156.Slow then
                if u1137[u1156.Key] then
                    u1137[u1156.Key].slow = u1156.Slow;
                end;

                return;
            end;

            if u1156.Caught then
                if u1137[u1156.Key] then
                    u1137[u1156.Key].caught = u1156.Caught;
                end;

                return;
            end;

            if u1156.Hit then
                local v1160 = u1137[u1156.Key];

                if v1160 and (u1156.Hit.PrimaryPart and u1156.Anchor) then
                    table.insert(v1160, {
                        root = u1156.Hit.PrimaryPart,
                        anchor = u1156.Anchor,
                        from = u1156.Hit.PrimaryPart.CFrame
                    });

                    return;
                end;

                if v1160 and u1156.Hit.PrimaryPart then
                    table.insert(v1160.marks, u1156.Hit.PrimaryPart.Position);
                end;

                return;
            end;

            local Char = u1156.Char;
            local Bat = u1156.Bat;

            if not Bat then
                if Char then
                    Bat = Char:FindFirstChild("#BATWEAPON");
                else
                    Bat = Char;
                end;
            end;

            local v1161;

            if Bat then
                v1161 = Bat:FindFirstChild("Main");
            else
                v1161 = Bat;
            end;

            if not v1161 then
                return;
            end;

            local Path = u1156.Path;
            local Dir = u1156.Dir;
            local Speed = u1156.Speed;
            local v1162 = 0;

            for i = 2, #Path do
                v1162 = v1162 + (Path[i] - Path[i - 1]).Magnitude;
                local _ = i;
            end;

            local v1163 = Bat:Clone();

            local function v1165(p1164) -- Line: 7554
                -- upvalues: Path (copy)
                for i = 2, #Path do
                    local Magnitude = (Path[i] - Path[i - 1]).Magnitude;

                    if p1164 <= Magnitude then
                        return Path[i - 1]:Lerp(Path[i], Magnitude > 0 and p1164 / Magnitude or 1);
                    end;

                    p1164 = p1164 - Magnitude;
                    local _ = i;
                end;

                return Path[#Path];
            end;

            for _, v in ipairs(v1163:GetTags()) do
                v1163:RemoveTag(v);
            end;

            v1163.Name = "ThrownBat";
            local Main = v1163.Main;

            for _, descendant in ipairs(v1163:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = descendant == Main;
                    descendant.CanCollide = false;
                    descendant.CanQuery = false;
                    descendant.CanTouch = false;
                    descendant.Massless = true;
                    descendant.LocalTransparencyModifier = 0;
                elseif descendant:IsA("Trail") or descendant:IsA("Sound") then
                    descendant:Destroy();
                end;
            end;

            local CFrame2 = v1161.CFrame;
            Main.CFrame = CFrame2;
            local v1166 = u1140.kit();
            local v1167 = Path[1] - Vector3.new(0, 1, 0);
            local u1168 = {};
            local u1169 = nil;
            local u1170 = nil;
            local v1171, u1172;

            if v1166 then
                local v1173 = v1166.Fly:Clone();

                for _, child in ipairs(v1173:GetChildren()) do
                    child.Parent = Main;
                end;

                v1173:Destroy();
                v1171 = v1166.Smoke:Clone();
                task.delay(30, v1171.Destroy, v1171);
                v1171.CFrame = CFrame.new(Main.wow.WorldPosition) * CFrame.lookAlong(Vector3.new(0, 0, 0), Dir) * v1171.CFrame.Rotation;
                v1171.Parent = workspace.Thrown;
                u1172 = v1166.Floow:Clone();
                task.delay(30, u1172.Destroy, u1172);
                u1172:PivotTo(CFrame.lookAlong(v1167, Dir));
                u1172.Floow.Start["Position Attach"].AttachTo.Value = Main.Wind.Wind;
                u1172.Parent = workspace.Thrown;

                for _, v in ipairs({ Main.Wind, Dir.Y < 0.3 and v1171 and v1171 or nil }) do
                    for _, descendant in ipairs(v:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            table.insert(u1168, descendant);
                            shared.vfxrate(descendant);
                        end;
                    end;
                end;
            else
                u1172 = nil;
                v1171 = nil;
            end;

            local function v1175(p1174) -- Line: 7614
                -- upvalues: u1170 (ref), u1172 (ref), u1168 (copy), u1169 (ref), u1140 (ref)
                if p1174 == u1170 or not u1172 then
                    return;
                end;

                u1170 = p1174;

                for _, v in ipairs(u1168) do
                    v.Enabled = p1174;
                end;

                if u1169 and u1169.Clear then
                    u1169.Clear();
                end;

                if p1174 then
                    p1174 = u1140.call("emit", u1172);
                end;

                u1169 = p1174;
            end;

            v1163.Parent = workspace.Thrown;

            for _, v in ipairs(u1168) do
                Shared.smartEmit(v, v:GetAttribute("EmitCount"));
            end;

            local u1176 = {};

            for _, descendant in ipairs(Bat:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and descendant.Enabled then
                    u1176[descendant] = true;
                    descendant.Enabled = false;
                end;
            end;

            local u1177 = true;

            local function u1179(p1178) -- Line: 7640
                -- upvalues: Bat (copy)
                for _, descendant in ipairs(Bat:GetDescendants()) do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        descendant.LocalTransparencyModifier = p1178;
                    end;
                end;
            end;

            local function _() -- Line: 7647
                -- upvalues: u1177 (ref), u1179 (copy), u1176 (copy)
                if not u1177 then
                    return;
                end;

                u1177 = false;
                u1179(0);

                for i in pairs(u1176) do
                    i.Enabled = true;
                end;
            end;

            local v1181 = Char.ChildAdded:Connect(function(p1180) -- Line: 7657
                -- upvalues: u1177 (ref), u1179 (copy), u1176 (copy)
                if p1180.Name == "GrabWeapon" then
                    if not u1177 then
                        return;
                    end;

                    u1177 = false;
                    u1179(0);

                    for i in pairs(u1176) do
                        i.Enabled = true;
                    end;
                end;
            end);
            local u1182 = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace.Terrain, workspace.Built };
            u1140.play("Throw", CFrame.lookAlong(v1167, Dir), 3, 450);
            local v1183 = Dir * Vector3.new(1, 0, 1);

            if v1183.Magnitude > 0.05 and workspace:Raycast(Path[1], Vector3.new(0, -10, 0), RaycastParams_new_ret) then
                local u1184 = Shared.takeLooseRocks(u1182 and 4 or 10, v1167, 1.4, Char == plr.Character);
                u1140.play("Rocks", CFrame.lookAlong(v1167, v1183), 4, 450, function(p1185) -- Line: 7671
                    -- upvalues: u1184 (copy)
                    for _, descendant in ipairs(p1185:GetDescendants()) do
                        if descendant.Name == "FilterScene" then
                            descendant.Value = workspace.Live;
                        elseif descendant:HasTag("RockBurst") then
                            descendant:SetAttribute("EmitCount", u1184);
                        end;
                    end;
                end);
            end;

            local u1186 = Dir:Cross(Vector3.new(0, 1, 0));
            local u1187 = 0;
            local u1188 = 0;

            local function u1194(p1189, p1190, p1191) -- Line: 7683
                -- upvalues: rnum (ref)
                local Part = Instance.new("Part");
                Part.Name = "SmallDebris";
                local v1192 = rnum(0.7, 1.2);
                local v1193 = rnum(0.7, 1.2);
                Part.Size = Vector3.new(v1192, v1193, rnum(0.7, 1.2)) * p1189;
                Part.Color = p1191;
                Part.Material = p1190.Material;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = false;
                Part.CollisionGroup = "nocol";
                Part:SetAttribute("CanGoThroughCamera", true);

                return Part;
            end;

            local function _(u1195, p1196) -- Line: 7697
                -- upvalues: ts (ref)
                task.delay(p1196, function() -- Line: 7698
                    -- upvalues: ts (ref), u1195 (copy)
                    ts:Create(u1195, TweenInfo.new(0.5), {
                        Size = Vector3.new(0, 0, 0),
                        Transparency = 1
                    }):Play();
                    task.delay(0.5, u1195.Destroy, u1195);
                end);
            end;

            local function u1200(p1197, p1198) -- Line: 7703
                -- upvalues: u1187 (ref), Shared (ref), Dir (copy), u1186 (copy), rnum (ref)
                if p1197.Name ~= "Stadium" or (p1197:GetAttribute("FakeStadium") or (p1197:GetAttribute("Broken") or u1187 >= 100)) then
                    return;
                end;

                u1187 = u1187 + 1;
                Shared.repfire({
                    Effect = "Break Model",
                    Silent = true,
                    Stadium = p1197,
                    Push = Dir * 10,
                    Sides = {
                        Speed = 40,
                        At = p1198,
                        Along = u1186
                    }
                });

                if u1187 % 3 == 1 then
                    local v1199 = u1187 == 1 and ({ 12396291040, 12396291342, 12396291693 } or { 12396291437, 12396291124, 12396291220, 12396291503, 12396291580 }) or { 12396291437, 12396291124, 12396291220, 12396291503, 12396291580 };
                    shared.sfx({
                        SoundId = "rbxassetid://" .. v1199[math.random(#v1199)],
                        Volume = u1187 == 1 and 6 or 4,
                        CFrame = p1197.CFrame,
                        PlaybackSpeed = rnum(0.8, 1.2)
                    }):Play();
                end;
            end;

            local function v1213(p1201) -- Line: 7725
                -- upvalues: u1188 (ref), RaycastParams_new_ret (copy), u1200 (copy), u1182 (copy), u1194 (copy), rnum (ref), u1186 (copy), ts (ref), Dir (copy)
                u1188 = u1188 + 1;
                local v1202 = workspace:Raycast(p1201, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                if not v1202 then
                    return;
                end;

                u1200(v1202.Instance, p1201);

                if (workspace.CurrentCamera.CFrame.Position - v1202.Position).Magnitude > 300 or u1182 and u1188 % 3 > 0 then
                    return;
                end;

                local Instance2 = v1202.Instance;
                local v1203 = Instance2 == workspace.Terrain and workspace.Terrain:GetMaterialColor(v1202.Material) or (Instance2:GetAttribute("CraterColor") or Instance2.Color);
                local v1204 = u1188 % 2 * 2 - 1;
                local u1205 = u1194(rnum(0.6, 1.1), v1202, v1203);
                u1205.Anchored = true;
                u1205.CFrame = CFrame.new(v1202.Position + u1186 * v1204 * rnum(0.9, 2)) * CFrame.Angles(rnum(0, 6), rnum(0, 6), rnum(0, 6));
                u1205.Parent = workspace.Thrown;
                local v1206 = rnum(2.5, 4);
                task.delay(v1206, function() -- Line: 7698
                    -- upvalues: ts (ref), u1205 (copy)
                    ts:Create(u1205, TweenInfo.new(0.5), {
                        Size = Vector3.new(0, 0, 0),
                        Transparency = 1
                    }):Play();
                    task.delay(0.5, u1205.Destroy, u1205);
                end);
                local u1207 = u1194(rnum(0.35, 0.75), v1202, v1203);
                u1207.CanCollide = true;
                u1207.CFrame = CFrame.new(v1202.Position + Vector3.new(0, 0.5, 0)) * CFrame.Angles(rnum(0, 6), rnum(0, 6), rnum(0, 6));
                u1207.Parent = workspace.Thrown;
                local v1208 = u1186 * -v1204 * rnum(3, 11);
                local v1209 = rnum(24, 40);
                u1207.AssemblyLinearVelocity = v1208 + Vector3.new(0, v1209, 0) + Dir * rnum(6, 16);
                local v1210 = rnum(-15, 15);
                local v1211 = rnum(-15, 15);
                u1207.AssemblyAngularVelocity = Vector3.new(v1210, v1211, rnum(-15, 15));
                local v1212 = rnum(1.2, 1.8);
                task.delay(v1212, function() -- Line: 7698
                    -- upvalues: ts (ref), u1207 (copy)
                    ts:Create(u1207, TweenInfo.new(0.5), {
                        Size = Vector3.new(0, 0, 0),
                        Transparency = 1
                    }):Play();
                    task.delay(0.5, u1207.Destroy, u1207);
                end);
            end;

            local v1214 = CFrame.lookAlong(Vector3.new(0, 0, 0), Dir) * CFrame.Angles(-1.5707963267948966, 0, 0);
            local os_clock_ret = os.clock();
            local v1215 = {
                marks = {}
            };
            u1137[u1156.Key] = v1215;
            local v1216 = os_clock_ret;
            local v1217 = nil;
            local v1218 = nil;
            local v1219 = 5;

            while true do
                if not v1163.Parent or v1215.caught then
                    u1137[u1156.Key] = nil;

                    if u1170 ~= false and u1172 then
                        u1170 = false;

                        for _, v in ipairs(u1168) do
                            v.Enabled = false;
                        end;

                        if u1169 and u1169.Clear then
                            u1169.Clear();
                        end;

                        u1169 = false;
                    end;

                    if u1172 then
                        u1172:Destroy();
                        task.delay(0.7, v1171.Destroy, v1171);
                    end;

                    v1163:Destroy();

                    while v1215.caught and (v1215.caught.Parent and u1177) do
                        u1179(1);
                        game:GetService("RunService").RenderStepped:Wait();
                    end;

                    v1181:Disconnect();

                    if u1177 then
                        u1177 = false;
                        u1179(0);

                        for i in pairs(u1176) do
                            i.Enabled = true;
                        end;
                    end;

                    return CONTINUE;
                end;

                local v1220 = os.clock() - os_clock_ret;
                local v1221;

                if v1215.meet and v1215.meet.at > os.clock() then
                    local v1222 = math.max(v1215.meet.dist - (v1216 - os_clock_ret) * Speed, 0) / (v1215.meet.at - os.clock());
                    v1221 = v1222 / Speed;
                    local v1223 = (os.clock() - v1216) * (1 - math.clamp(v1222 / Speed, 0.03, 1));
                    os_clock_ret = os_clock_ret + v1223;
                    v1220 = v1220 - v1223;
                else
                    v1221 = 1;
                end;

                if v1215.slow then
                    local v1224 = v1215.slow - (v1216 - os_clock_ret) * Speed;
                    v1217 = v1217 or v1224 > 5;

                    if v1217 then
                        local v1225 = math.max(v1224 - 5, 0) * 12 + 11 + math.max(-4 - v1224, 0) * 20;
                        v1221 = v1225 / Speed;
                        local v1226 = (os.clock() - v1216) * (1 - math.min(v1225 / Speed, 1));
                        os_clock_ret = os_clock_ret + v1226;
                        v1220 = v1220 - v1226;
                    end;
                end;

                v1216 = os.clock();

                if u1177 then
                    u1179(1);
                end;

                local v1227;

                if v1162 <= v1220 * Speed then
                    v1227 = true;
                else
                    v1227 = false;
                end;

                while v1219 <= math.min(v1220 * Speed, v1162) do
                    v1213(v1165(v1219));
                    v1219 = v1219 + 4;
                end;

                local v1228 = v1214 + v1165((math.min(v1220 * Speed, v1162)));

                if v1220 < 0.1 and not v1227 then
                    v1228 = (CFrame2 + Dir * v1220 * Speed):Lerp(v1228, v1220 / 0.1);
                elseif v1227 then
                    v1228 = v1228 - Dir * 0.3;
                end;

                Main.CFrame = v1228;

                if v1171 then
                    v1171.CFrame = v1171.CFrame.Rotation + Main.wow.WorldPosition;
                end;

                if v1227 and not v1218 then
                    v1218 = os.clock();

                    if u1156.Wall then
                        u1140.play("Wall", CFrame.lookAlong(Path[#Path], Dir), 5, 1500, function(p1229) -- Line: 7803
                            -- upvalues: u1156 (copy), Dir (copy), Path (copy), RaycastParams_new_ret (copy)
                            local v1230 = typeof(u1156.Wall) == "Vector3" and u1156.Wall.Magnitude > 0.1 and u1156.Wall.Unit or -Dir;
                            local v1231 = workspace:Raycast(Path[#Path] + v1230 * 3, v1230 * -8, RaycastParams_new_ret);

                            if not v1231 then
                                local RaycastParams_new_ret2 = RaycastParams.new();
                                RaycastParams_new_ret2.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
                                v1231 = workspace:Raycast(Path[#Path] + v1230 * 3, v1230 * -8, RaycastParams_new_ret2);

                                if v1231 and (v1231.Instance ~= workspace.Terrain and v1231.Instance.Transparency >= 1) then
                                    v1231 = nil;
                                end;
                            end;

                            if not v1231 then
                                return;
                            end;

                            local Instance2 = v1231.Instance;
                            local v1232 = Instance2 == workspace.Terrain and workspace.Terrain:GetMaterialColor(v1231.Material) or (Instance2:GetAttribute("CraterColor") or Instance2.Color);

                            for _, descendant in ipairs(p1229:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") and descendant.Texture:match("%d+$") == "7216851093" then
                                    descendant.Color = ColorSequence.new(v1232);
                                end;
                            end;
                        end);
                    end;
                end;

                local v1233;

                if v1221 > 0.5 then
                    v1233 = not v1218 or os.clock() - v1218 < 0.13333333333333333;
                else
                    v1233 = false;
                end;

                v1175(v1233);

                for i = #v1215.marks, 1, -1 do
                    local v1234;

                    if v1227 or (v1228.Position - v1215.marks[i]):Dot(Dir) >= -3 then
                        u1140.play("Hit", CFrame.lookAlong(table.remove(v1215.marks, i), Dir), 3, 450);
                        v1234 = i;
                    else
                        v1234 = i;
                    end;
                end;

                local v1235 = false;

                for i = #v1215, 1, -1 do
                    local v1236 = v1215[i];
                    local v1237;

                    if v1236.anchor.Parent and v1236.root.Parent then
                        local v1238 = v1165((math.min(v1220 * Speed, v1162))) + Dir * ((i - 1) * 1.05 + 3);
                        local v1239 = -Dir;

                        if u1156.Wall and (v1227 and not v1235) then
                            v1238 = Path[#Path] + Dir + u1156.Wall * 0.7;
                            v1239 = u1156.Wall;
                        elseif u1156.Wall then
                            local v1240 = (v1238 - Path[#Path]):Dot(Dir) - 0.3 + (#v1215 - i) * 1.05;
                            v1238 = v1238 - Dir * math.max(v1240, 0);
                        end;

                        v1235 = true;
                        local CFrame_lookAlong_ret = CFrame.lookAlong(v1238 + Vector3.new(0, 0.3, 0), v1239);

                        if not (v1236.began or not v1227 and (v1238 - v1236.from.Position):Dot(Dir) < 0) then
                            v1236.began = os.clock();
                            v1236.off = CFrame_lookAlong_ret:ToObjectSpace(v1236.from);
                            u1140.play("Hit", CFrame.lookAlong(v1236.from.Position, Dir), 3, 450);
                        end;

                        local root = v1236.root;
                        local v1241;

                        if v1236.began then
                            local off = v1236.off;
                            local CFrame_identity = CFrame.identity;
                            local v1242 = (os.clock() - v1236.began) / 0.08;
                            v1241 = CFrame_lookAlong_ret * off:Lerp(CFrame_identity, (math.min(v1242, 1))) or v1236.from;
                        else
                            v1241 = v1236.from;
                        end;

                        root.CFrame = v1241;
                        v1237 = i;
                    else
                        v1237 = i;
                    end;
                end;

                local v1243 = v1220 - v1162 / Speed;

                if v1243 > 4 or not v1235 and (u1156.Wall and 1 or 0) < v1243 then
                    break;
                end;

                game:GetService("RunService").RenderStepped:Wait();
            end;
        end;

        function v836.BatSwingMesh(p1244, p1245, p1246, p1247) -- Line: 7882
            -- upvalues: ts (copy), CONTINUE (copy)
            local Bat = p1244.Bat;
            local v1248 = game.ReplicatedStorage.Resources.SwingWind:Clone();
            game:GetService("Debris"):AddItem(v1248, 12);
            v1248.CFrame = Bat.Main.CFrame * CFrame.Angles(3.141592653589793, 0, 0);
            v1248.Parent = workspace.Thrown;
            local NumberValue = Instance.new("NumberValue");
            ts:Create(v1248.Mesh, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Scale = Vector3.new(0, 8, 0)
            }):Play();
            ts:Create(NumberValue, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Value = -2
            }):Play();
            game:GetService("Debris"):AddItem(v1248, 0.1);
            local v1249 = tick();

            repeat
                v1248.CFrame = Bat.Main.CFrame * CFrame.Angles(3.141592653589793, 0, 0) * CFrame.new(0, 0, NumberValue.value);
                game:GetService("RunService").RenderStepped:Wait();
            until not v1248.Parent or tick() - v1249 > 5;

            NumberValue:Destroy();

            return CONTINUE;
        end;

        function v836.BatSwingMesh2(p1250, p1251, p1252, p1253) -- Line: 7912
            -- upvalues: ray (copy), smartEmit (copy), ts (copy), CONTINUE (copy)
            local Char = p1250.Char;
            local Hit = p1250.Hit;
            local v1254 = game.ReplicatedStorage.Resources.FirstHit:Clone();
            game:GetService("Debris"):AddItem(v1254, 12);

            if Hit and Hit.Parent then
                local CFrame2 = Hit.Torso.CFrame;
                v1254:PivotTo(CFrame2);
                local v1255, v1256, _, v1257 = ray({
                    dir = Vector3.new(0, -15, 0),
                    orig = CFrame2.Position
                });

                if v1255 then
                    v1254.Ground.CFrame = CFrame.new(v1256, v1256 + v1257) * CFrame.Angles(-1.5707963267948966, 0, 0);
                else
                    v1254.Ground:Destroy();
                end;

                v1254.Parent = workspace.Thrown;

                for _, descendant in pairs(v1254:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                    end;
                end;

                game:GetService("Debris"):AddItem(v1254, 12);
            end;

            task.wait(0.8);
            task.spawn(function() -- Line: 7949
                -- upvalues: Char (copy), ts (ref)
                local v1258 = Char.Head:FindFirstChildOfClass("Decal");
                local v1259 = v1258:GetAttribute("HiddenTransparency") or v1258.Transparency;
                local u1260 = game.ReplicatedStorage.Resources.HeadEffect:Clone();
                u1260.Shadow.Transparency = 1;
                u1260.Parent = workspace.Thrown;
                local u1261 = tick();
                local u1262 = nil;
                u1262 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 7958
                    -- upvalues: u1261 (copy), Char (ref), u1262 (ref), u1260 (copy)
                    if tick() - u1261 > 15 or not (Char and Char:FindFirstChild("Head")) then
                        return u1262:Disconnect();
                    end;

                    u1260.CFrame = Char.Head.CFrame * CFrame.Angles(0, 3.141592653589793, 0);
                end);
                ts:Create(v1258, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Transparency = 1
                }):Play();
                ts:Create(u1260.Shadow, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Transparency = 0
                }):Play();
                task.delay(1.2, function() -- Line: 7968
                    -- upvalues: u1260 (copy)
                    for _, descendant in pairs(u1260:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;
                end);
                Char:SetAttribute("MetalDarkened", true);
                local v1263 = tick();

                repeat
                    wait();
                until not Char:GetAttribute("MetalDarkened") or tick() - v1263 > 15;

                for _, descendant in pairs(u1260:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                ts:Create(u1260.Shadow, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Transparency = 1
                }):Play();
                ts:Create(v1258, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Transparency = v1259
                }):Play();
                task.delay(1, function() -- Line: 7990
                    -- upvalues: u1262 (ref), u1260 (copy)
                    u1262:Disconnect();
                    u1260:Destroy();
                end);
            end);

            return CONTINUE;
        end;

        function v836.WeakestDummy(p1264, p1265, p1266, p1267) -- Line: 8001
            -- upvalues: plr (copy), Shared (copy), cutscenes (copy), lerp (copy), ts (copy), CONTINUE (copy)
            if p1264.Player == plr then
                local u1268 = 0;
                local u1269 = nil;
                local u1270 = 0;
                local u1271 = Shared.g_SPECIAL or require(cutscenes.Special);

                if not Shared.g_SPECIAL then
                    Shared.g_SPECIAL = u1271;
                end;

                local _ = workspace;
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local _ = p1264.Char;
                shared.SetCore(false, nil, true);
                shared.sfx({
                    SoundId = "rbxassetid://18440861190",
                    Volume = 2,
                    Parent = workspace
                }):Play();
                local u1272 = tick();
                local Character = plr.Character;
                local PrimaryPart = p1264.Dummy.PrimaryPart;
                u1269 = game:GetService("RunService").RenderStepped:Connect(function(p1273) -- Line: 8036
                    -- upvalues: u1268 (ref), u1271 (copy), Character (copy), workspace_CurrentCamera (copy), u1270 (ref), u1272 (copy), lerp (ref), PrimaryPart (copy), u1269 (ref), ts (ref)
                    local v1274 = p1273 * 60;
                    u1268 = u1268 + v1274;
                    local math_ceil_ret = math.ceil(u1268);
                    local v1275 = u1271[tonumber(math_ceil_ret)];

                    if Character.Parent then
                        if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                        end;

                        u1270 = u1270 + v1274;

                        if v1275 then
                            if tick() - u1272 > 1.8 then
                                workspace_CurrentCamera.FieldOfView = v1275.fov;
                            else
                                workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, v1275.fov, 0.25);
                            end;
                        end;

                        if v1275 then
                            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(PrimaryPart.CFrame * v1275.cframe, 0.5);
                        end;
                    else
                        u1269:Disconnect();
                        shared.SetCore(true, nil, true);
                        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                        ts:Create(workspace_CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                        }):Play();
                    end;
                end);

                return CONTINUE;
            end;

            shared.sfx({
                SoundId = "rbxassetid://18440861190",
                Volume = 2,
                Parent = p1264.Dummy.Torso
            }):Play();
        end;

        function v836.BatCamera(p1276, p1277, p1278, p1279) -- Line: 8078
            -- upvalues: Shared (copy), cutscenes (copy), plr (copy), lerp (copy), ts (copy), CONTINUE (copy)
            local u1280 = 0;
            local u1281 = nil;
            local u1282 = 0;
            local u1283 = Shared.g_DEATHBLOW or require(cutscenes["Death Blow"]);

            if not Shared.g_DEATHBLOW then
                Shared.g_DEATHBLOW = u1283;
            end;

            local Bind = p1276.Bind;
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local Char = p1276.Char;

            if plr.Character and table.find(p1276.Whitelist, plr.Character) then
                shared.SetCore(false, nil, true);
                local u1284 = tick();
                local Character = plr.Character;
                local u1285 = nil;
                u1281 = game:GetService("RunService").RenderStepped:Connect(function(p1286) -- Line: 8115
                    -- upvalues: u1280 (ref), u1283 (copy), Bind (copy), Character (copy), workspace_CurrentCamera (copy), u1282 (ref), u1284 (copy), lerp (ref), Char (copy), u1285 (ref), u1281 (ref), ts (ref)
                    local v1287 = p1286 * 60;
                    u1280 = u1280 + v1287;
                    local math_ceil_ret = math.ceil(u1280);
                    local v1288 = u1283[tonumber(math_ceil_ret)];

                    if v1288 and (Bind.Parent and Character.Parent) then
                        if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                        end;

                        u1282 = u1282 + v1287;

                        if v1288 then
                            if tick() - u1284 > 1.8 then
                                workspace_CurrentCamera.FieldOfView = v1288.fov;
                            else
                                workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, v1288.fov, 0.25);
                            end;
                        end;

                        if Char:FindFirstChild("NoRotate") then
                            local v1289 = Char.PrimaryPart.CFrame * v1288.cframe;
                            local v1290 = tick() - u1284 > 1.8 and 0.9 or 0.25;
                            local _, v1291 = require(game.ReplicatedStorage.Destruction).RidePart(Char.PrimaryPart.Position);

                            if v1291 then
                                u1285 = (u1285 or v1291:ToObjectSpace(workspace_CurrentCamera.CFrame)):Lerp(v1291:ToObjectSpace(v1289), v1290);
                                workspace_CurrentCamera.CFrame = v1291 * u1285;

                                return;
                            end;

                            u1285 = nil;
                            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(v1289, v1290);
                        end;
                    else
                        u1281:Disconnect();
                        shared.SetCore(true, nil, true);
                        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                        ts:Create(workspace_CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                        }):Play();
                    end;
                end);

                return CONTINUE;
            end;

            task.delay(2.84, function() -- Line: 8095
                -- upvalues: Bind (copy), Char (copy)
                if not Bind.Parent then
                    return;
                end;

                shared.sfx({
                    SoundId = "rbxassetid://15130494472",
                    Volume = 3.5,
                    Parent = Char.Torso
                }):Play();
            end);
        end;

        function v836.FinalBatSlam(p1292, p1293, p1294, p1295) -- Line: 8168
            -- upvalues: ray (copy), smartEmit (copy), ts (copy), plr (copy), Shared (copy), CONTINUE (copy)
            local Hit = p1292.Hit;
            local Bat = p1292.Bat;
            local u1296 = game.ReplicatedStorage.Resources.Slam:Clone();
            game:GetService("Debris"):AddItem(u1296, 12);
            u1296.Bat:PivotTo(Bat.Main.CFrame * CFrame.new(0, 1.5, 0) * CFrame.Angles(0, 0, 1.5707963267948966));
            local v1297, v1298, _, v1299 = ray({
                dir = Vector3.new(0, -15, 0),
                orig = p1292.Pos
            });

            if v1297 then
                u1296.Ground:PivotTo(CFrame.new(v1298, v1298 + v1299) * CFrame.Angles(-1.5707963267948966, 0, 0));
            elseif Hit then
                u1296.Ground:PivotTo(u1296.Ground.Root.CFrame - u1296.Ground.Root.Position + (Hit.Torso.Position - Vector3.new(0, 2, 0)));
            end;

            u1296.Parent = workspace.Thrown;

            for _, descendant in pairs(u1296:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                end;
            end;

            u1296.Bat.Root.Light.Enabled = true;
            ts:Create(u1296.Bat.Root.Light, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Range = 0
            }):Play();
            ts:Create(u1296.Ground.Mark.Decal, TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Transparency = 1
            }):Play();
            task.spawn(function() -- Line: 8199
                -- upvalues: u1296 (copy), ts (ref)
                local Wind = u1296.Ground.Wind;
                ts:Create(Wind, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Position = Wind.Position + Vector3.new(0, 30, 0)
                }):Play();
                ts:Create(Wind.Mesh, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Scale = Vector3.new(4, 0, 0)
                }):Play();
                game:GetService("Debris"):AddItem(Wind, 0.15);
            end);
            game:GetService("Debris"):AddItem(u1296.Bat.Root.Light, 0.2);
            game:GetService("Debris"):AddItem(u1296, 10);

            for i = 1, 1 do
                shared.sfx({
                    SoundId = "rbxassetid://15125221710",
                    Volume = 10,
                    CFrame = CFrame.new(v1298)
                }):Play();
                local _ = i;
            end;

            if plr.Character and (plr.Character.PrimaryPart.Position - v1298).magnitude <= 60 then
                Shared.repfire({
                    Effect = "Camshake",
                    Intensity = 17.5,
                    Last = 1
                });
            end;

            local Seed = p1292.Seed;

            for i = 1, 4 do
                Shared.repfire({
                    Effect = "Ground Crater",
                    Seed = Seed,
                    start = v1298 + Vector3.new(0, 0.1, 0),
                    ["end"] = Vector3.new(0, -14, 0),
                    amount = i / 2 + 6,
                    nosound = true,
                    nosmoke = i > 2,
                    stronger = i <= 2 and {
                        minus = 0
                    } or false,
                    sizemult = i * 1.35,
                    size = i * 2.75
                });
                local _ = i;
            end;

            return CONTINUE;
        end;

        function v836.Blue(p1300, p1301, p1302, p1303) -- Line: 8247
            -- upvalues: ts (copy), getavailablepart (copy), rnum (copy), cs (copy), ray (copy), CONTINUE (copy)
            local Thing = p1300.Thing;
            local v1304 = tick();
            local u1305 = {};
            local Char = p1300.Char;
            local Destruction = require(game.ReplicatedStorage.Destruction);
            local u1306, v1307 = Destruction.RideOf(Thing.LapseBlue);
            local v1308;

            if u1306 and v1307 then
                v1308 = Instance.new("CFrameValue");
                v1308.Value = v1307:ToObjectSpace(Thing.LapseBlue.CFrame);
                Destruction.RideFollow(Thing.LapseBlue, v1308, u1306, CFrame.identity, 60);
            else
                v1308 = nil;
            end;

            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 0.0175;
            NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 8264
                -- upvalues: Thing (copy), NumberValue (copy)
                Thing:ScaleTo(NumberValue.Value);
            end);
            local v1309 = ts:Create(NumberValue, TweenInfo.new(4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Value = 0.25
            });
            v1309.Completed:Once(function() -- Line: 8270
                -- upvalues: NumberValue (copy)
                NumberValue:Destroy();
            end);
            v1309:Play();

            local function create(p1310, p1311, p1312) -- Line: 8275
                -- upvalues: getavailablepart (ref), rnum (ref), u1305 (copy)
                if not p1310 then
                    return;
                end;

                local v1313 = getavailablepart() or Instance.new("Part");
                local Color = p1310.Color;

                if p1310:IsA("Terrain") then
                    Color = workspace.Terrain:GetMaterialColor(p1312);
                end;

                v1313.Name = "Debris";
                v1313.Anchored = true;
                v1313.CanCollide = false;
                v1313.CastShadow = false;
                v1313.Transparency = 1;
                local v1314 = rnum(0.75, 1);
                local v1315 = rnum(0.75, 1);
                v1313.Size = Vector3.new(v1314, v1315, rnum(0.75, 1)) * rnum(2, 3);
                v1313.Position = p1311;
                v1313.Material = p1312;
                v1313.Color = Color;
                v1313.Position = p1311 - Vector3.new(0, v1313.Size.magnitude / 2, 0);
                local CFrame2 = v1313.CFrame;
                local CFrame_Angles = CFrame.Angles;
                local v1316 = rnum(-360, 360);
                local math_rad_ret = math.rad(v1316);
                local v1317 = rnum(-360, 360);
                local math_rad_ret2 = math.rad(v1317);
                local v1318 = rnum(-360, 360);
                v1313.CFrame = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1318)));
                v1313.Transparency = 0;
                v1313.Parent = workspace.Thrown;
                table.insert(u1305, v1313);
            end;

            task.spawn(function() -- Line: 8302
                -- upvalues: Char (copy), Thing (copy), u1305 (copy), rnum (ref)
                local v1319 = {};

                while Char.Parent and (Thing.Parent and not Thing.LapseBlue:GetAttribute("Close")) do
                    for _, v in pairs(u1305) do
                        if v.Parent then
                            if not v1319[v] then
                                v1319[v] = {};
                                v1319[v].Width = rnum(3, 7) * 1.5;
                                v1319[v].GoUpBy = rnum(0.4, 0.45);
                                v1319[v].WidthAddBy = rnum(0.2, 0.5) / 4;
                                v1319[v].Height = rnum(-8, 8);
                                v1319[v].Degree = rnum(-360, 360);
                                v1319[v].Ogdeg = v1319[v].Degree;
                                v1319[v].DegreeAdd = 5;
                                v1319[v].spd = 0.015;
                            end;

                            if v1319[v].spd < 0.35 then
                                local v1320 = v1319[v];
                                v1320.spd = v1320.spd + 0.01;
                            end;

                            local v1321 = v1319[v];
                            local Position = v.Position;
                            local Position2 = Thing.LapseBlue.Position;
                            local Width = v1321.Width;
                            local math_rad_ret = math.rad(v1321.Degree);
                            local v1322 = Width * math.sin(math_rad_ret);
                            local Height = v1321.Height;
                            local Width2 = v1321.Width;
                            local math_rad_ret2 = math.rad(v1321.Degree);
                            local v1323 = Width2 * math.cos(math_rad_ret2);
                            v.Position = Position:lerp(Position2 + Vector3.new(v1322, Height, v1323), v1321.spd);
                            v1321.Degree = v1321.Degree + v1321.DegreeAdd;
                        end;
                    end;

                    task.wait();
                end;
            end);

            while task.wait() do
                if not Thing.Parent then
                    for _, v in pairs(u1305) do
                        v:Destroy();
                    end;

                    break;
                end;

                if v1308 then
                    local Attribute = Thing:GetAttribute("BlueCFrame");
                    local v1324 = Destruction.RideFrame(u1306);

                    if Attribute and v1324 then
                        v1308.Value = v1308.Value:Lerp(v1324:ToObjectSpace((Destruction.RideShift(u1306) or CFrame.identity) * Attribute), 0.1);
                    end;
                else
                    Thing.LapseBlue.CFrame = Thing.LapseBlue.CFrame:lerp(Thing:GetAttribute("BlueCFrame") or Thing.LapseBlue.CFrame, 0.1);
                end;

                if not Char.Parent or Thing.LapseBlue:GetAttribute("Close") then
                    shared.sfx({
                        SoundId = "rbxassetid://15123075043",
                        Volume = 8,
                        CFrame = Thing.LapseBlue.CFrame
                    }):Play();
                    local u1325 = v1308 and {} or nil;

                    for _, v in pairs(cs:GetTagged("BlueGrabbed")) do
                        v:BreakJoints();
                        local u1326 = v;

                        for _, descendant in pairs(v:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.Anchored = true;
                                local v1327 = rnum(0.4, 0.7);

                                if u1325 then
                                    local CFrame2 = Thing.LapseBlue.CFrame;
                                    local CFrame_Angles = CFrame.Angles;
                                    local v1328 = rnum(-360, 360);
                                    local math_rad_ret = math.rad(v1328);
                                    local v1329 = rnum(-360, 360);
                                    local math_rad_ret2 = math.rad(v1329);
                                    local v1330 = rnum(-360, 360);
                                    local v1331 = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1330)));
                                    local v1332 = Destruction.RideFrame(u1306);

                                    if v1332 then
                                        local v1333 = {
                                            descendant,
                                            v1332:ToObjectSpace(descendant.CFrame),
                                            v1332:ToObjectSpace(v1331),
                                            v1327
                                        };
                                        table.insert(u1325, v1333);
                                    end;

                                    ts:Create(descendant, TweenInfo.new(v1327, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = Vector3.new(0, 0, 0)
                                    }):Play();
                                else
                                    local TweenInfo_new_ret = TweenInfo.new(v1327, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                                    local v1334 = {
                                        Size = Vector3.new(0, 0, 0)
                                    };
                                    local CFrame2 = Thing.LapseBlue.CFrame;
                                    local CFrame_Angles = CFrame.Angles;
                                    local v1335 = rnum(-360, 360);
                                    local math_rad_ret = math.rad(v1335);
                                    local v1336 = rnum(-360, 360);
                                    local math_rad_ret2 = math.rad(v1336);
                                    local v1337 = rnum(-360, 360);
                                    v1334.CFrame = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1337)));
                                    ts:Create(descendant, TweenInfo_new_ret, v1334):Play();
                                end;
                            elseif descendant:IsA("SpecialMesh") then
                                local v1338 = rnum(0.4, 0.7);
                                ts:Create(descendant, TweenInfo.new(v1338, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Scale = Vector3.new()
                                }):Play();
                            elseif descendant:IsA("Humanoid") then
                                descendant.DisplayName = " ";
                                descendant.HealthDisplayDistance = 0;
                            end;
                        end;

                        task.delay(0.7, function() -- Line: 8386
                            -- upvalues: u1326 (copy)
                            game:GetService("Debris"):AddItem(u1326, 0);
                        end);
                    end;

                    if u1325 and #u1325 > 0 then
                        local os_clock_ret = os.clock();
                        local u1339 = nil;
                        u1339 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 8393
                            -- upvalues: os_clock_ret (copy), Destruction (copy), u1306 (copy), u1339 (ref), u1325 (copy)
                            local v1340 = os.clock() - os_clock_ret;
                            local v1341 = Destruction.RideFrame(u1306);

                            if v1340 > 0.75 or not v1341 then
                                u1339:Disconnect();

                                return;
                            end;

                            for _, v in u1325 do
                                if v[1].Parent then
                                    local Value = game:GetService("TweenService"):GetValue(math.min(v1340 / v[4], 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                                    v[1].CFrame = v1341 * v[2]:Lerp(v[3], Value);
                                end;
                            end;
                        end);
                    end;

                    for _, v in pairs(u1305) do
                        local v1342 = rnum(0.4, 0.7);
                        local TweenInfo_new_ret = TweenInfo.new(v1342, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                        local v1343 = {
                            Size = Vector3.new(0, 0, 0)
                        };
                        local CFrame2 = Thing.LapseBlue.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local v1344 = rnum(-360, 360);
                        local math_rad_ret = math.rad(v1344);
                        local v1345 = rnum(-360, 360);
                        local math_rad_ret2 = math.rad(v1345);
                        local v1346 = rnum(-360, 360);
                        v1343.CFrame = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v1346)));
                        ts:Create(v, TweenInfo_new_ret, v1343):Play();
                        task.delay(v1342, function() -- Line: 8415
                            -- upvalues: v (copy)
                            v:Destroy();
                        end);
                    end;

                    task.delay(0.6, function() -- Line: 8420
                        -- upvalues: Thing (copy)
                        Thing:Destroy();
                    end);
                    break;
                end;

                if tick() - v1304 > 0.25 then
                    v1304 = tick();
                    local v1347 = {
                        dir = Vector3.new(0, -50, 0)
                    };
                    local Position = Thing.LapseBlue.Position;
                    local v1348 = rnum(-30, 30);
                    v1347.orig = Position + Vector3.new(v1348, 0, rnum(-30, 30));
                    local v1349, v1350, v1351 = ray(v1347);
                    create(v1349, v1350, v1351);
                end;
            end;

            return CONTINUE;
        end;

        function v836.DarkenEnvironment(p1352, p1353, p1354, p1355) -- Line: 8440
            -- upvalues: ts (copy), cs (copy), CONTINUE (copy)
            local Folder = Instance.new("Folder");
            Folder.Name = "Gone";
            Folder.Parent = workspace.Terrain.Clouds;
            game:GetService("Debris"):AddItem(Folder, 1);
            local PointLight = Instance.new("PointLight");
            PointLight.Range = 0;
            PointLight.Parent = p1352.Root;
            ts:Create(PointLight, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Range = 6,
                Brightness = 1
            }):Play();
            ts:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0,
                Ambient = Color3.fromRGB(0, 0, 0),
                OutdoorAmbient = Color3.fromRGB(25, 25, 25)
            }):Play();
            ts:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ClockTime = 0
            }):Play();

            for _, v in pairs(cs:GetTagged("bataura" .. p1352.Char.Name)) do
                if v:IsA("ParticleEmitter") then
                    v:Clear();
                    v.Enabled = false;
                elseif v:IsA("Beam") then
                    v.Enabled = false;
                end;
            end;

            task.delay(2.75, function() -- Line: 8475
                -- upvalues: ts (ref), PointLight (copy)
                local v1356 = shared.oglightning and shared.oglightning.props or {};
                ts:Create(game.Lighting, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Brightness = v1356.Brightness or 2,
                    Ambient = v1356.Ambient or Color3.fromRGB(138, 138, 138),
                    OutdoorAmbient = v1356.OutdoorAmbient or Color3.fromRGB(128, 128, 128)
                }):Play();
                ts:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ClockTime = v1356.ClockTime or 12.302
                }):Play();
                ts:Create(PointLight, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Range = 0
                }):Play();
                task.delay(2, function() -- Line: 8491
                    -- upvalues: PointLight (ref)
                    PointLight:Destroy();
                end);
            end);

            return CONTINUE;
        end;

        function v836.SkillBuilderDarkenEnvironment(p1357, p1358, p1359, p1360) -- Line: 8500
            -- upvalues: _playSkillBuilderDarkenEnvironment (copy), CONTINUE (copy)
            _playSkillBuilderDarkenEnvironment(p1357);

            return CONTINUE;
        end;

        function v836.StrengthDifference(u1361, p1362, p1363, p1364) -- Line: 8508
            -- upvalues: legacy (copy), plr (copy), rnum (copy), ts (copy), ray (copy), smartEmit (copy), Shared (copy), incam (copy), cutscenes (copy), lerp (copy), CONTINUE (copy)
            local Char = u1361.Char;
            local PrimaryPart = Char.PrimaryPart;
            local Bind = u1361.Bind;
            local FinalEffects = game.ReplicatedStorage.Resources.FinalEffects;
            local u1365 = {};
            local u1366 = legacy.BatImpact:Clone();
            table.insert(u1365, u1366);
            u1366.Parent = plr.PlayerGui;
            local u1367 = nil;
            local v1368 = nil;

            for _, descendant in pairs(FinalEffects:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CanCollide = false;
                    descendant.CanTouch = false;
                    descendant.CanQuery = false;
                end;
            end;

            for _, v in pairs(Char.Humanoid:GetPlayingAnimationTracks()) do
                if v.Animation.AnimationId == "rbxassetid://" .. u1361.Id then
                    v1368 = v;
                    break;
                end;
            end;

            if v1368 then
                local function CreateCircleWind(p1369, p1370: vector, p1371: number, p1372: number?) -- Line: 8541
                    -- upvalues: FinalEffects (copy), u1365 (copy), rnum (ref), ts (ref)
                    local v1373 = FinalEffects.CircleWind:Clone();
                    table.insert(u1365, v1373);
                    v1373.CFrame = p1369;
                    v1373.Mesh.Scale = Vector3.new(0, 0, 0);

                    if p1372 then
                        v1373.Decal.Transparency = p1372;
                    end;

                    v1373.Parent = workspace.Thrown;
                    local v1374 = rnum(130, 170);
                    local math_rad_ret = math.rad(v1374);
                    ts:Create(v1373, TweenInfo.new(p1371, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        CFrame = p1369 * CFrame.Angles(0, math.random(1, 2) == 1 and math_rad_ret and math_rad_ret or -math_rad_ret, 0)
                    }):Play();
                    ts:Create(v1373.Mesh, TweenInfo.new(p1371, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Scale = p1370
                    }):Play();
                    ts:Create(v1373.Decal, TweenInfo.new(p1371, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                    game:GetService("Debris"):AddItem(v1373, p1371);
                end;

                local function CreateHighlight() -- Line: 8560
                    -- upvalues: u1365 (copy)
                    local Highlight = Instance.new("Highlight");
                    table.insert(u1365, Highlight);
                    Highlight.OutlineTransparency = 1;
                    Highlight.FillColor = Color3.new(0, 0, 0);
                    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;

                    return Highlight;
                end;

                local u1375 = false;
                local u1376 = false;
                local u1377 = false;
                local u1439 = {
                    Land = function() -- Line: 8576, Name: Land
                        -- upvalues: ray (ref), Char (copy), FinalEffects (copy), u1365 (copy), smartEmit (ref)
                        local v1378, v1379 = ray({
                            dir = Vector3.new(-0, -10, -0),
                            orig = Char.Torso.Position
                        });

                        if not v1378 then
                            return;
                        end;

                        local v1380 = FinalEffects.FirstLand:Clone();
                        table.insert(u1365, v1380);
                        v1380.Parent = workspace.Thrown;
                        v1380.Position = v1379;

                        for _, descendant in pairs(v1380:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                            end;
                        end;

                        game:GetService("Debris"):AddItem(v1380, 4);
                    end,

                    FinalLand = function() -- Line: 8592, Name: FinalLand
                        -- upvalues: ray (ref), Char (copy), FinalEffects (copy), smartEmit (ref)
                        local v1381, v1382 = ray({
                            dir = Vector3.new(-0, -10, -0),
                            orig = Char.Torso.Position
                        });

                        if not v1381 then
                            return;
                        end;

                        local v1383 = FinalEffects.LastLand:Clone();
                        v1383.Parent = workspace.Thrown;
                        v1383.Position = v1382;

                        for _, descendant in pairs(v1383:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                            end;
                        end;

                        game:GetService("Debris"):AddItem(v1383, 4);
                    end,

                    slowmo = function() -- Line: 8610, Name: slowmo
                        -- upvalues: Char (copy), smartEmit (ref), plr (ref), Bind (copy)
                        local v1384 = Char:FindFirstChild("#BATWEAPON");
                        local u1385 = v1384 and v1384:FindFirstChild("Glints", true);

                        if u1385 then
                            task.spawn(function() -- Line: 8615
                                -- upvalues: u1385 (copy), smartEmit (ref), Char (ref), plr (ref), Bind (ref)
                                local task_wait = task.wait;

                                ({}).wait = function(p1386) -- Line: 8618, Name: wait
                                    -- upvalues: task_wait (copy)
                                    return task_wait((p1386 or 0) / 2.5);
                                end;

                                local GlintStart = u1385:FindFirstChild("GlintStart");
                                local GlintTwo = u1385:FindFirstChild("GlintTwo");
                                local GlintThree = u1385:FindFirstChild("GlintThree");
                                local GlintFour = u1385:FindFirstChild("GlintFour");
                                shared.sfx({
                                    SoundId = "rbxassetid://14921049101",
                                    Volume = 2,
                                    Parent = u1385.Parent
                                }):Play();
                                smartEmit(GlintStart, 2);
                                task_wait((0.11249999999999999 or 0) / 2.5);
                                GlintStart:Clear();
                                smartEmit(GlintTwo, 2);
                                task_wait((0.11249999999999999 or 0) / 2.5);
                                GlintTwo:Clear();
                                smartEmit(GlintStart, 2);
                                task_wait((0.07500000000000001 or 0) / 2.5);
                                smartEmit(GlintTwo, 2);
                                task_wait((0.05 or 0) / 2.5);
                                smartEmit(GlintThree, 2);
                                task_wait((0.1 or 0) / 2.5);
                                GlintThree:Clear();
                                GlintTwo:Clear();
                                GlintFour.Size = NumberSequence.new(1.25);
                                GlintFour.Rotation = NumberRange.new(75, 75);
                                smartEmit(GlintFour, 2);
                                task_wait((0.05 or 0) / 2.5);

                                for _, child in pairs(u1385:GetChildren()) do
                                    child:Clear();
                                end;

                                task_wait((0.05970149253731343 or 0) / 2.5);
                                GlintFour.Size = NumberSequence.new(1.75);
                                GlintFour.Rotation = NumberRange.new(40, 40);
                                smartEmit(GlintFour, 2);
                                task_wait((0.029850746268656716 or 0) / 2.5);
                                GlintFour:Clear();
                                task_wait((0.022388059701492536 or 0) / 2.5);
                                GlintFour.Rotation = NumberRange.new(5, 5);
                                GlintFour.Size = NumberSequence.new(2.25);
                                smartEmit(GlintFour, 2);
                                task_wait((0.022388059701492536 or 0) / 2.5);
                                GlintFour:Clear();
                                task_wait((0.014925373134328358 or 0) / 2.5);
                                GlintFour.Rotation = NumberRange.new(0, 0);
                                GlintFour.Size = NumberSequence.new(2.75);
                                smartEmit(GlintFour, 2);

                                if Char ~= plr.Character and plr.Character ~= Bind.Value then
                                    task_wait((0.085 or 0) / 2.5);

                                    for _, child in pairs(u1385:GetChildren()) do
                                        child:Clear();
                                    end;
                                end;
                            end);
                        end;
                    end,

                    BatLand = function() -- Line: 8694, Name: BatLand
                        -- upvalues: Char (copy), ray (ref), FinalEffects (copy), smartEmit (ref)
                        local v1387, v1388 = ray({
                            dir = Vector3.new(-0, -10, -0),
                            orig = Char:FindFirstChild("#BATWEAPON").Main.Position + Vector3.new(0, 2, 0)
                        });

                        if not v1387 then
                            return;
                        end;

                        local v1389 = FinalEffects.BatLand:Clone();
                        v1389.Parent = workspace.Thrown;
                        v1389.Position = v1388;

                        for _, descendant in pairs(v1389:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                            end;
                        end;

                        game:GetService("Debris"):AddItem(v1389, 4);
                    end,

                    Launch = function() -- Line: 8711, Name: Launch
                        -- upvalues: u1376 (ref), Bind (copy), ray (ref), Shared (ref), u1361 (copy), Char (copy), plr (ref), u1365 (copy), FinalEffects (copy), smartEmit (ref), CreateCircleWind (copy), ts (ref), incam (ref)
                        u1376 = true;
                        local Value = Bind.Value;
                        local CFrame2 = Value.HumanoidRootPart.CFrame;
                        local u1390 = CFrame2 * CFrame.Angles(0.6981317007977318, 0, 0);
                        task.spawn(function() -- Line: 8717
                            -- upvalues: ray (ref), CFrame2 (copy), Shared (ref), u1361 (ref), Char (ref), plr (ref), u1365 (ref)
                            local _, v1391, _, _ = ray({
                                dir = Vector3.new(-0, -12, -0),
                                orig = CFrame2.Position
                            });

                            if not v1391 then
                                return;
                            end;

                            local v1392 = {};

                            for i = 4, 8 do
                                local v1393 = Shared.repfire({
                                    Effect = "Ground Crater",
                                    Seed = u1361.Seed,
                                    start = v1391 + Vector3.new(0, 0.2, 0),
                                    ["end"] = Vector3.new(0, -14, 0),
                                    size = i,
                                    sizemult = i * 0.25,
                                    amount = i + 3,
                                    nodebris = true,
                                    notiles = true,
                                    NoUpSmoke = true,
                                    nosound = true,
                                    stronger = {
                                        size1 = 2,
                                        size2 = 2,
                                        speed1 = NumberRange.new(2, 30),
                                        speed2 = NumberRange.new(1, 30)
                                    },
                                    nosmoke = true
                                });
                                local v1394;

                                if v1393 then
                                    v1394 = i;

                                    for _, v in pairs(v1393) do
                                        v.CanQuery = true;
                                        table.insert(v1392, v);
                                    end;
                                else
                                    v1394 = i;
                                end;
                            end;

                            if Char == plr.Character then
                                local v1395 = Char.PrimaryPart.CFrame * CFrame.new(
                                    -8.66468811,
                                    -2.81465244,
                                    -19.9611511,
                                    -0.926200271,
                                    -0.127726406,
                                    -0.354738146,
                                    7.45058149e-9,
                                    0.940870047,
                                    -0.338768005,
                                    0.377032101,
                                    -0.313767016,
                                    -0.871433914
                                );
                                local Part = Instance.new("Part");
                                table.insert(u1365, Part);
                                Part.Anchored = true;
                                Part.CanCollide = false;
                                Part.Transparency = 1;
                                Part.Size = Vector3.new(9, 9, (v1395.Position - Char.PrimaryPart.Position).magnitude + 6);
                                Part.CFrame = CFrame.new((v1395.Position + Char.PrimaryPart.Position) / 2, v1395.Position);
                                Part.Parent = workspace.Thrown;

                                for _, v in pairs(workspace:GetPartsInPart(Part)) do
                                    if table.find(v1392, v) then
                                        game:GetService("Debris"):AddItem(v, 0);
                                    end;
                                end;

                                Part:Destroy();
                            end;
                        end);

                        for _, v in pairs({ Value, Char }) do
                            if plr.Character == v then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 17.5,
                                    Last = 1
                                });
                            end;
                        end;

                        task.spawn(function() -- Line: 8785
                            -- upvalues: FinalEffects (ref), u1365 (ref), Char (ref), smartEmit (ref)
                            task.wait(0.1);
                            local v1396 = FinalEffects.SpinEffect:Clone();
                            table.insert(u1365, v1396);
                            v1396.CFrame = Char.Torso.CFrame;
                            v1396.Parent = workspace.Thrown;

                            for _, descendant in pairs(v1396:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                                end;
                            end;

                            game:GetService("Debris"):AddItem(v1396, 5);
                        end);
                        task.spawn(function() -- Line: 8804
                            -- upvalues: CreateCircleWind (ref), u1390 (copy)
                            for i = 1, 3 do
                                local v1397 = i * 20;
                                CreateCircleWind(u1390 * CFrame.new(0, 0, -(i * 30)) * CFrame.Angles(1.5707963267948966, 0, 0), Vector3.new(v1397, i * 10 + 35, v1397), i * 0.1 + 0.3, 0.8);
                                task.wait(0.025);
                                local _ = i;
                            end;
                        end);
                        local u1398 = FinalEffects.LaunchEffects:Clone();
                        table.insert(u1365, u1398);
                        u1398:PivotTo(CFrame2);
                        u1398.Parent = workspace.Thrown;
                        task.spawn(function() -- Line: 8822
                            -- upvalues: u1398 (copy), u1365 (ref), Shared (ref), ts (ref)
                            local Shock = u1398.Shock;
                            table.insert(u1365, Shock);
                            Shared.RideTween(Shock, TweenInfo.new(0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                CFrame = Shock.CFrame * CFrame.new(65, 0, 0)
                            });
                            ts:Create(Shock.Mesh, TweenInfo.new(0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Scale = Vector3.new(4, 0.1, 0.1)
                            }):Play();
                            ts:Create(Shock.Decal, TweenInfo.new(0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                            game:GetService("Debris"):AddItem(Shock, 0.18);
                        end);
                        task.spawn(function() -- Line: 8836
                            -- upvalues: u1390 (copy), u1365 (ref), CFrame2 (copy), FinalEffects (ref), ts (ref)
                            local v1399 = u1390 * CFrame.new(0, 0, -130);
                            local NumberValue = Instance.new("NumberValue");
                            table.insert(u1365, NumberValue);
                            NumberValue.Value = 1;
                            local CFrameValue = Instance.new("CFrameValue");
                            table.insert(u1365, CFrameValue);
                            CFrameValue.Value = u1390;
                            local Destruction = require(game.ReplicatedStorage.Destruction);
                            local v1400, v1401 = Destruction.RidePart(CFrame2.Position);
                            local u1402 = true;

                            for i = 1, 2 do
                                local _ = i == 1;
                                local u1403 = FinalEffects.FinalTrail:Clone();
                                table.insert(u1365, u1403);
                                u1403.CFrame = u1390;
                                u1403.Parent = workspace.Thrown;
                                local u1404;

                                if v1400 then
                                    if v1401 then
                                        u1404 = Instance.new("CFrameValue");
                                    else
                                        u1404 = v1401;
                                    end;
                                else
                                    u1404 = v1400;
                                end;

                                if u1404 then
                                    table.insert(u1365, u1404);
                                    u1404.Value = u1390;
                                    Destruction.RideFollow(u1403, u1404, v1400, v1401:Inverse(), 0.65);
                                end;

                                local u1405 = nil;
                                u1405 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 8868
                                    -- upvalues: u1402 (ref), u1403 (copy), u1405 (ref), NumberValue (copy), i (copy), u1404 (copy), u1390 (ref), CFrameValue (copy)
                                    if not u1402 then
                                        for _, descendant in pairs(u1403:GetDescendants()) do
                                            if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                                                descendant.Enabled = false;
                                            end;
                                        end;

                                        game:GetService("Debris"):AddItem(u1403, 3);
                                        u1405:Disconnect();

                                        return;
                                    end;

                                    local v1406 = tick() % 180;
                                    local v1407 = math.rad(v1406) * 500;
                                    local v1408 = math.sin(v1407) * NumberValue.Value;
                                    local v1409 = math.cos(v1407) * NumberValue.Value;

                                    if i == 1 then
                                        v1408 = -v1408;
                                        v1409 = -v1409;
                                    end;

                                    if u1404 then
                                        u1404.Value = u1390.Rotation + (CFrameValue.Value * CFrame.new(v1408, v1409, 0)).Position;

                                        return;
                                    end;

                                    u1403.Position = (CFrameValue.Value * CFrame.new(v1408, v1409, 0)).Position;
                                end);
                                table.insert(u1365, u1405);
                                local _ = i;
                            end;

                            ts:Create(CFrameValue, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Value = v1399
                            }):Play();
                            ts:Create(NumberValue, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Value = 55
                            }):Play();
                            task.wait(0.55);
                            CFrameValue:Destroy();
                        end);
                        local v1410 = 0;
                        local v1411 = not incam(Char.PrimaryPart.Position) and not incam(Value.PrimaryPart.Position);

                        for _, descendant in pairs(u1398:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount") / (v1411 and 3 or 2) or 1);
                                v1410 = v1410 + descendant:GetAttribute("EmitCount");
                            end;
                        end;

                        game:GetService("Debris"):AddItem(u1398, 10);
                    end,

                    FinalHit = function() -- Line: 8922, Name: FinalHit
                        -- upvalues: Bind (copy), Char (copy), plr (ref), Shared (ref), FinalEffects (copy), CreateCircleWind (copy), ts (ref), ray (ref), u1361 (copy), smartEmit (ref)
                        local Value = Bind.Value;

                        for _, v in pairs({ Value, Char }) do
                            if plr.Character == v then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 10
                                });
                            end;
                        end;

                        task.spawn(function() -- Line: 8935
                            -- upvalues: FinalEffects (ref), Value (copy), CreateCircleWind (ref), ts (ref)
                            local v1412 = FinalEffects.FinalHitWind:Clone();
                            v1412:PivotTo(Value.Torso.CFrame * CFrame.new(0, 3, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                            v1412.Parent = workspace.Thrown;
                            CreateCircleWind(v1412.PrimaryPart.CFrame, Vector3.new(35, 55, 35), 0.15, 0.55);
                            ts:Create(v1412.Wind1, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                CFrame = v1412.Wind1.CFrame * CFrame.new(0, 5, 0)
                            }):Play();
                            ts:Create(v1412.Wind1.Mesh, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Scale = Vector3.new(9, 5, 9)
                            }):Play();
                            ts:Create(v1412.Wind1.Decal, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                            ts:Create(v1412.Wind2, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                CFrame = v1412.Wind1.CFrame * CFrame.new(0, 14, 0)
                            }):Play();
                            ts:Create(v1412.Wind2.Mesh, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Scale = Vector3.new(0.55, 20, 0.55)
                            }):Play();
                            ts:Create(v1412.Wind2.Decal, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                            game:GetService("Debris"):AddItem(v1412, 3);
                        end);
                        task.spawn(function() -- Line: 8960
                            -- upvalues: ray (ref), Value (copy), Shared (ref), u1361 (ref)
                            local _, v1413, _, _ = ray({
                                dir = Vector3.new(-0, -24, -0),
                                orig = Value.Torso.Position
                            });

                            for i = 1, 3 do
                                Shared.repfire({
                                    Effect = "Ground Crater",
                                    Seed = u1361.Seed,
                                    start = v1413 + Vector3.new(0, 0.2, 0),
                                    ["end"] = Vector3.new(0, -14, 0),
                                    size = i,
                                    sizemult = i * 0.25,
                                    amount = i + 3,
                                    nodebris = true,
                                    notiles = true,
                                    NoUpSmoke = true,
                                    nosound = true,
                                    stronger = {
                                        size1 = 2,
                                        size2 = 2,
                                        speed1 = NumberRange.new(2, 30),
                                        speed2 = NumberRange.new(1, 30)
                                    },
                                    nosmoke = true
                                });
                                local _ = i;
                            end;
                        end);
                        local v1414 = FinalEffects.FinalHitEffect:Clone();
                        local CFrame2 = Value.Torso.CFrame;
                        v1414:PivotTo(CFrame2);
                        local v1415, v1416 = ray({
                            dir = Vector3.new(-0, -10, -0),
                            orig = CFrame2.Position
                        });

                        if v1415 then
                            v1414.Ground.CFrame = Value.HumanoidRootPart.CFrame - Value.HumanoidRootPart.Position + v1416;
                        else
                            v1414.Ground:Destroy();
                        end;

                        v1414.Parent = workspace.Thrown;

                        for _, descendant in pairs(v1414:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                            end;
                        end;

                        game:GetService("Debris"):AddItem(v1414, 10);
                    end,

                    Charge = function() -- Line: 9012, Name: Charge
                        -- upvalues: Char (copy), FinalEffects (copy), u1365 (copy), ts (ref)
                        local u1417 = Char:FindFirstChild("#BATWEAPON");
                        local v1418 = Char.Head:FindFirstChildOfClass("Decal");
                        local v1419 = v1418:GetAttribute("HiddenTransparency") or v1418.Transparency;
                        v1418.Transparency = 1;
                        local u1420 = FinalEffects.BatGlint:Clone();
                        table.insert(u1365, u1420);
                        u1420.Parent = workspace.Thrown;
                        local u1421 = FinalEffects.HeadEffect:Clone();
                        table.insert(u1365, u1421);
                        u1421.Shadow.Transparency = 1;
                        u1421.Parent = workspace.Thrown;
                        local u1422 = FinalEffects.ChargeCharacter:Clone();
                        table.insert(u1365, u1422);
                        u1422.Parent = workspace.Thrown;
                        ts:Create(u1421.Shadow, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            Transparency = 0
                        }):Play();

                        local function Update() -- Line: 9033
                            -- upvalues: u1421 (copy), Char (ref), u1420 (copy), u1417 (copy), u1422 (copy)
                            u1421.CFrame = Char.Head.CFrame * CFrame.Angles(0, 3.141592653589793, 0);
                            u1420:PivotTo(u1417.Main.CFrame);

                            if Char:FindFirstChild("Torso") then
                                u1422.Position = Char.Torso.Position;
                            end;
                        end;

                        local v1423 = game:GetService("RunService").RenderStepped:Connect(Update);
                        table.insert(u1365, v1423);
                        task.wait(1.3);
                        v1423:Disconnect();
                        u1421:Destroy();
                        u1420:Destroy();
                        u1422:Destroy();
                        v1418.Transparency = v1419;
                    end,

                    swingstart = function() -- Line: 9055
                        -- upvalues: FinalEffects (copy), Char (copy), u1365 (copy), smartEmit (ref)
                        local v1424 = FinalEffects.SwingUp:Clone();
                        v1424.CFrame = Char.Torso.CFrame;
                        v1424.Parent = workspace.Thrown;
                        table.insert(u1365, v1424);

                        for _, descendant in pairs(v1424:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                            end;
                        end;

                        game:GetService("Debris"):AddItem(v1424, 3);
                    end,

                    hit = function() -- Line: 9069
                        -- upvalues: u1377 (ref), Char (copy), plr (ref), Shared (ref), FinalEffects (copy), PrimaryPart (copy), u1365 (copy), ray (ref), CreateCircleWind (copy), ts (ref), smartEmit (ref)
                        if u1377 then
                            return;
                        end;

                        u1377 = true;

                        for _, v in pairs({ Char }) do
                            if plr.Character == v then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 5
                                });
                            end;
                        end;

                        local v1425 = FinalEffects.VictimHit:Clone();
                        local u1426 = PrimaryPart.CFrame * CFrame.new(0, 0, -6);
                        v1425:PivotTo(u1426);
                        v1425.Parent = workspace.Thrown;
                        table.insert(u1365, v1425);
                        local v1427, v1428 = ray({
                            dir = Vector3.new(-0, -10, -0),
                            orig = u1426.Position
                        });

                        if v1427 then
                            v1425.Ground.Position = v1428;
                        else
                            v1425.Ground:Destroy();
                        end;

                        task.spawn(function() -- Line: 9096
                            -- upvalues: CreateCircleWind (ref), u1426 (copy)
                            for i = 1, 4 do
                                CreateCircleWind(u1426 * CFrame.new(0, i * 10, 0), Vector3.new(15, 25, 15), 0.4, 0.98);
                                task.wait(0.07);
                                local _ = i;
                            end;
                        end);
                        task.spawn(function() -- Line: 9103
                            -- upvalues: u1426 (copy), u1365 (ref), FinalEffects (ref), ts (ref)
                            local Part = Instance.new("Part");
                            Part.Anchored = true;
                            Part.CanCollide = false;
                            Part.Transparency = 1;
                            Part.CFrame = u1426;
                            Part.Parent = workspace.Thrown;
                            table.insert(u1365, Part);
                            local u1429 = true;

                            for i = 1, 2 do
                                task.spawn(function() -- Line: 9115
                                    -- upvalues: i (copy), FinalEffects (ref), u1365 (ref), Part (copy), u1429 (ref)
                                    local _ = i == 1;
                                    local u1430 = FinalEffects.WindTrail:Clone();
                                    u1430.Parent = workspace.Thrown;
                                    table.insert(u1365, u1430);
                                    local u1431 = nil;
                                    u1431 = Part.Changed:Connect(function() -- Line: 9122
                                        -- upvalues: u1429 (ref), u1430 (copy), u1431 (ref), Part (ref), i (ref)
                                        if u1429 then
                                            u1430.Position = (Part.CFrame * CFrame.new(i == 1 and 13 or -13, 0, 0)).Position;

                                            return;
                                        end;

                                        game:GetService("Debris"):AddItem(u1430, 3);

                                        for _, descendant in pairs(u1430:GetDescendants()) do
                                            if descendant:IsA("Trail") or descendant:IsA("ParticleEmitter") then
                                                descendant.Enabled = false;
                                            end;
                                        end;

                                        u1431:Disconnect();
                                    end);
                                    table.insert(u1365, u1431);
                                end);
                                local _ = i;
                            end;

                            ts:Create(Part, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Orientation = Part.Orientation + Vector3.new(0, 550, 0),
                                Position = u1426.Position + Vector3.new(0, 25, 0)
                            }):Play();
                            game:GetService("Debris"):AddItem(Part, 0.7);
                            task.wait(0.7);
                        end);

                        for _, descendant in pairs(v1425:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;
                    end,

                    start = function() -- Line: 9156
                        -- upvalues: u1375 (ref), FinalEffects (copy), Char (copy), ray (ref), PrimaryPart (copy)
                        if u1375 then
                            return;
                        end;

                        u1375 = true;
                        local u1432 = FinalEffects.Drag:Clone();
                        u1432.Parent = workspace.Thrown;
                        game:GetService("Debris"):AddItem(u1432, 10);
                        local u1433 = Char:FindFirstChild("#BATWEAPON");
                        local v1434 = tick();
                        local u1435 = true;

                        local function v1438() -- Line: 9167
                            -- upvalues: u1433 (copy), ray (ref), u1435 (ref), u1432 (copy), PrimaryPart (ref)
                            local v1436, v1437 = ray({
                                dir = Vector3.new(-0, -10, -0),
                                orig = (u1433.Main.CFrame * CFrame.new(0, u1433.Main.Size.Y / 2, 0)).Position + Vector3.new(0, 3, 0)
                            });

                            if not v1436 then
                                if u1435 then
                                    for _, descendant in pairs(u1432:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant.Enabled = false;
                                        end;
                                    end;

                                    u1435 = false;
                                end;

                                return;
                            end;

                            if not u1435 then
                                u1435 = true;

                                for _, descendant in pairs(u1432:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = true;
                                    end;
                                end;
                            end;

                            u1432:PivotTo(PrimaryPart.CFrame - PrimaryPart.Position + v1437);
                        end;

                        repeat
                            task.spawn(v1438);
                            game:GetService("RunService").RenderStepped:Wait();
                        until tick() - v1434 >= 1.12;

                        for _, descendant in pairs(u1432:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        game:GetService("Debris"):AddItem(u1432, 3);
                    end
                };
                task.delay(0.147, function() -- Line: 9213
                    -- upvalues: u1375 (ref), u1439 (copy)
                    if u1375 then
                        return;
                    end;

                    u1439.start();
                end);
                local u1440 = {};

                for i, v in pairs(u1439) do
                    local u1441 = nil;
                    u1441 = v1368:GetMarkerReachedSignal(i):Connect(function() -- Line: 9220
                        -- upvalues: Bind (copy), u1441 (ref), v (copy)
                        if not Bind.Parent then
                            return u1441:Disconnect();
                        end;

                        v();

                        return u1441:Disconnect();
                    end);
                    table.insert(u1440, u1441);
                    table.insert(u1365, u1441);
                end;

                local u1442 = nil;
                u1442 = Char.Humanoid.AnimationPlayed:connect(function(p1443) -- Line: 9233
                    -- upvalues: u1361 (copy), u1367 (ref), u1377 (ref), u1439 (copy), plr (ref), Char (copy), Bind (copy), u1365 (copy), ts (ref), Shared (ref), cutscenes (ref), u1376 (ref), u1366 (copy), lerp (ref), u1440 (copy), u1442 (ref)
                    local Animation = p1443.Animation;

                    if not Animation then
                        return;
                    end;

                    if Animation.AnimationId:match("[/=](%d+)") == tostring(u1361.Id2) then
                        u1367 = p1443;

                        if not u1377 then
                            u1439.hit();
                        end;

                        if plr.Character == Char or plr.Character == Bind.Value then
                            task.delay(1, function() -- Line: 9248
                                -- upvalues: Char (ref), u1365 (ref), ts (ref)
                                local v1444 = Char:FindFirstChild("#BATWEAPON");
                                local PointLight = Instance.new("PointLight");
                                PointLight.Range = 0;
                                PointLight.Parent = v1444.Main;
                                table.insert(u1365, PointLight);
                                ts:Create(PointLight, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Range = 8,
                                    Brightness = 2
                                }):Play();
                                ts:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Brightness = 0,
                                    Ambient = Color3.fromRGB(0, 0, 0),
                                    OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                }):Play();
                                task.delay(1.827, function() -- Line: 9266
                                    -- upvalues: ts (ref), PointLight (copy)
                                    local v1445 = shared.oglightning and shared.oglightning.props or {};
                                    ts:Create(game.Lighting, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Brightness = v1445.Brightness or 2,
                                        Ambient = v1445.Ambient or Color3.fromRGB(138, 138, 138),
                                        OutdoorAmbient = v1445.OutdoorAmbient or Color3.fromRGB(128, 128, 128)
                                    }):Play();
                                    ts:Create(PointLight, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Range = 0
                                    }):Play();
                                end);
                            end);
                            local u1446 = Shared.g_STRENGTHDIFF or require(cutscenes["Strength Difference"]);

                            if not Shared.g_STRENGTHDIFF then
                                Shared.g_STRENGTHDIFF = u1446;
                            end;

                            local workspace_CurrentCamera = workspace.CurrentCamera;
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                            shared.SetCore(false, nil, true);
                            local v1447 = Char:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 9289
                                -- upvalues: Char (ref)
                                if not Char.Parent then
                                    shared.SetCore(true, nil, true);
                                end;
                            end);
                            table.insert(u1365, v1447);
                            Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 9295
                                -- upvalues: Bind (ref)
                                if not Bind.Parent then
                                    shared.SetCore(true, nil, true);
                                end;
                            end);
                            local u1448 = 0;
                            local u1449 = nil;
                            local u1450 = 0;
                            local u1451 = tick();
                            local u1452 = false;
                            local Character = plr.Character;
                            local u1453 = nil;
                            u1449 = game:GetService("RunService").RenderStepped:Connect(function(p1454) -- Line: 9312
                                -- upvalues: u1448 (ref), u1446 (copy), Bind (ref), u1376 (ref), Character (copy), workspace_CurrentCamera (copy), u1452 (ref), Char (ref), u1366 (ref), u1450 (ref), u1451 (copy), lerp (ref), u1453 (ref), u1449 (ref), ts (ref)
                                local v1455 = p1454 * 60;
                                u1448 = u1448 + v1455;
                                local math_ceil_ret = math.ceil(u1448);
                                local v1456 = tonumber(math_ceil_ret);
                                local v1457 = u1446[v1456];

                                if v1457 and (Bind.Parent and (not u1376 and Character.Parent)) then
                                    if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                                        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                                    end;

                                    if not (v1456 ~= 166 and v1456 ~= 167 or u1452) then
                                        u1452 = true;
                                        local v1458 = Char:FindFirstChild("#BATWEAPON");
                                        local v1459 = v1458 and v1458:FindFirstChild("Glints", true);

                                        if v1459 then
                                            v1459:Destroy();
                                        end;

                                        task.spawn(function() -- Line: 9335
                                            -- upvalues: u1366 (ref)
                                            for i = 1, 3 do
                                                local v1460 = u1366[i];
                                                v1460.Size = UDim2.new(1, 0, 1, 0);
                                                v1460.ZIndex = i;
                                                task.wait(0.05);
                                                v1460.Size = UDim2.new(0, 1, 0, 1);
                                                local _ = i;
                                            end;
                                        end);
                                    end;

                                    u1450 = u1450 + v1455;

                                    if v1457 then
                                        if tick() - u1451 > 1.8 then
                                            workspace_CurrentCamera.FieldOfView = v1457.fov;
                                        else
                                            workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, v1457.fov, 0.25);
                                        end;
                                    end;

                                    if Char:FindFirstChild("NoRotate") then
                                        local v1461 = Char.PrimaryPart.CFrame * v1457.cframe;
                                        local v1462 = tick() - u1451 > 1.8 and 0.9 or 0.25;
                                        local _, v1463 = require(game.ReplicatedStorage.Destruction).RidePart(Char.PrimaryPart.Position);

                                        if v1463 then
                                            u1453 = (u1453 or v1463:ToObjectSpace(workspace_CurrentCamera.CFrame)):Lerp(v1463:ToObjectSpace(v1461), v1462);
                                            workspace_CurrentCamera.CFrame = v1463 * u1453;

                                            return;
                                        end;

                                        u1453 = nil;
                                        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(v1461, v1462);
                                    end;
                                else
                                    u1449:Disconnect();
                                    u1366:Destroy();
                                    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                                    ts:Create(workspace_CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        FieldOfView = 70
                                    }):Play();
                                end;
                            end);
                            table.insert(u1365, u1449);
                        end;

                        for _, v in pairs({ Char, Bind.Value }) do
                            if plr.Character == v then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 5,
                                    Last = 0.75
                                });
                            end;
                        end;

                        for i, v in pairs(u1439) do
                            local u1464 = nil;
                            u1464 = u1367:GetMarkerReachedSignal(i):Connect(function() -- Line: 9393
                                -- upvalues: Bind (ref), u1464 (ref), v (copy)
                                if not Bind.Parent then
                                    return u1464:Disconnect();
                                end;

                                v();

                                return u1464:Disconnect();
                            end);
                            table.insert(u1440, u1464);
                            table.insert(u1365, u1464);
                        end;

                        return u1442:Disconnect();
                    end;
                end);
                table.insert(u1365, u1442);
                local u1465 = nil;
                u1465 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 9410
                    -- upvalues: Bind (copy), u1465 (ref)
                    if not Bind.Parent then
                        return u1465:Disconnect();
                    end;
                end);
                table.insert(u1365, u1465);
                task.delay(18, function() -- Line: 9416
                    -- upvalues: u1365 (copy), u1440 (copy)
                    task.delay(5, function() -- Line: 9417
                        -- upvalues: u1365 (ref)
                        for _, v in pairs(u1365) do
                            if typeof(v) == "RBXScriptConnection" then
                                v:Disconnect();
                            else
                                v:Destroy();
                            end;
                        end;

                        table.clear(u1365);
                    end);

                    for _, v in pairs(u1440) do
                        v:Disconnect();
                    end;
                end);

                return CONTINUE;
            end;
        end;

        return v836;
    end)()
}) do
    for i, v2 in pairs(v) do
        v1[i] = v2;
    end;
end;

return v1;