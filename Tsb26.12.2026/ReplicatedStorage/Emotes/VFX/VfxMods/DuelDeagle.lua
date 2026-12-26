-- ModuleScript: DuelDeagle
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/DuelDeagle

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
local MeshEmit = libraryNew.MeshEmit;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

local function SideRocks(p3) -- Line: 41
    -- upvalues: Random_new_ret (copy), EFP (copy), TweenService (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map };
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

    local function Eval2(p20) -- Line: 66
        if typeof(p20) == "table" then
            p20 = Random.new():NextNumber(p20[1], p20[2]);
        end;

        return p20;
    end;

    local u21 = {};
    local v22 = {};

    local function EvalSize(p23) -- Line: 73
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
                local v39 = v22[v37];
                local v40;

                if v39 then
                    v40 = v39;
                else
                    v40 = EvalSize({
                        Scale = v11
                    });
                    v22[v37] = v40;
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
                    task.delay(v47 * 0.03, function() -- Line: 230
                        -- upvalues: TweenService (ref), Part (copy), Random_new_ret (ref), u50 (copy)
                        TweenService:Create(Part, TweenInfo.new(Random_new_ret:NextNumber(0.175, 0.125), Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            CFrame = u50
                        }):Play();
                    end);
                    Part.Parent = EFP;
                    game.Debris:AddItem(Part, 15);
                    table.insert(u21, Part);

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

    task.delay(v13, function() -- Line: 253
        -- upvalues: u21 (copy), Random_new_ret (ref), TweenService (ref)
        for _, v in pairs(u21) do
            task.delay(Random_new_ret:NextNumber(0, 2), function() -- Line: 255
                -- upvalues: TweenService (ref), v (copy)
                TweenService:Create(v, TweenInfo.new(2, Enum.EasingStyle.Cubic, Enum.EasingDirection.In), {
                    Position = Vector3.new(v.Position.X, -v.Size.Y, v.Position.Z)
                }):Play();
            end);
        end;
    end);
end;

function v1.FirstEvent(p51) -- Line: 264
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

    local function Clean() -- Line: 279
        -- upvalues: u53 (ref), u52 (copy)
        if not u53 then
            u53 = true;
            u52._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 286
        -- upvalues: u53 (ref), u52 (copy)
        if not u53 then
            u53 = true;
            u52._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 292, Name: FirstEvent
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

        for _, v in pairs({ "Deagle", "Deagle2" }) do
            local v57 = Char:FindFirstChild(v);

            if v57 then
                local u58 = u52._maid:give(Instance.new("Model"));
                u58.Parent = EFP;
                local u59 = u52._maid:give(Instance.new("NumberValue"));
                u52._maid:give(u59.Changed:Connect(function() -- Line: 312
                    -- upvalues: u58 (copy), u59 (copy)
                    u58:ScaleTo(u59.Value);
                end));
                local v60 = u52._maid:give(Instance.new("Part"));
                v60.Transparency = 1;
                v60.Size = Vector3.new(0.5, 0.5, 0.5);
                v60.CanCollide = false;
                v60.Massless = true;
                local Weld = Instance.new("Weld");
                Weld.Part0 = v60;
                Weld.Part1 = v57:FindFirstChild("Weapon") or v57:FindFirstChild("Weapon2");
                Weld.Parent = v60;
                Weld.C0 = CFrame.new(0.021, -0.37, -1.076);
                v60.Parent = u58;
                local Highlight = Instance.new("Highlight");
                Highlight.FillTransparency = 0;
                Highlight.Parent = v60;
                local v61 = {};
                local v62 = u52._maid:give(script["2"]:Clone());
                v62.Parent = v60;
                local v63 = u52._maid:give(script["22"]:Clone());
                v63.Parent = v60;
                u59.Value = 0.1;
                TweenService:Create(u59, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Value = 1
                }):Play();
                table.insert(v56, v54);
                table.insert(v56, v63);
                table.insert(v61, v62);
                table.insert(v61, v63);
                table.insert(v56, u58);

                for _, v2 in pairs(v61) do
                    for _, descendant in pairs(v2:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            TweenService:Create(descendant, TweenInfo.new(1.7, Enum.EasingStyle.Sine), {
                                TimeScale = 0.01
                            }):Play();
                        end;
                    end;
                end;
            end;
        end;

        TweenService:Create(v55, TweenInfo.new(3), {
            Brightness = 10
        }):Play();
        TweenService:Create(v55, TweenInfo.new(3), {
            Range = 10
        }):Play();

        for _, v in pairs(v56) do
            Able({
                On = true,
                FX = v
            });
        end;

        Bind.Destroying:Wait();
        TweenService:Create(v55, TweenInfo.new(0.3), {
            Brightness = 0
        }):Play();
        TweenService:Create(v55, TweenInfo.new(0.3), {
            Range = 0
        }):Play();
        game.Debris:AddItem(v55, 0.5);

        for _, v in pairs(v56) do
            v:Destroy();
        end;
    end);
    wait(10);

    if not u53 then
        u53 = true;
        u52._maid:doCleaning();
    end;
end;

function v1.ShootEvent(p64) -- Line: 392
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), MeshEmit (copy), LifeScale (copy), library (copy), Random_new_ret (copy), EFP (copy), TweenService (copy), SideRocks (copy), PlayTween (copy)
    local Data = p64.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Victim;
    local MaxCharge = Data.MaxCharge;
    local IsCounter = Data.IsCounter;
    local Anchor = Data.Anchor;
    local u65 = setmetatable({}, u2);
    u65._maid = Maid.new();
    local u66 = false;

    local function _() -- Line: 409
        -- upvalues: u66 (ref), u65 (copy)
        if not u66 then
            u66 = true;
            u65._maid:doCleaning();
        end;
    end;

    task.delay(25, function() -- Line: 416
        -- upvalues: u66 (ref), u65 (copy)
        if not u66 then
            u66 = true;
            u65._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 422, Name: ShootEvent
        -- upvalues: MaxCharge (copy), IsCounter (copy), HumanoidRootPart (copy), Anchor (copy), QuickFX (ref), script_vfx (ref), u65 (copy), PlayAttachment (ref), MeshEmit (ref), Char (copy), LifeScale (ref), library (ref), Random_new_ret (ref), EFP (ref), TweenService (ref), SideRocks (ref), PlayTween (ref)
        local v67 = MaxCharge;
        local v68;

        if IsCounter then
            v68 = 0.5;
            v67 = 0.5;
        else
            v68 = math.clamp(MaxCharge * 0.9, 1, 1.8);
        end;

        local CFrame2 = HumanoidRootPart.CFrame;

        if Anchor then
            CFrame2 = Anchor;
        end;

        local v69;

        if IsCounter then
            v69 = QuickFX({
                FX = script_vfx.MiniShoot,
                Maid = u65._maid,
                Anchor = CFrame2 * CFrame.new(0, 4, -5) * CFrame.Angles(-1.5707963267948966, 0, 0)
            });
            v69:ScaleTo(v68);
            PlayAttachment(v69, nil, {
                MeshIgnore = true
            });

            if not shared.ismobile then
                MeshEmit.Emit(v69);
            end;
        else
            v69 = QuickFX({
                FX = script_vfx.Shoot,
                Maid = u65._maid,
                Anchor = CFrame2 * CFrame.new(0, 4, -5) * CFrame.Angles(-1.5707963267948966, 0, 0)
            });
            v69:ScaleTo(v68);
            PlayAttachment(v69, nil, {
                MeshIgnore = true
            });

            if not shared.ismobile then
                MeshEmit.Emit(v69);
            end;
        end;

        for _, descendant in pairs(v69:GetDescendants()) do
            if descendant:IsA("ObjectValue") then
                local Attribute = descendant:GetAttribute("MaxSize");

                if Attribute then
                    descendant:SetAttribute("MaxSize", NumberRange.new(Attribute.Min * v68, Attribute.Max * v68));
                end;

                descendant:GetAttribute("Speed");
            end;
        end;

        if Char == game.Players.LocalPlayer.Character then
            shared.repfire({
                Effect = "Camshake",
                Intensity = 15
            });
        end;

        LifeScale({
            Scale = 1.5,
            FX = v69
        });
        task.wait(0.05);
        local v70 = QuickFX({
            FX = script_vfx.Ground,
            Maid = u65._maid,
            Anchor = CFrame2 * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.4, 0) * CFrame.Angles(0, 0, 0)
        });

        if v67 > 1 then
            LifeScale({
                FX = v70,
                Scale = v67 * 2
            });
        end;

        PlayAttachment(v70, nil, {
            MeshIgnore = true
        });

        if not shared.ismobile then
            MeshEmit.Emit(v70);
        end;

        if MaxCharge >= 2 then
            library.LifeScale({
                Scale = 2,
                FX = v70
            });
        end;

        v70:ScaleTo(v68);
        local v71 = CFrame2;

        for _, descendant in pairs(v70:GetDescendants()) do
            if descendant:IsA("ObjectValue") then
                local Attribute = descendant:GetAttribute("MaxSize");

                if Attribute then
                    descendant:SetAttribute("MaxSize", NumberRange.new(Attribute.Min * v68, Attribute.Max * v68));
                end;
            end;
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map };

        if MaxCharge >= 2 then
            local v72 = game.Workspace:Raycast(CFrame2.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);
            local v73 = {};

            for i = 1, Random_new_ret:NextNumber(8, 12) do
                local v74;

                if v72 then
                    local u75 = u65._maid:give(Instance.new("Part"));
                    local v76 = Random_new_ret:NextNumber(1, 3) * v68;
                    u75.Size = Vector3.new(v76, v76, v76);
                    u75.CollisionGroup = "nocol";
                    u75.Material = v72.Material;
                    u75.Color = v72.Instance.Color;
                    u75:PivotTo(CFrame.new(v72.Position) * CFrame.Angles(Random_new_ret:NextNumber(-5, 5), Random_new_ret:NextNumber(-5, 5), Random_new_ret:NextNumber(-5, 5)));
                    u75.Parent = EFP;
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.MaxForce = Vector3.new(1, 1, 1) * (1 / 0);
                    local CFrame_Angles = CFrame.Angles;
                    local v77 = Random_new_ret:NextNumber(-35, 35);
                    local v78 = (v71 * CFrame_Angles(0, math.rad(v77), 0)).lookVector * -50;
                    local v79 = Random_new_ret:NextNumber(5, 10);
                    BodyVelocity.Velocity = (v78 + Vector3.new(0, v79, 0) * v68 * v76) * Random_new_ret:NextNumber(0.9, 1.3);
                    BodyVelocity.Parent = u75;
                    game.Debris:AddItem(BodyVelocity, 0.1);
                    table.insert(v73, u75);
                    task.delay(Random_new_ret:NextNumber(0.5, 1) * v68, function() -- Line: 601
                        -- upvalues: TweenService (ref), u75 (copy), Random_new_ret (ref)
                        TweenService:Create(u75, TweenInfo.new(Random_new_ret:NextNumber(1, 2), Enum.EasingStyle.Sine), {
                            Transparency = 1,
                            Size = Vector3.new(0, 0, 0)
                        }):Play();
                        game.Debris:AddItem(u75, 2);
                    end);
                    v74 = i;
                else
                    v74 = i;
                end;
            end;
        end;

        local v80 = u65._maid:give(Instance.new("PointLight"));
        v80.Color = Color3.fromRGB(255, 136, 0);
        v80.Brightness = 10;
        v80.Range = 35;
        v80.Parent = HumanoidRootPart;
        TweenService:Create(v80, TweenInfo.new(0.3), {
            Brightness = 0
        }):Play();
        TweenService:Create(v80, TweenInfo.new(0.3), {
            Range = 0
        }):Play();
        game.Debris:AddItem(v80, 0.5);
        local RaycastParams_new_ret2 = RaycastParams.new();
        RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret2.FilterDescendantsInstances = { game.Workspace.Map };
        game.Workspace:Raycast(Char.Torso.CFrame.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret2);
        local _ = v68 > 1;
        local v81 = QuickFX({
            FX = script_vfx.Shoot2,
            Maid = u65._maid,
            Anchor = CFrame2 * CFrame.new(0, 0, -5)
        });

        if v67 > 1 then
            LifeScale({
                FX = v81,
                Scale = v67
            });
        end;

        for _, descendant in pairs(v81:GetDescendants()) do
            if descendant:IsA("ObjectValue") then
                local Attribute = descendant:GetAttribute("MaxSize");

                if Attribute then
                    descendant:SetAttribute("MaxSize", NumberRange.new(Attribute.Min * v68, Attribute.Max * v68));
                end;
            end;
        end;

        for _, descendant in pairs(v81:GetDescendants()) do
            if descendant:IsA("ObjectValue") then
                local Attribute = descendant:GetAttribute("Speed");
                local v82 = v67 > 1 and (v67 * 0.45 or 1) or 1;

                if v67 > 1 and Attribute then
                    descendant:SetAttribute("Speed", NumberRange.new(Attribute.Min / v82, Attribute.Max / v82));
                end;
            end;
        end;

        if MaxCharge >= 2 then
            library.LifeScale({
                Scale = 2,
                FX = v81
            });
        end;

        PlayAttachment(v81, nil, {
            MeshIgnore = true
        });

        if not shared.ismobile then
            MeshEmit.Emit(v81);
        end;

        if not IsCounter then
            SideRocks({
                Anchor = CFrame2
            });
        end;

        local v83 = u65._maid:give(script_vfx.WindBeamsGround:Clone());
        v83:ScaleTo(0.6);
        v83:PivotTo(CFrame2 * CFrame.new(0, 0, -5));
        v83.Parent = EFP;

        for _, descendant in pairs(v83:GetDescendants()) do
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

    if not u66 then
        u66 = true;
        u65._maid:doCleaning();
    end;
end;

return v1;