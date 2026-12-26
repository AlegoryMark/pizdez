-- ModuleScript: v2 port
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/v2 port

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local PlayTween = library.PlayTween;
local dtwait = library.dtwait;
local EFP = library.EFP;
local PlayMesh = library.PlayMesh;
local Able = library.Able;
local LifeScale = library.LifeScale;
local QuickFX = library.QuickFX;

local function _() -- Line: 13
end;

local vfx = script:WaitForChild("vfx");
local u2 = {};
u2.__index = u2;
local HttpService = game:GetService("HttpService");
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local RenderStepped = RunService.RenderStepped;
local Heartbeat = RunService.Heartbeat;
local Camera = game.Workspace.Camera;
local script_TweenSequence = require(script.TweenSequence);
local FrameMarker = require(game.ReplicatedStorage.Resources.FrameMarker);
local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);
local u5 = setmetatable({}, {
    __index = function(p3, p4) -- Line: 33, Name: __index
        local Attribute = p4:GetAttribute("Offset");
        p3[p4] = Attribute;

        return Attribute;
    end
});
local u9 = setmetatable({}, {
    __index = function(p6, p7) -- Line: 39, Name: __index
        -- upvalues: u5 (copy)
        local v8 = u5[p7]:Inverse();
        p6[p7] = v8;

        return v8;
    end
});
local exploig = vfx.exploig;
local Burn = vfx.Burn;
local u10 = CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.new(0, 0.1, 0);
local Color3_fromRGB_ret = Color3.fromRGB(2129, 152, 50);
local Color3_new_ret = Color3.new(0, 0, 0);
local u11 = { 122733844687581, 119401203271516, 105234991826061, 74539653497570, 75038578500638, 106893765840612, 127419942476165, 80607808820628, 131082833396756, 128840341828365, 90083498712583, 121949681263938, 100454198072264 };

local function PreloadGammaSfx() -- Line: 65
    -- upvalues: u11 (copy), Debris (copy)
    local v12 = {};

    for _, v in pairs(u11) do
        v12[#v12 + 1] = v;
    end;

    v12[#v12 + 1] = 86645208465330;
    v12[#v12 + 1] = 138337274369584;
    local u13 = {};

    for _, v in pairs(v12) do
        local Sound = Instance.new("Sound");
        Sound.SoundId = "rbxassetid://" .. v;
        Sound.Volume = 0;
        Sound.Parent = game:GetService("SoundService");
        Debris:AddItem(Sound, 20);
        u13[#u13 + 1] = Sound;
    end;

    pcall(function() -- Line: 81
        -- upvalues: u13 (copy)
        game:GetService("ContentProvider"):PreloadAsync(u13);
    end);
end;

local TweenInfo_new_ret = TweenInfo.new(1, Enum.EasingStyle.Sine);
local TweenInfo_new_ret2 = TweenInfo.new(4, Enum.EasingStyle.Sine);
local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);
CFrame.Angles(0, 0, 1.5707963267948966);
local CFrame_Angles_ret2 = CFrame.Angles(0, 1.5707963267948966, 0);
local CFrame_Angles_ret3 = CFrame.Angles(1.5707963267948966, -0.3342305517569141, 0);
local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(99, 82, 152)), ColorSequenceKeypoint.new(1, Color3.fromRGB(52, 143, 255)) });
local NumberSequence_new_ret = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0) });
local u14 = {
    Outer2 = 3,
    Outer4 = 2,
    Outer3 = 1.5
};
local u15 = {
    "rbxassetid://139316595488096",
    "rbxassetid://139982099777570",
    "rbxassetid://81035705106619",
    "rbxassetid://139860210570092",
    "rbxassetid://97394582427486",
    "rbxassetid://113848683503773",
    "rbxassetid://132789816984453",
    "rbxassetid://113336883203413",
    "rbxassetid://111566065250697",
    "rbxassetid://140577834509817",
    "rbxassetid://105667437960054",
    "rbxassetid://108656052359237",
    "rbxassetid://125297074191432",
    "rbxassetid://135630569407247",
    "rbxassetid://110504886316813",
    "rbxassetid://131565021914714",
    "rbxassetid://131565021914714",
    "rbxassetid://110043295702515",
    "rbxassetid://140032445764194",
    "rbxassetid://101781610590220",
    "rbxassetid://92682416984264",
    "rbxassetid://120524858831063",
    "rbxassetid://76823771384784",
    "rbxassetid://83866159290901",
    "rbxassetid://108595877272258",
    "rbxassetid://80688898015388",
    "rbxassetid://125715123311689",
    "rbxassetid://98780442138924",
    "rbxassetid://76613368918180",
    "rbxassetid://87439210134406",
    "rbxassetid://72646384709386",
    "rbxassetid://77764989864880",
    "rbxassetid://118088497675725",
    "rbxassetid://92273018967298",
    "rbxassetid://117924002502163",
    "rbxassetid://101623865782215",
    "rbxassetid://114852337166803",
    "rbxassetid://125255014602647",
    "rbxassetid://129980751311031",
    "rbxassetid://105700991935708",
    "rbxassetid://120690339315321",
    "rbxassetid://98097370882456",
    "rbxassetid://73733410979989",
    "rbxassetid://105697588081709",
    "rbxassetid://128315863764015",
    "rbxassetid://94353247428135",
    "rbxassetid://74580357201366",
    "rbxassetid://131641602463699",
    "rbxassetid://108065051280526",
    "rbxassetid://74558543296051",
    "rbxassetid://120033826888107",
    "rbxassetid://140565298950697",
    "rbxassetid://91850802837190",
    "rbxassetid://139962477737871",
    "rbxassetid://122429010702212",
    "rbxassetid://79145095808567",
    "rbxassetid://78651901470426",
    "rbxassetid://122798928858158",
    "rbxassetid://108983696217760",
    "rbxassetid://101921321747986",
    "rbxassetid://87925260719870",
    "rbxassetid://96864084967237",
    "rbxassetid://104341309720827",
    "rbxassetid://86433681715209",
    "rbxassetid://134303168330551",
    "rbxassetid://89427092866839"
};
local u16 = {
    "https://assetgame.roblox.com/asset/?id=139162279786523&assetName=0011 %281%29",
    "https://assetgame.roblox.com/asset/?id=99850399400414&assetName=0012 %281%29",
    "https://assetgame.roblox.com/asset/?id=137571101456637&assetName=0013 %281%29",
    "https://assetgame.roblox.com/asset/?id=108605337651494&assetName=0014 %281%29",
    "https://assetgame.roblox.com/asset/?id=97294867253288&assetName=0015 %281%29",
    "https://assetgame.roblox.com/asset/?id=134233926395828&assetName=0016 %281%29",
    "https://assetgame.roblox.com/asset/?id=87851838572617&assetName=0017 %281%29",
    "https://assetgame.roblox.com/asset/?id=115953576098871&assetName=0018 %281%29",
    "https://assetgame.roblox.com/asset/?id=116199241115838&assetName=0019 %281%29",
    "https://assetgame.roblox.com/asset/?id=95694860854384&assetName=0020 %281%29",
    "https://assetgame.roblox.com/asset/?id=73137991011198&assetName=0021 %281%29",
    "https://assetgame.roblox.com/asset/?id=81643078662417&assetName=0022 %281%29",
    "https://assetgame.roblox.com/asset/?id=80996928742800&assetName=0023 %281%29",
    "https://assetgame.roblox.com/asset/?id=98376628741986&assetName=0024 %281%29",
    "https://assetgame.roblox.com/asset/?id=137835431642243&assetName=0025 %281%29",
    "https://assetgame.roblox.com/asset/?id=110252124120783&assetName=0026 %281%29",
    "https://assetgame.roblox.com/asset/?id=99731409221936&assetName=0027 %281%29",
    "https://assetgame.roblox.com/asset/?id=138569587129869&assetName=0028 %281%29",
    "https://assetgame.roblox.com/asset/?id=120442197747109&assetName=0029 %281%29",
    "https://assetgame.roblox.com/asset/?id=110052475109692&assetName=0030 %281%29",
    "https://assetgame.roblox.com/asset/?id=139070004115934&assetName=0031 %281%29",
    "https://assetgame.roblox.com/asset/?id=91038215552778&assetName=0032 %281%29",
    "https://assetgame.roblox.com/asset/?id=87155954086133&assetName=0033 %281%29",
    "https://assetgame.roblox.com/asset/?id=77311449651934&assetName=0034 %281%29",
    "https://assetgame.roblox.com/asset/?id=76823117997450&assetName=0035 %281%29",
    "https://assetgame.roblox.com/asset/?id=123884734273967&assetName=0036",
    "https://assetgame.roblox.com/asset/?id=98555243319684&assetName=0037",
    "https://assetgame.roblox.com/asset/?id=134268362461884&assetName=0038",
    "https://assetgame.roblox.com/asset/?id=97851542065868&assetName=0039",
    "https://assetgame.roblox.com/asset/?id=97537771792355&assetName=0040",
    "https://assetgame.roblox.com/asset/?id=90091712346144&assetName=0041",
    "https://assetgame.roblox.com/asset/?id=112060506773005&assetName=0042",
    "https://assetgame.roblox.com/asset/?id=117498503692396&assetName=0043",
    "https://assetgame.roblox.com/asset/?id=123479384631135&assetName=0044",
    "https://assetgame.roblox.com/asset/?id=99644133044265&assetName=0045",
    "https://assetgame.roblox.com/asset/?id=74263574233062&assetName=0046",
    "https://assetgame.roblox.com/asset/?id=120621176767746&assetName=0047",
    "https://assetgame.roblox.com/asset/?id=102174574722945&assetName=0048",
    "https://assetgame.roblox.com/asset/?id=75688864271891&assetName=0049",
    "https://assetgame.roblox.com/asset/?id=73916742897834&assetName=0050",
    "https://assetgame.roblox.com/asset/?id=112357700674630&assetName=0051",
    "https://assetgame.roblox.com/asset/?id=96482647134517&assetName=0052",
    "https://assetgame.roblox.com/asset/?id=107142167745809&assetName=0053",
    "https://assetgame.roblox.com/asset/?id=75833917496513&assetName=0054",
    "https://assetgame.roblox.com/asset/?id=114111062169850&assetName=0055"
};

local function textureflipbookLoop(u17: userdata, u18: table, p19: number) -- Line: 233
    -- upvalues: Heartbeat (copy)
    if not (u17 and (u17:IsA("Decal") or (u17:IsA("Beam") or u17:IsA("ParticleEmitter")))) then
        return;
    end;

    if type(u18) ~= "table" or #u18 == 0 then
        return;
    end;

    if p19 > 0 then
        local u20 = #u18;
        local u21 = u20 / p19;
        local u23 = {
            _running = true,

            Stop = function(p22) -- Line: 253, Name: Stop
                p22._running = false;
            end
        };
        task.spawn(function() -- Line: 257
            -- upvalues: u23 (copy), Heartbeat (ref), u21 (copy), u20 (copy), u17 (copy), u18 (copy)
            local v24 = 0;
            local v25 = 1;

            while u23._running do
                v24 = v24 + Heartbeat:Wait();
                local math_floor_ret = math.floor(v24 * u21);

                if math_floor_ret > 0 then
                    v25 = v25 + math_floor_ret;
                    v24 = v24 - math_floor_ret / u21;

                    if u20 < v25 then
                        v25 = (v25 - 1) % u20 + 1;
                    end;

                    u17.Texture = u18[v25];
                end;
            end;
        end);

        return u23;
    end;
end;

local function textureflipbook(u26: userdata, u27: table, u28: number) -- Line: 281
    if not (u26 and (u26:IsA("Decal") or (u26:IsA("Beam") or u26:IsA("ParticleEmitter")))) then
        return;
    end;

    if type(u27) ~= "table" or #u27 == 0 then
        return;
    end;

    if u28 <= 0 then
        return;
    end;

    local os_clock_ret = os.clock();
    local u29 = #u27;
    local u30 = u28 / u29;
    local u31 = nil;
    task.spawn(function() -- Line: 300
        -- upvalues: os_clock_ret (copy), u28 (copy), u26 (copy), u27 (copy), u29 (copy), u30 (copy), u31 (ref)
        while true do
            local v32 = os.clock() - os_clock_ret;

            if u28 <= v32 then
                break;
            end;

            local v33 = math.floor(v32 / u30) + 1;

            if v33 ~= u31 then
                u31 = v33;
                u26.Texture = u27[v33];
            end;

            task.wait(0.01);
        end;

        u26.Texture = u27[u29];
    end);
end;

local function beamcrescent2(p34: userdata, p35, p36: number, p37: number, p38: number) -- Line: 319
    -- upvalues: TweenService (copy), Debris (copy)
    local Descendants = p34:GetDescendants();
    local TweenInfo_new_ret3 = TweenInfo.new(p36, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);

    for _, v in Descendants do
        if v:IsA("Beam") then
            TweenService:Create(v, TweenInfo_new_ret3, {
                Width0 = v.Width0 * p37,
                Width1 = v.Width1 * p37,
                CurveSize0 = v.CurveSize0 * p37,
                CurveSize1 = v.CurveSize1 * p37
            }):Play();
        elseif v:IsA("Attachment") then
            TweenService:Create(v, TweenInfo_new_ret3, {
                CFrame = CFrame.new(v.CFrame.Position * p37)
            }):Play();
        end;
    end;

    TweenService:Create(p34, TweenInfo_new_ret3, {
        CFrame = p34.CFrame * CFrame.Angles(0, math.rad(p38), 0)
    }):Play();
    Debris:AddItem(p34, 5);
end;

local function randomUnitVector() -- Line: 340
    -- upvalues: Random_new_ret (copy)
    local v39, v40, v41, v42;

    repeat
        v40 = Random_new_ret:NextNumber(-1, 1);
        v41 = Random_new_ret:NextNumber(-1, 1);
        v42 = Random_new_ret:NextNumber(-1, 1);
        v39 = v40 * v40 + v41 * v41 + v42 * v42;
    until v39 > 0.0001;

    local math_sqrt_ret = math.sqrt(v39);

    return Vector3.new(v40 / math_sqrt_ret, v41 / math_sqrt_ret, v42 / math_sqrt_ret);
end;

local function UpdateScale(p43, p44) -- Line: 353
    p43:ScaleTo((math.clamp(p44.Transform.Position.y / 2 + 1, 0.0001, 100)));
end;

local function UpdateTransparncy(p45, p46) -- Line: 357
    p45.Transparency = math.clamp(p46.Transform.Position.y / 2, 0.02, 1);
end;

local function MeshRenderPrioty(p47, p48, p49, p50) -- Line: 361
    p47.Offset = p48.CFrame:VectorToObjectSpace((p50 - p48.Position).Unit * p49);
end;

local function turnOnParticle(p51: userdata) -- Line: 366
    for _, child in ipairs(p51:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            child.Enabled = true;
        end;
    end;
end;

local function turnOffParticle(p52: userdata) -- Line: 374
    for _, child in ipairs(p52:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            child.Enabled = false;
        end;
    end;
end;

function v1.FirstEvent(p53) -- Line: 382
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), PreloadGammaSfx (copy), vfx (copy), u9 (copy), VFXCoreEmitter (copy), FrameMarker (copy), QuickFX (copy), script_TweenSequence (copy), PlayMesh (copy), Debris (copy), TweenService (copy), CFrame_Angles_ret3 (copy), beamcrescent2 (copy), textureflipbook (copy), u15 (copy), Able (copy), LifeScale (copy), PlayAttachment (copy), Random_new_ret (copy), u14 (copy), ColorSequence_new_ret (copy), randomUnitVector (copy), PlayTween (copy), NumberSequence_new_ret (copy), dtwait (copy), CFrame_Angles_ret2 (copy)
    local u54 = setmetatable({}, u2);
    u54._maid = Maid.new();
    local _maid = u54._maid;
    local u55 = false;

    local function Clean() -- Line: 390
        -- upvalues: u55 (ref), _maid (copy)
        if not u55 then
            u55 = true;
            _maid:doCleaning();
        end;
    end;

    local Data = p53.Data;
    local bind = Data.bind;

    if not bind then
        return;
    end;

    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    task.delay(15, function() -- Line: 406
        -- upvalues: u55 (ref), _maid (copy)
        if not u55 then
            u55 = true;
            _maid:doCleaning();
        end;
    end);
    local u56 = _maid:give(Instance.new("Part"));
    u56.CFrame = HumanoidRootPart.CFrame;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map };
    local v57 = game.Workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -50, 0), RaycastParams_new_ret);

    if v57 then
        u56.CFrame = CFrame.new(v57.Position + Vector3.new(0, 5.3, 0));
    end;

    u56.CanCollide = false;
    u56.Anchored = true;
    u56.Transparency = 1;
    u56.Parent = EFP;
    task.spawn(function() -- Line: 425, Name: FirstEvent
        -- upvalues: PreloadGammaSfx (ref), _maid (copy), vfx (ref), HumanoidRootPart (copy), u9 (ref), VFXCoreEmitter (ref), u54 (copy), EFP (ref), FrameMarker (ref), QuickFX (ref), Data (ref), Char (copy), bind (copy), u56 (copy), script_TweenSequence (ref), PlayMesh (ref), Debris (ref), TweenService (ref), CFrame_Angles_ret3 (ref), beamcrescent2 (ref), textureflipbook (ref), u15 (ref), Able (ref), LifeScale (ref), PlayAttachment (ref), Random_new_ret (ref), RaycastParams_new_ret (copy), u14 (ref), ColorSequence_new_ret (ref), randomUnitVector (ref), PlayTween (ref), NumberSequence_new_ret (ref), dtwait (ref), u2 (ref), Maid (ref), CFrame_Angles_ret2 (ref)
        task.spawn(PreloadGammaSfx);
        (function() -- Line: 428, Name: og
            -- upvalues: _maid (ref), vfx (ref), HumanoidRootPart (ref), u9 (ref), VFXCoreEmitter (ref), u54 (ref), EFP (ref), FrameMarker (ref), QuickFX (ref), Data (ref)
            local u58 = _maid:give(vfx["GammaRayBurst MeshEmitter"]:Clone());
            u58:PivotTo(HumanoidRootPart.CFrame * u9[vfx["GammaRayBurst MeshEmitter"]]);
            local v59 = VFXCoreEmitter.new(u58);
            v59:Play();
            u54.modelgroup = v59.Model;
            task.delay(0.075, function() -- Line: 445
                -- upvalues: u58 (copy), EFP (ref)
                u58.Parent = EFP;
            end);

            return FrameMarker.new({
                Framerate = 60
            }):Chain({
                [40] = function() -- Line: 450
                end,

                [63] = function() -- Line: 455
                    -- upvalues: vfx (ref), QuickFX (ref), u54 (ref), HumanoidRootPart (ref), Data (ref)
                    local v60 = QuickFX({
                        FX = vfx.WIndStart,
                        Maid = u54._maid,
                        Anchor = CFrame.new((Vector3.new(HumanoidRootPart.Position.X, Data.pos, HumanoidRootPart.Position.Z))) * vfx.WIndStart:GetAttribute("Offset") * CFrame.new(0, -21, 0)
                    });
                    shared.vfx.emit(v60);
                end,

                [98] = function() -- Line: 463
                    -- upvalues: vfx (ref), QuickFX (ref), u54 (ref), HumanoidRootPart (ref), Data (ref)
                    local SpinModel1 = vfx.SpinModel1;
                    local v61 = QuickFX({
                        FX = SpinModel1,
                        Maid = u54._maid,
                        Anchor = CFrame.new((Vector3.new(HumanoidRootPart.Position.X, Data.pos, HumanoidRootPart.Position.Z))) * SpinModel1:GetAttribute("Offset") * CFrame.new(0, 15, 0)
                    });
                    shared.vfx.emit(v61);
                end
            });
        end)();
        local u62 = _maid:give(script.VFX3:Clone());
        u62:PivotTo(HumanoidRootPart.CFrame);
        local v63 = u62.AnimationController:LoadAnimation(u62:FindFirstChildOfClass("Animation"));
        v63:Play();
        _maid:giveTask(v63:GetMarkerReachedSignal("itshappening"):Connect(function() -- Line: 480
            -- upvalues: Char (ref), bind (ref)
            shared.repfire({
                Effect = "JustMod",
                Mod = "v2 port",
                Event = "AgainEvent",
                Char = Char,
                bind = bind
            });
        end));
        _maid:giveTask(v63:GetMarkerReachedSignal("shoot"):Connect(function() -- Line: 490
            -- upvalues: Char (ref), bind (ref)
            shared.repfire({
                Effect = "JustMod",
                Mod = "v2 port",
                Event = "ShootEvent",
                Char = Char,
                bind = bind
            });
        end));
        u62.Parent = EFP;
        local v64 = _maid:give(Instance.new("ObjectValue"));
        v64.Name = "GammaRig";
        v64.Value = u62;
        v64.Parent = Char;
        local u65 = QuickFX({
            FX = vfx.NukePart,
            Maid = _maid,
            Anchor = u56.CFrame
        });
        local u66 = QuickFX({
            FX = vfx.ComeIN,
            Maid = _maid,
            Anchor = u56.CFrame
        });
        script_TweenSequence.fromAttribute(u65, "ScaleSequence", 3.5, false, 0.6):Start();
        task.delay(0.3, function() -- Line: 514
            -- upvalues: vfx (ref), PlayMesh (ref), HumanoidRootPart (ref), u65 (copy), Debris (ref), TweenService (ref)
            task.delay(0.35, function() -- Line: 515
                -- upvalues: vfx (ref), PlayMesh (ref), HumanoidRootPart (ref), u65 (ref), Debris (ref), TweenService (ref)
                local u67 = vfx.BigRing:Clone();
                u67:ScaleTo(0.5);
                u67.Start.Color = Color3.new(0.156863, 0.117647, 0.258824);
                PlayMesh({
                    EndT = 0,
                    Model = u67,
                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -1 * u65:GetScale(), 0),
                    Info = TweenInfo.new(2, Enum.EasingStyle.Exponential)
                });
                Debris:AddItem(u67, 1);
                task.delay(0.9, function() -- Line: 521
                    -- upvalues: TweenService (ref), u67 (copy)
                    TweenService:Create(u67.Start, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                        Transparency = 1
                    }):Play();
                end);
            end);
            local u68 = vfx.BigRing:Clone();
            u68:ScaleTo(0.3);
            u68.Start.Color = Color3.fromRGB(30, 45, 90);
            PlayMesh({
                EndT = 0,
                Model = u68,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -1 * u65:GetScale(), 0),
                Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
            });
            Debris:AddItem(u68, 0.9);
            task.delay(0.8, function() -- Line: 531
                -- upvalues: TweenService (ref), u68 (copy)
                TweenService:Create(u68.Start, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                    Transparency = 1
                }):Play();
            end);
        end);
        local u69 = QuickFX({
            FX = vfx.Bottom,
            Maid = _maid,
            Anchor = u56.CFrame * CFrame.new(0, -4.3, 0) * CFrame_Angles_ret3
        });
        local u70 = _maid:give(Instance.new("NumberValue"));
        u69:ScaleTo(0.01);
        _maid:giveTask(u70.Changed:Connect(function() -- Line: 540
            -- upvalues: u69 (copy), u70 (copy)
            u69:ScaleTo(u70.Value);
        end));
        u70.Value = u69:GetScale();
        TweenService:Create(u70, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
            Value = 2
        }):Play();
        task.delay(0.5, function() -- Line: 547
            -- upvalues: TweenService (ref), u70 (copy), Debris (ref), u69 (copy)
            TweenService:Create(u70, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                Value = 0.01
            }):Play();
            Debris:AddItem(u69, 0.5);
        end);
        local u71 = QuickFX({
            FX = vfx.BottomSecondary,
            Maid = _maid,
            Anchor = u56.CFrame * CFrame.new(0, -4.8, 0) * CFrame_Angles_ret3
        });
        local u72 = _maid:give(Instance.new("NumberValue"));
        u71:ScaleTo(0.01);
        _maid:giveTask(u72.Changed:Connect(function() -- Line: 556
            -- upvalues: u71 (copy), u72 (copy)
            u71:ScaleTo(u72.Value);
        end));
        u72.Value = u71:GetScale();
        TweenService:Create(u72, TweenInfo.new(0.7, Enum.EasingStyle.Bounce), {
            Value = 3
        }):Play();
        task.delay(0.5, function() -- Line: 563
            -- upvalues: TweenService (ref), u72 (copy), Debris (ref), u71 (copy)
            TweenService:Create(u72, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                Value = 0.01
            }):Play();
            Debris:AddItem(u71, 0.5);
        end);
        local u73 = u54._maid:give(Instance.new("NumberValue"));
        u73.Value = 0;
        local u74 = _maid:give(Instance.new("Part"));
        u74.Transparency = 1;
        u74.CanCollide = false;
        u74.CFrame = u56.CFrame * CFrame.new(0, -30, 0);
        u74.Parent = EFP;
        task.spawn(function() -- Line: 577
            -- upvalues: vfx (ref), EFP (ref), beamcrescent2 (ref), textureflipbook (ref), u15 (ref), Debris (ref), _maid (ref), TweenService (ref), u69 (copy), Able (ref), u66 (copy), QuickFX (ref), u65 (copy), LifeScale (ref), PlayAttachment (ref), Random_new_ret (ref), HumanoidRootPart (ref), u62 (copy), RaycastParams_new_ret (ref), u56 (ref), u71 (copy), CFrame_Angles_ret3 (ref), u74 (copy), u73 (copy), u14 (ref), script_TweenSequence (ref), ColorSequence_new_ret (ref), randomUnitVector (ref), PlayTween (ref), NumberSequence_new_ret (ref), dtwait (ref)
            local v75 = tick();
            local u76 = {};

            local function beamcrescent(p77, p78) -- Line: 582
                -- upvalues: vfx (ref), EFP (ref), beamcrescent2 (ref), textureflipbook (ref), u15 (ref), Debris (ref), u76 (copy)
                for i = 1, p78 do
                    local v79 = vfx.beamcrescent:Clone();
                    local math_random_ret = math.random(-10, 10);
                    local math_rad_ret = math.rad(math_random_ret);
                    local math_random_ret2 = math.random(-360, 360);
                    local math_rad_ret2 = math.rad(math_random_ret2);
                    local math_random_ret3 = math.random(-10, 10);
                    local math_rad_ret3 = math.rad(math_random_ret3);
                    v79.CFrame = p77 * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3);
                    v79.Parent = EFP;
                    local v80 = math.random(500, 1000) / 1000 * 0.3;
                    local CFrame_new_ret = CFrame.new();
                    local math_random_ret4 = math.random(2, 3);
                    local math_random_ret5 = math.random(-179, 179);
                    beamcrescent2(v79, CFrame_new_ret, v80, math_random_ret4, (math.rad(math_random_ret5)));
                    textureflipbook(v79.Beams.Beam, u15, v80);
                    Debris:AddItem(v79, v80);
                    u76[v79] = {};
                    local _ = i;
                end;
            end;

            local v81 = _maid:give(Instance.new("NumberValue"));
            v81.Value = 0.1;
            TweenService:Create(v81, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                Value = 8.5
            }):Play();
            local v82 = _maid:give(Instance.new("NumberValue"));
            v82.Value = 0.3;
            TweenService:Create(v82, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                Value = 0.01
            }):Play();
            local v83 = _maid:give(Instance.new("NumberValue"));
            v83.Value = 0.2;
            TweenService:Create(v83, TweenInfo.new(3, Enum.EasingStyle.Linear), {
                Value = 2
            }):Play();
            local v84 = _maid:give(Instance.new("NumberValue"));
            v84.Value = -1;
            TweenService:Create(v84, TweenInfo.new(1.7, Enum.EasingStyle.Linear), {
                Value = -0.2
            }):Play();
            local Pivot = u69:GetPivot();
            local v85 = tick();
            task.delay(2.75, function() -- Line: 620
                -- upvalues: Able (ref), u66 (ref), QuickFX (ref), vfx (ref), _maid (ref), u65 (ref), LifeScale (ref), PlayAttachment (ref)
                Able({
                    On = false,
                    FX = u66
                });
                task.wait(0.2);
                local v86 = QuickFX({
                    FX = vfx.Done2,
                    Maid = _maid,
                    Anchor = u65:GetPivot()
                });
                v86:ScaleTo(0.5);
                LifeScale({
                    Scale = 0.5,
                    FX = v86
                });
                Able({
                    On = false,
                    FX = v86
                });
                PlayAttachment(v86);
            end);
            local v87 = 0;
            local v88 = nil;
            local v89 = {};

            while tick() - v75 < 5.6 do
                v87 = v87 + 1;
                local v90 = tick() - v75;
                local Value = v82.Value;
                local v91 = Random_new_ret:NextNumber(-1, 1) * Value;
                local v92 = Random_new_ret:NextNumber(-1, 1) * Value;
                local v93 = Random_new_ret:NextNumber(-1, 1) * Value;
                local CFrame2 = HumanoidRootPart.CFrame;
                u62:PivotTo(CFrame2);
                u65:PivotTo(CFrame2 * CFrame.new(v91, v92, v93));
                u69:PivotTo(Pivot * CFrame.new(v91 * 1.1, v92 * 1.1, v93 * 1.1));
                local Pivot2 = u65:GetPivot();
                u66:PivotTo(Pivot2);
                local v94 = game.Workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -50, 0), RaycastParams_new_ret);

                if v94 then
                    u56.CFrame = CFrame.new(v94.Position + Vector3.new(0, 5.3, 0));
                    u71:PivotTo(u56.CFrame * CFrame.new(0, -4.8, 0) * CFrame_Angles_ret3);
                    u69:PivotTo(u56.CFrame * CFrame.new(0, -4.3, 0) * CFrame_Angles_ret3);
                end;

                if u74.Parent then
                    u74.CFrame = u56.CFrame * CFrame.new(0, -30 + 105 * u73.Value, 0);
                end;

                if u65.Parent then
                    if not v88 then
                        v88 = {};

                        for _, child in pairs(u65.Model:GetChildren()) do
                            if u14[child.Name] then
                                v88[#v88 + 1] = child;
                            end;
                        end;
                    end;

                    local Value2 = v81.Value;

                    for i = 1, #v88 do
                        local v95 = v88[i];
                        v95:PivotTo(v95:GetPivot() * CFrame.Angles(0, math.rad(u14[v95.Name] * Value2), 0));
                        local _ = i;
                    end;
                end;

                if v87 % 10 == 0 and v90 < 0.9 then
                    local v96 = _maid:give(vfx.Ring:Clone());
                    local v97 = Random_new_ret:NextNumber(-360, 360);
                    local math_rad_ret = math.rad(v97);
                    local Scale = u65:GetScale();
                    local v98 = 0.2 * v83.Value;
                    v96:ScaleTo(0.01);
                    v96:PivotTo(Pivot2 * CFrame.new(0, -1.3 * Scale, 0) * CFrame.Angles(0, math_rad_ret, 0));
                    script_TweenSequence.fromAttribute(v96, "ScaleSequence", v98, false, 1 * Scale):Start();
                    v96.Parent = EFP;
                    TweenService:Create(v96.PrimaryPart, TweenInfo.new(v98, Enum.EasingStyle.Linear), {
                        CFrame = Pivot2 * CFrame.new(0, 1.3 * Scale, 0) * CFrame.Angles(0, math_rad_ret, 0)
                    }):Play();
                    Debris:AddItem(v96, 0.15 * v83.Value);
                end;

                if v87 % 20 == 0 and (v90 < 2 and v90 > 1) then
                    local u99 = _maid:give(vfx.Part3:Clone());
                    u99.Parent = EFP;

                    for _, descendant in pairs(u99:GetDescendants()) do
                        if descendant:IsA("PointLight") then
                            TweenService:Create(descendant, TweenInfo.new(3.5, Enum.EasingStyle.Sine), {
                                Brightness = 0
                            }):Play();
                        elseif descendant:IsA("Trail") then
                            descendant.Lifetime = descendant.Lifetime * 0.3;
                            descendant.Color = ColorSequence_new_ret;
                        end;
                    end;

                    local u100 = _maid:give(Instance.new("NumberValue"));
                    u100.Value = 20;
                    u99:PivotTo(Pivot2);
                    local u101 = _maid:give(Instance.new("NumberValue"));
                    u101.Value = Random_new_ret:NextNumber(0.5, 1) * 15;
                    local u102 = _maid:give(Instance.new("NumberValue"));
                    u102.Value = 1;
                    _maid:giveTask(u102.Changed:Connect(function() -- Line: 717
                        -- upvalues: u99 (copy), u102 (copy)
                        u99:ScaleTo(u102.Value);
                    end));
                    TweenService:Create(u101, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                        Value = 32
                    }):Play();
                    local v103 = Random_new_ret:NextNumber(0.4, 1);
                    local v104 = randomUnitVector();
                    local v105 = Random_new_ret:NextNumber(0, 6.283185307179586);
                    local v106 = Random_new_ret:NextNumber(0, 6.283185307179586);
                    TweenService:Create(u100, TweenInfo.new(1.4000000000000001, Enum.EasingStyle.Sine), {
                        Value = 5
                    }):Play();
                    task.delay(1.05, function() -- Line: 731
                        -- upvalues: TweenService (ref), u100 (copy), u99 (copy), PlayTween (ref), NumberSequence_new_ret (ref), u101 (copy)
                        TweenService:Create(u100, TweenInfo.new(1.75, Enum.EasingStyle.Sine), {
                            Value = 0.1
                        }):Play();

                        for _, descendant in pairs(u99:GetDescendants()) do
                            if descendant:IsA("Trail") then
                                PlayTween(descendant, {
                                    EasingStyle = "Sine",
                                    Time = 1.05,
                                    Goal = {
                                        WidthScale = NumberSequence_new_ret
                                    }
                                });
                            end;
                        end;

                        TweenService:Create(u101, TweenInfo.new(0.7000000000000001, Enum.EasingStyle.Sine), {
                            Value = 5
                        }):Play();
                    end);
                    Debris:AddItem(u99, 3.5);
                    v89[u99] = {
                        Distance = u100,
                        OrbitSpeed = u101,
                        OrbitAngle = v105,
                        TiltSpeed = v103,
                        TiltAxis = v104,
                        TiltAngle = v106,
                        Origin = u99:GetPivot()
                    };
                end;

                local v107 = tick();
                local v108 = v107 - v85;
                local CFrame_new_ret = CFrame.new(HumanoidRootPart.Position);

                for i, v in pairs(v89) do
                    if i.Parent then
                        v.OrbitAngle = v.OrbitAngle + (v.OrbitSpeed.Value or 0) * v108;
                        v.TiltAngle = v.TiltAngle + (v.TiltSpeed or 0) * v108;
                        local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(v.TiltAxis, v.TiltAngle);
                        local CFrame_fromAxisAngle_ret2 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v.OrbitAngle);
                        v.Origin = CFrame_new_ret;
                        i:PivotTo(CFrame_new_ret * CFrame_fromAxisAngle_ret * CFrame_fromAxisAngle_ret2 * CFrame.new(0, 0, v.Distance.Value));
                    else
                        v89[i] = nil;
                    end;
                end;

                for i, _ in pairs(u76) do
                    i:PivotTo(i:GetPivot() * CFrame.Angles(0, 0.20943951023931956, 0));
                end;

                dtwait(0.01);
                v85 = v107;
            end;
        end);
        Debris:AddItem(u65, 3);

        local function Tornado(u109) -- Line: 788
            -- upvalues: u2 (ref), Maid (ref), HumanoidRootPart (ref), EFP (ref), vfx (ref), TweenService (ref), Random_new_ret (ref), Debris (ref), CFrame_Angles_ret2 (ref), dtwait (ref)
            task.spawn(function() -- Line: 789
                -- upvalues: u2 (ref), Maid (ref), HumanoidRootPart (ref), EFP (ref), vfx (ref), TweenService (ref), u109 (copy), Random_new_ret (ref), Debris (ref), CFrame_Angles_ret2 (ref), dtwait (ref)
                local v110 = tick();
                local v111 = 0;
                local v112 = {};
                local v113 = setmetatable({}, u2);
                v113._maid = Maid.new();
                local _maid2 = v113._maid;
                local u114 = false;

                local function _() -- Line: 800
                    -- upvalues: u114 (ref), _maid2 (copy)
                    if not u114 then
                        u114 = true;
                        _maid2:doCleaning();
                    end;
                end;

                task.delay(15, function() -- Line: 807
                    -- upvalues: u114 (ref), _maid2 (copy)
                    if not u114 then
                        u114 = true;
                        _maid2:doCleaning();
                    end;
                end);
                local v115 = _maid2:give(Instance.new("Part"));
                v115.CFrame = HumanoidRootPart.CFrame * CFrame.new(0, 20, 0);
                v115.Anchored = true;
                v115.Transparency = 1;
                v115.Parent = EFP;
                local v116 = _maid2:give(vfx.Inner:Clone());
                local PointLight = Instance.new("PointLight");
                PointLight.Brightness = 5;
                PointLight.Color = Color3.fromRGB(185, 114, 255);
                PointLight.Range = 25;
                PointLight.Parent = v115;
                local v117 = _maid2:give(Instance.new("NumberValue"));
                v117.Value = 8;
                TweenService:Create(v117, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Value = 1
                }):Play();
                local v118 = _maid2:give(Instance.new("NumberValue"));
                v118.Value = 11;
                TweenService:Create(v118, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Value = 5
                }):Play();
                local u119 = _maid2:give(Instance.new("NumberValue"));
                u119.Value = 0.1;
                TweenService:Create(u119, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                    Value = 5.6
                }):Play();
                local v120 = _maid2:give(Instance.new("NumberValue"));
                v120.Value = 6;
                TweenService:Create(v120, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Value = 12
                }):Play();
                local v121 = _maid2:give(Instance.new("NumberValue"));
                v121.Value = 0;
                TweenService:Create(v121, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                    Value = 0.05
                }):Play();
                local v122 = _maid2:give(Instance.new("NumberValue"));
                v122.Value = 3;
                TweenService:Create(v122, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                    Value = 0.1
                }):Play();
                task.delay(1.5, function() -- Line: 849
                    -- upvalues: TweenService (ref), u119 (copy)
                    TweenService:Create(u119, TweenInfo.new(4, Enum.EasingStyle.Bounce), {
                        Value = 0.1
                    }):Play();
                end);

                while tick() - v110 < 1.6 do
                    v111 = v111 + 1;
                    local v123 = tick() - v110 > 1;
                    local CFrame2 = u109.CFrame;
                    local v124 = CFrame2 * CFrame.new(0, v118.Value, 0);

                    if v111 % 2 == 0 and not v123 then
                        local u125 = _maid2:give(vfx.New:Clone());
                        local Decal = u125.PrimaryPart.Decal;
                        local Color32 = Decal.Color3;
                        local Value = v122.Value;
                        Decal.Color3 = Color3.fromRGB(55 * Value, 150 * Value, 855 * Value);
                        local v126 = select(1, CFrame.new(v115.Position, v124.Position):ToOrientation()) * v121.Value;
                        u125:PivotTo(v115.CFrame * CFrame.Angles(v126, 0, 0));
                        u125.Parent = EFP;
                        TweenService:Create(Decal, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
                            Color3 = Color32
                        }):Play();
                        local u127 = _maid2:give(Instance.new("NumberValue"));
                        u127.Value = 0.2;
                        TweenService:Create(u127, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                            Value = Random_new_ret:NextNumber(1, 1.5)
                        }):Play();
                        local v128 = _maid2:give(Instance.new("NumberValue"));
                        v128.Value = 0.9;
                        TweenService:Create(v128, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                            Value = 1
                        }):Play();
                        local v129 = _maid2:give(Instance.new("NumberValue"));
                        v129.Value = 15;
                        TweenService:Create(v129, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                            Value = 1
                        }):Play();
                        _maid2:giveTask(u127.Changed:Connect(function() -- Line: 887
                            -- upvalues: u125 (copy), u127 (copy), u119 (copy)
                            u125:ScaleTo(u127.Value * u119.Value);
                        end));
                        v112[u125] = {
                            Scale = u127,
                            Rot = Random_new_ret:NextNumber(0, 360),
                            Progress = v128,
                            Original = u125:GetPivot(),
                            SpinSpeed = v129,
                            Angle = v126
                        };
                    end;

                    for i, v in pairs(v112) do
                        local Value = v.Progress.Value;
                        i:PivotTo(v.Original:Lerp(v124, Value) * CFrame.Angles(0, v.Rot, 0) * CFrame.Angles(v.Angle, math.rad(v.SpinSpeed.Value * v111), 0));

                        if Value >= 1 then
                            if v123 then
                                if not v.Finishing then
                                    v.Finishing = true;
                                    local Mesh = i.PrimaryPart.Mesh;
                                    TweenService:Create(Mesh, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                        Scale = Vector3.new(Mesh.Scale.X, 0, Mesh.Scale.Z)
                                    }):Play();
                                    Debris:AddItem(i, 0.1);
                                end;
                            else
                                i:Destroy();
                                v112[i] = nil;
                            end;
                        end;
                    end;

                    v115:PivotTo(CFrame2 * CFrame.Angles(0, math.rad(v120.Value * v111), 0) * CFrame.new(0, 0, v117.Value));
                    v116:PivotTo(CFrame.new(v115.Position, v124.Position) * CFrame_Angles_ret2 * CFrame.Angles(math.rad(v120.Value * v111 * 3), 0, 0) * CFrame.new(v118.Value * 0.3, 0, 0));
                    v116:ScaleTo(math.clamp(u119.Value, 0.01, (1 / 0)) * Random_new_ret:NextNumber(1.2, 2.4));
                    dtwait(0.001);
                end;

                task.wait(1);

                if not u114 then
                    u114 = true;
                    _maid2:doCleaning();
                end;
            end);
        end;

        TweenService:Create(u73, TweenInfo.new(11.75, Enum.EasingStyle.Exponential), {
            Value = 1
        }):Play();
        task.spawn(function() -- Line: 789
            -- upvalues: u2 (ref), Maid (ref), HumanoidRootPart (ref), EFP (ref), vfx (ref), TweenService (ref), u74 (copy), Random_new_ret (ref), Debris (ref), CFrame_Angles_ret2 (ref), dtwait (ref)
            local v130 = tick();
            local v131 = 0;
            local v132 = {};
            local v133 = setmetatable({}, u2);
            v133._maid = Maid.new();
            local _maid2 = v133._maid;
            local u134 = false;

            local function _() -- Line: 800
                -- upvalues: u134 (ref), _maid2 (copy)
                if not u134 then
                    u134 = true;
                    _maid2:doCleaning();
                end;
            end;

            task.delay(15, function() -- Line: 807
                -- upvalues: u134 (ref), _maid2 (copy)
                if not u134 then
                    u134 = true;
                    _maid2:doCleaning();
                end;
            end);
            local v135 = _maid2:give(Instance.new("Part"));
            v135.CFrame = HumanoidRootPart.CFrame * CFrame.new(0, 20, 0);
            v135.Anchored = true;
            v135.Transparency = 1;
            v135.Parent = EFP;
            local v136 = _maid2:give(vfx.Inner:Clone());
            local PointLight = Instance.new("PointLight");
            PointLight.Brightness = 5;
            PointLight.Color = Color3.fromRGB(185, 114, 255);
            PointLight.Range = 25;
            PointLight.Parent = v135;
            local v137 = _maid2:give(Instance.new("NumberValue"));
            v137.Value = 8;
            TweenService:Create(v137, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Value = 1
            }):Play();
            local v138 = _maid2:give(Instance.new("NumberValue"));
            v138.Value = 11;
            TweenService:Create(v138, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Value = 5
            }):Play();
            local u139 = _maid2:give(Instance.new("NumberValue"));
            u139.Value = 0.1;
            TweenService:Create(u139, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                Value = 5.6
            }):Play();
            local v140 = _maid2:give(Instance.new("NumberValue"));
            v140.Value = 6;
            TweenService:Create(v140, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                Value = 12
            }):Play();
            local v141 = _maid2:give(Instance.new("NumberValue"));
            v141.Value = 0;
            TweenService:Create(v141, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                Value = 0.05
            }):Play();
            local v142 = _maid2:give(Instance.new("NumberValue"));
            v142.Value = 3;
            TweenService:Create(v142, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                Value = 0.1
            }):Play();
            task.delay(1.5, function() -- Line: 849
                -- upvalues: TweenService (ref), u139 (copy)
                TweenService:Create(u139, TweenInfo.new(4, Enum.EasingStyle.Bounce), {
                    Value = 0.1
                }):Play();
            end);

            while tick() - v130 < 1.6 do
                v131 = v131 + 1;
                local v143 = tick() - v130 > 1;
                local CFrame2 = u74.CFrame;
                local v144 = CFrame2 * CFrame.new(0, v138.Value, 0);

                if v131 % 2 == 0 and not v143 then
                    local u145 = _maid2:give(vfx.New:Clone());
                    local Decal = u145.PrimaryPart.Decal;
                    local Color32 = Decal.Color3;
                    local Value = v142.Value;
                    Decal.Color3 = Color3.fromRGB(55 * Value, 150 * Value, 855 * Value);
                    local v146 = select(1, CFrame.new(v135.Position, v144.Position):ToOrientation()) * v141.Value;
                    u145:PivotTo(v135.CFrame * CFrame.Angles(v146, 0, 0));
                    u145.Parent = EFP;
                    TweenService:Create(Decal, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
                        Color3 = Color32
                    }):Play();
                    local u147 = _maid2:give(Instance.new("NumberValue"));
                    u147.Value = 0.2;
                    TweenService:Create(u147, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
                        Value = Random_new_ret:NextNumber(1, 1.5)
                    }):Play();
                    local v148 = _maid2:give(Instance.new("NumberValue"));
                    v148.Value = 0.9;
                    TweenService:Create(v148, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                        Value = 1
                    }):Play();
                    local v149 = _maid2:give(Instance.new("NumberValue"));
                    v149.Value = 15;
                    TweenService:Create(v149, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                        Value = 1
                    }):Play();
                    _maid2:giveTask(u147.Changed:Connect(function() -- Line: 887
                        -- upvalues: u145 (copy), u147 (copy), u139 (copy)
                        u145:ScaleTo(u147.Value * u139.Value);
                    end));
                    v132[u145] = {
                        Scale = u147,
                        Rot = Random_new_ret:NextNumber(0, 360),
                        Progress = v148,
                        Original = u145:GetPivot(),
                        SpinSpeed = v149,
                        Angle = v146
                    };
                end;

                for i, v in pairs(v132) do
                    local Value = v.Progress.Value;
                    i:PivotTo(v.Original:Lerp(v144, Value) * CFrame.Angles(0, v.Rot, 0) * CFrame.Angles(v.Angle, math.rad(v.SpinSpeed.Value * v131), 0));

                    if Value >= 1 then
                        if v143 then
                            if not v.Finishing then
                                v.Finishing = true;
                                local Mesh = i.PrimaryPart.Mesh;
                                TweenService:Create(Mesh, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    Scale = Vector3.new(Mesh.Scale.X, 0, Mesh.Scale.Z)
                                }):Play();
                                Debris:AddItem(i, 0.1);
                            end;
                        else
                            i:Destroy();
                            v132[i] = nil;
                        end;
                    end;
                end;

                v135:PivotTo(CFrame2 * CFrame.Angles(0, math.rad(v140.Value * v131), 0) * CFrame.new(0, 0, v137.Value));
                v136:PivotTo(CFrame.new(v135.Position, v144.Position) * CFrame_Angles_ret2 * CFrame.Angles(math.rad(v140.Value * v131 * 3), 0, 0) * CFrame.new(v138.Value * 0.3, 0, 0));
                v136:ScaleTo(math.clamp(u139.Value, 0.01, (1 / 0)) * Random_new_ret:NextNumber(1.2, 2.4));
                dtwait(0.001);
            end;

            task.wait(1);

            if not u134 then
                u134 = true;
                _maid2:doCleaning();
            end;
        end);
    end);
    task.wait(10);

    if not u55 then
        u55 = true;
        _maid:doCleaning();
    end;
end;

function v1.AgainEvent2(p150) -- Line: 939
    -- upvalues: u2 (copy), Maid (copy), TweenService (copy), QuickFX (copy), vfx (copy), PlayAttachment (copy), Random_new_ret (copy), dtwait (copy), u16 (copy), Able (copy), turnOnParticle (copy), turnOffParticle (copy), LifeScale (copy), RenderStepped (copy), Camera (copy)
    local Data = p150.Data;

    if not Data.bind then
        return;
    end;

    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local v151 = setmetatable({}, u2);
    v151._maid = Maid.new();
    local _maid = v151._maid;
    local u152 = false;

    local function _() -- Line: 959
        -- upvalues: u152 (ref), _maid (copy)
        if not u152 then
            u152 = true;
            _maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 966
        -- upvalues: u152 (ref), _maid (copy)
        if not u152 then
            u152 = true;
            _maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 970, Name: AgainEvent
        -- upvalues: Char (copy), _maid (copy), TweenService (ref), HumanoidRootPart (copy), QuickFX (ref), vfx (ref), PlayAttachment (ref), Random_new_ret (ref), dtwait (ref), u16 (ref), Able (ref), turnOnParticle (ref), turnOffParticle (ref), LifeScale (ref), RenderStepped (ref), Camera (ref)
        local GammaRig = Char:FindFirstChild("GammaRig");

        if not (GammaRig and GammaRig.Value) then
            return;
        end;

        local Value = GammaRig.Value;
        local v153 = _maid:give(Instance.new("Highlight"));
        v153.DepthMode = Enum.HighlightDepthMode.Occluded;
        v153.OutlineTransparency = 1;
        v153.FillTransparency = 0;
        v153.FillColor = Color3.new(0, 0, 0);
        TweenService:Create(v153, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
            FillTransparency = 1
        }):Play();
        v153.Parent = Char;
        game.Debris:AddItem(v153, 0.55);
        Value:PivotTo(HumanoidRootPart:GetPivot());
        local u154 = QuickFX({
            FX = vfx.Close,
            Maid = _maid,
            Anchor = HumanoidRootPart.CFrame
        });
        local BallInnerModel = Value:WaitForChild("BallInnerModel");
        local BallOuterModel = Value:WaitForChild("BallOuterModel");
        local u155 = tick();
        local u156 = _maid:give(Instance.new("NumberValue"));
        u156.Value = 1;
        TweenService:Create(u156, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Value = 0.1
        }):Play();
        local u157 = QuickFX({
            FX = vfx.FinalHit,
            Maid = _maid,
            Anchor = Value:GetPivot() * CFrame.new(0, 0, 10)
        });
        u157:ScaleTo(1.5);
        PlayAttachment(u157);
        local v158 = QuickFX({
            FX = vfx.ez,
            Maid = _maid,
            Anchor = Value:GetPivot()
        });
        v158:ScaleTo(0.5);
        PlayAttachment(v158);
        local v159 = QuickFX({
            FX = vfx.Transition,
            Maid = _maid,
            Anchor = Value:GetPivot()
        });
        v159:ScaleTo(1.5);
        PlayAttachment(v159);
        local u160 = {};

        for _, descendant in pairs(u157:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                u160[#u160 + 1] = descendant;
                TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    TimeScale = 0.01
                }):Play();
            end;
        end;

        task.spawn(function() -- Line: 1019
            -- upvalues: u155 (copy), u156 (copy), Value (copy), HumanoidRootPart (ref), Random_new_ret (ref), u157 (copy), dtwait (ref)
            while tick() - u155 < 2 do
                local Value2 = u156.Value;
                Value:PivotTo(HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-Value2, Value2), Random_new_ret:NextNumber(-Value2, Value2), Random_new_ret:NextNumber(-Value2, Value2)));
                u157:PivotTo(Value:GetPivot());
                dtwait(0.01);
            end;
        end);
        local Scales = Value.RootPart.Root.Scales;
        local Part = BallOuterModel.Part;
        local Part2 = BallInnerModel.Part;
        local BallOuterPart = Part.BallOuterPart;
        local BallOuterInnerFaces = Part.BallOuterInnerFaces;
        local BallInnerPart = Part2.BallInnerPart;
        local BallInner2Part = Part2.BallInner2Part;
        local OpacityMask = Part2.OpacityMask;
        local Part3 = Value.FlamesModel.Part;
        local FlamesModel = Value.FlamesModel;
        local NeonModel = Value.NeonModel;
        local SphereRocks = Value.SphereRocks;
        local Mesh = BallOuterInnerFaces.Mesh;
        local Mesh2 = BallOuterPart.Mesh;
        local Mesh3 = BallInnerPart.Mesh;
        local Mesh4 = BallInner2Part.Mesh;
        local Mesh5 = OpacityMask.Mesh;
        local Mesh6 = Part3.OuterFlame.Mesh;
        local Mesh7 = Part3.InnerFlame.Mesh;
        local BallInnerOuterScale = Scales.BallInnerOuterScale;
        local NeonInsideScale = Scales.NeonInsideScale;
        local OuterFlameScale = Scales.OuterFlameScale;
        local BallInnerTransparency = Scales.BallInnerTransparency;
        local BallInner2Transparency = Scales.BallInner2Transparency;
        local u161 = {};
        local u162 = nil;

        for _, descendant in pairs(SphereRocks:GetDescendants()) do
            if descendant:IsA("Texture") then
                u161[#u161 + 1] = descendant;
            end;
        end;

        task.delay(0.08, function() -- Line: 1065
            -- upvalues: BallOuterInnerFaces (copy), BallOuterPart (copy), u16 (ref), Mesh (copy), Mesh2 (copy)
            BallOuterInnerFaces.Transparency = 0.02;
            BallOuterPart.Transparency = 0.02;

            for _, v in ipairs(u16) do
                Mesh.TextureId = v;
                Mesh2.TextureId = v;
                task.wait(0.014);
            end;

            BallOuterInnerFaces.Transparency = 1;
            BallOuterPart.Transparency = 1;
        end);
        task.delay(0.46, function() -- Line: 1077
            -- upvalues: SphereRocks (copy), NeonModel (copy), u161 (copy), Able (ref), u154 (copy), u162 (ref), QuickFX (ref), vfx (ref), _maid (ref), HumanoidRootPart (ref)
            SphereRocks.Transparency = 0;
            NeonModel.Neon.Transparency = 0;

            for i = 1, #u161 do
                u161[i].Transparency = 0;
                local _ = i;
            end;

            Able({
                On = false,
                FX = u154
            });
            task.wait(0.3);
            u162 = QuickFX({
                FX = vfx.Close3,
                Maid = _maid,
                Anchor = HumanoidRootPart.CFrame
            });
        end);
        task.delay(1.5583, function() -- Line: 1089
            -- upvalues: SphereRocks (copy), u161 (copy)
            SphereRocks.Transparency = 1;

            for i = 1, #u161 do
                u161[i].Transparency = 1;
                local _ = i;
            end;
        end);
        task.delay(0.865, function() -- Line: 1096
            -- upvalues: turnOnParticle (ref), NeonModel (copy)
            turnOnParticle(NeonModel.Particle);
        end);
        task.delay(1.55, function() -- Line: 1100
            -- upvalues: turnOnParticle (ref), Value (copy)
            turnOnParticle(Value.ParticleSmoke);
        end);
        task.delay(1.475, function() -- Line: 1104
            -- upvalues: turnOffParticle (ref), NeonModel (copy), u160 (copy), TweenService (ref), Able (ref), u162 (ref), QuickFX (ref), vfx (ref), _maid (ref), Value (copy), LifeScale (ref), PlayAttachment (ref)
            turnOffParticle(NeonModel.Particle);

            for i = 1, #u160 do
                TweenService:Create(u160[i], TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    TimeScale = 1
                }):Play();
                local _ = i;
            end;

            Able({
                On = false,
                FX = u162
            });
            local v163 = QuickFX({
                FX = vfx.FinalHit,
                Maid = _maid,
                Anchor = Value:GetPivot()
            });
            LifeScale({
                Scale = 1.5,
                FX = v163
            });
            v163:ScaleTo(3.5);
            PlayAttachment(v163);
        end);
        task.delay(1.7, function() -- Line: 1118
            -- upvalues: turnOffParticle (ref), Value (copy)
            turnOffParticle(Value.ParticleSmoke);
        end);
        local u170 = RenderStepped:Connect(function() -- Line: 1122
            -- upvalues: Camera (ref), BallInnerModel (copy), BallInnerOuterScale (copy), BallOuterModel (copy), NeonModel (copy), NeonInsideScale (copy), FlamesModel (copy), OuterFlameScale (copy), Mesh (copy), Part (copy), Mesh4 (copy), Part2 (copy), Mesh3 (copy), Mesh5 (copy), Mesh6 (copy), Mesh7 (copy), OpacityMask (copy), BallInnerTransparency (copy), BallInnerPart (copy), BallInner2Part (copy), BallInner2Transparency (copy)
            local Position = Camera.CFrame.Position;
            BallInnerModel:ScaleTo((math.clamp(BallInnerOuterScale.Transform.Position.y / 2 + 1, 0.0001, 100)));
            BallOuterModel:ScaleTo((math.clamp(BallInnerOuterScale.Transform.Position.y / 2 + 1, 0.0001, 100)));
            NeonModel:ScaleTo((math.clamp(NeonInsideScale.Transform.Position.y / 2 + 1, 0.0001, 100)));
            FlamesModel:ScaleTo((math.clamp(OuterFlameScale.Transform.Position.y / 2 + 1, 0.0001, 100)));
            local v164 = Part;
            Mesh.Offset = v164.CFrame:VectorToObjectSpace((Position - v164.Position).Unit * -0.25);
            local v165 = Part2;
            Mesh4.Offset = v165.CFrame:VectorToObjectSpace((Position - v165.Position).Unit * -0.03);
            local v166 = Part2;
            Mesh3.Offset = v166.CFrame:VectorToObjectSpace((Position - v166.Position).Unit * -0.2);
            local v167 = Part2;
            Mesh5.Offset = v167.CFrame:VectorToObjectSpace((Position - v167.Position).Unit * -0.3);
            local v168 = Part;
            Mesh6.Offset = v168.CFrame:VectorToObjectSpace((Position - v168.Position).Unit * -0.3);
            local v169 = Part;
            Mesh7.Offset = v169.CFrame:VectorToObjectSpace((Position - v169.Position).Unit * -0.05);
            OpacityMask.Transparency = math.clamp(BallInnerTransparency.Transform.Position.y / 2, 0.02, 1);
            BallInnerPart.Transparency = math.clamp(BallInnerTransparency.Transform.Position.y / 2, 0.02, 1);
            BallInner2Part.Transparency = math.clamp(BallInner2Transparency.Transform.Position.y / 2, 0.02, 1);
        end);
        task.delay(15, function() -- Line: 1138
            -- upvalues: u170 (copy)
            if u170 then
                return u170:Disconnect();
            end;
        end);
        _maid:giveTask(u170);
        task.wait(2.15);
        NeonModel.Neon.Transparency = 1;
        u170:Disconnect();
    end);
    task.wait(10);

    if not u152 then
        u152 = true;
        _maid:doCleaning();
    end;
end;

function v1.AgainEvent(p171) -- Line: 1157
    -- upvalues: u2 (copy), Maid (copy), TweenService (copy), QuickFX (copy), vfx (copy), PlayAttachment (copy), Random_new_ret (copy), dtwait (copy), Camera (copy), Able (copy), LifeScale (copy)
    local Data = p171.Data;

    if not Data.bind then
        return;
    end;

    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u172 = setmetatable({}, u2);
    u172._maid = Maid.new();
    local u173 = false;

    local function _() -- Line: 1173
        -- upvalues: u173 (ref), u172 (copy)
        if not u173 then
            u173 = true;
            u172._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1180
        -- upvalues: u173 (ref), u172 (copy)
        if not u173 then
            u173 = true;
            u172._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1185, Name: AgainEvent
        -- upvalues: Char (copy), u172 (copy), TweenService (ref), HumanoidRootPart (copy), QuickFX (ref), vfx (ref), PlayAttachment (ref), Random_new_ret (ref), dtwait (ref), Camera (ref), Able (ref), LifeScale (ref)
        local GammaRig = Char:FindFirstChild("GammaRig");

        if not (GammaRig and GammaRig.Value) then
            return;
        end;

        local Value = GammaRig.Value;
        local v174 = u172._maid:give(Instance.new("Highlight"));
        v174.DepthMode = Enum.HighlightDepthMode.Occluded;
        v174.OutlineTransparency = 1;
        v174.FillTransparency = 0;
        v174.FillColor = Color3.new(0, 0, 0);
        TweenService:Create(v174, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
            FillTransparency = 1
        }):Play();
        v174.Parent = Char;
        game.Debris:AddItem(v174, 0.55);
        Value:PivotTo(HumanoidRootPart:GetPivot());
        local u175 = QuickFX({
            FX = vfx.Close,
            Maid = u172._maid,
            Anchor = HumanoidRootPart.CFrame
        });
        local BallInnerModel = Value:WaitForChild("BallInnerModel");
        local BallOuterModel = Value:WaitForChild("BallOuterModel");
        local u176 = tick();
        local u177 = u172._maid:give(Instance.new("NumberValue"));
        u177.Value = 1;
        TweenService:Create(u177, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Value = 0.1
        }):Play();
        local u178 = QuickFX({
            FX = vfx.FinalHit,
            Maid = u172._maid,
            Anchor = Value:GetPivot() * CFrame.new(0, 0, 10)
        });
        u178:ScaleTo(1.5);
        PlayAttachment(u178);
        local v179 = QuickFX({
            FX = vfx.ez,
            Maid = u172._maid,
            Anchor = Value:GetPivot() * CFrame.new(0, 0, 0)
        });
        v179:ScaleTo(0.5);
        PlayAttachment(v179);
        local v180 = QuickFX({
            FX = vfx.Transition,
            Maid = u172._maid,
            Anchor = Value:GetPivot() * CFrame.new(0, 0, 0)
        });
        v180:ScaleTo(1.5);
        PlayAttachment(v180);

        for _, descendant in pairs(u178:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    TimeScale = 0.01
                }):Play();
            end;
        end;

        local u181 = 0;
        task.spawn(function() -- Line: 1237
            -- upvalues: u176 (copy), u181 (ref), Value (copy), HumanoidRootPart (ref), Random_new_ret (ref), u177 (copy), u178 (copy), dtwait (ref)
            while tick() - u176 < 2 do
                u181 = u181 + 1;
                Value:PivotTo(HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-1, 1) * u177.Value, Random_new_ret:NextNumber(-1, 1) * u177.Value, Random_new_ret:NextNumber(-1, 1) * u177.Value) * CFrame.Angles(0, 0, 0));
                u178:PivotTo(Value:GetPivot());
                dtwait(0.01);
            end;
        end);
        local u182 = {
            "https://assetgame.roblox.com/asset/?id=139162279786523&assetName=0011 %281%29",
            "https://assetgame.roblox.com/asset/?id=99850399400414&assetName=0012 %281%29",
            "https://assetgame.roblox.com/asset/?id=137571101456637&assetName=0013 %281%29",
            "https://assetgame.roblox.com/asset/?id=108605337651494&assetName=0014 %281%29",
            "https://assetgame.roblox.com/asset/?id=97294867253288&assetName=0015 %281%29",
            "https://assetgame.roblox.com/asset/?id=134233926395828&assetName=0016 %281%29",
            "https://assetgame.roblox.com/asset/?id=87851838572617&assetName=0017 %281%29",
            "https://assetgame.roblox.com/asset/?id=115953576098871&assetName=0018 %281%29",
            "https://assetgame.roblox.com/asset/?id=116199241115838&assetName=0019 %281%29",
            "https://assetgame.roblox.com/asset/?id=95694860854384&assetName=0020 %281%29",
            "https://assetgame.roblox.com/asset/?id=73137991011198&assetName=0021 %281%29",
            "https://assetgame.roblox.com/asset/?id=81643078662417&assetName=0022 %281%29",
            "https://assetgame.roblox.com/asset/?id=80996928742800&assetName=0023 %281%29",
            "https://assetgame.roblox.com/asset/?id=98376628741986&assetName=0024 %281%29",
            "https://assetgame.roblox.com/asset/?id=137835431642243&assetName=0025 %281%29",
            "https://assetgame.roblox.com/asset/?id=110252124120783&assetName=0026 %281%29",
            "https://assetgame.roblox.com/asset/?id=99731409221936&assetName=0027 %281%29",
            "https://assetgame.roblox.com/asset/?id=138569587129869&assetName=0028 %281%29",
            "https://assetgame.roblox.com/asset/?id=120442197747109&assetName=0029 %281%29",
            "https://assetgame.roblox.com/asset/?id=110052475109692&assetName=0030 %281%29",
            "https://assetgame.roblox.com/asset/?id=139070004115934&assetName=0031 %281%29",
            "https://assetgame.roblox.com/asset/?id=91038215552778&assetName=0032 %281%29",
            "https://assetgame.roblox.com/asset/?id=87155954086133&assetName=0033 %281%29",
            "https://assetgame.roblox.com/asset/?id=77311449651934&assetName=0034 %281%29",
            "https://assetgame.roblox.com/asset/?id=76823117997450&assetName=0035 %281%29",
            "https://assetgame.roblox.com/asset/?id=123884734273967&assetName=0036",
            "https://assetgame.roblox.com/asset/?id=98555243319684&assetName=0037",
            "https://assetgame.roblox.com/asset/?id=134268362461884&assetName=0038",
            "https://assetgame.roblox.com/asset/?id=97851542065868&assetName=0039",
            "https://assetgame.roblox.com/asset/?id=97537771792355&assetName=0040",
            "https://assetgame.roblox.com/asset/?id=90091712346144&assetName=0041",
            "https://assetgame.roblox.com/asset/?id=112060506773005&assetName=0042",
            "https://assetgame.roblox.com/asset/?id=117498503692396&assetName=0043",
            "https://assetgame.roblox.com/asset/?id=123479384631135&assetName=0044",
            "https://assetgame.roblox.com/asset/?id=99644133044265&assetName=0045",
            "https://assetgame.roblox.com/asset/?id=74263574233062&assetName=0046",
            "https://assetgame.roblox.com/asset/?id=120621176767746&assetName=0047",
            "https://assetgame.roblox.com/asset/?id=102174574722945&assetName=0048",
            "https://assetgame.roblox.com/asset/?id=75688864271891&assetName=0049",
            "https://assetgame.roblox.com/asset/?id=73916742897834&assetName=0050",
            "https://assetgame.roblox.com/asset/?id=112357700674630&assetName=0051",
            "https://assetgame.roblox.com/asset/?id=96482647134517&assetName=0052",
            "https://assetgame.roblox.com/asset/?id=107142167745809&assetName=0053",
            "https://assetgame.roblox.com/asset/?id=75833917496513&assetName=0054",
            "https://assetgame.roblox.com/asset/?id=114111062169850&assetName=0055"
        };

        local function _(p183, p184) -- Line: 1308
            p183:ScaleTo((math.clamp(p184.Transform.Position.y / 2 + 1, 0.0001, 100)));
        end;

        local function _(p185, p186) -- Line: 1311
            p185.Transparency = math.clamp(p186.Transform.Position.y / 2, 0.02, 1);
        end;

        local function _(p187, p188, p189) -- Line: 1314
            -- upvalues: Camera (ref)
            p187.Offset = p188.CFrame:VectorToObjectSpace((Camera.CFrame.Position - p188.Position).Unit * p189);
        end;

        local function u191(p190: userdata) -- Line: 1319
            for _, child in ipairs(p190:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = true;
                end;
            end;
        end;

        local function u193(p192: userdata) -- Line: 1326
            for _, child in ipairs(p192:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false;
                end;
            end;
        end;

        local u194 = nil;
        local Scales = Value.RootPart.Root.Scales;
        local BallOuterPart = BallOuterModel.Part.BallOuterPart;
        local BallOuterInnerFaces = BallOuterModel.Part.BallOuterInnerFaces;
        local BallInnerPart = BallInnerModel.Part.BallInnerPart;
        local BallInner2Part = BallInnerModel.Part.BallInner2Part;
        local Part = Value.FlamesModel.Part;
        local NeonModel = Value.NeonModel;
        task.delay(0.08, function() -- Line: 1346
            -- upvalues: BallOuterInnerFaces (copy), BallOuterPart (copy), u182 (copy)
            BallOuterInnerFaces.Transparency = 0.02;
            BallOuterPart.Transparency = 0.02;

            for _, v in ipairs(u182) do
                BallOuterInnerFaces.Mesh.TextureId = v;
                BallOuterPart.Mesh.TextureId = v;
                task.wait(0.014);
            end;

            BallOuterInnerFaces.Transparency = 1;
            BallOuterPart.Transparency = 1;
        end);
        task.delay(0.46, function() -- Line: 1357
            -- upvalues: Value (copy), NeonModel (copy), Able (ref), u175 (copy), u194 (ref), QuickFX (ref), vfx (ref), u172 (ref), HumanoidRootPart (ref)
            Value.SphereRocks.Transparency = 0;
            NeonModel.Neon.Transparency = 0;

            for _, descendant in pairs(Value.SphereRocks:GetDescendants()) do
                if descendant:IsA("Texture") then
                    descendant.Transparency = 0;
                end;
            end;

            Able({
                On = false,
                FX = u175
            });
            task.wait(0.3);
            u194 = QuickFX({
                FX = vfx.Close3,
                Maid = u172._maid,
                Anchor = HumanoidRootPart.CFrame
            });
        end);
        task.delay(1.5583, function() -- Line: 1371
            -- upvalues: Value (copy)
            Value.SphereRocks.Transparency = 1;

            for _, descendant in pairs(Value.SphereRocks:GetDescendants()) do
                if descendant:IsA("Texture") then
                    descendant.Transparency = 1;
                end;
            end;
        end);
        task.delay(0.865, function() -- Line: 1379
            -- upvalues: u191 (copy), NeonModel (copy)
            u191(NeonModel.Particle);
            TweenInfo.new(0.05835, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0);
        end);
        task.delay(1.55, function() -- Line: 1392
            -- upvalues: u191 (copy), Value (copy)
            u191(Value.ParticleSmoke);
            TweenInfo.new(0.075, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0);
        end);
        task.delay(1.475, function() -- Line: 1407
        end);
        task.delay(1.475, function() -- Line: 1409
            -- upvalues: u193 (copy), NeonModel (copy), u178 (copy), TweenService (ref), Able (ref), u194 (ref), QuickFX (ref), vfx (ref), u172 (ref), Value (copy), LifeScale (ref), PlayAttachment (ref)
            u193(NeonModel.Particle);

            for _, descendant in pairs(u178:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        TimeScale = 1
                    }):Play();
                end;
            end;

            Able({
                On = false,
                FX = u194
            });
            local v195 = QuickFX({
                FX = vfx.FinalHit,
                Maid = u172._maid,
                Anchor = Value:GetPivot() * CFrame.new(0, 0, 0)
            });
            LifeScale({
                Scale = 1.5,
                FX = v195
            });
            v195:ScaleTo(3.5);
            PlayAttachment(v195);
        end);
        task.delay(1.7, function() -- Line: 1429
            -- upvalues: u193 (copy), Value (copy)
            u193(Value.ParticleSmoke);
            Value:Destroy();
        end);
        local u196 = nil;
        u196 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 1433
            -- upvalues: Value (copy), u196 (ref), BallInnerModel (copy), Scales (copy), BallOuterModel (copy), NeonModel (copy), BallOuterInnerFaces (copy), Camera (ref), BallInner2Part (copy), BallInnerPart (copy), Part (copy)
            if not Value.Parent then
                u196:Disconnect();

                return;
            end;

            BallInnerModel:ScaleTo((math.clamp(Scales.BallInnerOuterScale.Transform.Position.y / 2 + 1, 0.0001, 100)));
            BallOuterModel:ScaleTo((math.clamp(Scales.BallInnerOuterScale.Transform.Position.y / 2 + 1, 0.0001, 100)));
            NeonModel:ScaleTo((math.clamp(Scales.NeonInsideScale.Transform.Position.y / 2 + 1, 0.0001, 100)));
            Value.FlamesModel:ScaleTo((math.clamp(Scales.OuterFlameScale.Transform.Position.y / 2 + 1, 0.0001, 100)));
            local Part2 = BallOuterModel.Part;
            BallOuterInnerFaces.Mesh.Offset = Part2.CFrame:VectorToObjectSpace((Camera.CFrame.Position - Part2.Position).Unit * -0.25);
            local Part3 = BallInnerModel.Part;
            BallInner2Part.Mesh.Offset = Part3.CFrame:VectorToObjectSpace((Camera.CFrame.Position - Part3.Position).Unit * -0.03);
            local Part4 = BallInnerModel.Part;
            BallInnerPart.Mesh.Offset = Part4.CFrame:VectorToObjectSpace((Camera.CFrame.Position - Part4.Position).Unit * -0.2);
            local Part5 = BallInnerModel.Part;
            BallInnerModel.Part.OpacityMask.Mesh.Offset = Part5.CFrame:VectorToObjectSpace((Camera.CFrame.Position - Part5.Position).Unit * -0.3);
            local Part6 = BallOuterModel.Part;
            Part.OuterFlame.Mesh.Offset = Part6.CFrame:VectorToObjectSpace((Camera.CFrame.Position - Part6.Position).Unit * -0.3);
            local Part7 = BallOuterModel.Part;
            Part.InnerFlame.Mesh.Offset = Part7.CFrame:VectorToObjectSpace((Camera.CFrame.Position - Part7.Position).Unit * -0.05);
            BallInnerModel.Part.OpacityMask.Transparency = math.clamp(Scales.BallInnerTransparency.Transform.Position.y / 2, 0.02, 1);
            BallInnerPart.Transparency = math.clamp(Scales.BallInnerTransparency.Transform.Position.y / 2, 0.02, 1);
            BallInner2Part.Transparency = math.clamp(Scales.BallInner2Transparency.Transform.Position.y / 2, 0.02, 1);
        end);
        task.wait(2.15);
        u196:Disconnect();
    end);
    wait(10);

    if not u173 then
        u173 = true;
        u172._maid:doCleaning();
    end;
end;

function v1.ShootEvent(p197) -- Line: 1463
    -- upvalues: u2 (copy), Maid (copy), u11 (copy), exploig (copy), PlayAttachment (copy), Random_new_ret (copy), EFP (copy), vfx (copy), QuickFX (copy), LifeScale (copy), Able (copy), TweenService (copy), dtwait (copy), Debris (copy), u9 (copy), VFXCoreEmitter (copy), CFrame_Angles_ret (copy), RenderStepped (copy), FrameMarker (copy), TweenInfo_new_ret (copy), Color3_new_ret (copy), HttpService (copy), TweenInfo_new_ret2 (copy), Burn (copy), u10 (copy), Color3_fromRGB_ret (copy)
    local Data = p197.Data;
    local bind = Data.bind;

    if not bind then
        return;
    end;

    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u198 = setmetatable({}, u2);
    u198._maid = Maid.new();
    local _maid = u198._maid;
    local u199 = false;

    local function _() -- Line: 1479
        -- upvalues: u199 (ref), _maid (copy)
        if not u199 then
            u199 = true;
            _maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1486
        -- upvalues: u199 (ref), _maid (copy)
        if not u199 then
            u199 = true;
            _maid:doCleaning();
        end;
    end);
    local u200 = false;

    local function _() -- Line: 1493
        -- upvalues: u200 (ref), bind (copy)
        if not u200 and (bind and (bind.Parent and not bind:GetAttribute("finished"))) then
            return false;
        end;

        u200 = true;

        return true;
    end;

    local u201 = {};

    local function PickSfx() -- Line: 1505
        -- upvalues: u11 (ref), u201 (copy)
        local v202 = {};

        for _, v in ipairs(u11) do
            local v203 = v;
            local v204 = false;

            for _, v2 in ipairs(u201) do
                if v2 == v203 then
                    v204 = true;
                    break;
                end;
            end;

            if not v204 then
                table.insert(v202, v203);
            end;
        end;

        if #v202 == 0 then
            v202 = table.clone(u11);
        end;

        local v205 = v202[math.random(1, #v202)];
        table.insert(u201, v205);

        if #u201 > 3 then
            table.remove(u201, 1);
        end;

        return v205;
    end;

    task.spawn(function() -- Line: 1537, Name: ShootEvent
        -- upvalues: u11 (ref), Char (copy), PickSfx (copy), _maid (copy), exploig (ref), PlayAttachment (ref), Random_new_ret (ref), EFP (ref), vfx (ref), HumanoidRootPart (copy), QuickFX (ref), u198 (copy), LifeScale (ref), Able (ref), TweenService (ref), u200 (ref), bind (copy), dtwait (ref), Debris (ref), u9 (ref), VFXCoreEmitter (ref), CFrame_Angles_ret (ref), RenderStepped (ref), FrameMarker (ref), TweenInfo_new_ret (ref), Color3_new_ret (ref), HttpService (ref), TweenInfo_new_ret2 (ref), Burn (ref), u10 (ref), Color3_fromRGB_ret (ref)
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, workspace.Built };
        local u206 = 0;
        local u207 = nil;
        local table_clone_ret = table.clone(u11);
        table.clone(table_clone_ret);
        local Random_new_ret2 = Random.new();
        local u208 = (-1 / 0);
        local u209 = 0.03;
        local u210 = true;
        local u211 = 0;

        local function SpawnExplo(p212, p213, p214, p215, p216) -- Line: 1556
            -- upvalues: u208 (ref), u209 (ref), u210 (ref), Random_new_ret2 (copy), Char (ref), PickSfx (ref), u211 (ref), _maid (ref), exploig (ref), PlayAttachment (ref), Random_new_ret (ref), EFP (ref)
            local v217 = tick();

            if p215 or u209 <= v217 - u208 then
                u208 = v217;
                u209 = 0.025;
                local v218 = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character.PrimaryPart;
                local v219 = p212.Position + Vector3.new(0, 0.15, 0);
                local v220 = v218 and ((v219 - v218.Position).Magnitude or 0) or 0;

                if v218 then
                    v218 = (p212.Position - v218.Position):Dot(v218.CFrame.LookVector) < 0;
                end;

                local v221 = u210 and 1.25 or 1;
                local v222 = math.clamp((p213 - 2.5) * 0.12, 0, 0.35) + 1;
                local math_clamp_ret = math.clamp(80 + v220 * 3, 50, 400);
                local math_clamp_ret2 = math.clamp(8 + v220 * 0.7, 8, 60);
                local v223 = Random_new_ret2:NextNumber(4.5, 6) - v220 * 0.018;
                local v224 = math.max(1, v223) / (math.max(1, 1 + v220 / 380) * 1.1);

                if p215 then
                    local shared_sfx = shared.sfx;
                    local v225 = {
                        SoundId = "rbxassetid://86645208465330",
                        Volume = 6,
                        CFrame = CFrame.new(v219 + Vector3.new(0, 0.1, 0))
                    };

                    if Char == game.Players.LocalPlayer.Character then
                        math_clamp_ret = math_clamp_ret + 650 or math_clamp_ret;
                    end;

                    v225.RollOffMaxDistance = math_clamp_ret;
                    v225.RollOffMinDistance = math_clamp_ret2;
                    v225.RollOffMode = Enum.RollOffMode.Linear;
                    local u226 = shared_sfx(v225);
                    u226:Play();
                    task.delay(2.5, function() -- Line: 1586
                        -- upvalues: u226 (copy)
                        game:GetService("TweenService"):Create(u226, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Volume = 0.5,
                            RollOffMaxDistance = u226.RollOffMaxDistance / 2
                        }):Play();
                    end);
                elseif Char == game.Players.LocalPlayer.Character then
                    if v218 then
                        print("ye");
                    else
                        local v227 = PickSfx();
                        local shared_sfx_ret = shared.sfx({
                            RollOffMaxDistance = 1150,
                            RollOffMinDistance = 40,
                            SoundId = "rbxassetid://" .. tostring(v227),
                            CFrame = CFrame.new(v219 + Vector3.new(0, 0.1, 0)),
                            Volume = Random_new_ret2:NextNumber(4.5, 5.5) * v221 * v222 / (Random_new_ret2:NextNumber(1.6, 2) * (v220 <= 120 and 1.3 or 1.1)),
                            PlaybackSpeed = Random_new_ret2:NextNumber(1, 1.2),
                            RollOffMode = Enum.RollOffMode.Linear
                        });
                        shared_sfx_ret:Play();

                        if math.random(1, 2) == 2 then
                            task.delay(Random_new_ret2:NextNumber(0.5, 1), function() -- Line: 1609
                                -- upvalues: shared_sfx_ret (copy), Random_new_ret2 (ref)
                                local Volume = shared_sfx_ret.Volume;
                                local PlaybackSpeed = shared_sfx_ret.PlaybackSpeed;
                                local v228 = Random_new_ret2:NextNumber(0, 0.15);
                                local v229 = Random_new_ret2:NextNumber(0.25, 2);
                                local v230, v231;

                                if math.random(1, 2) == 2 then
                                    v230 = Volume - v229;
                                    v231 = PlaybackSpeed - v228;
                                else
                                    v230 = Volume + v229;
                                    v231 = PlaybackSpeed + v228;
                                end;

                                game:GetService("TweenService"):Create(shared_sfx_ret, TweenInfo.new(Random_new_ret2:NextNumber(0.35, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Volume = math.max(v230, 0),
                                    PlaybackSpeed = v231
                                }):Play();
                            end);
                        end;

                        if u211 == math.random(2, 3) then
                            u210 = false;
                        end;

                        u211 = u211 + 1;
                    end;
                else
                    local v232 = PickSfx();
                    shared.sfx({
                        SoundId = "rbxassetid://" .. tostring(v232),
                        CFrame = CFrame.new(v219 + Vector3.new(0, 0.1, 0)),
                        Volume = v224 * v221 * v222 + 6,
                        PlaybackSpeed = Random_new_ret2:NextNumber(1, 1.2),
                        RollOffMaxDistance = math_clamp_ret + 550,
                        RollOffMinDistance = math_clamp_ret2,
                        RollOffMode = Enum.RollOffMode.Inverse
                    }):Play();
                    u210 = false;
                end;
            end;

            if p216 then
                return;
            end;

            if p215 or shared.OnScreen(p212.Position) then
                local v233 = _maid:give(exploig:Clone());

                if p213 > 4.3 then
                    p212 = p212 * CFrame.new(0, 2.5 * (p213 - 4.3), 0);
                end;

                v233:PivotTo(p212);
                v233:ScaleTo(p213);
                local v234 = p213 * 0.1;

                if Char ~= game.Players.LocalPlayer.Character then
                    local Character = game.Players.LocalPlayer.Character;

                    if Character and (Character.PrimaryPart and (Character.PrimaryPart.Position - p212.Position).Magnitude <= 110) then
                        shared.repfire({
                            Effect = "Camshake",
                            Intensity = math.random(1, 4)
                        });
                    end;
                end;

                local v235 = p214 or 0;
                local Attachment = v233.Part.Attachment;
                Attachment.Glow.Color = ColorSequence.new(Color3.fromRGB(255, 110, 26):Lerp(Color3.fromRGB(255, 23, 26), v235));
                Attachment.Fire_1_Toon.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 140, 39):Lerp(Color3.fromRGB(255, 60, 34), v235)),
                    ColorSequenceKeypoint.new(0.424, Color3.fromRGB(207, 30, 17)),
                    ColorSequenceKeypoint.new(0.706, Color3.fromRGB(21, 1, 1)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
                });
                Attachment.Fire_4_Realistic_Contrast.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 140, 39):Lerp(Color3.fromRGB(255, 42, 42), v235)),
                    ColorSequenceKeypoint.new(0.433, Color3.fromRGB(207, 51, 19)),
                    ColorSequenceKeypoint.new(0.711, Color3.fromRGB(0, 0, 0)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
                });
                PlayAttachment(v233);
                shared.repfire({
                    Effect = "Ground Crater",
                    Seed = math.random(1, 2000000000),
                    start = p212.Position,
                    ["end"] = p212.UpVector * -100,
                    amount = Random_new_ret:NextNumber(4, 7),
                    nosound = true,
                    sizemult = 4.75 * v234,
                    size = 15 * v234
                });
                v233.Parent = EFP;

                return v233;
            end;
        end;

        task.spawn(function() -- Line: 1712
            -- upvalues: Char (ref), _maid (ref), Random_new_ret (ref), SpawnExplo (copy)
            local GammaExplo = Char:WaitForChild("GammaExplo", 10);

            if not GammaExplo then
                return;
            end;

            local u236 = 3;
            local u237 = nil;
            local u238 = 0;
            local u239 = 0;
            _maid:giveTask(GammaExplo.ChildAdded:Connect(function(p240) -- Line: 1722
                -- upvalues: u236 (ref), Random_new_ret (ref), Char (ref), u237 (ref), u238 (ref), u239 (ref), SpawnExplo (ref)
                local v241 = (p240 and p240:GetAttribute("Last") and u236 or Random_new_ret:NextNumber(1.2, 3.9)) * (1 + (p240:GetAttribute("Heavy") or 0) * 0.5) * (1 + (p240:GetAttribute("Grow") or 0));

                if not p240:GetAttribute("Last") then
                    local math_min_ret = math.min(v241, 10);

                    if p240.Value.UpVector.Y < 0.5 and (Char.PrimaryPart and (p240.Value.Position - Char.PrimaryPart.Position).Magnitude >= 100) then
                        v241 = math_min_ret * Random.new():NextNumber(1.2, 1.4);
                    else
                        v241 = math_min_ret / Random.new():NextNumber(1.05, 1.55);
                    end;
                end;

                local v242 = p240:GetAttribute("Grow") or 0;

                if not p240:GetAttribute("Last") then
                    v241 = v241 / 1.05;

                    if u237 and (u238 < v242 and v241 <= u237) then
                        v241 = u237 + 0.05;
                    end;

                    u237 = v241;
                    u238 = v242;
                end;

                if p240:GetAttribute("Cluster") then
                    v241 = v241 * Random.new():NextNumber(0.6, 1.6);
                end;

                if not p240:GetAttribute("Last") then
                    v241 = v241 / (p240:GetAttribute("Contact") and 1.235 or 1.15);

                    if p240:GetAttribute("Object") then
                        v241 = v241 / 2;
                    end;
                end;

                if u236 < v241 and not p240:GetAttribute("Last") then
                    u236 = v241;
                end;

                if p240:GetAttribute("Last") then
                    v241 = math.max(u236 + 1, 6);
                end;

                local math_clamp_ret = math.clamp(v242, 0, 1);

                if u239 < math_clamp_ret then
                    u239 = math_clamp_ret;
                end;

                if p240:GetAttribute("Last") then
                    math_clamp_ret = math.max(math_clamp_ret, u239);
                end;

                SpawnExplo(p240.Value, v241, math_clamp_ret, p240:GetAttribute("Last"));
            end));
        end);
        local u243 = _maid:give(vfx.BlackCenter:Clone());
        u243:PivotTo(HumanoidRootPart.CFrame);
        u243:ScaleTo(0.1);
        local u244 = QuickFX({
            FX = vfx.Shooting,
            Maid = u198._maid,
            Anchor = HumanoidRootPart.CFrame
        });
        LifeScale({
            Scale = 0.5,
            FX = u244
        });
        u244:ScaleTo(3);

        if game.Players.LocalPlayer.Character ~= Char then
            Able({
                On = false,
                FX = u244
            });
        end;

        local u245 = _maid:give(Instance.new("NumberValue"));
        u245.Value = u243:GetScale();
        _maid:giveTask(u245.Changed:Connect(function() -- Line: 1795
            -- upvalues: u243 (copy), u245 (copy)
            u243:ScaleTo((math.clamp(u245.Value, 0.001, (1 / 0))));
        end));
        TweenService:Create(u245, TweenInfo.new(0.2, Enum.EasingStyle.Bounce), {
            Value = 1.2
        }):Play();
        u243.Parent = EFP;
        task.delay(0.2, function() -- Line: 1802
            -- upvalues: u200 (ref), bind (ref), u243 (copy), HumanoidRootPart (ref), Random_new_ret (ref), u244 (copy), dtwait (ref), TweenService (ref), u245 (copy), Debris (ref), Able (ref)
            local v246 = tick();

            while tick() - v246 < 5 do
                local v247;

                if u200 or not (bind and (bind.Parent and not bind:GetAttribute("finished"))) then
                    u200 = true;
                    v247 = true;
                else
                    v247 = false;
                end;

                if v247 then
                    break;
                end;

                u243:PivotTo(HumanoidRootPart.CFrame);
                u243:ScaleTo(Random_new_ret:NextNumber(1, 1.2));
                u244:PivotTo(HumanoidRootPart.CFrame);
                dtwait(0.02);
            end;

            TweenService:Create(u245, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
                Value = 0.01
            }):Play();
            Debris:AddItem(u243, 0.5);
            Able({
                On = false,
                FX = u244
            });
        end);
        (function() -- Line: 1816, Name: og
            -- upvalues: _maid (ref), vfx (ref), u9 (ref), HumanoidRootPart (ref), VFXCoreEmitter (ref), bind (ref), u200 (ref), u206 (ref), EFP (ref), Char (ref), CFrame_Angles_ret (ref), RenderStepped (ref), u198 (ref), FrameMarker (ref), QuickFX (ref), u207 (ref), Random_new_ret (ref), TweenService (ref), TweenInfo_new_ret (ref), Color3_new_ret (ref), HttpService (ref), TweenInfo_new_ret2 (ref), RaycastParams_new_ret (copy), Burn (ref), u10 (ref), SpawnExplo (copy), Color3_fromRGB_ret (ref), dtwait (ref), Debris (ref)
            local u248 = _maid:give(vfx["GammaRayBurst MeshEmitter2"]:Clone());
            local u249 = u9[vfx["GammaRayBurst MeshEmitter2"]];
            u248:PivotTo(HumanoidRootPart.CFrame * u249 * CFrame.new(0, -65, 0));
            local u250 = VFXCoreEmitter.new(u248);
            u250:Play();
            task.delay(0.1, function() -- Line: 1829
                -- upvalues: u250 (copy)
                u250:SetSpeed(0.82);
            end);
            u250:AddFrameEvent(function() -- Line: 1833
                -- upvalues: u248 (copy), u250 (copy)
                u248:Destroy();
                u250:Destroy();
            end, 441);
            local u251 = HumanoidRootPart.CFrame * CFrame.new(0, -63.9896550179, 0);
            local CFrame_identity = CFrame.identity;
            _maid:giveTask(bind:GetAttributeChangedSignal("Shot"):Connect(function() -- Line: 1841
                -- upvalues: HumanoidRootPart (ref), u251 (ref), u249 (copy), CFrame_identity (ref)
                local CFrame2 = HumanoidRootPart.CFrame;
                local _, v252, _ = CFrame2:ToOrientation();
                local CFrame_Angles_ret4 = CFrame.Angles(0, v252, 0);
                local v253 = CFrame.new(u251.Position) * CFrame_Angles_ret4 * u249 * CFrame_identity;
                u251 = CFrame2;
                CFrame_identity = (CFrame.new(u251.Position) * CFrame_Angles_ret4 * u249):Inverse() * v253;
            end));
            local u254 = {};
            task.spawn(function() -- Line: 1852
                -- upvalues: bind (ref), u200 (ref), HumanoidRootPart (ref), u206 (ref), _maid (ref), EFP (ref), Char (ref), CFrame_identity (ref), u250 (copy), u254 (copy), CFrame_Angles_ret (ref), u9 (ref), RenderStepped (ref)
                local v255 = tick();
                local v256 = nil;
                local v257 = nil;
                local v258 = 0.016666666666666666;
                local v259 = nil;

                while tick() - v255 < 5 and bind.Parent do
                    local v260;

                    if u200 or not (bind and (bind.Parent and not bind:GetAttribute("finished"))) then
                        u200 = true;
                        v260 = true;
                    else
                        v260 = false;
                    end;

                    if v260 then
                        break;
                    end;

                    local CFrame2 = HumanoidRootPart.CFrame;
                    local Position = CFrame2.Position;
                    local v261, v262, _ = CFrame2:ToOrientation();
                    local LookVector = CFrame2.LookVector;
                    local v263 = (v257 or LookVector):Dot(LookVector);
                    local math_clamp_ret = math.clamp(v263, -1, 1);
                    local v264 = math.acos(math_clamp_ret) / math.max(v258, 0.001);

                    if v264 < 0.15 then
                        u206 = math.min(u206 + v258 / 0.8, 1);
                    else
                        u206 = math.max(u206 - v258 / 0.6, 0);
                    end;

                    local Attribute = bind:GetAttribute("Shot");

                    if not v259 and Attribute then
                        v259 = tick();
                        u206 = 0;
                        v256 = _maid:give(Instance.new("Part"));
                        v256.Anchored = true;
                        v256.CanCollide = false;
                        v256.CanQuery = false;
                        v256.CanTouch = false;
                        v256.Transparency = 1;
                        v256.Size = Vector3.new(1, 1, 1);
                        v256.CFrame = HumanoidRootPart.CFrame;
                        v256.Parent = EFP;
                        local Sound = Instance.new("Sound");
                        Sound.SoundId = "rbxassetid://104444908855246";
                        Sound.Volume = 0;
                        game:GetService("TweenService"):Create(Sound, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Volume = 3.25
                        }):Play();
                        Sound.RollOffMinDistance = 25;
                        Sound.RollOffMaxDistance = 140;
                        Sound.RollOffMode = Enum.RollOffMode.Inverse;
                        Sound.Parent = v256;
                        Sound:Play();
                        local Sound2 = Instance.new("Sound");
                        Sound2.SoundId = "rbxassetid://83909974396311";
                        Sound2.Volume = 0;
                        game:GetService("TweenService"):Create(Sound2, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Volume = 3
                        }):Play();
                        Sound2.RollOffMinDistance = 25;
                        Sound2.RollOffMaxDistance = 220;
                        Sound2.RollOffMode = Enum.RollOffMode.Inverse;
                        Sound2.Parent = v256;
                        Sound2:Play();

                        if Char ~= game.Players.LocalPlayer.Character then
                            Sound2.RollOffMode = Enum.RollOffMode.LinearSquare;
                            Sound2.RollOffMaxDistance = 600;
                        end;
                    end;

                    bind:SetAttribute("Heavy", u206);
                    bind:SetAttribute("Rate", v264);
                    local v265 = 1;

                    if v259 then
                        local v266 = tick() - v259;

                        if v266 < 0.035 then
                            v265 = 5;
                        elseif v266 < 0.175 then
                            v265 = 1 + 3 * (1 - (v266 - 0.025) / 0.15);
                        end;
                    end;

                    local v267 = v258 * (1 - u206 * 0.7) * v265;
                    local _ = CFrame.new(Position.X, Char.PrimaryPart.Position.Y, Position.Z) * CFrame.Angles(0, v262, 0) * CFrame.Angles(not Attribute and 0 or v261, 0, 0) * CFrame_identity;
                    u250:SetAnchor(u250:GetAnchor():Lerp(HumanoidRootPart:GetPivot(), 1 - 3.84e-6 ^ v267));

                    if v256 then
                        local Anchor = u250:GetAnchor();
                        local v268 = (workspace.CurrentCamera.CFrame.Position - Anchor.Position):Dot(Anchor.LookVector);
                        local math_clamp_ret2 = math.clamp(v268, -1874, 1874);
                        v256.Position = Anchor.Position + Anchor.LookVector * math_clamp_ret2;
                    end;

                    for i = 1, #u254 do
                        local v269 = u254[i];
                        local v270;

                        if v269.Name == "Shoot" then
                            v269:PivotTo(HumanoidRootPart.CFrame * CFrame_Angles_ret);
                            v270 = i;
                        elseif v269.Name == "Explosion" then
                            v269:PivotTo(v269:GetPivot():lerp(HumanoidRootPart.CFrame * v269:GetAttribute("Offset"):Inverse(), 1 - 3.84e-6 ^ v267));
                            v270 = i;
                        else
                            v269:PivotTo(CFrame2 * u9[v269]);
                            v270 = i;
                        end;
                    end;

                    v258 = RenderStepped:Wait();
                    v257 = LookVector;
                end;

                if v256 then
                    game.Debris:AddItem(v256, 0.6);

                    if v256:FindFirstChildOfClass("Sound") then
                        for _, child in pairs(v256:GetChildren()) do
                            if child:IsA("Sound") then
                                game:GetService("TweenService"):Create(child, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Volume = 0
                                }):Play();
                            end;
                        end;
                    end;
                end;
            end);
            u198.modelgroup = u250.Model;
            u248.Parent = EFP;
            u250:SetTime(4.45);

            return FrameMarker.new({
                Framerate = 60
            }):Chain({
                [1] = function() -- Line: 2005
                    -- upvalues: vfx (ref), QuickFX (ref), _maid (ref), HumanoidRootPart (ref), u254 (copy), u207 (ref), Random_new_ret (ref), TweenService (ref), TweenInfo_new_ret (ref), Color3_new_ret (ref), HttpService (ref), TweenInfo_new_ret2 (ref), u200 (ref), bind (ref), u250 (copy), RaycastParams_new_ret (ref), Burn (ref), u10 (ref), EFP (ref), SpawnExplo (ref), Color3_fromRGB_ret (ref), dtwait (ref), Debris (ref)
                    local v271 = QuickFX({
                        FX = vfx.Explosion,
                        Maid = _maid,
                        Anchor = HumanoidRootPart.CFrame
                    });

                    for _, descendant in pairs(v271:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant:SetAttribute("EmitDuration", descendant:GetAttribute("EmitDuration") + 0.65);
                        end;
                    end;

                    shared.vfx.emit(v271);
                    u254[#u254 + 1] = v271;
                    u207 = true;
                    task.delay(3.25, function() -- Line: 2026
                        -- upvalues: u207 (ref)
                        u207 = false;
                    end);
                    task.spawn(function() -- Line: 2030
                        -- upvalues: Random_new_ret (ref), TweenService (ref), TweenInfo_new_ret (ref), Color3_new_ret (ref), HttpService (ref), TweenInfo_new_ret2 (ref), u200 (ref), bind (ref), u207 (ref), u250 (ref), RaycastParams_new_ret (ref), Burn (ref), u10 (ref), EFP (ref), SpawnExplo (ref), Color3_fromRGB_ret (ref), dtwait (ref), Debris (ref)
                        local v272 = tick();
                        local v273 = tick();
                        local u274 = {};
                        local v275 = nil;
                        local u276 = nil;
                        local u277 = nil;
                        local v278 = 0;
                        local v279 = 0;
                        local v280 = Random_new_ret:NextNumber(0.015, 0.03);

                        local function boom(p281) -- Line: 2042
                            -- upvalues: u277 (ref)
                            u277 = tick();

                            if p281 then
                            end;
                        end;

                        local function fade(u282) -- Line: 2056
                            -- upvalues: u274 (copy), TweenService (ref), TweenInfo_new_ret (ref), Color3_new_ret (ref), HttpService (ref), TweenInfo_new_ret2 (ref)
                            local u283 = u274[u282];

                            if u283 and not u283.Fading then
                                TweenService:Create(u282.PrimaryPart.Decal, TweenInfo_new_ret, {
                                    Color3 = Color3_new_ret
                                }):Play();
                                u283.Pending = true;
                                task.delay(2, function() -- Line: 2062
                                    -- upvalues: u283 (copy), HttpService (ref), TweenService (ref), u282 (copy), TweenInfo_new_ret2 (ref), u274 (ref)
                                    if u283.Pending == true and not u283.Fading then
                                        local v284 = HttpService:GenerateGUID();
                                        u283.Fading = v284;
                                        TweenService:Create(u282.PrimaryPart.Decal, TweenInfo_new_ret2, {
                                            Transparency = 1
                                        }):Play();
                                        task.wait(4);

                                        if u274[u282] and u283.Fading == v284 then
                                            u282:Destroy();
                                        end;
                                    end;
                                end);
                            end;
                        end;

                        task.wait(0.085);
                        local v285;

                        if u200 or not (bind and (bind.Parent and not bind:GetAttribute("finished"))) then
                            u200 = true;
                            v285 = true;
                        else
                            v285 = false;
                        end;

                        if v285 then
                            return;
                        end;

                        while tick() - v273 < 5 and u207 do
                            local Anchor = u250:GetAnchor();
                            local v286 = game.Workspace:Raycast(Anchor.Position, Anchor.LookVector * 550, RaycastParams_new_ret);

                            if v286 and shared.OnScreen(Anchor.Position) then
                                local Position = v286.Position;
                                local v287;

                                if v275 then
                                    v287 = v275 - Position;
                                else
                                    v287 = v275;
                                end;

                                if v287 then
                                    v287 = v287:Dot(v287);
                                end;

                                if v275 and v287 < 400 then
                                    if u276 then
                                        local v288 = u276:GetScale() + 0.035;
                                        u276:ScaleTo((math.clamp(v288, 1, 3.5)));
                                        u276.PrimaryPart.Decal.Color3 = Color3_fromRGB_ret;
                                        local Pivot = u276:GetPivot();
                                        local CFrame_Angles = CFrame.Angles;
                                        local v289 = Random_new_ret:NextNumber(-4, 4);
                                        u276:PivotTo(Pivot * CFrame_Angles(0, math.rad(v289), 0));
                                    end;
                                else
                                    if v275 and v287 >= 1600 then
                                        u277 = tick();
                                    end;

                                    local Normal = v286.Normal;
                                    u276 = Burn:Clone();
                                    u276:PivotTo(CFrame.new(Position, Position + Normal) * u10 * CFrame.Angles(0, Random_new_ret:NextNumber(-4, 4), 0));
                                    u276:ScaleTo(Random_new_ret:NextNumber(1.5, 2));
                                    u276.Parent = EFP;
                                    u274[u276] = {
                                        Time = tick()
                                    };
                                    v278 = v278 + 1;

                                    if tick() - v272 <= 0.0365 and tick() - v272 >= 0.055 then
                                        SpawnExplo(CFrame.new(Position, Position + Normal), 1, 0, false, true);
                                    end;

                                    local Y = Normal.Y;

                                    if Y == 1 or Y == 0 then
                                        v275 = Position;
                                    else
                                        u276.PrimaryPart.Decal.Transparency = 1;
                                        v275 = Position;
                                    end;
                                end;

                                if tick() - v273 < 0.3 and v280 <= tick() - v279 then
                                    v279 = tick();
                                    v280 = Random_new_ret:NextNumber(0.03, 0.05);
                                    local Normal = v286.Normal;
                                    local v290 = Position + Normal * 3;

                                    if Normal.Y > 0.5 then
                                        v290 = v290 - Vector3.new(0, 2, 0);
                                    end;

                                    local v291 = CFrame.new(v290, v290 + Normal) * CFrame.Angles(-1.5707963267948966, 0, 0);
                                    local v292 = Random_new_ret:NextNumber(1.2, 3.9) / Random_new_ret:NextNumber(1.05, 1.55) / 1.05 / 1.15;
                                    SpawnExplo(v291, math.min(v292, 4.3), 0, false);
                                end;

                                if not u277 or tick() - u277 > 0.3 then
                                    u277 = tick();
                                end;

                                local v293;

                                if u276 then
                                    local v294 = u276:GetScale() + 0.035;
                                    v293 = math.clamp(v294, 1, 3.5);
                                else
                                    v293 = u276;
                                end;

                                for i, v in pairs(u274) do
                                    local v295 = Position - i:GetPivot().Position;

                                    if v295:Dot(v295) <= 900 then
                                        v.Pending = nil;
                                        v.Fading = nil;
                                        v.Time = tick();
                                        i:ScaleTo(v293);
                                        i.PrimaryPart.Decal.Color3 = Color3_fromRGB_ret;
                                        local Pivot = i:GetPivot();
                                        local CFrame_Angles = CFrame.Angles;
                                        local v296 = Random_new_ret:NextNumber(-4, 4);
                                        i:PivotTo(Pivot * CFrame_Angles(0, math.rad(v296), 0));
                                    elseif not v.Pending then
                                        fade(i);
                                    end;
                                end;
                            else
                                for i in pairs(u274) do
                                    fade(i);
                                end;
                            end;

                            dtwait(0.03);
                        end;

                        for i in pairs(u274) do
                            fade(i);
                        end;

                        if u276 then
                            u277 = tick();
                            local Decal = u276.PrimaryPart.Decal;
                            TweenService:Create(Decal, TweenInfo_new_ret, {
                                Color3 = Color3_new_ret
                            }):Play();
                            task.delay(2, function() -- Line: 2166
                                -- upvalues: TweenService (ref), Decal (copy), TweenInfo_new_ret2 (ref), Debris (ref), u276 (copy)
                                TweenService:Create(Decal, TweenInfo_new_ret2, {
                                    Transparency = 1
                                }):Play();
                                Debris:AddItem(u276, 4);
                            end);
                        end;
                    end);
                end,

                [4] = function() -- Line: 2174
                end
            });
        end)();
    end);
    task.wait(10);

    if not u199 then
        u199 = true;
        _maid:doCleaning();
    end;
end;

return v1;