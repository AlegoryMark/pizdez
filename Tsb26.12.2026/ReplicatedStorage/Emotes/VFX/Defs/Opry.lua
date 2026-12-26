-- ModuleScript: Opry
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Opry

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local Lighting = game:GetService("Lighting");
    local Players = game:GetService("Players");
    local SoundService = game:GetService("SoundService");
    local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
    local Color3_fromRGB_ret2 = Color3.fromRGB(36, 34, 34);
    local Color3_fromRGB_ret3 = Color3.fromRGB(80, 80, 80);
    local TextService = game:GetService("TextService");
    local Bodoni = Enum.Font.Bodoni;
    local Font_new_ret = Font.new(Font.fromEnum(Bodoni).Family, Enum.FontWeight.Bold);
    local Color3_fromRGB_ret4 = Color3.fromRGB(104, 98, 98);
    local CFrame_new_ret = CFrame.new(-2.774, 0.799, -0.084);
    local CFrame_new_ret2 = CFrame.new(0, 500, 0);
    local CFrame_new_ret3 = CFrame.new(2.006218, -0.767827, -3.929886, 0.866025, 0, -0.5, 0.25, 0.866025, 0.433013, 0.433013, -0.5, 0.75);
    local u2 = {
        [Enum.AccessoryType.Hat] = true
    };
    local Color3_fromRGB_ret5 = Color3.fromRGB(33, 82, 108);
    local Color3_fromRGB_ret6 = Color3.fromRGB(215, 225, 230);
    local NumberSequence_new_ret = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.14, 0),
        NumberSequenceKeypoint.new(0.86, 0),
        NumberSequenceKeypoint.new(1, 1)
    });
    local Color3_fromRGB_ret7 = Color3.fromRGB(205, 205, 205);
    local u3 = {
        {
            turn = 0,
            roll = 5,
            spin = -5,
            bg = Color3.fromRGB(128, 140, 158),
            bg2 = Color3.fromRGB(84, 94, 110),
            tint = Color3.fromRGB(222, 228, 238),
            shapes = {
                {
                    0.5,
                    0.42,
                    0.78,
                    0.78,
                    Color3.fromRGB(150, 160, 176),
                    0,
                    0,
                    true
                }
            }
        },
        {
            turn = 18,
            tilt = -9,
            spin = 5,
            roll = -7,
            dx = 0.06,
            dy = -0.1,
            sz = 0.9,
            hard = true,
            bg = Color3.fromRGB(42, 40, 42),
            bg2 = Color3.fromRGB(18, 18, 20),
            shapes = {
                {
                    0.5,
                    0.255,
                    0.84,
                    0.012,
                    Color3.fromRGB(150, 138, 112)
                },
                {
                    0.5,
                    0.97,
                    0.84,
                    0.01,
                    Color3.fromRGB(150, 138, 112)
                }
            }
        },
        {
            turn = 4,
            tilt = 11,
            spin = -7,
            roll = 4,
            dx = -0.14,
            dy = -0.02,
            bg = Color3.fromRGB(98, 80, 64),
            bg2 = Color3.fromRGB(54, 44, 36),
            shapes = {
                {
                    0.12,
                    0.5,
                    0.24,
                    1.1,
                    Color3.fromRGB(70, 58, 48)
                }
            }
        },
        {
            turn = 33,
            tilt = -5,
            spin = 9,
            roll = -5,
            dx = 0.04,
            dy = 0.08,
            sz = 1.06,
            bg = Color3.fromRGB(164, 148, 124),
            bg2 = Color3.fromRGB(118, 104, 88),
            shapes = {
                {
                    0.5,
                    0.78,
                    1.5,
                    0.14,
                    Color3.fromRGB(196, 184, 166),
                    -16
                }
            }
        },
        {
            turn = 21,
            tilt = 15,
            spin = -4,
            roll = 8,
            dx = -0.08,
            dy = 0.02,
            hard = true,
            bg = Color3.fromRGB(222, 214, 200),
            bg2 = Color3.fromRGB(188, 178, 162),
            shapes = {
                {
                    0.5,
                    0.92,
                    1,
                    0.16,
                    Color3.fromRGB(112, 94, 78)
                }
            }
        },
        {
            turn = 54,
            tilt = -12,
            spin = 6,
            roll = -4,
            dx = 0.1,
            dy = -0.04,
            sz = 0.96,
            bg = Color3.fromRGB(138, 146, 156),
            bg2 = Color3.fromRGB(92, 98, 108),
            shapes = {
                {
                    0.3,
                    0.18,
                    1.6,
                    0.05,
                    Color3.fromRGB(220, 222, 226),
                    32,
                    0.6
                },
                {
                    0.7,
                    0.84,
                    1.6,
                    0.05,
                    Color3.fromRGB(220, 222, 226),
                    32,
                    0.6
                }
            }
        },
        {
            turn = 39,
            tilt = 7,
            spin = -9,
            roll = 6,
            dx = -0.03,
            dy = 0.06,
            sz = 1.04,
            hard = true,
            bg = Color3.fromRGB(226, 224, 220),
            bg2 = Color3.fromRGB(194, 192, 188),
            shapes = {
                {
                    0.035,
                    0.5,
                    0.07,
                    1,
                    Color3.fromRGB(118, 64, 62)
                },
                {
                    0.78,
                    0.62,
                    0.5,
                    0.5,
                    Color3.fromRGB(206, 204, 200),
                    0,
                    0,
                    true
                }
            }
        },
        {
            turn = 66,
            tilt = -7,
            spin = 4,
            roll = -8,
            dx = -0.3,
            sz = 1.08,
            bg = Color3.fromRGB(190, 174, 174),
            bg2 = Color3.fromRGB(146, 128, 130),
            shapes = {
                {
                    0.5,
                    0.48,
                    0.86,
                    0.86,
                    Color3.fromRGB(170, 150, 152),
                    0,
                    0,
                    true
                }
            }
        },
        {
            turn = 77,
            tilt = 13,
            spin = -6,
            roll = 5,
            dx = -0.32,
            sz = 1.15,
            bg = Color3.fromRGB(176, 188, 200),
            bg2 = Color3.fromRGB(126, 140, 156),
            shapes = {
                {
                    0.24,
                    0.2,
                    0.5,
                    0.2,
                    Color3.fromRGB(226, 230, 234),
                    0,
                    0.5,
                    true
                },
                {
                    0.82,
                    0.12,
                    0.42,
                    0.15,
                    Color3.fromRGB(226, 230, 234),
                    0,
                    0.6,
                    true
                }
            }
        },
        {
            turn = 88,
            dx = -0.12,
            roll = -20,
            scale = 1.35,
            hard = true,
            side = "YIELDING ARTS",
            bg = Color3.fromRGB(206, 220, 208),
            bg2 = Color3.fromRGB(184, 200, 188),
            shapes = {
                {
                    0.32,
                    0.2,
                    1,
                    0.075,
                    Color3.fromRGB(140, 72, 68),
                    -14
                }
            }
        }
    };
    local u4 = { { 232, 1 }, { 238, 2 }, { 242, 3 }, { 248, 4 }, { 252, 5 }, { 256, 6 }, { 260, 7 }, { 266, 8 }, { 274, 9 }, { 284, 10 }, { 340, 9 }, { 344, 8 }, { 346, 7 }, { 350, 6 }, { 354, 5 }, { 358, 4 }, { 362, 3 }, { 366, 2 }, { 372, 1 }, { 390, 0 }, { 672, 1 }, { 678, 2 }, { 682, 3 }, { 688, 4 }, { 692, 5 }, { 696, 6 }, { 700, 7 }, { 706, 8 }, { 714, 9 }, { 724, 10 }, { 778, 0 } };

    local function photoIndexAt(p5) -- Line: 115
        -- upvalues: u4 (copy)
        local v6 = 0;

        for _, v in ipairs(u4) do
            if v[1] > p5 then
                break;
            end;

            v6 = v[2];
        end;

        return v6;
    end;

    local v7 = 0;
    local u8 = {};
    local u9 = {
        angle = 90,
        range = 14,
        brightness = 16
    };
    local u10 = {
        angle = 45,
        range = 5,
        brightness = 1
    };
    local u11 = {
        Finalspotlight = 0.5
    };
    local u12 = {
        OverallLight = {
            k = 3,
            from = 556,
            to = (1 / 0)
        },
        LinearLight = {
            k = 2.6,
            from = 0,
            to = 778
        },
        Closeuplight = {
            k = 2.33,
            from = 0,
            to = 778,
            cam = 0.35
        }
    };
    local u13 = {
        OverallLight = 300,
        Closeuplight = 180
    };
    local u14 = {
        PlayerHidden = { 115, 169 },
        RimShot = { 169, 197 },
        Double = { 115, 169 },
        vyxelss = { 778, (1 / 0) },
        hq = { 778, (1 / 0) }
    };
    local u15 = {
        RootJoint = true,
        Neck = true,
        ["Left Shoulder"] = true,
        ["Right Shoulder"] = true,
        ["Left Hip"] = true,
        ["Right Hip"] = true
    };
    local u16 = { { 0, 0, "Constant" }, { 766, 0 }, { 777, 14, "Constant" }, { 778, -14 }, { 788, 0 } };
    local u17 = { { 0, 0, "Constant" }, { 448, 0 }, { 454, 14 }, { 458, 0, "Constant" }, { 766, 0 }, { 778, 20 }, { 788, 0 } };
    local u18 = { { 0, 1 }, { 2, 0.93 }, { 4, 0.66 }, { 6, 0.46 }, { 8, 0.24 }, { 10, 0 } };

    for _, v in ipairs(u4) do
        local v19 = v;

        for i = v7 + 1, v[2] do
            u8[i] = u8[i] or {};
            table.insert(u8[i], v19[1]);
            local _ = i;
        end;

        v7 = v19[2];
    end;

    local function nextAppear(p20, p21) -- Line: 139
        -- upvalues: u8 (copy)
        for _, v in ipairs(u8[p20] or {}) do
            if p21 < v then
                return v;
            end;
        end;

        return nil;
    end;

    local function photoFade(p22) -- Line: 148
        if p22 < 766 or p22 >= 778 then
            return 1, 0;
        end;

        local v23 = (p22 - 766) / 12;

        return 1, v23 * v23 * 2.6;
    end;

    local u24 = {};

    local function ease(p25, u26, u27) -- Line: 157
        -- upvalues: u24 (copy), TweenService (copy)
        local v28 = u26 .. "|" .. (u27 or "In");
        local v29 = u24[v28];

        if v29 == nil then
            local success, result = pcall(function() -- Line: 161
                -- upvalues: u26 (copy)
                return Enum.EasingStyle[u26];
            end);
            local success2, result2 = pcall(function() -- Line: 164
                -- upvalues: u27 (copy)
                return Enum.EasingDirection[u27 or "In"];
            end);
            v29 = success and (success2 and { result, result2 }) or false;
            u24[v28] = v29;
        end;

        if v29 then
            return TweenService:GetValue(p25, v29[1], v29[2]);
        end;

        return p25;
    end;

    local function eval(p30, p31) -- Line: 176
        -- upvalues: ease (copy)
        local v32 = #p30;

        if p31 <= p30[1][1] then
            return p30[1][2];
        end;

        if p30[v32][1] <= p31 then
            return p30[v32][2];
        end;

        local v33 = 1;

        while v32 - v33 > 1 do
            local v34 = (v33 + v32) // 2;

            if p30[v34][1] <= p31 then
                v33 = v34;
                v34 = v32;
            end;

            v32 = v34;
        end;

        local v35 = p30[v33];
        local v36 = p30[v32];
        local v37 = v35[2];
        local v38 = v36[2];
        local v39 = typeof(v37);

        if v35[3] == "Constant" or (v39 == "boolean" or (v39 == "EnumItem" or v39 == "string")) then
            return v37;
        end;

        local v40 = (p31 - v35[1]) / (v36[1] - v35[1]);

        if v35[3] and v35[3] ~= "Linear" then
            v40 = ease(v40, v35[3], v35[4]);
        end;

        if v39 == "number" then
            return v37 + (v38 - v37) * v40;
        end;

        return v37:Lerp(v38, v40);
    end;

    local function inWindow(p41, p42) -- Line: 209
        -- upvalues: u14 (copy)
        local v43 = u14[p41];

        if v43 then
            if v43[1] <= p42 then
                v43 = p42 < v43[2];
            else
                v43 = false;
            end;
        end;

        return v43;
    end;

    local function flat(p44) -- Line: 214
        local v45 = p44.LookVector * Vector3.new(1, 0, 1);

        if v45.Magnitude < 0.01 then
            return CFrame.new(p44.Position);
        end;

        return CFrame.lookAt(p44.Position, p44.Position + v45.Unit);
    end;

    local function setJoints(p46, p47) -- Line: 222
        -- upvalues: u15 (copy)
        local v48 = {};

        if not p47 then
            return v48;
        end;

        for _, descendant in ipairs(p46:GetDescendants()) do
            if descendant:IsA("Motor6D") and (u15[descendant.Name] and (descendant.Part0 and descendant.Part1)) then
                local v49 = descendant;

                for _, child in ipairs(p47:GetChildren()) do
                    if child.Name == v49.Name and (child:GetAttribute("Part0") == v49.Part0.Name and child:GetAttribute("Part1") == v49.Part1.Name) then
                        v48[v49] = v49.C1;
                        v49.C1 = child.Value;
                        break;
                    end;
                end;
            end;
        end;

        return v48;
    end;

    local u50 = {
        Head = true,
        FakeHead = true
    };
    local u51 = {
        Hat = true,
        Hair = true,
        Face = true,
        Eyebrow = true,
        Eyelash = true
    };

    local function onHead(u52) -- Line: 244
        -- upvalues: u51 (copy), u50 (copy)
        local success, result = pcall(function() -- Line: 245
            -- upvalues: u52 (copy)
            return u52.AccessoryType;
        end);

        if success and (result and result ~= Enum.AccessoryType.Unknown) then
            return u51[result.Name] == true;
        end;

        local Handle = u52:FindFirstChild("Handle");

        if not Handle then
            return true;
        end;

        if u52:FindFirstChildWhichIsA("WrapLayer", true) then
            return false;
        end;

        for _, child in ipairs(Handle:GetChildren()) do
            if child:IsA("JointInstance") or child:IsA("WeldConstraint") then
                local v53 = child.Part0 == Handle and child.Part1 or child.Part0;

                if v53 then
                    return u50[v53.Name] == true;
                end;
            end;
        end;

        for _, child in ipairs(Handle:GetChildren()) do
            if child:IsA("Attachment") then
                return (child.Name:find("Hat") ~= nil or child.Name:find("Hair") ~= nil) and true or child.Name:find("Face") ~= nil;
            end;
        end;

        return true;
    end;

    local function dress(p54, p55) -- Line: 274
        -- upvalues: onHead (copy)
        local v56 = {};

        if not p55 then
            return v56;
        end;

        for _, child in ipairs(p54:GetChildren()) do
            if child:IsA("Shirt") then
                table.insert(v56, { child, "ShirtTemplate", child.ShirtTemplate });
                child.ShirtTemplate = "";
            elseif child:IsA("Pants") then
                table.insert(v56, { child, "PantsTemplate", child.PantsTemplate });
                child.PantsTemplate = "";
            elseif child:IsA("ShirtGraphic") then
                table.insert(v56, { child, "Graphic", child.Graphic });
                child.Graphic = "";
            elseif child:IsA("CharacterMesh") then
                table.insert(v56, { child, "Parent", p54 });
                child.Parent = nil;
            end;
        end;

        for _, descendant in ipairs(p54:GetDescendants()) do
            if not (not descendant:IsA("Accessory") or (descendant:GetAttribute("Cfoldered") or (descendant:GetAttribute("EmoteProperty") or not descendant.Name:find("^#ACCESSORY_") and descendant.Name:find("^#"))) or onHead(descendant)) then
                table.insert(v56, { descendant, "Parent", descendant.Parent });
                descendant.Parent = nil;
            end;
        end;

        local v57 = {};
        local v58 = {};

        for _, child in ipairs(p55:GetChildren()) do
            local v59 = p54:FindFirstChild(child:GetAttribute("Limb") or "");

            if v59 and v59:IsA("BasePart") then
                if child:IsA("BasePart") then
                    local v60 = child:Clone();
                    local Attribute = child:GetAttribute("C0");
                    local Attribute2 = child:GetAttribute("C1");
                    local v61 = Attribute.Rotation * Attribute2.Rotation:Inverse();
                    local Size = child.Size;
                    local v62 = math.abs(v61.XVector.X) * Size.X + math.abs(v61.YVector.X) * Size.Y + math.abs(v61.ZVector.X) * Size.Z;
                    local v63 = math.abs(v61.XVector.Z) * Size.X + math.abs(v61.YVector.Z) * Size.Y + math.abs(v61.ZVector.Z) * Size.Z;

                    if not (v57[v59] or (v59.Size.X > v62 or v59.Size.Z > v63)) then
                        v57[v59] = true;
                        table.insert(v56, { v59, "Size", v59.Size });
                        v59.Size = Vector3.new(v59.Size.X * 0.9, v59.Size.Y, v59.Size.Z * 0.9);
                    end;

                    v60.CFrame = v59.CFrame * Attribute * Attribute2:Inverse();
                    local Instance_new_ret = Instance.new(child:GetAttribute("JointClass") == "Motor6D" and "Motor6D" or "Weld");
                    Instance_new_ret.Name = "OpryWear";
                    Instance_new_ret.Part0 = v59;
                    Instance_new_ret.Part1 = v60;
                    Instance_new_ret.C0 = Attribute;
                    Instance_new_ret.C1 = Attribute2;
                    v60.Parent = v59;
                    Instance_new_ret.Parent = v59;
                    table.insert(v58, v60);
                    table.insert(v58, Instance_new_ret);
                elseif child:IsA("Model") then
                    local v64 = child:Clone();
                    local ArmJoints = v64:FindFirstChild("ArmJoints");

                    if ArmJoints then
                        ArmJoints.Parent = nil;
                    end;

                    for _, descendant in ipairs(v64:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            require(game.ReplicatedStorage.Emotes.EmoteHelpers).paintLikeArm(descendant, v59);
                        end;
                    end;

                    v64.Parent = v59;
                    table.insert(v58, v64);

                    for _, v in ipairs(ArmJoints and ArmJoints:GetChildren() or {}) do
                        local v65 = v64:FindFirstChild(v:GetAttribute("Part1") or "", true);

                        if v65 then
                            local Motor6D = Instance.new("Motor6D");
                            Motor6D.Name = v.Name;
                            Motor6D.Part0 = v59;
                            Motor6D.Part1 = v65;
                            Motor6D.C0 = v.Value;
                            Motor6D.C1 = v:GetAttribute("C1");
                            Motor6D.Parent = v59;
                            table.insert(v58, Motor6D);
                        end;
                    end;
                end;
            end;
        end;

        table.insert(v56, {
            added = v58
        });

        return v56;
    end;

    local function undress(p66) -- Line: 361
        for i = #p66, 1, -1 do
            local u67 = p66[i];
            local v68;

            if u67.added then
                v68 = i;

                for _, v in ipairs(u67.added) do
                    v:Destroy();
                end;
            else
                pcall(function() -- Line: 369
                    -- upvalues: u67 (copy)
                    u67[1][u67[2]] = u67[3];
                end);
                v68 = i;
            end;
        end;
    end;

    local function makeCopy(u69, p70, p71, p72, p73) -- Line: 376
        -- upvalues: setJoints (copy), dress (copy)
        local success, result = pcall(function() -- Line: 377
            -- upvalues: u69 (copy)
            local Archivable = u69.Archivable;
            u69.Archivable = true;
            local v74 = u69:Clone();
            u69.Archivable = Archivable;

            return v74;
        end);

        if not (success and (result and result:FindFirstChild("HumanoidRootPart"))) then
            return nil;
        end;

        for _, child in ipairs(result:GetChildren()) do
            local v75 = child:IsA("BasePart") or child:IsA("Humanoid") or (child:IsA("Clothing") or child:IsA("ShirtGraphic") or (child:IsA("BodyColors") or child:IsA("CharacterMesh"))) or child:IsA("Accessory") and not (child:GetAttribute("Cfoldered") or child:GetAttribute("EmoteProperty")) and not child.Name:find("^#");

            if not v75 then
                child:Destroy();
            end;
        end;

        for _, descendant in ipairs(result:GetDescendants()) do
            if descendant:IsA("LuaSourceContainer") or (descendant:IsA("ForceField") or (descendant:IsA("BodyMover") or (descendant:IsA("Sound") or (descendant:IsA("BillboardGui") or (descendant:IsA("Highlight") or descendant:IsA("Constraint")))))) then
                descendant:Destroy();
            elseif descendant:IsA("BasePart") then
                descendant.Anchored = false;
                descendant.CanCollide = false;
                descendant.CanQuery = false;
                descendant.CanTouch = false;
                descendant.Massless = true;
                descendant.LocalTransparencyModifier = 0;
            end;
        end;

        local v76 = result:FindFirstChildOfClass("Humanoid");

        if v76 then
            v76.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            v76.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
            v76.EvaluateStateMachine = false;

            if not v76:FindFirstChildOfClass("Animator") then
                Instance.new("Animator", v76);
            end;
        end;

        setJoints(result, p70.Joints:FindFirstChild(p71));

        if not p73 then
            local v77 = p70.Outfits and p70.Outfits:FindFirstChild(p71);
            dress(result, v77);
        end;

        result.Name = p72;
        result.PrimaryPart = result.HumanoidRootPart;
        result.HumanoidRootPart.Anchored = true;

        return result;
    end;

    local function loadTrack(u78, p79) -- Line: 424
        if u78 then
            u78 = u78:FindFirstChildOfClass("Humanoid");
        end;

        if u78 then
            u78 = u78:FindFirstChildOfClass("Animator") or Instance.new("Animator", u78);
        end;

        if not u78 then
            return nil;
        end;

        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. tostring(p79);
        local success, result = pcall(function() -- Line: 432
            -- upvalues: u78 (copy), Animation (copy)
            return u78:LoadAnimation(Animation);
        end);

        if not (success and result) then
            return nil;
        end;

        result.Looped = false;
        result.Priority = Enum.AnimationPriority.Action4;

        return result;
    end;

    local function syncTrack(p80, p81, p82) -- Line: 443
        if not p80 then
            return;
        end;

        if not p82 then
            if p80.IsPlaying then
                p80:Stop(0);
            end;

            return;
        end;

        local math_max_ret = math.max(p80.Length - 0.001, 0);
        local math_min_ret = math.min(p81 / 60, math_max_ret);

        if p80.IsPlaying then
            if math.abs(p80.TimePosition - math_min_ret) > 0.05 then
                p80.TimePosition = math_min_ret;
            end;

            return;
        end;

        p80:Play(0, 1, 1);
        p80.TimePosition = math_min_ret;
    end;

    local function holdTrack(p83, p84) -- Line: 462
        if not p83 then
            return;
        end;

        if not p83.IsPlaying then
            p83:Play(0, 1, 0);
        end;

        if p83.Speed ~= 0 then
            p83:AdjustSpeed(0);
        end;

        local math_max_ret = math.max(p83.Length - 0.001, 0);
        p83.TimePosition = math.min(p84 / 60, math_max_ret);
    end;

    local function still(p85) -- Line: 475
        for _, descendant in ipairs(p85:GetDescendants()) do
            if descendant:IsA("BaseScript") then
                descendant:Destroy();
            elseif descendant:IsA("BasePart") then
                descendant.CanCollide = false;
                descendant.CanQuery = false;
                descendant.CanTouch = false;
                descendant.CollisionGroup = "untouchable";
            end;
        end;

        local v86 = p85:FindFirstChildOfClass("Humanoid");
        v86.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        v86.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
        p85.PrimaryPart = p85.HumanoidRootPart;
        p85.PrimaryPart.Anchored = true;
    end;

    local function loadFriend(u87, u88) -- Line: 493
        -- upvalues: Players (copy), still (copy)
        local os_clock_ret = os.clock();

        while u87 and (u87.Parent and (not u87:GetAttribute("Friend") and os.clock() - os_clock_ret < 10)) do
            task.wait(0.1);
        end;

        if u87 then
            u87 = u87:GetAttribute("Friend");
        end;

        if not u87 then
            return nil;
        end;

        local success, result = pcall(function() -- Line: 502
            -- upvalues: Players (ref), u87 (copy)
            return Players:CreateHumanoidModelFromDescriptionAsync(Players:GetHumanoidDescriptionFromUserIdAsync(u87), Enum.HumanoidRigType.R6);
        end);

        if not (success and result) then
            return nil;
        end;

        if not (result:FindFirstChild("HumanoidRootPart") and result:FindFirstChildOfClass("Humanoid")) then
            result:Destroy();

            return nil;
        end;

        still(result);
        result.Name = "OpryFriend";
        pcall(function() -- Line: 514
            -- upvalues: result (copy), u88 (copy)
            result:ScaleTo(u88);
        end);

        return result;
    end;

    local function outsider(u89, u90, u91, u92, u93) -- Line: 520
        -- upvalues: setJoints (copy), dress (copy), SoundService (copy), CFrame_new_ret2 (copy), loadTrack (copy), still (copy), loadFriend (copy), undress (copy), RunService (copy), u14 (copy), CFrame_new_ret (copy), holdTrack (copy)
        local u94 = setJoints(u89, u93.Joints:FindFirstChild("Player"));
        local v95 = u93.Outfits and u93.Outfits:FindFirstChild("Player");
        local u96 = dress(u89, v95);
        local u97 = false;
        local u98 = false;
        local u99 = nil;
        local Folder = Instance.new("Folder");
        Folder.Name = "OpryOutside_" .. u89.Name;
        Folder.Parent = workspace:FindFirstChild("Thrown") or workspace;
        local Attribute = u93:GetAttribute("MusicId");
        local u100;

        if Attribute and (tostring(Attribute) ~= "" and tostring(Attribute) ~= "0") then
            u100 = Instance.new("Sound");
            u100.Name = "OpryOutsideMusic";
            u100.SoundId = "rbxassetid://" .. tostring(Attribute):gsub("%D", "");
            u100.Volume = u93:GetAttribute("MusicOutsideVolume") or 0.5;
            u100.PlaybackSpeed = u93:GetAttribute("MusicSpeed") or 1;
            u100.RollOffMode = Enum.RollOffMode.Inverse;
            u100.RollOffMinDistance = 10;
            u100.RollOffMaxDistance = 85;
            u100.SoundGroup = SoundService:FindFirstChild("Sounds");
            game:GetService("CollectionService"):AddTag(u100, "EmoteMusic");
            u100.Parent = u90;
        else
            u100 = nil;
        end;

        local u101 = u93:GetAttribute("MusicOffset") or 0;
        local u102 = u93:GetAttribute("MusicSpeed") or 1;
        local u103 = nil;
        local u104 = nil;
        local u105 = nil;
        local u106 = nil;

        local function use(p107) -- Line: 547
            -- upvalues: u90 (copy), CFrame_new_ret2 (ref), Folder (copy), loadTrack (ref), u93 (copy), u103 (ref), u104 (ref), u106 (ref)
            p107:PivotTo(u90.CFrame * CFrame_new_ret2);
            p107.Parent = Folder;
            local v108 = loadTrack(p107, u93:GetAttribute("VyxelssAnim"));

            if not v108 then
                p107:Destroy();

                return;
            end;

            if u103 then
                u103:Destroy();
            end;

            u103 = p107;
            u104 = v108;
            u106 = nil;
        end;

        local v109 = u93.Performers.vyxelss:Clone();
        still(v109);
        use(v109);
        local Scale = v109:GetScale();
        task.spawn(function() -- Line: 564
            -- upvalues: loadFriend (ref), u91 (copy), Scale (copy), u97 (ref), u105 (ref)
            local v110 = loadFriend(u91, Scale);

            if v110 and u97 then
                v110:Destroy();

                return;
            end;

            u105 = v110;
        end);

        local function finish() -- Line: 572
            -- upvalues: u97 (ref), u99 (ref), Folder (copy), u100 (ref), u105 (ref), undress (ref), u96 (copy), u94 (copy)
            if u97 then
                return;
            end;

            u97 = true;

            if u99 then
                u99:Disconnect();
            end;

            Folder:Destroy();

            if u100 then
                u100:Destroy();
            end;

            if u105 then
                u105:Destroy();
            end;

            undress(u96);

            for i, v in pairs(u94) do
                if i.Parent then
                    i.C1 = v;
                end;
            end;
        end;

        u99 = RunService.Heartbeat:Connect(function() -- Line: 594
            -- upvalues: u89 (copy), u90 (copy), u91 (copy), finish (copy), u92 (copy), u98 (ref), u14 (ref), u100 (ref), u102 (copy), u101 (copy), u105 (ref), use (copy), u103 (ref), CFrame_new_ret (ref), CFrame_new_ret2 (ref), u106 (ref), holdTrack (ref), u104 (ref)
            if not (u89.Parent and (u90.Parent and (not u91 or u91.Parent))) then
                finish();

                return;
            end;

            if u92.IsPlaying then
                u98 = true;
            elseif u98 then
                finish();

                return;
            end;

            local v111 = u92.TimePosition * 60;
            local v112 = u98 and u14.vyxelss;

            if v112 then
                if v112[1] <= v111 then
                    v112 = v111 < v112[2];
                else
                    v112 = false;
                end;
            end;

            if u100 and (u98 and u100.IsLoaded) then
                local v113 = v111 / 60 * u102 + u101;

                if v113 >= 0 and v113 < u100.TimeLength then
                    if u100.IsPlaying then
                        if math.abs(u100.TimePosition - v113) > 0.3 then
                            u100.TimePosition = v113;
                        end;
                    else
                        u100.TimePosition = v113;
                        u100:Play();
                    end;
                end;
            end;

            if u105 and not v112 then
                local v114 = u105;
                u105 = nil;
                use(v114);
            end;

            if u103 then
                local v115 = u90.CFrame * (v112 and CFrame_new_ret or CFrame_new_ret2);

                if v115 ~= u106 then
                    u106 = v115;
                    u103:PivotTo(v115);
                end;

                if v112 then
                    holdTrack(u104, v111);

                    return;
                end;

                if u104.IsPlaying then
                    u104:Stop(0);
                end;
            end;
        end);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p116) -- Line: 639, Name: StartupFunction
            -- upvalues: script (copy), Players (copy), outsider (copy), Lighting (copy), eval (copy), u13 (copy), makeCopy (copy), loadTrack (copy), u2 (copy), CFrame_new_ret3 (copy), u9 (copy), u10 (copy), loadFriend (copy), Color3_fromRGB_ret6 (copy), u11 (copy), u12 (copy), u3 (copy), NumberSequence_new_ret (copy), Color3_fromRGB_ret7 (copy), TextService (copy), Bodoni (copy), Font_new_ret (copy), Color3_fromRGB_ret4 (copy), holdTrack (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), u18 (copy), u4 (copy), u8 (copy), SoundService (copy), TweenService (copy), RunService (copy), u14 (copy), Color3_fromRGB_ret5 (copy), syncTrack (copy), u16 (copy), u17 (copy)
            local Char = p116.Char;
            local Bind = p116.Bind;
            local RealAnim = p116.RealAnim;
            local u117;

            if Char then
                u117 = Char:FindFirstChild("HumanoidRootPart");
            else
                u117 = Char;
            end;

            local Opry = script.RealAssets:FindFirstChild("Opry");

            if not (u117 and (RealAnim and Opry)) then
                return;
            end;

            local LocalPlayer = Players.LocalPlayer;
            local u118 = LocalPlayer.Character == Char;

            if not u118 then
                outsider(Char, u117, Bind, RealAnim, Opry);

                return;
            end;

            local Data = require(Opry.Data);
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v119 = workspace:FindFirstChild("Thrown") or workspace;
            local CFrame_new_ret4 = CFrame.new(Vector3.new(9000, 500, -9000));
            local CFrame2 = u117.CFrame;
            local v120 = CFrame2.LookVector * Vector3.new(1, 0, 1);
            local v121;

            if v120.Magnitude < 0.01 then
                v121 = CFrame.new(CFrame2.Position);
            else
                v121 = CFrame.lookAt(CFrame2.Position, CFrame2.Position + v120.Unit);
            end;

            local u122 = CFrame_new_ret4 * v121.Rotation;
            local u123 = u122;
            local u124 = {};

            for _, v in ipairs(Data.Tracks) do
                u124[v.Target] = u124[v.Target] or {};
                u124[v.Target][v.Prop] = v.Keys;
            end;

            local v125 = Lighting.LightingStyle ~= Enum.LightingStyle.Realistic;

            local function lightDirAt(p126, p127) -- Line: 665
                -- upvalues: Opry (copy), u124 (copy), eval (ref)
                local v128 = Opry.Set:FindFirstChild(p126);
                local v129;

                if v128 then
                    v129 = v128:FindFirstChildWhichIsA("Light");
                else
                    v129 = v128;
                end;

                if not v129 then
                    return nil;
                end;

                local v130 = u124["Set." .. p126];

                return (v130 and (v130.CFrame and eval(v130.CFrame, p127)) or v128.CFrame):VectorToWorldSpace(Vector3.fromNormalId(v129.Face));
            end;

            if v125 then
                local v131 = Vector3.new(0, 0, 0);

                for i, v in pairs(u13) do
                    v131 = v131 + (lightDirAt(i, v) or Vector3.new(0, 0, 0));
                end;

                if v131.Magnitude > 0.1 then
                    u122 = u122 * CFrame.fromRotationBetweenVectors(-v131.Unit, Vector3.new(0, 1, 0));
                end;

                for i, v in pairs(u124) do
                    if i:match("^Set%.") and v.Angle then
                        local table_clone_ret = table.clone(v.Angle);

                        for i2, v2 in ipairs(table_clone_ret) do
                            if v2[2] == 0 then
                                table_clone_ret[i2] = {
                                    v2[1],
                                    30,
                                    v2[3],
                                    v2[4]
                                };
                            end;
                        end;

                        v.Angle = table_clone_ret;
                    end;
                end;
            end;

            u124.ColorCorrection = u124.ColorCorrection or {};
            u124.ColorCorrection.Saturation = { { 0, 0, "Constant" }, { 784, -1, "Constant" } };
            u124.ColorCorrection.Brightness = { { 0, 0.1, "Constant" }, { 784, 0.2, "Constant" } };
            u124.ScreenCover = u124.ScreenCover or {};
            local table_clone_ret = table.clone(u124.ScreenCover.BackgroundTransparency or { { 0, 1, "Constant" } });

            for i, v in ipairs(table_clone_ret) do
                if v[1] >= 445 and v[1] <= 460 then
                    table_clone_ret[i] = {
                        v[1] + 12,
                        v[2],
                        v[3],
                        v[4]
                    };
                end;
            end;

            table.insert(table_clone_ret, { 781, 1 });
            table.insert(table_clone_ret, { 782, 0.3 });
            table.insert(table_clone_ret, { 804, 1, "Constant" });
            u124.ScreenCover.BackgroundTransparency = table_clone_ret;
            local Folder = Instance.new("Folder");
            Folder.Name = "Opry_" .. Char.Name;
            Folder.Parent = v119;
            local u132 = makeCopy(Char, Opry, "Player", "OpryActor");

            if not u132 then
                Folder:Destroy();

                return;
            end;

            local HumanoidRootPart = u132.HumanoidRootPart;
            local u133 = u132:FindFirstChild("Head") or HumanoidRootPart;
            u132:PivotTo(u122);
            u132.Parent = Folder;
            local u134 = loadTrack(u132, Opry:GetAttribute("PlayerAnim"));
            local u135 = makeCopy(Char, Opry, "Double", "OpryDouble", true);
            local u136;

            if u135 then
                for _, descendant in ipairs(u135:GetDescendants()) do
                    if descendant:IsA("Accessory") and u2[descendant.AccessoryType] then
                        descendant:Destroy();
                    end;
                end;

                u135:PivotTo(u122 * CFrame.new(0, -500, 0));
                u135.Parent = Folder;
                u136 = loadTrack(u135, Opry:GetAttribute("DoubleAnim"));
                local HumanoidRootPart2 = u135:FindFirstChild("HumanoidRootPart");

                if HumanoidRootPart2 then
                    local Attachment = Instance.new("Attachment");
                    Attachment.Name = "OpryDoubleLight";
                    Attachment.CFrame = CFrame_new_ret3;
                    local SpotLight = Instance.new("SpotLight");
                    SpotLight.Face = Enum.NormalId.Back;
                    SpotLight.Shadows = false;
                    local v137 = v125 and u9 or u10;
                    SpotLight.Angle = v137.angle;
                    SpotLight.Range = v137.range;
                    SpotLight.Brightness = v137.brightness;
                    SpotLight.Parent = Attachment;
                    Attachment.Parent = HumanoidRootPart2;
                end;
            else
                u136 = nil;
            end;

            local u138 = Opry.Performers.vyxelss:Clone();
            u138.HumanoidRootPart.Anchored = true;
            u138:PivotTo(u122 * CFrame.new(0, -500, 0));
            u138.Parent = Folder;
            local u139 = loadTrack(u138, Opry:GetAttribute("VyxelssAnim"));
            local Scale = u138:GetScale();
            local u140 = nil;
            task.spawn(function() -- Line: 759
                -- upvalues: loadFriend (ref), Bind (copy), Scale (copy), Folder (copy), u140 (ref)
                local v141 = loadFriend(Bind, Scale);

                if not v141 then
                    return;
                end;

                if Folder.Parent then
                    u140 = v141;

                    return;
                end;

                v141:Destroy();
            end);
            local u142 = Opry.Performers.hq:Clone();
            u142:PivotTo(u122 * CFrame.new(0, -500, 0));
            u142.Parent = Folder;
            local u143 = {};
            local u144 = false;

            local function hidePlayer(p145) -- Line: 776
                -- upvalues: u144 (ref), u132 (copy), u143 (copy)
                if p145 == u144 then
                    return;
                end;

                u144 = p145;

                if p145 then
                    for _, descendant in ipairs(u132:GetDescendants()) do
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            u143[descendant] = true;
                            descendant.LocalTransparencyModifier = 1;
                        end;
                    end;

                    return;
                end;

                for i in pairs(u143) do
                    if i.Parent then
                        i.LocalTransparencyModifier = 0;
                    end;
                end;

                table.clear(u143);
            end;

            local u146 = {};

            for _, descendant in ipairs(u132:GetDescendants()) do
                if descendant:IsA("Accessory") and u2[descendant.AccessoryType] then
                    for _, descendant2 in ipairs(descendant:GetDescendants()) do
                        if descendant2:IsA("BasePart") then
                            table.insert(u146, descendant2);
                        end;
                    end;
                end;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.Name = "OpryRimFill";
            Attachment.Position = Vector3.new(3, 0.6, -2.5);
            local PointLight = Instance.new("PointLight");
            PointLight.Range = 8;
            PointLight.Brightness = 0.6;
            PointLight.Color = Color3_fromRGB_ret6;
            PointLight.Shadows = false;
            PointLight.Enabled = false;
            PointLight.Parent = Attachment;
            Attachment.Parent = u133;
            local u147 = false;

            local function setRimHide(p148) -- Line: 820
                -- upvalues: u147 (ref), PointLight (copy), u146 (copy), u144 (ref)
                if p148 == u147 then
                    return;
                end;

                u147 = p148;
                PointLight.Enabled = p148;

                for _, v in ipairs(u146) do
                    if v.Parent then
                        v.LocalTransparencyModifier = (p148 or u144) and 1 or 0;
                    end;
                end;
            end;

            local u149 = nil;
            local u150 = nil;
            local u151 = nil;
            local u152 = nil;
            local u153 = nil;
            local u154 = nil;
            local u155 = {};
            local u156 = {};
            local u157 = {};
            local u158, u159, u160;

            if u118 then
                local v161 = Opry.Set:Clone();

                for _, descendant in ipairs(v161:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.CFrame = u122 * descendant.CFrame;
                        descendant.Anchored = true;
                        descendant.CanCollide = false;
                        descendant.CanQuery = false;
                        descendant.CanTouch = false;
                    end;
                end;

                for _, child in ipairs(v161:GetChildren()) do
                    if child:IsA("BasePart") and child.Name ~= "Part" then
                        u156[child.Name] = child;
                    end;
                end;

                if v125 then
                    for _, descendant in ipairs(v161:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CastShadow = false;
                        elseif descendant:IsA("SurfaceLight") and descendant.Angle == 0 then
                            descendant.Angle = 30;
                        end;
                    end;

                    for i, v in pairs(u11) do
                        local v162 = u156[i] and u156[i]:FindFirstChildWhichIsA("Light");

                        if v162 then
                            v162.Brightness = v162.Brightness * v;
                            local v163 = u124["Set." .. i .. "." .. v162.Name];

                            if v163 and v163.Brightness then
                                local table_clone_ret2 = table.clone(v163.Brightness);
                                local v164 = v;

                                for i2, v2 in ipairs(table_clone_ret2) do
                                    table_clone_ret2[i2] = {
                                        v2[1],
                                        v2[2] * v164,
                                        v2[3],
                                        v2[4]
                                    };
                                end;

                                v163.Brightness = table_clone_ret2;
                            end;
                        end;
                    end;

                    for i, v in pairs(u12) do
                        local v165 = u156[i];
                        v165 = v165;
                        local v166;

                        if v165 then
                            v166 = v165:FindFirstChildWhichIsA("Light");
                        else
                            v166 = v165;
                        end;

                        if v166 then
                            local v167 = u124["Set." .. i .. "." .. v166.Name];
                            local v168 = {
                                part = v165,
                                light = v166,
                                k = v.k,
                                from = v.from,
                                to = v.to,
                                cam = v.cam
                            };
                            v167 = v167;
                            local v169;

                            if v167 then
                                v169 = v167.Enabled;
                            end;

                            v168.enKeys = v169;
                            v167 = v167;
                            local v170;

                            if v167 then
                                v170 = v167.Brightness;
                            else
                                v170 = v167;
                            end;

                            v168.bKeys = v170;
                            v168.en0 = v166.Enabled;
                            v168.b0 = v166.Brightness;
                            table.insert(u157, v168);

                            if v167 then
                                v167.Enabled = nil;
                            end;

                            v166.Enabled = false;
                        end;
                    end;
                end;

                v161.Parent = Folder;
                u158 = Opry.PlayerHighlight:Clone();
                u158.Adornee = u132;
                u158.Parent = Folder;

                if u135 then
                    u152 = Opry.DoubleHighlight:Clone();
                    u152.Adornee = u135;
                    u152.Parent = Folder;
                end;

                local Lighting2 = Opry.Lighting;

                for i, v in pairs(Lighting2:GetAttributes()) do
                    local success, result = pcall(function() -- Line: 913
                        -- upvalues: Lighting (ref), i (copy)
                        return Lighting[i];
                    end);

                    if success then
                        u155[i] = result;
                        pcall(function() -- Line: 918
                            -- upvalues: Lighting (ref), i (copy), v (copy)
                            Lighting[i] = v;
                        end);
                    end;
                end;

                for _, v in ipairs({ "Ambient", "OutdoorAmbient" }) do
                    if u155[v] == nil then
                        u155[v] = Lighting[v];
                    end;
                end;

                u159 = Lighting.Ambient;
                u160 = Lighting.OutdoorAmbient;

                if v125 then
                    for _, v in ipairs({ "Brightness", "ClockTime", "GeographicLatitude", "EnvironmentDiffuseScale", "EnvironmentSpecularScale" }) do
                        if u155[v] == nil then
                            u155[v] = Lighting[v];
                        end;
                    end;

                    Lighting.Brightness = 0;
                    Lighting.EnvironmentDiffuseScale = 0;
                    Lighting.EnvironmentSpecularScale = 0;
                end;

                u155.__parked = {};
                u155.__added = {};

                for _, child in ipairs(Lighting2:GetChildren()) do
                    local v171;

                    if child:IsA("Sky") or (child:IsA("Atmosphere") or child:IsA("SunRaysEffect")) then
                        v171 = child;

                        for _, child2 in ipairs(Lighting:GetChildren()) do
                            if child2.ClassName == v171.ClassName then
                                table.insert(u155.__parked, child2);
                                child2.Parent = nil;
                            end;
                        end;
                    else
                        v171 = child;
                    end;

                    local v172 = v171:Clone();
                    v172.Name = "Opry_" .. v171.Name;
                    v172.Parent = Lighting;
                    table.insert(u155.__added, v172);

                    if v171:IsA("ColorCorrectionEffect") then
                        u151 = v172;
                    end;
                end;

                local v173 = {};

                for _, v in ipairs(u155.__added) do
                    v173[v] = true;
                end;

                for _, v in ipairs({ Lighting, workspace_CurrentCamera }) do
                    local v174 = v;

                    for _, child in ipairs(v:GetChildren()) do
                        if child:IsA("PostEffect") and not v173[child] then
                            table.insert(u155.__parked, { child, v174 });
                            child.Parent = nil;
                        end;
                    end;
                end;

                local v175 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

                if v175 then
                    u149 = Instance.new("ScreenGui");
                    u149.Name = "OpryScreen";
                    u149.IgnoreGuiInset = true;
                    u149.ResetOnSpawn = false;
                    u149.DisplayOrder = 900;
                    u149.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
                    u150 = Instance.new("Frame");
                    u150.Size = UDim2.fromScale(1, 1);
                    u150.BorderSizePixel = 0;
                    u150.BackgroundTransparency = 1;
                    u150.ZIndex = 5;
                    u150.Parent = u149;
                    u153 = Instance.new("ImageLabel");
                    u153.Name = "OpryVignette";
                    u153.Image = "rbxassetid://17464258529";
                    u153.ImageColor3 = Color3.new(0, 0, 0);
                    u153.ImageTransparency = 0.05;
                    u153.BackgroundTransparency = 1;
                    u153.AnchorPoint = Vector2.zero;
                    u153.Position = UDim2.fromScale(0, 0);
                    u153.Size = UDim2.fromScale(1, 1);
                    u153.ScaleType = Enum.ScaleType.Stretch;
                    u153.ZIndex = 10;
                    u153.Parent = u149;
                    u149.Parent = v175;
                end;

                pcall(shared.SetCore, false, nil, true);
            else
                u160 = nil;
                u159 = nil;
                u158 = nil;
            end;

            local BlurEffect = Instance.new("BlurEffect");
            BlurEffect.Name = "Opry_Smear";
            BlurEffect.Size = 0;
            BlurEffect.Parent = Lighting;
            table.insert(u155.__added, BlurEffect);

            local function nameText(p176) -- Line: 1008
                -- upvalues: LocalPlayer (copy)
                if p176 == "@NAME" then
                    p176 = string.upper(LocalPlayer.DisplayName) or p176;
                end;

                return p176;
            end;

            local function buildPhoto(p177, p178, p179) -- Line: 1012
                -- upvalues: makeCopy (ref), Char (copy), Opry (copy), u3 (ref), NumberSequence_new_ret (ref), Color3_fromRGB_ret7 (ref), u149 (ref), loadTrack (ref)
                local v180 = makeCopy(Char, Opry, "Player", p177 .. "Model");

                if not v180 then
                    return nil;
                end;

                local Frame = Instance.new("Frame");
                Frame.Name = p177;
                Frame.AnchorPoint = Vector2.new(0.5, 0.5);
                Frame.BackgroundTransparency = 1;
                Frame.Visible = false;
                Frame.ZIndex = p178;
                local CanvasGroup = Instance.new("CanvasGroup");
                CanvasGroup.Size = UDim2.fromScale(1, 1);
                CanvasGroup.BackgroundTransparency = 1;
                CanvasGroup.Parent = Frame;
                local v181 = u3[p178];
                local v182, v183, v184;

                if v181 and v181.hard then
                    v182 = CanvasGroup;
                    v183 = nil;
                    v184 = nil;
                else
                    v184 = Instance.new("UIGradient");
                    v184.Rotation = 90;
                    v184.Transparency = NumberSequence_new_ret;
                    v184.Parent = CanvasGroup;
                    v182 = Instance.new("CanvasGroup");
                    v182.Size = UDim2.fromScale(1, 1);
                    v182.BackgroundTransparency = 1;
                    v182.Parent = CanvasGroup;
                    v183 = Instance.new("UIGradient");
                    v183.Transparency = NumberSequence_new_ret;
                    v183.Parent = v182;
                end;

                local Frame2 = Instance.new("Frame");
                Frame2.Size = UDim2.fromScale(1, 1);
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = 1;
                Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
                Frame2.Parent = v182;
                local UIGradient = Instance.new("UIGradient");
                UIGradient.Rotation = 90;
                UIGradient.Parent = Frame2;
                local v185 = {};

                for i = 1, 3 do
                    local Frame3 = Instance.new("Frame");
                    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
                    Frame3.BorderSizePixel = 0;
                    Frame3.ZIndex = 2;
                    Frame3.Visible = false;
                    local UICorner = Instance.new("UICorner");
                    UICorner.CornerRadius = UDim.new(0, 0);
                    UICorner.Parent = Frame3;
                    Frame3.Parent = v182;
                    v185[i] = {
                        frame = Frame3,
                        corner = UICorner
                    };
                    local _ = i;
                end;

                local TextLabel = Instance.new("TextLabel");
                TextLabel.AnchorPoint = Vector2.new(0.5, 0);
                TextLabel.Position = UDim2.fromScale(0.5, 0.02);
                TextLabel.Size = UDim2.fromScale(0.92, 0.24);
                TextLabel.BackgroundTransparency = 1;
                TextLabel.Font = Enum.Font.Bodoni;
                TextLabel.TextScaled = true;
                TextLabel.ZIndex = 3;
                TextLabel.Visible = false;
                TextLabel.Parent = v182;
                local ViewportFrame = Instance.new("ViewportFrame");
                ViewportFrame.Size = UDim2.fromScale(1, 1);
                ViewportFrame.BackgroundTransparency = 1;
                ViewportFrame.Ambient = Color3_fromRGB_ret7;
                ViewportFrame.LightColor = Color3.new(1, 1, 1);
                ViewportFrame.LightDirection = Vector3.new(-0.3, -0.6, -1);
                ViewportFrame.ZIndex = 4;
                ViewportFrame.Parent = v182;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.AnchorPoint = Vector2.new(0, 1);
                TextLabel2.Position = UDim2.fromScale(0.08, 0.95);
                TextLabel2.Size = UDim2.fromScale(0.5, 0.08);
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.Font = Enum.Font.GothamBold;
                TextLabel2.TextScaled = true;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.ZIndex = 5;
                TextLabel2.Visible = false;
                TextLabel2.Parent = v182;
                local Frame3 = Instance.new("Frame");
                Frame3.BackgroundTransparency = 1;
                Frame3.Size = UDim2.fromOffset(468, 600);
                Frame3.ZIndex = 5;
                Frame3.Visible = false;
                Frame3.Parent = v182;
                local UIScale = Instance.new("UIScale");
                UIScale.Parent = Frame3;
                local Frame4 = Instance.new("Frame");
                Frame4.BackgroundTransparency = 1;
                Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
                Frame4.Size = UDim2.fromOffset(180, 588);
                Frame4.Position = UDim2.fromOffset(393.12, 300);
                Frame4.ZIndex = 5;
                Frame4.Parent = Frame3;
                local UIScale2 = Instance.new("UIScale");
                UIScale2.Parent = Frame4;
                local WorldModel = Instance.new("WorldModel");
                WorldModel.Parent = ViewportFrame;
                v180:PivotTo(CFrame.new());
                v180.Parent = WorldModel;
                local Camera = Instance.new("Camera");
                Camera.FieldOfView = 38;
                Camera.Parent = ViewportFrame;
                ViewportFrame.CurrentCamera = Camera;
                Frame.Parent = p179 or u149;

                return {
                    idx = -1,
                    holder = Frame,
                    outer = CanvasGroup,
                    gx = v183,
                    gy = v184,
                    bgGrad = UIGradient,
                    shapes = v185,
                    title = TextLabel,
                    caption = TextLabel2,
                    sideBox = Frame3,
                    sideScale = UIScale,
                    sideLine = Frame4,
                    lineScale = UIScale2,
                    vp = ViewportFrame,
                    model = v180,
                    vcam = Camera,
                    track = loadTrack(v180, Opry:GetAttribute("PlayerAnim"))
                };
            end;

            local function layoutSide(p186, p187) -- Line: 1140
                -- upvalues: TextService (ref), Bodoni (ref), Font_new_ret (ref), Color3_fromRGB_ret4 (ref)
                if p186.sideText == p187 then
                    return;
                end;

                p186.sideText = p187;

                for _, child in ipairs(p186.sideLine:GetChildren()) do
                    if child:IsA("TextLabel") then
                        child:Destroy();
                    end;
                end;

                local v188 = {};
                local v189 = {};
                local v190 = 0;

                for _, v in utf8.codes(p187) do
                    local utf8_char_ret = utf8.char(v);
                    local X = TextService:GetTextSize(utf8_char_ret, 100, Bodoni, Vector2.new(10000, 10000)).X;
                    table.insert(v188, utf8_char_ret);
                    table.insert(v189, X);
                    v190 = v190 + X;
                end;

                if #v188 == 0 then
                    return;
                end;

                local v191 = 58800 / (v190 + (#v188 - 1) * 16);
                local v192 = v191 / 100;
                local v193 = 0;

                for i, v in ipairs(v188) do
                    local v194 = v189[i] * v192;

                    if v ~= " " then
                        local TextLabel = Instance.new("TextLabel");
                        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                        TextLabel.Size = UDim2.fromOffset(v194 + 2, v191 * 1.1);
                        TextLabel.Position = UDim2.fromOffset(90, v193 + v194 / 2);
                        TextLabel.Rotation = 90;
                        TextLabel.BackgroundTransparency = 1;
                        TextLabel.FontFace = Font_new_ret;
                        TextLabel.TextSize = math.min(100, v191);
                        TextLabel.Text = v;
                        TextLabel.TextColor3 = Color3_fromRGB_ret4;
                        TextLabel.ZIndex = 5;
                        TextLabel.Parent = p186.sideLine;
                    end;

                    v193 = v193 + (v194 + v191 * 0.16);
                end;
            end;

            local function applyLook(p195, p196, p197, p198, p199, p200) -- Line: 1185
                -- upvalues: u3 (ref), LocalPlayer (copy), layoutSide (copy), workspace_CurrentCamera (copy), holdTrack (ref), HumanoidRootPart (copy)
                local v201 = u3[p196];

                if p195.idx ~= p196 then
                    p195.idx = p196;
                    p195.poseFrame = p197;
                    p195.bgGrad.Color = ColorSequence.new(v201.bg, v201.bg2 or v201.bg);

                    if p195.gx then
                        p195.gx.Enabled = not v201.hard;
                    end;

                    if p195.gy then
                        p195.gy.Enabled = not v201.hard;
                    end;

                    for i, v in ipairs(p195.shapes) do
                        local v202 = v201.shapes and v201.shapes[i];
                        v.frame.Visible = v202 ~= nil;

                        if v202 then
                            v.frame.Position = UDim2.fromScale(v202[1], v202[2]);
                            v.frame.Size = UDim2.fromScale(v202[3], v202[4]);
                            v.frame.BackgroundColor3 = v202[5];
                            v.frame.Rotation = v202[6] or 0;
                            v.frame.BackgroundTransparency = v202[7] or 0;
                            v.corner.CornerRadius = UDim.new(v202[8] and 0.5 or 0, 0);
                        end;
                    end;

                    p195.title.Visible = v201.title ~= nil;

                    if v201.title then
                        local title = p195.title;
                        local title2 = v201.title;

                        if title2 == "@NAME" then
                            title2 = string.upper(LocalPlayer.DisplayName) or title2;
                        end;

                        title.Text = title2;
                        p195.title.TextColor3 = v201.titleColor or Color3.new(1, 1, 1);
                    end;

                    p195.caption.Visible = v201.caption ~= nil;

                    if v201.caption then
                        p195.caption.Text = v201.caption;
                        p195.caption.TextColor3 = v201.captionColor or Color3.new(1, 1, 1);
                    end;

                    p195.sideBox.Visible = v201.side ~= nil;

                    if v201.side then
                        local side = v201.side;

                        if side == "@NAME" then
                            side = string.upper(LocalPlayer.DisplayName) or side;
                        end;

                        layoutSide(p195, side);
                    end;

                    p195.vp.ImageColor3 = v201.tint or Color3.new(1, 1, 1);
                    p195.holder.Rotation = v201.roll or 0;
                end;

                if p195.sideBox.Visible and (p200 and (p198 and p199)) then
                    local v203 = p200 / 600;

                    if p195.sideScale.Scale ~= v203 then
                        p195.sideScale.Scale = v203;
                    end;

                    local ViewportSize = workspace_CurrentCamera.ViewportSize;
                    local math_rad_ret = math.rad(v201.roll or 0);
                    local math_cos_ret = math.cos(math_rad_ret);
                    local math_max_ret = math.max(math_cos_ret, 0.2);
                    local v204 = 0.98 * p200;
                    local math_min_ret = math.min(1, 0.95 * ViewportSize.Y / (v204 * math_max_ret));

                    if p195.lineScale.Scale ~= math_min_ret then
                        p195.lineScale.Scale = math_min_ret;
                    end;

                    local math_max_ret2 = math.max(0, (p200 - v204 * math_min_ret) / 2);
                    local v205 = (ViewportSize.Y / 2 - p199 - 0.33999999999999997 * p200 * 0.78 * math.sin(math_rad_ret)) / math_max_ret;
                    local math_clamp_ret = math.clamp(v205, -math_max_ret2, math_max_ret2);
                    p195.sideLine.Position = UDim2.fromOffset(393.12, (p200 / 2 + math_clamp_ret) / v203);
                end;

                holdTrack(p195.track, p195.poseFrame or p197);
                local HumanoidRootPart2 = p195.model:FindFirstChild("HumanoidRootPart");
                local Head = p195.model:FindFirstChild("Head");

                if HumanoidRootPart2 and Head then
                    local v206 = HumanoidRootPart2.CFrame * HumanoidRootPart.CFrame:Inverse();
                    local v207 = workspace_CurrentCamera:ViewportPointToRay(p198, p199);
                    local v208 = v206 * workspace_CurrentCamera.CFrame.Position;
                    local v209 = v206:VectorToWorldSpace(v207.Direction);
                    local v210 = v206:VectorToWorldSpace(workspace_CurrentCamera.CFrame.UpVector);
                    local CFrame_lookAt_ret = CFrame.lookAt(v208, v208 + v209, v210);
                    local CFrame_new_ret5 = CFrame.new(Head.Position);
                    local v211 = CFrame_new_ret5 * CFrame.Angles(0, math.rad(v201.turn or 0), 0) * CFrame_new_ret5:Inverse() * CFrame_lookAt_ret;

                    if v201.tilt then
                        v211 = CFrame_new_ret5 * CFrame.fromAxisAngle(v211.RightVector, (math.rad(v201.tilt))) * CFrame_new_ret5:Inverse() * v211;
                    end;

                    if v201.spin then
                        v211 = v211 * CFrame.Angles(0, 0, (math.rad(v201.spin)));
                    end;

                    p195.vcam.CFrame = v211;
                    p195.camCF = v211;
                    local v212 = Head.Position - v211.Position;

                    if v212.Magnitude > 0.01 then
                        p195.vp.LightDirection = (v212.Unit + Vector3.new(0, -0.35, 0)).Unit;
                    end;

                    local math_max_ret = math.max(workspace_CurrentCamera.ViewportSize.Y, 1);
                    local vcam = p195.vcam;
                    local v213 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
                    local v214 = math.tan(v213) * p200 / math_max_ret;
                    local v215 = math.atan(v214) * 2;
                    local math_deg_ret = math.deg(v215);
                    vcam.FieldOfView = math.clamp(math_deg_ret, 1, 120);
                end;
            end;

            local u216 = nil;
            local u217 = {};
            local u218 = 1;

            if u149 then
                u216 = Instance.new("Frame");
                u216.Name = "OpryPhotos";
                u216.Size = UDim2.fromScale(1, 1);
                u216.BackgroundTransparency = 1;
                u216.ZIndex = 1;
                u216.Parent = u149;
            end;

            local function buildNextPhoto() -- Line: 1284
                -- upvalues: u218 (ref), buildPhoto (copy), u216 (ref), u217 (copy)
                local v219 = u218;
                u218 = u218 + 1;
                local v220 = buildPhoto("OpryPhoto" .. v219, v219, u216);

                if v220 then
                    v220.settle = 0;
                    u217[v219] = v220;
                end;
            end;

            local u221 = nil;

            if u149 then
                local v222 = makeCopy(Char, Opry, "Player", "OpryStripModel");

                if v222 then
                    local Frame = Instance.new("Frame");
                    Frame.Name = "OpryStrip";
                    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
                    Frame.Position = UDim2.fromScale(0.5, 0.5);
                    Frame.Size = UDim2.fromScale(1, 1);
                    Frame.BackgroundTransparency = 1;
                    Frame.ClipsDescendants = true;
                    Frame.ZIndex = 3;
                    Frame.Visible = false;
                    local ViewportFrame = Instance.new("ViewportFrame");
                    ViewportFrame.AnchorPoint = Vector2.new(0.5, 0.5);
                    ViewportFrame.Position = UDim2.fromScale(0.5, 0.5);
                    ViewportFrame.BackgroundColor3 = Color3_fromRGB_ret;
                    ViewportFrame.BackgroundTransparency = 0;
                    ViewportFrame.BorderSizePixel = 0;
                    ViewportFrame.Ambient = Color3_fromRGB_ret2;
                    ViewportFrame.LightColor = Color3_fromRGB_ret3;
                    ViewportFrame.Parent = Frame;
                    local WorldModel = Instance.new("WorldModel");
                    WorldModel.Parent = ViewportFrame;
                    v222:PivotTo(u123 * CFrame.new(0, -500, 0));
                    v222.Parent = WorldModel;
                    local Camera = Instance.new("Camera");
                    Camera.Parent = ViewportFrame;
                    ViewportFrame.CurrentCamera = Camera;
                    Frame.Parent = u149;
                    u221 = {
                        clip = Frame,
                        vp = ViewportFrame,
                        model = v222,
                        cam = Camera,
                        track = loadTrack(v222, Opry:GetAttribute("PlayerAnim"))
                    };
                end;
            end;

            local function updateStrip(p223) -- Line: 1328
                -- upvalues: u221 (ref), u124 (copy), u123 (copy), eval (ref), workspace_CurrentCamera (copy), u18 (ref)
                if not u221 then
                    return;
                end;

                local Camera = u124.Camera;

                if not u221.ready then
                    u221.ready = true;
                    local v224 = u124.Player and u124.Player.CFrame;

                    if v224 then
                        u221.model:PivotTo(u123 * eval(v224, 232));
                    end;

                    if Camera and Camera.CFrame then
                        u221.cam.CFrame = u123 * eval(Camera.CFrame, 232);
                    end;

                    u221.vp.LightDirection = (-u221.cam.CFrame.LookVector * Vector3.new(1, 0, 1) + Vector3.new(0, 0.15, 0)).Unit;
                end;

                local track = u221.track;

                if track then
                    if not track.IsPlaying then
                        track:Play(0, 1, 0);
                    end;

                    if track.Speed ~= 0 then
                        track:AdjustSpeed(0);
                    end;

                    local math_max_ret = math.max(track.Length - 0.001, 0);
                    track.TimePosition = math.min(3.8666666666666667, math_max_ret);
                end;

                if p223 < 446 then
                    u221.clip.Visible = false;

                    return;
                end;

                if p223 >= 456 then
                    u221.clip.Visible = false;

                    return;
                end;

                if Camera and Camera.FieldOfView then
                    local v225 = eval(Camera.FieldOfView, 232);
                    local ViewportSize = workspace_CurrentCamera.ViewportSize;
                    local v226 = ViewportSize.X / math.max(ViewportSize.Y, 1);

                    if v226 > 2 then
                        local v227 = math.rad(v225) / 2;
                        local v228 = math.tan(v227) * 2 / v226;
                        local v229 = math.atan(v228) * 2;
                        v225 = math.deg(v229);
                    end;

                    u221.cam.FieldOfView = v225;
                end;

                local v230 = eval(u18, p223 - 446);
                local math_max_ret = math.max(v230, 0);
                u221.clip.Size = UDim2.fromScale(math_max_ret, 1);
                u221.vp.Size = UDim2.fromOffset(workspace_CurrentCamera.ViewportSize.X, workspace_CurrentCamera.ViewportSize.Y);
                u221.clip.Visible = math_max_ret > 0.001;
            end;

            local u231 = nil;

            local function updatePhoto(p232) -- Line: 1367
                -- upvalues: u216 (ref), u4 (ref), u218 (ref), u3 (ref), u8 (ref), buildPhoto (copy), u217 (copy), u132 (copy), workspace_CurrentCamera (copy), u231 (ref), applyLook (copy)
                if not u216 then
                    return;
                end;

                local v233 = 0;

                for _, v in ipairs(u4) do
                    if v[1] > p232 then
                        break;
                    end;

                    v233 = v[2];
                end;

                while u218 <= #u3 do
                    local v234 = nil;

                    for _, v in ipairs(u8[u218] or {}) do
                        if p232 < v then
                            v234 = v;
                            break;
                        end;
                    end;

                    if u218 <= v233 then
                        v234 = true;
                    elseif v234 then
                        v234 = v234 - p232 <= 8;
                    end;

                    if not v234 and p232 < (u218 - 1) * 1 + 170 then
                        break;
                    end;

                    local v235 = u218;
                    u218 = u218 + 1;
                    local v236 = buildPhoto("OpryPhoto" .. v235, v235, u216);

                    if v236 then
                        v236.settle = 0;
                        u217[v235] = v236;
                    end;

                    if not v234 then
                        break;
                    end;
                end;

                local Head = u132:FindFirstChild("Head");
                local v237, v238, v239;

                if Head then
                    local UpVector = workspace_CurrentCamera.CFrame.UpVector;
                    v237 = workspace_CurrentCamera:WorldToViewportPoint(Head.Position - UpVector * 0.35);
                    v238 = workspace_CurrentCamera:WorldToViewportPoint(Head.Position + UpVector * 0.5);
                    v239 = workspace_CurrentCamera:WorldToViewportPoint(Head.Position - UpVector * 0.5);

                    if v237.Z <= 0 or (v238.Z <= 0 or v239.Z <= 0) then
                        v237 = nil;
                    end;
                else
                    v237 = nil;
                    v238 = nil;
                    v239 = nil;
                end;

                local v240;

                if p232 >= 766 and p232 < 778 then
                    local v241 = (p232 - 766) / 12;
                    v240 = v241 * v241 * 2.6;
                else
                    v240 = 0;
                end;

                local v242 = v240 * workspace_CurrentCamera.ViewportSize.X * 0.35;
                local v243 = v237 and (Vector2.new(v238.X, v238.Y) - Vector2.new(v239.X, v239.Y)).Magnitude or 0;

                if p232 >= 766 and p232 < 778 then
                    if u231 then
                        v237 = u231[1];
                        v243 = u231[2];
                    end;
                elseif v237 then
                    u231 = { v237, v243 };
                end;

                for i, v in pairs(u217) do
                    local v244 = u3[i];
                    local v245, v246, v247;

                    if v237 then
                        v245 = v243 * 2.3 * (v244.scale or 1) * (v244.sz or 1);
                        v246 = v237.X + (v244.dx or 0) * v243;
                        v247 = v237.Y + (v244.dy or 0) * v243;
                    else
                        v247 = nil;
                        v246 = nil;
                        v245 = nil;
                    end;

                    local v248 = v;
                    local v249 = i;
                    local v250 = nil;

                    for _, v2 in ipairs(u8[i] or {}) do
                        if p232 < v2 then
                            v250 = v2;
                            break;
                        end;
                    end;

                    if v237 and (v249 <= v233 and v249 <= v233 - 3) then
                        v248.holder.Visible = false;
                    elseif v237 and v249 <= v233 then
                        if v248.idx ~= v249 then
                            v248.settle = 3;
                        end;

                        if not v248.fixed then
                            v248.fixed = { v245, v246, v247 };
                        end;

                        local v251 = v248.fixed[1];
                        local v252 = v248.fixed[2];
                        local v253 = v248.fixed[3];

                        if v248.settle > 0 then
                            v248.settle = v248.settle - 1;
                            applyLook(v248, v249, v248.prepFor or p232, v252, v253, v251);
                        end;

                        v248.holder.Size = UDim2.fromOffset(math.floor(v251 * 0.78 + 0.5), (math.floor(v251 + 0.5)));
                        v248.holder.Position = UDim2.fromOffset(v252 + v242, v253);

                        if not v248.holder.Visible then
                            v248.kick = 2;
                        end;

                        if v248.kick and (v248.kick > 0 and v248.camCF) then
                            v248.kick = v248.kick - 1;
                            v248.vcam.CFrame = v248.kick == 1 and v248.camCF * CFrame.new(0, 0, 0.001) or v248.camCF;
                        end;

                        v248.holder.Visible = true;
                    elseif v237 and (v250 and v250 - p232 <= 6) then
                        if v248.prepFor ~= v250 then
                            v248.idx = 0;
                            v248.prepFor = v250;
                            v248.settle = 7;
                        end;

                        v248.fixed = { v245, v246, v247 };

                        if v248.settle > 0 then
                            v248.settle = v248.settle - 1;
                            applyLook(v248, v249, v250, v246, v247, v245);
                        end;

                        v248.holder.Size = UDim2.fromOffset(math.floor(v245 * 0.78 + 0.5), (math.floor(v245 + 0.5)));
                        v248.holder.Position = UDim2.fromOffset(v246, v247);
                        v248.holder.Visible = false;
                    elseif v248.idx ~= 0 or v248.holder.Visible then
                        v248.holder.Visible = false;
                        v248.idx = 0;
                        v248.settle = 0;
                        v248.prepFor = nil;
                        v248.fixed = nil;
                    end;
                end;
            end;

            local Attribute = Opry:GetAttribute("MusicId");
            local u254;

            if Attribute and (tostring(Attribute) ~= "" and tostring(Attribute) ~= "0") then
                u254 = Instance.new("Sound");
                u254.Name = "OpryMusic";
                u254.SoundId = "rbxassetid://" .. tostring(Attribute):gsub("%D", "");
                u254.Volume = Opry:GetAttribute("MusicVolume") or 1;
                u254.SoundGroup = SoundService:FindFirstChild("Sounds");
                u254.PlaybackSpeed = Opry:GetAttribute("MusicSpeed") or 1;

                if Opry:GetAttribute("MusicKeepPitch") ~= false and u254.PlaybackSpeed ~= 1 then
                    local PitchShiftSoundEffect = Instance.new("PitchShiftSoundEffect");
                    PitchShiftSoundEffect.Octave = math.clamp(1 / u254.PlaybackSpeed, 0.5, 2);
                    PitchShiftSoundEffect.Parent = u254;
                end;

                u254.Parent = Folder;
            else
                u254 = nil;
            end;

            local u255 = Opry:GetAttribute("MusicOffset") or 0;
            local u256 = Opry:GetAttribute("MusicSpeed") or 1;
            local SoundGroup = Instance.new("SoundGroup");
            SoundGroup.Name = "Opry_Duck";
            SoundGroup.Volume = 0;
            SoundGroup.Parent = SoundService;
            local u257 = {};

            local function duckList(p258) -- Line: 1484
                -- upvalues: u254 (ref), u257 (copy), SoundGroup (copy)
                for _, v in ipairs(p258) do
                    if v:IsA("Sound") and (v ~= u254 and (v.Looped and v.IsPlaying)) then
                        table.insert(u257, { v, v.SoundGroup });
                        v.SoundGroup = SoundGroup;
                    end;
                end;
            end;

            duckList(workspace:GetChildren());
            duckList(SoundService:GetDescendants());

            local function fitFov(p259) -- Line: 1495
                -- upvalues: workspace_CurrentCamera (copy)
                local ViewportSize = workspace_CurrentCamera.ViewportSize;
                local v260 = ViewportSize.X / math.max(ViewportSize.Y, 1);

                if v260 <= 2 then
                    return p259;
                end;

                local v261 = math.rad(p259) / 2;
                local v262 = math.tan(v261) * 2 / v260;
                local v263 = math.atan(v262) * 2;

                return math.deg(v263);
            end;

            local function resolve(p264) -- Line: 1504
                -- upvalues: u151 (ref), u158 (ref), u152 (ref), u156 (copy)
                if p264 == "ColorCorrection" then
                    return u151;
                end;

                if p264 == "Player.Highlight" then
                    return u158;
                end;

                if p264 == "Double.Highlight" then
                    return u152;
                end;

                local v265, v266 = p264:match("^Set%.([^%.]+)%.?(.*)$");

                if not v265 then
                    return nil;
                end;

                local v267 = u156[v265];

                if v267 and v266 ~= "" then
                    return v267:FindFirstChild(v266);
                end;

                return v267;
            end;

            local u268 = {};

            if u118 then
                for i, v in pairs(u124) do
                    local v269;

                    if i == "ColorCorrection" then
                        v269 = u151;
                    elseif i == "Player.Highlight" then
                        v269 = u158;
                    elseif i == "Double.Highlight" then
                        v269 = u152;
                    else
                        local v270, v271 = i:match("^Set%.([^%.]+)%.?(.*)$");

                        if v270 then
                            v269 = u156[v270];

                            if v269 and v271 ~= "" then
                                v269 = v269:FindFirstChild(v271);
                            end;
                        else
                            v269 = nil;
                        end;
                    end;

                    if v269 then
                        for i2, v2 in pairs(v) do
                            local v272 = {
                                inst = v269,
                                prop = i2,
                                keys = v2
                            };
                            local v273;

                            if i2 == "CFrame" then
                                v273 = v269:IsA("BasePart");
                            else
                                v273 = false;
                            end;

                            v272.rel = v273;
                            table.insert(u268, v272);
                        end;
                    end;
                end;
            end;

            local u274 = nil;
            local u275 = nil;

            local function updateSun(p276) -- Line: 1536
                -- upvalues: u157 (copy), eval (ref), HumanoidRootPart (copy), u133 (copy), u124 (copy), u122 (ref), u275 (ref), Lighting (ref), u274 (ref)
                if #u157 == 0 then
                    return;
                end;

                local v277 = nil;
                local v278 = nil;

                for _, v in ipairs(u157) do
                    local v279 = v.enKeys and eval(v.enKeys, p276) or not v.enKeys and v.en0;
                    local v280;

                    if v279 and (v.from <= p276 and (p276 < v.to and (v.part.Position - HumanoidRootPart.Position).Magnitude <= v.light.Range)) then
                        v280 = true;
                        local v281 = v.k * (v.bKeys and eval(v.bKeys, p276) or v.b0) ^ 0.6;

                        if (v277 or 0) < v281 then
                            v278 = v;
                            v277 = v281;
                        end;
                    else
                        v280 = false;
                    end;

                    if v279 then
                        v279 = not v280;
                    end;

                    if v.lastEn ~= v279 then
                        v.lastEn = v279;
                        v.light.Enabled = v279;
                    end;
                end;

                local v282 = 0;

                if v278 then
                    local v283 = -v278.part.CFrame:VectorToWorldSpace(Vector3.fromNormalId(v278.light.Face));
                    local v284 = v278.part.Position - u133.Position;

                    if v284.Magnitude > 0.01 then
                        v283 = v283:Lerp(v284.Unit, 0.5).Unit or v283;
                    end;

                    local Camera = u124.Camera;

                    if v278.cam and (Camera and Camera.CFrame) then
                        local v285 = (u122 * eval(Camera.CFrame, p276)).Position - u133.Position;

                        if v285.Magnitude > 0.01 then
                            v283 = (v283 + v285.Unit * v278.cam).Unit;
                        end;
                    end;

                    if v283.Y > 0.05 then
                        if not u275 or (v283 - u275).Magnitude > 0.01 then
                            u275 = v283;
                            local math_clamp_ret = math.clamp(v283.Z, -1, 1);
                            local math_asin_ret = math.asin(math_clamp_ret);
                            Lighting.GeographicLatitude = math.deg(math_asin_ret) + 23.5;
                            local math_atan2_ret = math.atan2(v283.X, -v283.Y);
                            Lighting.ClockTime = math.deg(math_atan2_ret) / 15 % 24;
                        end;
                    else
                        v277 = v282;
                    end;
                else
                    v277 = v282;
                end;

                if v277 ~= u274 then
                    u274 = v277;
                    Lighting.Brightness = v277;
                end;
            end;

            local u286 = 1;
            local u287 = false;
            local u288 = false;
            local u289 = nil;
            local u290 = nil;
            local u291 = nil;
            local u292 = nil;
            local u293 = false;

            local function u294() -- Line: 1590
                -- upvalues: u287 (ref), u289 (ref), u144 (ref), u143 (copy), u118 (copy), workspace_CurrentCamera (copy), TweenService (ref), LocalPlayer (copy), u155 (copy), Lighting (ref), u149 (ref), u134 (copy), u136 (ref), u139 (ref), u257 (copy), SoundGroup (copy), Folder (copy)
                if u287 then
                    return;
                end;

                u287 = true;

                if u289 then
                    u289:Disconnect();
                end;

                if u144 ~= false then
                    u144 = false;

                    for i in pairs(u143) do
                        if i.Parent then
                            i.LocalTransparencyModifier = 0;
                        end;
                    end;

                    table.clear(u143);
                end;

                if u118 then
                    pcall(shared.SetCore, true, nil, true);
                    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                    TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        FieldOfView = LocalPlayer:GetAttribute("S_FOV") or 70
                    }):Play();

                    for i, v in pairs(u155) do
                        if i ~= "__parked" and i ~= "__added" then
                            pcall(function() -- Line: 1605
                                -- upvalues: Lighting (ref), i (copy), v (copy)
                                Lighting[i] = v;
                            end);
                        end;
                    end;

                    for _, v in ipairs(u155.__added or {}) do
                        v:Destroy();
                    end;

                    for _, v in ipairs(u155.__parked or {}) do
                        if typeof(v) == "table" then
                            if v[2].Parent then
                                v[1].Parent = v[2];
                            end;
                        else
                            v.Parent = Lighting;
                        end;
                    end;

                    if u149 then
                        u149:Destroy();
                    end;
                end;

                for _, v in ipairs({ u134, u136, u139 }) do
                    pcall(function() -- Line: 1627
                        -- upvalues: v (copy)
                        v:Stop(0);
                    end);
                end;

                for _, v in ipairs(u257) do
                    if v[1].Parent and v[1].SoundGroup == SoundGroup then
                        v[1].SoundGroup = v[2];
                    end;
                end;

                SoundGroup:Destroy();
                Folder:Destroy();
            end;

            u289 = RunService.RenderStepped:Connect(function(p295) -- Line: 1640
                -- upvalues: Char (copy), u117 (copy), Bind (copy), u294 (copy), RealAnim (copy), u288 (ref), u124 (copy), u14 (ref), hidePlayer (copy), setRimHide (copy), u118 (copy), u159 (ref), u154 (ref), Lighting (ref), Color3_fromRGB_ret5 (ref), u160 (ref), eval (ref), u290 (ref), HumanoidRootPart (copy), u122 (ref), holdTrack (ref), u134 (copy), u135 (copy), syncTrack (ref), u136 (ref), u140 (ref), Folder (copy), loadTrack (ref), Opry (copy), u139 (ref), u138 (ref), u291 (ref), u293 (ref), u142 (copy), u292 (ref), u268 (copy), updateSun (copy), u150 (ref), u286 (ref), workspace_CurrentCamera (copy), u16 (ref), BlurEffect (copy), u17 (ref), u153 (ref), updatePhoto (copy), updateStrip (copy), u254 (ref), u256 (copy), u255 (copy)
                if not (Char.Parent and (u117.Parent and (not Bind or Bind.Parent))) then
                    u294();

                    return;
                end;

                if RealAnim.IsPlaying then
                    u288 = true;
                elseif u288 then
                    u294();

                    return;
                end;

                local v296 = RealAnim.TimePosition * 60;
                local v297 = u124.Player and u124.Player.CFrame;
                local PlayerHidden = u14.PlayerHidden;

                if PlayerHidden then
                    if PlayerHidden[1] <= v296 then
                        PlayerHidden = v296 < PlayerHidden[2];
                    else
                        PlayerHidden = false;
                    end;
                end;

                hidePlayer(PlayerHidden);
                local RimShot = u14.RimShot;

                if RimShot then
                    if RimShot[1] <= v296 then
                        RimShot = v296 < RimShot[2];
                    else
                        RimShot = false;
                    end;
                end;

                setRimHide(RimShot);

                if u118 and (u159 and RimShot ~= u154) then
                    u154 = RimShot;
                    Lighting.Ambient = RimShot and Color3_fromRGB_ret5 or u159;
                    Lighting.OutdoorAmbient = RimShot and Color3_fromRGB_ret5 or u160;
                end;

                if v297 and not PlayerHidden then
                    local v298 = eval(v297, v296);

                    if v298 ~= u290 then
                        u290 = v298;
                        HumanoidRootPart.CFrame = u122 * v298;
                    end;
                end;

                holdTrack(u134, v296);

                if u135 then
                    local Double = u14.Double;

                    if Double then
                        if Double[1] <= v296 then
                            Double = v296 < Double[2];
                        else
                            Double = false;
                        end;
                    end;

                    local v299 = u124.Double and u124.Double.CFrame;

                    if Double and v299 then
                        u135:PivotTo(u122 * eval(v299, v296));
                    elseif not Double then
                        u135:PivotTo(u122 * CFrame.new(0, -500, 0));
                    end;

                    syncTrack(u136, v296, Double);
                end;

                local vyxelss = u14.vyxelss;

                if vyxelss then
                    if vyxelss[1] <= v296 then
                        vyxelss = v296 < vyxelss[2];
                    else
                        vyxelss = false;
                    end;
                end;

                if u140 and not vyxelss then
                    local v300 = u140;
                    u140 = nil;
                    v300:PivotTo(u122 * CFrame.new(0, -500, 0));
                    v300.Parent = Folder;
                    local v301 = loadTrack(v300, Opry:GetAttribute("VyxelssAnim"));

                    if v301 then
                        pcall(function() -- Line: 1691
                            -- upvalues: u139 (ref)
                            u139:Stop(0);
                        end);
                        u138:Destroy();
                        u138 = v300;
                        u139 = v301;
                        u291 = nil;
                    else
                        v300:Destroy();
                    end;
                end;

                local v302 = u124.vyxelss and u124.vyxelss.CFrame;

                if v302 then
                    local v303 = vyxelss and u122 * eval(v302, v296) or u122 * CFrame.new(0, -500, 0);

                    if v303 ~= u291 then
                        u291 = v303;
                        u138:PivotTo(v303);
                    end;
                end;

                syncTrack(u139, v296, vyxelss);

                if not u293 and v296 >= 182 then
                    u293 = true;

                    for _, descendant in ipairs(u142:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            local Color = descendant.Color;
                            local math_max_ret = math.max(Color.R, Color.G, Color.B);

                            if descendant.Transparency > 0.2 and descendant.Transparency < 0.5 then
                                math_max_ret = math.min(1, math_max_ret * 1.3);
                                descendant.Transparency = 0.1;
                            end;

                            descendant.Color = Color3.new(math_max_ret, math_max_ret, math_max_ret);
                        end;
                    end;
                end;

                local v304 = u124.hq and u124.hq.CFrame;

                if v304 then
                    local hq = u14.hq;

                    if hq then
                        if hq[1] <= v296 then
                            hq = v296 < hq[2];
                        else
                            hq = false;
                        end;
                    end;

                    local v305 = hq and u122 * eval(v304, v296) or u122 * CFrame.new(0, -500, 0);

                    if v305 ~= u292 then
                        u292 = v305;
                        u142:PivotTo(v305);
                    end;
                end;

                if u118 then
                    for _, v in ipairs(u268) do
                        local u306 = eval(v.keys, v296);

                        if v.rel then
                            u306 = u122 * u306;
                        end;

                        if v.last ~= u306 then
                            v.last = u306;
                            pcall(function() -- Line: 1741
                                -- upvalues: v (copy), u306 (ref)
                                v.inst[v.prop] = u306;
                            end);
                        end;
                    end;

                    updateSun(v296);

                    if u150 then
                        local ScreenCover = u124.ScreenCover;

                        if ScreenCover and ScreenCover.BackgroundColor3 then
                            u150.BackgroundColor3 = eval(ScreenCover.BackgroundColor3, v296);
                        end;

                        local v307 = ScreenCover and ScreenCover.BackgroundTransparency and (eval(ScreenCover.BackgroundTransparency, v296) or 1) or 1;
                        local math_max_ret = math.max(v307, 0.1);

                        if math_max_ret < u286 then
                            u286 = math.max(math_max_ret, u286 - p295 / 0.06);
                        else
                            u286 = math_max_ret;
                        end;

                        u150.BackgroundTransparency = u286;
                    end;

                    local Camera = u124.Camera;

                    if Camera and Camera.CFrame then
                        if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                        end;

                        local v308 = u122 * eval(Camera.CFrame, v296);
                        local CFrame_Angles = CFrame.Angles;
                        local v309 = eval(u16, v296);
                        workspace_CurrentCamera.CFrame = v308 * CFrame_Angles(0, math.rad(v309), 0);
                        workspace_CurrentCamera.Focus = u122;

                        if Camera.FieldOfView then
                            local v310 = eval(Camera.FieldOfView, v296);
                            local ViewportSize = workspace_CurrentCamera.ViewportSize;
                            local v311 = ViewportSize.X / math.max(ViewportSize.Y, 1);

                            if v311 > 2 then
                                local v312 = math.rad(v310) / 2;
                                local v313 = math.tan(v312) * 2 / v311;
                                local v314 = math.atan(v313) * 2;
                                v310 = math.deg(v314);
                            end;

                            workspace_CurrentCamera.FieldOfView = v310;
                        end;
                    end;

                    BlurEffect.Size = eval(u17, v296);

                    if u153 then
                        u153.ImageTransparency = math.clamp((v296 - 778) / 12, 0, 1) * 0.5499999999999999 + 0.05;
                    end;

                    updatePhoto(v296);
                    updateStrip(v296);

                    if u254 and u254.IsLoaded then
                        local v315 = v296 / 60 * u256 + u255;

                        if v315 >= 0 and v315 < u254.TimeLength then
                            if not u254.IsPlaying then
                                u254.TimePosition = v315;
                                u254:Play();

                                return;
                            end;

                            if math.abs(u254.TimePosition - v315) > 0.3 then
                                u254.TimePosition = v315;
                            end;
                        end;
                    end;
                end;
            end);
        end
    };
end;