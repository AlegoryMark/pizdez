-- ModuleScript: Super Emeralds
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Super Emeralds

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 1
    local script = u1.script;
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local Players = game:GetService("Players");
    local Debris = game:GetService("Debris");
    local SuperEmeralds = script.RealAssets.SuperEmeralds;

    local function toggle(p2, p3) -- Line: 10
        for _, descendant in ipairs(p2:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("Light"))) then
                descendant.Enabled = p3;
            end;
        end;
    end;

    local CFrame_new_ret = CFrame.new(
        22.264673233032227,
        3,
        -103.82166290283203,
        -0.9999980926513672,
        0,
        0.0019606021232903004,
        0,
        1,
        0,
        -0.0019606021232903004,
        0,
        -0.9999980926513672
    );
    local u4 = {
        FOV = {},
        FOV = { { 0, 70, "Sine", "InOut" }, { 155, 54, "Sine", "In" }, { 203, 65, "Constant", "InOut" }, { 227, 48, "Constant", "InOut" }, { 281, 67, "Quad", "InOut" }, { 366, 55, "Linear", "InOut" }, { 426, 55, "Quad", "InOut" }, { 593, 39, "Quad", "InOut" } },
        Core = {
            {
                0,
                CFrame.new(
                    22.035993576049805,
                    1.6740000247955322,
                    -103.44500732421875,
                    1.0000020265579224,
                    0,
                    -6.407499313354492e-7,
                    0,
                    1.0000019073486328,
                    0,
                    -6.407499313354492e-7,
                    0,
                    1.000002145767212
                ),
                "Linear",
                "InOut"
            },
            {
                31,
                CFrame.new(
                    22.035993576049805,
                    1.6740000247955322,
                    -103.44500732421875,
                    -0.9838017821311951,
                    0,
                    0.17927215993404388,
                    0,
                    1.0000019073486328,
                    0,
                    -0.1792708784341812,
                    0,
                    -0.9838016629219055
                ),
                "Linear",
                "InOut"
            },
            {
                56,
                CFrame.new(
                    22.035993576049805,
                    2.2149999141693115,
                    -103.44500732421875,
                    0.5438606142997742,
                    0,
                    -0.8391755819320679,
                    0,
                    1,
                    0,
                    0.8391755819320679,
                    0,
                    0.5438606142997742
                ),
                "Linear",
                "InOut"
            },
            {
                66,
                CFrame.new(22.035995483398438, 2.2149999141693115, -103.44500732421875, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                "Linear",
                "InOut"
            },
            {
                76,
                CFrame.new(
                    22.035995483398438,
                    2.2149999141693115,
                    -103.44500732421875,
                    -4.371138828673793e-8,
                    0,
                    1,
                    0,
                    1,
                    0,
                    -1,
                    0,
                    -4.371138828673793e-8
                ),
                "Linear",
                "InOut"
            },
            {
                89,
                CFrame.new(
                    22.035995483398438,
                    2.2149999141693115,
                    -103.44500732421875,
                    -1,
                    -8.742277657347586e-8,
                    0,
                    -8.742277657347586e-8,
                    1,
                    -8.742277657347586e-8,
                    7.64274186065882e-15,
                    -8.742277657347586e-8,
                    -1
                ),
                "Linear",
                "InOut"
            },
            {
                101,
                CFrame.new(22.035995483398438, 2.2149999141693115, -103.44500732421875, 0, 0, -1, 0, 1, 0, 1, 0, 0),
                "Linear",
                "InOut"
            },
            {
                113,
                CFrame.new(22.035995483398438, 2.2149999141693115, -103.44500732421875, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                "Linear",
                "InOut"
            },
            {
                122,
                CFrame.new(
                    22.035995483398438,
                    2.2149999141693115,
                    -103.44500732421875,
                    -4.371138828673793e-8,
                    0,
                    1,
                    0,
                    1,
                    0,
                    -1,
                    0,
                    -4.371138828673793e-8
                ),
                "Linear",
                "InOut"
            },
            {
                132,
                CFrame.new(
                    22.035995483398438,
                    2.2149999141693115,
                    -103.44500732421875,
                    -1,
                    -8.742277657347586e-8,
                    0,
                    -8.742277657347586e-8,
                    1,
                    -8.742277657347586e-8,
                    7.64274186065882e-15,
                    -8.742277657347586e-8,
                    -1
                ),
                "Linear",
                "InOut"
            },
            {
                144,
                CFrame.new(22.035995483398438, 2.2149999141693115, -103.44500732421875, 0, 0, -1, 0, 1, 0, 1, 0, 0),
                "Linear",
                "InOut"
            }
        },
        Vignette = { { 0, 1, "Linear", "InOut" }, { 43, 0, "Linear", "InOut" } },
        Blur = { { 0, 0, "Linear", "InOut" }, { 121, 0, "Linear", "InOut" }, { 124, 8, "Linear", "InOut" }, { 140, 0, "Linear", "InOut" }, { 149, 0, "Linear", "InOut" }, { 151, 14, "Linear", "InOut" }, { 174, 0, "Linear", "InOut" } },
        CameraBeam = { { 0, 1, "Linear", "InOut" }, { 5, 0.800000011920929, "Linear", "InOut" }, { 39, 1, "Linear", "InOut" }, { 254, 1, "Linear", "InOut" }, { 258, 0.800000011920929, "Linear", "InOut" }, { 281, 1, "Linear", "InOut" } },
        Depth = { { 3, 30, "Linear", "InOut" }, { 46, 1.44, "Linear", "InOut" }, { 282, 1.44, "Linear", "InOut" }, { 316, 10, "Linear", "InOut" }, { 511, 1.44, "Linear", "InOut" }, { 546, 30, "Linear", "InOut" } },
        CCTintColor = {
            {
                0,
                Color3.new(1, 1, 1),
                "Linear",
                "InOut"
            },
            {
                227,
                Color3.new(1, 1, 1),
                "Linear",
                "InOut"
            },
            {
                228,
                Color3.new(1, 1, 1),
                "Linear",
                "InOut"
            },
            {
                249,
                Color3.new(1, 1, 1),
                "Linear",
                "InOut"
            },
            {
                252,
                Color3.new(1, 1, 1),
                "Linear",
                "InOut"
            },
            {
                280,
                Color3.new(1, 1, 1),
                "Linear",
                "InOut"
            },
            {
                281,
                Color3.new(1, 1, 1),
                "Linear",
                "InOut"
            },
            {
                307,
                Color3.new(1, 1, 1),
                "Linear",
                "InOut"
            },
            {
                309,
                Color3.new(1, 0.8367142081260681, 0.41960781812667847),
                "Linear",
                "InOut"
            },
            {
                321,
                Color3.new(1, 1, 1),
                "Linear",
                "InOut"
            }
        },
        CCBrightness = { { 0, 0, "Linear", "InOut" }, { 227, 0, "Linear", "InOut" }, { 228, 0, "Linear", "InOut" }, { 249, 0, "Linear", "InOut" }, { 252, 0, "Linear", "InOut" }, { 280, 0, "Linear", "InOut" }, { 281, 0, "Linear", "InOut" }, { 307, 0, "Linear", "InOut" }, { 309, 1, "Linear", "InOut" }, { 321, 0, "Linear", "InOut" } },
        CCSaturation = { { 0, 0, "Linear", "InOut" }, { 227, 0, "Linear", "InOut" }, { 228, -1, "Linear", "InOut" }, { 249, -1, "Linear", "InOut" }, { 252, 0, "Linear", "InOut" }, { 280, 0, "Linear", "InOut" }, { 281, -1, "Linear", "InOut" }, { 307, -1, "Linear", "InOut" }, { 321, 0, "Linear", "InOut" } },
        CCContrast = { { 0, 0, "Linear", "InOut" }, { 227, 0, "Linear", "InOut" }, { 228, 1, "Linear", "InOut" }, { 249, 1, "Linear", "InOut" }, { 252, 0, "Linear", "InOut" }, { 280, 0, "Linear", "InOut" }, { 281, 1, "Linear", "InOut" }, { 307, 1, "Linear", "InOut" }, { 321, 0, "Linear", "InOut" } },
        SmearCFrame = {
            {
                0,
                CFrame.new(
                    22.264999389648438,
                    3,
                    -103.8219985961914,
                    -4.371138828673793e-8,
                    0,
                    1,
                    0,
                    1,
                    0,
                    -1,
                    0,
                    -4.371138828673793e-8
                ),
                "Linear",
                "InOut"
            },
            {
                281,
                CFrame.new(
                    22.264999389648438,
                    3,
                    -103.8219985961914,
                    -1.1920928955078125e-7,
                    0,
                    1.0000001192092896,
                    0,
                    1,
                    0,
                    -1.0000001192092896,
                    0,
                    -1.1920928955078125e-7
                ),
                "Linear",
                "InOut"
            },
            {
                282,
                CFrame.new(
                    22.264999389648438,
                    3,
                    -103.8219985961914,
                    -1.1920928955078125e-7,
                    0,
                    1.0000001192092896,
                    0,
                    1,
                    0,
                    -1.0000001192092896,
                    0,
                    -1.1920928955078125e-7
                ),
                "Linear",
                "InOut"
            },
            {
                286,
                CFrame.new(22.264991760253906, 3, -103.8219985961914, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                "Linear",
                "InOut"
            },
            {
                292,
                CFrame.new(22.264991760253906, 3, -103.8219985961914, 0, 0, -1, 0, 1, 0, 1, 0, 0),
                "Linear",
                "InOut"
            },
            {
                296,
                CFrame.new(22.264991760253906, 3, -103.8219985961914, -1, 0, 0, 0, 1, 0, 0, 0, -1),
                "Linear",
                "InOut"
            },
            {
                306,
                CFrame.new(22.264991760253906, 3, -103.8219985961914, 0, 0, 1, 0, 1, 0, -1, 0, 0),
                "Linear",
                "InOut"
            }
        },
        SmearTransparency = { { 0, 1, "Linear", "InOut" }, { 281, 1, "Linear", "InOut" }, { 282, 0, "Linear", "InOut" }, { 307, 0, "Linear", "InOut" }, { 308, 1, "Linear", "InOut" } },
        SmearSize = { { 0, Vector3.new(0.10834694, 0.001, 0.11102104), "Linear", "InOut" }, { 281, Vector3.new(0.10834694, 0.001, 0.11102104), "Linear", "InOut" }, { 289, Vector3.new(29.284878, 0.27028802, 30.007656), "Linear", "InOut" } }
    };

    local function sample(p5, p6) -- Line: 33
        -- upvalues: TweenService (copy)
        local v7 = 1;

        while p5[v7 + 1] and p5[v7 + 1][1] <= p6 do
            v7 = v7 + 1;
        end;

        local v8 = p5[v7];
        local v9 = p5[v7 + 1];

        if not v9 or v8[3] == "Constant" then
            return v8[2];
        end;

        local Value = TweenService:GetValue(math.clamp((p6 - v8[1]) / (v9[1] - v8[1]), 0, 1), Enum.EasingStyle[v8[3]], Enum.EasingDirection[v8[4]]);

        if typeof(v8[2]) == "number" then
            return v8[2] + (v9[2] - v8[2]) * Value;
        end;

        return v8[2]:Lerp(v9[2], Value);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(u10) -- Line: 45, Name: StartupFunction
            -- upvalues: RunService (copy), Players (copy), SuperEmeralds (copy), TweenService (copy), toggle (copy), Debris (copy), u1 (copy), CFrame_new_ret (copy), sample (copy), u4 (copy)
            task.spawn(function() -- Line: 46
                -- upvalues: u10 (copy), RunService (ref), Players (ref), SuperEmeralds (ref), TweenService (ref), toggle (ref), Debris (ref), u1 (ref), CFrame_new_ret (ref), sample (ref), u4 (ref)
                local Char = u10.Char;
                local Bind = u10.Bind;

                if not (RunService:IsClient() and (Char and (Bind and Bind.Parent == Char))) then
                    return;
                end;

                if Bind:GetAttribute("SuperEmeraldsClientActive") then
                    return;
                end;

                Bind:SetAttribute("SuperEmeraldsClientActive", true);
                local Humanoid = Char.Humanoid;
                local HumanoidRootPart = Char.HumanoidRootPart;
                local v11 = os.clock() + 3;
                local u12 = nil;

                while true do
                    for _, v in ipairs(Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://" .. 132765117991771 and (v.IsPlaying and (v.Speed > 0 and v.WeightTarget > 0)) then
                            u12 = v;
                        end;
                    end;

                    if not u12 then
                        RunService.Heartbeat:Wait();
                    end;

                    if u12 or (Bind.Parent ~= Char or v11 < os.clock()) then
                        if not u12 or Bind.Parent ~= Char then
                            return;
                        end;

                        local u13 = Players.LocalPlayer.Character == Char;
                        local CFrame2 = HumanoidRootPart.CFrame;
                        local u14 = SuperEmeralds.FX:Clone();
                        u14.Name = "SuperEmeraldsVFX";

                        for _, descendant in ipairs(u14:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.CFrame = CFrame2 * descendant:GetAttribute("Offset");
                            end;
                        end;

                        u14.Parent = workspace.Thrown;
                        local Core = u14.Folder.Core;
                        local u15 = {};

                        for _, descendant in ipairs(Core:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                u15[descendant] = Core.CFrame:ToObjectSpace(descendant.CFrame);
                            end;
                        end;

                        local u16 = SuperEmeralds.Highlight:Clone();
                        u16.Name = "SuperEmeraldsHighlight";
                        u16.Enabled = false;
                        u16.Adornee = Char;
                        u16.Parent = Char;
                        local u17 = {};
                        local u18 = {};
                        local u19 = { u14, u16 };
                        local u20 = false;
                        local u21 = nil;
                        local u22 = nil;
                        local u23 = nil;
                        local u24 = nil;
                        local u25 = nil;
                        local u26 = nil;
                        local u27 = nil;
                        local u28 = nil;
                        local u29 = nil;
                        local u30 = nil;
                        local u31 = {
                            ImpactOne = { 1, 5 },
                            ImpactTwo = { 6, 8 },
                            ImpactThree = { 9, 9 }
                        };
                        local u32 = {};

                        local function connect(p33, p34) -- Line: 88
                            -- upvalues: u17 (copy)
                            local v35 = p33:Connect(p34);
                            table.insert(u17, v35);

                            return v35;
                        end;

                        local function tween(p36, p37, p38) -- Line: 91
                            -- upvalues: TweenService (ref), u18 (copy)
                            local v39 = TweenService:Create(p36, TweenInfo.new(p37, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), p38);
                            table.insert(u18, v39);
                            v39:Play();
                        end;

                        local function emit(p40) -- Line: 95
                            for _, descendant in ipairs(p40:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    shared.smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                                end;
                            end;
                        end;

                        local function meshes(p41, p42) -- Line: 100
                            for _, descendant in ipairs(p41:GetDescendants()) do
                                if descendant:IsA("MeshPart") or descendant:IsA("Part") and descendant.Name ~= "Center" then
                                    descendant.Transparency = p42 and 0 or 1;
                                end;
                            end;
                        end;

                        local function finish() -- Line: 105
                            -- upvalues: u20 (ref), u17 (copy), u18 (copy), u22 (ref), u19 (copy), u14 (copy), toggle (ref), Debris (ref)
                            if u20 then
                                return;
                            end;

                            u20 = true;

                            for _, v in ipairs(u17) do
                                v:Disconnect();
                            end;

                            for _, v in ipairs(u18) do
                                v:Cancel();
                            end;

                            if u22 then
                                pcall(u22);
                            end;

                            for _, v in ipairs(u19) do
                                if v == u14 then
                                    toggle(v, false);

                                    for _, descendant in ipairs(v:GetDescendants()) do
                                        if descendant:IsA("BasePart") then
                                            descendant.Transparency = 1;
                                        end;
                                    end;

                                    Debris:AddItem(v, 2);
                                else
                                    v:Destroy();
                                end;
                            end;
                        end;

                        local v43 = Bind.AncestryChanged:Connect(function() -- Line: 119
                            -- upvalues: Bind (copy), Char (copy), finish (copy)
                            if Bind.Parent ~= Char then
                                finish();
                            end;
                        end);
                        table.insert(u17, v43);
                        local v44 = Humanoid.Died:Connect(finish);
                        table.insert(u17, v44);
                        local v45 = u12.Stopped:Connect(finish);
                        table.insert(u17, v45);

                        if u13 then
                            local ScreenGui = Instance.new("ScreenGui");
                            game.Debris:AddItem(ScreenGui, 15);
                            ScreenGui.Name = "SuperEmeraldsScreen";
                            ScreenGui.IgnoreGuiInset = true;
                            ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
                            ScreenGui.ResetOnSpawn = false;
                            ScreenGui.DisplayOrder = 10000;
                            ScreenGui.Parent = Players.LocalPlayer.PlayerGui;
                            table.insert(u19, ScreenGui);
                            u23 = Instance.new("ImageLabel");
                            u23.Name = "ImpactFrame";
                            u23.BackgroundTransparency = 1;
                            u23.Size = UDim2.fromScale(1, 1);
                            u23.ZIndex = 10;
                            u23.Visible = false;
                            u23.Parent = ScreenGui;
                            u24 = Instance.new("ImageLabel");
                            u24.Name = "Vignette";
                            u24.Image = "rbxassetid://4576475446";
                            u24.BackgroundTransparency = 1;
                            u24.Size = UDim2.fromScale(1, 1);
                            u24.ImageTransparency = 1;
                            u24.Parent = ScreenGui;
                            u25 = Instance.new("BlurEffect");
                            u25.Name = "SuperEmeraldsBlur";
                            u25.Size = 0;
                            u25.Parent = workspace.CurrentCamera;
                            u26 = Instance.new("DepthOfFieldEffect");
                            u26.Name = "SuperEmeraldsDepth";
                            u26.FarIntensity = 0.1;
                            u26.NearIntensity = 0.75;
                            u26.FocusDistance = 0.05;
                            u26.InFocusRadius = 30;
                            u26.Parent = workspace.CurrentCamera;
                            u27 = Instance.new("ColorCorrectionEffect");
                            u27.Name = "SuperEmeraldsColor";
                            u27.Parent = workspace.CurrentCamera;
                            table.insert(u19, u25);
                            table.insert(u19, u26);
                            table.insert(u19, u27);
                            task.spawn(function() -- Line: 155
                                -- upvalues: SuperEmeralds (ref)
                                game.ContentProvider:PreloadAsync(SuperEmeralds.ImpactFrames:GetChildren());
                            end);
                            local v48 = u12.KeyframeReached:Connect(function(p46) -- Line: 156, Name: onImpact
                                -- upvalues: u20 (ref), u31 (copy), u32 (copy), u29 (ref), u30 (ref), u28 (ref), u12 (ref), u23 (ref)
                                if u20 or (not u31[p46] or u32[p46]) then
                                    return;
                                end;

                                u32[p46] = true;
                                local table_unpack_ret, v47 = table.unpack(u31[p46]);
                                u29 = table_unpack_ret;
                                u30 = v47;
                                u28 = u12.TimePosition;
                                u23:SetAttribute("Event", p46);
                            end);
                            table.insert(u17, v48);

                            for i in pairs(u31) do
                                local v51 = u12:GetMarkerReachedSignal(i):Connect(function() -- Line: 164
                                    -- upvalues: i (copy), u20 (ref), u31 (copy), u32 (copy), u29 (ref), u30 (ref), u28 (ref), u12 (ref), u23 (ref)
                                    local v49 = i;

                                    if not u20 and u31[v49] then
                                        if u32[v49] then
                                            return;
                                        end;

                                        u32[v49] = true;
                                        local table_unpack_ret, v50 = table.unpack(u31[v49]);
                                        u29 = table_unpack_ret;
                                        u30 = v50;
                                        u28 = u12.TimePosition;
                                        u23:SetAttribute("Event", v49);
                                    end;
                                end);
                                table.insert(u17, v51);
                            end;

                            local v56, v57, _, _ = u1.cutsceneEvent({
                                EmoteCall = true,
                                ActualPart = "camera",
                                Anim = 135111153564781,
                                NoLerp = true,
                                NoFov = true,
                                Time = true,
                                deletiontime = 30,
                                Char = Char,
                                From = HumanoidRootPart,
                                Offset = SuperEmeralds.CameraRig:GetAttribute("Offset"),
                                SpecificRig = SuperEmeralds.CameraRig,
                                AnimSent = u12,
                                Bind = Bind,
                                TimePosition = u12.TimePosition,
                                CustomSpeed = u12.Speed,

                                CameraOverride = function(p52, p53, p54, p55) -- Line: 171, Name: CameraOverride
                                    -- upvalues: u20 (ref), u12 (ref)
                                    if u20 then
                                        return nil;
                                    end;

                                    if p54 and p54.IsPlaying then
                                        p54:AdjustSpeed(u12.Speed);

                                        if math.abs(p54.TimePosition - u12.TimePosition) > 0.016666666666666666 then
                                            p54.TimePosition = math.min(u12.TimePosition, 9.882333333333333);
                                        end;
                                    end;

                                    return p55.CFrame;
                                end
                            });
                            u22 = v56;
                            u21 = v57;

                            if u21 then
                                u21.Name = "SuperEmeraldsCamera";

                                for _, descendant in ipairs(u21:GetDescendants()) do
                                    if descendant:IsA("BasePart") then
                                        descendant.Transparency = 1;
                                    end;
                                end;
                            end;
                        end;

                        local Random_new_ret = Random.new(14592);
                        local u58 = {};

                        for _, child in ipairs(u14.ChaosEmerald2:GetChildren()) do
                            if child:IsA("MeshPart") then
                                local EndTweenChaosEmerald = u14.EndTweenChaosEmerald;
                                local v59 = EndTweenChaosEmerald.Size / 2;
                                local v60 = Random_new_ret:NextNumber(-v59.X, v59.X);
                                local v61 = Random_new_ret:NextNumber(-v59.Y, v59.Y);
                                local Vector3_new_ret = Vector3.new(v60, v61, Random_new_ret:NextNumber(-v59.Z, v59.Z));
                                local v62 = {
                                    Part = child,
                                    Start = child.CFrame,
                                    Target = (EndTweenChaosEmerald.CFrame * CFrame.new(Vector3_new_ret)).Position
                                };
                                table.insert(u58, v62);
                            end;
                        end;

                        local Yellow = u14.SpecialEmerald.Yellow;
                        local CFrame3 = Yellow.CFrame;
                        local u63 = Random_new_ret:NextNumber(5, 10);

                        local function bezier(p64, p65, p66, p67) -- Line: 201
                            return (1 - p67) ^ 2 * p64 + 2 * (1 - p67) * p67 * p65 + p67 ^ 2 * p66;
                        end;

                        local function moveEmeralds(p68) -- Line: 202
                            -- upvalues: u14 (copy), u58 (copy), TweenService (ref), toggle (ref), Yellow (copy), CFrame3 (copy), u63 (copy)
                            local Position = u14.ChaosEmerald2.Center.Position;
                            local v69 = (p68 - 163) / 60;

                            if v69 >= 0 then
                                for _, v in ipairs(u58) do
                                    if v69 < 0.6 then
                                        local Value = TweenService:GetValue(v69 / 0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                                        v.Part.CFrame = v.Start:Lerp(CFrame.new(v.Target), Value);
                                    elseif v69 < 1 then
                                        local v70 = (v69 - 0.6) / 0.4;
                                        v.Part.CFrame = CFrame.new((1 - v70) ^ 2 * v.Target + 2 * (1 - v70) * v70 * ((v.Target + Position) / 2 + Vector3.new(0, 6, 0)) + v70 ^ 2 * Position);
                                    else
                                        v.Part.Transparency = 1;
                                        toggle(v.Part, false);
                                    end;
                                end;
                            end;

                            local v71 = (p68 - 169) / 60;

                            if v71 < 0 or v71 >= 0.9 then
                                if v71 >= 0.9 then
                                    Yellow.Transparency = 1;
                                    toggle(Yellow, false);
                                end;

                                return;
                            end;

                            local Value = TweenService:GetValue(v71 / 0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
                            local CFrame_new = CFrame.new;
                            local Position2 = CFrame3.Position;
                            local v72 = (CFrame3.Position + Position) / 2 + Vector3.new(0, u63, 0);
                            Yellow.CFrame = CFrame_new((1 - Value) ^ 2 * Position2 + 2 * (1 - Value) * Value * v72 + Value ^ 2 * Position);
                        end;

                        local u76 = {
                            { 0, function() -- Line: 223
                                    -- upvalues: meshes (copy), Core (copy), toggle (ref), u14 (copy)
                                    meshes(Core, true);
                                    toggle(Core, true);
                                    toggle(u14.Atmosphere1, true);
                                    meshes(u14.ChaosEmerald2, false);
                                    meshes(u14.SpecialEmerald, false);
                                    u14.BlackCircle.Transparency = 1;
                                    u14.Smear10.Transparency = 1;
                                end },
                            { 77, function() -- Line: 228
                                    -- upvalues: toggle (ref), u14 (copy), meshes (copy), Core (copy), TweenService (ref), u18 (copy)
                                    toggle(u14.FastSpin, true);
                                    meshes(Core, false);
                                    toggle(u14.GroundCharge, true);
                                    u14.Atmosphere101.Rainbow.Enabled = true;

                                    for _, descendant in ipairs(u14.FastSpin:GetDescendants()) do
                                        if descendant:IsA("Beam") then
                                            descendant.Width0 = 0;
                                            descendant.Width1 = 0;
                                            local v73 = tonumber(descendant.Name);
                                            local v74 = TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                Width0 = v73,
                                                Width1 = v73
                                            });
                                            table.insert(u18, v74);
                                            v74:Play();
                                        end;
                                    end;
                                end },
                            { 108, function() -- Line: 235
                                    -- upvalues: u14 (copy)
                                    u14.Atmosphere101.Star.Enabled = true;
                                end },
                            { 153, function() -- Line: 236
                                    -- upvalues: toggle (ref), Core (copy), u14 (copy), TweenService (ref), u18 (copy)
                                    toggle(Core, false);
                                    toggle(u14.GroundCharge, false);
                                    toggle(u14.Atmosphere101, false);
                                    toggle(u14.Atmosphere1, false);

                                    for _, descendant in ipairs(u14.FastSpin:GetDescendants()) do
                                        if descendant:IsA("Beam") then
                                            local v75 = TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                Width0 = 0,
                                                Width1 = 0
                                            });
                                            table.insert(u18, v75);
                                            v75:Play();
                                        end;
                                    end;
                                end },
                            { 158, function() -- Line: 240
                                    -- upvalues: emit (copy), u14 (copy), toggle (ref), meshes (copy)
                                    emit(u14.Kabam1);
                                    emit(u14.GroundSmoke3);
                                    toggle(u14.Atmosphere2, true);
                                    toggle(u14.Atmosphere101, true);
                                    meshes(u14.ChaosEmerald2, true);
                                    toggle(u14.ChaosEmerald2, true);
                                    meshes(u14.SpecialEmerald, true);
                                    toggle(u14.SpecialEmerald, true);
                                    toggle(u14.EndBeam, true);
                                end },
                            { 177, function() -- Line: 245
                                    -- upvalues: toggle (ref), u14 (copy)
                                    toggle(u14.FastSpin, false);
                                end },
                            { 227, function() -- Line: 246
                                    -- upvalues: toggle (ref), u14 (copy), u13 (copy), u21 (ref)
                                    toggle(u14.Atmosphere2, false);
                                    toggle(u14.Atmosphere101, false);

                                    if u13 then
                                        u14.BlackCircle.Transparency = 0;
                                    end;

                                    toggle(u14.Strboom, true);

                                    if u21 then
                                        toggle(u21.camera.Toner, true);
                                    end;
                                end },
                            { 258, function() -- Line: 251
                                    -- upvalues: toggle (ref), u14 (copy), emit (copy)
                                    toggle(u14.Strboom, false);
                                    emit(u14.CrangCrang);
                                end },
                            { 280, function() -- Line: 252
                                    -- upvalues: u14 (copy), u16 (copy), toggle (ref), u21 (ref)
                                    u14.BlackCircle.Transparency = 1;
                                    u16.Enabled = true;
                                    toggle(u14.Atmosphere3, true);

                                    if u21 then
                                        toggle(u21.camera.Toner, false);
                                        toggle(u21.camera.Toner2, true);
                                    end;
                                end },
                            { 308, function() -- Line: 256
                                    -- upvalues: emit (copy), u14 (copy), u16 (copy)
                                    emit(u14.LOL);
                                    u16.Enabled = false;
                                end },
                            { 439, function() -- Line: 257
                                    -- upvalues: u21 (ref), toggle (ref)
                                    if u21 then
                                        toggle(u21.camera.Toner2, false);
                                    end;
                                end },
                            { 593, function() -- Line: 258
                                    -- upvalues: toggle (ref), u14 (copy)
                                    toggle(u14.Atmosphere3, false);
                                end }
                        };
                        local u77 = 1;
                        local v83 = RunService.RenderStepped:Connect(function() -- Line: 261
                            -- upvalues: u20 (ref), Bind (copy), Char (copy), finish (copy), u12 (ref), u76 (copy), u77 (ref), Core (copy), CFrame2 (copy), CFrame_new_ret (ref), sample (ref), u4 (ref), u15 (copy), u14 (copy), moveEmeralds (copy), toggle (ref), u13 (copy), u25 (ref), u26 (ref), u24 (ref), u27 (ref), u28 (ref), u29 (ref), u23 (ref), u30 (ref), SuperEmeralds (ref), u21 (ref)
                            if u20 then
                                return;
                            end;

                            if Bind.Parent ~= Char or not Char.Parent then
                                finish();

                                return;
                            end;

                            local v78 = u12.TimePosition * 60 + 0.001;

                            while u76[u77] and u76[u77][1] <= v78 do
                                u76[u77][2]();
                                u77 = u77 + 1;
                            end;

                            Core.CFrame = CFrame2 * CFrame_new_ret:ToObjectSpace(sample(u4.Core, v78));

                            for i, v in pairs(u15) do
                                i.CFrame = Core.CFrame * v;
                            end;

                            u14.Smear10.CFrame = CFrame2 * CFrame_new_ret:ToObjectSpace(sample(u4.SmearCFrame, v78));
                            u14.Smear10.Size = sample(u4.SmearSize, v78);
                            u14.Smear10.Transparency = sample(u4.SmearTransparency, v78);
                            moveEmeralds(v78);
                            local v79 = (v78 - 158) / 60;

                            if v79 >= 0 and v79 < 2 then
                                local v80 = v79 < 1 and 1 - (1 - (1 - math.clamp(v79 / 3, 0, 1)) ^ 3) * 0.6 or (1 - (1 - math.clamp((v79 - 1) / 0.4, 0, 1)) ^ 3) * 0.4222222 + 0.5777778;

                                for _, descendant in ipairs(u14.EndBeam:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        descendant.TextureSpeed = (1 - (1 - math.clamp(v79 / 2, 0, 1)) ^ 3) * -6.99 + 7;
                                        descendant.Transparency = v79 < 1 and NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, v80), NumberSequenceKeypoint.new(1, 1) }) or NumberSequence.new({ NumberSequenceKeypoint.new(0, v80), NumberSequenceKeypoint.new(1, 1) });
                                    end;
                                end;
                            elseif v79 >= 2 then
                                toggle(u14.EndBeam, false);
                            end;

                            if u13 then
                                workspace.CurrentCamera.FieldOfView = sample(u4.FOV, v78);
                                u25.Size = sample(u4.Blur, v78);
                                u26.InFocusRadius = sample(u4.Depth, v78);
                                u24.ImageTransparency = sample(u4.Vignette, v78);

                                for _, v in ipairs({ "TintColor", "Brightness", "Saturation", "Contrast" }) do
                                    u27[v] = sample(u4["CC" .. v], v78);
                                end;

                                if u28 then
                                    local v81 = u29 + math.floor((u12.TimePosition - u28) / 0.025);
                                    u23.Visible = v81 <= u30;

                                    if u23.Visible then
                                        u23.Image = SuperEmeralds.ImpactFrames[tostring(v81)].Image;
                                        u23:SetAttribute("Frame", v81);
                                    else
                                        u28 = nil;
                                        u23:SetAttribute("Frame", nil);
                                    end;
                                end;

                                if u21 then
                                    for _, v in ipairs({ "i", "h", "g" }) do
                                        local v82 = u21.camera.A0[v];
                                        v82.Enabled = true;
                                        v82.Transparency = NumberSequence.new(sample(u4.CameraBeam, v78));
                                    end;
                                end;
                            end;
                        end);
                        table.insert(u17, v83);

                        return;
                    end;
                end;
            end);
        end
    };
end;