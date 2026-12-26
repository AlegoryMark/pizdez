-- ModuleScript: GodSlayer
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/GodSlayer

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local _ = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local _ = libraryNew.dtwait;
local _ = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local RaiseZIndex = libraryNew.RaiseZIndex;
local _ = libraryNew.Able;
local _ = libraryNew.LifeScale;
local _ = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local BoatTween = require(game.ReplicatedStorage.BoatTween);
local u2 = {};
u2.__index = u2;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local Camera = game.Workspace.Camera;

local function tween(u3, u4, u5) -- Line: 37
    -- upvalues: TweenService (copy)
    task.spawn(function() -- Line: 38
        -- upvalues: u5 (copy), TweenService (ref), u3 (copy), u4 (copy)
        if u5.size then
            TweenService:Create(u3, u4, {
                CFrame = u5.cframe,
                Size = u5.size
            }):Play();
        else
            TweenService:Create(u3, u4, {
                CFrame = u5.cframe
            }):Play();
        end;

        for _, child in pairs(u3:GetChildren()) do
            if child:IsA("Decal") then
                TweenService:Create(child, u4, {
                    Transparency = u5.transparency
                }):Play();
            end;
        end;

        TweenService:Create(u3:FindFirstChildWhichIsA("SpecialMesh"), u4, {
            Scale = u5.scale
        }):Play();
    end);
end;

local function _(p6, p7) -- Line: 54
    local shared_ray_ret = shared.ray({
        dir = Vector3.new(0, -100, 0),
        orig = p6.Position
    });

    if shared_ray_ret then
        for _, descendant in pairs(p6:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") and tostring(descendant) == "smoke" then
                descendant.Color = ColorSequence.new(shared_ray_ret.Color);
            end;
        end;
    end;
end;

local u8 = {
    Spin = { "rbxassetid://138228326519163", "rbxassetid://129382814532678", "rbxassetid://132494843370959", "rbxassetid://94486941624780", "rbxassetid://70857034403862", "rbxassetid://70582073983631", "rbxassetid://93696823057937", "rbxassetid://86470311024653", "rbxassetid://95657374097706", "rbxassetid://86794842387742", "rbxassetid://81741707944516", "rbxassetid://120747920075793", "rbxassetid://72693234491501", "rbxassetid://120577577345908", "rbxassetid://0" },
    Spin2 = { "rbxassetid://87808364522754", "rbxassetid://97396795837603", "rbxassetid://103618766086184", "rbxassetid://139944565334036", "rbxassetid://106534964430582", "rbxassetid://71124712309714", "rbxassetid://73496377553639", "rbxassetid://81921686263481", "rbxassetid://98106931114108", "rbxassetid://124460942892406", "rbxassetid://129799988238610", "rbxassetid://136148893514977", "rbxassetid://84674758484511", "rbxassetid://73366967838808", "rbxassetid://89325737180579", "rbxassetid://0" },
    Spin3 = { "rbxassetid://129245566037783", "rbxassetid://88610022940325", "rbxassetid://80427504890846", "rbxassetid://136590340566946", "rbxassetid://106296630028156", "rbxassetid://123056184130335", "rbxassetid://88398219487979", "rbxassetid://76722150904305", "rbxassetid://92051885296684", "rbxassetid://97579231437413", "rbxassetid://95390148636179", "rbxassetid://87598847245940", "rbxassetid://111938773661613", "rbxassetid://97816623820403", "rbxassetid://109539613835206", "rbxassetid://124802150644170", "rbxassetid://128613651389627", "rbxassetid://107696340394946", "rbxassetid://137853787716465", "rbxassetid://0" },
    RW2 = { "rbxassetid://126925507953778", "rbxassetid://126424592093446", "rbxassetid://121723581671791", "rbxassetid://82249141429729", "rbxassetid://78785744304040", "rbxassetid://94275280431085", "rbxassetid://129330080192867" },
    RW1 = { "rbxassetid://124744690971305", "rbxassetid://85552106776950", "rbxassetid://133731273943587", "rbxassetid://80213779921200", "rbxassetid://116461514000664" },
    ShockWindRush2 = { "rbxassetid://136600584459375", "rbxassetid://120382455286895", "rbxassetid://96586549447625", "rbxassetid://87094387531684", "rbxassetid://121173712033883", "rbxassetid://93541903927972", "rbxassetid://124058408319244", "rbxassetid://90170274067382", "rbxassetid://85110518927428", "rbxassetid://117305595285723", "rbxassetid://91098249281539", "rbxassetid://72959016160975", "rbxassetid://78933384421651", "rbxassetid://124279142023515", "rbxassetid://132660251102106", "rbxassetid://137009166622014", "rbxassetid://83995605414755", "rbxassetid://107002648386080", "rbxassetid://70519167464961", "rbxassetid://121491427182454", "rbxassetid://0" },
    WindBack = { "rbxassetid://132020080411258", "rbxassetid://114394786516123", "rbxassetid://82535924222735", "rbxassetid://74617171577120", "rbxassetid://125193979866253", "rbxassetid://77120754159431", "rbxassetid://122424735593546", "rbxassetid://110733290682021", "rbxassetid://77634907037263", "rbxassetid://107935035004646", "rbxassetid://100834927019716", "rbxassetid://95353252744651", "rbxassetid://123713442204508", "rbxassetid://118911523943515", "rbxassetid://103391073966658", "rbxassetid://0" },
    CameraWind = { "rbxassetid://126651098904179", "rbxassetid://75249542467434", "rbxassetid://108621096169432", "rbxassetid://105810885699200", "rbxassetid://140108946107149", "rbxassetid://94861483585384", "rbxassetid://97899181274431", "rbxassetid://98766547675993", "rbxassetid://104494826428011", "rbxassetid://104494826428011", "rbxassetid://100823886977859", "rbxassetid://100823886977859", "rbxassetid://136100209102647", "rbxassetid://136100209102647", "rbxassetid://132691259595524", "rbxassetid://0" },
    BarrageWind = { "rbxassetid://88466005487958", "rbxassetid://107067286293950", "rbxassetid://104931738670373", "rbxassetid://136884745624957", "rbxassetid://90030081344923", "rbxassetid://115320713566888", "rbxassetid://123240519464112", "rbxassetid://113148580562155", "rbxassetid://73678769193207", "rbxassetid://91690475863151", "rbxassetid://127418190214408", "rbxassetid://130343079644358", "rbxassetid://135925873487889", "rbxassetid://131889898097629", "rbxassetid://0" },
    Swirl = { "rbxassetid://131036728956859", "rbxassetid://123932433063613", "rbxassetid://94222999771640", "rbxassetid://106883620957380", "rbxassetid://124264165042628", "rbxassetid://135677946593316", "rbxassetid://99336096076015", "rbxassetid://70548460519223", "rbxassetid://126452000810890", "rbxassetid://114266435263251", "rbxassetid://90134342898424", "rbxassetid://91335772461917", "rbxassetid://111745403972784", "rbxassetid://85076255323683", "rbxassetid://83495466638717", "rbxassetid://102387034050463", "rbxassetid://70676798712637", "rbxassetid://76640557419067", "rbxassetid://93192532649109", "rbxassetid://84514459654196", "rbxassetid://0" },
    Nah = { "rbxassetid://112101803881749", "rbxassetid://124279540927090", "rbxassetid://124428896473682", "rbxassetid://123111899210069", "rbxassetid://95200657405341", "rbxassetid://117121316659466", "rbxassetid://127962160155271", "rbxassetid://105330902948664", "rbxassetid://91057300348402", "rbxassetid://110716827045035", "rbxassetid://120950353175501", "rbxassetid://86407188958451", "rbxassetid://110879493209569", "rbxassetid://71782281798541", "rbxassetid://0" },
    FlipB = { "rbxassetid://89492159507261", "rbxassetid://119754772216468", "rbxassetid://80174966822200", "rbxassetid://123481351846767", "rbxassetid://83810902609506", "rbxassetid://96639297616472", "rbxassetid://105404170717809", "rbxassetid://95801883785180", "rbxassetid://106338635849877", "rbxassetid://137202521535001", "rbxassetid://127059755389247", "rbxassetid://96996233358749", "rbxassetid://101130978359066", "rbxassetid://101091935684391", "rbxassetid://107476904861972", "rbxassetid://132827050636028", "rbxassetid://81300426874273", "rbxassetid://124262543194702", "rbxassetid://122291503250004", "rbxassetid://137151256733720" },
    RushWind = { "rbxassetid://110372583394985", "rbxassetid://84294996397753", "rbxassetid://96275913282742", "rbxassetid://74902273437755", "rbxassetid://74652924914207", "rbxassetid://101438518530535", "rbxassetid://86239758618866", "rbxassetid://89529471260428", "rbxassetid://92315413745481", "rbxassetid://99612702098163", "rbxassetid://103475922125650", "rbxassetid://85628472526943", "rbxassetid://128985278277539", "rbxassetid://0" },
    WindBurst = { "rbxassetid://107982265329303", "rbxassetid://106371442275817", "rbxassetid://113743472066537", "rbxassetid://94950482959688", "rbxassetid://72184864725153", "rbxassetid://139528487037480", "rbxassetid://92594127830611", "rbxassetid://137483981664289", "rbxassetid://111912642437360" },
    Bw = { "rbxassetid://96361403080672", "rbxassetid://114394138101413", "rbxassetid://120219967399902", "rbxassetid://125883666979453", "rbxassetid://73765955652322", "rbxassetid://99807397232042", "rbxassetid://137382872246789", "rbxassetid://75867886337527", "rbxassetid://136650845519736", "rbxassetid://115015903394963", "rbxassetid://118699496626189", "rbxassetid://132306012866214", "rbxassetid://118975985322755", "rbxassetid://131010469024219", "rbxassetid://132849407457630", "rbxassetid://100183302834431", "rbxassetid://101897751399688", "rbxassetid://87915374502345", "rbxassetid://137890200971560", "rbxassetid://71276773892441" },
    Wi = { "rbxassetid://75864411023119", "rbxassetid://90673150672215", "rbxassetid://75142865934865", "rbxassetid://124820684439571", "rbxassetid://138138041388671", "rbxassetid://86539772512949", "rbxassetid://93146501049070", "rbxassetid://116428129160095", "rbxassetid://138141953161088", "rbxassetid://138967124580490", "rbxassetid://127593248074413", "rbxassetid://75930380792526", "rbxassetid://88622921998947", "rbxassetid://78050133668826", "rbxassetid://94732273783934", "rbxassetid://90984344783232", "rbxassetid://131016886695324", "rbxassetid://0" },
    At1 = { "rbxassetid://113855533794295", "rbxassetid://117040210682826", "rbxassetid://130930131813778", "rbxassetid://136027269014081", "rbxassetid://138521262847545", "rbxassetid://133441825566110", "rbxassetid://127747298194809", "rbxassetid://84759588321510", "rbxassetid://104493218700099", "rbxassetid://83244619168173", "rbxassetid://134196827499513", "rbxassetid://117217658034448", "rbxassetid://124462592419393", "rbxassetid://140403231940629", "rbxassetid://0" },
    At2 = { "rbxassetid://105274036483018", "rbxassetid://112537271473564", "rbxassetid://131768365460435", "rbxassetid://136883061330775", "rbxassetid://133294280477189", "rbxassetid://126080243067770", "rbxassetid://115863980607881", "rbxassetid://106040034540879", "rbxassetid://82501005811607", "rbxassetid://105080358227553", "rbxassetid://105220090400065", "rbxassetid://96755099307166", "rbxassetid://122467493535196", "rbxassetid://139439956489106", "rbxassetid://0" },
    MeshImpact = { "rbxassetid://111303036220650", "rbxassetid://100994923821289", "rbxassetid://103117560072861", "rbxassetid://82878171834679", "rbxassetid://124886913692475", "rbxassetid://86697599441138", "rbxassetid://95723147536717", "rbxassetid://91416378600959", "rbxassetid://115264504708422", "rbxassetid://106912811891761", "rbxassetid://116283726534780", "rbxassetid://110194954041305", "rbxassetid://87515997096282", "rbxassetid://105040419656969", "rbxassetid://125909967609358", "rbxassetid://0" },
    RedWind = { "rbxassetid://121116478378450", "rbxassetid://71741902001133", "rbxassetid://73685257102884", "rbxassetid://112332886746301", "rbxassetid://108312458724731", "rbxassetid://138671196924671", "rbxassetid://89510611727914", "rbxassetid://102510322570048", "rbxassetid://86537097801455", "rbxassetid://85374083572604", "rbxassetid://105223173182970", "rbxassetid://70940245812084", "rbxassetid://118051599941771", "rbxassetid://98914369780079", "rbxassetid://130418988180098", "rbxassetid://74902817038143", "rbxassetid://125301471707493", "rbxassetid://90133058630033", "rbxassetid://91472849765345", "rbxassetid://0" }
};
local u15 = {
    Debris = function(p9: userdata, p10: number) -- Line: 447, Name: Debris
        task.delay(p10, p9.Destroy, p9);
    end,

    Tween = function(p11: userdata, p12: userdata, p13: any) -- Line: 451, Name: Tween
        -- upvalues: TweenService (copy)
        local v14 = TweenService:Create(p11, p12, p13);
        v14:Play();
        v14:Destroy();
    end
};

local function particleEm(p16) -- Line: 457
    for _, descendant in p16:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            task.spawn(function() -- Line: 460
                -- upvalues: descendant (copy)
                if descendant:GetAttribute("EmitDelay") then
                    task.wait(descendant:GetAttribute("EmitDelay"));
                end;

                if descendant:GetAttribute("EmitCount") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;

                if descendant:GetAttribute("EmitDuration") then
                    descendant.Enabled = true;
                    task.wait(descendant:GetAttribute("EmitDuration"));
                    descendant.Enabled = false;
                end;
            end);
        end;

        if descendant:IsA("Beam") or descendant:IsA("Trail") then
            task.spawn(function() -- Line: 475
                -- upvalues: descendant (copy)
                if descendant:GetAttribute("EmitDelay") then
                    task.wait(descendant:GetAttribute("EmitDelay"));
                end;

                if descendant:GetAttribute("EmitDuration") then
                    descendant.Enabled = true;
                    task.wait(descendant:GetAttribute("EmitDuration"));
                    descendant.Enabled = false;
                end;
            end);
        end;
    end;
end;

function u15.MeshFlipbook(u17: userdata, u18: userdata, u19: number) -- Line: 489
    task.spawn(function() -- Line: 490
        -- upvalues: u17 (copy), u18 (copy), u19 (copy)
        if u17:IsA("Beam") then
            for i = 1, #u18 do
                u17.Texture = u18[i];
                task.wait(u19);
                local _ = i;
            end;

            return;
        end;

        for i = 1, #u18 do
            u17.Texture = u18[i];
            task.wait(u19);
            local _ = i;
        end;
    end);
end;

function u15.Emitt(p20) -- Line: 506
    -- upvalues: particleEm (copy)
    particleEm(p20);
end;

local function RandomNumber(p21: number, p22: number) -- Line: 511
    return Random.new():NextNumber(p21, p22);
end;

local function QuadBezier(p23: number, p24: vector, p25: vector, p26: vector) -- Line: 515
    local v27 = 1 - p23;

    return v27 ^ 2 * p24 + v27 * 2 * p23 * p25 + p23 ^ 2 * p26;
end;

local function ScreenFlip(u28: userdata, u29: userdata, u30: number) -- Line: 521
    task.spawn(function() -- Line: 522
        -- upvalues: u29 (copy), u28 (copy), u30 (copy)
        for i = 1, #u29 do
            u28.Image = u29[i];
            task.wait(u30);
            local _ = i;
        end;
    end);
end;

local function PseudoWeld(u31: userdata, u32: userdata, u33: number) -- Line: 530
    task.spawn(function() -- Line: 531
        -- upvalues: u33 (copy), u31 (copy), u32 (copy)
        local u34 = 0;
        local u35 = nil;
        u35 = game:GetService("RunService").Heartbeat:Connect(function(p36) -- Line: 533
            -- upvalues: u34 (ref), u33 (ref), u35 (ref), u31 (ref), u32 (ref)
            if u33 <= u34 then
                u35:Disconnect();
                u35 = nil;
            end;

            u31:PivotTo(u32.CFrame);
            u34 = u34 + p36;
        end);
    end);
end;

local function ClearVfx(p37: userdata) -- Line: 543
    for _, descendant in p37:GetDescendants() do
        if descendant:IsA("Script") or (descendant:IsA("ModuleScript") or (descendant:IsA("LocalScript") or (descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail"))))) then
            descendant:Destroy();
        end;
    end;
end;

local function EnableSceneLight(p38: userdata, p39: any) -- Line: 551
    for _, descendant in p38:GetDescendants() do
        if descendant:IsA("PointLight") or descendant:IsA("SpotLight") then
            if p39 == true then
                descendant.Enabled = true;
            elseif p39 == false then
                descendant.Enabled = false;
            end;
        end;
    end;
end;

function v1.FirstEvent(p40) -- Line: 564
    -- upvalues: u2 (copy), Maid (copy), u15 (copy), RandomNumber (copy), u8 (copy)
    local Char = p40.Data.Char;
    local _ = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u41 = setmetatable({}, u2);
    u41._maid = Maid.new();
    local u42 = false;

    local function Clean() -- Line: 577
        -- upvalues: u42 (ref), u41 (copy)
        if not u42 then
            u42 = true;
            u41._maid:doCleaning();
        end;
    end;

    task.delay(12, function() -- Line: 587
        -- upvalues: u42 (ref), u41 (copy)
        if not u42 then
            u42 = true;
            u41._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 592, Name: FirstEvent
        -- upvalues: u41 (copy), Char (copy), u15 (ref), RandomNumber (ref), u8 (ref)
        local u43 = u41._maid:give(script.FirstEventVfx:Clone());
        game.Debris:AddItem(u43, 8);
        u43:PivotTo(Char:GetPivot() * u43:GetAttribute("Offset"):Inverse());
        u43.Parent = game.Workspace.Thrown;
        u15.Emitt(u43.Jump);
        u43.Jump.J.PointLight.Brightness = 7;
        u15.Tween(u43.Jump.J.PointLight, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {
            Brightness = 0
        });

        for _, child in pairs(u43.Jump:GetChildren()) do
            local v44 = Char:FindFirstChild(child.Name);

            if v44 then
                child.Anchored = false;
                child.Massless = true;
                local Weld = Instance.new("Weld");
                Weld.Part0 = v44;
                Weld.Part1 = child;
                Weld.Parent = child;
            end;
        end;

        task.spawn(function() -- Line: 614
            -- upvalues: u43 (copy), RandomNumber (ref), u15 (ref)
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Built, game.Workspace.Map };

            for i = 1, 5 do
                local v45 = u43.FirstSlam.Part.CFrame * CFrame.new(Random.new():NextNumber(-4, 4), 0, RandomNumber(-4, 4));
                local v46;

                if game.Workspace:Raycast(v45.Position, Vector3.new(0, -15, 0), RaycastParams_new_ret) then
                    local u47 = script.Spec:Clone();
                    u15.Debris(u47, 3);
                    u47.Size = Vector3.new(1, 1, 1) * Random.new():NextNumber(0.65, 1.25);
                    u47.CFrame = u43.Jump.J.CFrame * CFrame.new(Random.new():NextNumber(-4, 4), 0, RandomNumber(-4, 4));
                    u47.Parent = workspace.Thrown;
                    local Position = u47.Position;
                    local Position2 = (u47.CFrame * CFrame.new(Random.new():NextNumber(-9, 9), Random.new():NextNumber(1, 3), RandomNumber(-9, 9))).Position;
                    local v48 = Random.new():NextNumber(-4, 4);
                    local v49 = Random.new():NextNumber(6, 15);
                    local u50 = Position2 + Vector3.new(v48, v49, RandomNumber(-4, 4));
                    local u51 = 0;
                    local u52 = Random.new():NextNumber(15, 55) / 55;
                    u15.Tween(u47, TweenInfo.new(u52, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                        Size = Vector3.new(0, 0, 0)
                    });
                    local u53 = nil;
                    u53 = game:GetService("RunService").RenderStepped:Connect(function(p54) -- Line: 640
                        -- upvalues: u51 (ref), u52 (copy), u47 (copy), u53 (ref), Position (copy), u50 (copy), Position2 (copy)
                        local v55 = u51 / u52;

                        if v55 >= 1 or not (u47 and u47.Parent) then
                            u53:Disconnect();
                            u53 = nil;
                        end;

                        local v56 = 1 - v55;
                        local v57 = v55 + 0.01;
                        local v58 = 1 - v57;
                        u47.CFrame = CFrame.lookAt(v56 ^ 2 * Position + v56 * 2 * v55 * u50 + v55 ^ 2 * Position2, v58 ^ 2 * Position + v58 * 2 * v57 * u50 + v57 ^ 2 * Position2);
                        u51 = u51 + p54;
                    end);
                    v46 = i;
                else
                    v46 = i;
                end;
            end;
        end);
        task.delay(0.3, function() -- Line: 657
            -- upvalues: u43 (copy), u15 (ref), Char (ref), u8 (ref), RandomNumber (ref)
            local u59 = false;
            task.delay(0.35, function() -- Line: 659
                -- upvalues: u59 (ref)
                u59 = true;
            end);

            repeat
                local v60 = Random.new():NextNumber(6.5, 8);
                local v61 = Random.new():NextNumber(0.0125, 0.016);
                local v62 = u43.FirstSlam.WindAround:Clone();
                u15.Debris(v62, 4);
                local v63 = CFrame.new(Char.Torso.Position) * CFrame.new(0, Random.new():NextNumber(0.8, 2.25), 0);
                local CFrame_Angles = CFrame.Angles;
                local v64 = Random.new():NextNumber(-10, 10);
                local math_rad_ret = math.rad(v64);
                local v65 = Random.new():NextNumber(-180, 180);
                local math_rad_ret2 = math.rad(v65);
                local v66 = Random.new():NextNumber(-10, 10);
                v62.CFrame = v63 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v66)));
                v62.Parent = workspace.Thrown;
                u15.MeshFlipbook(v62.Decal, u8.Wi, v61);
                local Tween = u15.Tween;
                local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quad);
                local v67 = {};
                local v68 = v62.CFrame * CFrame.new(0, Random.new():NextNumber(-2.5, -1), 0);
                local CFrame_Angles2 = CFrame.Angles;
                local v69 = Random.new():NextNumber(55, 135);
                v67.CFrame = v68 * CFrame_Angles2(0, math.rad(v69), 0);
                Tween(v62, TweenInfo_new_ret, v67);
                u15.Tween(v62.Mesh, TweenInfo.new(0.525, Enum.EasingStyle.Cubic), {
                    Scale = Vector3.new(v60, 5.091, v60)
                });
                u15.Tween(v62.Decal, TweenInfo.new(Random.new():NextNumber(0.4, 0.55), Enum.EasingStyle.Quad), {
                    Transparency = 1
                });
                task.wait(RandomNumber(0.1, 0.178));
            until u59 == true;
        end);
    end);
    wait(18);

    if not u42 then
        u42 = true;
        u41._maid:doCleaning();
    end;
end;

function v1.LandEvent(p70) -- Line: 690
    -- upvalues: u2 (copy), Maid (copy), u15 (copy), RandomNumber (copy)
    local Char = p70.Data.Char;
    local _ = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u71 = setmetatable({}, u2);
    u71._maid = Maid.new();
    local u72 = false;

    local function _() -- Line: 703
        -- upvalues: u72 (ref), u71 (copy)
        if not u72 then
            u72 = true;
            u71._maid:doCleaning();
        end;
    end;

    task.delay(12, function() -- Line: 713
        -- upvalues: u72 (ref), u71 (copy)
        if not u72 then
            u72 = true;
            u71._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 718, Name: LandEvent
        -- upvalues: u71 (copy), Char (copy), u15 (ref), RandomNumber (ref)
        local u73 = u71._maid:give(script.LandEventVfx:Clone());
        game.Debris:AddItem(u73, 7);
        u73:PivotTo(Char:GetPivot() * u73:GetAttribute("Offset"):Inverse());
        u73.Parent = game.Workspace.Thrown;
        u15.Emitt(u73.FirstSlam);
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
        task.spawn(function() -- Line: 730
            -- upvalues: u73 (copy), RandomNumber (ref), RaycastParams_new_ret (copy), u15 (ref)
            for i = 1, 21 do
                local v74 = u73.FirstSlam.Part.CFrame * CFrame.new(Random.new():NextNumber(-15, 15), 0, RandomNumber(-15, 15));
                local v75 = game.Workspace:Raycast(v74.Position, Vector3.new(0, -15, 0), RaycastParams_new_ret);
                local v76;

                if v75 then
                    local u77 = script.Spec:Clone();
                    task.delay(5, function() -- Line: 738
                        -- upvalues: u77 (copy)
                        if u77 and u77.Parent then
                            u77:Destroy();
                        end;
                    end);
                    u77.Size = Vector3.new(1, 1, 1) * Random.new():NextNumber(0.65, 1.8);
                    u77.Material = v75.Instance.Material;
                    u77.Color = v75.Instance.Color;
                    u77.CFrame = v74;
                    u77.Parent = workspace.Thrown;
                    local Position = u77.Position;
                    local Position2 = (u77.CFrame * CFrame.new(Random.new():NextNumber(-9, 9), Random.new():NextNumber(1, 3), RandomNumber(-9, 9))).Position;
                    local v78 = Random.new():NextNumber(-4, 4);
                    local v79 = Random.new():NextNumber(6, 15);
                    local u80 = Position2 + Vector3.new(v78, v79, RandomNumber(-4, 4));
                    local u81 = 0;
                    local u82 = Random.new():NextNumber(15, 110) / 55;
                    u15.Tween(u77, TweenInfo.new(u82, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                        Size = Vector3.new(0, 0, 0)
                    });
                    local u83 = nil;
                    u83 = game:GetService("RunService").RenderStepped:Connect(function(p84) -- Line: 758
                        -- upvalues: u81 (ref), u82 (copy), u83 (ref), u77 (copy), Position (copy), u80 (copy), Position2 (copy)
                        local v85 = u81 / u82;

                        if v85 >= 1 then
                            u83:Disconnect();
                            u83 = nil;

                            return;
                        end;

                        if not (u77 and u77.Parent) then
                            u83:Disconnect();
                            u83 = nil;

                            return;
                        end;

                        local v86 = 1 - v85;
                        local v87 = v85 + 0.01;
                        local v88 = 1 - v87;
                        u77.CFrame = CFrame.lookAt(v86 ^ 2 * Position + v86 * 2 * v85 * u80 + v85 ^ 2 * Position2, v88 ^ 2 * Position + v88 * 2 * v87 * u80 + v87 ^ 2 * Position2);
                        u81 = u81 + p84;
                    end);
                    task.delay(7, function() -- Line: 776
                        -- upvalues: u83 (ref)
                        if u83 then
                            u83:Disconnect();
                        end;
                    end);
                    v76 = i;
                else
                    v76 = i;
                end;
            end;
        end);
        u73.FirstSlam.Part.PointLight.Brightness = 4;
        u15.Tween(u73.FirstSlam.Part.PointLight, TweenInfo.new(2.4, Enum.EasingStyle.Quint), {
            Brightness = 0
        });
    end);
    wait(18);

    if not u72 then
        u72 = true;
        u71._maid:doCleaning();
    end;
end;

function v1.RushEvent(p89) -- Line: 801
    -- upvalues: u2 (copy), Maid (copy), u15 (copy), u8 (copy), RandomNumber (copy)
    local Char = p89.Data.Char;
    local _ = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u90 = setmetatable({}, u2);
    u90._maid = Maid.new();
    local u91 = false;

    local function _() -- Line: 815
        -- upvalues: u91 (ref), u90 (copy)
        if not u91 then
            u91 = true;
            u90._maid:doCleaning();
        end;
    end;

    task.delay(12, function() -- Line: 825
        -- upvalues: u91 (ref), u90 (copy)
        if not u91 then
            u91 = true;
            u90._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 830, Name: RushEvent
        -- upvalues: u90 (copy), Char (copy), u15 (ref), u8 (ref), RandomNumber (ref)
        local v92 = u90._maid:give(script.RushEventVfx:Clone());
        v92:PivotTo(Char:GetPivot() * v92:GetAttribute("Offset"):Inverse());
        v92.Parent = game.Workspace.Thrown;

        for _, descendant in pairs(v92.Rush:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local Attribute = descendant:GetAttribute("EmitDelay");

                if Attribute then
                    descendant:SetAttribute("EmitDelay", Attribute * 0.5);
                end;
            end;
        end;

        u15.Emitt(v92.Rush);
        local Add = v92.Rush.Add;
        local HumanoidRootPart = Char.HumanoidRootPart;
        local u93 = 1.5;
        task.spawn(function() -- Line: 531
            -- upvalues: u93 (copy), Add (copy), HumanoidRootPart (copy)
            local u94 = 0;
            local u95 = nil;
            u95 = game:GetService("RunService").Heartbeat:Connect(function(p96) -- Line: 533
                -- upvalues: u94 (ref), u93 (ref), u95 (ref), Add (ref), HumanoidRootPart (ref)
                if u93 <= u94 then
                    u95:Disconnect();
                    u95 = nil;
                end;

                Add:PivotTo(HumanoidRootPart.CFrame);
                u94 = u94 + p96;
            end);
        end);
        task.wait(0.02);
        local v97 = script.WindMesh1:Clone();
        u15.Debris(v97, 1);
        v97.Parent = workspace.Thrown;
        v97.Decal.Transparency = 0;
        local TweenInfo_new_ret = TweenInfo.new(0.133, Enum.EasingStyle.Sine);
        u15.Tween(v97.Decal, TweenInfo_new_ret, {
            Transparency = 1
        });
        u15.Tween(v97, TweenInfo_new_ret, {
            CFrame = v97.CFrame * CFrame.new(0, 0, -10)
        });
        u15.Tween(v97.Mesh, TweenInfo_new_ret, {
            Scale = Vector3.new(11.732, 3.732, 17.039)
        });
        task.wait(0.2625);
        v92.Rush.Windd.Attachment.Position = Vector3.new(-1.49, -0.372, 20.431);
        v92.Rush.Windd.Attachment2.Position = Vector3.new(0.883, -0.372, 20.55);
        u15.Tween(v92.Rush.Windd.Attachment, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {
            Position = Vector3.new(v92.Rush.Windd.Attachment.Position.X, v92.Rush.Windd.Attachment.Position.X, -8.25)
        });
        u15.Tween(v92.Rush.Windd.Attachment2, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {
            Position = Vector3.new(v92.Rush.Windd.Attachment2.Position.X, v92.Rush.Windd.Attachment2.Position.X, -7)
        });

        for _, descendant in v92.Rush.Windd:GetDescendants() do
            if descendant:IsA("Beam") then
                u15.Tween(descendant, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
                    Brightness = 1.15
                });
                task.delay(0.15, function() -- Line: 913
                    -- upvalues: u15 (ref), descendant (copy)
                    u15.Tween(descendant, TweenInfo.new(0.45, Enum.EasingStyle.Sine), {
                        Brightness = 0
                    });
                end);
            end;
        end;

        task.spawn(function() -- Line: 919
            -- upvalues: u15 (ref), Char (ref), u8 (ref), RandomNumber (ref)
            for i = 1, 4 do
                local v98 = Random.new():NextNumber(0.33, 0.6);
                local v99 = script.SwirlMesh:Clone();
                u15.Debris(v99, 1.5);
                v99:PivotTo(Char.HumanoidRootPart.CFrame * CFrame.new(0, -0.5, -12) * CFrame.Angles(0, -1.5707963267948966, 0));
                local CFrame2 = v99.CFrame;
                local CFrame_Angles = CFrame.Angles;
                local v100 = Random.new():NextNumber(-180, 180);
                v99.CFrame = CFrame2 * CFrame_Angles(math.rad(v100), 0, 0);
                v99.Parent = workspace.Thrown;
                local Tween = u15.Tween;
                local TweenInfo_new_ret2 = TweenInfo.new(v98, Enum.EasingStyle.Quad);
                local v101 = {};
                local v102 = v99.CFrame * CFrame.new(Random.new():NextNumber(4, 9), 0, 0);
                local CFrame_Angles2 = CFrame.Angles;
                local v103 = Random.new():NextNumber(100, 170);
                v101.CFrame = v102 * CFrame_Angles2(math.rad(v103), 0, 0);
                Tween(v99, TweenInfo_new_ret2, v101);
                u15.Tween(v99.Mesh, TweenInfo.new(v98, Enum.EasingStyle.Cubic), {
                    Scale = Vector3.new(3.311, 3, 3)
                });
                u15.MeshFlipbook(v99.Decal, u8.RushWind, RandomNumber(0.014, 0.0175));
                task.wait(0.08);
                local _ = i;
            end;
        end);
        task.wait(0.1);
        v92.Rush.FlipBeams.Attachment1.Position = Vector3.new(-3.59, -0.963, 13.189);
        v92.Rush.FlipBeams.Attachment3.Position = Vector3.new(3.59, -0.963, 13.118);
        u15.Tween(v92.Rush.FlipBeams.Attachment1, TweenInfo.new(0.5, Enum.EasingStyle.Cubic), {
            Position = Vector3.new(-5.701, -0.963, 13.189)
        });
        u15.Tween(v92.Rush.FlipBeams.Attachment3, TweenInfo.new(0.5, Enum.EasingStyle.Cubic), {
            Position = Vector3.new(5.701, -0.963, 13.118)
        });

        for _, descendant in v92.Rush.FlipBeams:GetDescendants() do
            if descendant:IsA("Beam") then
                descendant.Width0 = 0;
                descendant.Width1 = 0;
                u15.Tween(descendant, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {
                    Width0 = 0.4,
                    Width1 = 3
                });
                u15.MeshFlipbook(descendant, u8.FlipB, 0.011);
            end;
        end;
    end);
    wait(18);

    if not u91 then
        u91 = true;
        u90._maid:doCleaning();
    end;
end;

function v1.ArmPart(p104) -- Line: 957
    -- upvalues: u2 (copy), Maid (copy), u15 (copy), PlayAttachment (copy), Camera (copy)
    local Data = p104.Data;
    local Char = Data.Char;
    local _ = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u105 = setmetatable({}, u2);
    u105._maid = Maid.new();
    local u106 = false;

    local function _() -- Line: 971
        -- upvalues: u106 (ref), u105 (copy)
        if not u106 then
            u106 = true;
            u105._maid:doCleaning();
        end;
    end;

    task.delay(12, function() -- Line: 981
        -- upvalues: u106 (ref), u105 (copy)
        if not u106 then
            u106 = true;
            u105._maid:doCleaning();
        end;
    end);
    local u107 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    task.spawn(function() -- Line: 987, Name: ArmPart
        -- upvalues: u105 (copy), Char (copy), u15 (ref), PlayAttachment (ref), u107 (copy), Camera (ref)
        local u108 = u105._maid:give(script.ArmPartVfx:Clone());
        u108:PivotTo(Char:GetPivot() * u108:GetAttribute("Offset"):Inverse());
        u108.Name = "REAL VFX";
        u108.Parent = game.Workspace.Thrown;
        local Charge1 = u108.Charge1;
        u15.Emitt(u108.Charge1);

        for _, v in pairs({ Charge1.H }) do
            v.Parent = Char.Head;
            PlayAttachment(v);
            game.Debris:AddItem(v, 6);
        end;

        Charge1:Destroy();

        if u107 then
            task.delay(2.1, function() -- Line: 1011
                -- upvalues: Char (ref), u108 (copy), Camera (ref), u15 (ref)
                Char:FindFirstChild("CamRig");
                task.spawn(function() -- Line: 1018
                    -- upvalues: u108 (ref), Camera (ref)
                    local v109 = tick();

                    while tick() - v109 < 5 do
                        u108.NiceP.CameraBeam.CFrame = Camera.CFrame * CFrame.new(0, 0, -0.1);
                        u108.NiceP.CameraBeam.Anchored = true;
                        game:GetService("RunService").RenderStepped:Wait();
                    end;
                end);

                for _, descendant in u108.NiceP.CameraBeam.C:GetDescendants() do
                    if descendant:IsA("Beam") then
                        u15.Tween(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
                            Width0 = 0.7,
                            Width1 = 0.7
                        });
                        task.delay(1.15, function() -- Line: 1032
                            -- upvalues: u15 (ref), descendant (copy)
                            u15.Tween(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                Width0 = 0,
                                Width1 = 0
                            });
                        end);
                    end;
                end;
            end);
        end;
    end);
    wait(18);

    if not u106 then
        u106 = true;
        u105._maid:doCleaning();
    end;
end;

function v1.AfterP(p110) -- Line: 1054
    -- upvalues: u2 (copy), Maid (copy), u15 (copy), u8 (copy), RandomNumber (copy), BoatTween (copy)
    local Data = p110.Data;
    local Char = Data.Char;
    local Victim = Data.Victim;
    local _ = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u111 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    local u112 = setmetatable({}, u2);
    u112._maid = Maid.new();
    local u113 = false;

    local function _() -- Line: 1070
        -- upvalues: u113 (ref), u112 (copy)
        if not u113 then
            u113 = true;
            u112._maid:doCleaning();
        end;
    end;

    task.delay(12, function() -- Line: 1078
        -- upvalues: u113 (ref), u112 (copy)
        if not u113 then
            u113 = true;
            u112._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1083, Name: AfterP
        -- upvalues: u112 (copy), Char (copy), u111 (copy), u15 (ref), Victim (copy), u8 (ref), RandomNumber (ref), BoatTween (ref)
        local u114 = u112._maid:give(script.AfterPVfx:Clone());
        u114:PivotTo(Char:GetPivot() * u114:GetAttribute("Offset"):Inverse());
        u114.Name = "AfterP";
        u114.Parent = game.Workspace.Thrown;

        if u111 then
            u114.Sphere1.Color = Color3.fromRGB(76, 15, 16);
            u15.Tween(u114.Sphere1, TweenInfo.new(0.225, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                Color = Color3.new(0, 0, 0)
            });
        else
            u114.Sphere1:Destroy();
        end;

        u114.AfterP:PivotTo(Char.PrimaryPart:GetPivot() * u114.AfterP:GetAttribute("Offset"):Inverse());
        task.delay(0.515, function() -- Line: 1098
            -- upvalues: u114 (copy), u15 (ref), Victim (ref), Char (ref), u8 (ref), RandomNumber (ref)
            local u115 = false;
            task.delay(0.7, function() -- Line: 1100
                -- upvalues: u115 (ref)
                u115 = true;
            end);

            repeat
                local v116 = Random.new():NextNumber(6.5, 8);
                local v117 = Random.new():NextNumber(0.0125, 0.016);
                local v118 = u114.FirstSlam.WindAround:Clone();
                u15.Debris(v118, 2);
                v118.CFrame = Victim.HumanoidRootPart.CFrame;
                v118.CFrame = CFrame.lookAt(Victim.HumanoidRootPart.Position, Char.HumanoidRootPart.Position);
                local CFrame2 = v118.CFrame;
                local CFrame_Angles = CFrame.Angles;
                local math_random_ret = math.random(360);
                v118.CFrame = CFrame2 * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0);
                v118.Parent = workspace.Thrown;
                u15.MeshFlipbook(v118.Decal, u8.Wi, v117);
                local Tween = u15.Tween;
                local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quad);
                local v119 = {};
                local v120 = v118.CFrame * CFrame.new(0, Random.new():NextNumber(-2.5, -1), 0);
                local CFrame_Angles2 = CFrame.Angles;
                local v121 = Random.new():NextNumber(55, 135);
                v119.CFrame = v120 * CFrame_Angles2(0, math.rad(v121), 0);
                Tween(v118, TweenInfo_new_ret, v119);
                u15.Tween(v118.Mesh, TweenInfo.new(0.525, Enum.EasingStyle.Cubic), {
                    Scale = Vector3.new(v116, 5.091, v116)
                });
                u15.Tween(v118.Decal, TweenInfo.new(Random.new():NextNumber(0.2, 0.39), Enum.EasingStyle.Sine), {
                    Transparency = 1
                });
                task.wait(RandomNumber(0.1, 0.178));
            until u115 == true;
        end);
        u15.Emitt(u114.AfterP);

        if u111 then
            u15.Tween(u114.Sphere1, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                Transparency = 0.15
            });
            task.delay(0.425, function() -- Line: 1124
                -- upvalues: u15 (ref), u114 (copy)
                u15.Tween(u114.Sphere1, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
                    Transparency = 1
                });
            end);
        end;

        task.wait(0.06);
        task.wait(0.44);

        if u111 then
            local v122 = u112._maid:give(Instance.new("BlurEffect"));
            v122.Size = 0;
            v122.Parent = game.Lighting;
            local v123 = u112._maid:give(Instance.new("ColorCorrectionEffect"));
            v123.Parent = game.Lighting;
            v122.Size = 10;
            v123.Brightness = 0.4;
            u15.Tween(v123, TweenInfo.new(1, Enum.EasingStyle.Cubic), {
                Brightness = 0
            });
            u15.Tween(v122, TweenInfo.new(0.4, Enum.EasingStyle.Cubic), {
                Size = 0
            });
        end;

        for _, descendant in u114.AfterP.second.Wind:GetDescendants() do
            if descendant:IsA("Beam") then
                descendant.Transparency = descendant:GetAttribute("Tra");
                descendant.TextureSpeed = -5;
                BoatTween:Create(descendant, {
                    Time = 0.55,
                    EasingStyle = "Quad",
                    EasingDirection = "In",
                    Reverses = false,
                    DelayTime = 0,
                    RepeatCount = 0,
                    StepType = "Heartbeat",
                    Goal = {
                        TextureSpeed = -0.5,
                        Transparency = NumberSequence.new(1)
                    }
                }):Play();
            end;
        end;

        for _, child in u114.AfterP.second.Beams:GetChildren() do
            child.Brightness = 1;
            child.TextureSpeed = 4;
            u15.Tween(child, TweenInfo.new(0.6, Enum.EasingStyle.Cubic), {
                Brightness = 0,
                TextureSpeed = 1.675
            });
        end;

        task.wait(0.1);
        local v124 = u114.AfterP.AddWind:Clone();
        u15.Debris(v124, 2);
        v124.Decal.Transparency = -0.7;
        v124.Parent = workspace.Thrown;
        u15.Tween(v124.Decal, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Transparency = 1
        });
        u15.Tween(v124.Mesh, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
            Scale = Vector3.new(3.599, 3.599, 29.053)
        });
    end);
    wait(18);

    if not u113 then
        u113 = true;
        u112._maid:doCleaning();
    end;
end;

function v1.Rush2(p125) -- Line: 1192
    -- upvalues: u2 (copy), Maid (copy), u15 (copy), u8 (copy)
    local Data = p125.Data;
    local Char = Data.Char;
    local _ = Data.Victim;
    local _ = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u126 = setmetatable({}, u2);
    u126._maid = Maid.new();
    local u127 = false;

    local function _() -- Line: 1207
        -- upvalues: u127 (ref), u126 (copy)
        if not u127 then
            u127 = true;
            u126._maid:doCleaning();
        end;
    end;

    task.delay(12, function() -- Line: 1215
        -- upvalues: u127 (ref), u126 (copy)
        if not u127 then
            u127 = true;
            u126._maid:doCleaning();
        end;
    end);
    local u128 = game.Players.LocalPlayer.Character == Data.Char and true or game.Players.LocalPlayer.Character == Data.Victim;
    task.spawn(function() -- Line: 1221, Name: Rush2
        -- upvalues: u126 (copy), Char (copy), u128 (copy), u15 (ref), u8 (ref)
        local v129 = u126._maid:give(script.Rush2Vfx:Clone());
        v129:PivotTo(Char:GetPivot() * v129:GetAttribute("Offset"):Inverse());
        v129.Name = "AfterP";
        v129.Parent = game.Workspace.Thrown;
        local Weld = Instance.new("Weld");
        Weld.Part0 = v129.R2.T;
        Weld.Part1 = Char.Torso;
        Weld.Parent = v129.R2.T;

        if u128 then
            local v130 = u126._maid:give(Instance.new("BlurEffect"));
            v130.Size = 0;
            v130.Parent = game.Lighting;
            local v131 = u126._maid:give(Instance.new("ColorCorrectionEffect"));
            v131.Parent = game.Lighting;
            v131.Brightness = 0.15;
            u15.Tween(v131, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
                Brightness = 0
            });
        end;

        v129.R2:PivotTo(Char:GetPivot() * v129.R2:GetAttribute("Offset"):Inverse());
        u15.Emitt(v129.R2);
        v129.R2.RM.Decal.Transparency = 0.6;
        u15.Tween(v129.R2.RM.Decal, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
            Transparency = 0.85
        });
        u15.MeshFlipbook(v129.R2.RM.Decal, u8.ShockWindRush2, 0.015);
        task.wait(0.165);
        local v132 = v129.R2.Shoo:Clone();
        u15.Debris(v132, 1);
        v132.Decal.Transparency = 0.25;
        v132.Parent = workspace.Thrown;
        u15.Tween(v132.Decal, TweenInfo.new(0.075, Enum.EasingStyle.Sine), {
            Transparency = 1
        });
        u15.Tween(v132.Mesh, TweenInfo.new(0.075, Enum.EasingStyle.Sine), {
            Scale = Vector3.new(3.958, 3.958, 58.124)
        });
    end);
    wait(18);

    if not u127 then
        u127 = true;
        u126._maid:doCleaning();
    end;
end;

function v1.Hits(p133) -- Line: 1266
    -- upvalues: u2 (copy), Maid (copy), RaiseZIndex (copy), u15 (copy), u8 (copy)
    local Data = p133.Data;
    local Char = Data.Char;
    local Victim = Data.Victim;
    local _ = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
    local u134 = setmetatable({}, u2);
    u134._maid = Maid.new();
    local u135 = false;

    local function _() -- Line: 1281
        -- upvalues: u135 (ref), u134 (copy)
        if not u135 then
            u135 = true;
            u134._maid:doCleaning();
        end;
    end;

    task.delay(12, function() -- Line: 1289
        -- upvalues: u135 (ref), u134 (copy)
        if not u135 then
            u135 = true;
            u134._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1294, Name: Hits
        -- upvalues: u134 (copy), Char (copy), Victim (copy), RaiseZIndex (ref), u15 (ref), u8 (ref)
        local v136 = u134._maid:give(script.HitVfx:Clone());
        v136:PivotTo(Char:GetPivot() * v136:GetAttribute("Offset"):Inverse());
        v136.Parent = game.Workspace.Thrown;

        for _, child in pairs(v136.Hits:GetChildren()) do
            if child:IsA("BasePart") and string.match(string.lower(child.Name), "hit") then
                local Weld = Instance.new("Weld");
                Weld.Part0 = child;
                Weld.Part1 = Victim.Torso;
                Weld.Parent = child;
            end;
        end;

        RaiseZIndex({
            Count = 4,
            FX = v136.Hits
        });
        u15.Emitt(v136.Hits);
        task.delay(0.02, function() -- Line: 1312
        end);
        task.wait(0.7051);
        local v137 = v136.Hits.Hit2.AddW:Clone();
        u15.Debris(v137, 2);
        v137.Decal.Transparency = 0.5;
        v137.Parent = workspace.Thrown;
        u15.Tween(v137.Decal, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
            Transparency = 1
        });
        u15.Tween(v137.Mesh, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
            Scale = Vector3.new(7.44, 9, 7.44)
        });
        u15.Tween(v137, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
            CFrame = v137.CFrame * CFrame.new(0, 8, 0)
        });
        v136.Hits.SpinMesh.Decal.Transparency = 0.2;
        v136.Hits.SpinMesh.Mesh.Scale = Vector3.new(-3.186, 3.446, 3.186);
        local SpinMesh = v136.Hits.SpinMesh;
        local HumanoidRootPart = Char.HumanoidRootPart;
        local u138 = 2;
        task.spawn(function() -- Line: 531
            -- upvalues: u138 (copy), SpinMesh (copy), HumanoidRootPart (copy)
            local u139 = 0;
            local u140 = nil;
            u140 = game:GetService("RunService").Heartbeat:Connect(function(p141) -- Line: 533
                -- upvalues: u139 (ref), u138 (ref), u140 (ref), SpinMesh (ref), HumanoidRootPart (ref)
                if u138 <= u139 then
                    u140:Disconnect();
                    u140 = nil;
                end;

                SpinMesh:PivotTo(HumanoidRootPart.CFrame);
                u139 = u139 + p141;
            end);
        end);
        u15.Tween(v136.Hits.SpinMesh.Mesh, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
            Scale = v136.Hits.SpinMesh.Mesh.Scale * 1.3
        });
        u15.Tween(v136.Hits.SpinMesh.Decal, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
            Transparency = 0.96
        });
        u15.MeshFlipbook(v136.Hits.SpinMesh.Decal, u8.Spin, 0.018);
        task.wait(0.1425);
        v136.Hits.SpinMesh2.Decal.Transparency = 0.3;
        v136.Hits.SpinMesh2.Mesh.Scale = Vector3.new(-3.4, 4, 3.4);
        local SpinMesh2 = v136.Hits.SpinMesh2;
        local HumanoidRootPart2 = Char.HumanoidRootPart;
        local u142 = 2;
        task.spawn(function() -- Line: 531
            -- upvalues: u142 (copy), SpinMesh2 (copy), HumanoidRootPart2 (copy)
            local u143 = 0;
            local u144 = nil;
            u144 = game:GetService("RunService").Heartbeat:Connect(function(p145) -- Line: 533
                -- upvalues: u143 (ref), u142 (ref), u144 (ref), SpinMesh2 (ref), HumanoidRootPart2 (ref)
                if u142 <= u143 then
                    u144:Disconnect();
                    u144 = nil;
                end;

                SpinMesh2:PivotTo(HumanoidRootPart2.CFrame);
                u143 = u143 + p145;
            end);
        end);
        u15.MeshFlipbook(v136.Hits.SpinMesh2.Decal, u8.Spin2, 0.015);
        u15.Tween(v136.Hits.SpinMesh2, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
            PivotOffset = v136.Hits.SpinMesh2.PivotOffset * CFrame.Angles(0, -3.141592653589793, 0)
        });
        task.wait(0.1);
        v136.Hits.SpinMesh3.Decal.Transparency = 0.35;
        v136.Hits.SpinMesh3.Mesh.Scale = Vector3.new(-7.465, 5.313, 7.465);
        local SpinMesh3 = v136.Hits.SpinMesh3;
        local HumanoidRootPart3 = Char.HumanoidRootPart;
        local u146 = 2;
        task.spawn(function() -- Line: 531
            -- upvalues: u146 (copy), SpinMesh3 (copy), HumanoidRootPart3 (copy)
            local u147 = 0;
            local u148 = nil;
            u148 = game:GetService("RunService").Heartbeat:Connect(function(p149) -- Line: 533
                -- upvalues: u147 (ref), u146 (ref), u148 (ref), SpinMesh3 (ref), HumanoidRootPart3 (ref)
                if u146 <= u147 then
                    u148:Disconnect();
                    u148 = nil;
                end;

                SpinMesh3:PivotTo(HumanoidRootPart3.CFrame);
                u147 = u147 + p149;
            end);
        end);
        u15.MeshFlipbook(v136.Hits.SpinMesh3.Decal, u8.Spin3, 0.0135);
        u15.Tween(v136.Hits.SpinMesh3.Decal, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
            Transparency = 0.91
        });
        u15.Tween(v136.Hits.SpinMesh3, TweenInfo.new(0.425, Enum.EasingStyle.Quad), {
            PivotOffset = v136.Hits.SpinMesh3.PivotOffset * CFrame.Angles(0, -2.792526803190927, 0)
        });
    end);
    wait(18);

    if not u135 then
        u135 = true;
        u134._maid:doCleaning();
    end;
end;

return v1;