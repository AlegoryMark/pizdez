-- ModuleScript: E12_E15
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Effects/E12_E15

-- Decompiled with Potassium's decompiler.

local v1 = {};

for _, v in ipairs({
    (function(...) -- Line: 3
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local cs = Shared.cs;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local legacy = Shared.legacy;
        local rnum = Shared.rnum;
        local uis__1063 = Shared.uis__1063;
        local mobile__1064 = Shared.mobile__1064;
        local incam = Shared.incam;
        local getavailablepart = Shared.getavailablepart;
        local ray = Shared.ray;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local RaiseZIndex = Shared.RaiseZIndex;
        local LifeScale = Shared.LifeScale;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            PurpleLight = function(p2, p3, p4, p5) -- Line: 32, Name: PurpleLight
                -- upvalues: incam (copy), emulateEnvironment (copy), PlayMesh (copy), CONTINUE (copy)
                local char = p2.char;
                local _ = p2.hit;
                local _ = p2.id;
                local u6 = {};

                if incam(char.PrimaryPart.Position) then
                    local u7 = { "rbxassetid://13204898262", "rbxassetid://13204897736", "rbxassetid://13204897313", "rbxassetid://13204896833", "rbxassetid://13204896227", "rbxassetid://13204895744", "rbxassetid://13204895210", "rbxassetid://13204894750", "rbxassetid://13204894286", "rbxassetid://13204893811", "rbxassetid://13204893290", "rbxassetid://13204892795", "rbxassetid://13204892226", "rbxassetid://13204891702", "rbxassetid://13204891035", "rbxassetid://13204890584", "rbxassetid://13204890049", "rbxassetid://13204889468", "rbxassetid://13204888992" };
                    local PurpleM1 = game.ReplicatedStorage.Resources.PurpleM1;
                    local u8, _ = emulateEnvironment(PurpleM1, u6, 2);
                    local _ = p2.Count;
                    local PrimaryPart = char.PrimaryPart;
                    local workspace_Thrown = workspace.Thrown;
                    local task_wait = task.wait;

                    local function EnableTrail(p9, p10, p11) -- Line: 76
                        -- upvalues: u6 (copy)
                        local v12 = p10.Attachment0:Clone();
                        table.insert(u6, v12);
                        local v13 = p10.Attachment1:Clone();
                        table.insert(u6, v13);
                        v12.Parent = p9;
                        v13.Parent = p9;
                        local v14 = {};

                        for _, child in pairs(p10:GetChildren()) do
                            if child:IsA("Trail") then
                                local v15 = child:Clone();
                                v15.Attachment0 = v12;
                                v15.Attachment1 = v13;
                                v15.Parent = p9;
                                table.insert(v14, v15);
                            end;
                        end;

                        table.insert(v14, v12);
                        table.insert(v14, v13);

                        for _, v in pairs(v14) do
                            game.Debris:AddItem(v, p11);
                        end;

                        return v14;
                    end;

                    local function Cone(u16, u17, u18) -- Line: 120
                        -- upvalues: u8 (copy), u6 (copy), PrimaryPart (copy), workspace_Thrown (copy), u7 (copy), task_wait (copy)
                        task.spawn(function() -- Line: 121
                            -- upvalues: u8 (ref), u6 (ref), u17 (copy), u16 (copy), PrimaryPart (ref), u18 (copy), workspace_Thrown (ref), u7 (ref), task_wait (ref)
                            local v19 = u8.Cone:Clone();
                            table.insert(u6, v19);
                            game.Debris:AddItem(v19, 3);

                            if u17 then
                                v19.PrimaryPart.Decal.Color3 = u17;
                            end;

                            v19:ScaleTo(u16);
                            v19:SetPrimaryPartCFrame(PrimaryPart.CFrame * u18);
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = PrimaryPart;
                            Weld.Part1 = v19.Cone;
                            Weld.C0 = u18;
                            Weld.Parent = v19;
                            v19.Parent = workspace_Thrown;

                            for i = 1, #u7, 4 do
                                local v20;

                                if v19.Parent then
                                    v19.Cone.Decal.Texture = u7[i];
                                    task_wait(0.5 / #u7);
                                    v20 = i;
                                else
                                    v20 = i;
                                end;
                            end;

                            v19.Cone.Decal.Texture = "";
                        end);
                    end;

                    ({
                        function() -- Line: 103, Name: M1
                            -- upvalues: EnableTrail (copy), char (copy), PurpleM1 (copy), task_wait (copy), u8 (copy), PrimaryPart (copy), PlayMesh (ref)
                            EnableTrail(char["Right Arm"], PurpleM1.M1Trail, 0.25);
                            task_wait(0.15);

                            for i = 1, 2 do
                                local v21 = u8.Last:Clone();
                                game.Debris:AddItem(v21, 3);
                                v21:ScaleTo(0.15);
                                v21:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, 3) * CFrame.Angles(0, -1.5707963267948966, 0));
                                PlayMesh({
                                    T = 1,
                                    EndT = 0.5,
                                    Model = v21,
                                    Info = TweenInfo.new(0.12, Enum.EasingStyle.Sine)
                                });
                                local _ = i;
                            end;
                        end,

                        function() -- Line: 148, Name: M2
                            -- upvalues: u8 (copy), u6 (copy), PrimaryPart (copy), workspace_Thrown (copy), u7 (copy), task_wait (copy), EnableTrail (copy), char (copy), PurpleM1 (copy)
                            local u22 = CFrame.new(0, 0, -1) * CFrame.Angles(0, 0, -0.7853981633974483);
                            local u23 = nil;
                            local u24 = 0.2;
                            task.spawn(function() -- Line: 121
                                -- upvalues: u8 (ref), u6 (ref), u23 (copy), u24 (copy), PrimaryPart (ref), u22 (copy), workspace_Thrown (ref), u7 (ref), task_wait (ref)
                                local v25 = u8.Cone:Clone();
                                table.insert(u6, v25);
                                game.Debris:AddItem(v25, 3);

                                if u23 then
                                    v25.PrimaryPart.Decal.Color3 = u23;
                                end;

                                v25:ScaleTo(u24);
                                v25:SetPrimaryPartCFrame(PrimaryPart.CFrame * u22);
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = PrimaryPart;
                                Weld.Part1 = v25.Cone;
                                Weld.C0 = u22;
                                Weld.Parent = v25;
                                v25.Parent = workspace_Thrown;

                                for i = 1, #u7, 4 do
                                    local v26;

                                    if v25.Parent then
                                        v25.Cone.Decal.Texture = u7[i];
                                        task_wait(0.5 / #u7);
                                        v26 = i;
                                    else
                                        v26 = i;
                                    end;
                                end;

                                v25.Cone.Decal.Texture = "";
                            end);
                            local u27 = nil;
                            local u28 = 0.2;
                            task.spawn(function() -- Line: 121
                                -- upvalues: u8 (ref), u6 (ref), u27 (copy), u28 (copy), PrimaryPart (ref), u22 (copy), workspace_Thrown (ref), u7 (ref), task_wait (ref)
                                local v29 = u8.Cone:Clone();
                                table.insert(u6, v29);
                                game.Debris:AddItem(v29, 3);

                                if u27 then
                                    v29.PrimaryPart.Decal.Color3 = u27;
                                end;

                                v29:ScaleTo(u28);
                                v29:SetPrimaryPartCFrame(PrimaryPart.CFrame * u22);
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = PrimaryPart;
                                Weld.Part1 = v29.Cone;
                                Weld.C0 = u22;
                                Weld.Parent = v29;
                                v29.Parent = workspace_Thrown;

                                for i = 1, #u7, 4 do
                                    local v30;

                                    if v29.Parent then
                                        v29.Cone.Decal.Texture = u7[i];
                                        task_wait(0.5 / #u7);
                                        v30 = i;
                                    else
                                        v30 = i;
                                    end;
                                end;

                                v29.Cone.Decal.Texture = "";
                            end);
                            local u31 = nil;
                            local u32 = 0.35;
                            task.spawn(function() -- Line: 121
                                -- upvalues: u8 (ref), u6 (ref), u31 (copy), u32 (copy), PrimaryPart (ref), u22 (copy), workspace_Thrown (ref), u7 (ref), task_wait (ref)
                                local v33 = u8.Cone:Clone();
                                table.insert(u6, v33);
                                game.Debris:AddItem(v33, 3);

                                if u31 then
                                    v33.PrimaryPart.Decal.Color3 = u31;
                                end;

                                v33:ScaleTo(u32);
                                v33:SetPrimaryPartCFrame(PrimaryPart.CFrame * u22);
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = PrimaryPart;
                                Weld.Part1 = v33.Cone;
                                Weld.C0 = u22;
                                Weld.Parent = v33;
                                v33.Parent = workspace_Thrown;

                                for i = 1, #u7, 4 do
                                    local v34;

                                    if v33.Parent then
                                        v33.Cone.Decal.Texture = u7[i];
                                        task_wait(0.5 / #u7);
                                        v34 = i;
                                    else
                                        v34 = i;
                                    end;
                                end;

                                v33.Cone.Decal.Texture = "";
                            end);
                            EnableTrail(char["Left Leg"], PurpleM1.FasterM1Trail, 0.275);
                        end,

                        function() -- Line: 157, Name: M3
                            -- upvalues: EnableTrail (copy), char (copy), PurpleM1 (copy)
                            EnableTrail(char["Right Leg"], PurpleM1.M1Trail, 0.275);
                        end,

                        function() -- Line: 162, Name: M4
                            -- upvalues: EnableTrail (copy), char (copy), PurpleM1 (copy), task_wait (copy), u8 (copy), PrimaryPart (copy), PlayMesh (ref)
                            EnableTrail(char["Left Arm"], PurpleM1.M1Trail, 0.275);
                            task_wait(0.1);

                            for i = 1, 2 do
                                local v35 = u8.Last:Clone();
                                game.Debris:AddItem(v35, 3);
                                v35:ScaleTo(0.2);
                                v35:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(-0.95, 0, 5) * CFrame.Angles(0, -1.6580627893946132, 0));
                                PlayMesh({
                                    T = 1,
                                    EndT = 0.5,
                                    Model = v35,
                                    Info = TweenInfo.new(0.12, Enum.EasingStyle.Sine)
                                });
                                local _ = i;
                            end;

                            local v36 = u8.Long:Clone();
                            game.Debris:AddItem(v36, 3);
                            v36:ScaleTo(0.35);
                            v36:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(-1.5, 1, 7) * CFrame.Angles(0, -1.6580627893946132, 0));
                            PlayMesh({
                                T = 1,
                                EndT = 1,
                                Model = v36,
                                Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                            });
                        end
                    })[p2.Count]();

                    return CONTINUE;
                end;
            end,

            PsychicLight = function(p37, p38, p39, p40) -- Line: 195, Name: PsychicLight
                -- upvalues: incam (copy), emulateEnvironment (copy), smartEmit (copy), PlayAttachment (copy), PlayMesh (copy), ts (copy), CONTINUE (copy)
                local _ = p37.hit;
                local _ = p37.id;
                local _ = p37.rockid;
                local PrimaryPart = p37.char.PrimaryPart;
                local v41 = {};

                if incam(PrimaryPart.Position) then
                    local u42, u43 = emulateEnvironment(game.ReplicatedStorage.Resources.GreenLights, v41, 1);
                    local u44 = 0;
                    local _ = { CFrame.new(4, 0, 0), CFrame.new(-2, 0, 0), CFrame.new(4, 0, 0) };

                    local function M1(p45) -- Line: 217
                        -- upvalues: u44 (ref), u42 (copy), PrimaryPart (copy), smartEmit (ref)
                        u44 = p45;
                        local v46 = u42.TM3Slash:Clone();
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = PrimaryPart;
                        Weld.Part1 = v46.Part;
                        Weld.C0 = CFrame.new(0, 0, -1.5) * CFrame.Angles(0, 0, 1.4835298641951802);

                        if u44 == 1 then
                            Weld.C0 = CFrame.new(0, 0.35, -1.5) * CFrame.Angles(0, 0, 1.3089969389957472);
                            v46.Part.Attachment.Main.RotSpeed = NumberRange.new(1555, 1555);
                            v46.Part.Attachment.Main.Rotation = NumberRange.new(90, 90);
                        elseif u44 == 2 then
                            Weld.C0 = CFrame.new(0.9, 0.25, -0.5) * CFrame.Angles(0, 0, 1.0471975511965976);
                            v46.Part.Attachment.Main.RotSpeed = NumberRange.new(-1555, -1555);
                            v46.Part.Attachment.Main.Rotation = NumberRange.new(-90, -90);
                        end;

                        Weld.Parent = Weld.Part1;
                        v46.Parent = workspace.Thrown;
                        v46:ScaleTo(1.7);
                        smartEmit(v46.Part.Attachment.Main, 5);
                    end;

                    if p37.Count <= 3 then
                        return M1(p37.Count);
                    end;

                    (function() -- Line: 246, Name: Final
                        -- upvalues: u42 (copy), PrimaryPart (copy), PlayAttachment (ref), u43 (copy), PlayMesh (ref), ts (ref)
                        local v47 = u42.Cam:Clone();
                        v47:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0.4, -3) * CFrame.Angles(-1.5707963267948966, 0, 0));
                        v47.Parent = workspace.Thrown;
                        v47:ScaleTo(0.8);
                        PlayAttachment(v47);
                        local v48 = u42.FinalM1:Clone();
                        v48:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0.4, -2) * CFrame.Angles(0, 0, 0));
                        v48.Parent = workspace.Thrown;
                        v48:ScaleTo(0.7);
                        PlayAttachment(v48);
                        task.wait(0.05);
                        local v49 = u43._maid:give(u42.BeamsRedux:Clone());
                        v49:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -2, 0) * CFrame.Angles(0, 0, 0));
                        v49:ScaleTo(0.35);
                        local v50 = u42.Shock:Clone();
                        v50:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -0.2) * CFrame.Angles(1.5707963267948966, 0, 0));
                        v50:ScaleTo(0.4);
                        PlayMesh({
                            T = 0.05,
                            EndT = 1,
                            Model = v50,
                            Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                        });
                        local v51 = {};

                        for _, descendant in pairs(v49:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                v51[#v51 + 1] = descendant;
                            elseif string.match(descendant.Name, "Far") then
                                local CFrame2 = descendant.CFrame;
                                descendant.CFrame = descendant.CFrame * CFrame.new(0, 0, 10);
                                ts:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                    CFrame = CFrame2
                                }):Play();
                            end;
                        end;

                        for _, v in ipairs(v51) do
                            local TextureSpeed = v.TextureSpeed;
                            v.TextureSpeed = TextureSpeed * 3.5;
                            task.delay(0.1, function() -- Line: 284
                                -- upvalues: v (copy), ts (ref), TextureSpeed (copy)
                                if v.Parent then
                                    ts:Create(v, TweenInfo.new(0.76, Enum.EasingStyle.Sine), {
                                        TextureSpeed = TextureSpeed * 0.1
                                    }):Play();
                                end;
                            end);
                        end;

                        local u52 = {};

                        for _, v in ipairs(v51) do
                            local Keypoints = v.Transparency.Keypoints;
                            local table_create_ret = table.create(17);

                            for i = 0, 16 do
                                local v53 = i * 0.2 / 16 + 1;
                                local table_create_ret2 = table.create(#Keypoints);

                                for i2, v2 in ipairs(Keypoints) do
                                    table_create_ret2[i2] = NumberSequenceKeypoint.new(v2.Time, v2.Value * v53);
                                end;

                                table_create_ret[i] = NumberSequence.new(table_create_ret2);
                            end;

                            u52[v] = table_create_ret;
                        end;

                        local u54 = u43._maid:give(Instance.new("NumberValue"));
                        local u55 = -1;
                        u43._maid:give(u54.Changed:Connect(function() -- Line: 309
                            -- upvalues: u54 (copy), u55 (ref), u52 (copy)
                            local math_floor_ret = math.floor((u54.Value - 1) / 0.2 * 16 + 0.5);
                            local math_clamp_ret = math.clamp(math_floor_ret, 0, 16);

                            if math_clamp_ret == u55 then
                                return;
                            end;

                            u55 = math_clamp_ret;

                            for i, v in pairs(u52) do
                                i.Transparency = v[math_clamp_ret];
                            end;
                        end));
                        ts:Create(u54, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                            Value = 1.2
                        }):Play();
                        u54.Value = 1;
                        v49.Parent = workspace.Thrown;
                    end)();

                    return CONTINUE;
                end;
            end,

            StoicBomb = function(u56, p57, p58, p59) -- Line: 328, Name: StoicBomb
                -- upvalues: Shared (copy), emulateEnvironment (copy), plr (copy), ts (copy), incam (copy), LifeScale (copy), Able (copy), RaiseZIndex (copy), PlayAttachment (copy), PlayTween (copy), ray (copy), legacy (copy), smartEmit (copy), mobile__1064 (copy), rnum (copy), getavailablepart (copy), PlayMesh (copy), Lib (copy), CONTINUE (copy)
                local char = u56.char;
                local _ = u56.hit;
                local id = u56.id;
                local v60 = nil;
                local PrimaryPart = char.PrimaryPart;
                local _ = Shared.script;
                local u61, u62 = emulateEnvironment(game.ReplicatedStorage.Resources.StoicBomb, {});

                if not u56.humanoid and char == plr.Character then
                    local Animation = Instance.new("Animation");
                    Animation.AnimationId = "rbxassetid://18169288949";
                    char.Humanoid:LoadAnimation(Animation):Play();

                    return;
                end;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        v60 = v;
                        break;
                    end;
                end;

                if v60 and v60.IsPlaying then
                    local u63 = nil;
                    local u64 = {};
                    local u120 = {
                        [1] = function() -- Line: 367
                            -- upvalues: u62 (copy), u61 (copy), char (copy)
                            u62.StoicBombSpeedLines = u62._maid:give(u61.stoicbombspeedlines:Clone());
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u62.StoicBombSpeedLines;
                            Weld.Part1 = char.Torso;
                            Weld.Parent = u62.StoicBombSpeedLines;
                            u62.Ranges = {};

                            for _, descendant in pairs(u62.StoicBombSpeedLines:GetDescendants()) do
                                if descendant:IsA("PointLight") then
                                    u62.Ranges[descendant] = descendant.Range;
                                    descendant.Range = 0;
                                end;
                            end;

                            u62.StoicBombSpeedLines.Parent = workspace.Thrown;
                        end,

                        [42] = function() -- Line: 384
                            -- upvalues: u62 (copy)
                            u62.StoicBombSpeedLines.speedylines.Enabled = true;
                            u62.StoicBombSpeedLines.speedylinesfire.Enabled = true;
                        end,

                        [48] = function() -- Line: 388
                            -- upvalues: u62 (copy)
                            u62.StoicBombSpeedLines.Attachment["STAR!!!"].Enabled = true;
                        end,

                        [83] = function() -- Line: 391
                            -- upvalues: u62 (copy)
                            for _, descendant in pairs(u62.StoicBombSpeedLines:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") and descendant.Name ~= "aaaaaaa" then
                                    descendant.Enabled = false;
                                end;
                            end;
                        end,

                        [86] = function() -- Line: 398
                            -- upvalues: u62 (copy), ts (ref)
                            for i, v in pairs(u62.Ranges) do
                                ts:Create(i, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                    Range = v
                                }):Play();
                            end;
                        end,

                        [66] = function() -- Line: 403
                            -- upvalues: u62 (copy), u61 (copy), char (copy), ts (ref)
                            u62.stoiccarrive = u62._maid:give(u61.stoicarrive:Clone());
                            local Highlight = Instance.new("Highlight");
                            Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                            Highlight.FillTransparency = 0.5;
                            Highlight.FillColor = Color3.fromRGB(255, 0, 0);
                            Highlight.OutlineColor = Color3.fromRGB(255, 255, 255);
                            Highlight.OutlineTransparency = 0;
                            Highlight.Parent = u62.stoiccarrive;
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u62.stoiccarrive;
                            Weld.Part1 = char.Torso;
                            Weld.Parent = u62.stoiccarrive;
                            Weld.C0 = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -1.5707963267948966);
                            u62.stoiccarrive.Decal.Transparency = 0.298;
                            u62.stoiccarrive.Mesh.Scale = Vector3.new(0.851, 0.298, 0.298);
                            u62.stoiccarrive.Parent = workspace.Thrown;
                            ts:Create(u62.stoiccarrive.Mesh, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                Scale = Vector3.new(0.519, 0.963, 0.963)
                            }):Play();
                            ts:Create(u62.stoiccarrive.Decal, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                Transparency = 1
                            }):Play();
                        end,

                        [84] = function() -- Line: 427
                            -- upvalues: u62 (copy), u61 (copy), char (copy), ts (ref)
                            u62.stoiccarrive2 = u62._maid:give(u61.stoicarrive:Clone());
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u62.stoiccarrive2;
                            Weld.Part1 = char.Torso;
                            Weld.Parent = u62.stoiccarrive2;
                            Weld.C0 = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -1.5707963267948966);
                            u62.stoiccarrive2.Decal.Transparency = 0.086;
                            u62.stoiccarrive2.Mesh.Scale = Vector3.new(1.914, 0.128, 0.128);
                            u62.stoiccarrive2.Parent = workspace.Thrown;
                            ts:Create(u62.stoiccarrive2.Mesh, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
                                Scale = Vector3.new(1.034, 1.449, 1.449)
                            }):Play();
                            ts:Create(u62.stoiccarrive2.Weld, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                C0 = u62.stoiccarrive2.Weld.C0 * CFrame.Angles(0, 0.7853981633974483, 0)
                            }):Play();
                            ts:Create(u62.stoiccarrive2.Decal, TweenInfo.new(0.25, Enum.EasingStyle.Linear), {
                                Transparency = 1
                            }):Play();
                            u62.OHNO = u62._maid:give(u61.OHNO:Clone());
                            u62.OHNO:ScaleTo(0.05);
                            local Weld2 = Instance.new("Weld");
                            Weld2.Part0 = u62.OHNO.PrimaryPart;
                            Weld2.Part1 = char.Torso;
                            Weld2.Parent = u62.OHNO;
                            Weld2.C0 = CFrame.new(0, 3, 0);
                            u62.OHNO.Parent = workspace.Thrown;
                            u62.OHNOScale = u62._maid:give(Instance.new("NumberValue"));
                            u62._maid:give(u62.OHNOScale.Changed:Connect(function() -- Line: 452
                                -- upvalues: u62 (ref)
                                u62.OHNO:ScaleTo(u62.OHNOScale.Value);
                            end));
                            u62.OHNOScale.Value = u62.OHNO:GetScale();
                        end,

                        [78] = function() -- Line: 459
                            -- upvalues: u62 (copy), incam (ref), PrimaryPart (copy), plr (ref), ts (ref)
                            u62.CC = u62._maid:give(Instance.new("ColorCorrectionEffect"));

                            if incam(PrimaryPart.Position) or plr.Character and PrimaryPart == plr.Character.PrimaryPart then
                                u62.CC.Parent = game.Lighting;
                            end;

                            ts:Create(u62.CC, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {
                                Brightness = -0.998,
                                Contrast = 3.991,
                                Saturation = -0.299
                            }):Play();
                            game:GetService("Debris"):AddItem(u62.CC, 4);
                        end,

                        [154] = function() -- Line: 467
                            -- upvalues: ts (ref), u62 (copy)
                            ts:Create(u62.CC, TweenInfo.new(0.85, Enum.EasingStyle.Quad), {
                                Brightness = 1,
                                Contrast = 0.515,
                                Saturation = -0.039
                            }):Play();
                        end,

                        [124] = function() -- Line: 471
                            -- upvalues: u62 (copy), u61 (copy), ts (ref), LifeScale (ref)
                            u62.Heat = u62._maid:give(u61.HEAT:Clone());
                            u62.Heat:SetPrimaryPartCFrame(u62.StoicBoomEntrance.CFrame * CFrame.new(0, 0.5, 0));
                            u62.Heat.Parent = workspace.Thrown;
                            u62.Heat:ScaleTo(1);
                            u62.HeatScale = u62._maid:give(Instance.new("NumberValue"));
                            u62._maid:giveTask(u62.HeatScale.Changed:Connect(function() -- Line: 478
                                -- upvalues: u62 (ref)
                                u62.Heat:ScaleTo(u62.HeatScale.Value);
                            end));
                            ts:Create(u62.OHNOScale, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                Value = 0.15
                            }):Play();
                            LifeScale({
                                Scale = 0.6,
                                FX = u62.Heat
                            });
                            ts:Create(u62.HeatScale, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Value = 4
                            }):Play();
                        end,

                        [196] = function() -- Line: 488
                            -- upvalues: Able (ref), u62 (copy), ts (ref), u61 (copy), LifeScale (ref), RaiseZIndex (ref), PlayAttachment (ref)
                            Able({
                                On = false,
                                FX = u62.OHNO
                            });
                            ts:Create(u62.CC, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
                                Brightness = 0,
                                Contrast = 0,
                                Saturation = 0
                            }):Play();
                            u62.CC.Brightness = 0;
                            u62.CC.Contrast = 0;
                            u62.CC.Saturation = 0;
                            task.wait(0.1);
                            Able({
                                On = false,
                                FX = u62.OHNO
                            });
                            u62.Pre = u62._maid:give(u61.pre:Clone());
                            u62.Pre:SetPrimaryPartCFrame(u62.StoicBoomEntrance.CFrame * CFrame.new(0, 2, 0));
                            u62.Pre:ScaleTo(2);
                            LifeScale({
                                Scale = 1.2,
                                FX = u62.Pre
                            });
                            RaiseZIndex({
                                Count = 5,
                                FX = u62.Pre
                            });
                            u62.Pre.Parent = workspace.Thrown;
                            PlayAttachment(u62.Pre);
                        end,

                        [205] = function() -- Line: 512
                            -- upvalues: u62 (copy), u61 (copy), PrimaryPart (copy), LifeScale (ref), PlayTween (ref)
                            u62.Stage1 = u62._maid:give(u61.Stage1:Clone());
                            u62.Stage1:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0));
                            u62.Stage1.Parent = workspace.Thrown;
                            u62.Stage1Size = Instance.new("NumberValue");
                            u62.Stage1Size.Changed:Connect(function() -- Line: 521
                                -- upvalues: u62 (ref)
                                u62.Stage1:ScaleTo(u62.Stage1Size.Value);
                            end);
                            u62.Stage1Size.Value = 0.3;
                            u62.Stage1Size.Parent = u62.Stage1;
                            spawn(function() -- Line: 527
                                -- upvalues: u62 (ref)
                                for i = 1, 100 do
                                    if u62.Stage1.Parent == nil then
                                        break;
                                    end;

                                    u62.Stage1.Wind:SetPrimaryPartCFrame(u62.Stage1.Wind.PrimaryPart.CFrame * CFrame.Angles(0, 0.6108652381980153, 0));
                                    task.wait(0.01);
                                    local _ = i;
                                end;
                            end);
                            LifeScale({
                                Scale = 0.5,
                                FX = u62.Stage1
                            });
                            PlayTween(u62.Stage1Size, {
                                Time = 0.1,
                                EasingStyle = "Bounce",
                                Goal = {
                                    Value = 1.5
                                }
                            });
                            task.wait(0.05);
                            game:GetService("TweenService"):Create(u62.Stage1Size, TweenInfo.new(2.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out, 3, false), {
                                Value = 16
                            }):Play();
                            task.wait(0.15);

                            for _, descendant in pairs(u62.Stage1:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            task.wait(0.1);

                            for _, descendant in pairs(u62.Stage1:GetDescendants()) do
                                if descendant:IsA("Decal") or descendant:IsA("BasePart") then
                                    game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                        Transparency = 1
                                    }):Play();
                                end;
                            end;
                        end,

                        [211] = function() -- Line: 564
                            -- upvalues: plr (ref), u56 (copy), PrimaryPart (copy), Shared (ref), ray (ref), legacy (ref), smartEmit (ref), incam (ref), PrimaryPart (copy), mobile__1064 (ref), rnum (ref), getavailablepart (ref), u62 (copy), u61 (copy), u63 (ref), LifeScale (ref), PlayAttachment (ref), RaiseZIndex (ref), ts (ref), Able (ref), PlayMesh (ref)
                            local Character = plr.Character;
                            local u65;

                            if Character then
                                u65 = Character.PrimaryPart;
                            else
                                u65 = Character;
                            end;

                            if Character == u56.char then
                                u65 = true;
                            elseif u65 then
                                u65 = (u65.Position - PrimaryPart.Position).magnitude <= 200;
                            end;

                            if u65 then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 20,
                                    Last = 1
                                });
                            end;

                            local v66, u67 = ray({
                                dir = Vector3.new(0, -50, 0),
                                orig = PrimaryPart.Position
                            });

                            if u67 then
                                local u68 = {
                                    Position = u67 + Vector3.new(0, 0.1, 0),
                                    Hit = v66
                                };
                                task.spawn(function() -- Line: 601
                                    -- upvalues: u68 (copy), legacy (ref), smartEmit (ref), incam (ref), PrimaryPart (ref), mobile__1064 (ref), rnum (ref), getavailablepart (ref), u67 (copy), u65 (copy), Shared (ref), u56 (ref)
                                    local Hit = u68.Hit;

                                    if Hit then
                                        local v69 = legacy.Wind:Clone();
                                        v69.Parent = workspace.Thrown;
                                        v69.Position = u68.Position - Vector3.new(0, 25, 0);
                                        v69.UpSmoke.Color = ColorSequence.new(Hit.Color);
                                        smartEmit(v69.UpSmoke, 25);
                                        game:service("Debris"):AddItem(v69, 6);
                                    end;

                                    local u70 = {};
                                    local u71 = {};

                                    for i = 1, incam(PrimaryPart.Position) and 85 or 30 do
                                        local _ = i / 8;
                                        incam((PrimaryPart.CFrame * CFrame.new(rnum(i * -3 - i * 2, i * 3 + i * 2), 0, rnum(i * -1, i * 1)) + PrimaryPart.CFrame.lookVector * (i * 5)).p);

                                        if Hit then
                                            (function(p72) -- Line: 629, Name: cr
                                                -- upvalues: getavailablepart (ref), u70 (copy), rnum (ref), u67 (ref), Hit (copy), PrimaryPart (ref), u71 (copy), legacy (ref), u65 (ref)
                                                local v73 = getavailablepart() or Instance.new("Part");
                                                v73.Name = "DebrisggbbTf";
                                                v73.Anchored = false;
                                                v73.CanCollide = false;
                                                v73.Transparency = 0;
                                                v73.Massless = false;
                                                u70[v73] = true;
                                                local v74 = 3 + rnum(-2, 3);
                                                local v75 = 3 + rnum(-2, 3);
                                                local v76 = 3 + rnum(-4, 5);
                                                v73.Size = Vector3.new(v74, v75, v76) * 2.5;

                                                if p72 then
                                                    v73.Size = v73.Size * rnum(1, 2);
                                                end;

                                                local CFrame_new = CFrame.new;
                                                local v77 = rnum(-70, 70);
                                                local v78 = CFrame_new(u67 + Vector3.new(v77, 0, rnum(-70, 70)));
                                                local CFrame_Angles = CFrame.Angles;
                                                local v79 = rnum(-360, 360);
                                                local math_rad_ret = math.rad(v79);
                                                local v80 = rnum(-360, 360);
                                                local math_rad_ret2 = math.rad(v80);
                                                local v81 = rnum(-360, 360);
                                                v73.CFrame = v78 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v81)));
                                                v73.Material = Hit.Material;
                                                v73.Color = Hit.Color;
                                                v73.Parent = workspace.Thrown;

                                                if (v73.Position - PrimaryPart.Position).magnitude <= 50 then
                                                    v73.Size = v73.Size * rnum(0.4, 0.7);
                                                end;

                                                table.insert(u71, v73);
                                                local BodyVelocity = Instance.new("BodyVelocity");
                                                BodyVelocity.MaxForce = Vector3.new(36000000, 36000000, 36000000);
                                                local CFrame_new2 = CFrame.new;
                                                local Position = v73.Position;
                                                local v82 = rnum(1, 50);
                                                BodyVelocity.Velocity = CFrame_new2(Position + Vector3.new(0, v82, 0), u67).lookVector * -(rnum(50, 100) * 3);
                                                BodyVelocity.Parent = v73;
                                                game:service("Debris"):AddItem(BodyVelocity, 0.15);
                                                local Attachment = Instance.new("Attachment");
                                                Attachment.Parent = v73;
                                                local Attachment2 = Instance.new("Attachment");
                                                Attachment2.Position = Vector3.new(0, -0.1, 0);
                                                Attachment2.Parent = v73;
                                                local v83 = legacy.TrailTwo:Clone();
                                                v83.Parent = v73;
                                                v83.Attachment0 = Attachment;
                                                v83.Attachment1 = Attachment2;

                                                if u65 then
                                                    shared.addshake(rnum(1, 2));
                                                end;

                                                return v73;
                                            end)();
                                        end;

                                        local v84;

                                        if i % 5 == 0 then
                                            task.wait();
                                            v84 = i;
                                        else
                                            v84 = i;
                                        end;
                                    end;

                                    task.delay(8, function() -- Line: 680
                                        -- upvalues: u71 (copy)
                                        for _, v in pairs(u71) do
                                            v:Destroy();
                                        end;
                                    end);

                                    for i = 1, 5 do
                                        Shared.repfire({
                                            Effect = "Ground Crater",
                                            Seed = u56.Seed + i,
                                            start = u67 + Vector3.new(0, 0.1, 0),
                                            ["end"] = Vector3.new(0, -14, 0),
                                            amount = i / 2 + 6,
                                            nosound = true,
                                            nosmoke = i > 2,
                                            stronger = i <= 2 and {
                                                minus = 0
                                            } or false,
                                            sizemult = i * 1.45,
                                            size = i * 3.5
                                        });
                                        local _ = i;
                                    end;
                                end);
                            end;

                            u62.Impact = u62._maid:give(u61.Impact:Clone());
                            u63 = u62.Impact;
                            u62.Impact:SetPrimaryPartCFrame(u62.StoicBoomEntrance.CFrame * CFrame.new(0, 2, 0));
                            u62.Impact.Parent = workspace.Thrown;
                            u62.Impact:ScaleTo(6.300000000000001);
                            LifeScale({
                                Scale = 0.3,
                                FX = u62.Impact
                            });
                            PlayAttachment(u62.Impact);
                            RaiseZIndex({
                                Count = 5.5,
                                FX = u62.Impact
                            });
                            ts:Create(u62.OHNOScale, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                Value = 0.01
                            }):Play();
                            ts:Create(u62.HeatScale, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                Value = 9
                            }):Play();
                            Able({
                                On = false,
                                FX = u62.Heat
                            });
                            u62.Heat2 = u61.HEAT:Clone();
                            u62.Heat2:SetPrimaryPartCFrame(u62.StoicBoomEntrance.CFrame * CFrame.new(0, 0.5, 0));
                            u62.Heat2:ScaleTo(16.8);
                            Able({
                                On = false,
                                FX = u62.Heat2
                            });
                            LifeScale({
                                Scale = 0.36,
                                FX = u62.Heat2
                            });
                            u62.Heat2.Parent = workspace.Thrown;
                            PlayAttachment(u62.Heat2);
                            u62.Lines = u62._maid:give(u61.Lines:Clone());
                            u62.Lines:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 3, 0));
                            u62.Lines.Parent = workspace.Thrown;
                            u62.Lines:ScaleTo(6.300000000000001);
                            RaiseZIndex({
                                Count = 5,
                                FX = u62.Lines
                            });
                            LifeScale({
                                Scale = 0.5,
                                FX = u62.Lines
                            });

                            for i = 1, 3 do
                                local v85 = u61.SIRR2:Clone();
                                v85:SetPrimaryPartCFrame(u62.StoicBoomEntrance.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                                v85:ScaleTo(5.670000000000001);
                                PlayMesh({
                                    T = 0,
                                    EndT = 0,
                                    Model = v85,
                                    Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                                });
                                local v86 = u61.WindTime:Clone();
                                v86:ScaleTo(rnum(2, 4) * 2.1);
                                local v87 = {
                                    T = 0.9,
                                    Model = v86
                                };
                                local CFrame2 = PrimaryPart.CFrame;
                                local CFrame_Angles = CFrame.Angles;
                                local v88 = rnum(-15, 15);
                                local math_rad_ret = math.rad(v88);
                                local v89 = rnum(0, 360);
                                local math_rad_ret2 = math.rad(v89);
                                local v90 = rnum(-15, 15);
                                v87.Anchor = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v90)));
                                v87.Info = TweenInfo.new(rnum(0.3, 0.4), Enum.EasingStyle.Sine);
                                PlayMesh(v87);
                                local v91 = u61.WindTimeGlass:Clone();
                                v91:ScaleTo(rnum(2, 4) * 2.1);
                                local v92 = {
                                    T = 0.9,
                                    Model = v91
                                };
                                local CFrame3 = PrimaryPart.CFrame;
                                local CFrame_Angles2 = CFrame.Angles;
                                local v93 = rnum(-15, 15);
                                local math_rad_ret3 = math.rad(v93);
                                local v94 = rnum(0, 360);
                                local math_rad_ret4 = math.rad(v94);
                                local v95 = rnum(-15, 15);
                                v92.Anchor = CFrame3 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(v95)));
                                v92.Info = TweenInfo.new(rnum(0.3, 0.4), Enum.EasingStyle.Sine);
                                PlayMesh(v92);
                                task.wait(0.03);
                                local _ = i;
                            end;

                            task.wait(0.03);
                            Able({
                                On = false,
                                FX = u62.Lines
                            });
                        end,

                        [215] = function() -- Line: 764
                            -- upvalues: u62 (copy), u61 (copy), rnum (ref), LifeScale (ref), PlayAttachment (ref)
                            for i = 1, 4 do
                                local v96 = u62._maid:give(u61.Whirl:Clone());
                                local v97 = u62.StoicBoomEntrance.CFrame * CFrame.new(0, 3, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v98 = rnum(-45, 45);
                                local math_rad_ret = math.rad(v98);
                                local v99 = rnum(0, 360);
                                local math_rad_ret2 = math.rad(v99);
                                local v100 = rnum(-45, 45);
                                v96:SetPrimaryPartCFrame(v97 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v100))));
                                v96:ScaleTo(rnum(1.2, 1) * i * 2.1);
                                LifeScale({
                                    FX = v96,
                                    Scale = rnum(0.4, 1.5)
                                });
                                v96.Parent = workspace.Thrown;
                                PlayAttachment(v96);
                                task.wait(0.01);
                                local _ = i;
                            end;
                        end,

                        [214] = function() -- Line: 777
                            -- upvalues: u62 (copy), u61 (copy), u63 (ref), LifeScale (ref), PlayAttachment (ref), PlayMesh (ref), rnum (ref), PrimaryPart (copy), RaiseZIndex (ref)
                            u62.SPREAD = u62._maid:give(u61.SPREAD:Clone());
                            u62.SPREAD:SetPrimaryPartCFrame(u63.PrimaryPart.CFrame * CFrame.new(0, -5, 0));
                            LifeScale({
                                Scale = 0.22499999999999998,
                                FX = u62.SPREAD
                            });
                            u62.SPREAD.Parent = workspace.Thrown;
                            PlayAttachment(u62.SPREAD);
                            u62.SPREAD:ScaleTo(21);

                            for i = 1, 3 do
                                local v101 = u61.Outty:Clone();
                                v101:SetPrimaryPartCFrame(u62.StoicBoomEntrance.CFrame * CFrame.new(0, i * 8, 0));
                                v101:ScaleTo((4 - i) * 2.1);
                                PlayMesh({
                                    T = 0.8,
                                    Model = v101,
                                    Info = TweenInfo.new(0.4, Enum.EasingStyle.Exponential)
                                });
                                local _ = i;
                            end;

                            task.spawn(function() -- Line: 793
                                -- upvalues: u61 (ref), rnum (ref), PlayMesh (ref), PrimaryPart (ref)
                                for i = 1, 6 do
                                    local v102 = u61.WindTime:Clone();
                                    v102:ScaleTo(rnum(2, 4) * 2.1);
                                    local v103 = {
                                        T = 0.9,
                                        Model = v102
                                    };
                                    local CFrame2 = PrimaryPart.CFrame;
                                    local CFrame_Angles = CFrame.Angles;
                                    local v104 = rnum(-15, 15);
                                    local math_rad_ret = math.rad(v104);
                                    local v105 = rnum(0, 360);
                                    local math_rad_ret2 = math.rad(v105);
                                    local v106 = rnum(-15, 15);
                                    v103.Anchor = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v106)));
                                    v103.Info = TweenInfo.new(rnum(0.3, 0.4), Enum.EasingStyle.Sine);
                                    PlayMesh(v103);
                                    task.wait(0.025);
                                    local _ = i;
                                end;
                            end);

                            for i = 1, 3 do
                                local v107 = u61.GAG:Clone();
                                local v108 = u62.StoicBoomEntrance.CFrame * CFrame.new(0, 3, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                v107:SetPrimaryPartCFrame(v108 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966));
                                v107:ScaleTo(i * 2.1);
                                PlayMesh({
                                    T = 1,
                                    Model = v107,
                                    Info = TweenInfo.new(2, Enum.EasingStyle.Exponential)
                                });
                                local _ = i;
                            end;

                            task.spawn(function() -- Line: 809
                                -- upvalues: u61 (ref), u62 (ref), PlayMesh (ref)
                                for i = 1, 3 do
                                    local v109 = u61.Brother:Clone();
                                    local v110 = u62.StoicBoomEntrance.CFrame * CFrame.new(0, i * 8, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    v109:SetPrimaryPartCFrame(v110 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966));
                                    v109:ScaleTo(i * 0.5 * 2.1);

                                    if i == 3 then
                                        PlayMesh({
                                            T = 1,
                                            Model = v109,
                                            Info = TweenInfo.new(i * 0.15, Enum.EasingStyle.Exponential)
                                        });
                                    else
                                        PlayMesh({
                                            T = 1,
                                            EndT = 0,
                                            Model = v109,
                                            Info = TweenInfo.new(0.15, Enum.EasingStyle.Exponential)
                                        });
                                    end;

                                    task.wait(0.015);
                                    local _ = i;
                                end;
                            end);
                            u62.Main = u62._maid:give(u61.Main:Clone());
                            u62.Main:SetPrimaryPartCFrame(u62.Impact.PrimaryPart.CFrame * CFrame.new(0, 4, 0));
                            LifeScale({
                                Scale = 0.22499999999999998,
                                FX = u62.Main
                            });
                            RaiseZIndex({
                                Count = 5,
                                FX = u62.Main
                            });
                            u62.Main.Parent = workspace.Thrown;
                            u62.Main:ScaleTo(2.1);
                            PlayAttachment(u62.Main);
                            u62.Ray = u62._maid:give(u61.Ray:Clone());
                            u62.Ray:SetPrimaryPartCFrame(u62.Impact.PrimaryPart.CFrame * CFrame.new(0, 0, 0));
                            LifeScale({
                                Scale = 0.405,
                                FX = u62.Ray
                            });
                            RaiseZIndex({
                                Count = 5,
                                FX = u62.Ray
                            });
                            u62.Ray.Parent = workspace.Thrown;
                            u62.Ray:ScaleTo(4.2);
                            PlayAttachment(u62.Ray);
                        end,

                        [208] = function() -- Line: 840
                            -- upvalues: u62 (copy), ts (ref)
                            for _, descendant in pairs(u62.StoicBombSpeedLines:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            for i, _ in pairs(u62.Ranges) do
                                ts:Create(i, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                    Range = 0
                                }):Play();
                            end;
                        end,

                        [79] = function() -- Line: 851
                            -- upvalues: ray (ref), char (copy), u62 (copy), u61 (copy), PlayAttachment (ref), smartEmit (ref), PlayMesh (ref), rnum (ref), PrimaryPart (copy), Lib (ref)
                            ray({
                                dir = Vector3.new(0, -200, 0),
                                orig = char.Torso.Position
                            });
                            local v111 = {
                                Position = char.PrimaryPart.Position - Vector3.new(0, 2.4, 0)
                            };

                            if v111 then
                                u62.StoicBoomEntrance = u62._maid:give(u61["stoic bomb boom entrance"]:Clone());
                                u62.StoicBoomEntrance.Position = v111.Position + Vector3.new(0, -0.5, 0);
                                u62.StoicBoomEntrance.Parent = workspace.Thrown;
                                PlayAttachment(u62.StoicBoomEntrance.smok);
                                PlayAttachment(u62.StoicBoomEntrance.Attachment);
                                smartEmit(u62.StoicBoomEntrance["BOMB.TWO."], u62.StoicBoomEntrance["BOMB.TWO."]:GetAttribute("EmitCount"));

                                for i = 1, 3 do
                                    local v112 = u61.Outty:Clone();
                                    v112:SetPrimaryPartCFrame(u62.StoicBoomEntrance.CFrame * CFrame.new(0, i * 4, 0));
                                    v112:ScaleTo(i * 0.5);
                                    PlayMesh({
                                        T = 0.8,
                                        Model = v112,
                                        Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                                    });
                                    local _ = i;
                                end;

                                task.wait(0.1);
                                local v113 = u61.Outty:Clone();
                                v113:SetPrimaryPartCFrame(u62.StoicBoomEntrance.CFrame * CFrame.new(0, 3, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                                v113:ScaleTo(3);
                                PlayMesh({
                                    T = 0.8,
                                    Model = v113,
                                    Info = TweenInfo.new(2, Enum.EasingStyle.Exponential)
                                });
                                task.spawn(function() -- Line: 879
                                    -- upvalues: u62 (ref), u61 (ref), rnum (ref), PlayMesh (ref), PrimaryPart (ref), Lib (ref), char (ref)
                                    while not u62.Impact do
                                        local v114 = u61.WindTime:Clone();
                                        v114:ScaleTo(rnum(1, 2));
                                        local v115 = {
                                            T = 0.9,
                                            Model = v114
                                        };
                                        local CFrame2 = PrimaryPart.CFrame;
                                        local CFrame_Angles = CFrame.Angles;
                                        local v116 = rnum(-15, 15);
                                        local math_rad_ret = math.rad(v116);
                                        local v117 = rnum(0, 360);
                                        local math_rad_ret2 = math.rad(v117);
                                        local v118 = rnum(-15, 15);
                                        v115.Anchor = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v118)));
                                        v115.Info = TweenInfo.new(rnum(0.2, 0.3), Enum.EasingStyle.Sine);
                                        PlayMesh(v115);
                                        local v119 = u61.InWind:Clone();
                                        local TorsoCF = Lib.getTorsoCF(char);
                                        local CFrame_Angles2 = CFrame.Angles;
                                        local math_random_ret = math.random(-15, 15);
                                        local math_rad_ret3 = math.rad(math_random_ret);
                                        local math_random_ret2 = math.random(0, 360);
                                        local math_rad_ret4 = math.rad(math_random_ret2);
                                        local math_random_ret3 = math.random(-15, 15);
                                        v119:SetPrimaryPartCFrame(TorsoCF * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(math_random_ret3))));
                                        v119:ScaleTo(rnum(0.6, 1));
                                        PlayMesh({
                                            T = 0.9,
                                            Model = v119,
                                            Info = TweenInfo.new(rnum(0.7, 1.5), Enum.EasingStyle.Exponential)
                                        });
                                        task.wait(0.2);
                                    end;
                                end);
                            end;
                        end
                    };
                    (function() -- Line: 908, Name: FrameTime
                        -- upvalues: char (copy), u120 (copy), u64 (copy)
                        local u121 = 0;
                        local u122 = nil;
                        local _ = workspace.CurrentCamera;
                        tick();
                        local _ = char.PrimaryPart;
                        game:GetService("TweenService");
                        u122 = game:GetService("RunService").Heartbeat:Connect(function(p123) -- Line: 920
                            -- upvalues: u121 (ref), u120 (ref), u64 (ref), u122 (ref)
                            u121 = u121 + p123 * 60;

                            if math.ceil(u121) <= 283 then
                                for i, v in pairs(u120) do
                                    if i <= u121 and not u64[i] then
                                        u64[i] = true;
                                        v();
                                    end;
                                end;

                                return;
                            end;

                            u122:Disconnect();
                        end);
                    end)();

                    return CONTINUE;
                end;
            end,

            StoneCoffin = function(u124, p125, p126, p127) -- Line: 940, Name: StoneCoffin
                -- upvalues: emulateEnvironment (copy), ts (copy), cs (copy), Shared (copy), LifeScale (copy), PlayAttachment (copy), rnum (copy), PlayMesh (copy), plr (copy), PlayTween (copy), RaiseZIndex (copy), Able (copy), smartEmit (copy), uis__1063 (copy), CONTINUE (copy)
                local char = u124.char;
                local _ = u124.hit;
                local id = u124.id;
                local rockid = u124.rockid;
                local PrimaryPart = char.PrimaryPart;
                local u128 = {};
                local u129, u130 = emulateEnvironment(game.ReplicatedStorage.Resources.StoneGrave, u128);
                local u131 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        u131 = v;
                        break;
                    end;
                end;

                if not (u131 and u131.IsPlaying or u124.goaway) then
                    return;
                end;

                table.insert(u128, char.Humanoid.AnimationPlayed:Connect(function(p132) -- Line: 964
                    -- upvalues: u131 (ref)
                    if p132.Animation.AnimationId == "rbxassetid://16708190748" then
                        u131 = p132;
                    end;
                end));
                local Destruction = require(game.ReplicatedStorage.Destruction);

                local function scTween(p133, p134, p135) -- Line: 972
                    -- upvalues: ts (ref), Destruction (copy)
                    local v136 = p133.Parent and p133.Parent:FindFirstChild("RideHold");

                    if v136 and v136:IsA("CFrameValue") then
                        ts:Create(v136, p134, {
                            Value = v136.Value * (p133.CFrame:Inverse() * p135)
                        }):Play();

                        return;
                    end;

                    local v137, v138 = Destruction.RidePart(p133.Position);

                    if not (v137 and v138) then
                        ts:Create(p133, p134, {
                            CFrame = p135
                        }):Play();

                        return;
                    end;

                    local CFrameValue = Instance.new("CFrameValue");
                    CFrameValue.Value = p133.CFrame;
                    ts:Create(CFrameValue, p134, {
                        Value = p135
                    }):Play();
                    Destruction.RideFollow(p133, CFrameValue, v137, v138:Inverse(), p134.Time + p134.DelayTime + 0.1);
                end;

                if not u124.goaway then
                    local _ = u124.RockDistance;

                    if u124.gpos then
                        local function Rock() -- Line: 1612
                            -- upvalues: u124 (copy), u130 (copy), u129 (copy), cs (ref), rockid (copy), Destruction (copy), Shared (ref), ts (ref), scTween (copy), u131 (ref), plr (ref), LifeScale (ref), PlayAttachment (ref), PlayTween (ref), PlayMesh (ref)
                            local u139 = require(game.ReplicatedStorage.Destruction).RideKeep(u124.gpos);
                            local v140, v141, v142 = u124.cfr:ToOrientation();
                            local v143 = CFrame.new(u124.gpos) * CFrame.Angles(v140, v141 + 1.5707963267948966, v142);
                            local u144 = u130._maid:give(u129.Beamed:Clone());
                            u144:SetPrimaryPartCFrame(v143 * CFrame.new(0, -6.75, 0));
                            u144:ScaleTo(1.5);
                            u144.Parent = workspace.Thrown;
                            local Adjusted = u144.Adjusted;
                            task.delay(30, function() -- Line: 1621
                                -- upvalues: Adjusted (copy)
                                if not Adjusted.Parent then
                                    return;
                                end;

                                Adjusted:Destroy();
                            end);
                            Adjusted:SetPrimaryPartCFrame(v143 * CFrame.new(0, -7.5, 0));
                            Adjusted.Parent = workspace.Thrown;
                            cs:AddTag(Adjusted, "grave" .. rockid);
                            local v145, v146 = Destruction.RidePart(u124.gpos);

                            if v145 and v146 then
                                local CFrameValue = Instance.new("CFrameValue");
                                CFrameValue.Name = "RideHold";
                                CFrameValue.Value = Adjusted.PrimaryPart.CFrame;
                                CFrameValue.Parent = Adjusted;
                                Destruction.RideFollow(Adjusted.PrimaryPart, CFrameValue, v145, v146:Inverse(), 30);

                                for _, descendant in u144:GetDescendants() do
                                    if descendant:IsA("BasePart") and descendant.Anchored then
                                        local CFrameValue2 = Instance.new("CFrameValue");
                                        CFrameValue2.Value = descendant.CFrame;
                                        Destruction.RideFollow(descendant, CFrameValue2, v145, v146:Inverse(), 30, "adopt");
                                    end;
                                end;

                                Shared.RideCapture(Adjusted.PrimaryPart, 1.5);
                            end;

                            task.spawn(function() -- Line: 1641
                                -- upvalues: u124 (ref), Adjusted (copy), cs (ref), ts (ref), scTween (ref), u144 (copy)
                                local RaycastParams_new_ret = RaycastParams.new();
                                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                                local gpos = u124.gpos;
                                local v147 = require(game.ReplicatedStorage.Destruction).RideKeep(gpos);
                                local os_clock_ret = os.clock();
                                task.wait(0.5);
                                local v148 = 0;

                                while Adjusted.Parent and os.clock() - os_clock_ret < 30 do
                                    local Tagged = cs:GetTagged("StoneGrave");
                                    table.insert(Tagged, workspace.Thrown);
                                    local Live = workspace:FindFirstChild("Live");

                                    if Live then
                                        table.insert(Tagged, Live);
                                    end;

                                    RaycastParams_new_ret.FilterDescendantsInstances = Tagged;
                                    local v149 = 0;

                                    for _, v in ipairs({ Vector3.new(0, 0, 0), Vector3.new(3.5, 0, 0), Vector3.new(-3.5, 0, 0), Vector3.new(0, 0, 3.5), Vector3.new(0, 0, -3.5) }) do
                                        local v150 = workspace:Raycast(require(game.ReplicatedStorage.Destruction).RideGet(v147) + v + Vector3.new(0, 1.5, 0), Vector3.new(0, -4, 0), RaycastParams_new_ret);

                                        if v150 and (v150.Instance.Anchored or type(v147) == "table" and (v150.Instance.AssemblyRootPart and v150.Instance.AssemblyRootPart.Anchored)) and v150.Instance.Transparency < 1 then
                                            v149 = v149 + 1;
                                        end;
                                    end;

                                    v148 = v149 <= 1 and v148 + 1 or 0;

                                    if v148 >= 2 then
                                        local PrimaryPart2 = Adjusted.PrimaryPart;

                                        for _, descendant in ipairs(Adjusted:GetDescendants()) do
                                            if descendant:IsA("BasePart") then
                                                ts:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                                    Transparency = 1
                                                }):Play();
                                            elseif descendant:IsA("ParticleEmitter") then
                                                descendant.Enabled = false;
                                            end;
                                        end;

                                        if PrimaryPart2 then
                                            scTween(PrimaryPart2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), PrimaryPart2.CFrame * CFrame.new(0, -6, 0));
                                        end;

                                        task.delay(0.35, function() -- Line: 1677
                                            -- upvalues: Adjusted (ref), u144 (ref)
                                            Adjusted:Destroy();
                                            u144:Destroy();
                                        end);

                                        return;
                                    end;

                                    task.wait(0.1);
                                end;
                            end);
                            shared.sfx({
                                SoundId = "rbxassetid://16432010861",
                                Volume = 6,
                                CFrame = Adjusted.PrimaryPart.CFrame
                            }):Play();
                            local u151 = false;

                            for _, child in pairs(Adjusted:GetChildren()) do
                                if child.Name == "Rock1" or child.Name == "Rock2" then
                                    local Weld = Instance.new("Weld");
                                    Weld.Part0 = child.PrimaryPart;
                                    Weld.Part1 = Adjusted.PrimaryPart;
                                    scTween(Adjusted.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Sine), Adjusted.PrimaryPart.CFrame * CFrame.new(0, 0.5, 0));
                                    local u152 = child;

                                    for _, child2 in pairs(child:GetChildren()) do
                                        local v153;

                                        if child2.Name:find("Up") then
                                            local ghit = u124.ghit;

                                            if not ghit then
                                                local RaycastParams_new_ret = RaycastParams.new();
                                                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                                                RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Thrown, Adjusted, workspace:FindFirstChild("Live") };
                                                ghit = typeof(u124.gpos) == "Vector3" and workspace:Raycast(u124.gpos + Vector3.new(0, 2, 0), Vector3.new(0, -8, 0), RaycastParams_new_ret) or workspace:Raycast(Adjusted.PrimaryPart.Position + Vector3.new(0, 4, 0), Vector3.new(0, -40, 0), RaycastParams_new_ret);

                                                if ghit then
                                                    ghit = ghit.Instance;
                                                end;

                                                u124.ghit = ghit;
                                            end;

                                            if ghit then
                                                child2.Color = ghit.Color;
                                                child2.Material = ghit.Material;

                                                if require(game.ReplicatedStorage.Destruction).IsDestructible(ghit) then
                                                    v153 = child2;

                                                    for _, child3 in ipairs(child2.Parent:GetChildren()) do
                                                        if child3:IsA("MeshPart") and (child3.Name:find("Lower") and not child3:FindFirstChild("DirtVeil")) then
                                                            local v154 = child3:Clone();
                                                            local v155 = child3;

                                                            for _, child4 in ipairs(v154:GetChildren()) do
                                                                if not child4:IsA("SurfaceAppearance") then
                                                                    child4:Destroy();
                                                                end;
                                                            end;

                                                            v154.Name = "DirtVeil";
                                                            v154.Size = v155.Size * 1.01;
                                                            v154.CFrame = v155.CFrame;
                                                            v154.Transparency = 0.45;
                                                            v154.Anchored = false;
                                                            v154.Massless = true;
                                                            v154.CanCollide = false;
                                                            v154.CanQuery = false;
                                                            v154.CanTouch = false;
                                                            v154.CastShadow = false;
                                                            local v156 = v155:FindFirstChildOfClass("SurfaceAppearance");

                                                            if v156 then
                                                                v156:Destroy();
                                                            end;

                                                            v155.Material = Enum.Material.Rock;
                                                            v155.Color = ghit.Color;
                                                            local WeldConstraint = Instance.new("WeldConstraint");
                                                            WeldConstraint.Part0 = v155;
                                                            WeldConstraint.Part1 = v154;
                                                            WeldConstraint.Parent = v154;
                                                            v154.Parent = v155;
                                                        end;
                                                    end;
                                                else
                                                    v153 = child2;
                                                end;
                                            else
                                                v153 = child2;
                                            end;
                                        else
                                            v153 = child2;
                                        end;

                                        v153:SetAttribute("CanGoThroughCamera", true);
                                        v153.CanCollide = true;
                                    end;

                                    if u152.Name == "Rock1" then
                                        Weld.C0 = CFrame.new(0, 0, 7.5);
                                        task.delay(0.3, function() -- Line: 1778
                                            -- upvalues: u131 (ref), Adjusted (copy), ts (ref), Weld (copy)
                                            if not u131.IsPlaying then
                                                return Adjusted:Destroy();
                                            end;

                                            ts:Create(Weld, TweenInfo.new(0.2, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
                                                C0 = Weld.C0 * CFrame.new(0, 6.75, 4.5) * CFrame.Angles(-1.5707963267948966, 0, 0)
                                            }):Play();
                                        end);
                                    else
                                        Weld.C0 = CFrame.new(0, 0, 7.5) * CFrame.Angles(0, 3.141592653589793, 0);
                                        task.delay(0.3, function() -- Line: 1784
                                            -- upvalues: u131 (ref), Adjusted (copy), ts (ref), Weld (copy)
                                            if not u131.IsPlaying then
                                                return Adjusted:Destroy();
                                            end;

                                            ts:Create(Weld, TweenInfo.new(0.2, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
                                                C0 = Weld.C0 * CFrame.new(0, 6.75, -4.5) * CFrame.Angles(1.5707963267948966, 0, 0)
                                            }):Play();
                                        end);
                                    end;

                                    task.delay(0.3, function() -- Line: 1790
                                        -- upvalues: u131 (ref), u151 (ref), Adjusted (copy), Shared (ref), u139 (copy), plr (ref), u124 (ref), u130 (ref), u129 (ref), u152 (copy), LifeScale (ref), PlayAttachment (ref)
                                        if not u131.IsPlaying then
                                            return;
                                        end;

                                        if not u151 then
                                            u151 = true;
                                            shared.sfx({
                                                SoundId = "rbxassetid://16433575467",
                                                Volume = 10,
                                                CFrame = Adjusted.PrimaryPart.CFrame
                                            }):Play();
                                            Shared.repfire({
                                                Effect = "Ground Crater",
                                                Seed = math.random(1, 2000000000),
                                                start = require(game.ReplicatedStorage.Destruction).RideGet(u139) + Vector3.new(0, 0.1, 0),
                                                ["end"] = Vector3.new(0, -9, 0),
                                                nosound = true,
                                                nosmoke = true,
                                                sizemult = 1.2,
                                                size = 1.2
                                            });

                                            if plr.Character == u124.char or (u124.hit == plr.Character or (plr.Character.PrimaryPart.Position - Adjusted.PrimaryPart.Position).magnitude <= 25) then
                                                Shared.repfire({
                                                    Effect = "Camshake",
                                                    Intensity = 6
                                                });
                                            end;
                                        end;

                                        local v157 = u130._maid:give(u129.Land:Clone());
                                        v157:SetPrimaryPartCFrame(u152["Lower.002"].CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(-1.5707963267948966, 0, 0));
                                        v157.Parent = workspace.Thrown;
                                        v157:ScaleTo(2.4000000000000004);
                                        LifeScale({
                                            Scale = 0.25,
                                            FX = v157
                                        });
                                        PlayAttachment(v157);
                                        local v158 = u130._maid:give(u129.Up:Clone());
                                        v158:SetPrimaryPartCFrame(u152["Lower.002"].CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(-1.5707963267948966, 0, 0));
                                        v158.Parent = workspace.Thrown;
                                        v158:ScaleTo(2.4000000000000004);
                                        LifeScale({
                                            Scale = 0.5,
                                            FX = v158
                                        });
                                        PlayAttachment(v158);
                                    end);
                                    Weld.Parent = u152.PrimaryPart;
                                end;
                            end;

                            for _, descendant in pairs(Adjusted:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    descendant.CanCollide = false;
                                end;
                            end;

                            for _, descendant in pairs(u144.WindBeams1:GetDescendants()) do
                                if descendant:IsA("Attachment") then
                                    local CFrame2 = descendant.CFrame;
                                    descendant.CFrame = descendant.CFrame * CFrame.new(0, 5, 0);

                                    if descendant.Name == "Attachment1" then
                                        CFrame2 = CFrame2 * CFrame.new(0, 1, 0);
                                    end;

                                    ts:Create(descendant, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                                        CFrame = CFrame2
                                    }):Play();
                                end;
                            end;

                            task.delay(0.175, function() -- Line: 1856
                                -- upvalues: u131 (ref), u130 (ref), u129 (ref), Adjusted (copy), PlayAttachment (ref)
                                if not u131.IsPlaying then
                                    return;
                                end;

                                local v159 = u130._maid:give(u129.SmokePlumeV2:Clone());
                                v159:SetPrimaryPartCFrame(Adjusted.PrimaryPart.CFrame);
                                v159.Parent = workspace.Thrown;
                                v159:ScaleTo(0.75);
                                PlayAttachment(v159);
                                local v160 = u130._maid:give(u129.SmokeRing2:Clone());
                                v160:SetPrimaryPartCFrame(Adjusted.PrimaryPart.CFrame * CFrame.new(0, 3, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                                v160.Parent = workspace.Thrown;
                                v160:ScaleTo(0.75);
                                PlayAttachment(v160);
                            end);
                            task.delay(0.25, function() -- Line: 1872
                                -- upvalues: Adjusted (copy), u144 (copy), PlayTween (ref), u131 (ref), u129 (ref), PlayMesh (ref), u130 (ref)
                                task.delay(0.2, function() -- Line: 1873
                                    -- upvalues: Adjusted (ref), u144 (ref)
                                    for _, descendant in pairs(Adjusted:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant.Enabled = false;
                                        end;
                                    end;

                                    for _, descendant in pairs(u144.Cell:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant.Enabled = false;
                                        end;
                                    end;
                                end);

                                for _, descendant in pairs(u144:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        PlayTween(descendant, {
                                            Time = 0.2,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                            }
                                        });
                                        game:GetService("Debris"):AddItem(descendant, 0.21);
                                    end;
                                end;

                                if not u131.IsPlaying then
                                    return;
                                end;

                                local v161 = u129.Torn:Clone();
                                v161:ScaleTo(0.375);
                                v161:SetPrimaryPartCFrame(Adjusted.PrimaryPart.CFrame * CFrame.new(0, v161.PrimaryPart.Size.Y / 4, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                                PlayMesh({
                                    T = 1,
                                    Model = v161,
                                    Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                                });
                                local v162 = u129.Torn2:Clone();
                                v162:ScaleTo(0.44999999999999996);
                                v162:SetPrimaryPartCFrame(Adjusted.PrimaryPart.CFrame * CFrame.new(0, v161.PrimaryPart.Size.Y / 4, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                                PlayMesh({
                                    T = 1,
                                    Model = v162,
                                    Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine)
                                });
                                local v163 = u130._maid:give(u129.Army:Clone());
                                local v164 = Adjusted.PrimaryPart.CFrame * CFrame.new(0, 5, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                v163:SetPrimaryPartCFrame(v164 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                                v163:ScaleTo(10.5);
                                v163.Parent = workspace.Thrown;
                                PlayMesh({
                                    T = 1,
                                    Model = v163,
                                    Info = TweenInfo.new(0.125, Enum.EasingStyle.Sine)
                                });
                            end);
                        end;

                        local function Arms() -- Line: 1917
                            -- upvalues: char (copy), u129 (copy), ts (ref), PlayMesh (ref), u130 (copy), PlayAttachment (ref), RaiseZIndex (ref), rnum (ref), PrimaryPart (copy)
                            local v165 = char:FindFirstChild("Left Arm");
                            local v166 = char:FindFirstChild("Right Arm");

                            if v165 and v166 then
                                for _, v in pairs({ v165, v166 }) do
                                    local u167 = u129.Army:Clone();
                                    local Weld = Instance.new("Weld");
                                    Weld.Part0 = u167.PrimaryPart;
                                    Weld.Part1 = v;
                                    u167:ScaleTo(0.7);
                                    Weld.Parent = u167.PrimaryPart;
                                    local u168 = v;

                                    for _, child in pairs(u167:GetChildren()) do
                                        child.Anchored = false;
                                        child.CanCollide = false;
                                        child.Massless = true;
                                    end;

                                    u167.Parent = workspace.Thrown;
                                    Weld.C0 = CFrame.new(0, -1, 0);
                                    ts:Create(Weld, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                        C0 = CFrame.new(0, 0.7, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                                    }):Play();
                                    PlayMesh({
                                        T = 1,
                                        Skip = true,
                                        Model = u167,
                                        Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
                                    });
                                    task.delay(0.3, function() -- Line: 1939
                                        -- upvalues: u167 (copy), Weld (copy)
                                        u167:Destroy();
                                        Weld:Destroy();
                                    end);
                                    local u169 = u129.Army:Clone();

                                    for _, child in pairs(u169:GetChildren()) do
                                        child.Anchored = false;
                                        child.CanCollide = false;
                                        child.Massless = true;
                                    end;

                                    local Weld2 = Instance.new("Weld");
                                    Weld2.Part0 = u169.PrimaryPart;
                                    Weld2.Part1 = u168;
                                    u169:ScaleTo(1.5);
                                    Weld2.Parent = u169.PrimaryPart;
                                    u169.Parent = workspace.Thrown;
                                    Weld2.C0 = CFrame.new(0, -1, 0);
                                    ts:Create(Weld2, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                        C0 = CFrame.new(0, 0.7, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                                    }):Play();
                                    PlayMesh({
                                        T = 1,
                                        EndT = 1,
                                        Skip = true,
                                        Model = u169,
                                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                                    });
                                    task.delay(0.1, function() -- Line: 1959
                                        -- upvalues: u169 (copy), Weld2 (copy)
                                        u169:Destroy();
                                        Weld2:Destroy();
                                    end);
                                    local u170 = u130._maid:give(u129.Warning:Clone());
                                    local Weld3 = Instance.new("Weld");
                                    Weld3.Part0 = u170.PrimaryPart;
                                    Weld3.Part1 = u168;
                                    u170:ScaleTo(0.5);
                                    Weld3.C0 = CFrame.new(0, 0.5, 0);
                                    Weld3.Parent = u170.PrimaryPart;
                                    u170.Parent = workspace.Thrown;
                                    PlayAttachment(u170);
                                    task.delay(1, function() -- Line: 1973
                                        -- upvalues: u170 (copy)
                                        u170:Destroy();
                                    end);
                                    task.delay(0, function() -- Line: 1977
                                        -- upvalues: u130 (ref), u129 (ref), u168 (copy), RaiseZIndex (ref), PlayAttachment (ref), rnum (ref), PlayMesh (ref)
                                        local u171 = u130._maid:give(u129.Land:Clone());
                                        local Weld4 = Instance.new("Weld");
                                        Weld4.Part0 = u171.PrimaryPart;
                                        Weld4.Part1 = u168;
                                        RaiseZIndex({
                                            Count = 1,
                                            FX = u171
                                        });
                                        u171:ScaleTo(1.7);
                                        Weld4.C0 = CFrame.new(0, 0.7, 0);
                                        Weld4.Parent = u171.PrimaryPart;
                                        u171.Parent = workspace.Thrown;
                                        PlayAttachment(u171);
                                        task.delay(0.65, function() -- Line: 1988
                                            -- upvalues: u171 (copy)
                                            u171:Destroy();
                                        end);
                                        local u172 = u130._maid:give(u129.Up:Clone());
                                        local Weld5 = Instance.new("Weld");
                                        Weld5.Part0 = u172.PrimaryPart;
                                        Weld5.Part1 = u168;
                                        RaiseZIndex({
                                            Count = 0.5,
                                            FX = u172
                                        });
                                        u172:ScaleTo(0.35);
                                        Weld5.C0 = CFrame.new(0, 0.7, 0);
                                        Weld5.Parent = u171.PrimaryPart;
                                        u172.Parent = workspace.Thrown;
                                        PlayAttachment(u172);
                                        task.delay(0.65, function() -- Line: 2002
                                            -- upvalues: u172 (copy)
                                            u172:Destroy();
                                        end);

                                        for i = 1, 2 do
                                            local v173 = u129.WindTime:Clone();
                                            v173:ScaleTo(rnum(0.15, 0.35));
                                            local v174 = {
                                                T = 0.9,
                                                Model = v173
                                            };
                                            local v175 = u168.CFrame * CFrame.new(0, -1, 0);
                                            local CFrame_Angles = CFrame.Angles;
                                            local v176 = rnum(-15, -15);
                                            local math_rad_ret = math.rad(v176);
                                            local v177 = rnum(0, 360);
                                            local math_rad_ret2 = math.rad(v177);
                                            local v178 = rnum(-15, -15);
                                            v174.Anchor = v175 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v178)));
                                            v174.Info = TweenInfo.new(rnum(0.1, 0.25), Enum.EasingStyle.Sine);
                                            PlayMesh(v174);
                                            local _ = i;
                                        end;
                                    end);
                                end;

                                task.delay(0, function() -- Line: 2014
                                    -- upvalues: u130 (ref), u129 (ref), PrimaryPart (ref), PlayAttachment (ref), PlayMesh (ref), rnum (ref)
                                    local v179 = u130._maid:give(u129.General:Clone());
                                    v179:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.45, -2) * CFrame.Angles(1.5707963267948966, 0, 0));
                                    v179:ScaleTo(0.45);
                                    v179.Parent = workspace.Thrown;
                                    PlayAttachment(v179);
                                    local v180 = u129.Tets1:Clone();
                                    v180:ScaleTo(0.5);
                                    local v181 = {
                                        T = 1,
                                        Model = v180
                                    };
                                    local v182 = v179.PrimaryPart.CFrame * CFrame.new(0, 0, -0.3);
                                    local CFrame_Angles = CFrame.Angles;
                                    local v183 = rnum(0, 360);
                                    v181.Anchor = v182 * CFrame_Angles(1.5707963267948966, math.rad(v183), 0);
                                    v181.Info = TweenInfo.new(0.2, Enum.EasingStyle.Quad);
                                    PlayMesh(v181);
                                    local v184 = u129.Tets1:Clone();
                                    v184:ScaleTo(0.6);
                                    local v185 = {
                                        T = 1,
                                        Model = v184
                                    };
                                    local v186 = v179.PrimaryPart.CFrame * CFrame.new(0, 0, -0.2);
                                    local CFrame_Angles2 = CFrame.Angles;
                                    local v187 = rnum(0, 360);
                                    v185.Anchor = v186 * CFrame_Angles2(1.5707963267948966, math.rad(v187), 0);
                                    v185.Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine);
                                    PlayMesh(v185);
                                end);
                            end;
                        end;

                        if u124.RockDistance then
                            Rock();
                        else
                            Arms();
                        end;
                    end;

                    return CONTINUE;
                end;

                local u188 = cs:GetTagged("grave" .. rockid)[1];

                if u188 and (u188.Parent and u188.PrimaryPart) then
                    if u188:FindFirstChild("RideHold") then
                        Shared.RideCapture(u188.PrimaryPart, 3);
                    end;

                    local function Ensnare() -- Line: 996
                        -- upvalues: u188 (copy), u130 (copy), u129 (copy), LifeScale (ref), PlayAttachment (ref), rnum (ref), PlayMesh (ref), plr (ref), u124 (copy), Shared (ref), scTween (copy), PlayTween (ref)
                        if u188 then
                            shared.sfx({
                                SoundId = "rbxassetid://16433702828",
                                Volume = 5,
                                CFrame = u188.PrimaryPart.CFrame
                            }):Play();
                        end;

                        task.delay(0.175, function() -- Line: 1005
                            -- upvalues: u130 (ref), u129 (ref), u188 (ref), LifeScale (ref), PlayAttachment (ref), rnum (ref), PlayMesh (ref)
                            local v189 = u130._maid:give(u129.SmokePlumeV2:Clone());
                            v189:SetPrimaryPartCFrame(u188.PrimaryPart.CFrame);
                            v189.Parent = workspace.Thrown;
                            v189:ScaleTo(0.75);
                            LifeScale({
                                Scale = 0.3,
                                FX = v189
                            });
                            PlayAttachment(v189);
                            local v190 = u130._maid:give(u129.SmokeRing2:Clone());
                            v190:SetPrimaryPartCFrame(u188.PrimaryPart.CFrame * CFrame.new(0, 3, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                            v190.Parent = workspace.Thrown;
                            v190:ScaleTo(0.75);
                            LifeScale({
                                Scale = 0.3,
                                FX = v190
                            });
                            PlayAttachment(v190);
                            local v191 = u129.Hit:Clone();
                            v191:SetPrimaryPartCFrame(u188.PrimaryPart.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                            v191.Parent = workspace.Thrown;
                            v191:ScaleTo(1.5);
                            LifeScale({
                                Scale = 0.6,
                                FX = v191
                            });
                            PlayAttachment(v191);
                            task.delay(0, function() -- Line: 1032
                                -- upvalues: u188 (ref), u130 (ref), u129 (ref), LifeScale (ref), PlayAttachment (ref), rnum (ref), PlayMesh (ref)
                                for _, child in pairs(u188:GetChildren()) do
                                    if child.Name == "Rock1" or child.Name == "Rock2" then
                                        local v192 = u130._maid:give(u129.Land:Clone());
                                        v192:SetPrimaryPartCFrame(child["Lower.002"].CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(-1.5707963267948966, 0, 0));
                                        v192.Parent = workspace.Thrown;
                                        v192:ScaleTo(2.4000000000000004);
                                        LifeScale({
                                            Scale = 0.25,
                                            FX = v192
                                        });
                                        PlayAttachment(v192);
                                        local v193 = u130._maid:give(u129.Up:Clone());
                                        v193:SetPrimaryPartCFrame(child["Lower.002"].CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(-1.5707963267948966, 0, 0));
                                        v193.Parent = workspace.Thrown;
                                        v193:ScaleTo(2.4000000000000004);
                                        LifeScale({
                                            Scale = 0.5,
                                            FX = v193
                                        });
                                        PlayAttachment(v193);
                                    end;
                                end;

                                for i = 1, 4 do
                                    local v194 = u129.WindTime:Clone();
                                    v194:ScaleTo(rnum(0.7, 1.2));
                                    local v195 = {
                                        T = 0.9,
                                        Model = v194
                                    };
                                    local v196 = u188.PrimaryPart.CFrame * CFrame.new(0, 5, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local v197 = rnum(0, 360);
                                    local math_rad_ret = math.rad(v197);
                                    local v198 = rnum(-15, -15);
                                    v195.Anchor = v196 * CFrame_Angles(1.5707963267948966, math_rad_ret, (math.rad(v198)));
                                    v195.Info = TweenInfo.new(rnum(0.1, 0.25), Enum.EasingStyle.Sine);
                                    PlayMesh(v195);
                                    local _ = i;
                                end;

                                task.wait(0.15);

                                for i = 1, 4 do
                                    local v199 = u129.WindTime:Clone();
                                    v199:ScaleTo(rnum(0.5, 1));
                                    local v200 = {
                                        T = 0.9,
                                        Model = v199
                                    };
                                    local v201 = u188.PrimaryPart.CFrame * CFrame.new(0, 5, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local v202 = rnum(-15, -15);
                                    local math_rad_ret = math.rad(v202);
                                    local v203 = rnum(0, 360);
                                    local math_rad_ret2 = math.rad(v203);
                                    local v204 = rnum(-15, -15);
                                    v200.Anchor = v201 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v204)));
                                    v200.Info = TweenInfo.new(rnum(0.1, 0.25), Enum.EasingStyle.Sine);
                                    PlayMesh(v200);
                                    local _ = i;
                                end;

                                local v205 = u130._maid:give(u129.General:Clone());
                                v205:SetPrimaryPartCFrame(u188.PrimaryPart.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                                v205:ScaleTo(1.5);
                                v205.Parent = workspace.Thrown;
                                PlayAttachment(v205);
                                local v206 = u129.ItsWindTime:Clone();
                                v206:ScaleTo(1.0499999999999998);
                                v206:SetPrimaryPartCFrame(u188.PrimaryPart.CFrame * CFrame.new(0, 3, 0) * CFrame.Angles(0, 0, 0));
                                PlayMesh({
                                    T = 1,
                                    Model = v206,
                                    Info = TweenInfo.new(0.5, Enum.EasingStyle.Sine)
                                });
                            end);
                            task.wait(0.1);
                            local v207 = u130._maid:give(u129.SmokePlumeV2:Clone());
                            v207:SetPrimaryPartCFrame(u188.PrimaryPart.CFrame * CFrame.new(0, 0, 15));
                            v207.Parent = workspace.Thrown;
                            v207:ScaleTo(0.44999999999999996);
                            LifeScale({
                                Scale = 0.7,
                                FX = v207
                            });
                            PlayAttachment(v207);
                            local v208 = u130._maid:give(u129.SmokePlumeV2:Clone());
                            v208:SetPrimaryPartCFrame(u188.PrimaryPart.CFrame * CFrame.new(0, 0, -15));
                            v208.Parent = workspace.Thrown;
                            v208:ScaleTo(0.44999999999999996);
                            LifeScale({
                                Scale = 0.7,
                                FX = v208
                            });
                            PlayAttachment(v208);
                        end);
                        task.wait(0.2);

                        if plr.Character == u124.char or (u124.hit == plr.Character or (plr.Character.PrimaryPart.Position - u188.PrimaryPart.Position).magnitude <= 10) then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 3
                            });
                        end;

                        local v209 = u130._maid:give(u129.General:Clone());
                        v209:SetPrimaryPartCFrame(u188.PrimaryPart.CFrame * CFrame.new(0, 5, 0));
                        v209.Parent = workspace.Thrown;
                        v209:ScaleTo(1.2);
                        PlayAttachment(v209);
                        local v210 = u129.Hit:Clone();
                        v210:SetPrimaryPartCFrame(u188.PrimaryPart.CFrame * CFrame.new(0, 5, 0));
                        v210.Parent = workspace.Thrown;
                        v210:ScaleTo(1.5);
                        LifeScale({
                            Scale = 0.6,
                            FX = v210
                        });
                        PlayAttachment(v210);
                        task.delay(2, function() -- Line: 1133
                            -- upvalues: u188 (ref)
                            u188:Destroy();
                        end);

                        for _, child in pairs(u188:GetChildren()) do
                            if child.Name == "Rock1" or child.Name == "Rock2" then
                                local Weld = child.PrimaryPart:FindFirstChild("Weld");
                                scTween(u188.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Sine), u188.PrimaryPart.CFrame * CFrame.new(0, 0.5, 0));

                                if child.Name == "Rock1" or child.Name == "Rock2" then
                                    local v211 = child.Name == "Rock2" and -1 or 1;
                                    local v212 = {
                                        EasingStyle = "Spring",
                                        EasingDireciton = "InOut",
                                        Time = rnum(4, 6) / 1.5
                                    };
                                    local v213 = {};
                                    local v214 = Weld.C0 * CFrame.new(0, 10, rnum(1, 5) * v211);
                                    local CFrame_Angles = CFrame.Angles;
                                    local v215 = rnum(45, 60);
                                    local v216 = math.rad(v215) * v211;
                                    local v217 = rnum(-10, 10);
                                    local math_rad_ret = math.rad(v217);
                                    local v218 = rnum(-20, 20);
                                    v213.C0 = v214 * CFrame_Angles(v216, math_rad_ret, (math.rad(v218)));
                                    v212.Goal = v213;
                                    PlayTween(Weld, v212);
                                end;
                            end;
                        end;
                    end;

                    local function Finisher(u219) -- Line: 1156
                        -- upvalues: u129 (copy), u188 (copy), scTween (copy), u130 (copy), LifeScale (ref), PlayAttachment (ref), RaiseZIndex (ref), PlayMesh (ref), PrimaryPart (copy), Able (ref), rnum (ref), ts (ref), Shared (ref), plr (ref), smartEmit (ref), u124 (copy), uis__1063 (ref), u128 (copy)
                        local u220 = u129.untitled:Clone();
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = u220.PrimaryPart;
                        Weld.Part1 = u188.PrimaryPart;
                        Weld.Parent = u220.PrimaryPart;
                        local u221 = u219 and 0.5 or 1;

                        for _, descendant in pairs(u220:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.Anchored = false;
                            end;
                        end;

                        local v222 = u219 and 0 or 27;
                        Weld.C0 = CFrame.new(0, -1.5, 0);
                        u220["Stone Under"].Color = u188.Rock1["Up.003"].Color;
                        u220["Stone Under"].Material = u188.Rock1["Up.003"].Material;

                        if u219 then
                            for _, descendant in pairs(u220:GetDescendants()) do
                                if descendant:IsA("BasePart") then
                                    descendant.Transparency = 1;
                                    descendant.CanCollide = false;
                                end;
                            end;
                        end;

                        u220.Parent = workspace.Thrown;
                        shared.sfx({
                            SoundId = "rbxassetid://16702467847",
                            Volume = 6,
                            Parent = u220.PrimaryPart
                        }):Play();
                        shared.sfx({
                            SoundId = "rbxassetid://11611408963",
                            PlaybackSpeed = 0.6,
                            Volume = 7,
                            Parent = u220.PrimaryPart
                        }):Play();
                        local CFrame2 = u188.PrimaryPart.CFrame;
                        local u223 = u219 and 0 or 1;
                        local u224 = u219 and (CFrame2:PointToObjectSpace(u188.Rock1["Up.003"].Position).Y or 0) or 0;

                        local function Core() -- Line: 1195
                            -- upvalues: u219 (copy), CFrame2 (copy), u224 (copy), u188 (ref)
                            if u219 then
                                return CFrame2 * CFrame.new(0, u224, 0);
                            end;

                            return u188.PrimaryPart.CFrame;
                        end;

                        local function PillCore() -- Line: 1199
                            -- upvalues: u219 (copy), CFrame2 (copy), u224 (copy), u188 (ref), u220 (copy)
                            if not u219 then
                                return u220.PrimaryPart.CFrame;
                            end;

                            if u219 then
                                return CFrame2 * CFrame.new(0, u224, 0);
                            end;

                            return u188.PrimaryPart.CFrame;
                        end;

                        if not u219 then
                            scTween(u188.PrimaryPart, TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), CFrame2 * CFrame.new(0, v222, 0));
                        end;

                        local u225 = u130._maid:give(Instance.new("NumberValue"));
                        u225.Value = u188:GetScale();
                        local Value = u225.Value;
                        local u226 = Vector3.new(0, 0, 0);

                        local function bb(p227) -- Line: 1211
                            -- upvalues: u188 (ref), u225 (copy), u219 (copy), CFrame2 (copy), u224 (copy), Value (copy), u226 (ref), u220 (copy), Weld (copy)
                            u188:ScaleTo(u225.Value);

                            if u219 and u188.PrimaryPart then
                                u188.PrimaryPart.CFrame = CFrame2 * CFrame.new(0, u224 * (1 - u225.Value / Value), 0) + u226;
                            end;

                            u220:ScaleTo(0.062 * u225.Value);
                            local _ = p227 == nil;
                            Weld.C0 = CFrame.new(0, -1.5 * u225.Value, 0);
                        end;

                        u130._maid:give(u225.Changed:Connect(bb));
                        bb(true);
                        task.spawn(function() -- Line: 1223
                            -- upvalues: u221 (copy), u130 (ref), u129 (ref), u219 (copy), CFrame2 (copy), u224 (copy), u188 (ref), u223 (copy), LifeScale (ref), PlayAttachment (ref), u225 (copy), RaiseZIndex (ref), PlayMesh (ref), PrimaryPart (ref), u220 (copy), Able (ref), rnum (ref), ts (ref)
                            task.wait(0.07 * u221);
                            local v228 = u130._maid:give(u129.Hit:Clone());
                            local v229;

                            if u219 then
                                v229 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v229 = u188.PrimaryPart.CFrame;
                            end;

                            v228:SetPrimaryPartCFrame(v229 * CFrame.new(0, 5 * u223, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                            v228.Parent = workspace.Thrown;
                            v228:ScaleTo(2);
                            LifeScale({
                                Scale = 0.3,
                                FX = v228
                            });
                            PlayAttachment(v228);
                            local v230 = u130._maid:give(u129.General:Clone());
                            local v231;

                            if u219 then
                                v231 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v231 = u188.PrimaryPart.CFrame;
                            end;

                            v230:SetPrimaryPartCFrame(v231 * CFrame.new(0, 7 * u223, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                            v230.Parent = workspace.Thrown;
                            v230:ScaleTo(1.8);
                            PlayAttachment(v230);
                            LifeScale({
                                Scale = 3,
                                FX = v230
                            });
                            local v232 = u130._maid:give(u129.Land:Clone());
                            local v233;

                            if u219 then
                                v233 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v233 = u188.PrimaryPart.CFrame;
                            end;

                            v232:SetPrimaryPartCFrame(v233 * CFrame.new(0, 5 * u223, 0) * CFrame.Angles(-1.5707963267948966, 0, 0));
                            v232.Parent = workspace.Thrown;
                            v232:ScaleTo(16 * u225.Value);
                            LifeScale({
                                Scale = 0.75,
                                FX = v232
                            });
                            PlayAttachment(v232);
                            RaiseZIndex({
                                Count = 4,
                                FX = v232
                            });

                            if not u219 then
                                local v234 = u130._maid:give(u129.SmokePlumeV2:Clone());
                                local v235;

                                if u219 then
                                    v235 = CFrame2 * CFrame.new(0, u224, 0);
                                else
                                    v235 = u188.PrimaryPart.CFrame;
                                end;

                                v234:SetPrimaryPartCFrame(v235 * CFrame.new(0, 0, 0));
                                v234.Parent = workspace.Thrown;
                                v234:ScaleTo(0.7 * u225.Value);
                                LifeScale({
                                    Scale = 0.8,
                                    FX = v234
                                });
                                PlayAttachment(v234);
                            end;

                            local v236 = u129.Bottom:Clone();
                            v236:ScaleTo(5);
                            local v237 = {
                                T = 0.7,
                                Model = v236
                            };
                            local v238;

                            if u219 then
                                v238 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v238 = u188.PrimaryPart.CFrame;
                            end;

                            v237.Anchor = v238 * CFrame.new(0, 6 * u223, 0) * CFrame.Angles(3.141592653589793, 0, 0);
                            v237.Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine);
                            PlayMesh(v237);
                            local v239 = u129.MainWave2:Clone();
                            local v240;

                            if u219 then
                                v240 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v240 = u188.PrimaryPart.CFrame;
                            end;

                            v239:SetPrimaryPartCFrame(v240 * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                            v239:ScaleTo(0.7);
                            PlayMesh({
                                T = 0.7,
                                EndT = 1,
                                Model = v239,
                                Info = TweenInfo.new(0.12, Enum.EasingStyle.Circular)
                            });
                            local v241 = u129.MainWave2:Clone();
                            local v242;

                            if u219 then
                                v242 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v242 = u188.PrimaryPart.CFrame;
                            end;

                            v241:SetPrimaryPartCFrame(v242 * CFrame.new(0, -1, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                            v241:ScaleTo(0.7);
                            PlayMesh({
                                T = 0,
                                EndT = 0,
                                Model = v241,
                                Info = TweenInfo.new(0.08, Enum.EasingStyle.Circular)
                            });
                            local v243 = u130._maid:give(u129.General:Clone());
                            v243:SetPrimaryPartCFrame(v236.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0));
                            v243.Parent = workspace.Thrown;
                            v243:ScaleTo(1.5);
                            PlayAttachment(v243);
                            local v244 = u130._maid:give(u129.Perp:Clone());
                            local v245;

                            if u219 then
                                v245 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v245 = u188.PrimaryPart.CFrame;
                            end;

                            v244:SetPrimaryPartCFrame(v245 * CFrame.new(0, 4 * u223, 0) * CFrame.Angles(0, 0, 0));
                            v244.Parent = workspace.Thrown;
                            v244:ScaleTo(4);
                            LifeScale({
                                Scale = 0.5,
                                FX = v244
                            });
                            PlayAttachment(v244);
                            task.delay(0.4 * u221, function() -- Line: 1286
                                -- upvalues: LifeScale (ref), u188 (ref), u220 (ref), Able (ref), u221 (ref)
                                LifeScale({
                                    Scale = 0.5,
                                    FX = u188
                                });
                                LifeScale({
                                    Scale = 0.5,
                                    FX = u220
                                });
                                Able({
                                    On = true,
                                    FX = u188
                                });
                                Able({
                                    On = true,
                                    FX = u220
                                });
                                task.wait(0.7 * u221);
                                Able({
                                    On = false,
                                    FX = u188
                                });
                                Able({
                                    On = false,
                                    FX = u220
                                });
                            end);
                            local v246 = tick();

                            while tick() - v246 < 0.5 * u221 do
                                if not u219 then
                                    local v247 = u129.Brother:Clone();
                                    local v248;

                                    if u219 then
                                        if u219 then
                                            v248 = CFrame2 * CFrame.new(0, u224, 0);
                                        else
                                            v248 = u188.PrimaryPart.CFrame;
                                        end;
                                    else
                                        v248 = u220.PrimaryPart.CFrame;
                                    end;

                                    v247:SetPrimaryPartCFrame(v248 * CFrame.new(0, 0, 0));
                                    v247:ScaleTo(0.5);
                                    PlayMesh({
                                        T = 1,
                                        Skip = true,
                                        Model = v247,
                                        Info = TweenInfo.new(0.4, Enum.EasingStyle.Sine)
                                    });
                                    local v249 = u129.Brother2:Clone();
                                    local v250;

                                    if u219 then
                                        if u219 then
                                            v250 = CFrame2 * CFrame.new(0, u224, 0);
                                        else
                                            v250 = u188.PrimaryPart.CFrame;
                                        end;
                                    else
                                        v250 = u220.PrimaryPart.CFrame;
                                    end;

                                    local v251 = v250 * CFrame.new(0, 7 * u223, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    v249:SetPrimaryPartCFrame(v251 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                                    v249:ScaleTo(0.5);
                                    PlayMesh({
                                        EndT = 1,
                                        T = 1,
                                        Skip = true,
                                        Model = v249,
                                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                                    });
                                end;

                                for i = 1, 2 do
                                    local v252 = u129.WindTime:Clone();
                                    v252:ScaleTo(rnum(0.8, 1.4));
                                    local v253 = {
                                        T = 0.9,
                                        Model = v252
                                    };
                                    local v254;

                                    if u219 then
                                        v254 = CFrame2 * CFrame.new(0, u224, 0);
                                    else
                                        v254 = u188.PrimaryPart.CFrame;
                                    end;

                                    local v255 = v254 * CFrame.new(0, rnum(-7, 7), 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local v256 = rnum(-15, 15);
                                    local math_rad_ret = math.rad(v256);
                                    local v257 = rnum(0, 360);
                                    local math_rad_ret2 = math.rad(v257);
                                    local v258 = rnum(-15, 15);
                                    v253.Anchor = v255 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v258)));
                                    v253.Info = TweenInfo.new(rnum(0.1, 0.25), Enum.EasingStyle.Sine);
                                    PlayMesh(v253);
                                    local _ = i;
                                end;

                                if not u219 then
                                    local v259 = u129.Bru:Clone();
                                    local v260;

                                    if u219 then
                                        if u219 then
                                            v260 = CFrame2 * CFrame.new(0, u224, 0);
                                        else
                                            v260 = u188.PrimaryPart.CFrame;
                                        end;
                                    else
                                        v260 = u220.PrimaryPart.CFrame;
                                    end;

                                    local v261 = v260 * CFrame.new(0, 7 * u223, 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    v259:SetPrimaryPartCFrame(v261 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                                    v259:ScaleTo(rnum(0.7, 0.9));
                                    local v262 = {
                                        T = 0.9,
                                        Model = v259
                                    };
                                    local v263;

                                    if u219 then
                                        v263 = CFrame2 * CFrame.new(0, u224, 0);
                                    else
                                        v263 = u188.PrimaryPart.CFrame;
                                    end;

                                    local CFrame_Angles2 = CFrame.Angles;
                                    local v264 = rnum(-15, 15);
                                    local math_rad_ret = math.rad(v264);
                                    local v265 = rnum(0, 360);
                                    local math_rad_ret2 = math.rad(v265);
                                    local v266 = rnum(-15, 15);
                                    v262.Anchor = v263 * CFrame_Angles2(math_rad_ret, math_rad_ret2, (math.rad(v266)));
                                    v262.Info = TweenInfo.new(rnum(0.1, 0.25), Enum.EasingStyle.Sine);
                                    PlayMesh(v262);
                                end;

                                task.wait(0.1 * u221);
                            end;

                            local v267 = u130._maid:give(u129.Whirl:Clone());
                            local v268;

                            if u219 then
                                v268 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v268 = u188.PrimaryPart.CFrame;
                            end;

                            v267:SetPrimaryPartCFrame(v268 * CFrame.new(0, 2 * u223, 0));
                            v267:ScaleTo(1.4);
                            LifeScale({
                                Scale = 0.7,
                                FX = v267
                            });
                            v267.Parent = workspace.Thrown;
                            PlayAttachment(v267);
                            local u269 = u130._maid:give(Instance.new("NumberValue"));
                            u269.Value = 0.8;
                            ts:Create(u269, TweenInfo.new(1 * u221, Enum.EasingStyle.Sine), {
                                Value = 0.2
                            }):Play();
                            task.spawn(function() -- Line: 1346
                                -- upvalues: u129 (ref), rnum (ref), u269 (copy), PlayMesh (ref), u219 (ref), CFrame2 (ref), u224 (ref), u188 (ref), u223 (ref), u221 (ref)
                                for i = 1, 12 do
                                    local v270 = u129.ReverseWindTime:Clone();
                                    v270:ScaleTo(rnum(u269.Value, u269.Value * 2));
                                    local v271 = {
                                        T = 0.9,
                                        Model = v270
                                    };
                                    local v272;

                                    if u219 then
                                        v272 = CFrame2 * CFrame.new(0, u224, 0);
                                    else
                                        v272 = u188.PrimaryPart.CFrame;
                                    end;

                                    local v273 = v272 * CFrame.new(0, rnum(0, 7) - 3.5 * (1 - u223), 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local v274 = rnum(-15, 15);
                                    local math_rad_ret = math.rad(v274);
                                    local v275 = rnum(0, 360);
                                    local math_rad_ret2 = math.rad(v275);
                                    local v276 = rnum(-15, 15);
                                    v271.Anchor = v273 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v276)));
                                    v271.Info = TweenInfo.new(rnum(0.1, 0.25), Enum.EasingStyle.Sine);
                                    PlayMesh(v271);
                                    task.wait(0.05 * u221);
                                    local _ = i;
                                end;
                            end);
                            task.wait(0.3 * u221);
                            local v277 = u130._maid:give(u129.Warning:Clone());
                            v277.Part.Anchored = true;
                            local v278;

                            if u219 then
                                v278 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v278 = u188.PrimaryPart.CFrame;
                            end;

                            v277:SetPrimaryPartCFrame(v278 * CFrame.new(0, 4 * u223, 0));
                            v277:ScaleTo(5);
                            RaiseZIndex({
                                Count = 3,
                                FX = v277
                            });
                            v277.Parent = workspace.Thrown;
                            PlayAttachment(v277);
                            task.wait(0.4 * u221);
                            local v279 = u130._maid:give(u129.Warning:Clone());
                            v279.Part.Anchored = true;
                            local v280;

                            if u219 then
                                v280 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v280 = u188.PrimaryPart.CFrame;
                            end;

                            v279:SetPrimaryPartCFrame(v280 * CFrame.new(0, 2.5 * u223, 0));
                            v279:ScaleTo(3.8);
                            RaiseZIndex({
                                Count = 3,
                                FX = v279
                            });
                            LifeScale({
                                Scale = 0.65,
                                FX = v279
                            });
                            v279.Parent = workspace.Thrown;
                            PlayAttachment(v279);
                            task.wait(0.135 * u221);
                            local v281 = u130._maid:give(u129.Warning:Clone());
                            v281.Part.Anchored = true;
                            local v282;

                            if u219 then
                                v282 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v282 = u188.PrimaryPart.CFrame;
                            end;

                            v281:SetPrimaryPartCFrame(v282 * CFrame.new(0, 2 * u223, 0));
                            v281:ScaleTo(2.8);
                            RaiseZIndex({
                                Count = 3,
                                FX = v281
                            });
                            LifeScale({
                                Scale = 0.35,
                                FX = v281
                            });
                            v281.Parent = workspace.Thrown;
                            PlayAttachment(v281);
                        end);
                        task.delay(0.3 * u221, function() -- Line: 1387
                            -- upvalues: u188 (ref)
                            shared.sfx({
                                SoundId = "rbxassetid://16707909479",
                                Volume = 10,
                                Parent = u188.PrimaryPart
                            }):Play();
                        end);

                        if u219 then
                            local v283 = os.clock() + 0.82;
                            local v284 = nil;

                            while os.clock() < v283 do
                                if not v284 and v283 - os.clock() <= 0.3 then
                                    v284 = ts:Create(u225, TweenInfo.new(0.6, Enum.EasingStyle.Linear), {
                                        Value = Value * 0.01
                                    });
                                    v284:Play();
                                end;

                                local v285 = 0.2 + 0.4 * (1 - (v283 - os.clock()) / 0.82);
                                local v286 = rnum(-v285, v285);
                                local v287 = rnum(-v285, v285) * 0.5;
                                u226 = Vector3.new(v286, v287, rnum(-v285, v285));
                                u188.PrimaryPart.CFrame = CFrame2 * CFrame.new(0, u224 * (1 - u225.Value / Value), 0) + u226;
                                task.wait();
                            end;

                            if v284 then
                                v284:Cancel();
                            end;

                            u226 = Vector3.new(0, 0, 0);
                            u188.PrimaryPart.CFrame = CFrame2 * CFrame.new(0, u224 * (1 - u225.Value / Value), 0);

                            for _, descendant in pairs(u188:GetDescendants()) do
                                if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                                    descendant.Transparency = 1;
                                elseif descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or (descendant:IsA("Light") or descendant:IsA("Highlight")))) then
                                    descendant.Enabled = false;
                                end;
                            end;

                            local repfire = Shared.repfire;
                            local v288 = {
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000)
                            };
                            local v289;

                            if u219 then
                                v289 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v289 = u188.PrimaryPart.CFrame;
                            end;

                            v288.start = v289.Position;
                            v288["end"] = Vector3.new(0, -30, 0);
                            v288.nosound = true;
                            v288.nosmoke = true;
                            v288.sizemult = 1.6;
                            v288.size = 1.8;
                            repfire(v288);
                            local Part = Instance.new("Part");
                            Part.Anchored = true;
                            Part.CanCollide = false;
                            Part.CanQuery = false;
                            Part.CanTouch = false;
                            Part.Transparency = 1;
                            Part.Size = Vector3.new(1, 1, 1);
                            local CFrame_new = CFrame.new;
                            local v290;

                            if u219 then
                                v290 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v290 = u188.PrimaryPart.CFrame;
                            end;

                            Part.CFrame = CFrame_new(v290.Position);
                            Part.Parent = workspace.Thrown;
                            local Attachment = Instance.new("Attachment");
                            Attachment.Parent = Part;
                            local ColorSequence_new_ret = ColorSequence.new(u188.Rock1["Up.003"].Color);
                            local v291 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 5 or 10;

                            for _, v in ipairs({ "Smoke", "UpSmoke" }) do
                                local v292 = game.ReplicatedStorage.Resources[v]:Clone();
                                v292.Color = ColorSequence_new_ret;
                                shared.resizeparticle(v292, 2.5);
                                v292.Lifetime = NumberRange.new(v292.Lifetime.Min * 1.5, v292.Lifetime.Max * 1.5);
                                v292.Parent = Attachment;
                                smartEmit(v292, v291);
                            end;

                            task.delay(9, function() -- Line: 1451
                                -- upvalues: Part (copy)
                                Part:Destroy();
                            end);
                        else
                            task.wait(1.04);
                            ts:Create(u225, TweenInfo.new(1.224, Enum.EasingStyle.Sine), {
                                Value = u225.Value * 0.2
                            }):Play();
                            task.wait(0.55);
                            ts:Create(u225, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                Value = u225.Value * 0.001
                            }):Play();
                            task.wait(0.05 * u221);
                        end;

                        for _, descendant in pairs(u220:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CanCollide = false;
                            end;
                        end;

                        for _, descendant in pairs(u188:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CanCollide = false;
                            end;
                        end;

                        if plr.Character == u124.char or u124.hit == plr.Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 9,
                                Last = 0.9
                            });
                        else
                            local Position = plr.Character.PrimaryPart.Position;
                            local v293;

                            if u219 then
                                v293 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v293 = u188.PrimaryPart.CFrame;
                            end;

                            if (Position - v293.Position).magnitude <= 25 then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 9,
                                    Last = 0.9
                                });
                            end;
                        end;

                        if not (u219 or (uis__1063.GamepadEnabled or (game:GetService("GuiService"):IsTenFootInterface() or plr:GetAttribute("S_HideBlood")))) then
                            local v294 = game.ReplicatedStorage.Resources.BloodSplatter:Clone();
                            table.insert(u128, v294);
                            v294.Parent = workspace.Thrown;
                            local v295;

                            if u219 then
                                v295 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v295 = u188.PrimaryPart.CFrame;
                            end;

                            v294.CFrame = v295;

                            for _, descendant in pairs(v294:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    shared.resizeparticle(descendant, 3.5);
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;

                            local shared_sfx = shared.sfx;
                            local v296 = {
                                SoundId = "rbxassetid://16708488281",
                                Volume = 6.5
                            };
                            local v297;

                            if u219 then
                                v297 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v297 = u188.PrimaryPart.CFrame;
                            end;

                            v296.CFrame = v297;
                            shared_sfx(v296):Play();
                        end;

                        for i = 1, 12 do
                            local u298 = game.ReplicatedStorage.Resources.Rocks:GetChildren()[math.random(1, 12)]:Clone();
                            local v299;

                            if u219 then
                                v299 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v299 = u188.PrimaryPart.CFrame;
                            end;

                            u298.CFrame = v299;
                            u298.CollisionGroup = "nocol";
                            local Position = u298.Position;
                            local v300 = rnum(-1, 1);
                            local v301 = rnum(-1, 1);
                            u298.Position = Position + Vector3.new(v300, v301, rnum(-1, 1));
                            u298.Size = u298.Size * rnum(0.5, 1);
                            u298.Material = u220["Stone Under"].Material;
                            u298.Color = u220["Stone Under"].Color;

                            if math.random(1, 2) == 1 then
                                u298.Material = Enum.Material.Rock;
                                u298.Color = Color3.fromRGB(97, 74, 60);
                            end;

                            u298.Parent = workspace.Thrown;
                            local BodyVelocity = Instance.new("BodyVelocity");
                            BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                            local v302 = rnum(-25, 25);
                            local v303 = rnum(-5, 32);
                            BodyVelocity.Velocity = Vector3.new(v302, v303, rnum(-25, 25)) * 2;
                            BodyVelocity.Parent = u298;
                            game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                            local u304 = nil;
                            u304 = u298.Touched:Connect(function(p305) -- Line: 1526
                                -- upvalues: rnum (ref), u298 (copy), u304 (ref)
                                if p305.CollisionGroup ~= "nocol" then
                                    shared.sfx({
                                        SoundId = ({ "rbxassetid://9943386552", "rbxassetid://9943386691", "rbxassetid://9943386842", "rbxassetid://9943386977", "rbxassetid://9943387069", "rbxassetid://9943387151", "rbxassetid://9943387221" })[math.random(1, 7)],
                                        Volume = rnum(0.3, 0.4) * 3.25,
                                        Parent = u298
                                    }):Play();
                                    task.delay(rnum(4, 8), function() -- Line: 1544
                                        -- upvalues: u298 (ref)
                                        u298.CanCollide = false;
                                    end);

                                    return u304:Disconnect();
                                end;
                            end);
                            table.insert(u128, u304);
                            table.insert(u128, u298);
                            local _ = i;
                        end;

                        local shared_sfx = shared.sfx;
                        local v306 = {
                            SoundId = "rbxassetid://16702570480",
                            Volume = 10
                        };
                        local v307;

                        if u219 then
                            v307 = CFrame2 * CFrame.new(0, u224, 0);
                        else
                            v307 = u188.PrimaryPart.CFrame;
                        end;

                        v306.CFrame = v307;
                        shared_sfx(v306):Play();
                        local v308 = u130._maid:give(u129.Hit:Clone());
                        local v309;

                        if u219 then
                            v309 = CFrame2 * CFrame.new(0, u224, 0);
                        else
                            v309 = u188.PrimaryPart.CFrame;
                        end;

                        v308:SetPrimaryPartCFrame(v309 * CFrame.Angles(1.5707963267948966, 0, 0));
                        v308.Parent = workspace.Thrown;
                        v308:ScaleTo(4);
                        LifeScale({
                            Scale = 0.3,
                            FX = v308
                        });
                        PlayAttachment(v308);
                        task.spawn(function() -- Line: 1568
                            -- upvalues: u129 (ref), rnum (ref), PlayMesh (ref), u219 (copy), CFrame2 (copy), u224 (copy), u188 (ref), u221 (copy), u220 (copy)
                            for i = 1, 6 do
                                local v310 = u129.WindTime:Clone();
                                v310:ScaleTo(rnum(1, 2));
                                local v311 = {
                                    T = 0.9,
                                    Model = v310
                                };
                                local v312;

                                if u219 then
                                    v312 = CFrame2 * CFrame.new(0, u224, 0);
                                else
                                    v312 = u188.PrimaryPart.CFrame;
                                end;

                                local v313 = v312 * CFrame.new(0, 0, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local v314 = rnum(-15, -15);
                                local math_rad_ret = math.rad(v314);
                                local v315 = rnum(0, 360);
                                local math_rad_ret2 = math.rad(v315);
                                local v316 = rnum(-15, -15);
                                v311.Anchor = v313 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v316)));
                                v311.Info = TweenInfo.new(rnum(0.3, 0.5), Enum.EasingStyle.Sine);
                                PlayMesh(v311);
                                task.wait(0.05 * u221);
                                local _ = i;
                            end;

                            u188:Destroy();
                            u220:Destroy();
                        end);

                        if not u219 then
                            shared.repfire({
                                Effect = "Blood Effect",
                                nocd = true,
                                Times = 28,
                                Size = 2,
                                Legacy = true,
                                Part = u188.PrimaryPart
                            });
                        end;

                        for i = 1, 4 do
                            local v317 = u130._maid:give(u129.Whirl:Clone());
                            local v318;

                            if u219 then
                                v318 = CFrame2 * CFrame.new(0, u224, 0);
                            else
                                v318 = u188.PrimaryPart.CFrame;
                            end;

                            local v319 = v318 * CFrame.new(0, 0, 0);
                            local CFrame_Angles = CFrame.Angles;
                            local v320 = rnum(-90, 90);
                            local math_rad_ret = math.rad(v320);
                            local v321 = rnum(0, 360);
                            local math_rad_ret2 = math.rad(v321);
                            local v322 = rnum(-90, 90);
                            v317:SetPrimaryPartCFrame(v319 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v322))));
                            v317:ScaleTo(rnum(0.7, 1) * i);
                            LifeScale({
                                FX = v317,
                                Scale = rnum(0.4, 0.5)
                            });
                            v317.Parent = workspace.Thrown;
                            PlayAttachment(v317);
                            task.wait(0.01);
                            local _ = i;
                        end;
                    end;

                    if u124.goaway == "finisher" then
                        return Finisher();
                    end;

                    if u124.goaway == "detonate" then
                        return Finisher(true);
                    end;

                    return Ensnare();
                end;
            end,

            DragonPassive = function(p323, p324, u325, p326) -- Line: 2045, Name: DragonPassive
                -- upvalues: CONTINUE (copy)
                local Char = p323.Char;
                local Thrown = game.workspace.Thrown;
                local Random_new_ret = Random.new();
                local TweenService = game:GetService("TweenService");
                local u327 = { "rbxassetid://124442681342835", "rbxassetid://113158373470512", "rbxassetid://82139065611087", "rbxassetid://139222368327812", "rbxassetid://139289084508904", "rbxassetid://109458003089853", "rbxassetid://73283906326161", "rbxassetid://92305907449078", "rbxassetid://101718516876502", "rbxassetid://122165089596150", "rbxassetid://112530459419992", "rbxassetid://98792828606875", "rbxassetid://80534326100017", "rbxassetid://18799643112" };
                task.spawn(function() -- Line: 2068
                    -- upvalues: Char (copy), Thrown (copy), u325 (copy), Random_new_ret (copy), u327 (copy), TweenService (copy)
                    tick();
                    local v328 = 0;
                    local u329 = false;
                    local u330 = {};
                    task.spawn(function() -- Line: 2076
                        -- upvalues: u329 (ref), u330 (copy), Char (ref)
                        while not u329 do
                            for _, v in pairs(u330) do
                                local v331 = Char["Right Arm"].CFrame * CFrame.new(0, 0.1, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                v:PivotTo(v331 * CFrame_Angles(3.141592653589793, math.rad(math_random_ret), 0));
                            end;

                            game:GetService("RunService").RenderStepped:Wait();
                        end;
                    end);
                    local v332 = game.ReplicatedStorage.Resources.DragonUppercut.Hit:Clone();
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = v332.PrimaryPart;
                    Weld.Part1 = Char["Right Arm"];
                    local CFrame_new_ret = CFrame.new(0, -1, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(0, 360);
                    Weld.C0 = CFrame_new_ret * CFrame_Angles(3.141592653589793, math.rad(math_random_ret), 0);
                    Weld.Parent = v332;
                    v332.Parent = Thrown;
                    local Humanoid = Char:FindFirstChild("Humanoid");
                    local shared_sfx_ret = shared.sfx({
                        SoundId = "rbxassetid://98460284280652",
                        Volume = 0.4,
                        Looped = true,
                        Parent = u325["Right Arm"]
                    });
                    shared_sfx_ret:Play();

                    while u325 and (u325.Parent and (Humanoid.Health > 0 and u325:GetAttribute("DragonUppercut"))) do
                        v328 = v328 + 1;

                        if v328 % 2 == 0 then
                            task.spawn(function() -- Line: 2107
                                -- upvalues: Char (ref), Thrown (ref), u330 (copy), Random_new_ret (ref), u327 (ref), TweenService (ref)
                                local u333 = game.ReplicatedStorage.Resources.DragonUppercut.Impact2:Clone();
                                local v334 = Char["Right Arm"].CFrame * CFrame.new(0, 0.1, 0);
                                local CFrame_Angles2 = CFrame.Angles;
                                local math_random_ret2 = math.random(0, 360);
                                u333:PivotTo(v334 * CFrame_Angles2(3.141592653589793, math.rad(math_random_ret2), 0));
                                u333.Parent = Thrown;
                                u330[u333] = u333;
                                Random_new_ret:NextNumber(3, 6);
                                Random_new_ret:NextNumber(0.0075, 0.015);
                                task.spawn(function() -- Line: 2125
                                    -- upvalues: u327 (ref), u333 (copy), u330 (ref)
                                    for i = 1, #u327, 2 do
                                        local v335 = u327[i];

                                        if v335 then
                                            u333.Decal.Texture = v335;
                                        end;

                                        task.wait(0.01);
                                        local _ = i;
                                    end;

                                    u333:Destroy();
                                    u330[u333] = nil;
                                end);
                                local Mesh = u333.Mesh;
                                Mesh.Scale = Mesh.Scale * 0.06;
                                u333.Mesh.Scale = Vector3.new(u333.Mesh.Scale.X * 1.5, u333.Mesh.Scale.Y * 0.5, u333.Mesh.Scale.Z * 1.5);
                                local Mesh2 = u333.Mesh;
                                Mesh2.Scale = Mesh2.Scale * 0.8;
                                TweenService:Create(u333.Decal, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                                    Color3 = Color3.fromRGB(0, 0, 0)
                                }):Play();
                            end);
                        end;

                        task.wait(0.01);
                    end;

                    u329 = true;

                    for _, descendant in pairs(v332:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    game.Debris:AddItem(v332, 1);
                    shared_sfx_ret:Destroy();
                end);

                return CONTINUE;
            end
        };
    end)(),
    (function(...) -- Line: 2172
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local cs = Shared.cs;
        local ts = Shared.ts;
        local rnum = Shared.rnum;
        local incam = Shared.incam;
        local ray = Shared.ray;
        local bezier = Shared.bezier;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            HandDownSlam = function(u336, p337, p338, p339) -- Line: 2197, Name: HandDownSlam
                -- upvalues: Shared (copy), emulateEnvironment (copy), bezier (copy), LifeScale (copy), PlayAttachment (copy), PlayMesh (copy), Able (copy), plr (copy), ts (copy), rnum (copy), ray (copy), CONTINUE (copy)
                local char = u336.char;
                local id = u336.id;
                local PrimaryPart = char.PrimaryPart;
                local _ = Shared.script;
                local u340, u341 = emulateEnvironment(game.ReplicatedStorage.Resources.DownSlam, {}, 15);
                local v342 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        v342 = v;
                        break;
                    end;
                end;

                if v342 and v342.IsPlaying then
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u343 = Destruction.RideKeep(u336.RootCFrame);
                    local u344 = Destruction.RideKeep(u336.Ending);
                    local u345;

                    if u336.Hand then
                        u345 = u340.HAND:Clone();

                        for _, descendant in pairs(u345:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.Transparency = 1;
                            end;
                        end;

                        u345:PivotTo(u336.RootCFrame * CFrame.new(1.97, 60, 10) * CFrame.Angles(0, 3.141592653589793, 3.141592653589793));
                        u345.Parent = workspace.Thrown;

                        if type(u344) == "table" then
                            for _, descendant in u345:GetDescendants() do
                                if descendant:IsA("BasePart") then
                                    descendant:SetAttribute("RideOwn", true);
                                elseif descendant:IsA("ParticleEmitter") then
                                    descendant.LockedToPart = true;
                                end;
                            end;

                            local u346 = u336.Ending:ToObjectSpace(u345:GetPivot());
                            local u347 = nil;
                            u347 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 2243
                                -- upvalues: u345 (ref), u347 (ref), Destruction (copy), u344 (copy), u346 (copy)
                                if u345.Parent then
                                    u345:PivotTo(Destruction.RideGet(u344) * u346);

                                    return;
                                end;

                                u347:Disconnect();
                            end);
                        end;

                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://17150022960";
                        local u348 = u345.AnimationController:LoadAnimation(Animation);
                        u348:Play();
                        u348.TimePosition = 0.55;
                        task.delay(5.8, function() -- Line: 2255
                            -- upvalues: u348 (copy), u345 (ref)
                            u348:AdjustSpeed(0);
                            task.delay(2, function() -- Line: 2257
                                -- upvalues: u345 (ref)
                                u345:Destroy();
                            end);
                        end);
                    else
                        u345 = nil;
                    end;

                    task.delay(0.30000000000000004, function() -- Line: 2263
                        -- upvalues: u345 (ref)
                        if not u345 then
                            return;
                        end;

                        shared.sfx({
                            SoundId = "rbxassetid://17150098383",
                            Volume = 9,
                            Parent = u345.PrimaryPart
                        }):Resume();
                    end);
                    local u349 = {};

                    if not u336.Hand then
                        for _, v in pairs({ char["Right Arm"], char["Left Arm"] }) do
                            local v350 = u341._maid:give(u340.HandEF:Clone());
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = v350.PrimaryPart;
                            Weld.Part1 = v;
                            Weld.C0 = CFrame.new(0, 1, 0);
                            Weld.Parent = v350.PrimaryPart;
                            v350.Parent = workspace.Thrown;
                            table.insert(u349, v350);
                        end;
                    end;

                    local v351 = u336.RootCFrame * CFrame.new(-5, -PrimaryPart.Size.Y * 1.5, 15).Position;
                    local v352 = u336.RootCFrame * CFrame.new(-5, 75, 10).Position;
                    local math_clamp_ret = math.clamp((v351 - v352).Magnitude, 20, 500);
                    local v353 = CFrame.new(v351, v352) * CFrame.new(0, 0, -math_clamp_ret / 2) * CFrame.new(-15, 0, 0).Position;
                    local v354 = {};

                    for i = 0, math_clamp_ret, 5 do
                        table.insert(v354, bezier(i / math_clamp_ret, v351, v353, v352));
                        local _ = i;
                    end;

                    if not u336.Hand then
                        return task.delay(0.2, function() -- Line: 2304
                            -- upvalues: u349 (copy), LifeScale (ref), u336 (copy), u341 (copy), u340 (copy), PrimaryPart (copy), PrimaryPart (copy), PlayAttachment (ref), PlayMesh (ref), Able (ref)
                            for _, v in pairs(u349) do
                                v:ScaleTo(6.5);
                                LifeScale({
                                    Scale = 0.2,
                                    FX = v
                                });
                            end;

                            if not u336.Hand then
                                local v355 = u341._maid:give(u340.Impact:Clone());
                                v355:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, 0));
                                v355:ScaleTo(2);
                                v355.Parent = workspace.Thrown;
                                PlayAttachment(v355);
                                local v356 = u340.Ring:Clone();
                                v356:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                                PlayMesh({
                                    T = 0,
                                    EndT = 0,
                                    Model = v356,
                                    Info = TweenInfo.new(0.08, Enum.EasingStyle.Sine)
                                });
                                local v357 = u340.Shockwave:Clone();
                                v357:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 32, 0) * CFrame.Angles(0, 0, 1.5707963267948966));
                                PlayMesh({
                                    T = 0,
                                    EndT = 0,
                                    Model = v357,
                                    Info = TweenInfo.new(0.08, Enum.EasingStyle.Sine)
                                });
                                local v358 = u341._maid:give(u340.Misty:Clone());
                                v358:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.3, 0));
                                v358:ScaleTo(1);
                                LifeScale({
                                    Scale = 0.56,
                                    FX = v358
                                });
                                v358.Parent = workspace.Thrown;
                                PlayAttachment(v358);
                                task.delay(0.3, function() -- Line: 2331
                                    -- upvalues: u349 (ref), Able (ref)
                                    for _, v in pairs(u349) do
                                        Able({
                                            On = false,
                                            FX = v
                                        });
                                    end;
                                end);
                            end;
                        end);
                    end;

                    task.delay(0.45, function() -- Line: 2340
                        -- upvalues: u345 (ref), u340 (copy), Destruction (copy), u343 (copy), PrimaryPart (copy), PlayMesh (ref)
                        for _, descendant in pairs(u345:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.Transparency = 0;
                            end;
                        end;

                        task.wait(0.15);
                        local v359 = u340.Pls:Clone();
                        v359:ScaleTo(0.8);
                        v359:SetPrimaryPartCFrame(Destruction.RideGet(u343) * CFrame.new(-4, -PrimaryPart.Size.Y * 1.3, 12));
                        PlayMesh({
                            T = 0.95,
                            Model = v359,
                            Info = TweenInfo.new(0.55, Enum.EasingStyle.Sine)
                        });
                    end);
                    local u360 = nil;
                    task.delay(0.35, function() -- Line: 2355
                        -- upvalues: plr (ref), Destruction (copy), u343 (copy), Shared (ref), u360 (ref), u341 (copy), u340 (copy), PrimaryPart (copy), PlayAttachment (ref), ts (ref)
                        if plr.Character and (plr.Character.PrimaryPart.Position - (Destruction.RideGet(u343) * CFrame.new(-4, 0, 12)).Position).magnitude <= 80 then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 5
                            });
                        end;

                        u360 = u341._maid:give(u340.HandUp:Clone());
                        u360:SetPrimaryPartCFrame(Destruction.RideGet(u343) * CFrame.new(-4, -PrimaryPart.Size.Y * 1.3, 12));
                        u360:ScaleTo(4);
                        u360.Parent = workspace.Thrown;
                        PlayAttachment(u360);
                        local u361 = u341._maid:give(Instance.new("NumberValue"));
                        u341._maid:giveTask(u361.Changed:Connect(function() -- Line: 2370
                            -- upvalues: u360 (ref), u361 (copy)
                            u360:ScaleTo(u361.Value);
                        end));
                        u361.Value = u360:GetScale();
                        ts:Create(u361, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                            Value = 4
                        }):Play();
                    end);
                    task.wait(0.65);

                    for i = 1, 3 do
                        local v362 = u340.ItsWindTime:Clone();
                        v362:ScaleTo(i * 0.8);
                        v362:SetPrimaryPartCFrame(u360.PrimaryPart.CFrame * CFrame.Angles(0, 0, 0));
                        PlayMesh({
                            T = 1,
                            Model = v362,
                            Info = TweenInfo.new(0.5, Enum.EasingStyle.Sine)
                        });
                        task.wait(0.1);
                        local _ = i;
                    end;

                    local u363 = u345["Cube.010"].Bone["Bone.001"]["Bone.002"];
                    local u364 = nil;
                    task.delay(0.65, function() -- Line: 2393
                        -- upvalues: u364 (ref), u341 (copy), u340 (copy), Able (ref), LifeScale (ref), u363 (copy)
                        u364 = u341._maid:give(u340.Wind2:Clone());
                        Able({
                            On = true,
                            FX = u364
                        });
                        u364:ScaleTo(12);
                        LifeScale({
                            Scale = 0.5,
                            FX = u364
                        });
                        u364.Parent = workspace.Thrown;
                        local v365 = tick();

                        while tick() - v365 < 3 do
                            u364.PrimaryPart.CFrame = u363.WorldCFrame * CFrame.new(-5, 0, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
                            game:GetService("RunService").RenderStepped:Wait();
                        end;
                    end);
                    task.spawn(function() -- Line: 2407
                        -- upvalues: u341 (copy), u340 (copy), ts (ref), u364 (ref), u360 (ref)
                        task.wait(0.85);
                        local v366 = tick();

                        while tick() - v366 < 0.35 do
                            local u367 = u341._maid:give(u340.Fist:Clone());
                            u367:ScaleTo(0.75);
                            u367.Parent = workspace.Thrown;
                            u367.Start.Transparency = 0.85;
                            ts:Create(u367.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                Transparency = 1,
                                Size = u367.End.Size
                            }):Play();
                            local u368 = u340.ItsWindTime:Clone();
                            u368:ScaleTo(6);
                            ts:Create(u368.PrimaryPart, TweenInfo.new(0.45, Enum.EasingStyle.Sine), {
                                Size = u367.End.Size
                            }):Play();
                            ts:Create(u368.PrimaryPart.Decal, TweenInfo.new(0.45, Enum.EasingStyle.Sine), {
                                Transparency = 1
                            }):Play();
                            task.spawn(function() -- Line: 2425
                                -- upvalues: u367 (copy), u364 (ref), u368 (copy), u360 (ref)
                                local v369 = tick();
                                local v370 = 0;

                                while tick() - v369 < 1 do
                                    v370 = v370 + 15;
                                    u367.PrimaryPart.CFrame = u364.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(v370), 0);
                                    u368:SetPrimaryPartCFrame(u360.PrimaryPart.CFrame);
                                    game:GetService("RunService").RenderStepped:Wait();
                                end;
                            end);
                            task.wait(0.1);
                        end;
                    end);
                    task.wait(1.2);
                    local v371 = u341._maid:give(u340.Impact:Clone());
                    v371:ScaleTo(6.5);
                    local v372 = Destruction.RideGet(u344);
                    v371:SetPrimaryPartCFrame(v372);
                    LifeScale({
                        Scale = 1.1,
                        FX = v371
                    });
                    v371.Parent = workspace.Thrown;
                    Able({
                        On = false,
                        FX = u364
                    });
                    PlayAttachment(v371);

                    for i = 1, 2 do
                        local v373 = u341._maid:give(u340.Impact2:Clone());
                        v373:ScaleTo(i * 1.5);
                        v373:SetPrimaryPartCFrame(v372);
                        v373.Parent = workspace.Thrown;
                        PlayAttachment(v373);
                        local _ = i;
                    end;

                    for i = 1, 3 do
                        local v374 = u340.NewTime:Clone();
                        v374:ScaleTo(rnum(2, 4.5));
                        local v375 = {
                            T = 0.9,
                            Model = v374
                        };
                        local CFrame2 = PrimaryPart.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local v376 = rnum(-15, 15);
                        local math_rad_ret = math.rad(v376);
                        local v377 = rnum(0, 360);
                        local math_rad_ret2 = math.rad(v377);
                        local v378 = rnum(-15, 15);
                        v375.Anchor = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v378)));
                        v375.Info = TweenInfo.new(rnum(0.3, 0.4), Enum.EasingStyle.Sine);
                        PlayMesh(v375);
                        local _ = i;
                    end;

                    for i = 1, 5 do
                        local v379 = u340.WTry1:Clone();
                        v379:ScaleTo(rnum(4, 6.5));
                        local v380 = {
                            T = 0.9,
                            Model = v379
                        };
                        local CFrame2 = v371.PrimaryPart.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local v381 = rnum(-15, 15);
                        local math_rad_ret = math.rad(v381);
                        local v382 = rnum(0, 360);
                        local math_rad_ret2 = math.rad(v382);
                        local v383 = rnum(-15, 15);
                        v380.Anchor = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v383)));
                        v380.Info = TweenInfo.new(rnum(0.3, 0.4), Enum.EasingStyle.Sine);
                        PlayMesh(v380);
                        local _ = i;
                    end;

                    local _, v384 = ray({
                        dir = Vector3.new(0, -20, 0),
                        orig = v372.Position
                    });

                    if plr.Character and (plr.Character.PrimaryPart.Position - v384).magnitude <= 80 then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = 20,
                            Last = 1
                        });
                    end;

                    local Seed = u336.Seed;

                    for i = 1, 4 do
                        Shared.repfire({
                            Effect = "Ground Crater",
                            Seed = Seed,
                            start = v384 + Vector3.new(0, 0.1, 0),
                            ["end"] = Vector3.new(0, -14, 0),
                            amount = i / 2 + 6,
                            nosound = true,
                            nosmoke = i > 2,
                            stronger = i <= 2 and {
                                minus = 0
                            } or false,
                            sizemult = i * 1.35,
                            size = i * 2.5
                        });
                        local _ = i;
                    end;

                    return CONTINUE;
                end;
            end,

            IgnitionBurstFinisher = function(p385, p386, p387, p388) -- Line: 2507, Name: IgnitionBurstFinisher
                -- upvalues: Shared (copy), emulateEnvironment (copy), Able (copy), PlayTween (copy), QuickFX (copy), PlayAttachment (copy), PlayMesh (copy), CONTINUE (copy)
                local char = p385.char;
                local _ = p385.hit;
                local id = p385.id;
                local PrimaryPart = char.PrimaryPart;
                local _ = Shared.script;
                local u389, u390 = emulateEnvironment(game.ReplicatedStorage.Resources.IBFinisher, {});
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();
                local g_QuickWeldNew = Shared.g_QuickWeldNew;
                game:GetService("TweenService");
                local v391 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == id then
                        v391 = v;
                        break;
                    end;
                end;

                if not (v391 and v391.IsPlaying) then
                    return;
                end;

                if not p385.spin then
                    task.wait(0.783);

                    if v391 and v391.IsPlaying then
                        local v392 = char["Fake Right Arm"];
                        PlayAttachment((QuickFX({
                            FX = u389.shoot,
                            Maid = u390._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -2)
                        })));
                        task.delay(0.6, function() -- Line: 2583
                            -- upvalues: QuickFX (ref), u389 (copy), u390 (copy), PrimaryPart (copy), PlayAttachment (ref), Shared (ref), char (copy), Able (ref), task_wait (copy)
                            PlayAttachment((QuickFX({
                                FX = u389.full,
                                Maid = u390._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 3)
                            })));
                            local v393 = Shared.g_QuickWeldNew({
                                FX = u389.JetArm,
                                Maid = u390._maid,
                                P = char["Left Arm"]
                            });
                            local v394 = Shared.g_QuickWeldNew({
                                FX = u389.JetLeg,
                                Maid = u390._maid,
                                P = char["Right Leg"]
                            });
                            local v395 = Shared.g_QuickWeldNew({
                                FX = u389.JetLeg,
                                Maid = u390._maid,
                                P = char["Left Leg"]
                            });
                            local v396 = {};

                            for _, descendant in pairs(v394:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") and descendant.Rate >= 50 then
                                    descendant.Rate = descendant.Rate * 0.3;
                                end;
                            end;

                            for _, descendant in pairs(v395:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") and descendant.Rate >= 50 then
                                    descendant.Rate = descendant.Rate * 0.3;
                                end;
                            end;

                            for _, descendant in pairs(v393:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") and descendant.Rate >= 50 then
                                    descendant.Rate = descendant.Rate * 0.3;
                                end;
                            end;

                            table.insert(v396, v393);
                            table.insert(v396, v394);
                            table.insert(v396, v395);

                            for _, v in pairs(v396) do
                                Able({
                                    On = true,
                                    FX = v
                                });
                            end;

                            task_wait(0.8);

                            for _, v in pairs(v396) do
                                for _, descendant in pairs(v:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                                        descendant.Enabled = false;
                                    end;
                                end;
                            end;
                        end);
                        local v397 = g_QuickWeldNew({
                            FX = u389.pro,
                            Maid = u390._maid,
                            P = v392
                        });
                        Able({
                            On = true,
                            FX = v397
                        });
                        task_wait(1.2);

                        for _, descendant in pairs(v397:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                                descendant.Enabled = false;
                            end;
                        end;

                        return CONTINUE;
                    end;

                    return;
                end;

                task.wait(0.3);

                if not (v391 and v391.IsPlaying) then
                    return;
                end;

                local v398 = g_QuickWeldNew({
                    FX = u389.FakeArm,
                    Maid = u390._maid,
                    P = char["Right Arm"]
                });
                local v399 = g_QuickWeldNew({
                    FX = u389.Wind,
                    Maid = u390._maid,
                    P = PrimaryPart
                });
                v399:ScaleTo(0.7);
                Able({
                    On = true,
                    FX = v399
                });
                task_wait(1);
                Able({
                    On = false,
                    FX = v399
                });

                for _, descendant in pairs(v398:GetDescendants()) do
                    if descendant:IsA("Trail") then
                        PlayTween(descendant, {
                            Time = 0.4,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                            }
                        });
                        game.Debris:AddItem(descendant, 0.4);
                    end;
                end;

                task_wait(0.4);
                local v400 = QuickFX({
                    FX = u389.explo,
                    Maid = u390._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -6)
                });
                v400:ScaleTo(1);
                PlayAttachment(v400);
                local v401 = u389.TestWind3:Clone();
                v401:ScaleTo(1);
                PlayMesh({
                    Model = v401,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(0, -1.5707963267948966, 0),
                    Info = TweenInfo.new(Random_new_ret:NextNumber(0.4, 0.7), Enum.EasingStyle.Quad)
                });
                local v402 = u389.LingerLongSmol:Clone();
                v402:ScaleTo(1);
                PlayMesh({
                    Model = v402,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(0, -1.5707963267948966, 0),
                    Info = TweenInfo.new(Random_new_ret:NextNumber(0.4, 0.7), Enum.EasingStyle.Quad)
                });
            end,

            WhirlwindKickFinisher = function(p403, p404, p405, p406) -- Line: 2643, Name: WhirlwindKickFinisher
                -- upvalues: Shared (copy), emulateEnvironment (copy), PlayMesh (copy), Lib (copy), PlayAttachment (copy), QuickFX (copy), Able (copy), LifeScale (copy), CONTINUE (copy)
                local char = p403.char;
                local hit = p403.hit;
                local id = p403.id;
                local PrimaryPart = char.PrimaryPart;
                local _ = Shared.script;
                local u407, u408 = emulateEnvironment(game.ReplicatedStorage.Resources.WWFinisher, {});
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                local Random_new_ret = Random.new();
                local g_QuickWeldNew = Shared.g_QuickWeldNew;
                local TweenService = game:GetService("TweenService");
                local u409 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == id then
                        u409 = v;
                        break;
                    end;
                end;

                if not (u409 and u409.IsPlaying) then
                    return;
                end;

                local Blade = char["#NinjaKATANA"].Blade;
                task.spawn(function() -- Line: 2676
                    -- upvalues: u407 (copy), Random_new_ret (copy), PlayMesh (ref), Lib (ref), char (copy), task_wait (copy)
                    for i = 1, 5 do
                        local v410 = u407.WindTime:Clone();
                        v410:ScaleTo(Random_new_ret:NextNumber(0.15, 0.3) * 3);
                        local v411 = {
                            T = 0,
                            EndT = 0,
                            Model = v410
                        };
                        local TorsoCF = Lib.getTorsoCF(char);
                        local CFrame_Angles = CFrame.Angles;
                        local v412 = Random_new_ret:NextNumber(-25, 25);
                        local math_rad_ret = math.rad(v412);
                        local v413 = Random_new_ret:NextNumber(0, 360);
                        local math_rad_ret2 = math.rad(v413);
                        local v414 = Random_new_ret:NextNumber(-25, 25);
                        v411.Anchor = TorsoCF * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v414)));
                        v411.Info = TweenInfo.new(Random_new_ret:NextNumber(0.03, 0.06), Enum.EasingStyle.Sine);
                        PlayMesh(v411);
                        task_wait(0.01);
                        local _ = i;
                    end;
                end);
                task.delay(0.05, function() -- Line: 2690
                    -- upvalues: u409 (ref), u407 (copy), PlayMesh (ref), Lib (ref), char (copy)
                    if not (u409 and u409.IsPlaying) then
                        return;
                    end;

                    local v415 = u407.Down:Clone();
                    v415:ScaleTo(1.5);
                    PlayMesh({
                        EndT = 0,
                        Model = v415,
                        Anchor = Lib.getTorsoCF(char) * CFrame.new(0, 3, -2) * CFrame.Angles(0, 0, 0),
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Quad)
                    });
                end);
                task_wait(0.6);

                if not (u409 and u409.IsPlaying) then
                    return;
                end;

                task.delay(0.25, function() -- Line: 2704
                    -- upvalues: g_QuickWeldNew (copy), u407 (copy), u408 (copy), Blade (copy), PlayAttachment (ref)
                    local v416 = g_QuickWeldNew({
                        FX = u407.swordthing,
                        Maid = u408._maid,
                        P = Blade
                    });
                    v416:ScaleTo(0.6);
                    PlayAttachment(v416);
                    shared.sfx({
                        SoundId = "rbxassetid://120216835042201",
                        Volume = 4.5,
                        Parent = Blade
                    }):Play();
                end);
                task.spawn(function() -- Line: 2714
                    -- upvalues: u409 (ref), u407 (copy), Random_new_ret (copy), PlayMesh (ref), char (copy), task_wait (copy)
                    local v417 = tick();

                    while tick() - v417 < 0.6 do
                        if not (u409 and u409.IsPlaying) then
                            return;
                        end;

                        local v418 = u407.WindTime:Clone();
                        v418:ScaleTo(Random_new_ret:NextNumber(0.25, 0.4));
                        local v419 = {
                            T = 0.9,
                            Model = v418
                        };
                        local CFrame2 = char.Torso.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local v420 = Random_new_ret:NextNumber(-25, 25);
                        local math_rad_ret = math.rad(v420);
                        local v421 = Random_new_ret:NextNumber(0, 360);
                        local math_rad_ret2 = math.rad(v421);
                        local v422 = Random_new_ret:NextNumber(-25, 25);
                        v419.Anchor = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v422)));
                        v419.Info = TweenInfo.new(Random_new_ret:NextNumber(0.15, 0.33), Enum.EasingStyle.Sine);
                        PlayMesh(v419);
                        task_wait(0.03);
                    end;
                end);
                local v423 = g_QuickWeldNew({
                    FX = u407.trail,
                    Maid = u408._maid,
                    P = char.Torso
                });
                game.Debris:AddItem(v423, 4);
                local v424 = g_QuickWeldNew({
                    FX = u407.hit,
                    Maid = u408._maid,
                    P = hit.Torso
                });
                game.Debris:AddItem(v424, 4);

                local function Eh() -- Line: 2734
                    -- upvalues: hit (copy), TweenService (copy)
                    local PointLight = Instance.new("PointLight");
                    PointLight.Color = Color3.fromRGB(233, 167, 255);
                    PointLight.Brightness = 51;
                    PointLight.Range = 11;
                    PointLight.Parent = hit.Torso;
                    TweenService:Create(PointLight, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                        Brightness = 0
                    }):Play();
                    game.Debris:AddItem(PointLight, 0.05);
                end;

                local function Clone() -- Line: 2745
                    -- upvalues: u407 (copy), Random_new_ret (copy), PlayMesh (ref), Lib (ref), char (copy), char (copy)
                    for i = 1, 5 do
                        local v425 = u407.WindTime:Clone();
                        v425:ScaleTo(Random_new_ret:NextNumber(0.15, 0.3) * 3);
                        local v426 = {
                            T = 0,
                            EndT = 0,
                            Model = v425
                        };
                        local TorsoCF = Lib.getTorsoCF(char);
                        local CFrame_Angles = CFrame.Angles;
                        local v427 = Random_new_ret:NextNumber(-25, 25);
                        local math_rad_ret = math.rad(v427);
                        local v428 = Random_new_ret:NextNumber(0, 360);
                        local math_rad_ret2 = math.rad(v428);
                        local v429 = Random_new_ret:NextNumber(-25, 25);
                        v426.Anchor = TorsoCF * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v429)));
                        v426.Info = TweenInfo.new(Random_new_ret:NextNumber(0.03, 0.06), Enum.EasingStyle.Sine);
                        PlayMesh(v426);
                        local _ = i;
                    end;

                    shared.repfire({
                        Effect = "Afterimage",
                        Black = false,
                        FadeStart = 0.1,
                        FadeTime = 0.75,
                        Name = char.Name,
                        Character = char,
                        CFrames = char
                    });
                end;

                local v430 = QuickFX({
                    FX = u407.sped,
                    Maid = u408._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(-1.3780975341796875, -0.5, 3.3916473388671875) * CFrame.Angles(0, 0.2617993877991494, 0)
                });
                task_wait(1.05);

                if not (u409 and u409.IsPlaying) then
                    return;
                end;

                PlayAttachment(v430);
                Clone();
                Eh();
                task_wait(0.05);

                if not (u409 and u409.IsPlaying) then
                    return;
                end;

                PlayAttachment(v424);
                local v431 = QuickFX({
                    FX = u407.star2,
                    Maid = u408._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(-7.908782958984375, -0.4264998435974121, -14.995452880859375)
                });
                Able({
                    On = true,
                    FX = v431
                });
                task_wait(0.15);
                Able({
                    On = false,
                    FX = v431
                });
                task_wait(0.3);

                if not (u409 and u409.IsPlaying) then
                    return;
                end;

                PlayAttachment((QuickFX({
                    FX = u407.sped,
                    Maid = u408._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(-6.4127655029296875, -0.5, -11.62054443359375) * CFrame.Angles(0, 4.014257279586958, 0)
                })));
                Clone();
                Eh();
                task_wait(0.05);

                if not (u409 and u409.IsPlaying) then
                    return;
                end;

                PlayAttachment(v424);
                local v432 = QuickFX({
                    FX = u407.star2,
                    Maid = u408._maid,
                    Anchor = Lib.getTorsoCF(char)
                });
                Able({
                    On = true,
                    FX = v432
                });
                task_wait(0.15);
                Able({
                    On = false,
                    FX = v432
                });
                task.delay(0.5, function() -- Line: 2818
                    -- upvalues: u409 (ref), Clone (copy)
                    if not (u409 and u409.IsPlaying) then
                        return;
                    end;

                    Clone();
                end);
                task_wait(0.55);

                if not (u409 and u409.IsPlaying) then
                    return;
                end;

                PlayAttachment((QuickFX({
                    FX = u407.sped,
                    Maid = u408._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(6.328857421875, -0.5, -10.6334228515625) * CFrame.Angles(0, 3.141592653589793, 0)
                })));
                Eh();
                task_wait(0.05);

                if not (u409 and u409.IsPlaying) then
                    return;
                end;

                PlayAttachment(v424);
                local v433 = QuickFX({
                    FX = u407.star2,
                    Maid = u408._maid,
                    Anchor = Lib.getTorsoCF(char)
                });
                Able({
                    On = true,
                    FX = v433
                });
                task_wait(0.15);
                Able({
                    On = false,
                    FX = v433
                });
                task_wait(0.5);

                if not (u409 and u409.IsPlaying) then
                    return;
                end;

                local v434 = QuickFX({
                    FX = u407.lastsped,
                    Maid = u408._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(1.1100311279296875, -0.5, 28.676162719726562) * CFrame.Angles(0, 0, 0)
                });
                PlayAttachment(v434);
                v434:ScaleTo(1);
                Clone();
                Eh();
                task_wait(0.05);

                if u409 and u409.IsPlaying then
                    v424:ScaleTo(2);
                    LifeScale({
                        Scale = 0.5,
                        FX = v424
                    });
                    PlayAttachment(v424);
                    local v435 = QuickFX({
                        FX = u407.star2,
                        Maid = u408._maid,
                        Anchor = Lib.getTorsoCF(char)
                    });
                    Able({
                        On = true,
                        FX = v435
                    });
                    task_wait(0.15);
                    Able({
                        On = false,
                        FX = v435
                    });

                    return CONTINUE;
                end;
            end,

            WindstormFury = function(u436, p437, p438, p439) -- Line: 2992, Name: WindstormFury
                -- upvalues: emulateEnvironment (copy), ray (copy), cs (copy), ts (copy), incam (copy), PlayMesh (copy), rnum (copy), PlayAttachment (copy), CONTINUE (copy)
                local char = u436.char;
                local _ = u436.hit;
                local id = u436.id;
                local PrimaryPart = char.PrimaryPart;
                local u440 = {};
                local u441, u442 = emulateEnvironment(game.ReplicatedStorage.Resources.GreenTornado, u440);
                local v443 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        v443 = v;
                        break;
                    end;
                end;

                if v443 and v443.IsPlaying or u436.Tornado then
                    task.delay(10, function() -- Line: 3015
                        -- upvalues: u441 (ref), u442 (ref), u440 (copy)
                        table.clear(u441);
                        table.clear(u442);
                        u442 = nil;
                        u441 = nil;

                        for _, v in pairs(u440) do
                            if typeof(v) == "RBXScriptConnection" then
                                v:Disconnect();
                            else
                                v:Destroy();
                            end;
                        end;

                        table.clear(u440);
                    end);

                    local function GetTorsoCF() -- Line: 3030
                        -- upvalues: PrimaryPart (copy), char (copy)
                        local _, v444, _ = PrimaryPart.CFrame:ToOrientation();

                        return CFrame.new(char.Torso.Position) * CFrame.Angles(0, v444, 0);
                    end;

                    if u436.Tornado then
                        local u445 = u442._maid:give(Instance.new("NumberValue"));
                        local u446 = {};
                        local u447 = {};
                        local Destruction = require(game.ReplicatedStorage.Destruction);
                        u445.Value = 0.8;
                        u442._maid:giveTask(u445.Changed:Connect(function() -- Line: 3042
                            -- upvalues: u446 (copy), u445 (copy)
                            for i, v in pairs(u446) do
                                if i:IsA("Model") then
                                    i:ScaleTo(v * u445.Value);
                                end;
                            end;
                        end));

                        local function Compress() -- Line: 3238
                            -- upvalues: u446 (copy), ts (ref), u445 (copy), u442 (ref), u441 (ref), PlayAttachment (ref), u447 (copy), Destruction (copy)
                            for i, _ in pairs(u446) do
                                if i.Name == "TornadoMain" then
                                    ts:Create(u445, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                                        Value = 0.3
                                    }):Play();
                                    task.wait(0.175);
                                    ts:Create(u445, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                        Value = 1.45
                                    }):Play();
                                    task.wait(0.26);
                                    ts:Create(i, TweenInfo.new(2.5, Enum.EasingStyle.Linear), {
                                        CFrame = i.CFrame
                                    }):Play();
                                    i:Destroy();
                                    local v448 = u442._maid:give(u441.General:Clone());
                                    v448:SetPrimaryPartCFrame(i.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                                    v448.Parent = workspace.Thrown;
                                    v448:ScaleTo(2.8);
                                    PlayAttachment(v448);
                                    local v449 = u447[i];
                                    local v450;

                                    if v449 then
                                        v450 = Destruction.RideFrame(v449);
                                    else
                                        v450 = v449;
                                    end;

                                    if v450 and v448.PrimaryPart then
                                        local CFrameValue = Instance.new("CFrameValue");
                                        CFrameValue.Value = v448.PrimaryPart.CFrame;
                                        Destruction.RideFollow(v448.PrimaryPart, CFrameValue, v449, v450:Inverse(), 6);
                                    end;
                                end;
                            end;
                        end;

                        (function() -- Line: 3050, Name: Tornado
                            -- upvalues: ray (ref), u436 (copy), u442 (ref), cs (ref), char (copy), Destruction (copy), u447 (copy), ts (ref), u446 (copy), u441 (ref), u445 (copy), incam (ref), PlayMesh (ref), rnum (ref)
                            local _, v451 = ray({
                                dir = Vector3.new(0, -15, 0),
                                orig = u436.rootcfr * CFrame.new(0, 0, -4).Position
                            });
                            local v452 = {
                                Position = v451
                            };

                            if v452 then
                                local v453, v454, v455 = u436.rootcfr:ToOrientation();
                                local u456 = u442._maid:give(Instance.new("Part"));
                                u456.Size = Vector3.new(1, 1, 1);
                                u456.CanCollide = false;
                                u456.Anchored = true;
                                u456.CFrame = CFrame.new(v452.Position) * CFrame.Angles(v453, v454, v455);
                                u456.Transparency = 1;
                                u456.Name = "TornadoMain";
                                cs:AddTag(u456, char.Name .. "tornado" .. u436.Tornado);
                                u456.Parent = workspace.Thrown;
                                local v457 = {
                                    u436.destination:GetComponents(),
                                    [2] = u456.CFrame.Y
                                };
                                local v458, v459 = Destruction.RidePart(u456.Position);

                                if v458 and v459 then
                                    u447[u456] = v458;
                                    local CFrameValue = Instance.new("CFrameValue");
                                    CFrameValue.Value = u456.CFrame;
                                    ts:Create(CFrameValue, TweenInfo.new(2.5, Enum.EasingStyle.Linear), {
                                        Value = CFrame.new(unpack(v457))
                                    }):Play();
                                    Destruction.RideFollow(u456, CFrameValue, v458, v459:Inverse(), 2.6);
                                else
                                    ts:Create(u456, TweenInfo.new(2.5, Enum.EasingStyle.Linear), {
                                        CFrame = CFrame.new(unpack(v457))
                                    }):Play();
                                end;

                                task.delay(2.5, function() -- Line: 3085
                                    -- upvalues: u456 (copy)
                                    u456:Destroy();
                                end);
                                u446[u456] = u456;
                                local u460 = {};
                                task.spawn(function() -- Line: 3092
                                    -- upvalues: u456 (copy), u460 (copy)
                                    while u456.Parent do
                                        for _, v in pairs(u460) do
                                            if v.Name == "Dotted" then
                                                v.C0 = v.C0 * CFrame.Angles(0, 0.17453292519943295, 0);
                                            else
                                                v.C0 = v.C0 * CFrame.Angles(0, 0.2617993877991494, 0);
                                            end;
                                        end;

                                        game:GetService("RunService").RenderStepped:Wait();
                                    end;
                                end);
                                local u461 = u442._maid:give(u441.TParticles2:Clone());
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = u461.PrimaryPart;
                                Weld.Part1 = u456;
                                Weld.C0 = CFrame.new(0, -2, 0);
                                Weld.Parent = u461.PrimaryPart;
                                u461.Parent = workspace.Thrown;
                                u461:ScaleTo(1 * u445.Value);
                                table.insert(u460, Weld);
                                u446[u461] = u461:GetScale();
                                local u462 = u442._maid:give(u441.NadoSmoke:Clone());
                                local Weld2 = Instance.new("Weld");
                                Weld2.Part0 = u462.PrimaryPart;
                                Weld2.Part1 = u456;
                                Weld2.C0 = CFrame.new(0, 0, 0);
                                Weld2.Parent = u462.PrimaryPart;
                                u462.Parent = workspace.Thrown;
                                u462:ScaleTo(0.9 * u445.Value);
                                u446[u462] = u462:GetScale();
                                local u463 = u442._maid:give(u441.Dotted:Clone());
                                local Weld3 = Instance.new("Weld");
                                Weld3.Part0 = u463.PrimaryPart;
                                Weld3.Part1 = u456;
                                Weld3.C0 = CFrame.new(0, -9, 0);
                                Weld3.Name = "Dotted";
                                Weld3.Parent = u463.PrimaryPart;
                                u463.Parent = workspace.Thrown;
                                u463:ScaleTo(1.1 * u445.Value);
                                table.insert(u460, Weld3);
                                u446[u463] = u463:GetScale();

                                for _, descendant in pairs(u461:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 0.75, descendant.Lifetime.Max * 0.75);
                                    end;
                                end;

                                task.spawn(function() -- Line: 3146
                                    -- upvalues: u456 (copy), incam (ref), u441 (ref), u445 (ref), PlayMesh (ref), rnum (ref), u460 (copy), u461 (copy), u462 (copy), u463 (copy)
                                    while u456.Parent do
                                        if incam(u456.Position) then
                                            local v464 = u441.TBottom:Clone();
                                            v464:ScaleTo(3.25 * u445.Value);
                                            v464:SetPrimaryPartCFrame(u456.CFrame);
                                            PlayMesh({
                                                T = 0.8,
                                                Skip = true,
                                                Model = v464,
                                                Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                                            });
                                            local Weld4 = Instance.new("Weld");
                                            Weld4.Part0 = v464.PrimaryPart;
                                            Weld4.Part1 = u456;
                                            Weld4.Parent = v464.PrimaryPart;
                                            local v465 = u441.Torn:Clone();
                                            v465:ScaleTo(rnum(0.32, 0.33) * u445.Value);
                                            v465:SetPrimaryPartCFrame(u456.CFrame * CFrame.new(0, v465.PrimaryPart.Size.Y / 4, 0));
                                            PlayMesh({
                                                T = 1,
                                                Skip = true,
                                                Model = v465,
                                                Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                                            });
                                            local Weld5 = Instance.new("Weld");
                                            Weld5.Part0 = v465.PrimaryPart;
                                            Weld5.Part1 = u456;
                                            Weld5.Parent = v465.PrimaryPart;
                                            Weld5.C0 = CFrame.new(0, rnum(-7, -3) * u445.Value, 0);
                                            table.insert(u460, Weld5);
                                            local v466 = u441.Torn2:Clone();
                                            v466:ScaleTo(rnum(0.4, 0.6) * u445.Value);
                                            v466:SetPrimaryPartCFrame(u456.CFrame * CFrame.new(0, v465.PrimaryPart.Size.Y / 4, 0));
                                            PlayMesh({
                                                T = 1,
                                                Skip = true,
                                                Model = v466,
                                                Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                                            });
                                            local Weld6 = Instance.new("Weld");
                                            Weld6.Part0 = v466.PrimaryPart;
                                            Weld6.Part1 = u456;
                                            Weld6.C0 = CFrame.new(0, rnum(-10, -5) * u445.Value, 0);
                                            Weld6.Parent = v466.PrimaryPart;
                                            table.insert(u460, Weld6);
                                            local v467 = u441.Bottoms2:Clone();
                                            v467:ScaleTo(1.25 * u445.Value);
                                            v467:SetPrimaryPartCFrame(u456.CFrame * CFrame.new(0, v465.PrimaryPart.Size.Y / 4, 0));
                                            PlayMesh({
                                                T = 1,
                                                Skip = true,
                                                Model = v467,
                                                Info = TweenInfo.new(0.6, Enum.EasingStyle.Sine)
                                            });
                                            local Weld7 = Instance.new("Weld");
                                            Weld7.Part0 = v467.PrimaryPart;
                                            Weld7.Part1 = u456;
                                            Weld7.C0 = CFrame.new(0, -1, 0);
                                            Weld7.Parent = v467.PrimaryPart;
                                            table.insert(u460, Weld7);
                                            local v468 = u441.WindTimeGreen:Clone();
                                            v468:ScaleTo(rnum(0.8, 1.3) * u445.Value);
                                            local v469 = u456.CFrame * CFrame.new(0, rnum(4, 15), 0);
                                            local CFrame_Angles = CFrame.Angles;
                                            local math_random_ret = math.random(-35, 35);
                                            local math_rad_ret = math.rad(math_random_ret);
                                            local math_random_ret2 = math.random(0, 360);
                                            local math_rad_ret2 = math.rad(math_random_ret2);
                                            local math_random_ret3 = math.random(-35, 35);
                                            v468:SetPrimaryPartCFrame(v469 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                            PlayMesh({
                                                T = 0.8,
                                                Model = v468,
                                                Info = TweenInfo.new(rnum(0.12, 0.2), Enum.EasingStyle.Sine)
                                            });
                                            local v470 = u441.WindTime:Clone();
                                            v470:ScaleTo(rnum(1.1, 1.35) * u445.Value);
                                            local v471 = u456.CFrame * CFrame.new(0, rnum(4, 15), 0);
                                            local CFrame_Angles2 = CFrame.Angles;
                                            local math_random_ret4 = math.random(-35, 35);
                                            local math_rad_ret3 = math.rad(math_random_ret4);
                                            local math_random_ret5 = math.random(0, 360);
                                            local math_rad_ret4 = math.rad(math_random_ret5);
                                            local math_random_ret6 = math.random(-35, 35);
                                            v470:SetPrimaryPartCFrame(v471 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(math_random_ret6))));
                                            PlayMesh({
                                                T = 0.9,
                                                Model = v470,
                                                Info = TweenInfo.new(rnum(0.12, 0.2), Enum.EasingStyle.Sine)
                                            });

                                            for i = 1, 5 do
                                                local v472 = u441.Uh2:Clone();
                                                v472:ScaleTo(rnum(0.25, 0.7) * u445.Value);
                                                local v473 = u456.CFrame * CFrame.new(0, rnum(4, 15), 0);
                                                local CFrame_Angles3 = CFrame.Angles;
                                                local math_random_ret7 = math.random(-35, 35);
                                                local math_rad_ret5 = math.rad(math_random_ret7);
                                                local math_random_ret8 = math.random(0, 360);
                                                local math_rad_ret6 = math.rad(math_random_ret8);
                                                local math_random_ret9 = math.random(-35, 35);
                                                v472:SetPrimaryPartCFrame(v473 * CFrame_Angles3(math_rad_ret5, math_rad_ret6, (math.rad(math_random_ret9))));
                                                PlayMesh({
                                                    T = 0,
                                                    EndT = 0,
                                                    Model = v472,
                                                    Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                                                });
                                                local _ = i;
                                            end;
                                        end;

                                        task.wait(0.1);
                                    end;

                                    for _, descendant in pairs(u461:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant.Enabled = false;
                                        end;
                                    end;

                                    for _, descendant in pairs(u462:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant.Enabled = false;
                                        end;
                                    end;

                                    for _, descendant in pairs(u463:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            descendant.Enabled = false;
                                        end;
                                    end;
                                end);
                            end;
                        end)();

                        return task.delay(1.8, Compress);
                    end;

                    task.wait(0.1);
                    local v474 = u442._maid:give(u441.Up:Clone());
                    v474:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y, -0.5));
                    v474:ScaleTo(0.8);
                    v474.Parent = workspace.Thrown;

                    if incam(PrimaryPart.Position) then
                        PlayAttachment(v474);
                    end;

                    local u475 = u442._maid:give(u441.Proj:Clone());
                    u475:ScaleTo(1.6);
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = u475.PrimaryPart;
                    Weld.Part1 = char.Torso;
                    Weld.Parent = u475.PrimaryPart;
                    Weld.C0 = CFrame.new(0, 0, 3.5);
                    u475.Parent = workspace.Thrown;
                    local v476 = u442._maid:give(u441.LaunchModel:Clone());
                    v476:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(1.5707963267948966, 0, 0) * CFrame.Angles(0, 0, 0));
                    v476:ScaleTo(0.35);
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = v476,
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    task.spawn(function() -- Line: 3298
                        -- upvalues: u441 (ref), rnum (ref), PrimaryPart (copy), char (copy), PlayMesh (ref)
                        for i = 1, 5 do
                            local v477 = u441.WindTime:Clone();
                            v477:ScaleTo(rnum(0.35, 0.75));
                            local _, v478, _ = PrimaryPart.CFrame:ToOrientation();
                            local v479 = CFrame.new(char.Torso.Position) * CFrame.Angles(0, v478, 0) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(-35, 35);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(0, 360);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(-35, 35);
                            v477:SetPrimaryPartCFrame(v479 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                            PlayMesh({
                                T = 0.9,
                                Model = v477,
                                Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                            });
                            local v480 = u441.WTry1:Clone();
                            v480:ScaleTo(rnum(0.35, 0.75));
                            local _, v481, _ = PrimaryPart.CFrame:ToOrientation();
                            local v482 = CFrame.new(char.Torso.Position) * CFrame.Angles(0, v481, 0) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0);
                            local CFrame_Angles2 = CFrame.Angles;
                            local math_random_ret4 = math.random(-35, 35);
                            local math_rad_ret3 = math.rad(math_random_ret4);
                            local math_random_ret5 = math.random(0, 360);
                            local math_rad_ret4 = math.rad(math_random_ret5);
                            local math_random_ret6 = math.random(-35, 35);
                            v480:SetPrimaryPartCFrame(v482 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(math_random_ret6))));
                            PlayMesh({
                                T = 0.9,
                                Model = v480,
                                Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                            });
                            local v483 = u441.Uuuh:Clone();
                            v483:ScaleTo(rnum(0.25, 0.5));
                            local _, v484, _ = PrimaryPart.CFrame:ToOrientation();
                            local v485 = CFrame.new(char.Torso.Position) * CFrame.Angles(0, v484, 0) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0);
                            local CFrame_Angles3 = CFrame.Angles;
                            local math_random_ret7 = math.random(-35, 35);
                            local math_rad_ret5 = math.rad(math_random_ret7);
                            local math_random_ret8 = math.random(0, 360);
                            local math_rad_ret6 = math.rad(math_random_ret8);
                            local math_random_ret9 = math.random(-35, 35);
                            v483:SetPrimaryPartCFrame(v485 * CFrame_Angles3(math_rad_ret5, math_rad_ret6, (math.rad(math_random_ret9))));
                            PlayMesh({
                                T = 0,
                                EndT = 0,
                                Model = v483,
                                Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                            });
                            task.wait(0.05);
                            local _ = i;
                        end;
                    end);
                    task.wait(0.15);
                    Weld:Destroy();
                    u475.PrimaryPart.Anchored = true;
                    task.wait(0.1);
                    local v486 = u442._maid:give(u441.SmokeRing:Clone());
                    v486:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, -5) * CFrame.Angles(0, 1.5707963267948966, 0));
                    v486.Parent = workspace.Thrown;
                    v486:ScaleTo(0.6);
                    PlayAttachment(v486);
                    local v487 = u442._maid:give(u441.Up2:Clone());
                    local _, v488, _ = PrimaryPart.CFrame:ToOrientation();
                    v487:SetPrimaryPartCFrame(CFrame.new(char.Torso.Position) * CFrame.Angles(0, v488, 0) * CFrame.new(0, 0, -0.5) * CFrame.Angles(1.1344640137963142, 0, 0));
                    v487:ScaleTo(1.3);
                    v487.Parent = workspace.Thrown;

                    if incam(PrimaryPart.Position) then
                        PlayAttachment(v487);
                    end;

                    local v489 = u441.Brother:Clone();
                    v489:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                    v489:ScaleTo(2);
                    PlayMesh({
                        T = 0.5,
                        EndT = 1,
                        Model = v489,
                        Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine)
                    });
                    local v490 = u441.Brother:Clone();
                    v490:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                    v490:ScaleTo(2);
                    PlayMesh({
                        T = 0,
                        EndT = 0,
                        Model = v490,
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v491 = u441.Shock:Clone();
                    v491:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, 5) * CFrame.Angles(1.5707963267948966, 0, 0));
                    v491:ScaleTo(1.35);
                    PlayMesh({
                        T = 0.05,
                        EndT = 1,
                        Model = v491,
                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                    });
                    local v492 = u442._maid:give(u441.WindGreen:Clone());
                    v492:SetPrimaryPartCFrame(v487.PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0.4363323129985824, 0, 0));
                    v492:ScaleTo(1);
                    PlayMesh({
                        T = 0.25,
                        Model = v492,
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v493 = u442._maid:give(u441.WindGreen:Clone());
                    v493:SetPrimaryPartCFrame(v487.PrimaryPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0.4363323129985824, 0, 0));
                    v493:ScaleTo(1);
                    PlayMesh({
                        T = 0,
                        EndT = 0,
                        Model = v493,
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local u494 = u442._maid:give(Instance.new("NumberValue"));
                    u442._maid:give(u494.Changed:Connect(function() -- Line: 3369
                        -- upvalues: u475 (copy), u494 (copy)
                        u475:ScaleTo(u494.Value);
                    end));
                    u494.Value = u475:GetScale();
                    ts:Create(u494, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Value = 4.5
                    }):Play();

                    for _, descendant in pairs(u475:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    task.spawn(function() -- Line: 3382
                        -- upvalues: incam (ref), PrimaryPart (copy), u441 (ref), rnum (ref), char (copy), PlayMesh (ref)
                        for i = 1, 5 do
                            if incam(PrimaryPart.Position) then
                                local v495;

                                if math.random(1, 2) == 1 then
                                    v495 = u441.WindTime:Clone();
                                else
                                    v495 = u441.WindTime:Clone();
                                end;

                                v495:ScaleTo(rnum(0.35, 0.75));
                                local _, v496, _ = PrimaryPart.CFrame:ToOrientation();
                                local v497 = CFrame.new(char.Torso.Position) * CFrame.Angles(0, v496, 0) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(-35, 35);
                                local math_rad_ret = math.rad(math_random_ret);
                                local math_random_ret2 = math.random(0, 360);
                                local math_rad_ret2 = math.rad(math_random_ret2);
                                local math_random_ret3 = math.random(-35, 35);
                                v495:SetPrimaryPartCFrame(v497 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                PlayMesh({
                                    T = 0.8,
                                    Model = v495,
                                    Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                                });
                                local v498 = u441.Uuuh:Clone();
                                v498:ScaleTo(rnum(0.25, 0.5));
                                local _, v499, _ = PrimaryPart.CFrame:ToOrientation();
                                local v500 = CFrame.new(char.Torso.Position) * CFrame.Angles(0, v499, 0) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, 0);
                                local CFrame_Angles2 = CFrame.Angles;
                                local math_random_ret4 = math.random(-35, 35);
                                local math_rad_ret3 = math.rad(math_random_ret4);
                                local math_random_ret5 = math.random(0, 360);
                                local math_rad_ret4 = math.rad(math_random_ret5);
                                local math_random_ret6 = math.random(-35, 35);
                                v498:SetPrimaryPartCFrame(v500 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(math_random_ret6))));
                                PlayMesh({
                                    T = 0,
                                    EndT = 0,
                                    Model = v498,
                                    Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                                });
                            end;

                            task.wait(0.05);
                            local _ = i;
                        end;
                    end);
                    local v501 = u442._maid:give(u441.IAmYou:Clone());
                    local v502 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(0, 360);
                    v501:SetPrimaryPartCFrame(v502 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                    v501:ScaleTo(0.9);
                    v501.Parent = workspace.Thrown;
                    PlayMesh({
                        T = 0,
                        Model = v501,
                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                    });
                    local v503 = u442._maid:give(u441.YouAreMe:Clone());
                    local v504 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0);
                    local CFrame_Angles2 = CFrame.Angles;
                    local math_random_ret2 = math.random(0, 360);
                    v503:SetPrimaryPartCFrame(v504 * CFrame_Angles2(0, math.rad(math_random_ret2), 0));
                    v503:ScaleTo(0.9);
                    PlayMesh({
                        T = 0,
                        EndT = 0,
                        Model = v503,
                        Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine)
                    });
                    local v505 = u442._maid:give(u441.Go2:Clone());
                    local _, v506, _ = PrimaryPart.CFrame:ToOrientation();
                    v505:SetPrimaryPartCFrame(CFrame.new(char.Torso.Position) * CFrame.Angles(0, v506, 0));
                    v505:ScaleTo(2);
                    v505.Parent = workspace.Thrown;

                    for _, descendant in pairs(v505:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.ZOffset = descendant.ZOffset + 2;
                        end;
                    end;

                    PlayAttachment(v505);
                    local v507 = u442._maid:give(u441.BeamsRedux:Clone());
                    v507:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -0.7, -25) * CFrame.Angles(0, 3.141592653589793, 0));
                    v507:ScaleTo(1.25);
                    task.wait(0.1);

                    for _, descendant in pairs(v507:GetDescendants()) do
                        if string.match(descendant.Name, "Far") then
                            local CFrame2 = descendant.CFrame;
                            descendant.CFrame = descendant.CFrame * CFrame.new(0, 0, 34);
                            ts:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                CFrame = CFrame2
                            }):Play();
                        end;
                    end;

                    local u508 = {};

                    for _, descendant in pairs(v507:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            u508[descendant] = descendant.TextureSpeed;
                        end;
                    end;

                    local u509 = u442._maid:give(Instance.new("NumberValue"));
                    u442._maid:giveTask(u509.Changed:Connect(function() -- Line: 3452
                        -- upvalues: u508 (copy), u509 (copy)
                        for i, v in pairs(u508) do
                            i.TextureSpeed = v * u509.Value;
                        end;
                    end));
                    u509.Value = 3.5;
                    task.delay(0.1, function() -- Line: 3459
                        -- upvalues: ts (ref), u509 (copy)
                        ts:Create(u509, TweenInfo.new(0.76, Enum.EasingStyle.Sine), {
                            Value = 0.1
                        }):Play();
                    end);
                    local u510 = {};

                    for _, descendant in pairs(v507:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            u510[descendant] = descendant.Transparency;
                        end;
                    end;

                    local u511 = u442._maid:give(Instance.new("NumberValue"));
                    u442._maid:give(u511.Changed:Connect(function() -- Line: 3471
                        -- upvalues: u510 (copy), u511 (copy)
                        for i, v in pairs(u510) do
                            local Keypoints = v.Keypoints;

                            for i2, v2 in pairs(v.Keypoints) do
                                Keypoints[i2] = NumberSequenceKeypoint.new(v2.Time, v2.Value * u511.Value);
                            end;

                            i.Transparency = NumberSequence.new(Keypoints);
                        end;
                    end));
                    task.delay(0.25, function() -- Line: 3480
                        -- upvalues: ts (ref), u511 (copy)
                        ts:Create(u511, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                            Value = 1.2
                        }):Play();
                    end);
                    u511.Value = 1;
                    v507.Parent = workspace.Thrown;

                    return CONTINUE;
                end;
            end
        };
    end)(),
    (function(...) -- Line: 3492
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local cutscenes = Shared.cutscenes;
        local rnum = Shared.rnum;
        local ray = Shared.ray;
        local lerp = Shared.lerp;
        local bezier = Shared.bezier;
        local PlayTween = Shared.PlayTween;
        local PlayMesh = Shared.PlayMesh;
        local RaiseZIndex = Shared.RaiseZIndex;
        local LifeScale = Shared.LifeScale;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;
        local v765 = {
            TerribleTornado = function(u512, p513, p514, p515) -- Line: 3516, Name: TerribleTornado
                -- upvalues: plr (copy), emulateEnvironment (copy), ts (copy), Able (copy), bezier (copy), PlayTween (copy), PlayAttachment (copy), LifeScale (copy), rnum (copy), PlayMesh (copy), ray (copy), Shared (copy), RaiseZIndex (copy), cutscenes (copy), lerp (copy), CONTINUE (copy)
                local u516 = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
                local root = u512.root;
                local Parent = root.Parent;
                local hit = u512.hit;
                local id = u512.id;
                local u517 = {};
                local TerribleTornado = game.ReplicatedStorage.Resources.TerribleTornado;
                local u518, u519 = emulateEnvironment(game.ReplicatedStorage.Resources.TerribleTornado, u517, 25);
                local u520 = root.Parent == plr.Character and true or hit == plr.Character;
                local u521 = {
                    Brightness = game.Lighting.Brightness,
                    Ambient = game.Lighting.Ambient,
                    OutdoorAmbient = game.Lighting.OutdoorAmbient,
                    ClockTime = game.Lighting.ClockTime
                };
                local v522 = {};
                local u523 = nil;
                local u524 = true;
                local u525 = nil;

                for _, child in pairs(TerribleTornado.ImpactFrame:GetChildren()) do
                    local v526 = child:Clone();
                    v526.Visible = true;
                    v526.Size = UDim2.new(0, 1, 0, 1);
                    v526.Position = UDim2.new(0, 0, 0, 0);
                    v526.Parent = plr.PlayerGui.ShiftLock;
                    table.insert(v522, v526);
                    table.insert(u517, v526);
                end;

                local u527 = false;

                local function u529() -- Line: 3546
                    -- upvalues: u527 (ref), u520 (copy), TerribleTornado (copy), u517 (copy), plr (ref)
                    if u527 then
                        return;
                    end;

                    if not u520 then
                        return;
                    end;

                    u527 = true;
                    task.spawn(function() -- Line: 3550
                        -- upvalues: TerribleTornado (ref), u517 (ref), plr (ref)
                        local v528 = TerribleTornado.ImpactFrame:Clone();
                        table.insert(u517, v528);
                        v528.Parent = plr.PlayerGui;

                        for i = 1, 5 do
                            v528[i].ZIndex = i + 1;
                            v528[i].Visible = true;
                            task.wait(0.0253);
                            local _ = i;
                        end;

                        v528:Destroy();
                    end);
                end;

                for _, v in pairs(Parent.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        u525 = v;
                        break;
                    end;
                end;

                local u530 = nil;
                table.insert(u517, u525.Stopped:Connect(function() -- Line: 3570
                    -- upvalues: u517 (copy), u530 (ref)
                    for _, v in pairs(u517) do
                        if typeof(v) == "RBXScriptConnection" and v ~= u530 then
                            v:Disconnect();
                        end;
                    end;
                end));
                local BodyVelocity = Instance.new("BodyVelocity");

                local function go(p531, p532) -- Line: 3579
                    -- upvalues: Parent (copy), plr (ref), BodyVelocity (copy)
                    if Parent ~= plr.Character then
                        return;
                    end;

                    BodyVelocity:SetAttribute("Speed", p532 or 60);
                end;

                local u533 = false;

                local function tween(u534, p535, p536) -- Line: 3588
                    -- upvalues: u517 (copy), BodyVelocity (copy), u533 (ref), ts (ref)
                    local NumberValue = Instance.new("NumberValue");
                    table.insert(u517, NumberValue);
                    NumberValue.Value = BodyVelocity:GetAttribute(u534);
                    local PropertyChangedSignal = NumberValue:GetPropertyChangedSignal("Value");
                    table.insert(u517, PropertyChangedSignal:Connect(function() -- Line: 3592
                        -- upvalues: BodyVelocity (ref), u534 (copy), u533 (ref), NumberValue (copy)
                        BodyVelocity:SetAttribute(u534, u533 and u534 == "Speed" and 1 or NumberValue.Value);
                    end));
                    ts:Create(NumberValue, p535, p536):Play();
                end;

                BodyVelocity.Name = "moveme";
                BodyVelocity.MaxForce = Vector3.new(40000, 0, 40000);
                BodyVelocity:SetAttribute("Speed", 1.5);
                BodyVelocity:SetAttribute("Goto", 1.5);
                BodyVelocity:SetAttribute("End", 1);
                BodyVelocity:SetAttribute("Fallout", 1);
                table.insert(u517, u525.Stopped:Connect(function() -- Line: 3605
                    -- upvalues: BodyVelocity (copy)
                    BodyVelocity:SetAttribute("Fallout", 0.7);
                    BodyVelocity:SetAttribute("Goto", nil);
                end));
                local MarkerReachedSignal = u525:GetMarkerReachedSignal("velstart");
                table.insert(u517, MarkerReachedSignal:Connect(function() -- Line: 3610
                    -- upvalues: BodyVelocity (copy), root (copy), tween (copy), Parent (copy), plr (ref), u533 (ref), u517 (copy)
                    BodyVelocity.Parent = root;
                    tween("Speed", TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Value = 125
                    });
                    local Destruction = require(game.ReplicatedStorage.Destruction);

                    if Parent == plr.Character and Destruction.RidePart(root.Position) then
                        local u537 = nil;
                        u537 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 3618
                            -- upvalues: BodyVelocity (ref), u533 (ref), root (ref), u537 (ref), Destruction (copy)
                            if not (BodyVelocity.Parent and (not u533 and root.Parent)) then
                                u537:Disconnect();

                                return;
                            end;

                            local v538 = BodyVelocity.Velocity * Vector3.new(1, 0, 1);

                            if v538.Magnitude > 1 and not Destruction.RidePart(root.Position + v538.Unit * (6 + v538.Magnitude * 0.2)) then
                                u533 = true;
                                BodyVelocity:SetAttribute("Speed", 1);
                                u537:Disconnect();
                            end;
                        end);
                        table.insert(u517, u537);
                    end;
                end));
                local MarkerReachedSignal2 = u525:GetMarkerReachedSignal("velend");
                table.insert(u517, MarkerReachedSignal2:Connect(function() -- Line: 3634
                    -- upvalues: tween (copy)
                    tween("Speed", TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Value = 1
                    });
                end));
                local MarkerReachedSignal3 = u525:GetMarkerReachedSignal("punch");
                table.insert(u517, MarkerReachedSignal3:Connect(function() -- Line: 3640
                    -- upvalues: hit (copy)
                    shared.sfx({
                        SoundId = "rbxassetid://17276308169",
                        Volume = 7,
                        Parent = hit.Head
                    }):Play();
                end));
                local Color3_fromRGB_ret = Color3.fromRGB(173, 173, 173);
                local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 255);
                local u539 = u518.dash:Clone();
                table.insert(u517, u539);
                local v540 = u539[u539.Name];
                table.insert(u517, v540);
                v540.Part0 = root;
                v540.Part1 = u539;
                v540.Parent = root;
                local u541 = u518.dash2:Clone();
                table.insert(u517, u541);
                local v542 = u541[u541.Name];
                table.insert(u517, v542);
                v542.Part0 = root;
                v542.Part1 = u541;
                v542.Parent = root;
                Able({
                    On = false,
                    FX = u541
                });
                Able({
                    On = false,
                    FX = u539
                });
                local u543 = {};

                for _, child in pairs(hit:GetChildren()) do
                    if child:IsA("Accessory") and (child.AccessoryType == Enum.AccessoryType.Face or (child.AccessoryType == Enum.AccessoryType.Hair or child.AccessoryType == Enum.AccessoryType.Hat)) then
                        if child:IsA("BasePart") then
                            table.insert(u543, child);
                        else
                            table.insert(u543, child.Handle);
                        end;
                    end;
                end;

                table.insert(u543, hit.Head);

                for _, v in pairs(u543) do
                    v.Transparency = 0;
                end;

                for _, child in pairs(hit.Head:GetChildren()) do
                    if child:IsA("Decal") then
                        child.Transparency = 0;
                    end;
                end;

                local function Darkness(p544) -- Line: 3692
                    -- upvalues: u520 (copy), u519 (copy), root (copy), ts (ref), u521 (copy)
                    if not u520 then
                        return;
                    end;

                    if not p544 then
                        ts:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                            Brightness = u521.Brightness,
                            Ambient = u521.Ambient,
                            OutdoorAmbient = u521.OutdoorAmbient
                        }):Play();
                        ts:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                            ClockTime = u521.ClockTime
                        }):Play();

                        for _, child in pairs(root:GetChildren()) do
                            if child:IsA("PointLight") then
                                child:Destroy();
                            end;
                        end;

                        return;
                    end;

                    local v545 = u519._maid:give(Instance.new("PointLight"));
                    v545.Range = 0;
                    v545.Parent = root;
                    ts:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                        Brightness = 0,
                        Ambient = Color3.fromRGB(0, 0, 0),
                        OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                    }):Play();
                    ts:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                        ClockTime = 0
                    }):Play();
                    ts:Create(v545, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                        Range = 6,
                        Brightness = 1
                    }):Play();
                end;

                local function Bez(p546) -- Line: 3716
                    -- upvalues: bezier (ref)
                    local POS = p546.POS;
                    local u547 = p546.Time or 0.01;
                    local v548 = p546.Size or 1;
                    local Trail = p546.Trail;

                    local function getRandomVector3(p549, p550) -- Line: 3722
                        local math_random_ret = math.random(p549, p550);
                        local math_random_ret2 = math.random(p549, p550);
                        local math_random_ret3 = math.random(p549, p550);

                        return Vector3.new(math_random_ret, math_random_ret2, math_random_ret3);
                    end;

                    local v551 = -2.5 * v548;
                    local v552 = 2.5 * v548;
                    local v553 = -2.5 * v548;
                    local v554 = 2.5 * v548;
                    local math_random_ret = math.random(v551, v552);
                    local math_random_ret2 = math.random(v551, v552);
                    local math_random_ret3 = math.random(v551, v552);
                    local Vector3_new_ret = Vector3.new(math_random_ret, math_random_ret2, math_random_ret3);
                    local math_random_ret4 = math.random(v553, v554);
                    local math_random_ret5 = math.random(v553, v554);
                    local math_random_ret6 = math.random(v553, v554);
                    local Vector3_new_ret2 = Vector3.new(math_random_ret4, math_random_ret5, math_random_ret6);
                    local u555 = POS + Vector3_new_ret;
                    local u556 = u555 + Vector3_new_ret2;
                    local u557 = Trail:Clone();

                    for i = 1, 5 do
                        task.spawn(function() -- Line: 3749
                            -- upvalues: bezier (ref), u555 (copy), u556 (copy), POS (copy), u557 (copy), u547 (copy)
                            for i2 = 0, 1, 0.1 do
                                local v558 = bezier(i2, u555, u556, POS);
                                u557.CFrame = CFrame.new(v558);
                                u557.Parent = workspace.Thrown;
                                task.wait(u547);
                                local _ = i2;
                            end;

                            for _, descendant in pairs(u557:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            game.Debris:AddItem(u557, 1.5);
                        end);
                        local _ = i;
                    end;
                end;

                local u559 = {};
                local u715 = {
                    [385] = function() -- Line: 3770
                        -- upvalues: Able (ref), u541 (copy), PlayTween (ref)
                        Able({
                            On = true,
                            FX = u541
                        });
                        u541.white.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                        PlayTween(u541.white, {
                            Time = 0.5,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.8), NumberSequenceKeypoint.new(1, 0.8) })
                            }
                        });
                    end,

                    [456] = function() -- Line: 3779
                        -- upvalues: PlayTween (ref), u541 (copy)
                        PlayTween(u541.white, {
                            Time = 0.5,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                            }
                        });
                    end,

                    [515] = function() -- Line: 3784
                        -- upvalues: Able (ref), u541 (copy)
                        Able({
                            On = false,
                            FX = u541
                        });
                    end,

                    [270] = function() -- Line: 3788
                        -- upvalues: Bez (copy), u518 (copy), Parent (copy), u519 (copy), PlayAttachment (ref), LifeScale (ref), Able (ref), root (copy), ts (ref), PlayTween (ref)
                        task.spawn(function() -- Line: 3800
                            -- upvalues: Bez (ref), u518 (ref), Parent (ref)
                            for i = 0, 5 do
                                Bez({
                                    Time = 0.02,
                                    Trail = u518.Trail,
                                    POS = Parent["Right Arm"].Position,
                                    Size = math.random(3, 6)
                                });
                                task.wait(0.1);
                                local _ = i;
                            end;
                        end);
                        task.wait(0.5);
                        local v560 = u519._maid:give(u518.Combine:Clone());
                        v560:ScaleTo(0.5);
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = v560.PrimaryPart;
                        Weld.Part1 = Parent["Right Arm"];
                        Weld.C0 = CFrame.new(0, 1, 0);
                        Weld.Parent = v560.PrimaryPart;
                        v560.Parent = workspace.Thrown;
                        PlayAttachment(v560);
                        u519.Combine = v560;
                        task.delay(1, function() -- Line: 3819
                            -- upvalues: u519 (ref), u518 (ref), Parent (ref), LifeScale (ref)
                            u519.Maybe = u519._maid:give(u518.Maybe:Clone());
                            u519.Maybe:ScaleTo(0.7);
                            local Weld2 = Instance.new("Weld");
                            Weld2.Part0 = u519.Maybe.PrimaryPart;
                            Weld2.Part1 = Parent["Right Arm"];
                            Weld2.C0 = CFrame.new(0, 1, 0);
                            Weld2.Parent = u519.Maybe.PrimaryPart;
                            u519.Maybe.Parent = workspace.Thrown;
                            LifeScale({
                                Scale = 0.7,
                                FX = u519.Maybe
                            });
                        end);
                        Able({
                            On = true,
                            FX = v560
                        });
                        task.wait(2.3);
                        Able({
                            On = false,
                            FX = u519.Maybe
                        });
                        local u561 = u519._maid:give(u518.DragWind:Clone());
                        u561:SetPrimaryPartCFrame(root.CFrame * CFrame.new(0, -root.Size.Y * 1.5, 0));
                        u561:ScaleTo(3.5);
                        u561.Parent = workspace.Thrown;
                        local u562 = u519._maid:give(Instance.new("NumberValue"));
                        u519._maid:give(u562.Changed:Connect(function() -- Line: 3843
                            -- upvalues: u561 (copy), u562 (copy)
                            u561:ScaleTo(u562.Value);
                        end));
                        u562.Value = u561:GetScale();
                        LifeScale({
                            Scale = 0.6,
                            FX = u561
                        });
                        ts:Create(u562, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                            Value = 10
                        }):Play();
                        ts:Create(u561.PrimaryPart, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                            CFrame = u561.PrimaryPart.CFrame * CFrame.new(0, 0, 18)
                        }):Play();
                        local u563 = u519._maid:give(u518.ohye:Clone());
                        local Weld2 = Instance.new("Weld");
                        Weld2.Part0 = u563.PrimaryPart;
                        Weld2.Part1 = Parent["Right Arm"];
                        Weld2.C0 = CFrame.new(0, 1, 0) * CFrame.Angles(1.5707963267948966, 0, 0);
                        Weld2.Parent = u563.PrimaryPart;
                        u563.Parent = workspace.Thrown;
                        u519.ohye = u563;
                        local u564 = u519._maid:give(Instance.new("NumberValue"));
                        u519._maid:giveTask(u564.Changed:Connect(function() -- Line: 3862
                            -- upvalues: u563 (copy), u564 (copy)
                            u563:ScaleTo(u564.Value);
                        end));
                        u564.Value = u563:GetScale();
                        ts:Create(u564, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                            Value = 2
                        }):Play();
                        task.delay(0.3, function() -- Line: 3870
                            -- upvalues: u519 (ref), u518 (ref), Parent (ref), ts (ref), Able (ref)
                            local u565 = u519._maid:give(u518.landRays:Clone());
                            u565:ScaleTo(0.2);
                            local Weld3 = Instance.new("Weld");
                            Weld3.Part0 = u565.PrimaryPart;
                            Weld3.Part1 = Parent["Right Arm"];
                            Weld3.C0 = CFrame.new(0, 1, 0) * CFrame.Angles(1.5707963267948966, 0, 0);
                            Weld3.Parent = u565.PrimaryPart;
                            u565.Parent = workspace.Thrown;
                            u519.landRays = u565;
                            local u566 = u519._maid:give(Instance.new("NumberValue"));
                            u519._maid:giveTask(u566.Changed:Connect(function() -- Line: 3883
                                -- upvalues: u565 (copy), u566 (copy)
                                u565:ScaleTo(u566.Value);
                            end));
                            u566.Value = u565:GetScale();
                            ts:Create(u566, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Value = 0.4
                            }):Play();
                            task.wait(2.5);
                            ts:Create(u566, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Value = 0.8
                            }):Play();
                            task.wait(1.5);
                            Able({
                                On = false,
                                FX = u565
                            });
                        end);
                        task.wait(1.8);

                        for _, descendant in pairs(u563:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                PlayTween(descendant, {
                                    Time = 0.25,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(descendant, 0.25);
                            end;
                        end;

                        Able({
                            On = false,
                            FX = u563
                        });
                        ts:Create(u564, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                            Value = 4.5
                        }):Play();
                        task.wait(2);
                        Able({
                            On = false,
                            FX = v560
                        });
                        task.wait(0.4);
                        Able({
                            On = false,
                            FX = u561
                        });
                    end,

                    [420] = function() -- Line: 3921
                        -- upvalues: u519 (copy), u518 (copy), Parent (copy), PlayTween (ref), hit (copy), rnum (ref), PlayMesh (ref), ray (ref), u520 (copy), u517 (copy), ts (ref), Shared (ref), u512 (copy), root (copy), PlayAttachment (ref), LifeScale (ref), u516 (copy), TerribleTornado (copy), Able (ref), u524 (ref), Color3_fromRGB_ret (copy), root (copy), plr (ref), Color3_fromRGB_ret2 (copy)
                        local u567 = u519._maid:give(u518.PunchingWind:Clone());
                        u567:ScaleTo(0.6);
                        local u568 = u519._maid:give(Instance.new("NumberValue"));
                        u519._maid:giveTask(u568.Changed:Connect(function() -- Line: 3927
                            -- upvalues: u567 (copy), u568 (copy)
                            u567:ScaleTo(u568.Value);
                        end));
                        u519.PunchingWind = u567;
                        u568.Value = u567:GetScale();
                        task.delay(0.8, function() -- Line: 3934
                            -- upvalues: u567 (copy), Parent (ref), u518 (ref), u568 (copy), PlayTween (ref), u519 (ref), hit (ref), rnum (ref), PlayMesh (ref), ray (ref), u520 (ref), u517 (ref), ts (ref), Shared (ref), u512 (ref), root (ref), PlayAttachment (ref), LifeScale (ref), u516 (ref), TerribleTornado (ref), Able (ref), u524 (ref), Color3_fromRGB_ret (ref), root (ref), plr (ref), Color3_fromRGB_ret2 (ref)
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u567.PrimaryPart;
                            Weld.Part1 = Parent["Right Arm"];
                            Weld.C0 = CFrame.new(0, 1, 0);
                            Weld.Parent = u567.PrimaryPart;
                            u567.Parent = workspace.Thrown;
                            local v569 = tick();
                            local v570 = 0;
                            local v571 = false;

                            while tick() - v569 < 4.2 do
                                v570 = v570 + 1;
                                local CFrame2 = u567.PrimaryPart.CFrame;

                                if v570 % 2 == 0 then
                                    local v572 = u518["Cylinder.017"]:Clone();
                                    v572.CFrame = CFrame2 * CFrame.Angles(0, 1.5707963267948966, 0);
                                    local CFrame3 = v572.CFrame;
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    v572.CFrame = CFrame3 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                                    v572.Size = Vector3.new(7, 2, 7) * u568.Value;
                                    v572.Parent = workspace.Thrown;
                                    game.Debris:AddItem(v572, 1);
                                    local v573 = {
                                        Time = 0.15,
                                        EasingStyle = "MozillaCurve"
                                    };
                                    local v574 = {
                                        Size = Vector3.new(14, 5, 14),
                                        Transparency = 1
                                    };
                                    local CFrame4 = v572.CFrame;
                                    local CFrame_Angles2 = CFrame.Angles;
                                    local math_random_ret2 = math.random(0, 360);
                                    v574.CFrame = CFrame4 * CFrame_Angles2(0, math.rad(math_random_ret2), 0);
                                    v573.Goal = v574;
                                    PlayTween(v572, v573);
                                    local v575 = u518.Ring:Clone();
                                    v575.CFrame = CFrame2 * CFrame.Angles(0, 1.5707963267948966, 0);
                                    v575.Size = Vector3.new(10, 2, 10) * u568.Value;
                                    v575.Parent = workspace.Thrown;
                                    game.Debris:AddItem(v575, 1);
                                    PlayTween(v575, {
                                        Time = 0.3,
                                        EasingStyle = "EntranceExpressive",
                                        Goal = {
                                            Size = Vector3.new(50, 3, 50),
                                            Transparency = 1,
                                            CFrame = v575.CFrame * CFrame.new(0, 10, 0)
                                        }
                                    });
                                    local v576 = u518.Wind:Clone();
                                    local CFrame_Angles3 = CFrame.Angles;
                                    local math_random_ret3 = math.random(0, 360);
                                    v576.CFrame = CFrame2 * CFrame_Angles3(0, math.rad(math_random_ret3), 0);
                                    v576.Size = Vector3.new(5, 2, 5) * u568.Value;
                                    v576.Parent = workspace.Thrown;
                                    PlayTween(v576, {
                                        EasingStyle = "MozillaCurve",
                                        Time = 0.5,
                                        Goal = {
                                            Transparency = 1,
                                            Size = Vector3.new(45, 10, 45) * u568.Value,
                                            CFrame = v576.CFrame * CFrame.Angles(0, 3.141592653589793, 0)
                                        }
                                    });
                                    game.Debris:AddItem(v576, 0.5);

                                    if v570 > 36 then
                                        local v577 = u518.spm:Clone();
                                        v577.CFrame = CFrame2 * CFrame.Angles(-1.5707963267948966, 0, 0);
                                        v577.Size = Vector3.new(90, 90, 2) * u568.Value;
                                        v577.Transparency = 0.6;
                                        v577.Parent = workspace.Thrown;
                                        PlayTween(v577, {
                                            EasingStyle = "EntranceExpressive",
                                            Time = 0.15,
                                            Goal = {
                                                Transparency = 1,
                                                Size = Vector3.new(20, 20, 40) * u568.Value,
                                                CFrame = v577.CFrame
                                            }
                                        });
                                        game.Debris:AddItem(v577, 0.15);
                                    end;
                                end;

                                if v570 > 30 and not u519.NotRN then
                                    if not v571 then
                                        task.delay(0.1, function() -- Line: 3988
                                            -- upvalues: Parent (ref)
                                            shared.sfx({
                                                SoundId = "rbxassetid://17293944193",
                                                Volume = 8,
                                                Parent = Parent.Torso
                                            }):Play();
                                        end);
                                        task.delay(0.3, function() -- Line: 3995
                                            -- upvalues: hit (ref)
                                            shared.sfx({
                                                SoundId = "rbxassetid://17278380943",
                                                Volume = 10,
                                                Parent = hit.Torso
                                            }):Play();
                                        end);
                                        v571 = true;
                                    end;

                                    for i = 1, 15 do
                                        local v578 = rnum(0.08, 0.1);
                                        local v579 = u518.ShardSphere:Clone();
                                        game.Debris:AddItem(v579, v578);
                                        local v580 = CFrame2 * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(math.random(-40, 40), math.random(-40, 40), math.random(10, 90));
                                        v579.CFrame = CFrame.new(CFrame2 * CFrame.new(0, 0, 0).Position, v580.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                                        v579.Parent = workspace.Thrown;
                                        local Mesh = v579.Mesh;
                                        local math_random_ret = math.random(10, 20);
                                        Mesh.Scale = Vector3.new(4, math_random_ret, 4) * u568.Value;
                                        PlayTween(v579, {
                                            EasingStyle = "EntranceExpressive",
                                            Time = v578,
                                            Goal = {
                                                Position = v580.Position
                                            }
                                        });
                                        local Mesh2 = v579.Mesh;
                                        local v581 = {
                                            EasingStyle = "EntranceExpressive",
                                            Time = v578
                                        };
                                        local v582 = {};
                                        local math_random_ret2 = math.random(30, 40);
                                        v582.Scale = Vector3.new(0, math_random_ret2, 0) * u568.Value;
                                        v581.Goal = v582;
                                        PlayTween(Mesh2, v581);
                                        local _ = i;
                                    end;
                                end;

                                if v570 > 30 and not u519.NotRN then
                                    local v583 = rnum(0.1, 0.2);
                                    local v584 = u518.ShardSphere:Clone();
                                    local v585 = CFrame2 * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(0, 0, 90);
                                    v584.CFrame = CFrame.new(CFrame2 * CFrame.new(0, 30, 0).Position, v585.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                                    v584.Parent = workspace.Thrown;
                                    local Mesh = v584.Mesh;
                                    local math_random_ret = math.random(10, 20);
                                    Mesh.Scale = Vector3.new(4, math_random_ret, 4) * u568.Value * 5;
                                    PlayTween(v584, {
                                        EasingStyle = "EntranceExpressive",
                                        Time = v583,
                                        Goal = {
                                            Position = v585.Position
                                        }
                                    });
                                    local Mesh2 = v584.Mesh;
                                    local v586 = {
                                        EasingStyle = "EntranceExpressive",
                                        Time = v583
                                    };
                                    local v587 = {};
                                    local math_random_ret2 = math.random(30, 40);
                                    v587.Scale = Vector3.new(0, math_random_ret2, 0) * u568.Value * 5;
                                    v586.Goal = v587;
                                    PlayTween(Mesh2, v586);
                                    game.Debris:AddItem(v584, v583);

                                    if v570 % 2 == 0 then
                                        for i = 1, 2 do
                                            local v588 = u519._maid:give(u518.TBottom:Clone());
                                            v588:ScaleTo(i * 5);
                                            local v589 = v584.CFrame * CFrame.new(0, i * -3.5, 0);
                                            local CFrame_Angles = CFrame.Angles;
                                            local math_random_ret3 = math.random(0, 360);
                                            v588:SetPrimaryPartCFrame(v589 * CFrame_Angles(3.141592653589793, math.rad(math_random_ret3), 0));
                                            PlayMesh({
                                                T = 0,
                                                EndT = 1,
                                                Model = v588,
                                                Info = TweenInfo.new(i * 0.25, Enum.EasingStyle.Exponential)
                                            });
                                            game.Debris:AddItem(v588, 0.5);
                                            local _ = i;
                                        end;
                                    end;
                                elseif v570 > 20 and (v570 % 2 == 0 and not u519.NotRN) then
                                    local v590 = rnum(0.08, 0.1);
                                    local v591 = u518.ShardSphere:Clone();
                                    local v592 = CFrame2 * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(0, 0, 90);
                                    v591.CFrame = CFrame.new(CFrame2 * CFrame.new(0, 30, 0).Position, v592.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                                    v591.Parent = workspace.Thrown;
                                    local Mesh = v591.Mesh;
                                    local math_random_ret = math.random(10, 20);
                                    Mesh.Scale = Vector3.new(4, math_random_ret, 4) * u568.Value * 5;
                                    PlayTween(v591, {
                                        EasingStyle = "EntranceExpressive",
                                        Time = v590,
                                        Goal = {
                                            Position = v592.Position
                                        }
                                    });
                                    local Mesh2 = v591.Mesh;
                                    local v593 = {
                                        EasingStyle = "EntranceExpressive",
                                        Time = v590
                                    };
                                    local v594 = {};
                                    local math_random_ret2 = math.random(30, 40);
                                    v594.Scale = Vector3.new(0, math_random_ret2, 0) * u568.Value * 5;
                                    v593.Goal = v594;
                                    PlayTween(Mesh2, v593);
                                    game.Debris:AddItem(v591, v590);
                                end;

                                task.wait(0.08);
                            end;

                            local Torso = hit.Torso;
                            local v595 = ray({
                                dir = Vector3.new(0, -10, 0),
                                orig = Torso.Position
                            });
                            local u596 = {};
                            local u597 = {};

                            for i = 1, u520 and 20 or 5 do
                                local v598 = rnum(0.2, 3);
                                local Part = Instance.new("Part");
                                Part.CollisionGroup = "nocol";
                                local CFrame_new = CFrame.new;
                                local Position = Torso.Position;
                                local v599 = rnum(-15, 15);
                                local v600 = CFrame_new(Position + Vector3.new(v599, 0, rnum(-15, 15)));
                                local CFrame_Angles = CFrame.Angles;
                                local v601 = rnum(-360, 360);
                                local math_rad_ret = math.rad(v601);
                                local v602 = rnum(-360, 360);
                                local math_rad_ret2 = math.rad(v602);
                                local v603 = rnum(-360, 360);
                                Part.CFrame = v600 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v603)));
                                Part.Size = Vector3.new(v598, v598, v598);
                                Part.Color = v595.Color;
                                Part.CanCollide = true;
                                Part.Anchored = false;
                                Part.Material = v595.Material;
                                Part.Transparency = v595.Transparency;
                                Part:SetAttribute("CanGoThroughCamera", true);
                                Part.Transparency = v595.Transparency;
                                Part.Parent = workspace.Thrown;
                                table.insert(u596, Part);
                                table.insert(u517, Part);
                                game.Debris:AddItem(Part, 10);
                                local _ = i;
                            end;

                            local PointLight = Instance.new("PointLight");

                            if u520 then
                                local Attachment = Instance.new("Attachment");
                                Attachment.Parent = workspace.Terrain;
                                table.insert(u517, Attachment);
                                Attachment.WorldPosition = hit.Torso.Position + Vector3.new(0, 2, 0);
                                PointLight.Range = 13;
                                PointLight.Color = Color3.fromRGB(125, 255, 155);
                                PointLight.Brightness = 3;
                                PointLight.Parent = Attachment;
                            end;

                            table.insert(u517, PointLight);
                            local u604 = tick();
                            local u605 = nil;
                            u605 = shared.loop(function() -- Line: 4097
                                -- upvalues: u604 (copy), u596 (copy), ts (ref), PointLight (copy), u605 (ref), u597 (copy), Torso (copy), rnum (ref)
                                if tick() - u604 > 0.7 then
                                    for _, v in pairs(u596) do
                                        ts:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                            Size = Vector3.new()
                                        }):Play();
                                    end;

                                    PointLight:Destroy();

                                    return u605();
                                end;

                                for _, v in pairs(u596) do
                                    if not u597[v] then
                                        u597[v] = { (15 - (Torso.Position - v.Position).magnitude) * 8 };
                                        local BodyVelocity2 = Instance.new("BodyVelocity");
                                        BodyVelocity2.MaxForce = Vector3.new(40000, 40000, 40000);
                                        BodyVelocity2.Velocity = Vector3.new(0, u597[v][1], 0);
                                        BodyVelocity2.Parent = v;
                                        u597[v][2] = BodyVelocity2;
                                        local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                                        local math_random_ret = math.random(-10, 10);
                                        local math_random_ret2 = math.random(-5, 5);
                                        BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret, math_random_ret2, math.random(-6, 6)) * rnum(0.5, 1);
                                        BodyAngularVelocity.MaxTorque = Vector3.new(2000000000, 2000000000, 2000000000);
                                        BodyAngularVelocity.Parent = v;
                                        u597[v][3] = BodyAngularVelocity;
                                    end;

                                    local v606 = u597[v];
                                    local v607 = v606[2];
                                    v607.Velocity = v607.Velocity * Vector3.new(0, 0.92, 0);
                                    local v608 = v606[3];
                                    v608.AngularVelocity = v608.AngularVelocity * 0.98;
                                end;
                            end, 60);
                            local CFrame_new_ret = CFrame.new(Torso.Position + Vector3.new(0, 5, 0));

                            if u520 then
                                Shared.repfire({
                                    Effect = "Backhand",
                                    Initial = 45,
                                    Transparency = 0,
                                    Time = 0.6,
                                    Down = Vector3.new(0, 0, 0),
                                    Size = 1,
                                    Add = 15,
                                    Origin = CFrame_new_ret + Vector3.new(0, 40, 0),
                                    CFrame = CFrame_new_ret + Vector3.new(0, -10, 0)
                                });
                            end;

                            local Seed = u512.Seed;

                            for i = 1, 3 do
                                Shared.repfire({
                                    Effect = "Ground Crater",
                                    Seed = Seed,
                                    start = Torso.Position + Vector3.new(0, 0.2, 0),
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

                            shared.sfx({
                                SoundId = "rbxassetid://17276580359",
                                Volume = 8,
                                CFrame = hit.Torso.CFrame
                            }):Play();
                            task.wait(0.1);

                            for i = 0, 2 do
                                local CFrame2 = u567.PrimaryPart.CFrame;
                                local v609 = rnum(0.08, 0.1);
                                local v610 = u518.ShardSphere:Clone();
                                local v611 = CFrame2 * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(0, 0, 90);
                                v610.CFrame = CFrame.new(CFrame2 * CFrame.new(0, 30, 0).Position, v611.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
                                v610.Parent = workspace.Thrown;
                                local Mesh = v610.Mesh;
                                local math_random_ret = math.random(10, 20);
                                Mesh.Scale = Vector3.new(4, math_random_ret, 4) * u568.Value * 5;
                                PlayTween(v610, {
                                    EasingStyle = "EntranceExpressive",
                                    Time = v609,
                                    Goal = {
                                        Position = v611.Position
                                    }
                                });
                                local Mesh2 = v610.Mesh;
                                local v612 = {
                                    EasingStyle = "EntranceExpressive",
                                    Time = v609
                                };
                                local v613 = {};
                                local math_random_ret2 = math.random(30, 40);
                                v613.Scale = Vector3.new(0, math_random_ret2, 0) * u568.Value * 5;
                                v612.Goal = v613;
                                PlayTween(Mesh2, v612);
                                game.Debris:AddItem(v610, v609);
                                task.wait(0.05);
                                local _ = i;
                            end;

                            local function Try2() -- Line: 4193
                                -- upvalues: root (ref), u518 (ref), PlayMesh (ref), u519 (ref), PlayAttachment (ref), LifeScale (ref), u516 (ref), rnum (ref), TerribleTornado (ref), ts (ref), Able (ref), u524 (ref), u517 (ref), Color3_fromRGB_ret (ref), PlayTween (ref), root (ref), u520 (ref), plr (ref), Shared (ref), u512 (ref), Color3_fromRGB_ret2 (ref)
                                local u614 = root.CFrame * CFrame.new(0, 0, 0);
                                local Destruction = require(game.ReplicatedStorage.Destruction);
                                local u615 = Destruction.RideKeep(u614);
                                local u616 = type(u615) == "table" and game:GetService("RunService").RenderStepped or game:GetService("RunService").Heartbeat;
                                local v617 = u518.Shockwave:Clone();
                                v617:ScaleTo(5.1);
                                v617:SetPrimaryPartCFrame(u614 * CFrame.new(0, 175, 3) * CFrame.Angles(0, 0, 1.5707963267948966));
                                PlayMesh({
                                    T = 0.92,
                                    EndT = 1,
                                    Model = v617,
                                    Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                                });
                                local v618 = u518.Shockwave:Clone();
                                v618:ScaleTo(4.1);
                                v618:SetPrimaryPartCFrame(u614 * CFrame.new(0, 175, 3) * CFrame.Angles(0, 0, 1.5707963267948966));
                                PlayMesh({
                                    T = 0.92,
                                    EndT = 0,
                                    Model = v618,
                                    Info = TweenInfo.new(0.05, Enum.EasingStyle.Exponential)
                                });
                                local v619 = u518.Shockwave:Clone();
                                v619:ScaleTo(5.1);
                                v619:SetPrimaryPartCFrame(u614 * CFrame.new(0, 175, 3) * CFrame.Angles(0, 0, 1.5707963267948966));
                                PlayMesh({
                                    T = 0.92,
                                    EndT = 0,
                                    Model = v619,
                                    Info = TweenInfo.new(0.05, Enum.EasingStyle.Exponential)
                                });
                                local v620 = u518.Shockwave2:Clone();
                                v620:ScaleTo(4.1);
                                v620:SetPrimaryPartCFrame(u614 * CFrame.new(0, 175, 3) * CFrame.Angles(0, 0, 1.5707963267948966));
                                PlayMesh({
                                    T = 0.92,
                                    EndT = 0,
                                    Model = v620,
                                    Info = TweenInfo.new(0.05, Enum.EasingStyle.Exponential)
                                });
                                local v621 = u518.Shockwave2:Clone();
                                v621:ScaleTo(5.1);
                                v621:SetPrimaryPartCFrame(u614 * CFrame.new(0, 175, 3) * CFrame.Angles(0, 0, 1.5707963267948966));
                                PlayMesh({
                                    T = 0.92,
                                    EndT = 1,
                                    Model = v621,
                                    Info = TweenInfo.new(0.35, Enum.EasingStyle.Exponential)
                                });
                                u519.SmokePlume = u519._maid:give(u518.SmokePlumeV2:Clone());
                                u519.SmokePlume:SetPrimaryPartCFrame(u614);
                                u519.SmokePlume.Parent = workspace.Thrown;
                                u519.SmokePlume:ScaleTo(2);
                                PlayAttachment(u519.SmokePlume);
                                LifeScale({
                                    Scale = 0.2,
                                    FX = u519.SmokePlume
                                });

                                local function Rocks() -- Line: 4235
                                    -- upvalues: u516 (ref), u519 (ref), rnum (ref), TerribleTornado (ref), u614 (copy), u615 (copy), ts (ref), Destruction (copy), Able (ref), u616 (copy)
                                    local v622 = {};

                                    for i = 1, u516 and 8 or 20 do
                                        local u623 = u519._maid:give(Instance.new("NumberValue"));
                                        local v624 = u519._maid:give(Instance.new("NumberValue"));
                                        local u625 = u519._maid:give(Instance.new("NumberValue"));
                                        local v626 = rnum(0, 360);
                                        local v627 = TerribleTornado.Rock:GetChildren()[math.random(1, #TerribleTornado.Rock:GetChildren())];
                                        local v628 = u519._maid:give(v627:Clone());
                                        local v629 = rnum(0.7, 1.4);
                                        v628.CFrame = u614;
                                        local v630;

                                        if type(u615) == "table" then
                                            v628.Anchored = true;
                                            v628:SetAttribute("RideOwn", true);
                                            v630 = i;

                                            for _, descendant in v628:GetDescendants() do
                                                if descendant:IsA("ParticleEmitter") then
                                                    descendant.LockedToPart = true;
                                                end;
                                            end;
                                        else
                                            v630 = i;
                                        end;

                                        local v631 = v628.Size * rnum(1.7, 2.7);
                                        v628.Size = Vector3.new(0, 0, 0);
                                        v622[v628] = {
                                            Dist = u623,
                                            Height = v624,
                                            Spin = u625,
                                            Rot = v626,
                                            Size = v631,
                                            amplitude = rnum(0.7, 1.3),
                                            frequency = rnum(0.5, 1.5),
                                            RotScale = v629
                                        };
                                        u623.Value = rnum(3, 6);
                                        v628.Parent = workspace.Thrown;
                                        ts:Create(v628, TweenInfo.new(rnum(0.1, 0.2), Enum.EasingStyle.Sine), {
                                            Size = v631 * 0.9
                                        }):Play();
                                        ts:Create(u625, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                            Value = rnum(0.03, 0.05)
                                        }):Play();
                                        ts:Create(u623, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                            Value = rnum(10, 35)
                                        }):Play();
                                        v624.Value = rnum(-20, -10);
                                        ts:Create(v624, TweenInfo.new(rnum(0.2, 0.4), Enum.EasingStyle.Quad), {
                                            Value = rnum(2, 68)
                                        }):Play();
                                        task.delay(0.8, function() -- Line: 4267
                                            -- upvalues: ts (ref), u625 (copy), rnum (ref), u623 (copy)
                                            ts:Create(u625, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                                                Value = rnum(0.35, 0.45)
                                            }):Play();
                                            ts:Create(u623, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                                Value = rnum(60, 190)
                                            }):Play();
                                        end);
                                    end;

                                    local v632 = tick();
                                    local v633 = 0;

                                    while v622 and tick() - v632 < 3 do
                                        local v634 = Destruction.RideGet(u615);

                                        for i, v in pairs(v622) do
                                            v633 = v633 + v.Spin.Value;
                                            i.CFrame = v634 * CFrame.Angles(0, -math.rad((v633 + v.Rot) * v.RotScale), 0) * CFrame.new(0, v.Height.Value, v.Dist.Value);

                                            if tick() - v632 > 2.7 and not v.Finished then
                                                v622[i].Finished = true;
                                                ts:Create(i, TweenInfo.new(rnum(0.1, 0.2), Enum.EasingStyle.Sine), {
                                                    Size = Vector3.new(0, 0, 0)
                                                }):Play();
                                                Able({
                                                    On = false,
                                                    FX = i
                                                });
                                            elseif tick() - v632 < 2.7 and tick() - v632 > 2 then
                                                local Size = v.Size;
                                                local amplitude = v.amplitude;
                                                local v635 = 6.283185307179586 * v.frequency * tick();
                                                i.Size = Size * (amplitude * math.sin(v635));
                                                local math_max_ret = math.max(i.Size.X, i.Size.Y, i.Size.Z);

                                                if math_max_ret < 2 and not v622[i].Off then
                                                    v622[i].Off = true;
                                                    Able({
                                                        On = false,
                                                        FX = i
                                                    });
                                                elseif math_max_ret > 2 and v622[i].Off then
                                                    Able({
                                                        On = true,
                                                        FX = i
                                                    });
                                                end;
                                            end;
                                        end;

                                        u616:Wait();
                                    end;
                                end;

                                local u636 = u519._maid:give(Instance.new("NumberValue"));
                                u636.Value = 4.5;
                                local u637 = {};
                                local u638 = tick();
                                spawn(function() -- Line: 4318
                                    -- upvalues: u638 (copy), u524 (ref), u637 (copy)
                                    while tick() - u638 < 25 and u524 do
                                        for i = #u637, 1, -1 do
                                            local v639 = u637[i];
                                            local v640;

                                            if v639.Parent then
                                                v639.CFrame = v639.CFrame * CFrame.Angles(0, -0.6981317007977318, 0);
                                                v640 = i;
                                            else
                                                table.remove(u637, i);
                                                v640 = i;
                                            end;
                                        end;

                                        task.wait(0.01);
                                    end;
                                end);
                                local u641 = {};

                                local function CreateWave(p642, p643) -- Line: 4333
                                    -- upvalues: u641 (copy), u517 (ref), Color3_fromRGB_ret (ref), rnum (ref), u636 (copy), PlayTween (ref), u637 (copy)
                                    local v644 = { 0, 6 };
                                    local v645 = { 1.5, 2.2 };
                                    local u646 = u641[p642];

                                    if not u646 then
                                        local Folder = p642.Folder;
                                        local v647 = {};

                                        for i = 1, #Folder:GetChildren() do
                                            v647[i] = (Folder:FindFirstChild((tostring(i))) or Folder:GetChildren()[#Folder:GetChildren()]).Texture;
                                            local _ = i;
                                        end;

                                        local v648 = p642:Clone();
                                        v648.Folder:Destroy();
                                        u646 = { v648, v647 };
                                        u641[p642] = u646;
                                    end;

                                    local u649 = u646[1]:Clone();
                                    table.insert(u517, u649);
                                    u649.Decal.Color3 = Color3_fromRGB_ret;
                                    local v650 = p643 * CFrame.new(0, rnum(v644[1], v644[2]), 0);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(-5, 5);
                                    local math_rad_ret = math.rad(math_random_ret);
                                    local math_random_ret2 = math.random(-360, 360);
                                    local math_rad_ret2 = math.rad(math_random_ret2);
                                    local math_random_ret3 = math.random(-5, 5);
                                    u649.CFrame = v650 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                                    local Scale = u649.Mesh.Scale;
                                    u649.Mesh.Scale = u649.Mesh.Scale * 0.8 * u636.Value * 2;
                                    u649.Decal.Transparency = 1;
                                    PlayTween(u649.Decal, {
                                        Time = 0.1,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = 0
                                        }
                                    });
                                    u649.Mesh.Scale = Scale;
                                    local v651 = Scale * rnum(v645[1], v645[2]) * u636.Value;
                                    PlayTween(u649.Mesh, {
                                        Time = 0.9,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Scale = v651
                                        }
                                    });
                                    u649.Parent = workspace.Thrown;
                                    local Decal = u649.Decal;
                                    task.spawn(function() -- Line: 4366
                                        -- upvalues: u646 (ref), Decal (copy), u649 (copy)
                                        for _, v in ipairs(u646[2]) do
                                            Decal.Texture = v;
                                            task.wait(0.01);
                                        end;

                                        u649:Destroy();
                                    end);
                                    table.insert(u637, u649);
                                end;

                                local u652 = u519._maid:give(Instance.new("NumberValue"));
                                u652.Value = 1.5;
                                ts:Create(u652, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                    Value = 3.3
                                }):Play();
                                local u653 = u519._maid:give(Instance.new("NumberValue"));
                                u653.Value = 0.02;
                                ts:Create(u653, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                    Value = 0.26
                                });
                                local u654 = u519._maid:give(Instance.new("NumberValue"));
                                u654.Value = 1;
                                ts:Create(u654, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                    Value = 3
                                });
                                shared.sfx({
                                    SoundId = "rbxassetid://17276338169",
                                    Volume = 8,
                                    CFrame = root.CFrame + Vector3.new(0, 10, 0),
                                    RollOffMode = Enum.RollOffMode.LinearSquare
                                }):Play();
                                shared.sfx({
                                    SoundId = "rbxassetid://17276338362",
                                    Volume = 8,
                                    CFrame = root.CFrame + Vector3.new(0, 10, 0),
                                    RollOffMode = Enum.RollOffMode.LinearSquare
                                }):Play();
                                shared.sfx({
                                    SoundId = "rbxassetid://17279254633",
                                    Volume = 8,
                                    CFrame = root.CFrame + Vector3.new(0, 10, 0),
                                    RollOffMode = Enum.RollOffMode.LinearSquare
                                }):Play();
                                shared.sfx({
                                    SoundId = "rbxassetid://17276338609",
                                    Volume = 8,
                                    CFrame = root.CFrame + Vector3.new(0, 10, 0),
                                    RollOffMode = Enum.RollOffMode.LinearSquare
                                }):Play();
                                shared.sfx({
                                    SoundId = "rbxassetid://17276400274",
                                    Volume = 8.5,
                                    CFrame = root.CFrame + Vector3.new(0, 10, 0),
                                    RollOffMode = Enum.RollOffMode.LinearSquare
                                }):Play();
                                shared.sfx({
                                    SoundId = "rbxassetid://17276509840",
                                    Volume = 10,
                                    CFrame = root.CFrame
                                }):Play();

                                if not u520 and (plr.Character.PrimaryPart.Position - root.Position).magnitude <= 200 then
                                    Shared.repfire({
                                        Effect = "Camshake",
                                        Intensity = 17,
                                        Last = 1
                                    });
                                end;

                                local Seed2 = u512.Seed;

                                for i = 1, 4 do
                                    Shared.repfire({
                                        Effect = "Ground Crater",
                                        Seed = Seed2,
                                        start = root.Position + Vector3.new(0, 0.1, 0),
                                        ["end"] = Vector3.new(0, -14, 0),
                                        amount = i / 2 + 6,
                                        nosound = true,
                                        nosmoke = true,
                                        stronger = i <= 2 and {
                                            minus = 0
                                        } or false,
                                        sizemult = i * 1.35,
                                        size = i * 2.75
                                    });
                                    local _ = i;
                                end;

                                task.spawn(Rocks);
                                task.spawn(function() -- Line: 4453
                                    -- upvalues: u516 (ref), u518 (ref), u652 (copy), PlayMesh (ref), root (ref), u654 (copy), Color3_fromRGB_ret2 (ref), Destruction (copy), u615 (copy), Color3_fromRGB_ret (ref), u653 (copy), ts (ref), u519 (ref), LifeScale (ref), Able (ref)
                                    for i = 1, u516 and 6 or 15 do
                                        local v655 = u518.BROO2:Clone();
                                        v655:ScaleTo(0.8 * u652.Value);
                                        local v656 = {
                                            T = 1,
                                            EndT = 1,
                                            Model = v655
                                        };
                                        local v657 = root.CFrame * CFrame.new(0, 0, 0);
                                        local CFrame_Angles = CFrame.Angles;
                                        local math_random_ret = math.random(0, 360);
                                        v656.Anchor = v657 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966);
                                        v656.Info = TweenInfo.new(0.2 * u654.Value, Enum.EasingStyle.Sine);
                                        PlayMesh(v656);
                                        v655.Start.Decal.Color3 = Color3_fromRGB_ret2;
                                        local v658 = u518.BROO:Clone();
                                        v658:ScaleTo(2 * u652.Value);
                                        local v659 = {
                                            T = 1,
                                            EndT = 1,
                                            Model = v658
                                        };
                                        local v660 = Destruction.RideGet(u615);
                                        local CFrame_Angles2 = CFrame.Angles;
                                        local math_random_ret2 = math.random(0, 360);
                                        v659.Anchor = v660 * CFrame_Angles2(0, math.rad(math_random_ret2), 1.5707963267948966);
                                        v659.Info = TweenInfo.new(0.2 * u654.Value, Enum.EasingStyle.Sine);
                                        PlayMesh(v659);
                                        v658.Start.Decal.Color3 = Color3_fromRGB_ret2;
                                        local v661 = u518.BROO3:Clone();
                                        v661:ScaleTo(2.5 * u652.Value);
                                        local v662 = {
                                            T = 1,
                                            EndT = 1,
                                            Model = v661
                                        };
                                        local v663 = Destruction.RideGet(u615);
                                        local CFrame_Angles3 = CFrame.Angles;
                                        local math_random_ret3 = math.random(0, 360);
                                        v662.Anchor = v663 * CFrame_Angles3(0, math.rad(math_random_ret3), 1.5707963267948966);
                                        v662.Info = TweenInfo.new(0.2 * u654.Value, Enum.EasingStyle.Sine);
                                        PlayMesh(v662);
                                        v661.Start.Decal.Color3 = Color3_fromRGB_ret;
                                        local v664 = u518.BROO4:Clone();
                                        v664:ScaleTo(1 * u652.Value);
                                        local v665 = {
                                            T = 1,
                                            EndT = 1,
                                            Model = v664
                                        };
                                        local v666 = Destruction.RideGet(u615);
                                        local CFrame_Angles4 = CFrame.Angles;
                                        local math_random_ret4 = math.random(0, 360);
                                        v665.Anchor = v666 * CFrame_Angles4(0, math.rad(math_random_ret4), 1.5707963267948966);
                                        v665.Info = TweenInfo.new(0.2 * u654.Value, Enum.EasingStyle.Sine);
                                        PlayMesh(v665);
                                        v664.Start.Decal.Color3 = Color3_fromRGB_ret2;
                                        task.wait(0.03);
                                        local v667 = u518.BROO5:Clone();
                                        v667:ScaleTo(1 * u652.Value);
                                        local v668 = {
                                            T = 1,
                                            EndT = 1,
                                            Model = v667
                                        };
                                        local v669 = Destruction.RideGet(u615);
                                        local CFrame_Angles5 = CFrame.Angles;
                                        local math_random_ret5 = math.random(0, 360);
                                        v668.Anchor = v669 * CFrame_Angles5(0, math.rad(math_random_ret5), 1.5707963267948966);
                                        v668.Info = TweenInfo.new(0.2 * u654.Value, Enum.EasingStyle.Sine);
                                        PlayMesh(v668);
                                        v667.Start.Decal.Color3 = Color3_fromRGB_ret;
                                        task.wait(u653.Value);
                                        local _ = i;
                                    end;

                                    u653.Value = 0.06;
                                    u654.Value = 1;
                                    ts:Create(u653, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                        Value = 0.1
                                    });
                                    ts:Create(u654, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                        Value = 2
                                    });
                                    ts:Create(u652, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                        Value = 5.3
                                    }):Play();
                                    local v670 = u519._maid:give(u518.TParticles2:Clone());
                                    v670:SetPrimaryPartCFrame(Destruction.RideGet(u615));
                                    v670.Parent = workspace.Thrown;
                                    LifeScale({
                                        Scale = 0.5,
                                        FX = v670
                                    });
                                    v670:ScaleTo(13);

                                    for i = 1, u516 and 9 or 24 do
                                        local v671 = u518.BROO2:Clone();
                                        v671:ScaleTo(0.8 * u652.Value);
                                        local v672 = {
                                            T = 1,
                                            EndT = 1,
                                            Model = v671
                                        };
                                        local v673 = root.CFrame * CFrame.new(0, 0, 0);
                                        local CFrame_Angles = CFrame.Angles;
                                        local math_random_ret = math.random(0, 360);
                                        v672.Anchor = v673 * CFrame_Angles(0, math.rad(math_random_ret), 1.5707963267948966);
                                        v672.Info = TweenInfo.new(0.35 * u654.Value, Enum.EasingStyle.Sine);
                                        PlayMesh(v672);
                                        v671.Start.Decal.Color3 = Color3_fromRGB_ret2;
                                        local v674 = u518.BROO:Clone();
                                        v674:ScaleTo(2 * u652.Value);
                                        local v675 = {
                                            T = 1,
                                            EndT = 1,
                                            Model = v674
                                        };
                                        local v676 = Destruction.RideGet(u615);
                                        local CFrame_Angles2 = CFrame.Angles;
                                        local math_random_ret2 = math.random(0, 360);
                                        v675.Anchor = v676 * CFrame_Angles2(0, math.rad(math_random_ret2), 1.5707963267948966);
                                        v675.Info = TweenInfo.new(0.35 * u654.Value, Enum.EasingStyle.Sine);
                                        PlayMesh(v675);
                                        v674.Start.Decal.Color3 = Color3_fromRGB_ret2;
                                        local v677 = u518.BROO3:Clone();
                                        v677:ScaleTo(2.5 * u652.Value);
                                        local v678 = {
                                            T = 1,
                                            EndT = 1,
                                            Model = v677
                                        };
                                        local v679 = Destruction.RideGet(u615);
                                        local CFrame_Angles3 = CFrame.Angles;
                                        local math_random_ret3 = math.random(0, 360);
                                        v678.Anchor = v679 * CFrame_Angles3(0, math.rad(math_random_ret3), 1.5707963267948966);
                                        v678.Info = TweenInfo.new(0.35 * u654.Value, Enum.EasingStyle.Sine);
                                        PlayMesh(v678);
                                        v677.Start.Decal.Color3 = Color3_fromRGB_ret;
                                        local v680 = u518.BROO4:Clone();
                                        v680:ScaleTo(1 * u652.Value);
                                        local v681 = {
                                            T = 1,
                                            EndT = 1,
                                            Model = v680
                                        };
                                        local v682 = Destruction.RideGet(u615);
                                        local CFrame_Angles4 = CFrame.Angles;
                                        local math_random_ret4 = math.random(0, 360);
                                        v681.Anchor = v682 * CFrame_Angles4(0, math.rad(math_random_ret4), 1.5707963267948966);
                                        v681.Info = TweenInfo.new(0.35 * u654.Value, Enum.EasingStyle.Sine);
                                        PlayMesh(v681);
                                        v680.Start.Decal.Color3 = Color3_fromRGB_ret2;
                                        task.wait(0.03);
                                        local v683 = u518.BROO5:Clone();
                                        v683:ScaleTo(1 * u652.Value);
                                        local v684 = {
                                            T = 1,
                                            EndT = 1,
                                            Model = v683
                                        };
                                        local v685 = Destruction.RideGet(u615);
                                        local CFrame_Angles5 = CFrame.Angles;
                                        local math_random_ret5 = math.random(0, 360);
                                        v684.Anchor = v685 * CFrame_Angles5(0, math.rad(math_random_ret5), 1.5707963267948966);
                                        v684.Info = TweenInfo.new(0.35 * u654.Value, Enum.EasingStyle.Sine);
                                        PlayMesh(v684);
                                        v683.Start.Decal.Color3 = Color3_fromRGB_ret;
                                        task.wait(u653.Value);
                                        local _ = i;
                                    end;

                                    Able({
                                        On = false,
                                        FX = v670
                                    });
                                end);
                                task.wait(0.3);
                                ts:Create(u636, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                                    Value = 40
                                }):Play();
                                local Children = TerribleTornado.Flips:GetChildren();
                                local v686 = #Children;

                                for i = 1, 50 do
                                    local v687;

                                    if i < 10 then
                                        local v688 = Children[math.random(v686)];
                                        v687 = i;

                                        for i2 = 1, math.random(1, 3) do
                                            CreateWave(v688, root.CFrame * CFrame.new(0, rnum(1, 40), 0));
                                            CreateWave(v688, root.CFrame * CFrame.new(0, rnum(1, 40), 0));
                                            local _ = i2;
                                        end;
                                    else
                                        local v689 = Children[math.random(v686)];
                                        v687 = i;

                                        for i2 = 1, math.random(1, 5) do
                                            CreateWave(v689, root.CFrame * CFrame.new(0, rnum(1, 170), 0));
                                            CreateWave(v689, root.CFrame * CFrame.new(0, rnum(1, 170), 0));
                                            local _ = i2;
                                        end;
                                    end;

                                    task.wait(0.05);
                                end;
                            end;

                            task.delay(0.16, function() -- Line: 4559
                                -- upvalues: u519 (ref), u518 (ref), root (ref), LifeScale (ref), PlayAttachment (ref), Try2 (copy)
                                local v690 = u519._maid:give(u518.Impact:Clone());
                                v690:SetPrimaryPartCFrame(root.CFrame * CFrame.new(0, -root.Size.Y * 1.5, 0));
                                v690:ScaleTo(5);
                                LifeScale({
                                    Scale = 1.5,
                                    FX = v690
                                });
                                v690.Parent = workspace.Thrown;
                                PlayAttachment(v690);
                                Try2();
                                v690:ScaleTo(10);
                                LifeScale({
                                    Scale = 1.1,
                                    FX = v690
                                });
                                PlayAttachment(v690);
                                local v691 = u519._maid:give(u518.Wind2:Clone());
                                v691:SetPrimaryPartCFrame(root.CFrame * CFrame.new(0, -root.Size.Y * 1.5, 0));
                                v691:ScaleTo(19);
                                v691.Parent = workspace.Thrown;
                                LifeScale({
                                    Scale = 1.8,
                                    FX = v691
                                });
                                PlayAttachment(v691);
                                task.spawn(function() -- Line: 4580
                                    -- upvalues: root (ref)
                                    if not workspace:GetAttribute("Raining") then
                                        return;
                                    end;

                                    require(game.ReplicatedStorage.Resources.Weather.SkySplit).Open("Circle", CFrame.new(root.Position), {
                                        Scale = 1.2,
                                        CloudPush = 520,
                                        Duration = 40,
                                        LightHold = 30
                                    });
                                end);
                            end);

                            for i = 1, 2 do
                                local v692 = u519._maid:give(u518.Lightning:Clone());
                                v692.PrimaryPart.CFrame = u567.PrimaryPart.CFrame;
                                v692:ScaleTo(0.7);
                                v692.Parent = workspace.Thrown;
                                PlayAttachment(v692);
                                task.wait(0.3);
                                local _ = i;
                            end;
                        end);
                        task.wait(2);
                        ts:Create(u568, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            Value = 1
                        }):Play();

                        for _, descendant in pairs(u567:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Rate = descendant.Rate * 2;
                            end;
                        end;

                        LifeScale({
                            Scale = 0.6,
                            FX = u567
                        });
                        task.wait(3);
                        Able({
                            On = false,
                            FX = u567
                        });
                    end,

                    [460] = function() -- Line: 4620
                        -- upvalues: u520 (copy), Darkness (copy), Able (ref), u519 (copy), PlayTween (ref), u518 (copy), hit (copy), u543 (copy), ts (ref), u516 (copy), PlayMesh (ref), LifeScale (ref), PlayAttachment (ref), RaiseZIndex (ref), Parent (copy), rnum (ref)
                        if u520 then
                            Darkness(true);
                            Able({
                                On = false,
                                FX = u519.PunchingWind
                            });
                            task.spawn(function() -- Line: 4624
                                -- upvalues: u519 (ref), Able (ref)
                                if not u519.landRays then
                                    local v693 = tick();

                                    repeat
                                        task.wait();
                                    until u519.landRays or tick() - v693 > 0.5;
                                end;

                                Able({
                                    On = false,
                                    FX = u519.landRays
                                });
                            end);

                            for _, descendant in pairs(u519.ohye:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    PlayTween(descendant, {
                                        Time = 1.25,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                    game.Debris:AddItem(descendant, 1.25);
                                end;
                            end;
                        end;

                        task.delay(0.4, function() -- Line: 4649
                            -- upvalues: u518 (ref), u519 (ref), hit (ref), u543 (ref), ts (ref), u516 (ref), PlayMesh (ref), u520 (ref), LifeScale (ref), Able (ref), PlayAttachment (ref), RaiseZIndex (ref), Parent (ref)
                            local u694 = {};
                            task.delay(1, function() -- Line: 4654
                                -- upvalues: u518 (ref), u519 (ref), hit (ref), u694 (copy), u543 (ref), ts (ref)
                                for _, v in pairs({ u518.Skull, u518.SkullCracked }) do
                                    local v695 = u519._maid:give(v:Clone());
                                    local Weld = Instance.new("Weld");
                                    Weld.Part0 = v695.PrimaryPart;
                                    Weld.Part1 = hit.Head;
                                    Weld.Parent = v695.PrimaryPart;
                                    u694[v695.Name] = v695;
                                    local v696 = u519._maid:give(Instance.new("Highlight"));
                                    v696.FillTransparency = 0.9;
                                    v696.FillColor = Color3.new(1, 1, 1);
                                    v696.OutlineColor = Color3.new(1, 1, 1);
                                    v696.OutlineTransparency = 0.95;
                                    v696.Parent = v695;

                                    if v.Name == "SkullCracked" then
                                        v695.PrimaryPart.Transparency = 1;

                                        for _, descendant in pairs(v695:GetDescendants()) do
                                            if descendant:IsA("Decal") then
                                                descendant.Transparency = 1;
                                            end;
                                        end;
                                    end;

                                    v695.Parent = workspace.Thrown;

                                    for _, v2 in pairs(u543) do
                                        ts:Create(v2, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                            Transparency = 0.8
                                        }):Play();
                                    end;

                                    for _, child in pairs(hit.Head:GetChildren()) do
                                        if child:IsA("Decal") then
                                            ts:Create(child, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                                Transparency = 1
                                            }):Play();
                                        end;
                                    end;
                                end;
                            end);
                            task.delay(0.1, function() -- Line: 4693
                                -- upvalues: u516 (ref), u519 (ref), u518 (ref), PlayMesh (ref), u520 (ref), LifeScale (ref), Able (ref)
                                for i = 1, u516 and 4 or 9 do
                                    local v697 = u519.Combine.PrimaryPart.CFrame * CFrame.new(0, 0, -3);
                                    local v698 = u518.Shockwave:Clone();
                                    v698:ScaleTo(0.45899999999999996);
                                    v698:SetPrimaryPartCFrame(v697 * CFrame.new(0, 15.75, 3) * CFrame.Angles(0, 0, 1.5707963267948966));
                                    PlayMesh({
                                        T = 0.92,
                                        EndT = 1,
                                        Model = v698,
                                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                                    });
                                    local v699 = u518.Shockwave:Clone();
                                    v699:ScaleTo(0.36899999999999994);
                                    v699:SetPrimaryPartCFrame(v697 * CFrame.new(0, 15.75, 3) * CFrame.Angles(0, 0, 1.5707963267948966));
                                    PlayMesh({
                                        T = 0.92,
                                        EndT = 1,
                                        Model = v699,
                                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Exponential)
                                    });
                                    local v700 = u518.Shockwave:Clone();
                                    v700:ScaleTo(0.45899999999999996);
                                    v700:SetPrimaryPartCFrame(v697 * CFrame.new(0, 15.75, 3) * CFrame.Angles(0, 0, 1.5707963267948966));
                                    PlayMesh({
                                        T = 0.92,
                                        EndT = 1,
                                        Model = v700,
                                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Exponential)
                                    });
                                    local v701 = u518.Shockwave2:Clone();
                                    v701:ScaleTo(0.36899999999999994);
                                    v701:SetPrimaryPartCFrame(v697 * CFrame.new(0, 15.75, 3) * CFrame.Angles(0, 0, 1.5707963267948966));
                                    PlayMesh({
                                        T = 0.92,
                                        EndT = 1,
                                        Model = v701,
                                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Exponential)
                                    });
                                    local v702 = u518.Shockwave2:Clone();
                                    v702:ScaleTo(0.45899999999999996);
                                    v702:SetPrimaryPartCFrame(v697 * CFrame.new(0, 15.75, 3) * CFrame.Angles(0, 0, 1.5707963267948966));
                                    PlayMesh({
                                        T = 0.92,
                                        EndT = 1,
                                        Model = v702,
                                        Info = TweenInfo.new(0.35, Enum.EasingStyle.Exponential)
                                    });
                                    task.wait(0.1);
                                    local _ = i;
                                end;

                                if u520 then
                                    LifeScale({
                                        Scale = 0.2,
                                        FX = u519.PunchingWind
                                    });
                                    Able({
                                        On = false,
                                        FX = u519.landRays
                                    });
                                end;
                            end);
                            task.delay(1.35, function() -- Line: 4734
                                -- upvalues: u694 (copy), u519 (ref), u518 (ref), hit (ref), PlayAttachment (ref), RaiseZIndex (ref), u520 (ref), ts (ref), Parent (ref), PlayMesh (ref)
                                u694.Skull.PrimaryPart.Transparency = 1;
                                u694.SkullCracked.PrimaryPart.Transparency = 0;

                                for _, descendant in pairs(u694.SkullCracked:GetDescendants()) do
                                    if descendant:IsA("Decal") then
                                        descendant.Transparency = 0;
                                        task.delay(0.15, function() -- Line: 4741
                                            -- upvalues: descendant (copy)
                                            descendant.Color3 = Color3.new(0, 0, 0);
                                        end);
                                    end;
                                end;

                                local v703 = u519._maid:give(u518.CrackTime:Clone());
                                v703:SetPrimaryPartCFrame(hit.Head.CFrame);
                                v703.Parent = workspace.Thrown;
                                v703:ScaleTo(0.5);
                                PlayAttachment(v703);
                                RaiseZIndex({
                                    Count = 1.2,
                                    FX = v703
                                });

                                if u520 then
                                    local u704 = u519._maid:give(u518.COLD:Clone());
                                    u704:SetPrimaryPartCFrame(hit.Torso.CFrame * CFrame.new(0, 0, 0));
                                    local u705 = u519._maid:give(Instance.new("NumberValue"));
                                    u519._maid:give(u705.Changed:Connect(function() -- Line: 4760
                                        -- upvalues: u704 (copy), u705 (copy)
                                        u704:ScaleTo(u705.Value);
                                    end));
                                    u705.Value = 0.01;
                                    u704.Parent = workspace.Thrown;
                                    ts:Create(u705, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                        Value = 1
                                    }):Play();
                                    task.delay(0.5, function() -- Line: 4768
                                        -- upvalues: u519 (ref)
                                        u519.NotRN = true;
                                    end);
                                    local u706 = {};

                                    for _, v in pairs({ Parent, hit }) do
                                        local v707 = u519._maid:give(Instance.new("Highlight"));
                                        v707.FillTransparency = 0.9;
                                        v707.OutlineTransparency = 1;
                                        v707.FillColor = Color3.new(1, 1, 1);
                                        v707.Parent = v;
                                        table.insert(u706, v707);
                                    end;

                                    u704.PrimaryPart.Highlight.FillColor = Color3.new(1, 1, 1);

                                    for _, v in pairs(u706) do
                                        v.FillColor = Color3.new(0, 0, 0);
                                        v.FillTransparency = 0;
                                    end;

                                    task.delay(0.1, function() -- Line: 4789
                                        -- upvalues: u704 (copy), u706 (copy)
                                        u704.PrimaryPart.Highlight.FillColor = Color3.new(0, 0, 0);

                                        for _, v in pairs(u706) do
                                            v.FillColor = Color3.new(1, 1, 1);
                                            v.FillTransparency = 0.9;
                                        end;
                                    end);

                                    if u520 then
                                        u519.Background2 = u519._maid:give(u518.Backround2:Clone());
                                        u519.Background2:SetPrimaryPartCFrame(CFrame.new(hit.Head.Position, game.Workspace.CurrentCamera.CFrame.Position) * CFrame.new(1.4, 0, 1.1) * CFrame.Angles(1.5707963267948966, 0, -1.5707963267948966));
                                        u519.Background2:ScaleTo(0.4);
                                        u519.Background2.Parent = workspace.Thrown;
                                    end;

                                    local v708 = u519._maid:give(Instance.new("PointLight"));
                                    v708.Parent = Parent.Head;
                                    v708.Brightness = 3;
                                    v708.Range = 3;
                                    v708.Color = Color3.new(0.0901961, 1, 0.454902);
                                    u519.pl = v708;
                                    task.wait(0.1);
                                    local v709 = u518.CrackMesh:Clone();
                                    v709:ScaleTo(0.5);
                                    v709:SetPrimaryPartCFrame(CFrame.new(hit.Head.Position, game.Workspace.CurrentCamera.CFrame.Position) * CFrame.new(-0.7, -0.1, 1) * CFrame.Angles(1.5707963267948966, 0, 0));
                                    local v710 = u519._maid:give(Instance.new("Highlight"));
                                    v710.FillTransparency = 0.9;
                                    v710.OutlineTransparency = 1;
                                    v710.FillColor = Color3.new(1, 1, 1);
                                    v710.Parent = v709.PrimaryPart;
                                    table.insert(u706, v710);
                                    PlayMesh({
                                        T = 0,
                                        EndT = 0,
                                        Model = v709,
                                        Info = TweenInfo.new(0.15, Enum.EasingStyle.Exponential)
                                    });
                                    task.wait(0.1);
                                    ts:Create(u705, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                        Value = 0.01
                                    }):Play();
                                    game.Debris:AddItem(u704, 0.1);

                                    for _, v in pairs(u706) do
                                        ts:Create(v, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                            FillTransparency = 1
                                        }):Play();
                                        game.Debris:AddItem(v, 0.2);
                                    end;

                                    task.delay(1.2, function() -- Line: 4841
                                        -- upvalues: u519 (ref)
                                        u519.NotRN = nil;
                                    end);
                                end;
                            end);
                            task.wait(2);

                            for _, v in pairs(u543) do
                                ts:Create(v, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                    Transparency = 0
                                }):Play();
                            end;

                            for _, child in pairs(hit.Head:GetChildren()) do
                                if child:IsA("Decal") then
                                    ts:Create(child, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                        Transparency = 0
                                    }):Play();
                                end;
                            end;

                            for _, v in pairs(u694) do
                                local Highlight = v.Highlight;
                                ts:Create(Highlight, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                    FillTransparency = 1,
                                    OutlineTransparency = 1
                                }):Play();
                                game.Debris:AddItem(Highlight, 0.3);
                                game.Debris:AddItem(v, 0.3);
                            end;
                        end);
                        task.wait(1.3);
                        local v711 = u518.SlashMesh:Clone();
                        v711.CFrame = hit.Head.CFrame * CFrame.new(0, 0, -0.5) * CFrame.Angles(0, 0, 1.5707963267948966);
                        local Mesh = v711.Mesh;
                        local v712 = rnum(0.05, 0.1);
                        Mesh.Scale = Vector3.new(0.15, v712, 0.15);
                        local Mesh2 = v711.Mesh;
                        local TweenInfo_new_ret = TweenInfo.new(rnum(0.05, 0.1), Enum.EasingStyle.Sine);
                        local v713 = {};
                        local v714 = rnum(20, 30);
                        v713.Scale = Vector3.new(0.05, v714, 0.05);
                        ts:Create(Mesh2, TweenInfo_new_ret, v713):Play();
                        game.Debris:AddItem(v711, 0.1);
                        task.wait(0.4);
                    end,

                    [605] = function() -- Line: 4892
                        -- upvalues: u539 (copy), Able (ref), PlayTween (ref), u519 (copy), LifeScale (ref), u520 (copy), u518 (copy), root (copy)
                        u539.black.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                        u539.black.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                        Able({
                            On = true,
                            FX = u539
                        });
                        PlayTween(u539.black, {
                            Time = 0.2,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.95), NumberSequenceKeypoint.new(1, 0.95) })
                            }
                        });
                        PlayTween(u539.white, {
                            Time = 0.2,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.95), NumberSequenceKeypoint.new(1, 0.95) })
                            }
                        });
                        task.wait(1);
                        Able({
                            On = true,
                            FX = u519.PunchingWind
                        });
                        LifeScale({
                            Scale = 1,
                            FX = u519.PunchingWind
                        });

                        if u520 then
                            u519.Background = u519._maid:give(u518.Backround:Clone());
                            u519.Background:SetPrimaryPartCFrame(root.CFrame * CFrame.new(6, 0, 2) * CFrame.Angles(-0.6108652381980153, 0, 0));
                            u519.Background:ScaleTo(2);
                            u519.Background.Parent = workspace.Thrown;

                            for _, descendant in pairs(u519.Background:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    PlayTween(descendant, {
                                        Time = 0.7,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Width0 = 0,
                                            Width1 = 0
                                        }
                                    });
                                end;
                            end;

                            if u519.Background2 then
                                for _, descendant in pairs(u519.Background2:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        PlayTween(descendant, {
                                            Time = 0.25,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                            }
                                        });
                                        game.Debris:AddItem(descendant, 0.25);
                                    end;
                                end;
                            end;
                        end;
                    end,

                    [702] = function() -- Line: 4932
                        -- upvalues: Able (ref), u519 (copy), PlayTween (ref), u539 (copy), ts (ref), Darkness (copy)
                        Able({
                            On = true,
                            FX = u519.PunchingWind
                        });
                        Able({
                            On = true,
                            FX = u519.landRays
                        });
                        PlayTween(u539.black, {
                            Time = 0.45,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                            }
                        });
                        PlayTween(u539.white, {
                            Time = 0.45,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                            }
                        });

                        if u519.Background then
                            for _, descendant in pairs(u519.Background:GetDescendants()) do
                                if descendant:IsA("Beam") then
                                    PlayTween(descendant, {
                                        Time = 0.25,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                    game.Debris:AddItem(descendant, 0.25);
                                end;
                            end;
                        end;

                        if u519.pl then
                            ts:Create(u519.pl, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                Brightness = 0,
                                Range = 0
                            }):Play();
                        end;

                        task.wait(0.35);
                        Able({
                            On = false,
                            FX = u519.PunchingWind
                        });
                        Able({
                            On = false,
                            FX = u519.landRays
                        });
                        Darkness();
                    end,

                    [765] = function() -- Line: 4968
                        -- upvalues: Able (ref), u539 (copy)
                        Able({
                            On = false,
                            FX = u539
                        });
                    end
                };
                local Character = plr.Character;
                local MarkerReachedSignal4 = u525:GetMarkerReachedSignal("cutscene");
                table.insert(u517, MarkerReachedSignal4:Connect(function() -- Line: 4977
                    -- upvalues: Shared (ref), cutscenes (ref), Character (copy), u520 (copy), plr (ref), root (copy), u517 (copy), ts (ref), u525 (ref), u529 (ref), TerribleTornado (copy), u524 (ref), lerp (ref), u523 (ref), u715 (copy), u559 (copy), Darkness (copy), u530 (ref)
                    local u716 = Shared.g_TERRIBLETORNADO or require(cutscenes["Terrible Tornado"]);

                    if not Shared.g_TERRIBLETORNADO then
                        Shared.g_TERRIBLETORNADO = u716;
                    end;

                    if not Character.Parent then
                        return;
                    end;

                    if u520 then
                        shared.SetCore(false, nil, true);
                    end;

                    local Character2 = plr.Character;
                    local u717 = nil;
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local u718 = 0;
                    local u719 = false;
                    local u720 = tick();
                    local u721 = 0;
                    local u722 = root;
                    local Folder = Instance.new("Folder");

                    if u520 then
                        Folder.Name = "NoRotate";
                        Folder.Parent = Character2;
                        table.insert(u517, Folder);
                    else
                        Folder:Destroy();
                        Folder = nil;
                    end;

                    local NumberValue = Instance.new("NumberValue");
                    NumberValue.Value = 0.09;
                    table.insert(u517, NumberValue);
                    task.delay(1, function() -- Line: 5015
                        -- upvalues: ts (ref), NumberValue (copy)
                        ts:Create(NumberValue, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Value = 0.92
                        }):Play();
                    end);
                    local u723 = false;
                    local Vector3Value = Instance.new("Vector3Value");
                    Vector3Value.Value = Vector3.new(0, 0, 0);
                    table.insert(u517, Vector3Value);
                    local NumberValue2 = Instance.new("NumberValue");
                    NumberValue2.Value = 40;
                    table.insert(u517, NumberValue2);
                    local CFrameValue = Instance.new("CFrameValue");
                    CFrameValue.Value = CFrame.new();
                    table.insert(u517, CFrameValue);
                    ts:Create(NumberValue2, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Value = 0
                    }):Play();
                    local u724 = false;
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u725 = nil;
                    local u726 = nil;
                    local u727 = nil;
                    u717 = game:GetService("RunService").RenderStepped:Connect(function(p728) -- Line: 5043
                        -- upvalues: u718 (ref), u716 (copy), Character (ref), u719 (ref), u525 (ref), u720 (copy), u529 (ref), u723 (ref), u520 (ref), u724 (ref), ts (ref), Vector3Value (copy), TerribleTornado (ref), u517 (ref), u524 (ref), workspace_CurrentCamera (copy), u721 (ref), lerp (ref), NumberValue2 (copy), NumberValue (copy), Character2 (copy), u722 (copy), CFrameValue (copy), u727 (ref), root (ref), Destruction (copy), u725 (ref), u726 (ref), u523 (ref), u715 (ref), u559 (ref), u717 (ref), Folder (ref), Darkness (ref)
                        local v729 = p728 * 60;
                        u718 = u718 + v729;
                        local math_ceil_ret = math.ceil(u718);
                        local v730 = tonumber(math_ceil_ret);
                        local v731 = v730 >= 650 and -3159 or v730;
                        local v732 = u716[v731];

                        if Character.Parent and (not u719 and u525.IsPlaying) then
                            if tick() - u720 > 8.4 then
                                u529();
                            end;

                            if v731 >= 517 and (not u723 and u520) then
                                u723 = true;
                                u724 = true;
                                ts:Create(Vector3Value, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Value = Vector3.new(0, 15, 0)
                                }):Play();
                                task.spawn(function() -- Line: 5065
                                    local v733 = tick();
                                    local v734 = 0.7;

                                    repeat
                                        task.wait();
                                        shared.addshake(v734);
                                        v734 = v734 * 0.99;
                                    until tick() - v733 > 15;
                                end);
                                task.delay(2.55, function() -- Line: 5074
                                    shared.sfx({
                                        SoundId = "rbxassetid://17278418260",
                                        Volume = 2,
                                        Parent = workspace
                                    }):Play();
                                end);
                                task.delay(2.4, function() -- Line: 5082
                                    shared.sfx({
                                        SoundId = "rbxassetid://17278477559",
                                        Volume = 3,
                                        Parent = workspace
                                    }):Play();
                                end);
                                task.delay(2.8, function() -- Line: 5090
                                    -- upvalues: TerribleTornado (ref), u517 (ref), ts (ref), u719 (ref), u524 (ref)
                                    local v735 = TerribleTornado.Rock:GetChildren()[math.random(1, #TerribleTornado.Rock:GetChildren())];
                                    local workspace_CurrentCamera2 = workspace.CurrentCamera;
                                    local u736 = v735:Clone();
                                    u736.Parent = workspace_CurrentCamera2;
                                    u736.CFrame = workspace_CurrentCamera2.CFrame * CFrame.new(20, 0, -4.5);
                                    u736.Size = u736.Size * 3;
                                    table.insert(u517, u736);
                                    local CFrameValue2 = Instance.new("CFrameValue");
                                    CFrameValue2.Value = CFrame.new(20, 0, -6);
                                    local PropertyChangedSignal = CFrameValue2:GetPropertyChangedSignal("Value");
                                    table.insert(u517, PropertyChangedSignal:Connect(function() -- Line: 5100
                                        -- upvalues: u736 (ref), workspace_CurrentCamera2 (copy), CFrameValue2 (copy)
                                        u736.CFrame = workspace_CurrentCamera2.CFrame * CFrameValue2.Value;
                                    end));
                                    table.insert(u517, CFrameValue2);
                                    ts:Create(CFrameValue2, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Value = CFrame.new(-25, 0, -6)
                                    }):Play();
                                    task.delay(0.1, function() -- Line: 5109
                                        -- upvalues: u719 (ref), u736 (ref), u524 (ref)
                                        u719 = true;
                                        game:GetService("Debris"):AddItem(u736, 1);
                                        task.delay(0.75, function() -- Line: 5112
                                            -- upvalues: u524 (ref)
                                            u524 = false;
                                        end);
                                    end);

                                    for _, v in pairs(u517) do
                                        if typeof(v) == "Instance" and v:FindFirstChildWhichIsA("Weld", true) then
                                            v:Destroy();
                                        end;
                                    end;
                                end);
                            end;

                            if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable and u520 then
                                workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                            end;

                            if v732 and u520 then
                                u721 = u721 + v729;

                                if v732 and (workspace_CurrentCamera.FieldOfView < v732.fov or not u724) then
                                    workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, v732.fov + NumberValue2.Value, NumberValue.Value);
                                end;
                            end;

                            if Character2:FindFirstChild("NoRotate") and u520 then
                                local v737;

                                if v732 then
                                    v737 = (u722.CFrame * v732.cframe + Vector3Value.Value) * CFrameValue.Value;
                                else
                                    v737 = (u722.CFrame * u727 + Vector3Value.Value) * CFrameValue.Value;
                                end;

                                if u723 then
                                    local v738 = CFrame.new(v737.Position, root.Position) * CFrame.Angles(0.2617993877991494, 0, -0.17453292519943295);
                                    local v739 = shared.shakes or { 0, 0, 0 };
                                    v737 = (v738 - v738.lookVector * Vector3Value.Value.Y * 2 + Vector3.new(0 + v739[1], v739[2], 0 + v739[3])) * CFrame.Angles(math.rad(v739[1] * 2), math.rad(v739[2] * 2), (math.rad(v739[3] * 2)));

                                    if v732 then
                                        u727 = v732.cframe;
                                    end;
                                end;

                                local v740, v741 = Destruction.RideOf(u722);

                                if v741 and (v740 == u725 and u726) then
                                    workspace_CurrentCamera.CFrame = v741 * u726:Inverse() * workspace_CurrentCamera.CFrame;
                                end;

                                u725 = v740;
                                u726 = v741;
                                workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(v737, NumberValue.Value);
                                u523 = v737;
                            end;

                            if v732 then
                                for i, v in pairs(u715) do
                                    if i <= u718 + 244 and not u559[i] then
                                        u559[i] = true;
                                        v();
                                    end;
                                end;
                            end;
                        else
                            u717:Disconnect();

                            if u520 then
                                workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                                local u742 = tick();
                                local u743 = nil;
                                u743 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 5189
                                    -- upvalues: u742 (copy), u743 (ref), workspace_CurrentCamera (ref), root (ref)
                                    if tick() - u742 > 0.15 then
                                        return u743:Disconnect();
                                    end;

                                    workspace_CurrentCamera.CFrame = CFrame.new((root.CFrame * CFrame.new(0, 2, 10)).Position, (root.CFrame + root.CFrame.lookVector * 10).Position);
                                end);
                                shared.SetCore(true, nil, true);
                                ts:Create(workspace_CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                                }):Play();

                                if Folder then
                                    Folder:Destroy();
                                end;

                                if not u525.IsPlaying then
                                    Darkness();
                                end;
                            end;
                        end;
                    end);
                    table.insert(u517, u717);
                    u530 = u717;
                end));
                task.spawn(function() -- Line: 5211
                    -- upvalues: u525 (ref), u519 (copy), u518 (copy), LifeScale (ref), root (copy), Able (ref)
                    task.wait(0.8);

                    if not u525.IsPlaying then
                        return;
                    end;

                    local v744 = tick();
                    local v745 = u519._maid:give(u518.DragWind:Clone());
                    v745:ScaleTo(2.5);
                    v745.Parent = workspace.Thrown;
                    LifeScale({
                        Scale = 0.7,
                        FX = v745
                    });

                    while tick() - v744 < 2.25 do
                        local v746 = game.Workspace:Raycast(root.CFrame * CFrame.new(0, 0, -5).Position, Vector3.new(0, -10, 0));

                        if v746 then
                            local v747, v748, v749 = root.CFrame:ToOrientation();
                            v745:SetPrimaryPartCFrame(CFrame.new(v746.Position) * CFrame.Angles(v747, v748, v749));
                        end;

                        task.wait();
                    end;

                    Able({
                        On = false,
                        FX = v745
                    });
                end);
                task.wait(3.35);

                if u525.IsPlaying then
                    local u750 = u519._maid:give(u518.UpWind:Clone());
                    u750.PrimaryPart.Position = hit.PrimaryPart.Position;
                    u750.Parent = workspace.Thrown;
                    local v751 = u518.omggg:Clone();
                    v751:ScaleTo(2);
                    v751:SetPrimaryPartCFrame(root.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 3.141592653589793));
                    PlayMesh({
                        T = 0,
                        Model = v751,
                        Info = TweenInfo.new(0.15, Enum.EasingStyle.Exponential)
                    });
                    local v752 = u518.Shockwave:Clone();
                    v752:ScaleTo(1.1);
                    v752:SetPrimaryPartCFrame(root.CFrame * CFrame.new(0, -25, 0) * CFrame.Angles(0, 0, -1.5707963267948966));
                    PlayMesh({
                        T = 0.92,
                        EndT = 1,
                        Model = v752,
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                    });
                    task.spawn(function() -- Line: 5259
                        -- upvalues: u750 (copy), hit (copy), u518 (copy), PlayMesh (ref), Able (ref), u519 (copy), root (copy), PlayAttachment (ref), LifeScale (ref)
                        local v753 = tick();
                        local v754 = 0;

                        while tick() - v753 < 1 do
                            v754 = v754 + 1;
                            u750.PrimaryPart.Position = hit.Torso.Position;

                            if v754 % 6 == 0 and v754 < 35 then
                                local v755 = u518.pls:Clone();
                                v755:ScaleTo(1.1);
                                v755:SetPrimaryPartCFrame(CFrame.new(hit.Torso.Position) * CFrame.Angles(0, 0, 0));
                                PlayMesh({
                                    T = 0.8,
                                    Model = v755,
                                    Info = TweenInfo.new(0.4, Enum.EasingStyle.Exponential)
                                });
                            end;

                            task.wait(0.01);
                        end;

                        Able({
                            On = false,
                            FX = u750
                        });
                        task.wait(0.5);
                        local v756 = tick();
                        Able({
                            On = true,
                            FX = u750
                        });
                        local v757 = 0;

                        while tick() - v756 < 0.85 do
                            v757 = v757 + 1;
                            u750.PrimaryPart.Position = hit.Torso.Position;

                            if v757 % 6 == 0 and v757 < 30 then
                                local v758 = u518.pls:Clone();
                                v758:ScaleTo(1.1);
                                v758:SetPrimaryPartCFrame(CFrame.new(hit.Torso.Position) * CFrame.Angles(0, 0, 0));
                                PlayMesh({
                                    T = 0.8,
                                    Model = v758,
                                    Info = TweenInfo.new(0.4, Enum.EasingStyle.Exponential)
                                });
                            end;

                            task.wait(0.01);
                        end;

                        Able({
                            On = false,
                            FX = u750
                        });
                        shared.sfx({
                            SoundId = "rbxassetid://17276961536",
                            Volume = 5,
                            Parent = hit.Torso
                        }):Play();
                        shared.sfx({
                            SoundId = "rbxassetid://14347548812",
                            Volume = 4,
                            Parent = hit.Torso
                        }):Play();
                        local v759 = u519._maid:give(u518.Wind2:Clone());
                        v759:SetPrimaryPartCFrame(hit.PrimaryPart.CFrame * CFrame.new(0, -root.Size.Y * 1.5, 3));
                        v759:ScaleTo(6);
                        v759.Parent = workspace.Thrown;
                        PlayAttachment(v759);
                        local v760 = u518.Land:Clone();
                        v760:ScaleTo(0.7);
                        v760:SetPrimaryPartCFrame(hit.PrimaryPart.CFrame * CFrame.new(0, 15, 3));
                        PlayMesh({
                            T = 0.72,
                            EndT = 1,
                            Model = v760,
                            Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                        });
                        local v761 = u518.Land:Clone();
                        v761:ScaleTo(0.3);
                        v761:SetPrimaryPartCFrame(hit.PrimaryPart.CFrame * CFrame.new(0, 5, 3));
                        PlayMesh({
                            T = 0,
                            EndT = 0,
                            Model = v761,
                            Info = TweenInfo.new(0.1, Enum.EasingStyle.Exponential)
                        });
                        local v762 = u518.Shockwave:Clone();
                        v762:ScaleTo(1.1);
                        v762:SetPrimaryPartCFrame(hit.PrimaryPart.CFrame * CFrame.new(0, 5, 3) * CFrame.Angles(0, 0, 1.5707963267948966));
                        PlayMesh({
                            T = 0.92,
                            EndT = 1,
                            Model = v762,
                            Info = TweenInfo.new(0.4, Enum.EasingStyle.Exponential)
                        });
                        local v763 = u519._maid:give(u518.STuff:Clone());
                        v763:SetPrimaryPartCFrame(hit.PrimaryPart.CFrame * CFrame.new(0, -root.Size.Y * 1.5, 3) * CFrame.Angles(0, 0, 0));
                        v763.Parent = workspace.Thrown;
                        v763:ScaleTo(1);
                        LifeScale({
                            Scale = 1.5,
                            FX = v763
                        });
                        PlayAttachment(v763);
                        task.spawn(function() -- Line: 5342
                            -- upvalues: u519 (ref), u518 (ref), hit (ref), root (ref), PlayMesh (ref)
                            for i = 1, 3 do
                                u519.ItsWindTime = u519._maid:give(u518.ItsWindTime:Clone());
                                local ItsWindTime = u519.ItsWindTime;
                                local v764 = hit.PrimaryPart.CFrame * CFrame.new(0, -root.Size.Y * 1.5, 0);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                ItsWindTime:SetPrimaryPartCFrame(v764 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                                u519.ItsWindTime:ScaleTo(i * 0.3);
                                u519.ItsWindTime.Parent = workspace.Thrown;
                                PlayMesh({
                                    T = 1,
                                    EndT = 1,
                                    Model = u519.ItsWindTime,
                                    Info = TweenInfo.new(0.7, Enum.EasingStyle.Sine)
                                });
                                task.wait(0.05);
                                local _ = i;
                            end;
                        end);
                    end);

                    return CONTINUE;
                end;
            end
        };
        local u766 = setmetatable({}, {
            __mode = "k"
        });
        local u767 = setmetatable({}, {
            __mode = "k"
        });
        local u768 = setmetatable({}, {
            __mode = "k"
        });

        local function spReady(u769, p770) -- Line: 5362
            -- upvalues: u768 (copy), plr (copy)
            local HumanoidRootPart = u769:FindFirstChild("HumanoidRootPart");

            if u768[u769] or not (HumanoidRootPart and (u769:FindFirstChild("Torso") and u769 ~= plr.Character)) then
                return;
            end;

            if u769:GetAttribute("InMech") or (u769:GetAttribute("NoUp") or (u769:GetAttribute("NoRagdoll") or (u769:HasTag("WitchBoss") or (HumanoidRootPart.Position - workspace.CurrentCamera.CFrame.Position).Magnitude > 300))) then
                return;
            end;

            local Archivable = u769.Archivable;
            local v771 = {};

            for _, child in ipairs(u769:GetChildren()) do
                if child:IsA("LuaSourceContainer") and child.Archivable then
                    child.Archivable = false;
                    table.insert(v771, child);
                end;
            end;

            local v772 = {};

            for _, descendant in ipairs(u769:GetDescendants()) do
                if (descendant:IsA("BasePart") or descendant:IsA("Decal")) and descendant.LocalTransparencyModifier >= 1 then
                    descendant:SetAttribute("PulseHide", true);
                    table.insert(v772, descendant);
                end;
            end;

            u769.Archivable = true;
            local success, result = pcall(u769.Clone, u769);
            u769.Archivable = Archivable;

            for _, v in ipairs(v772) do
                v:SetAttribute("PulseHide", nil);
            end;

            for _, v in ipairs(v771) do
                v.Archivable = true;
            end;

            if not (success and result) then
                return;
            end;

            local u773 = {
                model = result,
                caster = p770,
                limbs = {},
                hidden = {}
            };
            u768[u769] = u773;

            function u773.stop() -- Line: 5399
                -- upvalues: u768 (ref), u769 (copy), u773 (copy), result (copy)
                if u768[u769] == u773 then
                    u768[u769] = nil;
                end;

                if u773.con then
                    u773.con:Disconnect();
                end;

                for i, v in pairs(u773.hidden) do
                    i.LocalTransparencyModifier = v;
                end;

                table.clear(u773.hidden);
                result:Destroy();
            end;

            task.delay(5, u773.stop);
            task.wait();

            for _, v in ipairs(result:GetTags()) do
                result:RemoveTag(v);
            end;

            for _, descendant in ipairs(result:GetDescendants()) do
                local v774 = descendant;

                for _, v in ipairs(descendant:GetTags()) do
                    v774:RemoveTag(v);
                end;

                if v774:GetAttribute("PulseHide") then
                    v774.Transparency = 1;
                end;

                if v774:IsA("LuaSourceContainer") or (v774:IsA("Sound") or (v774:IsA("ParticleEmitter") or (v774:IsA("Beam") or (v774:IsA("Trail") or (v774:IsA("Light") or (v774:IsA("BillboardGui") or (v774:IsA("Highlight") or (v774:IsA("ForceField") or (v774:IsA("BodyMover") or (v774:IsA("Constraint") or (v774:IsA("RemoteEvent") or v774:IsA("Animator")))))))))))) then
                    v774:Destroy();
                elseif v774:IsA("BasePart") then
                    v774.CanCollide = false;
                    v774.CanQuery = false;
                    v774.CanTouch = false;
                    v774.Massless = true;
                    v774.LocalTransparencyModifier = 1;
                elseif v774:IsA("Decal") then
                    v774.LocalTransparencyModifier = 1;
                end;
            end;

            for _, v in ipairs({ "HumanoidRootPart", "Torso", "Head", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }) do
                local v775 = u769:FindFirstChild(v);
                local v776 = result:FindFirstChild(v);

                if v775 and v776 then
                    v776.Anchored = true;

                    for _, child in ipairs(v776:GetChildren()) do
                        if child:IsA("Motor6D") and (child.Part1 and child.Part1.Parent == result) then
                            child:Destroy();
                        end;
                    end;

                    table.insert(u773.limbs, { v775, v776 });
                end;
            end;

            local v777 = result:FindFirstChildOfClass("Humanoid");

            if v777 then
                v777.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                v777.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
                v777.BreakJointsOnDeath = false;
                v777.RequiresNeck = false;
                v777.EvaluateStateMachine = false;
            end;

            task.wait();

            if u768[u769] ~= u773 then
                return;
            end;

            result.Name = "PulseDouble";
            result.Parent = workspace.Thrown;
            u773.placed = true;
        end;

        local function spThrow(u778, u779) -- Line: 5464
            -- upvalues: u768 (copy)
            local u780 = u768[u778];

            if not u780 then
                return;
            end;

            local HumanoidRootPart = u778:FindFirstChild("HumanoidRootPart");
            local Torso = u778:FindFirstChild("Torso");

            if u780.con or not (u780.placed and (HumanoidRootPart and Torso)) then
                return;
            end;

            local CFrame2 = Torso.CFrame;
            local Position = HumanoidRootPart.Position;
            local u781 = u779 * 80 + Vector3.new(0, 33, 0);
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
            RaycastParams_new_ret.RespectCanCollide = true;
            local u782 = u779:Cross(Vector3.new(0, 1, 0));
            local os_clock_ret = os.clock();
            local u783 = Position;
            local u784 = nil;
            local u785 = 1.2;
            local u786 = false;

            for _, descendant in ipairs(u778:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    u780.hidden[descendant] = descendant.LocalTransparencyModifier;
                    descendant.LocalTransparencyModifier = 1;
                end;
            end;

            for _, descendant in ipairs(u780.model:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant.LocalTransparencyModifier = 0;
                end;
            end;

            u780.at = CFrame2.Position;

            local function step(p787) -- Line: 5493
                -- upvalues: os_clock_ret (copy), u785 (ref), HumanoidRootPart (copy), u778 (copy), u780 (copy), u786 (ref), u781 (ref), u779 (copy), Position (ref), RaycastParams_new_ret (copy), u784 (ref), u783 (copy), u782 (copy), CFrame2 (copy)
                local v788 = os.clock() - os_clock_ret;

                if u785 < v788 or not (HumanoidRootPart:IsDescendantOf(workspace) and (v788 <= 0.25 or not u778:FindFirstChild("RootAnchor") and u778:FindFirstChild("Ragdoll"))) then
                    return u780.stop();
                end;

                if v788 > 0.15 then
                    if not u786 then
                        u786 = true;
                        u781 = u779 * 97 + Vector3.new(0, 29, 0);
                    end;

                    u781 = u781 - Vector3.new(0, workspace.Gravity * p787, 0);
                end;

                local v789 = u781 * p787;
                local v790;

                if v789.Magnitude > 0.001 then
                    v790 = workspace:Raycast(Position, v789 + v789.Unit * 1.5, RaycastParams_new_ret);
                else
                    v790 = false;
                end;

                if v790 then
                    if v790.Normal.Y > 0.6 then
                        Position = Vector3.new(Position.X + v789.X, v790.Position.Y + 1.2, Position.Z + v789.Z);
                        local v791 = u781 * Vector3.new(1, 0, 1);
                        local v792 = 1 - 60 * p787 / math.max(v791.Magnitude, 1);
                        u781 = v791 * math.max(0, v792);
                    else
                        u781 = Vector3.new(0, u781.Y, 0);
                    end;
                else
                    Position = Position + v789;
                end;

                local CFrame3 = HumanoidRootPart.CFrame;

                if not u784 and (CFrame3.Position - u783).Magnitude > 0.75 then
                    u784 = v788;
                    u785 = math.max(u785, 1.2 + (v788 - 0.3) * 1.5);
                end;

                local math_clamp_ret = math.clamp(v788 / u785, 0, 1);
                local math_clamp_ret2 = math.clamp(1 - v788 / 0.25, 0, 1);
                local v793 = (CFrame.fromAxisAngle(u782, -4 * v788) * CFrame2.Rotation):Lerp(CFrame3.Rotation, u784 and math.clamp((v788 - u784) / 0.3, 0, 1) or 0) + CFrame3.Position:Lerp(Position, 1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)) + (CFrame2.Position - u783) * math_clamp_ret2 * math_clamp_ret2;
                u780.at = v793.Position;

                for _, v in ipairs(u780.limbs) do
                    v[2].CFrame = v793 * CFrame3:ToObjectSpace(v[1].CFrame);
                end;
            end;

            u780.con = game:GetService("RunService").RenderStepped:Connect(step);
            step(0.016666666666666666);
        end;

        local function spFloorColor(p794) -- Line: 5533
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            local v795 = { workspace.Live, workspace.Thrown };

            for i = 1, 4 do
                RaycastParams_new_ret.FilterDescendantsInstances = v795;
                local v796 = workspace:Raycast(p794 + Vector3.new(0, 3, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);

                if not v796 then
                    return;
                end;

                local Instance2 = v796.Instance;

                if Instance2 == workspace.Terrain then
                    if v796.Material == Enum.Material.Water then
                        return Color3.fromRGB(227, 206, 157);
                    end;

                    local success, result = pcall(workspace.Terrain.GetMaterialColor, workspace.Terrain, v796.Material);

                    return success and result and result or nil;
                end;

                if Instance2.CanCollide and Instance2.Transparency < 1 then
                    local Attribute = Instance2:GetAttribute("CraterColor");

                    return typeof(Attribute) == "Color3" and Attribute and Attribute or Instance2.Color;
                end;

                table.insert(v795, Instance2);
                local _ = i;
            end;
        end;

        function v765.ShatterPulse(u797, p798, p799, p800) -- Line: 5558
            -- upvalues: spReady (copy), CONTINUE (copy), spThrow (copy), spFloorColor (copy), u766 (copy), u767 (copy), u768 (copy), ts (copy), plr (copy), Shared (copy), rnum (copy)
            if typeof(u797.Ready) == "Instance" then
                task.spawn(spReady, u797.Ready, u797.caster);

                return CONTINUE;
            end;

            if u797.Vfx == "Throw" and (typeof(u797.victim) == "Instance" and typeof(u797.dir) == "Vector3") then
                spThrow(u797.victim, u797.dir);
            end;

            if u797.Vfx then
                local VFXCore = game.ReplicatedStorage:FindFirstChild("VFXCore");
                local u801;

                if VFXCore then
                    u801 = VFXCore.Skills:FindFirstChild("Shatter Pulse");
                else
                    u801 = VFXCore;
                end;

                if u801 and typeof(u797.origin) == "CFrame" then
                    local u802;

                    if typeof(u797.caster) == "Instance" then
                        u802 = u797.caster or nil;
                    else
                        u802 = nil;
                    end;

                    local Folder = Instance.new("Folder");
                    Folder.Name = "ShatterPulseVFX";
                    Folder.Parent = workspace.Thrown;
                    Folder.DescendantAdded:Connect(function(u803) -- Line: 5575
                        -- upvalues: spFloorColor (ref)
                        if not (u803:IsA("ParticleEmitter") and (u803.LightEmission < 0.9 and (u803.Name:find("Smoke") or u803.Name:find("Wind")))) then
                            return;
                        end;

                        for _, v in ipairs(u803.Color.Keypoints) do
                            local _, v804 = v.Value:ToHSV();

                            if v804 >= 0.2 then
                                return;
                            end;
                        end;

                        task.defer(function() -- Line: 5585
                            -- upvalues: u803 (copy), spFloorColor (ref)
                            local Parent = u803.Parent;
                            local v805;

                            if Parent then
                                v805 = Parent:IsA("Attachment") and Parent.WorldPosition or Parent:IsA("BasePart") and Parent.Position;
                            else
                                v805 = Parent;
                            end;

                            if v805 then
                                v805 = spFloorColor(v805);
                            end;

                            if v805 then
                                u803.Color = ColorSequence.new(v805);
                                u803.LightEmission = 0;
                                u803.LightInfluence = 1;
                            end;
                        end);
                    end);
                    task.delay(10, function() -- Line: 5596
                        -- upvalues: Folder (copy)
                        Folder:Destroy();
                    end);
                    local u806 = tonumber(u797.wall);

                    if u806 and (typeof(u797.start) == "Vector3" and typeof(u797.dir) == "Vector3") then
                        local start = u797.start;
                        local dir = u797.dir;

                        local function cut(p807) -- Line: 5602
                            -- upvalues: start (copy), dir (copy), u806 (copy)
                            if p807:IsA("BasePart") and (p807.Parent and u806 < (p807.Position - start):Dot(dir)) then
                                p807.Parent = nil;
                            end;
                        end;

                        Folder.DescendantAdded:Connect(function(p808) -- Line: 5607
                            -- upvalues: cut (copy)
                            task.defer(cut, p808);
                        end);
                        local u809 = nil;
                        u809 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 5611
                            -- upvalues: Folder (copy), u809 (ref), start (copy), dir (copy), u806 (copy)
                            if not Folder.Parent then
                                return u809:Disconnect();
                            end;

                            for _, descendant in ipairs(Folder:GetDescendants()) do
                                if descendant:IsA("BasePart") and (descendant.Parent and u806 < (descendant.Position - start):Dot(dir)) then
                                    descendant.Parent = nil;
                                end;
                            end;
                        end);
                    end;

                    local success, result = pcall(function() -- Line: 5620
                        -- upvalues: VFXCore (copy), u801 (copy), u797 (copy), u802 (copy), Folder (copy)
                        local play = require(VFXCore.VFXCorePlayer).play;
                        local v810 = {
                            origin = u797.origin,
                            character = u802
                        };
                        local v811 = {};
                        local v812;

                        if typeof(u797.victim) == "Instance" then
                            v812 = u797.victim or nil;
                        else
                            v812 = nil;
                        end;

                        v811["Tatsumaki enemy"] = v812;
                        v810.refs = v811;
                        v810.branch = u797.Vfx;
                        local v813;

                        if type(u797.startTime) == "number" then
                            v813 = u797.startTime or nil;
                        else
                            v813 = nil;
                        end;

                        v810.startTime = v813;
                        v810.parent = Folder;

                        return play(u801, v810);
                    end);

                    if success and (result and (u802 and u797.Vfx == "Main")) then
                        u766[u802] = result;
                    end;
                end;

                return CONTINUE;
            end;

            if not (u797.VfxVictim or u797.VfxStop) then
                if u797.Unpose then
                    local u814 = typeof(u797.Unpose) == "Instance" and u797.Unpose or nil;
                    local u815;

                    if u814 then
                        u815 = u814:FindFirstChildOfClass("Humanoid");
                    else
                        u815 = u814;
                    end;

                    if u815 then
                        u815 = u815:FindFirstChildOfClass("Animator");
                    end;

                    if not u815 then
                        return CONTINUE;
                    end;

                    local os_clock_ret = os.clock();
                    local u816 = nil;
                    u816 = game:GetService("RunService").Stepped:Connect(function() -- Line: 5680
                        -- upvalues: u814 (copy), os_clock_ret (copy), u816 (ref), u815 (copy)
                        if u814.Parent and os.clock() - os_clock_ret <= 0.8 then
                            if #u815:GetPlayingAnimationTracks() == 0 then
                                for _, descendant in ipairs(u814:GetDescendants()) do
                                    if descendant:IsA("Motor6D") then
                                        descendant.Transform = CFrame.identity;
                                    end;
                                end;
                            end;

                            return;
                        end;

                        u816:Disconnect();
                    end);

                    return CONTINUE;
                end;

                if u797.Arrive then
                    local u817;

                    if typeof(u797.victim) == "Instance" then
                        u817 = u797.victim or nil;
                    else
                        u817 = nil;
                    end;

                    if u817 then
                        u817 = u817:FindFirstChild("HumanoidRootPart");
                    end;

                    local u818;

                    if typeof(u797.caster) == "Instance" then
                        u818 = u797.caster or nil;
                    else
                        u818 = nil;
                    end;

                    local u819;

                    if u818 then
                        u819 = u818:FindFirstChild("HumanoidRootPart");
                    end;

                    if not (u817 and u819) then
                        return CONTINUE;
                    end;

                    local u820 = {};
                    u767[u818] = u820;

                    local function arrived() -- Line: 5705
                        -- upvalues: u820 (copy), u818 (copy), u819 (copy)
                        u820.sound = shared.sfx({
                            SoundId = "rbxassetid://130554043542103",
                            Volume = 3,
                            Parent = u818:FindFirstChild("Torso") or u819
                        });
                        u820.sound:Play();
                    end;

                    if (u817.Position - u819.Position).Magnitude <= 8 then
                        arrived();

                        return CONTINUE;
                    end;

                    local os_clock_ret = os.clock();
                    local u821 = nil;
                    u821 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 5719
                        -- upvalues: u820 (copy), u817 (copy), u819 (copy), os_clock_ret (copy), u821 (ref), arrived (copy), u818 (copy), plr (ref), Shared (ref)
                        if u820.off or not (u817.Parent and (u819.Parent and os.clock() - os_clock_ret <= 0.6)) then
                            u821:Disconnect();

                            return;
                        end;

                        if (u817.Position - u819.Position).Magnitude <= 8 then
                            u821:Disconnect();
                            arrived();

                            if u818 == plr.Character then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 2,
                                    Last = 0.1
                                });
                            end;
                        end;
                    end);

                    return CONTINUE;
                end;

                if not u797.Break then
                    local _ = u797.hit;
                    local PrimaryPart = u797.char.PrimaryPart;
                    local deb = u797.deb;
                    local u822 = nil;
                    u822 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 5866
                        -- upvalues: deb (copy), u822 (ref), PrimaryPart (copy)
                        if not deb.Parent then
                            return u822:Disconnect();
                        end;

                        deb.PrimaryPart.CFrame = PrimaryPart.CFrame * CFrame.new(130.906372, 0.586272478, -181.124619, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                    end);

                    return CONTINUE;
                end;

                local u823 = typeof(u797.dir) == "Vector3" and (u797.dir or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
                local Vector3_new_ret = Vector3.new(-u823.Z, 0, u823.X);
                local u824;

                if typeof(u797.victim) == "Instance" then
                    u824 = u797.victim or nil;
                else
                    u824 = nil;
                end;

                local u825;

                if u824 then
                    u825 = u824:FindFirstChild("HumanoidRootPart");
                end;

                local u826 = {};
                local u827 = {};

                for i, v in ipairs(type(u797.rocks) == "table" and (u797.rocks or {}) or {}) do
                    if typeof(v) == "Instance" and (v:IsA("BasePart") and v.Parent) then
                        table.insert(u826, v);
                        local v828;

                        if type(u797.vels) == "table" then
                            v828 = u797.vels[i];
                        else
                            v828 = false;
                        end;

                        if typeof(v828) == "Vector3" then
                            u827[v] = v828;
                        end;
                    end;
                end;

                local u829 = Vector3.new(0, 0, 0);

                for _, v in ipairs(u826) do
                    u829 = u829 + v.Position / #u826;
                end;

                local u830 = false;

                local function smash(p831) -- Line: 5759
                    -- upvalues: u830 (ref), u829 (ref), plr (ref), Shared (ref), rnum (ref), u827 (copy), u823 (copy), Vector3_new_ret (copy), ts (ref)
                    if not u830 then
                        u830 = true;
                        shared.sfx({
                            SoundId = "rbxassetid://106958864558707",
                            Volume = 4,
                            CFrame = CFrame.new(u829)
                        }):Play();
                        local Character = plr.Character;

                        if Character and (Character.PrimaryPart and (Character.PrimaryPart.Position - p831.Position).Magnitude <= 80) then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 6,
                                Last = 0.2
                            });
                        end;
                    end;

                    p831.LocalTransparencyModifier = 1;
                    local u832 = p831:Clone();
                    u832:ClearAllChildren();
                    u832.Transparency = 0;
                    u832.LocalTransparencyModifier = 0;
                    u832.Anchored = false;
                    u832.CanCollide = true;
                    u832.CanTouch = false;
                    u832.CanQuery = false;
                    u832.CollisionGroup = "nocol";
                    u832.CFrame = p831.CFrame;
                    u832.Parent = workspace.Thrown;

                    for _, child in ipairs(p831:GetChildren()) do
                        if child:IsA("ParticleEmitter") and child.Name == "Real" then
                            child.Enabled = false;
                            child:Clear();
                            local u833 = child:Clone();
                            u833.Enabled = true;
                            u833.Parent = u832;
                            task.delay(rnum(0.15, 0.75), function() -- Line: 5795
                                -- upvalues: u833 (copy)
                                u833.Enabled = false;
                            end);
                        end;
                    end;

                    local v834 = u827[p831];

                    if not v834 then
                        local v835 = u823 * rnum(55, 90) + Vector3_new_ret * rnum(-35, 35);
                        local v836 = rnum(30, 55);
                        v834 = v835 + Vector3.new(0, v836, 0);
                    end;

                    u832.AssemblyLinearVelocity = v834;
                    local v837 = rnum(-3, 3);
                    local v838 = rnum(-3, 3);
                    u832.AssemblyAngularVelocity = Vector3.new(v837, v838, rnum(-3, 3));
                    task.delay(rnum(1.5, 2.5), function() -- Line: 5802
                        -- upvalues: u832 (copy), ts (ref)
                        if u832.Parent then
                            ts:Create(u832, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                        end;
                    end);
                    game:GetService("Debris"):AddItem(u832, 4.5);
                    local Part = Instance.new("Part");
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.Transparency = 1;
                    Part.Size = Vector3.new(1, 1, 1);
                    Part.CFrame = u823.Magnitude > 0.01 and CFrame.lookAlong(p831.Position, u823) or CFrame.new(p831.Position);
                    Part.Parent = workspace.Thrown;
                    local Attachment = Instance.new("Attachment");
                    Attachment.Parent = Part;

                    for _, v in ipairs({ "Smoke", "UpSmoke" }) do
                        local v839 = game.ReplicatedStorage.Resources[v]:Clone();
                        v839.Color = ColorSequence.new(p831.Color);
                        shared.resizeparticle(v839, 1.2);
                        v839.EmissionDirection = Enum.NormalId.Front;
                        v839.SpreadAngle = Vector2.new(25, 25);

                        if v == "Smoke" then
                            v839.Speed = NumberRange.new(v839.Speed.Min * 1.6, v839.Speed.Max * 1.6);
                            v839.Drag = 5;
                        end;

                        v839.Lifetime = NumberRange.new(0.9, 2.4);
                        v839.Parent = Attachment;
                        Shared.smartEmit(v839, 1);
                    end;

                    task.delay(7, function() -- Line: 5833
                        -- upvalues: Part (copy)
                        Part:Destroy();
                    end);
                end;

                local os_clock_ret = os.clock();
                local u840 = nil;
                u840 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 5839
                    -- upvalues: os_clock_ret (copy), u825 (copy), u826 (copy), u823 (copy), u768 (ref), u824 (copy), smash (copy), u840 (ref)
                    local v841 = os.clock() - os_clock_ret > 1 and true or not (u825 and u825.Parent);

                    for i = #u826, 1, -1 do
                        local v842 = u826[i];
                        local v843;

                        if v842.Parent then
                            local CFrame2 = v842.CFrame;
                            local v844 = CFrame2.RightVector:Dot(u823);
                            local v845 = math.abs(v844) * v842.Size.X;
                            local v846 = CFrame2.UpVector:Dot(u823);
                            local v847 = v845 + math.abs(v846) * v842.Size.Y;
                            local v848 = CFrame2.LookVector:Dot(u823);
                            local v849 = (v847 + math.abs(v848) * v842.Size.Z) / 2 + 1;
                            local v850 = u768[u824];

                            if v841 or ((v850 and v850.at or u825.Position) - v842.Position):Dot(u823) > -v849 then
                                table.remove(u826, i);
                                smash(v842);
                                v843 = i;
                            else
                                v843 = i;
                            end;
                        else
                            table.remove(u826, i);
                            v843 = i;
                        end;
                    end;

                    if #u826 == 0 then
                        u840:Disconnect();
                    end;
                end);

                return CONTINUE;
            end;

            local u851;

            if typeof(u797.caster) == "Instance" then
                u851 = u797.caster or nil;
            else
                u851 = nil;
            end;

            local u852;

            if u851 then
                u852 = u766[u851];
            else
                u852 = u851;
            end;

            local v853 = u797.VfxStop and u851 and u767[u851];

            if u797.VfxStop then
                for _, v in pairs(u768) do
                    if v.caster == u851 and not v.con then
                        v.stop();
                        break;
                    end;
                end;
            end;

            if v853 then
                u767[u851] = nil;
                v853.off = true;
                local sound = v853.sound;

                if sound and sound.Parent then
                    ts:Create(sound, TweenInfo.new(0.2), {
                        Volume = 0
                    }):Play();
                    task.delay(0.25, function() -- Line: 5654
                        -- upvalues: sound (copy)
                        sound:Destroy();
                    end);
                end;
            end;

            if u852 then
                pcall(function() -- Line: 5660
                    -- upvalues: u797 (copy), u766 (ref), u851 (copy), u852 (copy)
                    if not u797.VfxStop then
                        if typeof(u797.VfxVictim) == "Instance" then
                            u852:SetRef("Tatsumaki enemy", u797.VfxVictim);
                        end;

                        return;
                    end;

                    u766[u851] = nil;
                    u852:Release();
                end);
            end;

            return CONTINUE;
        end;

        function v765.EsperBurstPull(p854, p855, p856, p857) -- Line: 5877
            -- upvalues: ts (copy), CONTINUE (copy)
            local char = p854.char;
            local hit = p854.hit;

            if char and (char.PrimaryPart and (hit and hit.PrimaryPart)) then
                local v858 = p854.tim or 0.4;
                local CFrameValue = Instance.new("CFrameValue");
                CFrameValue.Value = CFrame.new(hit.PrimaryPart.CFrame.Position, char.PrimaryPart.Position);
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u859, u860 = Destruction.RideOf(char);
                local u861 = nil;

                if u859 and u860 or Destruction.RideOf(hit) then
                    u861 = Destruction.RideStep(hit, function() -- Line: 5893
                        -- upvalues: hit (copy), char (copy), u861 (ref), u859 (copy), u860 (copy), Destruction (copy), CFrameValue (copy)
                        if not (hit.Parent and (hit.PrimaryPart and (hit:FindFirstChild("RootAnchor") and char.PrimaryPart))) then
                            return u861:Disconnect();
                        end;

                        local CFrame_identity = CFrame.identity;

                        if u859 and u860 then
                            CFrame_identity = (Destruction.RideFrame(u859) or u860) * u860:Inverse();
                        end;

                        local Position = CFrameValue.Value.Position;
                        local v862 = CFrame_identity:Inverse() * char.PrimaryPart.Position * Vector3.new(1, 0, 1) - Position * Vector3.new(1, 0, 1);

                        if v862.Magnitude > 0.001 then
                            hit:SetPrimaryPartCFrame(CFrame_identity * CFrame.new(Position, Position + v862.Unit * 5));

                            return;
                        end;

                        hit:SetPrimaryPartCFrame(CFrame_identity * CFrame.new(Position));
                    end);
                else
                    u861 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 5910
                        -- upvalues: hit (copy), u861 (ref), CFrameValue (copy), char (copy)
                        if not (hit.Parent and (hit.PrimaryPart and hit:FindFirstChild("RootAnchor"))) then
                            return u861:Disconnect();
                        end;

                        local Position = CFrameValue.Value.Position;
                        local v863 = char.PrimaryPart.Position * Vector3.new(1, 0, 1) - Position * Vector3.new(1, 0, 1);

                        if v863.Magnitude > 0.001 then
                            hit:SetPrimaryPartCFrame(CFrame.new(Position, Position + v863.Unit * 5));

                            return;
                        end;

                        hit:SetPrimaryPartCFrame(CFrame.new(Position));
                    end);
                end;

                local v864 = ts:Create(CFrameValue, TweenInfo.new(v858, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                    Value = p854.endgoal
                });
                v864:Play();
                v864.Completed:Connect(function() -- Line: 5928
                    -- upvalues: u861 (ref)
                    u861:Disconnect();
                end);
                task.delay(v858 + 1, function() -- Line: 5932
                    -- upvalues: u861 (ref), CFrameValue (copy)
                    u861:Disconnect();
                    CFrameValue:Destroy();
                end);

                return CONTINUE;
            end;
        end;

        return v765;
    end)(),
    (function(...) -- Line: 5943
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local cs = Shared.cs;
        local ts = Shared.ts;
        local cutscenes = Shared.cutscenes;
        local smartEmit = Shared.smartEmit;
        local rnum = Shared.rnum;
        local incam = Shared.incam;
        local ray = Shared.ray;
        local lerp = Shared.lerp;
        local PlayMesh = Shared.PlayMesh;
        local PlayAttachment = Shared.PlayAttachment;

        return {
            CrushingPull = function(u865, p866, p867, p868) -- Line: 5964, Name: CrushingPull
                -- upvalues: PlayAttachment (copy), PlayMesh (copy), rnum (copy), plr (copy), ts (copy), ray (copy), incam (copy), Shared (copy), CONTINUE (copy)
                local char = u865.char;
                local hit = u865.hit;
                local PrimaryPart = char.PrimaryPart;
                local id = u865.id;
                local CrushingPull = game.ReplicatedStorage.Resources.CrushingPull;
                local u869 = {};
                local u870 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. id then
                        u870 = v;
                        break;
                    end;
                end;

                local function explode(p871) -- Line: 5981
                    -- upvalues: CrushingPull (copy), u869 (copy), PlayAttachment (ref), PlayMesh (ref), rnum (ref), u865 (copy), u870 (ref)
                    local CFrame_new_ret = CFrame.new(p871 + Vector3.new(0, 1, 0));
                    local v872 = CrushingPull.Slam:Clone();
                    table.insert(u869, v872);
                    v872:SetPrimaryPartCFrame(CFrame_new_ret);
                    v872:ScaleTo(3.7);
                    v872.Parent = workspace.Thrown;
                    PlayAttachment(v872);
                    local v873 = CrushingPull.SideWave:Clone();
                    table.insert(u869, v873);
                    v873:SetPrimaryPartCFrame(CFrame_new_ret * CFrame.new(0, -2, 0));
                    v873:ScaleTo(0.2);
                    PlayMesh({
                        T = 0,
                        Model = v873,
                        Info = TweenInfo.new(0.15, Enum.EasingStyle.Sine)
                    });
                    local v874 = CrushingPull.SideWave:Clone();
                    table.insert(u869, v874);
                    v874:SetPrimaryPartCFrame(CFrame_new_ret * CFrame.new(0, -2, 0));
                    v874:ScaleTo(0.2);
                    PlayMesh({
                        T = 0,
                        EndT = 0,
                        Model = v874,
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v875 = CrushingPull.Esper:Clone();
                    table.insert(u869, v875);
                    v875:SetPrimaryPartCFrame(CFrame_new_ret * CFrame.new(0, 2, 0));
                    v875:ScaleTo(2);
                    PlayMesh({
                        T = 1,
                        EndT = 1,
                        Model = v875,
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v876 = CrushingPull.Esper:Clone();
                    table.insert(u869, v876);
                    v876:SetPrimaryPartCFrame(CFrame_new_ret * CFrame.new(0, -2, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                    v876:ScaleTo(1);
                    PlayMesh({
                        T = 1,
                        EndT = 1,
                        Model = v876,
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                    });
                    local v877 = CrushingPull.Bru:Clone();
                    table.insert(u869, v877);
                    local v878 = CFrame_new_ret * CFrame.new(0, 2, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(0, 360);
                    v877:SetPrimaryPartCFrame(v878 * CFrame_Angles(0, math.rad(math_random_ret), -1.5707963267948966));
                    v877:ScaleTo(0.8);
                    PlayMesh({
                        T = 1,
                        EndT = 1,
                        Model = v877,
                        Info = TweenInfo.new(0.175, Enum.EasingStyle.Sine)
                    });
                    local v879 = CrushingPull.Bru:Clone();
                    table.insert(u869, v879);
                    local v880 = CFrame_new_ret * CFrame.new(0, 0.7, 0);
                    local CFrame_Angles2 = CFrame.Angles;
                    local math_random_ret2 = math.random(0, 360);
                    v879:SetPrimaryPartCFrame(v880 * CFrame_Angles2(0, math.rad(math_random_ret2), -1.5707963267948966));
                    v879:ScaleTo(0.5);
                    PlayMesh({
                        T = 1,
                        EndT = 1,
                        Model = v879,
                        Info = TweenInfo.new(0.175, Enum.EasingStyle.Sine)
                    });
                    local v881 = CrushingPull.Stomp:Clone();
                    table.insert(u869, v881);
                    v881:SetPrimaryPartCFrame(CFrame_new_ret * CFrame.Angles(1.5707963267948966, 0, 0));
                    v881.Parent = workspace.Thrown;
                    v881:ScaleTo(1.2);
                    PlayAttachment(v881);
                    local v882 = CrushingPull.MainWave2:Clone();
                    table.insert(u869, v882);
                    v882:SetPrimaryPartCFrame(CFrame_new_ret * CFrame.new(0, -3, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                    v882:ScaleTo(0.8);
                    PlayMesh({
                        T = 0,
                        EndT = 0,
                        Model = v882,
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v883 = CrushingPull.MainWave2:Clone();
                    table.insert(u869, v883);
                    v883:SetPrimaryPartCFrame(CFrame_new_ret * CFrame.new(0, -3, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                    v883:ScaleTo(0.8);
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = v883,
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });

                    for i = 1, 5 do
                        local v884 = CrushingPull.WindTime:Clone();
                        table.insert(u869, v884);
                        v884:ScaleTo(rnum(1, 1.5));
                        local v885 = {
                            T = 0.95,
                            Model = v884
                        };
                        local v886 = CFrame_new_ret * CFrame.new(0, rnum(0, 0.5), 0);
                        local CFrame_Angles3 = CFrame.Angles;
                        local v887 = rnum(-45, 45);
                        local math_rad_ret = math.rad(v887);
                        local v888 = rnum(0, 360, 0);
                        local math_rad_ret2 = math.rad(v888);
                        local v889 = rnum(-45, 45);
                        v885.Anchor = v886 * CFrame_Angles3(math_rad_ret, math_rad_ret2, (math.rad(v889)));
                        v885.Info = TweenInfo.new(rnum(0.2, 0.25), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                        PlayMesh(v885);
                        local _ = i;
                    end;

                    task.delay(0.1, function() -- Line: 6045
                        -- upvalues: u865 (ref), u870 (ref), CrushingPull (ref), u869 (ref), CFrame_new_ret (copy), PlayAttachment (ref)
                        if not (u865.justexplode or u870.IsPlaying) then
                            return;
                        end;

                        local v890 = CrushingPull.SmokeRing:Clone();
                        table.insert(u869, v890);
                        game:GetService("Debris"):AddItem(v890, 10);
                        v890:SetPrimaryPartCFrame(CFrame_new_ret * CFrame.Angles(0, 0, 0));
                        v890.Parent = workspace.Thrown;
                        v890:ScaleTo(0.9);
                        PlayAttachment(v890);
                    end);
                end;

                task.delay(10, function() -- Line: 6059
                    -- upvalues: u869 (copy)
                    for _, v in pairs(u869) do
                        if typeof(v) == "RBXScriptConnection" then
                            v:Disconnect();
                        else
                            v:Destroy();
                        end;
                    end;

                    table.clear(u869);
                end);

                if u865.justexplode then
                    return explode(u865.justexplode);
                end;

                if u870 and u870.IsPlaying then
                    table.insert(u869, char.Humanoid.AnimationPlayed:Connect(function(p891) -- Line: 6078
                        -- upvalues: u870 (ref)
                        if p891.Animation.AnimationId == "rbxassetid://16139708727" or p891.Animation.AnimationId == "rbxassetid://16571909908" then
                            u870 = p891;
                        end;
                    end));
                    local Torso = hit.Torso;
                    local u892 = CrushingPull[u865.getused and "NewGrabbed" or "Grabbed"]:Clone();
                    table.insert(u869, u892);
                    u892:ScaleTo(2);
                    local Weld = Instance.new("Weld");
                    table.insert(u869, Weld);
                    Weld.Part0 = u892.PrimaryPart;
                    Weld.Part1 = Torso;
                    Weld.Parent = u892.PrimaryPart;
                    u892.Parent = workspace.Thrown;
                    local v893 = CrushingPull.Wind1:Clone();
                    table.insert(u869, v893);
                    v893:SetPrimaryPartCFrame(Torso.CFrame * CFrame.new(0, -3, 0));
                    v893:ScaleTo(1.7);
                    PlayMesh({
                        T = 0.7,
                        Model = v893,
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                    });
                    local v894 = CrushingPull.MainWave:Clone();
                    table.insert(u869, v894);
                    v894:SetPrimaryPartCFrame(Torso.CFrame * CFrame.new(0, -3, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                    v894:ScaleTo(0.4);
                    PlayMesh({
                        T = 0,
                        EndT = 0,
                        Model = v894,
                        Info = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                    });
                    local v895 = CrushingPull.MainWave:Clone();
                    table.insert(u869, v895);
                    v895:SetPrimaryPartCFrame(Torso.CFrame * CFrame.new(0, -3, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                    v895:ScaleTo(0.4);
                    PlayMesh({
                        T = 0,
                        EndT = 1,
                        Model = v895,
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                    });
                    PlayAttachment(u892);
                    local CFrameValue = Instance.new("CFrameValue");
                    CFrameValue.Value = CFrame.new(hit.PrimaryPart.CFrame.Position, char.PrimaryPart.Position);
                    table.insert(u869, CFrameValue);
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u896, u897 = Destruction.RideOf(hit);
                    local u898 = nil;

                    if u896 and u897 then
                        local u899 = u897:Inverse();
                        local u900 = nil;
                        u900 = Destruction.RideStep(hit, function() -- Line: 6119
                            -- upvalues: hit (copy), u900 (ref), Destruction (copy), u896 (copy), u897 (copy), u899 (copy), CFrameValue (copy)
                            if not hit:FindFirstChild("RootAnchor") then
                                return u900.Disconnect();
                            end;

                            hit:SetPrimaryPartCFrame((Destruction.RideFrame(u896) or u897) * u899 * CFrameValue.Value);
                        end);
                        table.insert(u869, {
                            Destroy = function() -- Line: 6125, Name: Destroy
                                -- upvalues: u900 (ref)
                                u900.Disconnect();
                            end
                        });
                    else
                        u898 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 6127
                            -- upvalues: hit (copy), u898 (ref), CFrameValue (copy)
                            if not hit:FindFirstChild("RootAnchor") then
                                return u898:Disconnect();
                            end;

                            hit:SetPrimaryPartCFrame(CFrameValue.Value);
                        end);
                        table.insert(u869, u898);
                    end;

                    local tim = u865.tim;

                    if u865.variant then
                        task.delay(0.1, function() -- Line: 6137
                            -- upvalues: u869 (copy), PrimaryPart (copy), PlayMesh (ref), PlayAttachment (ref)
                            local CrushingPullVariant = game.ReplicatedStorage.Resources.CrushingPullVariant;
                            local v901 = CrushingPullVariant.Bottom:Clone();
                            table.insert(u869, v901);
                            local v902 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            v901:SetPrimaryPartCFrame(v902 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                            v901:ScaleTo(2);
                            PlayMesh({
                                T = 0.7,
                                EndT = 1,
                                Model = v901,
                                Info = TweenInfo.new(0.3, Enum.EasingStyle.Circular)
                            });
                            local v903 = CrushingPullVariant.MainWave2:Clone();
                            table.insert(u869, v903);
                            v903:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                            v903:ScaleTo(0.7);
                            PlayMesh({
                                T = 0.7,
                                EndT = 1,
                                Model = v903,
                                Info = TweenInfo.new(0.12, Enum.EasingStyle.Circular)
                            });
                            local v904 = CrushingPullVariant.MainWave2:Clone();
                            table.insert(u869, v904);
                            v904:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                            v904:ScaleTo(0.7);
                            PlayMesh({
                                T = 0,
                                EndT = 0,
                                Model = v904,
                                Info = TweenInfo.new(0.08, Enum.EasingStyle.Circular)
                            });
                            local v905 = CrushingPullVariant.General:Clone();
                            table.insert(u869, v905);
                            v905:SetPrimaryPartCFrame(v901.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0));
                            v905.Parent = workspace.Thrown;
                            v905:ScaleTo(1.5);
                            PlayAttachment(v905);
                            local v906 = CrushingPullVariant.Perp:Clone();
                            table.insert(u869, v906);
                            v906:SetPrimaryPartCFrame(v901.PrimaryPart.CFrame * CFrame.Angles(0, 0, 0));
                            v906.Parent = workspace.Thrown;
                            v906:ScaleTo(3);
                            PlayAttachment(v906);
                            task.delay(0.05, function() -- Line: 6166
                                -- upvalues: CrushingPullVariant (copy), u869 (ref), PrimaryPart (ref), PlayMesh (ref)
                                local v907 = CrushingPullVariant.Shock:Clone();
                                table.insert(u869, v907);
                                v907:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.Angles(3.141592653589793, 0, 0));
                                v907:ScaleTo(0.4);
                                PlayMesh({
                                    T = 1,
                                    EndT = 1,
                                    Model = v907,
                                    Info = TweenInfo.new(0.2, Enum.EasingStyle.Quad)
                                });
                                local v908 = CrushingPullVariant.Twirly:Clone();
                                table.insert(u869, v908);
                                v908:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -4, 0));
                                v908:ScaleTo(1.5);
                                PlayMesh({
                                    T = 0.9,
                                    EndT = 1,
                                    Model = v908,
                                    Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
                                });
                                local v909 = CrushingPullVariant.Windy:Clone();
                                table.insert(u869, v909);
                                v909:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -5, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                                v909:ScaleTo(0.7);
                                PlayMesh({
                                    T = 0.9,
                                    EndT = 1,
                                    Model = v909,
                                    Info = TweenInfo.new(0.45, Enum.EasingStyle.Quad)
                                });
                                local v910 = CrushingPullVariant.Uppy:Clone();
                                table.insert(u869, v910);
                                local CFrame2 = PrimaryPart.CFrame;
                                local CFrame_Angles2 = CFrame.Angles;
                                local math_random_ret2 = math.random(0, 360);
                                v910:SetPrimaryPartCFrame(CFrame2 * CFrame_Angles2(0, math.rad(math_random_ret2), 0));
                                v910:ScaleTo(0.76);
                                PlayMesh({
                                    T = 0.3,
                                    EndT = 1,
                                    Model = v910,
                                    Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
                                });
                            end);
                        end);
                        local u911 = tick();
                        local _ = u865.tim;
                        local PrimaryPart2 = char.PrimaryPart;
                        local u912 = nil;
                        u912 = game:GetService("RunService").RenderStepped:Connect(function(p913) -- Line: 6194
                            -- upvalues: u911 (copy), u870 (ref), char (copy), hit (copy), PrimaryPart2 (copy), u912 (ref), plr (ref), u896 (copy), u897 (copy), Destruction (copy), CFrameValue (copy)
                            if tick() - u911 > 5 or not (u870.IsPlaying and (char.Parent and (hit.Parent and PrimaryPart2))) then
                                return u912:Disconnect();
                            end;

                            local v914 = 1 - 0.001 ^ p913;

                            if plr.Character ~= char then
                                v914 = 1 - 1e-6 ^ p913;
                            end;

                            local v915 = PrimaryPart2.CFrame * CFrame.new(0, 0, -1);
                            local CFrame_new_ret = CFrame.new(v915.Position, PrimaryPart2.Position);

                            if u896 and u897 then
                                CFrame_new_ret = u897 * (Destruction.RideFrame(u896) or u897):Inverse() * CFrame_new_ret;
                            end;

                            CFrameValue.Value = CFrameValue.Value:lerp(CFrame_new_ret, v914);
                        end);
                        table.insert(u869, u912);
                    else
                        local _ = u865.finisher;
                        ts:Create(CFrameValue, TweenInfo.new(tim, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                            Value = u865.endgoal
                        }):Play();
                    end;

                    local u916 = false;
                    task.delay(u865.variant and 1.067 or u865.tim, function() -- Line: 6221
                        -- upvalues: u916 (ref), u865 (copy), u898 (ref), Weld (copy), u870 (ref), ray (ref), hit (copy), u892 (copy), u869 (copy), PrimaryPart (copy), PlayAttachment (ref), PlayMesh (ref), incam (ref), Shared (ref), plr (ref), explode (copy)
                        u916 = true;

                        if u865.getused then
                            if u898 then
                                u898:Disconnect();
                            end;

                            game:GetService("Debris"):AddItem(Weld, 1);
                        else
                            Weld:Destroy();
                        end;

                        if not u870.IsPlaying then
                            return;
                        end;

                        local v917, v918 = ray({
                            dir = Vector3.new(0, -10, 0),
                            orig = hit.Torso.Position
                        });

                        for _, descendant in pairs(u892:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        if u865.variant then
                            local CrushingPullVariant = game.ReplicatedStorage.Resources.CrushingPullVariant;
                            local v919 = CrushingPullVariant.Land:Clone();
                            table.insert(u869, v919);
                            v919:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -4));
                            v919:ScaleTo(9);
                            v919.Parent = workspace.Thrown;
                            PlayAttachment(v919);
                            local v920 = CrushingPullVariant.Bottom:Clone();
                            table.insert(u869, v920);
                            v920:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -4) * CFrame.Angles(1.5707963267948966, 0, 0));
                            v920:ScaleTo(3.8);
                            PlayMesh({
                                T = 0.7,
                                EndT = 1,
                                Model = v920,
                                Info = TweenInfo.new(0.2, Enum.EasingStyle.Circular)
                            });
                        end;

                        if v917 and not (u865.finisher or (u865.variant or u865.getused)) then
                            shared.sfx({
                                SoundId = "rbxassetid://16139753470",
                                Volume = 8.5,
                                CFrame = CFrame.new(v918)
                            }):Play();

                            if incam(v918) then
                                Shared.repfire({
                                    Effect = "Ground Crater",
                                    Seed = math.random(1, 2000000000),
                                    start = v918 + Vector3.new(0, 0.5, 0),
                                    ["end"] = Vector3.new(0, -9, 0),
                                    nosound = true
                                });
                            end;

                            if plr.Character == u865.char or (u865.hit == plr.Character or (plr.Character.PrimaryPart.Position - v918).magnitude <= 25) then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 10
                                });
                            end;

                            if incam(v918) then
                                explode(v918);
                            end;
                        end;
                    end);
                    local v921 = 0;

                    while not u916 do
                        v921 = v921 + 1;

                        if not u870.IsPlaying then
                            return;
                        end;

                        if v921 >= 5 and incam(Torso.Position) then
                            local v922 = CrushingPull.WindTime:Clone();
                            v922:ScaleTo(rnum(0.5, 1));
                            local v923 = {
                                T = 0.95,
                                Model = v922
                            };
                            local v924 = Torso.CFrame * CFrame.new(0, rnum(0, 0.5), -5);
                            local CFrame_Angles = CFrame.Angles;
                            local v925 = rnum(-15, 15);
                            local math_rad_ret = math.rad(v925);
                            local v926 = rnum(0, 360, 0);
                            local math_rad_ret2 = math.rad(v926);
                            local v927 = rnum(-15, 15);
                            v923.Anchor = v924 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v927)));
                            v923.Info = TweenInfo.new(rnum(0.1, 0.15), Enum.EasingStyle.Sine);
                            PlayMesh(v923);
                        end;

                        task.wait();
                    end;

                    return CONTINUE;
                end;
            end,

            FlashStrike = function(p928, p929, p930, p931) -- Line: 6306, Name: FlashStrike
                -- upvalues: rnum (copy), smartEmit (copy), CONTINUE (copy)
                local u932 = {};
                local cfr = p928.cfr;
                local u933 = require(game.ReplicatedStorage.Destruction).RideKeep(cfr);
                local u934 = tonumber(p928.Length);
                local u935;

                if u934 then
                    local math_round_ret = math.round(u934 / 5.5);
                    u935 = math.clamp(math_round_ret, 2, 20) or 10;
                else
                    u935 = 10;
                end;

                for i = 1, u935 do
                    task.delay(0.05, function() -- Line: 6314
                        -- upvalues: u933 (copy), u934 (copy), i (copy), u935 (copy), rnum (ref), u932 (copy), smartEmit (ref)
                        local v936 = require(game.ReplicatedStorage.Destruction).RideGet(u933);
                        local v937 = u934 and u934 * 0.2 + (i - 1) * u934 * 0.82 / (u935 - 1) or i * 5 + 6;

                        for i2 = 1, rnum(1, 3, true) do
                            local v938 = game.ReplicatedStorage.Resources.FSSlash:Clone();
                            v938.Parent = workspace.Thrown;
                            v938.CFrame = v936 + v936.lookVector * v937;
                            local v939 = v938.CFrame * CFrame.new(rnum(-5, 5), rnum(-2, 2), rnum(5, 5));
                            local CFrame_Angles = CFrame.Angles;
                            local v940 = rnum(-360, 360);
                            local math_rad_ret = math.rad(v940);
                            local v941 = rnum(-360, 360);
                            local math_rad_ret2 = math.rad(v941);
                            local v942 = rnum(-360, 360);
                            v938.CFrame = v939 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v942)));
                            table.insert(u932, v938);

                            if math.random(1, 2) == 1 then
                                shared.resizeparticle(v938.Attachment.Arcs, 1.5);
                                smartEmit(v938.Attachment.Arcs, 1);
                            end;

                            if math.random(1, 3) == 1 then
                                smartEmit(v938.Attachment.ImpactGlow, 1);
                            end;

                            if i2 < 3 then
                                smartEmit(v938.Attachment.Tiny, 3);
                            end;

                            local v943;

                            if i2 == 1 then
                                shared.sfx({
                                    Volume = 1.25,
                                    PlaybackSpeed = 1.25,
                                    SoundId = ({ "rbxassetid://13292486426", "rbxassetid://13292486511", "rbxassetid://13292486606" })[math.random(1, 3)],
                                    CFrame = v938.CFrame
                                }):Play();
                                v943 = i2;
                            else
                                v943 = i2;
                            end;
                        end;
                    end);
                    task.wait();
                    local _ = i;
                end;

                task.delay(5, function() -- Line: 6347
                    -- upvalues: u932 (copy)
                    for _, v in pairs(u932) do
                        v:Destroy();
                    end;
                end);

                return CONTINUE;
            end,

            FiveSeasonAtk = function(p944, p945, p946, p947) -- Line: 6357, Name: FiveSeasonAtk
                -- upvalues: plr (copy), Shared (copy), cutscenes (copy), lerp (copy), ts (copy), smartEmit (copy), cs (copy), ray (copy), CONTINUE (copy)
                local char = p944.char;
                local _ = p944.id;
                local _ = p944.bp;
                local PrimaryPart = char.PrimaryPart;
                tick();
                local u948 = 0;
                local u949 = nil;
                local u950 = 0;
                local u951 = tick();
                local Character = plr.Character;
                local PrimaryPart2 = char.PrimaryPart;
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.MaxForce = Vector3.new(400000000, 400000000, 400000000);
                BodyVelocity.Velocity = Vector3.new(0, 0, 0);
                BodyVelocity.Parent = PrimaryPart2;
                local u952 = nil;
                local u953 = false;

                if plr.Character == char then
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    shared.SetCore(false, nil, true);
                    local u954 = Shared.g_FSATK or require(cutscenes["Five Season Attack"]);

                    if not Shared.g_FSATK then
                        Shared.g_FSATK = u954;
                    end;

                    u949 = game:GetService("RunService").RenderStepped:Connect(function(p955) -- Line: 6394
                        -- upvalues: u948 (ref), u954 (copy), Character (copy), u953 (ref), workspace_CurrentCamera (copy), u950 (ref), u951 (copy), lerp (ref), PrimaryPart2 (copy), u952 (ref), u949 (ref), ts (ref)
                        local v956 = p955 * 60;
                        u948 = u948 + v956;
                        local math_ceil_ret = math.ceil(u948);
                        local v957 = tonumber(math_ceil_ret);
                        local v958 = u954[v957 >= 198 and v957 <= 200 and 197 or v957];

                        if Character.Parent and (v958 and not u953) then
                            if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                                workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                            end;

                            u950 = u950 + v956;

                            if v958 then
                                if tick() - u951 > 0.7 then
                                    workspace_CurrentCamera.FieldOfView = v958.fov;
                                else
                                    workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, v958.fov, 1 - 0.009 ^ p955);
                                end;
                            end;

                            if v958 then
                                local v959 = (stored or PrimaryPart2.CFrame) * v958.cframe;
                                local v960 = u952 and (u952.Position - v959.Position).magnitude >= 10 and true or nil;
                                u952 = v959;

                                if v960 then
                                    workspace_CurrentCamera.CFrame = v959;

                                    return;
                                end;

                                if tick() - u951 > 0.7 then
                                    workspace_CurrentCamera.CFrame = PrimaryPart2.CFrame * v958.cframe;

                                    return;
                                end;

                                workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(PrimaryPart2.CFrame * v958.cframe, 1 - 0.00009 ^ p955);
                            end;
                        else
                            u949:Disconnect();
                            shared.SetCore(true, nil, true);
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                            ts:Create(workspace_CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                            }):Play();
                        end;
                    end);
                end;

                local TweenService = game:GetService("TweenService");
                local FiveSeasonsFX = game:GetService("ReplicatedStorage").Resources.FiveSeasonsFX;
                local workspace_Thrown = workspace.Thrown;
                local u961, u962, u963;

                if plr.Character == char then
                    u961 = FiveSeasonsFX.FXUi:Clone();
                    local _ = u961.Vignette;
                    local _ = u961.Punches;
                    u962 = u961.FiveSeasons;
                    u963 = u961.FiveSeasonsDots;
                    u963.ImageTransparency = 1;
                else
                    u961 = nil;
                    u962 = nil;
                    u963 = nil;
                end;

                task.delay(1.25, function() -- Line: 6472
                    -- upvalues: FiveSeasonsFX (copy), char (copy)
                    local v964 = FiveSeasonsFX.CharFX.FinalArmFXMirrored:Clone();
                    v964.Parent = char["Left Arm"];
                    task.wait(0.75);

                    for _, child in pairs(v964:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = false;
                        end;
                    end;

                    task.wait(1);
                    v964:Destroy();
                end);
                task.delay(1.35, function() -- Line: 6481
                    -- upvalues: plr (ref), char (copy), u961 (ref), TweenService (copy)
                    if plr.Character ~= char then
                        return;
                    end;

                    local Vignette = u961.Vignette;
                    u961.Parent = plr.PlayerGui;
                    TweenService:Create(Vignette, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        ImageTransparency = 0
                    }):Play();
                end);
                task.delay(1.05, function() -- Line: 6489
                    -- upvalues: FiveSeasonsFX (copy), char (copy), smartEmit (ref)
                    local v965 = FiveSeasonsFX.CharFX.TP:Clone();
                    v965.Parent = char.Torso;

                    for _, child in pairs(v965:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            smartEmit(child, child:GetAttribute("EmitCount"));
                        end;
                    end;

                    task.wait(0.5);
                    v965:Destroy();
                end);
                task.delay(1.983, function() -- Line: 6497
                    -- upvalues: u961 (ref), char (copy), plr (ref), cs (ref), u962 (ref), TweenService (copy), u963 (ref), FiveSeasonsFX (copy), workspace_Thrown (copy), u953 (ref), PrimaryPart (copy), BodyVelocity (copy), ray (ref), smartEmit (ref)
                    if u961 then
                        u961.Vignette.Visible = false;
                    end;

                    shared.sfx({
                        SoundId = "rbxassetid://18461821277",
                        Volume = 3,
                        Parent = char ~= plr.Character and char.Head or workspace
                    }):Play();

                    for _, v in pairs(cs:GetTagged("kjfs" .. char.Name)) do
                        v:Destroy();
                    end;

                    if u961 then
                        u962.Visible = true;
                        u962.ImageTransparency = 1;
                        u962.ImageColor3 = Color3.fromRGB(0, 0, 0);
                        TweenService:Create(u962, TweenInfo.new(0.005, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            ImageTransparency = 0
                        }):Play();
                        TweenService:Create(u962, TweenInfo.new(0.25, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                            ImageColor3 = Color3.fromRGB(255, 255, 255)
                        }):Play();
                        u963.Visible = true;
                        TweenService:Create(u963, TweenInfo.new(1.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                            ImageTransparency = 0
                        }):Play();
                    end;

                    task.wait(1.7);
                    local v966;

                    if u961 then
                        u962.Visible = false;
                        u963.Visible = false;
                        v966 = FiveSeasonsFX.GrayScale:Clone();
                        v966.Parent = game.Lighting;
                        TweenService:Create(v966, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            Brightness = 0,
                            Contrast = 0,
                            Saturation = 0
                        }):Play();
                    else
                        v966 = nil;
                    end;

                    local u967 = FiveSeasonsFX.FistsModelMirrored:Clone();
                    u967:SetPrimaryPartCFrame(char.HumanoidRootPart.CFrame);
                    task.delay(4.5, function() -- Line: 6535
                        -- upvalues: u967 (copy)
                        u967:Destroy();
                    end);

                    if plr.Character ~= char then
                        task.wait(1.45);
                    end;

                    u967.Parent = workspace_Thrown;
                    task.spawn(function() -- Line: 6542
                        -- upvalues: char (ref)
                        local HumanoidRootPart = char:FindFirstChild("HumanoidRootPart");

                        if not (HumanoidRootPart and workspace:GetAttribute("Raining")) then
                            return;
                        end;

                        local SkySplit = require(game.ReplicatedStorage.Resources.Weather.SkySplit);
                        SkySplit.Open("Circle", CFrame.new(HumanoidRootPart.Position), {
                            Scale = 1.3,
                            CloudPush = 580
                        });
                        SkySplit.SetRain(false, true);
                    end);
                    shared.sfx({
                        SoundId = "rbxassetid://18462018744",
                        RollOffMaxDistance = 5000,
                        Volume = 10,
                        Parent = u967.PrimaryPart,
                        RollOffMode = Enum.RollOffMode.LinearSquare
                    }):Play();
                    local Primary = u967.Primary;
                    task.delay(0.065, function() -- Line: 6562
                        -- upvalues: u967 (copy), TweenService (ref)
                        u967.Ring1.Start.Transparency = 0.6;
                        TweenService:Create(u967.Ring1.Start, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = u967.Ring1.End.Size
                        }):Play();
                        TweenService:Create(u967.Ring1.Start, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = u967.Ring1.End.CFrame
                        }):Play();
                        TweenService:Create(u967.Ring1.Start, TweenInfo.new(0.55, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                        task.wait(0.15);
                        u967.Ring2.Start.Transparency = 0.6;
                        TweenService:Create(u967.Ring2.Start, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = u967.Ring2.End.Size
                        }):Play();
                        TweenService:Create(u967.Ring2.Start, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            CFrame = u967.Ring2.End.CFrame
                        }):Play();
                        TweenService:Create(u967.Ring2.Start, TweenInfo.new(0.4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                    end);

                    for _, descendant in pairs(Primary:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            task.spawn(function() -- Line: 6576
                                -- upvalues: TweenService (ref), descendant (copy), plr (ref), char (ref)
                                TweenService:Create(descendant, TweenInfo.new(1.92, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                    TimeScale = 0.1
                                }):Play();
                                local _ = plr.Character == char;
                                task.wait(1.92);
                                descendant.TimeScale = 1;
                                descendant.Enabled = false;
                            end);
                        end;
                    end;

                    for _, descendant in pairs(u967.Fists:GetDescendants()) do
                        if descendant:IsA("MeshPart") or descendant:IsA("BasePart") then
                            task.spawn(function() -- Line: 6592
                                -- upvalues: TweenService (ref), descendant (copy), Primary (copy), plr (ref), char (ref)
                                local v968 = Random.new():NextNumber(1.92, 1.88);
                                TweenService:Create(descendant, TweenInfo.new(v968, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                    Position = descendant.Position + Primary.CFrame.LookVector * 28
                                }):Play();
                                local _ = plr.Character == char;
                                task.wait(v968);
                                TweenService:Create(descendant, TweenInfo.new(Random.new():NextNumber(0.23, 0.2), Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                    Position = descendant.Position + Primary.CFrame.LookVector * 800
                                }):Play();
                            end);
                        end;
                    end;

                    for _, descendant in pairs(u967.Fists:GetDescendants()) do
                        if descendant:IsA("MeshPart") and descendant.Name == "Main" then
                            local u969 = descendant:Clone();
                            u969.Parent = workspace_Thrown;
                            u969.Color = Color3.fromRGB(66, 4, 4);
                            local v970 = Random.new():NextNumber(0.45, 0.55);
                            local _ = plr.Character == char;
                            TweenService:Create(u969, TweenInfo.new(v970, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
                                Transparency = 1,
                                Size = descendant.Size * 1.085
                            }):Play();
                            task.delay(1, function() -- Line: 6619
                                -- upvalues: u969 (copy)
                                u969:Destroy();
                            end);
                        end;
                    end;

                    task.wait(1.92);

                    if v966 then
                        v966:Destroy();
                    end;

                    local v971, v972, v973;

                    if u961 then
                        v971 = FiveSeasonsFX.FistsCC.FSRed:Clone();
                        v971.Parent = game.Lighting;
                        v972 = FiveSeasonsFX.FistsCC.FSWhite:Clone();
                        v972.Parent = game.Lighting;
                        v973 = FiveSeasonsFX.FistsCC.FSBlack:Clone();
                        v973.Parent = game.Lighting;
                    else
                        v972 = nil;
                        v973 = nil;
                        v971 = nil;
                    end;

                    task.wait(0.008);

                    if u961 and plr.Character == char then
                        v972.Enabled = true;
                    end;

                    task.wait(0.02);

                    if u961 and plr.Character == char then
                        v972.Enabled = false;
                        v973.Enabled = true;
                    end;

                    task.wait(0.02);

                    if u961 then
                        v973.Enabled = false;
                        v971:Destroy();
                        v972:Destroy();
                        v973:Destroy();
                    end;

                    if u961 and plr.Character == char then
                        u961.White.Visible = true;
                        u961.White.ImageTransparency = 0;
                        TweenService:Create(u961.White, TweenInfo.new(0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            ImageTransparency = 1
                        }):Play();
                    end;

                    local u974 = nil;
                    local u975 = 1;
                    local u976;

                    if u961 then
                        shared.sfx({
                            SoundId = "rbxassetid://18462312002",
                            Volume = 7,
                            Parent = workspace
                        }):Play();
                        u976 = u961.ImpactFrames:GetChildren();
                        table.sort(u976, function(p977, p978) -- Line: 6678
                            local v979 = tonumber(p977.Name);
                            local v980 = tonumber(p978.Name);

                            if v979 and v980 then
                                return v979 < v980;
                            end;

                            return tostring(p977.Name) < tostring(p978.Name);
                        end);
                    else
                        u976 = {};

                        for i = 1, 40 do
                            table.insert(u976, i);
                            local _ = i;
                        end;
                    end;

                    if plr.Character == char then
                        shared.loop(function(p981) -- Line: 6695
                            -- upvalues: u976 (ref), u975 (ref), u953 (ref), u974 (ref)
                            local v982 = u976[u975];

                            if v982 then
                                if typeof(v982) == "Instance" then
                                    v982.Size = UDim2.new(1, 0, 1, 0);
                                    v982.Position = UDim2.new(0.5, 0, 0.5, 0);
                                end;
                            else
                                u953 = true;
                                p981();
                            end;

                            if u974 and typeof(u974) == "Instance" then
                                u974:Destroy();
                            end;

                            u974 = v982;
                            u975 = u975 + 1;
                        end, 26, true);
                        plr.CameraMinZoomDistance = 85;
                        TweenService:Create(plr, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                            CameraMinZoomDistance = 0.05
                        }):Play();
                        local u983 = tick();
                        local workspace_CurrentCamera = workspace.CurrentCamera;
                        local u984 = nil;
                        u984 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 6715
                            -- upvalues: u983 (copy), u984 (ref), workspace_CurrentCamera (copy), PrimaryPart (ref)
                            if tick() - u983 > 0.15 then
                                return u984:Disconnect();
                            end;

                            workspace_CurrentCamera.CFrame = CFrame.new(workspace_CurrentCamera.CFrame.Position, (PrimaryPart.CFrame * CFrame.new(0, -40, 0)).Position);
                        end);
                    else
                        task.wait(0.075);
                    end;

                    game:GetService("Debris"):AddItem(BodyVelocity, 2);
                    game:GetService("TweenService");
                    local v985, v986 = ray({
                        dir = Vector3.new(0, -1000, 0),
                        orig = PrimaryPart.Position
                    });
                    local v987;

                    if v985 then
                        v987 = v986 + Vector3.new(0, 0.2, 0);
                    else
                        v987 = (PrimaryPart.CFrame * CFrame.new(
                            0.0000524520874,
                            -106.229225,
                            -29.8572197,
                            0.906307757,
                            0,
                            -0.42261833,
                            0,
                            1,
                            0,
                            0.42261833,
                            0,
                            0.906307757
                        )).Position;
                    end;

                    local v988 = {};

                    for _, v in { "Live", "Thrown", "DestructibleMap" } do
                        local v989 = workspace:FindFirstChild(v);

                        if v989 then
                            table.insert(v988, v989);
                        end;
                    end;

                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                    RaycastParams_new_ret.FilterDescendantsInstances = v988;
                    local v990 = workspace:Raycast(PrimaryPart.Position, Vector3.new(0, -1000, 0), RaycastParams_new_ret);

                    if v990 then
                        v987 = v990.Position + Vector3.new(0, 0.2, 0);
                        local DestructibleMap = workspace:FindFirstChild("DestructibleMap");

                        if DestructibleMap then
                            local RaycastParams_new_ret2 = RaycastParams.new();
                            RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
                            RaycastParams_new_ret2.FilterDescendantsInstances = { DestructibleMap };
                            local v991 = workspace:Raycast(v990.Position + Vector3.new(0, 3, 0), Vector3.new(0, -3.5, 0), RaycastParams_new_ret2);

                            if v991 then
                                v987 = v991.Position + Vector3.new(0, 0.2, 0);
                            end;
                        end;
                    end;

                    local u992 = FiveSeasonsFX.FinalExplosion:Clone();
                    u992:ScaleTo(1.25);
                    u992.Parent = workspace.Thrown;
                    u992:PivotTo(CFrame.new(v987));
                    u992.Particles.Enabled.EnabledP.Enabled = true;
                    shared.sfx({
                        SoundId = "rbxassetid://18462330981",
                        Volume = 10,
                        RollOffMaxDistance = 2500,
                        Parent = u992.PrimaryPart,
                        RollOffMode = Enum.RollOffMode.LinearSquare
                    }):Play();
                    task.delay(10, function() -- Line: 6776
                        -- upvalues: u992 (copy)
                        u992.Particles.Enabled.EnabledP.Enabled = false;
                        task.wait(10);
                        u992:Destroy();
                    end);

                    for _, descendant in pairs(u992.Particles:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            task.spawn(function() -- Line: 6784
                                -- upvalues: descendant (copy)
                                local TimeScale = descendant.TimeScale;
                                descendant.TimeScale = 0.1;
                                task.wait(0.11);
                                descendant.TimeScale = TimeScale;
                            end);
                        end;
                    end;

                    local TweenService2 = game:GetService("TweenService");

                    if u961 then
                        local v993 = FiveSeasonsFX.ImpactFrameBlue:Clone();

                        if plr.Character == char then
                            v993.Parent = game.Lighting;
                            v993.Enabled = true;
                        end;

                        task.wait(0.03);
                        v993:Destroy();
                    end;

                    local function SmokeTween() -- Line: 6812
                        -- upvalues: FiveSeasonsFX (ref), TweenService2 (copy)
                        local v994 = Random.new():NextNumber(0.5, 2.75);
                        local v995 = FiveSeasonsFX.FinalExplosion.SmokeMesh:Clone();
                        local Scale = v995:GetScale();
                        v995:ScaleTo(Random.new():NextNumber(Scale - 0.2, Scale + 1));
                        local math_random_ret = math.random(0, 360);
                        local math_random_ret2 = math.random(0, 360);
                        local Vector3_new_ret = Vector3.new(math_random_ret, math_random_ret2, math.random(0, 360));
                        v995:SetPrimaryPartCFrame(CFrame.new(v995.PrimaryPart.Position) * CFrame.Angles(math.rad(Vector3_new_ret.x), math.rad(Vector3_new_ret.y), (math.rad(Vector3_new_ret.z))));
                        local End = v995.End;
                        local v996 = v995.Start:Clone();
                        v996.Transparency = 0;
                        v996.Name = "ClonedMesh";
                        v996.Transparency = 0.92;
                        v996.Parent = workspace.Thrown;
                        TweenService2:Create(v996, TweenInfo.new(v994, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                            Size = End.Size,
                            CFrame = End.CFrame
                        }):Play();
                        TweenService2:Create(v996, TweenInfo.new(v994, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            Transparency = 1
                        }):Play();
                        TweenService2:Create(v996, TweenInfo.new(v994 / 4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Color = Color3.fromRGB(149, 149, 149)
                        }):Play();
                        task.wait(3);
                        v996:Destroy();
                        v995:Destroy();
                    end;

                    local function WindRing() -- Line: 6849
                        -- upvalues: FiveSeasonsFX (ref), TweenService2 (copy)
                        task.spawn(function() -- Line: 6850
                            -- upvalues: FiveSeasonsFX (ref), TweenService2 (ref)
                            local v997 = Random.new():NextNumber(0.3, 1.75);
                            local v998 = FiveSeasonsFX.FinalExplosion.WindRing:Clone();
                            local Scale = v998:GetScale();
                            v998:ScaleTo(Random.new():NextNumber(Scale - 0.65, Scale + 0.65));
                            local math_random_ret = math.random(0, 360);
                            v998:SetPrimaryPartCFrame(v998.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(math_random_ret), 0));
                            local End = v998.End;
                            local v999 = v998.Start:Clone();
                            v999.Decal.Transparency = 0.85;
                            v999.Name = "ClonedMesh";
                            v999.Parent = workspace.Thrown;
                            TweenService2:Create(v999, TweenInfo.new(v997, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                Size = End.Size,
                                CFrame = End.CFrame
                            }):Play();
                            TweenService2:Create(v999.Mesh, TweenInfo.new(v997, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                                Scale = End.Mesh.Scale
                            }):Play();
                            TweenService2:Create(v999.Decal, TweenInfo.new(v997, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                                Transparency = 1
                            }):Play();
                            task.wait(v997);
                            v999:Destroy();
                            v998:Destroy();
                        end);
                    end;

                    task.spawn(function() -- Line: 6893
                        -- upvalues: SmokeTween (copy), FiveSeasonsFX (ref), TweenService2 (copy)
                        spawn(SmokeTween);
                        spawn(SmokeTween);
                        spawn(SmokeTween);
                        spawn(SmokeTween);
                        spawn(SmokeTween);

                        for i = 1, 5 do
                            task.spawn(function() -- Line: 6850
                                -- upvalues: FiveSeasonsFX (ref), TweenService2 (ref)
                                local v1000 = Random.new():NextNumber(0.3, 1.75);
                                local v1001 = FiveSeasonsFX.FinalExplosion.WindRing:Clone();
                                local Scale = v1001:GetScale();
                                v1001:ScaleTo(Random.new():NextNumber(Scale - 0.65, Scale + 0.65));
                                local math_random_ret = math.random(0, 360);
                                v1001:SetPrimaryPartCFrame(v1001.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(math_random_ret), 0));
                                local End = v1001.End;
                                local v1002 = v1001.Start:Clone();
                                v1002.Decal.Transparency = 0.85;
                                v1002.Name = "ClonedMesh";
                                v1002.Parent = workspace.Thrown;
                                TweenService2:Create(v1002, TweenInfo.new(v1000, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                    Size = End.Size,
                                    CFrame = End.CFrame
                                }):Play();
                                TweenService2:Create(v1002.Mesh, TweenInfo.new(v1000, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                                    Scale = End.Mesh.Scale
                                }):Play();
                                TweenService2:Create(v1002.Decal, TweenInfo.new(v1000, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                                    Transparency = 1
                                }):Play();
                                task.wait(v1000);
                                v1002:Destroy();
                                v1001:Destroy();
                            end);
                            task.wait(0.04);
                            local _ = i;
                        end;
                    end);
                end);

                return CONTINUE;
            end,

            FiveSeasonCamera = function(p1003, p1004, p1005, p1006) -- Line: 6910, Name: FiveSeasonCamera
                -- upvalues: ts (copy), CONTINUE (copy)
                local char = p1003.char;
                local _ = p1003.id;
                local bp = p1003.bp;
                local _ = char.PrimaryPart;
                local Folder = Instance.new("Folder");
                Folder.Name = "locatingtarg";
                Folder.Parent = char;
                game:GetService("Debris"):AddItem(Folder, 1);
                local Part = Instance.new("Part");
                Part.Transparency = 1;
                Part.CanCollide = false;
                Part.Size = Vector3.new(1, 1, 1);
                Part.CanTouch = false;
                Part.CanQuery = false;
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000);
                BodyVelocity.Velocity = Vector3.new(0, 0, 0);
                BodyVelocity.Parent = Part;
                Part.CFrame = workspace.CurrentCamera.CFrame;
                Part.CFrame = CFrame.lookAlong(Part.Position, Part.CFrame.LookVector * Vector3.new(1, 0, 1));
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u1007 = Destruction.RideOf(char);
                u1007 = u1007;
                local u1008;

                if u1007 then
                    u1008 = Destruction.RideFrame(u1007);
                else
                    u1008 = u1007;
                end;

                Part.Parent = u1008 and workspace or workspace.Thrown;
                local workspace_CurrentCamera = workspace.CurrentCamera;
                workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                local Vector3Value = Instance.new("Vector3Value");
                local u1009 = tick();
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 0;
                local NumberValue2 = Instance.new("NumberValue");
                NumberValue2.Value = 125;
                local NumberValue3 = Instance.new("NumberValue");
                NumberValue3.Value = 100;
                ts:Create(NumberValue3, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    Value = 0
                }):Play();
                ts:Create(NumberValue2, TweenInfo.new(10, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    Value = 0
                }):Play();
                ts:Create(NumberValue, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    Value = -90
                }):Play();
                ts:Create(workspace_CurrentCamera, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    FieldOfView = 40
                }):Play();
                local shared_loop_ret = shared.loop(function() -- Line: 6963
                    -- upvalues: u1009 (ref), workspace_CurrentCamera (copy), BodyVelocity (copy), char (copy), NumberValue2 (copy), NumberValue3 (copy)
                    local v1010 = tick() - u1009;
                    u1009 = tick();
                    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                    BodyVelocity.Velocity = BodyVelocity.Velocity:lerp(char.Humanoid.MoveDirection * NumberValue2.Value + Vector3.new(0, NumberValue3.Value, 0), 1 - 5e-7 ^ v1010);
                end, 90);
                local v1014 = game:GetService("RunService").RenderStepped:Connect(function(p1011) -- Line: 6973
                    -- upvalues: u1008 (ref), Destruction (copy), u1007 (copy), Part (copy), workspace_CurrentCamera (copy), NumberValue (copy)
                    local v1012 = u1008 and Destruction.RideFrame(u1007);

                    if v1012 then
                        local v1013 = v1012 * u1008:Inverse();
                        Part.CFrame = v1013 * Part.CFrame;
                        workspace_CurrentCamera.CFrame = v1013 * workspace_CurrentCamera.CFrame;
                        u1008 = v1012;
                    end;

                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(Part.CFrame * CFrame.Angles(math.rad(NumberValue.Value), 0, 0), 1 - 0.00005 ^ p1011);
                end);
                local u1015 = {};

                for _, descendant in pairs(char:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        u1015[descendant] = descendant.CastShadow;
                        descendant.CastShadow = false;
                    end;
                end;

                local v1016 = tick();

                repeat
                    task.wait();
                until tick() - v1016 > 5 or char:FindFirstChild("HurryUPFS");

                task.delay(0.75, function() -- Line: 6994
                    -- upvalues: u1015 (copy)
                    for i, v in pairs(u1015) do
                        i.CastShadow = v;
                    end;
                end);
                bp:Destroy();
                char:PivotTo(Part.CFrame);
                v1014:Disconnect();
                shared_loop_ret();
                Vector3Value:Destroy();
                NumberValue2:Destroy();
                BodyVelocity:Destroy();
                Part:Destroy();
                char:PivotTo(Part.CFrame);

                return CONTINUE;
            end,

            FiveSeasonStartup = function(p1017, p1018, p1019, p1020) -- Line: 7014, Name: FiveSeasonStartup
                -- upvalues: plr (copy), cs (copy), Shared (copy), cutscenes (copy), lerp (copy), ts (copy), smartEmit (copy), CONTINUE (copy)
                local char = p1017.char;
                local _ = p1017.id;
                local TweenService = game:GetService("TweenService");
                local FiveSeasonsFX = game:GetService("ReplicatedStorage").Resources.FiveSeasonsFX;
                local workspace_Thrown = workspace.Thrown;

                if char == plr.Character then
                    local shared_sfx_ret = shared.sfx({
                        SoundId = "rbxassetid://18460952794",
                        Volume = 0
                    });
                    cs:AddTag(shared_sfx_ret, "kjfs" .. char.Name);
                    shared_sfx_ret.Parent = workspace;
                    task.delay(0.9, function() -- Line: 7031
                        -- upvalues: char (copy), Shared (ref), cutscenes (ref), plr (ref), lerp (ref)
                        local Folder = Instance.new("Folder");
                        Folder.Name = "NoRotate";
                        Folder.Parent = char;
                        local u1021 = 0;
                        local u1022 = nil;
                        local u1023 = 0;
                        local u1024 = Shared.g_FSSU or require(cutscenes["Five Season Startup"]);

                        if not Shared.g_FSSU then
                            Shared.g_FSSU = u1024;
                        end;

                        local workspace_CurrentCamera = workspace.CurrentCamera;
                        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                        shared.SetCore(false, nil, true);
                        local Character = plr.Character;
                        local PrimaryPart = char.PrimaryPart;
                        local u1025 = tick();
                        local u1026 = nil;
                        local u1027 = nil;
                        local Destruction = require(game.ReplicatedStorage.Destruction);
                        u1022 = game:GetService("RunService").RenderStepped:Connect(function(p1028) -- Line: 7056
                            -- upvalues: u1021 (ref), u1026 (ref), Destruction (copy), PrimaryPart (copy), u1024 (copy), Character (copy), workspace_CurrentCamera (copy), u1023 (ref), u1025 (copy), lerp (ref), u1027 (ref), Folder (copy), u1022 (ref)
                            local v1029 = p1028 * 60;
                            u1021 = u1021 + v1029;
                            local math_ceil_ret = math.ceil(u1021);
                            local v1030 = tonumber(math_ceil_ret);

                            if v1030 >= 340 and not u1026 then
                                u1026 = Destruction.RideKeep(PrimaryPart.CFrame);
                            end;

                            local v1031 = u1024[v1030];

                            if Character.Parent and (v1031 and not Character:FindFirstChild("locatingtarg")) then
                                if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                                    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                                end;

                                u1023 = u1023 + v1029;

                                if v1031 and not u1026 then
                                    if tick() - u1025 > 1 then
                                        workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, v1031.fov, 1 - 9e-25 ^ p1028);
                                    else
                                        workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, v1031.fov, 1 - 9e-7 ^ p1028);
                                    end;
                                end;

                                if v1031 then
                                    local v1032 = (u1026 and Destruction.RideGet(u1026) or PrimaryPart.CFrame) * v1031.cframe;
                                    local v1033 = u1027 and (u1027.Position - v1032.Position).magnitude >= 10 and true or nil;
                                    u1027 = v1032;

                                    if v1033 then
                                        workspace_CurrentCamera.CFrame = v1032;

                                        return;
                                    end;

                                    if tick() - u1025 > 1 then
                                        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(v1032, 1 - 9e-25 ^ p1028);

                                        return;
                                    end;

                                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(v1032, 1 - 9e-7 ^ p1028);
                                end;
                            else
                                Folder:Destroy();
                                u1022:Disconnect();
                                shared.SetCore(true, nil, true);
                                workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                            end;
                        end);
                    end);
                    ts:Create(shared_sfx_ret, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        Volume = 2
                    }):Play();
                    shared_sfx_ret:Play();
                end;

                task.spawn(function() -- Line: 7124
                    -- upvalues: FiveSeasonsFX (copy), char (copy), smartEmit (ref)
                    local v1034 = FiveSeasonsFX.CharFX.HeatUp:Clone();
                    v1034.Parent = char.HumanoidRootPart;

                    for _, descendant in pairs(v1034:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    v1034.Wisps.Enabled = true;
                    task.wait(1);
                    v1034.Wisps.Enabled = false;
                end);
                task.delay(1.15, function() -- Line: 7134
                    -- upvalues: FiveSeasonsFX (copy), char (copy), workspace_Thrown (copy), smartEmit (ref), TweenService (copy)
                    task.spawn(function() -- Line: 7137
                        -- upvalues: FiveSeasonsFX (ref), char (ref), workspace_Thrown (ref), smartEmit (ref), TweenService (ref)
                        local u1035 = FiveSeasonsFX.JumpMeshes:Clone();
                        u1035:SetPrimaryPartCFrame(char.HumanoidRootPart.CFrame);
                        u1035.Parent = workspace_Thrown;
                        task.delay(0.075, function() -- Line: 7142
                            -- upvalues: u1035 (copy), smartEmit (ref)
                            for _, descendant in pairs(u1035.Lines:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant.Name);
                                end;
                            end;
                        end);
                        task.spawn(function() -- Line: 7146
                            -- upvalues: u1035 (copy), TweenService (ref)
                            local v1036 = u1035.Main:Clone();
                            local End = v1036.End;
                            local v1037 = v1036.Start:Clone();
                            v1037.Transparency = 0.95;
                            v1037.Name = "ClonedMesh";
                            v1037.Parent = u1035.CurrentTweens;
                            TweenService:Create(v1037, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                CFrame = End.CFrame
                            }):Play();
                            TweenService:Create(v1037, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = End.Size
                            }):Play();
                            task.wait(0.75);
                            v1037:Destroy();
                        end);
                        task.spawn(function() -- Line: 7167
                            -- upvalues: u1035 (copy), TweenService (ref)
                            local v1038 = u1035.Wind3:Clone();
                            local End = v1038.End;
                            local v1039 = v1038.Start:Clone();
                            v1039.Transparency = 0.75;
                            v1039.Name = "ClonedMesh";
                            v1039.Parent = u1035.CurrentTweens;
                            TweenService:Create(v1039, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                CFrame = End.CFrame,
                                Size = End.Size
                            }):Play();
                            TweenService:Create(v1039, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                            task.wait(0.8);
                            v1039:Destroy();
                        end);
                        task.spawn(function() -- Line: 7187
                            -- upvalues: u1035 (copy), TweenService (ref)
                            local v1040 = u1035.Wind2:Clone();
                            local End = v1040.End;
                            local v1041 = v1040.Start:Clone();
                            v1041.Transparency = 0.8;
                            v1041.Name = "ClonedMesh";
                            v1041.Parent = u1035.CurrentTweens;
                            TweenService:Create(v1041, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                                CFrame = End.CFrame
                            }):Play();
                            TweenService:Create(v1041, TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                Transparency = 1,
                                Size = End.Size
                            }):Play();
                            task.wait(0.55);
                            v1041:Destroy();
                        end);

                        local function WindFX2() -- Line: 7208
                            -- upvalues: u1035 (copy), TweenService (ref)
                            task.spawn(function() -- Line: 7209
                                -- upvalues: u1035 (ref), TweenService (ref)
                                local v1042 = u1035.WindDecal2:Clone();
                                v1042:ScaleTo(Random.new():NextNumber(0.95, 2.35));
                                local v1043 = Random.new():NextNumber(1, 2.75);
                                local math_random_ret = math.random(0, 360);
                                v1042:SetPrimaryPartCFrame(v1042.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(math_random_ret), 0));
                                v1042.End.CFrame = v1042.End.CFrame * CFrame.Angles(0, math.rad(math_random_ret), 0);
                                local End = v1042.End;
                                local v1044 = v1042.Start:Clone();
                                v1044.Decal.Transparency = Random.new():NextNumber(0.8, 0.93);
                                v1044.Name = "ClonedMesh";
                                v1044.Parent = u1035.CurrentTweens;
                                TweenService:Create(v1044, TweenInfo.new(v1043, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                    Size = End.Size,
                                    CFrame = End.CFrame
                                }):Play();
                                TweenService:Create(v1044.Mesh, TweenInfo.new(v1043, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                                    Scale = End.Mesh.Scale
                                }):Play();
                                TweenService:Create(v1044.Decal, TweenInfo.new(v1043, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Transparency = 1
                                }):Play();
                                task.wait(4);
                                v1044:Destroy();
                            end);
                        end;

                        for i = 1, 5 do
                            spawn(WindFX2);
                            task.wait(0.035);
                            local _ = i;
                        end;

                        task.wait(5);
                        u1035:Destroy();
                    end);
                    local v1045 = FiveSeasonsFX.JumpFX:Clone();
                    v1045:SetPrimaryPartCFrame(char.HumanoidRootPart.CFrame);
                    v1045.Parent = workspace_Thrown;

                    for _, descendant in pairs(v1045.JumpFX:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    v1045.JumpFX.EnabledP.Enabled = true;
                    local Highlight = Instance.new("Highlight");
                    Highlight.FillColor = Color3.fromRGB(255, 66, 28);
                    Highlight.OutlineColor = Color3.fromRGB(255, 44, 2);
                    Highlight.FillTransparency = 0.5;
                    Highlight.OutlineTransparency = 0.6;
                    Highlight.DepthMode = "Occluded";
                    Highlight.Parent = char;
                    TweenService:Create(Highlight, TweenInfo.new(0.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
                        FillTransparency = 1,
                        OutlineTransparency = 1
                    }):Play();
                    local v1046 = FiveSeasonsFX.CharFX.BeamFX:Clone();
                    v1046.Parent = char.Torso;

                    for _, descendant in pairs(v1046.Beams:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            descendant.Enabled = true;
                            descendant.TextureLength = descendant.TextureLength + Random.new():NextNumber(0.25, -0.25);
                        end;
                    end;

                    task.wait(1.275);
                    TweenService:Create(v1046, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        Position = Vector3.new(0, 0, 1)
                    }):Play();

                    for _, descendant in pairs(v1046.Beams:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            TweenService:Create(descendant, TweenInfo.new(0.9, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
                                Brightness = 0,
                                Width0 = 0,
                                Width1 = 0,
                                CurveSize1 = 0,
                                CurveSize0 = 0,
                                TextureSpeed = descendant.TextureSpeed / 3
                            }):Play();
                            TweenService:Create(descendant, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                Brightness = 0
                            }):Play();
                        end;
                    end;

                    for _, descendant in pairs(v1046:GetDescendants()) do
                        if descendant:IsA("Attachment") and descendant.Name == "tipat2" then
                            TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                Position = Vector3.new(0, 0, -1.5)
                            }):Play();
                        end;
                    end;

                    task.wait(0.5);
                    v1045.JumpFX.EnabledP.Enabled = false;
                    task.wait(4);
                    v1046:Destroy();
                    v1045:Destroy();
                    Highlight:Destroy();
                end);
                local u1047, u1048;

                if char == plr.Character then
                    u1047 = FiveSeasonsFX.FXUi:Clone();
                    u1048 = u1047.Vignette;
                else
                    u1047 = nil;
                    u1048 = nil;
                end;

                local u1049 = FiveSeasonsFX.HandFire:Clone();
                task.delay(1.95, function() -- Line: 7305
                    -- upvalues: plr (ref), char (copy), u1047 (ref), TweenService (copy), u1048 (ref), u1049 (copy), workspace_Thrown (copy)
                    if plr.Character == char then
                        u1047.Parent = plr.PlayerGui;
                        TweenService:Create(u1048, TweenInfo.new(1.65, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            ImageTransparency = 0
                        }):Play();
                    end;

                    u1049:SetPrimaryPartCFrame(char["Left Arm"].CFrame);
                    u1049.Parent = workspace_Thrown;
                    u1049.ArmWeld.Part0 = char["Left Arm"];
                    u1049.ArmWeld.Part1 = u1049.Primary;
                end);
                local u1050 = FiveSeasonsFX.ShadowDecal:Clone();
                local u1051 = FiveSeasonsFX.ShadowDecal2:Clone();
                u1050.Face = "Bottom";
                u1051.Face = "Bottom";
                task.delay(3.25, function() -- Line: 7323
                    -- upvalues: FiveSeasonsFX (copy), char (copy), smartEmit (ref), u1050 (copy), u1051 (copy), TweenService (copy)
                    local v1052 = FiveSeasonsFX.CharFX.WindupGlow:Clone();
                    v1052.Parent = char["Left Arm"];

                    for _, descendant in pairs(v1052:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    u1050.Parent = char["Left Arm"];
                    u1051.Parent = char["Left Arm"];
                    TweenService:Create(u1051, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                        Transparency = 0.7
                    }):Play();
                    task.wait(0.2);
                    TweenService:Create(u1050, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                        Transparency = 0.75
                    }):Play();
                    task.wait(8);
                    u1050:Destroy();
                    u1051:Destroy();
                    v1052:Destroy();
                end);
                task.delay(3.545, function() -- Line: 7344
                    -- upvalues: u1049 (copy), smartEmit (ref)
                    for _, child in pairs(u1049.FX:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = false;
                        end;
                    end;

                    for _, child in pairs(u1049.Emit:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            smartEmit(child, child:GetAttribute("EmitCount"));
                        end;
                    end;

                    task.wait(1);
                    u1049:Destroy();
                end);
                local u1053 = FiveSeasonsFX.CharFX.ArmFX:Clone();
                local u1054 = FiveSeasonsFX.CharFX.ArmBurst:Clone();
                task.delay(4.3, function() -- Line: 7354
                    -- upvalues: u1053 (copy), char (copy), u1054 (copy), smartEmit (ref), plr (ref), FiveSeasonsFX (copy), TweenService (copy), u1051 (copy), u1050 (copy)
                    u1053.Parent = char["Left Arm"];
                    u1054.Parent = char["Left Arm"];

                    for _, descendant in pairs(u1054:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    if plr.Character == char then
                        local v1055 = FiveSeasonsFX.FSRed:Clone();
                        v1055.Parent = game.Lighting;
                        local v1056 = FiveSeasonsFX.FSWhite:Clone();
                        v1056.Parent = game.Lighting;
                        local v1057 = FiveSeasonsFX.FSBlack:Clone();
                        v1057.Parent = game.Lighting;
                        v1055.Enabled = true;
                        task.wait(0.035);
                        v1055.Enabled = false;
                        v1056.Enabled = true;
                        task.wait(0.035);
                        v1056.Enabled = false;
                        v1057.Enabled = true;
                        task.wait(0.035);
                        v1057.Enabled = false;
                        v1055:Destroy();
                        v1056:Destroy();
                        v1057:Destroy();
                    end;

                    TweenService:Create(u1051, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        Transparency = 1
                    }):Play();
                    TweenService:Create(u1050, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                        Transparency = 1
                    }):Play();
                    task.wait(6);
                    u1053:Destroy();
                end);
                task.delay(5.7, function() -- Line: 7394
                    -- upvalues: u1053 (copy)
                    for _, descendant in pairs(u1053:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end);
                task.delay(5.92, function() -- Line: 7398
                    -- upvalues: FiveSeasonsFX (copy), char (copy), smartEmit (ref)
                    local v1058 = FiveSeasonsFX.CharFX.WindupSpark:Clone();
                    v1058.Parent = char["Left Arm"];

                    for i = 1, 8 do
                        smartEmit(v1058.WindupSpark, 5);
                        task.wait(0.035);
                        local _ = i;
                    end;

                    task.wait(1);
                    v1058:Destroy();
                end);
                local u1059 = FiveSeasonsFX.CharFX.ArmEnabled:Clone();
                task.delay(6.42, function() -- Line: 7411
                    -- upvalues: u1059 (copy), char (copy), FiveSeasonsFX (copy), smartEmit (ref), u1054 (copy), plr (ref), u1047 (ref), TweenService (copy)
                    u1059.Parent = char["Left Arm"];
                    local v1060 = FiveSeasonsFX.CharFX.EyeEmit:Clone();
                    v1060.Parent = char.Head;

                    for _, descendant in pairs(v1060:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    u1054.Parent = char["Left Arm"];

                    for _, descendant in pairs(u1054:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    if plr.Character == char then
                        local v1061 = FiveSeasonsFX.FSRed:Clone();
                        v1061.Parent = game.Lighting;
                        local v1062 = FiveSeasonsFX.FSWhite:Clone();
                        v1062.Parent = game.Lighting;
                        local v1063 = FiveSeasonsFX.FSBlack:Clone();
                        v1063.Parent = game.Lighting;
                        u1047.Vignette.Visible = false;

                        for _, child in pairs(plr.PlayerGui:GetChildren()) do
                            if child.Name == "FXUi" and child ~= u1047 then
                                child:Destroy();
                            end;
                        end;

                        v1061.Enabled = true;
                        task.wait(0.035);
                        v1061.Enabled = false;
                        v1062.Enabled = true;
                        task.wait(0.035);
                        v1062.Enabled = false;
                        v1063.Enabled = true;
                        task.wait(0.035);
                        v1063.Enabled = false;
                        v1061:Destroy();
                        v1062:Destroy();
                        v1063:Destroy();
                    end;

                    local Highlight = Instance.new("Highlight");
                    Highlight.FillColor = Color3.fromRGB(0, 0, 0);
                    Highlight.OutlineColor = Color3.fromRGB(167, 0, 0);
                    Highlight.FillTransparency = 0;
                    Highlight.OutlineTransparency = 0;
                    Highlight.DepthMode = "Occluded";
                    Highlight.Parent = char;
                    TweenService:Create(Highlight, TweenInfo.new(0.65, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
                        FillTransparency = 1,
                        OutlineTransparency = 1
                    }):Play();
                    local v1064 = FiveSeasonsFX.FinalCC:Clone();

                    if plr.Character == char then
                        v1064.Parent = game.Lighting;
                        TweenService:Create(v1064, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            Brightness = 0,
                            Contrast = 0,
                            TintColor = Color3.fromRGB(255, 255, 255)
                        }):Play();
                    end;

                    task.wait(4);
                    local v1065 = u1047 and u1047:FindFirstChild("Vignette");

                    if v1065 then
                        v1065.Visible = false;
                    end;

                    u1054:Destroy();
                    u1059:Destroy();
                    v1064:Destroy();
                    v1060:Destroy();
                    Highlight:Destroy();
                end);
                task.delay(8.25, function() -- Line: 7487
                    -- upvalues: u1047 (ref), plr (ref), char (copy), u1059 (copy)
                    if u1047 and plr.Character ~= char then
                        u1047:Destroy();
                    end;

                    u1059:Destroy();
                end);

                return CONTINUE;
            end,

            FireAwk = function(p1066, p1067, p1068, p1069) -- Line: 7498, Name: FireAwk
                -- upvalues: cs (copy), plr (copy), incam (copy), Shared (copy), smartEmit (copy), ts (copy), CONTINUE (copy)
                local Character = p1066.Character;
                local u1070 = Character["#KATANAWEAPON"];
                local u1071 = Character["Left Arm"];
                local u1072 = game.ReplicatedStorage.Resources.AtomicFX:Clone();
                local u1073 = {};

                for _, v in pairs(cs:GetTagged("fireawk" .. Character.Name)) do
                    if v:IsDescendantOf(Character) then
                        v:Destroy();
                    end;
                end;

                local function tinsert(p1074) -- Line: 7511
                    -- upvalues: cs (ref), Character (copy), u1073 (copy)
                    cs:AddTag(p1074, "fireawk" .. Character.Name);
                    table.insert(u1073, p1074);
                end;

                task.delay(20, function() -- Line: 7516
                    -- upvalues: u1073 (copy)
                    for _, v in pairs(u1073) do
                        v:Destroy();
                    end;
                end);
                local v1075 = u1072.preload:Clone();
                v1075:SetPrimaryPartCFrame(Character.PrimaryPart.CFrame);
                v1075.Parent = workspace.Thrown;
                table.insert(u1073, v1075);
                shared.sfx({
                    SoundId = "rbxassetid://15392171292",
                    Volume = 2.5,
                    Parent = Character.PrimaryPart
                }):Play();

                local function looking() -- Line: 7533
                    -- upvalues: plr (ref), incam (ref), Character (copy)
                    return plr.Character and (plr.Character.PrimaryPart and (incam(Character.PrimaryPart.Position) and (Character.PrimaryPart.Position - plr.Character.PrimaryPart.Position).magnitude <= 130)) and true or plr.Character == Character;
                end;

                local function camshake(p1076, p1077) -- Line: 7537
                    -- upvalues: plr (ref), incam (ref), Character (copy), Shared (ref)
                    if not (plr.Character and (plr.Character.PrimaryPart and (incam(Character.PrimaryPart.Position) and (Character.PrimaryPart.Position - plr.Character.PrimaryPart.Position).magnitude <= 130))) and plr.Character ~= Character and plr.Character ~= Character then
                        return;
                    end;

                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = p1076,
                        Last = p1077
                    });
                end;

                local v1078 = u1072.particles[12]:Clone();
                cs:AddTag(v1078, "fireawk" .. Character.Name);
                table.insert(u1073, v1078);
                v1078.Parent = u1071;

                for _, child in pairs(u1072.particleswephold:GetChildren()) do
                    local v1079 = child:Clone();
                    cs:AddTag(v1079, "fireawk" .. Character.Name);
                    table.insert(u1073, v1079);
                    v1079.Parent = u1070.WeaponHold;
                end;

                for _, child in pairs(u1072.particlesroot:GetChildren()) do
                    local v1080 = child:Clone();
                    cs:AddTag(v1080, "fireawk" .. Character.Name);
                    table.insert(u1073, v1080);
                    v1080.Parent = Character.PrimaryPart;
                end;

                local u1081 = nil;
                task.spawn(function() -- Line: 7572
                    -- upvalues: u1081 (ref), u1072 (copy), cs (ref), Character (copy), u1073 (copy), u1071 (copy)
                    u1081 = u1072.particles.ArmFlame:Clone();
                    local v1082 = u1081;
                    cs:AddTag(v1082, "fireawk" .. Character.Name);
                    table.insert(u1073, v1082);
                    u1081.Parent = u1071;

                    for _, descendant in pairs(u1081:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;
                end);
                task.delay(0.95, function() -- Line: 7582
                    -- upvalues: u1070 (copy), smartEmit (ref)
                    for _, descendant in pairs(u1070.WeaponHold.Shine:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant.Name);
                        end;
                    end;
                end);
                task.delay(1.13, function() -- Line: 7587
                    -- upvalues: u1070 (copy)
                    for _, child in pairs(u1070["Cube.001"]:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = true;
                        end;
                    end;
                end);
                task.delay(1.28, function() -- Line: 7591
                    -- upvalues: u1081 (ref)
                    for _, descendant in pairs(u1081:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end);
                task.delay(1.4, function() -- Line: 7596
                    -- upvalues: u1070 (copy), smartEmit (ref), plr (ref), incam (ref), Character (copy), Shared (ref)
                    for _, descendant in pairs(u1070.WeaponHold.BurstEnabled:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;

                    for _, descendant in pairs(u1070.WeaponHold.BurstEmit:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant.Name);
                        end;
                    end;

                    if not (plr.Character and (plr.Character.PrimaryPart and (incam(Character.PrimaryPart.Position) and (Character.PrimaryPart.Position - plr.Character.PrimaryPart.Position).magnitude <= 130))) and plr.Character ~= Character and plr.Character ~= Character then
                        return;
                    end;

                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 2.5,
                        Last = nil
                    });
                end);
                task.delay(2.1, function() -- Line: 7613
                    -- upvalues: u1072 (copy), cs (ref), Character (copy), u1073 (copy), Shared (ref), ts (ref)
                    local function WindFX() -- Line: 7614
                        -- upvalues: u1072 (ref), cs (ref), Character (ref), u1073 (ref), Shared (ref), ts (ref)
                        task.spawn(function() -- Line: 7615
                            -- upvalues: u1072 (ref), cs (ref), Character (ref), u1073 (ref), Shared (ref), ts (ref)
                            local v1083 = Random.new():NextNumber(0.38, 0.6216216216216215);
                            local v1084 = u1072.WhiteWind:Clone();
                            cs:AddTag(v1084, "fireawk" .. Character.Name);
                            table.insert(u1073, v1084);
                            v1084:ScaleTo(Random.new():NextNumber(0.75, 1.35));
                            local math_random_ret = math.random(0, 360);
                            v1084:SetPrimaryPartCFrame(Character.PrimaryPart.CFrame * CFrame.new(
                                0,
                                -6.32806969,
                                0,
                                1.00000048,
                                2.98155649e-19,
                                -2.06632123e-7,
                                2.98155649e-19,
                                1,
                                -5.42101474e-20,
                                -3.17865272e-8,
                                -5.42101215e-20,
                                1
                            ));
                            v1084:SetPrimaryPartCFrame(v1084.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(math_random_ret), 0));
                            local End = v1084.End;
                            local v1085 = v1084.Start:Clone();
                            cs:AddTag(v1085, "fireawk" .. Character.Name);
                            table.insert(u1073, v1085);
                            v1085.Name = "ClonedMesh";
                            v1085.Parent = workspace.Thrown;
                            Shared.RideTween(v1085, TweenInfo.new(v1083, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = End.Size,
                                CFrame = End.CFrame
                            }, Character.PrimaryPart);
                            local v1086 = Random.new():NextNumber(0.95, 0.8);
                            ts:Create(v1085, TweenInfo.new(0.16, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                Transparency = v1086
                            }):Play();
                            task.wait(0.16);
                            ts:Create(v1085, TweenInfo.new(v1083 - 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                Transparency = 1
                            }):Play();
                            task.wait(v1083);
                            v1085:Destroy();
                        end);
                    end;

                    local function WindRingFX() -- Line: 7654
                        -- upvalues: u1072 (ref), cs (ref), Character (ref), u1073 (ref), Shared (ref), ts (ref)
                        task.spawn(function() -- Line: 7655
                            -- upvalues: u1072 (ref), cs (ref), Character (ref), u1073 (ref), Shared (ref), ts (ref)
                            local v1087 = Random.new():NextNumber(0.7037037037037036, 0.9199999999999999);
                            local v1088 = u1072.ChargeWind:Clone();
                            cs:AddTag(v1088, "fireawk" .. Character.Name);
                            table.insert(u1073, v1088);
                            v1088:ScaleTo(Random.new():NextNumber(0.7, 1.4));
                            local math_random_ret = math.random(0, 360);
                            v1088:SetPrimaryPartCFrame(Character.PrimaryPart.CFrame * CFrame.new(
                                0,
                                -4.78540802,
                                0,
                                -0.999848187,
                                2.98155649e-19,
                                0.0174529105,
                                -2.97164118e-19,
                                1,
                                5.94055137e-20,
                                -0.0174526647,
                                -5.42101215e-20,
                                -0.99984771
                            ));
                            v1088:SetPrimaryPartCFrame(v1088.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(math_random_ret), 0));
                            local End = v1088.End;
                            local v1089 = v1088.Start:Clone();
                            cs:AddTag(v1089, "fireawk" .. Character.Name);
                            table.insert(u1073, v1089);
                            v1089.Name = "ClonedMesh";
                            v1089.Parent = workspace.Thrown;
                            Shared.RideTween(v1089, TweenInfo.new(v1087, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = End.Size,
                                CFrame = End.CFrame
                            }, Character.PrimaryPart);
                            ts:Create(v1089.Mesh, TweenInfo.new(v1087, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Scale = End.Mesh.Scale
                            }):Play();
                            local v1090 = Random.new():NextNumber(0.98, 0.88);
                            ts:Create(v1089.Decal, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                Transparency = v1090
                            }):Play();
                            task.wait(0.2);
                            ts:Create(v1089.Decal, TweenInfo.new(v1087 - 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                Transparency = 1
                            }):Play();
                            task.wait(v1087);
                            v1089:Destroy();
                        end);
                    end;

                    task.spawn(function() -- Line: 7699
                        -- upvalues: WindFX (copy)
                        for i = 1, 13 do
                            spawn(WindFX);
                            task.wait(0.06);
                            local _ = i;
                        end;
                    end);

                    for i = 1, 7 do
                        spawn(WindRingFX);
                        task.wait(0.14);
                        local _ = i;
                    end;
                end);
                task.delay(2.05, function() -- Line: 7712
                    -- upvalues: u1070 (copy)
                    shared.sfx({
                        SoundId = "rbxassetid://15392801101",
                        Volume = 10,
                        Parent = u1070.WeaponHold
                    }):Play();
                end);
                task.delay(3.25, function() -- Line: 7720
                    -- upvalues: plr (ref), incam (ref), Character (copy), Shared (ref), u1070 (copy), smartEmit (ref), u1072 (copy), cs (ref), u1073 (copy), ts (ref)
                    if plr.Character and (plr.Character.PrimaryPart and (incam(Character.PrimaryPart.Position) and (Character.PrimaryPart.Position - plr.Character.PrimaryPart.Position).magnitude <= 130)) and true or plr.Character == Character or plr.Character == Character then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = 7.5,
                            Last = nil
                        });
                    end;

                    for _, descendant in pairs(u1070.WeaponHold.StrongFlame:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;

                    for _, descendant in pairs(Character.HumanoidRootPart.RootFlame:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;

                    for _, descendant in pairs(Character.HumanoidRootPart.RootBurstEmit:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            if descendant.Name == "4" or descendant.Name == "6" then
                                shared.resizeparticle(descendant, 3, "Transparency");
                            end;

                            smartEmit(descendant, descendant.Name);
                        end;
                    end;

                    for _, descendant in pairs(u1070.WeaponHold.BurstEmit:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") and tonumber(descendant.Name) > 1 then
                            smartEmit(descendant, descendant.Name);
                        end;
                    end;

                    task.spawn(function() -- Line: 7735
                        -- upvalues: u1072 (ref), cs (ref), Character (ref), u1073 (ref), Shared (ref), ts (ref)
                        local v1091 = u1072.WindRing:Clone();
                        cs:AddTag(v1091, "fireawk" .. Character.Name);
                        table.insert(u1073, v1091);
                        local math_random_ret = math.random(0, 360);
                        v1091:SetPrimaryPartCFrame(Character.PrimaryPart.CFrame * CFrame.new(
                            0,
                            -4.32420731,
                            0,
                            -0.999848187,
                            2.98155649e-19,
                            0.0174529105,
                            -2.97164118e-19,
                            1,
                            5.94055137e-20,
                            -0.0174526647,
                            -5.42101215e-20,
                            -0.99984771
                        ));
                        v1091:SetPrimaryPartCFrame(v1091.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(math_random_ret), 0));
                        local End = v1091.End;
                        local v1092 = v1091.Start:Clone();
                        cs:AddTag(v1092, "fireawk" .. Character.Name);
                        table.insert(u1073, v1092);
                        v1092.Decal.Transparency = 0.9;
                        v1092.Name = "ClonedMesh";
                        v1092.Parent = workspace.Thrown;
                        Shared.RideTween(v1092, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = End.Size,
                            CFrame = End.CFrame
                        }, Character.PrimaryPart);
                        ts:Create(v1092.Mesh, TweenInfo.new(2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Scale = End.Mesh.Scale
                        }):Play();
                        ts:Create(v1092.Decal, TweenInfo.new(2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                        task.wait(2);
                        v1092:Destroy();
                    end);
                end);
                task.delay(5.91, function() -- Line: 7773
                    -- upvalues: Character (copy), smartEmit (ref)
                    for _, descendant in pairs(Character.HumanoidRootPart.Slash1:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant.Name);
                        end;
                    end;
                end);
                task.delay(4.63, function() -- Line: 7777
                    -- upvalues: Character (copy), ts (ref)
                    for i = 1, 2 do
                        local shared_sfx_ret = shared.sfx({
                            SoundId = "rbxassetid://15392171081",
                            Volume = 10,
                            CFrame = Character.PrimaryPart.CFrame
                        });
                        shared_sfx_ret:Play();
                        task.delay(4, function() -- Line: 7785
                            -- upvalues: ts (ref), shared_sfx_ret (copy)
                            ts:Create(shared_sfx_ret, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Volume = 0
                            }):Play();
                        end);
                        local _ = i;
                    end;
                end);
                task.delay(6.13, function() -- Line: 7794
                    -- upvalues: plr (ref), incam (ref), Character (copy), Shared (ref), u1070 (copy), u1072 (copy), cs (ref), u1073 (copy), smartEmit (ref), ts (ref)
                    if plr.Character and (plr.Character.PrimaryPart and (incam(Character.PrimaryPart.Position) and (Character.PrimaryPart.Position - plr.Character.PrimaryPart.Position).magnitude <= 130)) and true or plr.Character == Character or plr.Character == Character then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = 12.5,
                            Last = 1
                        });
                    end;

                    for _, descendant in pairs(u1070.WeaponHold.StrongFlame:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    for _, descendant in pairs(Character.HumanoidRootPart.RootFlame:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    u1072.PrimaryPart = u1072.MainEffect;
                    u1072:SetPrimaryPartCFrame(Character.PrimaryPart.CFrame * CFrame.new(
                        0,
                        0,
                        0,
                        1.00000048,
                        -8.74228192e-8,
                        1.19209304e-7,
                        -8.74227766e-8,
                        -1,
                        5.42101215e-20,
                        -1.19209304e-7,
                        1.04216621e-14,
                        -1
                    ));
                    u1072:SetPrimaryPartCFrame(u1072.PrimaryPart.CFrame + Vector3.new(0, 2, 0));
                    u1072:ScaleTo(1.5);
                    local u1093 = u1072.MainEffect:Clone();
                    cs:AddTag(u1093, "fireawk" .. Character.Name);
                    table.insert(u1073, u1093);
                    u1093.Parent = workspace.Thrown;
                    task.delay(12, function() -- Line: 7806
                        -- upvalues: u1093 (copy)
                        u1093:Destroy();
                    end);

                    for _, descendant in pairs(u1093:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant.Name);
                        end;
                    end;

                    task.spawn(function() -- Line: 7813
                        -- upvalues: plr (ref), incam (ref), Character (ref), u1072 (ref), cs (ref), u1073 (ref), ts (ref)
                        if not (plr.Character and (plr.Character.PrimaryPart and (incam(Character.PrimaryPart.Position) and (Character.PrimaryPart.Position - plr.Character.PrimaryPart.Position).magnitude <= 130))) and plr.Character ~= Character then
                            return;
                        end;

                        local v1094 = {};

                        for _, child in pairs(u1072.lighting:GetChildren()) do
                            local v1095 = child:Clone();
                            v1095.Parent = game.Lighting;
                            cs:AddTag(v1095, "fireawk" .. Character.Name);
                            table.insert(u1073, v1095);
                            v1094[v1095.Name] = v1095;
                        end;

                        v1094.ImpactFrameBlack.Enabled = true;
                        task.wait(0.035);
                        v1094.ImpactFrameBlack.Enabled = false;
                        v1094.ImpactFrameWhite.Enabled = true;
                        task.wait(0.035);
                        v1094.ImpactFrameWhite.Enabled = false;
                        local v1096 = v1094.SBGSlash:Clone();
                        v1096.Name = "a";
                        v1096.Enabled = true;
                        v1096.Parent = game.Lighting;
                        ts:Create(v1096, TweenInfo.new(3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                            Brightness = 0,
                            Contrast = 0,
                            Saturation = 0,
                            TintColor = Color3.fromRGB(255, 255, 255)
                        }):Play();
                        task.wait(3.2);
                        v1096:Destroy();
                    end);
                    task.spawn(function() -- Line: 7843
                        -- upvalues: u1072 (ref), cs (ref), Character (ref), u1073 (ref), smartEmit (ref), ts (ref)
                        local v1097 = u1072.Wisps:Clone();
                        cs:AddTag(v1097, "fireawk" .. Character.Name);
                        table.insert(u1073, v1097);
                        v1097.CFrame = Character.PrimaryPart.CFrame * CFrame.new(
                            0,
                            0,
                            -0.0000305175781,
                            1.00000048,
                            2.98155649e-19,
                            -2.06632123e-7,
                            2.98155649e-19,
                            1,
                            -5.42101474e-20,
                            -3.17865272e-8,
                            -5.42101215e-20,
                            1
                        );
                        v1097.Parent = workspace.Thrown;

                        for _, descendant in pairs(v1097:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant.Name);
                            end;
                        end;

                        ts:Create(v1097, TweenInfo.new(4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Orientation = Vector3.new(0, -175, 0)
                        }):Play();
                        task.wait(5);
                        v1097:Destroy();
                    end);
                    task.spawn(function() -- Line: 7858
                        -- upvalues: u1072 (ref), cs (ref), Character (ref), u1073 (ref), Shared (ref), ts (ref)
                        local v1098 = u1072.SlashRing:Clone();
                        cs:AddTag(v1098, "fireawk" .. Character.Name);
                        table.insert(u1073, v1098);
                        v1098:SetPrimaryPartCFrame(Character.PrimaryPart.CFrame * CFrame.new(
                            -3.47370911,
                            0,
                            -32.9414902,
                            -0.17364876,
                            2.98155649e-19,
                            -0.984809875,
                            -1.05160932e-19,
                            1,
                            -2.84212951e-19,
                            0.984809399,
                            -5.42101215e-20,
                            -0.173648432
                        ));
                        local math_random_ret = math.random(0, 360);
                        v1098:SetPrimaryPartCFrame(v1098.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(math_random_ret), 0));
                        local End = v1098.End;
                        local v1099 = v1098.Start:Clone();
                        cs:AddTag(v1099, "fireawk" .. Character.Name);
                        table.insert(u1073, v1099);
                        v1099.Decal.Transparency = 0.9;
                        v1099.Name = "ClonedMesh";
                        v1099.Parent = workspace.Thrown;
                        Shared.RideTween(v1099, TweenInfo.new(1.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = End.Size,
                            CFrame = End.CFrame
                        }, Character.PrimaryPart);
                        ts:Create(v1099.Mesh, TweenInfo.new(1.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Scale = End.Mesh.Scale
                        }):Play();
                        ts:Create(v1099.Decal, TweenInfo.new(1.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                        task.wait(1.35);
                        v1099:Destroy();
                    end);
                    task.spawn(function() -- Line: 7898
                        -- upvalues: u1072 (ref), cs (ref), Character (ref), u1073 (ref), smartEmit (ref), Shared (ref), ts (ref)
                        local v1100 = u1072.SlashMesh:Clone();
                        cs:AddTag(v1100, "fireawk" .. Character.Name);
                        table.insert(u1073, v1100);
                        v1100:SetPrimaryPartCFrame(Character.PrimaryPart.CFrame * CFrame.new(
                            -3.47370911,
                            0,
                            -32.9414902,
                            -0.17364876,
                            2.98155649e-19,
                            -0.984809875,
                            -1.05160932e-19,
                            1,
                            -2.84212951e-19,
                            0.984809399,
                            -5.42101215e-20,
                            -0.173648432
                        ));
                        local End = v1100.End;
                        local v1101 = v1100.Start:Clone();
                        cs:AddTag(v1101, "fireawk" .. Character.Name);
                        table.insert(u1073, v1101);
                        v1101.Transparency = 0;
                        v1101.Name = "ClonedMesh";
                        v1101.Parent = workspace.Thrown;

                        for _, descendant in pairs(v1101:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant.Name);
                            end;
                        end;

                        Shared.RideTween(v1101, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Size = End.Size,
                            CFrame = End.CFrame
                        }, Character.PrimaryPart);
                        task.wait(2);
                        ts:Create(v1101, TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
                            Transparency = 1
                        }):Play();
                        task.wait(3);
                        v1101:Destroy();
                    end);

                    local function FlameWindFX() -- Line: 7932
                        -- upvalues: u1072 (ref), cs (ref), Character (ref), u1073 (ref), Shared (ref), ts (ref)
                        task.spawn(function() -- Line: 7933
                            -- upvalues: u1072 (ref), cs (ref), Character (ref), u1073 (ref), Shared (ref), ts (ref)
                            local v1102 = Random.new():NextNumber(0.3, 2);
                            local v1103 = u1072.FlameWind:Clone();
                            cs:AddTag(v1103, "fireawk" .. Character.Name);
                            table.insert(u1073, v1103);
                            v1103:SetPrimaryPartCFrame(Character.PrimaryPart.CFrame * CFrame.new(
                                -6.48495483,
                                -1.1905098,
                                8.38716125,
                                2.06632123e-7,
                                2.98155649e-19,
                                1.00000048,
                                5.42101474e-20,
                                1,
                                2.98155649e-19,
                                -1,
                                -5.42101215e-20,
                                -3.17865272e-8
                            ));
                            v1103:ScaleTo(Random.new():NextNumber(0.5, 1.45));
                            local math_random_ret = math.random(0, 360);
                            v1103:SetPrimaryPartCFrame(v1103.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(math_random_ret), 0));
                            local End = v1103.End;
                            local v1104 = v1103.Start:Clone();
                            cs:AddTag(v1104, "fireawk" .. Character.Name);
                            table.insert(u1073, v1104);
                            v1104.Transparency = Random.new():NextNumber(0.98, 0.8);
                            v1104.Name = "ClonedMesh";
                            v1104.Parent = workspace.Thrown;
                            Shared.RideTween(v1104, TweenInfo.new(v1102, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                Size = End.Size,
                                CFrame = End.CFrame
                            }, Character.PrimaryPart);
                            ts:Create(v1104, TweenInfo.new(v1102, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                            task.wait(v1102);
                            v1104:Destroy();
                        end);
                    end;

                    for i = 1, 12 do
                        spawn(FlameWindFX);
                        local _ = i;
                    end;
                end);

                return CONTINUE;
            end
        };
    end)()
}) do
    for i, v2 in pairs(v) do
        v1[i] = v2;
    end;
end;

return v1;