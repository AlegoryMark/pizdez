-- ModuleScript: Rework2
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Rework2

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(script.Parent.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local dtwait = library.dtwait;
local EFP = library.EFP;
local _ = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local _ = library.Able;
local LifeScale = library.LifeScale;
local QuickFX = library.QuickFX;
local _ = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local RunService = game:GetService("RunService");

local function RaycastDown(p3) -- Line: 47
    local v4 = workspace:Raycast(p3 + Vector3.new(0, 200, 0), Vector3.new(0, -500, 0));

    if v4 then
        return v4.Position.Y;
    end;

    return nil;
end;

function v1.FirstEvent(p5) -- Line: 55
    -- upvalues: u2 (copy), Maid (copy)
    local u6 = setmetatable({}, u2);
    u6._maid = Maid.new();
    local u7 = false;

    local function Clean() -- Line: 64
        -- upvalues: u7 (ref), u6 (copy)
        if not u7 then
            u7 = true;
            u6._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 71
        -- upvalues: u7 (ref), u6 (copy)
        if not u7 then
            u7 = true;
            u6._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 77, Name: FirstEvent
    end);
    wait(10);

    if not u7 then
        u7 = true;
        u6._maid:doCleaning();
    end;
end;

local function GenerateCubicPoints(p8, p9) -- Line: 90
    -- upvalues: Random_new_ret (copy)
    local Position = p8.Position;
    local math_random_ret = math.random(-0.1, 0.1);
    local v10 = Position + Vector3.new(math_random_ret, 0, math.random(-0.1, 0.1));
    local X = v10.X;
    local v11 = workspace:Raycast(v10 + Vector3.new(0, 200, 0), Vector3.new(0, -500, 0));
    local v12;

    if v11 then
        v12 = v11.Position.Y;
    else
        v12 = nil;
    end;

    local Vector3_new_ret = Vector3.new(X, v12, v10.Z);
    local v13, v14, v15 = p8:ToOrientation();
    local CFrame_new = CFrame.new;
    local v16 = Vector3_new_ret.X + math.random(-12, 12);
    local v17 = Vector3_new_ret.Y + Random_new_ret:NextNumber(-12, 12);
    local v18 = Vector3_new_ret.Z + math.random(-12, 12);
    local v19 = CFrame_new((Vector3.new(v16, v17, v18))) * CFrame.Angles(v13, v14, v15) * CFrame.new(0, 0, -20).Position;
    local CFrame_new2 = CFrame.new;
    local v20 = v19.X + math.random(-1, 1);
    local Y = v19.Y;
    local v21 = v19.Z + math.random(-1, 1);

    return Vector3_new_ret, v19, CFrame_new2((Vector3.new(v20, Y, v21))) * CFrame.Angles(v13, v14, v15) * CFrame.new(0, 0, 40).Position, p9;
end;

function cubicBezier(p22, p23, p24, p25, p26)
    return (1 - p22) ^ 3 * p23 + 3 * (1 - p22) ^ 2 * p22 * p24 + 3 * (1 - p22) * p22 ^ 2 * p25 + p22 ^ 3 * p26;
end;

function v1.BarrageEvent(p27) -- Line: 109
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), Random_new_ret (copy), EFP (copy), TweenService (copy), QuickFX (copy), LifeScale (copy), PlayAttachment (copy), script_vfx (copy), GenerateCubicPoints (copy), RunService (copy), dtwait (copy)
    local Data = p27.Data;
    local Char = Data.Char;
    local Victim = Data.Victim;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u28 = setmetatable({}, u2);
    u28._maid = Maid.new();
    local u29 = false;

    local function _() -- Line: 122
        -- upvalues: u29 (ref), u28 (copy)
        if not u29 then
            u29 = true;
            u28._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 129
        -- upvalues: u29 (ref), u28 (copy)
        if not u29 then
            u29 = true;
            u28._maid:doCleaning();
        end;
    end);
    local Vfxmodule = require(game.ReplicatedStorage.Resources.Vfxmodule);
    task.spawn(function() -- Line: 135, Name: BarrageEvent
        -- upvalues: script_vfx (ref), HumanoidRootPart (copy), Random_new_ret (ref), EFP (ref), TweenService (ref), Vfxmodule (copy), QuickFX (ref), u28 (copy), LifeScale (ref), Char (copy), PlayAttachment (ref), script_vfx (ref), GenerateCubicPoints (ref), RunService (ref), dtwait (ref), Victim (copy)
        local u30 = {
            "rbxassetid://80094963642636",
            "rbxassetid://77191568770956",
            "rbxassetid://131834225033644",
            "rbxassetid://96074836555221",
            "rbxassetid://130653565024280",
            "rbxassetid://117255163919608",
            "rbxassetid://90758989309618",
            "rbxassetid://140607388233648",
            "rbxassetid://133064565876159",
            "rbxassetid://97689513161208",
            "rbxassetid://74727979343799",
            "rbxassetid://86206635490637",
            "rbxassetid://85243741373505",
            "rbxassetid://132657985569475",
            "rbxassetid://95634520563353",
            "rbxassetid://77553159093769",
            "rbxassetid://118678487788583",
            "rbxassetid://140199460590695",
            "rbxassetid://126878148276558",
            "rbxassetid://88243407352278",
            "rbxassetid://89047892256469",
            "rbxassetid://91808589119171",
            "rbxassetid://84340146384458",
            "rbxassetid://113527243486045",
            "rbxassetid://89407445071636",
            "rbxassetid://89585202517260",
            "rbxassetid://118765909234791",
            "rbxassetid://96594009804683",
            "rbxassetid://105031383843109",
            "rbxassetid://83311423168054",
            "rbxassetid://132120241975221",
            "rbxassetid://76461066076084",
            "rbxassetid://112787615192584",
            "rbxassetid://100315427202524",
            "rbxassetid://109818030675534",
            "rbxassetid://122355126192622",
            "rbxassetid://91356719905547",
            "rbxassetid://137285920916197",
            "rbxassetid://92202015753019",
            "rbxassetid://131399161980219",
            "rbxassetid://135136687187468",
            "rbxassetid://116112256303651",
            "rbxassetid://133268356405971",
            "rbxassetid://93898145445736",
            "rbxassetid://72974831361931",
            "rbxassetid://74974088163922",
            "rbxassetid://84050002937523",
            "rbxassetid://114420538496140",
            "rbxassetid://73793823578413",
            "rbxassetid://95651548021098",
            "rbxassetid://139176284243401",
            "rbxassetid://89406871690932",
            "rbxassetid://85657882022356",
            "rbxassetid://124635101995775",
            "rbxassetid://136533001139571",
            "rbxassetid://80290863721668",
            "rbxassetid://83328973181320",
            "rbxassetid://134393613781673",
            "rbxassetid://87414506625753",
            "rbxassetid://122243525541300",
            "rbxassetid://133470877235705",
            "rbxassetid://117275333359949",
            "rbxassetid://123381830357499",
            "rbxassetid://104977788281495",
            "rbxassetid://127995633548231",
            "rbxassetid://124738728328642",
            "rbxassetid://75981423985567",
            "rbxassetid://91182287717473",
            "rbxassetid://107395808461741",
            "rbxassetid://89055422729833",
            "rbxassetid://109475564601190",
            "rbxassetid://98059650826528",
            "rbxassetid://86434460487978",
            "rbxassetid://125872151247664",
            "rbxassetid://94212830328880",
            "rbxassetid://83241209809465",
            "rbxassetid://128798307001952",
            "rbxassetid://127780550373414",
            "rbxassetid://117275690992236",
            "rbxassetid://113657699206730",
            "rbxassetid://117734185071687",
            "rbxassetid://127310383454496",
            "rbxassetid://83057762099284",
            "rbxassetid://111657605750257",
            "rbxassetid://79411719622289",
            "rbxassetid://93294935284581",
            "rbxassetid://99848775669913",
            "rbxassetid://70396436439056",
            "rbxassetid://85669558579559",
            "rbxassetid://128096215703595",
            "rbxassetid://84978451977469",
            "rbxassetid://96438688552146",
            "rbxassetid://116165000652831",
            "rbxassetid://108224899180004",
            "rbxassetid://83431768912251",
            "rbxassetid://124030876975837",
            "rbxassetid://95225318206089",
            "rbxassetid://118843178952981",
            "rbxassetid://95477612622720",
            "rbxassetid://84256023637653"
        };

        local function firstslash(p31) -- Line: 244
            -- upvalues: script_vfx (ref), HumanoidRootPart (ref), Random_new_ret (ref), EFP (ref), TweenService (ref), Vfxmodule (ref), u30 (copy)
            local v32 = script_vfx.firstslash:Clone();
            local v33 = HumanoidRootPart.CFrame * CFrame.new(0, 0, 0);
            local CFrame_Angles = CFrame.Angles;
            local v34 = Random_new_ret:NextNumber(-40, 40);
            v32.CFrame = v33 * CFrame_Angles(math.rad(v34), -1.0471975511965976, 0.6981317007977318);
            v32.Parent = EFP;
            TweenService:Create(v32, TweenInfo.new(1.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out, 0, false, 0), {
                CFrame = v32.CFrame * CFrame.Angles(0, 2.9670597283903604, 0)
            });
            Vfxmodule.textureflipbook(v32.Decal, u30, 0.2);
            local Vfxrotate = v32:FindFirstChild("Vfxrotate");
            local v35 = {
                CFrame = Vfxrotate.CFrame * CFrame.Angles(0, 3.12413936106985, 0)
            };
            local v36 = TweenService:Create(Vfxrotate, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v35);
            v36:Play();
            v36.Completed:Connect(function() -- Line: 264
                -- upvalues: Vfxrotate (copy)
                for _, descendant in Vfxrotate:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;
            end);
        end;

        local function Slash(p37) -- Line: 274
            -- upvalues: HumanoidRootPart (ref), Random_new_ret (ref), QuickFX (ref), script_vfx (ref), u28 (ref), LifeScale (ref)
            local v38 = HumanoidRootPart.CFrame * CFrame.new(0, 0, Random_new_ret:NextNumber(1, 2));
            local CFrame_Angles = CFrame.Angles;
            local v39 = Random_new_ret:NextNumber(-90, 90);
            local v40 = v38 * CFrame_Angles(0, 0, (math.rad(v39)));
            local u41;

            if p37 then
                u41 = QuickFX({
                    FX = script_vfx.Slash2,
                    Maid = u28._maid,
                    Anchor = v40
                });
            else
                u41 = QuickFX({
                    FX = script_vfx.Slash,
                    Maid = u28._maid,
                    Anchor = v40
                });
            end;

            local u42 = QuickFX({
                FX = script_vfx.SlashBeam,
                Maid = u28._maid,
                Anchor = v40
            });
            game.Debris:AddItem(u42, 0.3);
            u42:ScaleTo(Random_new_ret:NextNumber(0.5, 1));
            u41:ScaleTo(Random_new_ret:NextNumber(0.5, 1));
            LifeScale({
                Scale = 0.2,
                FX = u41
            });
            local Slash1 = u41.Model.Slash1;
            local TweenService2 = game:GetService("TweenService");

            for _, descendant in pairs(Slash1:GetDescendants()) do
                local u43 = descendant:GetAttribute("EmitCount") or 0;
                local v44 = descendant:GetAttribute("EmitDelay") or 0;
                local u45 = descendant:GetAttribute("EmitDuration") or 0;

                if descendant:IsA("Beam") then
                    local function EnableBeams() -- Line: 304
                        -- upvalues: u45 (copy), descendant (copy), u42 (copy), TweenService2 (copy), u41 (ref)
                        if u45 > 0 then
                            local u46 = descendant:Clone();
                            u46.Parent = u42.Model.SP10.R.yoo;
                            u46.Enabled = true;
                            TweenService2:Create(u46, TweenInfo.new(0.08000000000000002, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {
                                Width0 = 0,
                                Width1 = 0
                            }):Play();
                            task.delay(0.2, function() -- Line: 313
                                -- upvalues: u46 (copy), u41 (ref)
                                u46:Destroy();
                                u41:Destroy();
                            end);
                        end;
                    end;

                    if v44 == 0 then
                        EnableBeams();
                    else
                        task.delay(v44, function() -- Line: 323
                            -- upvalues: EnableBeams (copy)
                            EnableBeams();
                        end);
                    end;
                elseif descendant:IsA("ParticleEmitter") then
                    local function EnableFX() -- Line: 329
                        -- upvalues: u45 (copy), descendant (copy)
                        if u45 > 0 then
                            descendant.Enabled = true;
                            task.delay(u45, function() -- Line: 332
                                -- upvalues: descendant (ref)
                                descendant.Enabled = false;
                            end);
                        end;
                    end;

                    if v44 == 0 then
                        descendant:Emit(u43);

                        if u45 > 0 then
                            descendant.Enabled = true;
                            task.delay(u45, function() -- Line: 332
                                -- upvalues: descendant (copy)
                                descendant.Enabled = false;
                            end);
                        end;
                    else
                        task.delay(v44, function() -- Line: 342
                            -- upvalues: descendant (copy), u43 (copy), u45 (copy)
                            descendant:Emit(u43);

                            if u45 > 0 then
                                descendant.Enabled = true;
                                task.delay(u45, function() -- Line: 332
                                    -- upvalues: descendant (ref)
                                    descendant.Enabled = false;
                                end);
                            end;
                        end);
                    end;
                end;
            end;

            local attach0 = u41.Part.attach0;
            local TweenService3 = game:GetService("TweenService");

            for _, descendant in pairs(attach0:GetDescendants()) do
                local u47 = descendant:GetAttribute("EmitCount") or 0;
                local v48 = descendant:GetAttribute("EmitDelay") or 0;
                local u49 = descendant:GetAttribute("EmitDuration") or 0;

                if descendant:IsA("Beam") then
                    local function u50() -- Line: 361
                        -- upvalues: u49 (copy), descendant (copy), TweenService3 (copy)
                        if u49 > 4 then
                            descendant.Width1 = 10;
                            descendant.Width0 = 10;
                            descendant.Enabled = true;
                            TweenService3:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, false), {
                                Width1 = 0,
                                Width0 = 0
                            }):Play();
                            task.delay(1, function() -- Line: 367
                                -- upvalues: descendant (ref)
                                descendant.Enabled = false;
                            end);
                        end;
                    end;

                    if v48 == 0 then
                        u50();
                    else
                        task.delay(v48, function() -- Line: 376
                            -- upvalues: u50 (copy)
                            u50();
                        end);
                    end;
                elseif descendant:IsA("ParticleEmitter") then
                    local function _() -- Line: 382
                        -- upvalues: u49 (copy), descendant (copy)
                        if u49 > 0 then
                            descendant.Enabled = true;
                            task.delay(u49, function() -- Line: 385
                                -- upvalues: descendant (ref)
                                descendant.Enabled = false;
                            end);
                        end;
                    end;

                    if v48 == 0 then
                        descendant:Emit(u47);

                        if u49 > 0 then
                            descendant.Enabled = true;
                            task.delay(u49, function() -- Line: 385
                                -- upvalues: descendant (copy)
                                descendant.Enabled = false;
                            end);
                        end;
                    else
                        task.delay(v48, function() -- Line: 395
                            -- upvalues: descendant (copy), u47 (copy), u49 (copy)
                            descendant:Emit(u47);

                            if u49 > 0 then
                                descendant.Enabled = true;
                                task.delay(u49, function() -- Line: 385
                                    -- upvalues: descendant (ref)
                                    descendant.Enabled = false;
                                end);
                            end;
                        end);
                    end;
                end;
            end;
        end;

        local u51 = u28._maid:give(Instance.new("NumberValue"));
        u51.Value = 1;
        TweenService:Create(u51, TweenInfo.new(2, Enum.EasingStyle.Sine), {
            Value = 0.5
        }):Play();
        local u52 = 0;

        local function PunchShockwave() -- Line: 414
            -- upvalues: script_vfx (ref), Char (ref), TweenService (ref), PlayAttachment (ref), HumanoidRootPart (ref), Random_new_ret (ref), script_vfx (ref), LifeScale (ref), u51 (copy)
            local u53 = script_vfx.PunchShockwave:Clone();
            u53.Parent = workspace.Effects;
            task.delay(1, function() -- Line: 419
                -- upvalues: u53 (copy)
                u53:Destroy();
            end);
            local v54 = Random.new():NextNumber(3, -3);
            local CFrame_new = CFrame.new;
            local Position = Char.HumanoidRootPart.CFrame.Position;
            local v55 = Random.new():NextNumber(3, -3);
            local v56 = Random.new():NextNumber(1, -1);
            local Random_new_ret2 = Random.new();
            u53:SetPrimaryPartCFrame(CFrame_new(Position + Vector3.new(v55, v56, Random_new_ret2:NextNumber(-3.5, -0.5))) * CFrame.Angles(math.rad(v54), math.rad(v54), (math.rad(v54))) * CFrame.new(0, 0, 0));
            u53:ScaleTo(0.8);
            TweenService:Create(u53.Start, TweenInfo.new(0.06, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = u53.End.Size,
                CFrame = u53.End.CFrame
            }):Play();
            task.delay(0.001, function() -- Line: 441
                if math.random(1, 2) == 1 then
                end;
            end);
            task.spawn(function() -- Line: 451
                -- upvalues: u53 (copy), TweenService (ref)
                local Shockwave = u53.Shockwave;
                local CFrame2 = Shockwave.PrimaryPart.CFrame;
                local CFrame_Angles = CFrame.Angles;
                local math_random_ret = math.random(0, 360);
                Shockwave:SetPrimaryPartCFrame(CFrame2 * CFrame_Angles(math.rad(math_random_ret), 0, 0));
                local Start = u53.Shockwave.Start;
                local End = u53.Shockwave.End;
                TweenService:Create(Start, TweenInfo.new(0.045, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    CFrame = End.CFrame
                }):Play();
                TweenService:Create(Start.Mesh, TweenInfo.new(0.045, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Scale = End.Mesh.Scale
                }):Play();
                TweenService:Create(Start.Decal, TweenInfo.new(0.045, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
            end);
            task.spawn(function() -- Line: 466
                -- upvalues: u53 (copy), TweenService (ref)
                local ShockwaveThin = u53.ShockwaveThin;
                local CFrame2 = ShockwaveThin.PrimaryPart.CFrame;
                local CFrame_Angles = CFrame.Angles;
                local math_random_ret = math.random(0, 360);
                ShockwaveThin:SetPrimaryPartCFrame(CFrame2 * CFrame_Angles(0, math.rad(math_random_ret), 0));
                local Start = ShockwaveThin.Start;
                local End = ShockwaveThin.End;
                TweenService:Create(Start, TweenInfo.new(0.06, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    CFrame = End.CFrame
                }):Play();
                TweenService:Create(Start.Mesh, TweenInfo.new(0.06, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Scale = End.Mesh.Scale
                }):Play();
                TweenService:Create(Start.Decal, TweenInfo.new(0.06, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
            end);
            PlayAttachment(u53);
            local u57 = script_vfx.wallBarrage:Clone();
            u57:PivotTo(HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(2.5, -2.5), Random_new_ret:NextNumber(2.5, -2.5), Random_new_ret:NextNumber(2.3, -2.3)));
            task.delay(6, function() -- Line: 485
                -- upvalues: u57 (copy)
                u57:Destroy();
            end);
            u57.Parent = script_vfx;
            LifeScale({
                FX = u57,
                Scale = u51.Value
            });
        end;

        local function throw(p58, p59) -- Line: 495
            -- upvalues: GenerateCubicPoints (ref), u52 (ref), u28 (ref), script_vfx (ref), EFP (ref), Random_new_ret (ref), LifeScale (ref), u51 (copy), RunService (ref), dtwait (ref)
            local u60, u61, u62, u63 = GenerateCubicPoints(p58, p59);
            local u64;

            if u52 % 2 == 0 then
                u64 = u28._maid:give(script_vfx.trail1:Clone());
            else
                u64 = u28._maid:give(script_vfx.trail2:Clone());
            end;

            u64:SetPrimaryPartCFrame(p58);
            u64.Parent = EFP;
            u64:ScaleTo(Random_new_ret:NextNumber(0.9, 1));
            LifeScale({
                Scale = 0.2,
                FX = u64
            });

            for _, child in pairs(u64.trail1["1"]:GetChildren()) do
                if child:IsA("Trail") then
                    local _ = child.Lifetime;
                    child.Lifetime = child.Lifetime * u51.Value;
                end;
            end;

            local u65 = nil;
            local u66 = Random_new_ret:NextNumber(0.2, 0.15) * u51.Value;
            local u67 = 0;
            local u68 = nil;
            u68 = RunService.RenderStepped:Connect(function(p69) -- Line: 537
                -- upvalues: u67 (ref), u66 (copy), u60 (copy), u61 (copy), u62 (copy), u63 (copy), u64 (ref), u65 (ref), u68 (ref)
                u67 = math.min(u67 + p69 / u66, 1);
                local v70 = cubicBezier(u67, u60, u61, u62, u63);
                local v71 = cubicBezier(math.min(u67 + 0.1, 1), u60, u61, u62, u63);
                u64:SetPrimaryPartCFrame(CFrame.lookAt(v70, v71));

                if u67 >= 0.95 and not u65 then
                    u65 = true;
                end;

                if u67 >= 1 then
                    u68:Disconnect();
                end;
            end);
            u28._maid:give(u68);
            task.wait(u66);
            LifeScale({
                Scale = 1.5,
                FX = u64
            });
            dtwait(u66);

            for _, descendant in u64:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Destroy();
                end;
            end;
        end;

        task.spawn(function() -- Line: 568
            -- upvalues: u52 (ref), throw (copy), HumanoidRootPart (ref), Random_new_ret (ref), Victim (ref), dtwait (ref), u51 (copy)
            local v72 = tick();
            local v73 = false;

            while tick() - v72 < 2.5 do
                u52 = u52 + 1;

                for i = 1, tick() - v72 > 1.7 and 2 or 1 do
                    task.spawn(function() -- Line: 581
                        -- upvalues: throw (ref), HumanoidRootPart (ref), Random_new_ret (ref), Victim (ref)
                        throw(HumanoidRootPart.CFrame * CFrame.new(0, 0, Random_new_ret:NextNumber(9, 15)) * CFrame.new(Random_new_ret:NextNumber(-30, 30), Random_new_ret:NextNumber(-30, 30), Random_new_ret:NextNumber(-30, 30)) * CFrame.new(Random_new_ret:NextNumber(-16, 16) * 1, Random_new_ret:NextNumber(-0.3, 0.3) * 1, Random_new_ret:NextNumber(15, 8) * 1), Victim.HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-1, 1) * 1, Random_new_ret:NextNumber(-1, 1) * 1, Random_new_ret:NextNumber(0.1, 0.2) * 1).Position);
                    end);
                    local _ = i;
                end;

                if u52 % 2 == 0 then
                    v73 = not v73;
                end;

                dtwait(0.05 * u51.Value);
            end;
        end);
    end);
    wait(10);

    if not u29 then
        u29 = true;
        u28._maid:doCleaning();
    end;
end;

return v1;