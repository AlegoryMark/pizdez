-- ModuleScript: BulletsOfDoom
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/BulletsOfDoom

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local library = require(script.Parent.library);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local PlayTween = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local _ = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local Able = libraryNew.Able;
local LifeScale = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local _ = libraryNew.EditableMeshShader;
local _ = libraryNew.Shake;
local script_vfx = script.vfx;
require(script.Utility);
require(script.Burst);
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
require(script.lightingmanager);

local function SideRocks(p3) -- Line: 45
    -- upvalues: Random_new_ret (copy), EFP (copy), TweenService (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain };
    local v4 = p3.Anchor * CFrame.Angles(0, math.rad(p3.Angle or 0), 0);
    local v5 = p3.Between or 12;
    local v6 = p3.Distance or 8;
    local v7 = p3.SideInc or 0;
    local v8 = p3.Inc or 1;
    local v9 = p3.Angle or -13.5;
    local v10 = p3.AngleRandomizer or 2.5;
    local v11 = p3.Scale or 1;
    local v12 = p3.ItterateInc or 2;
    local v13 = p3.Time or 0.3;
    local v14 = {
        Square = Vector3.new(2, 2, 2)
    };
    local v15 = Random.new():NextNumber(2, 3.75);
    v14.New = Vector3.new(v15, 2, 2);
    local v16 = Random.new():NextNumber(1.8, 3);
    local v17 = Random.new():NextNumber(2, 3);
    local Random_new_ret2 = Random.new();
    v14.Rect = Vector3.new(v16, v17, Random_new_ret2:NextNumber(2, 3));
    local v18 = Random.new():NextNumber(3, 4.7);
    local v19 = Random.new():NextNumber(1.5, 3);
    local Random_new_ret3 = Random.new();
    v14.Rect2 = Vector3.new(v18, v19, Random_new_ret3:NextNumber(1.1, 2.7));

    local function Eval2(p20) -- Line: 70
        if typeof(p20) == "table" then
            p20 = Random.new():NextNumber(p20[1], p20[2]);
        end;

        return p20;
    end;

    local v21 = {};
    local u22 = {};

    local function EvalSize(p23) -- Line: 77
        local v24 = {
            Square = Vector3.new(2, 2, 2)
        };
        local v25 = Random.new():NextNumber(2, 3.75);
        v24.New = Vector3.new(v25, 2, 2);
        local v26 = Random.new():NextNumber(1.8, 3);
        local v27 = Random.new():NextNumber(2, 3);
        local Random_new_ret4 = Random.new();
        v24.Rect = Vector3.new(v26, v27, Random_new_ret4:NextNumber(2, 3));
        local v28 = p23.Shape or "Random";
        local v29 = p23.Scale or { 1, 1.5 };
        local v30 = v24[v28];

        if not v30 and v28 == "Random" then
            local v31 = 0;
            local v32 = 0;

            for _, _ in pairs(v24) do
                v31 = v31 + 1;
            end;

            local math_random_ret = math.random(1, v31);

            for i, v in pairs(v24) do
                v32 = v32 + 1;

                if v32 == math_random_ret then
                    v28 = i;
                    v30 = v;
                    break;
                end;
            end;
        end;

        if typeof(v29) == "table" then
            v29 = Random.new():NextNumber(v29[1], v29[2]);
        end;

        return v30 * v29, v28;
    end;

    for i = 1, 2 do
        local v33 = v4 * CFrame.new(i == 1 and v5 and v5 or v5 * -1, 0, 0);
        local v34 = v11;
        local v35 = i;
        local v36 = nil;
        v11 = v34;

        for i2 = 1, v6 do
            local math_floor_ret = math.floor(i2 / v12);
            v34 = v11;
            local v37 = i2;

            for i3 = 1, math.clamp(math_floor_ret, 1, 2) do
                local v38 = v7 * v37 * (v35 == 1 and 1 or -1) * (i3 == 1 and 1 or i3 * 5);
                local v39 = v21[v37];
                local v40;

                if v39 then
                    v40 = v39;
                else
                    v40 = EvalSize({
                        Scale = v11
                    });
                    v21[v37] = v40;
                end;

                local v41;

                if v36 then
                    local Attribute = v36:GetAttribute("CF");
                    local v42, v43, v44 = v33:ToOrientation();
                    local v45 = Attribute:ToObjectSpace(v4);
                    local _ = v36:GetAttribute("Side") + v5;
                    v41 = CFrame.new((Vector3.new(Attribute.Position.X, v4.Y, Attribute.Position.Z))) * CFrame.Angles(v42, v43, v44) * CFrame.new(v45.X + (v35 == 1 and v5 and v5 or -v5) * 0.5 + v38, 0, (v40.Z * 1 - (v40.Z - v36.Size.Z) * 0.5) * -1);
                else
                    v41 = v33 * CFrame.new(v38, 0, -v37 * v8 - v40.X * 0.5 - (v36 and (v36.Size.X * 1 or 0) or 0));
                end;

                local v46 = game.Workspace:Raycast(v41.Position + Vector3.new(0, 1, 0), Vector3.new(0, -15, 0), RaycastParams_new_ret);
                local v47;

                if v46 then
                    local Part = Instance.new("Part");
                    Part.Anchored = true;

                    if v39 then
                        Part.Size = v39;
                    else
                        Part.Size = v40;
                    end;

                    Part.TopSurface = Enum.SurfaceType.Smooth;
                    Part.Material = v46.Material;
                    Part.Color = v46.Instance.Color;

                    if v46.Instance:FindFirstChild("Texture") then
                        v47 = i3;

                        for _, child in pairs(v46.Instance:GetChildren()) do
                            if child:IsA("Texture") then
                                child:Clone().Parent = Part;
                            end;
                        end;
                    else
                        v47 = i3;
                    end;

                    Part.CanCollide = false;
                    local _, v48, _ = v4:ToOrientation();
                    local v49 = Random_new_ret:NextNumber(-v10 * v11, v10 * v11) * (v35 == 1 and -1 or 1);
                    Part.CFrame = CFrame.new(v41.X, v46.Position.Y, v41.Z) * CFrame.Angles(0, v48, 0) * CFrame.Angles(0, 0, math.rad(v9) * (v35 == 1 and -1 or 1) + math.rad(v49));
                    local u50 = Part.CFrame * CFrame.new(0, Random_new_ret:NextNumber(-Part.Size.Y * 0.35, -Part.Size.Y * 0.5), 0);
                    Part.CFrame = u50 * CFrame.new(0, -Part.Size.Y * 1, 0);
                    Part:SetAttribute("CF", u50);
                    Part:SetAttribute("Side", v38);
                    local Part2 = Instance.new("Part");
                    Part2.Size = Part.Size * 1.01;
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = Part2;
                    Weld.Part1 = Part;
                    Weld.Parent = Part2;
                    Part2.Material = Enum.Material.Neon;
                    Part2.Color = Color3.new(1, 0.368627, 0.0784314);
                    Part2.Parent = EFP;
                    game.Debris:AddItem(Part2, 3);
                    TweenService:Create(Part2, TweenInfo.new(Random_new_ret:NextNumber(2, 3), Enum.EasingStyle.Sine), {
                        Transparency = 1
                    }):Play();
                    task.delay(v47 * 0.03, function() -- Line: 238
                        -- upvalues: TweenService (ref), Part (copy), Random_new_ret (ref), u50 (copy)
                        TweenService:Create(Part, TweenInfo.new(Random_new_ret:NextNumber(0.175, 0.125), Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            CFrame = u50
                        }):Play();
                    end);
                    Part.Parent = EFP;
                    game.Debris:AddItem(Part, 15);
                    table.insert(u22, Part);

                    if v47 == 1 then
                        v11 = math.clamp(v11 + 0.4, 0, 4);
                        v36 = Part;
                    end;
                else
                    v47 = i3;
                end;
            end;

            v11 = v34;
        end;
    end;

    task.delay(v13, function() -- Line: 261
        -- upvalues: u22 (copy), Random_new_ret (ref), TweenService (ref)
        for _, v in pairs(u22) do
            task.delay(Random_new_ret:NextNumber(0, 2), function() -- Line: 263
                -- upvalues: TweenService (ref), v (copy)
                TweenService:Create(v, TweenInfo.new(2, Enum.EasingStyle.Cubic, Enum.EasingDirection.In), {
                    Position = Vector3.new(v.Position.X, -v.Size.Y, v.Position.Z)
                }):Play();
            end);
        end;
    end);
end;

function v1.FirstEvent(p51) -- Line: 272
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), TweenService (copy), Able (copy)
    local Data = p51.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim;
    local Bind = Data.Bind;
    local u52 = setmetatable({}, u2);
    u52._maid = Maid.new();
    local u53 = false;

    local function Clean() -- Line: 287
        -- upvalues: u53 (ref), u52 (copy)
        if not u53 then
            u53 = true;
            u52._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 294
        -- upvalues: u53 (ref), u52 (copy)
        if not u53 then
            u53 = true;
            u52._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 300, Name: FirstEvent
        -- upvalues: u52 (copy), HumanoidRootPart (copy), Char (copy), EFP (ref), TweenService (ref), Able (ref), Bind (copy)
        local v54 = u52._maid:give(Instance.new("Attachment"));
        v54.CFrame = CFrame.new(0, 0, -3);
        v54.Parent = HumanoidRootPart;
        local v55 = u52._maid:give(Instance.new("PointLight"));
        v55.Color = Color3.fromRGB(255, 136, 0);
        v55.Brightness = 0;
        v55.Range = 0;
        v55.Parent = v54;
        local v56 = {};
        local v57 = {};

        for _, v in pairs({ "Deagle", "Deagle2" }) do
            local v58 = Char:FindFirstChild(v);

            if v58 then
                local u59 = u52._maid:give(Instance.new("Model"));
                u59.Parent = EFP;
                table.insert(v56, u59);
                local u60 = u52._maid:give(Instance.new("NumberValue"));
                u52._maid:give(u60.Changed:Connect(function() -- Line: 325
                    -- upvalues: u59 (copy), u60 (copy)
                    u59:ScaleTo(u60.Value);
                end));
                local v61 = u52._maid:give(Instance.new("Part"));
                v61.Transparency = 1;
                v61.Size = Vector3.new(0.5, 0.5, 0.5);
                v61.CanCollide = false;
                v61.Massless = true;
                local Weld = Instance.new("Weld");
                Weld.Part0 = v61;
                Weld.Part1 = v58:FindFirstChild("Weapon") or v58:FindFirstChild("Weapon2");
                Weld.Parent = v61;
                Weld.C0 = CFrame.new(0.021, -0.37, -1.076);
                v61.Parent = u59;
                local Highlight = Instance.new("Highlight");
                Highlight.FillTransparency = 0;
                Highlight.Parent = v61;
                local v62 = {};
                local v63 = u52._maid:give(script["2"]:Clone());
                v63.Parent = v61;
                local v64 = u52._maid:give(script["22"]:Clone());
                v64.Parent = v61;
                table.insert(v57, v54);
                table.insert(v62, v63);
                table.insert(v62, v64);

                for _, v2 in pairs(v62) do
                    for _, descendant in pairs(v2:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            TweenService:Create(descendant, TweenInfo.new(1.7, Enum.EasingStyle.Sine), {
                                TimeScale = 0.01
                            }):Play();
                        end;
                    end;
                end;

                u60.Value = 0.01;
                TweenService:Create(u60, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Value = 0.7
                }):Play();
            end;
        end;

        TweenService:Create(v55, TweenInfo.new(3), {
            Brightness = 10
        }):Play();
        TweenService:Create(v55, TweenInfo.new(3), {
            Range = 10
        }):Play();

        for _, v in pairs(v57) do
            Able({
                On = true,
                FX = v
            });
        end;

        Bind.Destroying:Wait();

        for _, v in ipairs(v56) do
            v:Destroy();
        end;

        TweenService:Create(v55, TweenInfo.new(0.3), {
            Brightness = 0
        }):Play();
        TweenService:Create(v55, TweenInfo.new(0.3), {
            Range = 0
        }):Play();
        game.Debris:AddItem(v55, 0.5);

        for _, v in pairs(v57) do
            Able({
                On = false,
                FX = v
            });
        end;
    end);
    wait(10);

    if not u53 then
        u53 = true;
        u52._maid:doCleaning();
    end;
end;

function v1.ShootEvent(p65) -- Line: 411
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), LifeScale (copy), library (copy), Random_new_ret (copy), EFP (copy), TweenService (copy), SideRocks (copy), PlayTween (copy)
    local Data = p65.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim;
    local MaxCharge = Data.MaxCharge;
    local u66 = Data.Scale or math.clamp(MaxCharge * 0.9, 1, 1.8);
    local math_max_ret = math.max(MaxCharge, 2);
    local u67 = setmetatable({}, u2);
    u67._maid = Maid.new();
    local u68 = false;

    local function _() -- Line: 428
        -- upvalues: u68 (ref), u67 (copy)
        if not u68 then
            u68 = true;
            u67._maid:doCleaning();
        end;
    end;

    task.delay(25, function() -- Line: 435
        -- upvalues: u68 (ref), u67 (copy)
        if not u68 then
            u68 = true;
            u67._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 441, Name: ShootEvent
        -- upvalues: math_max_ret (ref), u66 (copy), QuickFX (ref), script_vfx (ref), u67 (copy), HumanoidRootPart (copy), PlayAttachment (ref), LifeScale (ref), library (ref), Random_new_ret (ref), EFP (ref), TweenService (ref), Char (copy), SideRocks (ref), PlayTween (ref)
        local v69 = math_max_ret;
        local v70 = u66;
        local v71 = QuickFX({
            FX = script_vfx.Shoot,
            Maid = u67._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 4, -5) * CFrame.Angles(-1.5707963267948966, 0, 0)
        });
        v71:ScaleTo(v70);
        PlayAttachment(v71);

        for _, descendant in pairs(v71:GetDescendants()) do
            if descendant:IsA("ObjectValue") then
                local Attribute = descendant:GetAttribute("MaxSize");

                if Attribute then
                    descendant:SetAttribute("MaxSize", NumberRange.new(Attribute.Min * v70, Attribute.Max * v70));
                end;

                descendant:GetAttribute("Speed");
            end;
        end;

        LifeScale({
            Scale = 1.5,
            FX = v71
        });
        local CFrame2 = HumanoidRootPart.CFrame;
        task.wait(0.05);

        if v70 > 1 then
            shared.repfire({
                Effect = "Camshake",
                Intensity = 9,
                Last = v70 * 0.15
            });
        else
            shared.repfire({
                Effect = "Camshake",
                Last = 0.3,
                Intensity = 7
            });
        end;

        local v72 = QuickFX({
            FX = script_vfx.Ground,
            Maid = u67._maid,
            Anchor = CFrame2 * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.4, 0) * CFrame.Angles(0, 0, 0)
        });

        if v69 > 1 then
            LifeScale({
                FX = v72,
                Scale = v69 * 2
            });
        end;

        PlayAttachment(v72);

        if math_max_ret >= 2 then
            library.LifeScale({
                Scale = 2,
                FX = v72
            });
        end;

        v72:ScaleTo(v70);

        for _, descendant in pairs(v72:GetDescendants()) do
            if descendant:IsA("ObjectValue") then
                local Attribute = descendant:GetAttribute("MaxSize");

                if Attribute then
                    descendant:SetAttribute("MaxSize", NumberRange.new(Attribute.Min * v70, Attribute.Max * v70));
                end;
            end;
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain };

        if math_max_ret >= 2 then
            local v73 = game.Workspace:Raycast(CFrame2.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);
            local v74 = {};

            for i = 1, Random_new_ret:NextNumber(8, 12) do
                local v75;

                if v73 then
                    local u76 = u67._maid:give(Instance.new("Part"));
                    local v77 = Random_new_ret:NextNumber(0.5, 1.4) * v70;
                    u76.Size = Vector3.new(v77, v77, v77);
                    u76.CollisionGroup = "nocol";
                    u76.Material = v73.Material;
                    u76.Color = v73.Instance.Color;
                    u76:PivotTo(CFrame.new(v73.Position + Vector3.new(0, v77 * 0.75, 0)) * CFrame.Angles(Random_new_ret:NextNumber(-5, 5), Random_new_ret:NextNumber(-5, 5), Random_new_ret:NextNumber(-5, 5)));
                    u76.Parent = EFP;
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.MaxForce = Vector3.new(1, 1, 1) * (1 / 0);
                    local CFrame3 = HumanoidRootPart.CFrame;
                    local CFrame_Angles = CFrame.Angles;
                    local v78 = Random_new_ret:NextNumber(-35, 35);
                    local v79 = (CFrame3 * CFrame_Angles(0, math.rad(v78), 0)).lookVector * -Random_new_ret:NextNumber(80, 120);
                    local v80 = Random_new_ret:NextNumber(40, 70);
                    BodyVelocity.Velocity = (v79 + Vector3.new(0, v80, 0)) * math.sqrt(v70 / 1.8) * Random_new_ret:NextNumber(0.9, 1.2);
                    BodyVelocity.Parent = u76;
                    game.Debris:AddItem(BodyVelocity, 0.1);
                    table.insert(v74, u76);
                    task.delay(Random_new_ret:NextNumber(0.5, 1) * v70, function() -- Line: 541
                        -- upvalues: TweenService (ref), u76 (copy), Random_new_ret (ref)
                        TweenService:Create(u76, TweenInfo.new(Random_new_ret:NextNumber(1, 2), Enum.EasingStyle.Sine), {
                            Transparency = 1,
                            Size = Vector3.new(0, 0, 0)
                        }):Play();
                        game.Debris:AddItem(u76, 2);
                    end);
                    v75 = i;
                else
                    v75 = i;
                end;
            end;
        end;

        local v81 = u67._maid:give(Instance.new("PointLight"));
        v81.Color = Color3.fromRGB(255, 136, 0);
        v81.Brightness = 10;
        v81.Range = 35;
        v81.Parent = HumanoidRootPart;
        TweenService:Create(v81, TweenInfo.new(0.3), {
            Brightness = 0
        }):Play();
        TweenService:Create(v81, TweenInfo.new(0.3), {
            Range = 0
        }):Play();
        game.Debris:AddItem(v81, 0.5);
        local RaycastParams_new_ret2 = RaycastParams.new();
        RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret2.FilterDescendantsInstances = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain };
        game.Workspace:Raycast(Char.Torso.CFrame.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret2);
        local _ = HumanoidRootPart.CFrame;
        local _ = HumanoidRootPart.CFrame;
        local math_max_ret2 = math.max(1, v70 / 1.8);
        local _ = v70 > 1;
        local v82 = QuickFX({
            FX = script_vfx.Shoot2,
            Maid = u67._maid,
            Anchor = CFrame2 * CFrame.new(0, 0, math_max_ret2 * -5)
        });
        v82:ScaleTo(math_max_ret2);

        if v69 > 1 then
            LifeScale({
                FX = v82,
                Scale = v69
            });
        end;

        for _, descendant in pairs(v82:GetDescendants()) do
            if descendant:IsA("ObjectValue") then
                local Attribute = descendant:GetAttribute("MaxSize");

                if Attribute then
                    descendant:SetAttribute("MaxSize", NumberRange.new(Attribute.Min * v70, Attribute.Max * v70));
                end;
            end;
        end;

        for _, descendant in pairs(v82:GetDescendants()) do
            if descendant:IsA("ObjectValue") then
                local Attribute = descendant:GetAttribute("Speed");
                local v83 = v69 > 1 and (v69 * 0.45 or 1) or 1;

                if v69 > 1 and Attribute then
                    descendant:SetAttribute("Speed", NumberRange.new(Attribute.Min / v83 * math_max_ret2, Attribute.Max / v83 * math_max_ret2));
                end;
            end;
        end;

        if math_max_ret >= 2 then
            library.LifeScale({
                Scale = 2,
                FX = v82
            });
        end;

        PlayAttachment(v82);
        SideRocks({
            Anchor = CFrame2,
            Scale = math_max_ret2,
            Between = math_max_ret2 * 12
        });
        local v84 = u67._maid:give(script_vfx.WindBeamsGround:Clone());
        v84:ScaleTo(math_max_ret2 * 0.6);
        v84:PivotTo(CFrame2 * CFrame.new(0, 0, math_max_ret2 * -5));
        v84.Parent = EFP;

        for _, descendant in pairs(v84:GetDescendants()) do
            if descendant:IsA("Beam") then
                TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    TextureSpeed = 0.5
                }):Play();
                PlayTween(descendant, {
                    Time = 2,
                    Goal = {
                        Transparency = NumberSequence.new(1)
                    }
                });
                game.Debris:AddItem(descendant, 2);
            end;
        end;
    end);
    wait(10);

    if not u68 then
        u68 = true;
        u67._maid:doCleaning();
    end;
end;

return v1;