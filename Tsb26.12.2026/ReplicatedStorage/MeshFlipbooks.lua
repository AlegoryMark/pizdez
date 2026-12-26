-- ModuleScript: MeshFlipbooks
-- Path: ReplicatedStorage/MeshFlipbooks

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Thrown = game.Workspace.Thrown;
local RunService = game:GetService("RunService");
local u1 = {};

function u1.new(p2: boolean) -- Line: 13
    -- upvalues: u1 (copy)
    local v3 = setmetatable({}, u1);
    local v4;

    if p2 then
        v4 = nil;
    else
        v4 = tick() or nil;
    end;

    v3.start = v4;
    v3.freezeStart = nil;
    v3.freezeTimeSubtract = 0;

    return v3;
end;

function u1.GetTimePassed(p5: number) -- Line: 22
    return tick() - p5;
end;

function u1.Reset(p6) -- Line: 27
    p6.start = tick();
    p6.freezeStart = nil;
    p6.freezeTimeSubtract = 0;
end;

function u1.UpdateFreezeTimeSub(p7) -- Line: 34
    -- upvalues: u1 (copy)
    local freezeStart = p7.freezeStart;

    if not freezeStart then
        return false;
    end;

    p7.freezeTimeSubtract = p7.freezeTimeSubtract + u1.GetTimePassed(freezeStart);
    p7.freezeStart = tick();

    return true;
end;

function u1.Freeze(p8) -- Line: 45
    if p8:UpdateFreezeTimeSub() then
        return;
    end;

    p8.freezeStart = tick();
end;

function u1.Unfreeze(p9) -- Line: 54
    p9:UpdateFreezeTimeSub();
    p9.freezeStart = nil;
end;

function u1.HasPassedTime(p10, p11, p12) -- Line: 60
    if p10.start and p11 > p10() then
        return false;
    end;

    if not p12 then
        p10:Reset();
    end;

    return true;
end;

function u1.GetStopwatchTime(p13) -- Line: 72
    -- upvalues: u1 (copy)
    local v14 = tick();
    p13.start = p13.start or v14;
    p13:UpdateFreezeTimeSub();

    return u1.GetTimePassed(p13.start) - p13.freezeTimeSubtract;
end;

function u1.GetAlpha(p15: table, p16: number, p17: any, p18: number?) -- Line: 81
    local v19 = (p15() + (p18 or 0)) / p16;

    if p17 then
        return v19;
    end;

    return math.clamp(v19, 0, 1);
end;

function u1.newTimer(p20: number, p21: any, p22: number?) -- Line: 90
    -- upvalues: u1 (copy), RunService (copy)
    local v23 = u1.new();
    local v24 = u1.new();
    local v25 = p22 or 0;

    while not (v23:HasPassedTime(p20 + v25, true) or p21(v23:GetAlpha(p20, nil, v25), v23(), v24())) do
        v24:Reset();
        RunService.Heartbeat:Wait();
    end;
end;

u1.__index = u1;

function u1.__call(p26) -- Line: 106
    return p26:GetStopwatchTime();
end;

local u29 = {
    Random = function(p27: number, p28: number) -- Line: 114, Name: Random
        return Random.new():NextNumber(p27 or 0.8, p28 or 1.2);
    end,

    RandomReverseMutlipler = function() -- Line: 119, Name: RandomReverseMutlipler
        return math.random(0, 1) == 1 and 1 or -1;
    end
};

function u29.RandomRotation() -- Line: 124
    -- upvalues: u29 (copy)
    return u29.Random(-6.283185307179586, 6.283185307179586);
end;

function u29.Round(p30, p31) -- Line: 129
    local v32 = p31 or 0;
    local v33 = math.round(p30 * 10 ^ v32) * 10 ^ (-v32);

    return tonumber(string.format("%." .. v32 .. "f", v33));
end;

function u29.NumberToVector3(p34) -- Line: 137
    return Vector3.new(p34, p34, p34);
end;

function u29.ScaleValue(u35, u36, u37) -- Line: 141
    local v38 = {};

    local function multiplyScaleValue(p39) -- Line: 144
        -- upvalues: u37 (copy), u35 (copy)
        return u37 * p39 / u35;
    end;

    function v38.NumberSequence() -- Line: 147
        -- upvalues: u36 (copy), u37 (copy), u35 (copy)
        local v40 = {};

        for i, v in pairs(u36.Keypoints) do
            v40[i] = NumberSequenceKeypoint.new(v.Time, u37 * v.Value / u35, u37 * v.Envelope / u35);
        end;

        return NumberSequence.new(v40);
    end;

    function v38.NumberRange() -- Line: 155
        -- upvalues: u36 (copy), u37 (copy), u35 (copy)
        return NumberRange.new(u37 * u36.Min / u35, u37 * u36.Max / u35);
    end;

    function v38.Default() -- Line: 162
        -- upvalues: u36 (copy), u37 (copy), u35 (copy)
        return u37 * u36 / u35;
    end;

    return (v38[typeof(u36)] or v38.Default)();
end;

function u29.GetRootScaleValues(p41) -- Line: 169
    return (Vector3.new(2, 2, 1)).Magnitude, p41.Magnitude;
end;

function u29.GetLargestAxis(u42: vector) -- Line: 173
    local u43 = {
        name = "X",
        size = u42.X
    };

    local function checkLargest(p44: string) -- Line: 175
        -- upvalues: u42 (copy), u43 (copy)
        local v45 = u42[p44];

        if u43.size <= v45 then
            u43.size = v45;
            u43.name = p44;
        end;
    end;

    local Y = u42.Y;

    if u43.size <= Y then
        u43.size = Y;
        u43.name = "Y";
    end;

    local Z = u42.Z;

    if u43.size <= Z then
        u43.size = Z;
        u43.name = "Z";
    end;

    return u43.size, u43.name;
end;

function u29.SineBetween(p46: number, p47: number, p48: number, p49: number, p50: number) -- Line: 187
    return ((p47 - p48) * math.sin(p46 * p49 + p50) + p47 + p48) / 2;
end;

local u51 = {};
u51.__index = u51;

function u51.new(p52: userdata, p53: string?) -- Line: 202
    -- upvalues: u51 (copy)
    local v54 = setmetatable({}, u51);
    v54.ImageObject = p52;
    v54.TextureParamName = p53 or "Texture";

    return v54;
end;

function u51.Play(u55: table, u56: table, u57: number, u58: any, u59: boolean?) -- Line: 220
    -- upvalues: u1 (copy), u51 (copy)
    local u60 = u1.new();

    local function setNewTexture() -- Line: 223
        -- upvalues: u60 (copy), u57 (copy), u58 (copy), u55 (copy), u51 (ref), u56 (copy)
        local v61 = u60() / u57;

        if u58 then
            v61 = u58(v61);
        end;

        u55.ImageObject[u55.TextureParamName] = u51.GetTextureFromAlpha(u56, v61);
    end;

    task.spawn(function() -- Line: 231
        -- upvalues: u60 (copy), u57 (copy), u55 (copy), u58 (copy), u51 (ref), u56 (copy), u59 (copy)
        while not u60:HasPassedTime(u57) do
            local v62 = false;

            if not game:GetService("RunService"):IsServer() and (shared.cull and shared.cull.work) then
                local v63 = u55.ImageObject and u55.ImageObject.Parent;
                local v64 = v63 and v63:IsA("BasePart") and v63.Position;
                v62 = v64 and not shared.cull.work(v64) and true or v62;
            end;

            if not v62 then
                local v65 = u60() / u57;

                if u58 then
                    v65 = u58(v65);
                end;

                u55.ImageObject[u55.TextureParamName] = u51.GetTextureFromAlpha(u56, v65);
            end;

            task.wait();
        end;

        if u59 then
            u55:Delete();
        end;
    end);
end;

function u51.Delete(p66) -- Line: 255
    for i, _ in p66 do
        p66[i] = nil;
    end;
end;

function u51.GetTextureFromAlpha(p67: table, p68: number) -- Line: 267
    local v69 = #p67;
    local math_round_ret = math.round(p68 * v69);

    return p67[math.clamp(math_round_ret, 1, v69)];
end;

function u51.SetTextureFromAlpha(p70, p71, p72) -- Line: 280
    -- upvalues: u51 (copy)
    p70.ImageObject[p70.TextureParamName] = u51.GetTextureFromAlpha(p71, p72);
end;

local u73 = {
    Wind0 = { "rbxassetid://11461678568", "rbxassetid://11461678488", "rbxassetid://11461678409", "rbxassetid://11461678313", "rbxassetid://11461678244", "rbxassetid://11461675803", "rbxassetid://11461675738", "rbxassetid://11461675605", "rbxassetid://11461675546", "rbxassetid://11461675422", "rbxassetid://11461675356" },
    Wind1 = { "rbxassetid://12709087413", "rbxassetid://12709089414", "rbxassetid://12709091338", "rbxassetid://12709052082", "rbxassetid://12709051925", "rbxassetid://12709051840", "rbxassetid://12709046645", "rbxassetid://12709046514", "rbxassetid://12709046410", "rbxassetid://12709046344", "rbxassetid://12709046207", "rbxassetid://12709046012", "rbxassetid://12709041406", "rbxassetid://12709041294", "rbxassetid://12709041173", "rbxassetid://12709041095", "rbxassetid://12709040977", "rbxassetid://12709040841", "rbxassetid://12709035460", "rbxassetid://12709035361", "rbxassetid://12709035226", "rbxassetid://12709035099", "rbxassetid://12709034940", "rbxassetid://12709034804", "rbxassetid://12709029886", "rbxassetid://12709029739", "rbxassetid://12709029558", "rbxassetid://12709029448", "rbxassetid://12709029377", "rbxassetid://12709029200" },
    Wind2 = { "rbxassetid://13470338298", "rbxassetid://13470338205", "rbxassetid://13470338069", "rbxassetid://13470337936", "rbxassetid://13470337799", "rbxassetid://13470337705", "rbxassetid://13470337605", "rbxassetid://13470337504", "rbxassetid://13470337307", "rbxassetid://13470337065", "rbxassetid://13470336871", "rbxassetid://13470336729", "rbxassetid://13470336566", "rbxassetid://13470336437", "rbxassetid://13470336294", "rbxassetid://13470336113", "rbxassetid://13470336008", "rbxassetid://13470335851", "rbxassetid://13470335752", "rbxassetid://13470335638" },
    Wind3 = { "rbxassetid://15583581350", "rbxassetid://15583581268", "rbxassetid://15583581163", "rbxassetid://15583581073", "rbxassetid://15583580947", "rbxassetid://15583580830", "rbxassetid://15583580724", "rbxassetid://15583580608", "rbxassetid://15583580488", "rbxassetid://15583580288", "rbxassetid://15583580138", "rbxassetid://15583580039", "rbxassetid://15583579925", "rbxassetid://15583579776", "rbxassetid://15583579583", "rbxassetid://15583579386", "rbxassetid://15583579213", "rbxassetid://15583579007", "rbxassetid://15583578841", "rbxassetid://15583578616", "rbxassetid://15583578452", "rbxassetid://15583578183" },
    DiceyWind0 = { "rbxassetid://13769737333", "rbxassetid://13769737186", "rbxassetid://13769737005", "rbxassetid://13769736812", "rbxassetid://13769759577", "rbxassetid://13769736174", "rbxassetid://13769735915", "rbxassetid://13769735699", "rbxassetid://13769735432", "rbxassetid://13769735245", "rbxassetid://13769734982" },
    Slash0 = { "rbxassetid://13204898262", "rbxassetid://13204897736", "rbxassetid://13204897313", "rbxassetid://13204896833", "rbxassetid://13204896227", "rbxassetid://13204895744", "rbxassetid://13204895210", "rbxassetid://13204894750", "rbxassetid://13204894286", "rbxassetid://13204893811", "rbxassetid://13204893290", "rbxassetid://13204892795", "rbxassetid://13204892226", "rbxassetid://13204891702", "rbxassetid://13204891035", "rbxassetid://13204890584", "rbxassetid://13204890049", "rbxassetid://13204889468", "rbxassetid://13204888992" },
    SlashWind0 = { "rbxassetid://14127444698", "rbxassetid://14127393320", "rbxassetid://14127393204", "rbxassetid://14127393113", "rbxassetid://14127392987", "rbxassetid://14127392831", "rbxassetid://14127392695", "rbxassetid://14127392572", "rbxassetid://14127392433", "rbxassetid://14127392308", "rbxassetid://14127448226", "rbxassetid://14127392018", "rbxassetid://14127391892" },
    UpLines0 = { "rbxassetid://14334428426", "rbxassetid://14334428426", "rbxassetid://14334428243", "rbxassetid://14334428107", "rbxassetid://14334427908", "rbxassetid://14334427593", "rbxassetid://14334427593", "rbxassetid://14334427409", "rbxassetid://14334427313", "rbxassetid://14334427189", "rbxassetid://14334427002", "rbxassetid://14334427002", "rbxassetid://14334426739", "rbxassetid://14334426626" },
    UpLines1 = { "rbxassetid://16349253150", "rbxassetid://16349253003", "rbxassetid://16349252865", "rbxassetid://16349252630", "rbxassetid://16349252435", "rbxassetid://16349252319", "rbxassetid://16349252232", "rbxassetid://16349252127", "rbxassetid://16349251934", "rbxassetid://16349251721", "rbxassetid://16349251510", "rbxassetid://16349251398", "rbxassetid://16349251243", "rbxassetid://16349251093", "rbxassetid://16349250958" },
    DotDissolve = {
        "rbxassetid://15494257040",
        "rbxassetid://15494256947",
        "rbxassetid://15494256825",
        "rbxassetid://15494254516",
        "rbxassetid://15494254445",
        "rbxassetid://15494254370",
        "rbxassetid://15494254273",
        "rbxassetid://15494254222",
        "rbxassetid://15494254167",
        "rbxassetid://15494254118",
        "rbxassetid://15494254073",
        "rbxassetid://15494254030",
        "rbxassetid://15494253978",
        "rbxassetid://15494253921",
        "rbxassetid://15494253857",
        "rbxassetid://15494253812",
        "rbxassetid://15494253754",
        "rbxassetid://15494253685",
        "rbxassetid://15494253626",
        "rbxassetid://15494253569",
        "rbxassetid://15494253511",
        "rbxassetid://15494253430",
        "rbxassetid://15494253331",
        "rbxassetid://15494253331",
        "rbxassetid://15494253227",
        "rbxassetid://15494285181",
        "rbxassetid://15494289522",
        "rbxassetid://15494253021",
        "rbxassetid://15494252936"
    },
    SphereWind0 = { "rbxassetid://15117059121", "rbxassetid://15117060921", "rbxassetid://15117061899", "rbxassetid://15117062959", "rbxassetid://15117062959", "rbxassetid://15117065207", "rbxassetid://15117066547", "rbxassetid://15117067537" }
};
u73.__index = u73;

function u73.new(p74: string, p75: table, p76: userdata, p77, p78: vector, p79) -- Line: 512
    -- upvalues: u73 (copy), u51 (copy), Thrown (copy)
    local u80 = setmetatable({}, u73);
    local v81 = p79 or Color3.fromRGB(330, 510, 498);
    local u82 = game.ReplicatedStorage.Resources.Claw.FlipbookMeshes[p74]:Clone();
    local Mesh = u82.Mesh;
    local Decal = u82.Decal;
    local CFrameValue = Instance.new("CFrameValue");

    local function updateCF() -- Line: 521
        -- upvalues: u80 (copy), CFrameValue (copy), u82 (copy)
        local WeldPart = u80.WeldPart;
        local Value = CFrameValue.Value;

        if WeldPart then
            Value = WeldPart.CFrame:ToWorldSpace(Value);
        end;

        u82.CFrame = Value;
    end;

    local v83;

    if p76 then
        v83 = p76.Changed:Connect(function(p84) -- Line: 528
            -- upvalues: u80 (copy), CFrameValue (copy), u82 (copy)
            if p84 ~= "CFrame" then
                return;
            end;

            local WeldPart = u80.WeldPart;
            local Value = CFrameValue.Value;

            if WeldPart then
                Value = WeldPart.CFrame:ToWorldSpace(Value);
            end;

            u82.CFrame = Value;
        end);
    else
        v83 = p76;
    end;

    CFrameValue.Changed:Connect(updateCF);
    local v85 = u51.new(Decal);
    u80.Part = u82;
    u80.Mesh = Mesh;
    u80.Decal = Decal;
    u80.Flipbook = v85;
    u80.Textures = p75;
    u80.CFValue = CFrameValue;
    u80.WeldPart = p76;

    if p76 then
        p76 = p76.CFrame;
    end;

    u80.WeldPartStartCF = p76;
    u80.WeldUpdate = v83;
    Mesh.Scale = p78 or Vector3.new(0.5, 0, 0);
    Decal.Color3 = v81;
    CFrameValue.Value = u80:ConvertCFrame(p77);
    u82.Parent = Thrown;
    u80:SetTextureFromAlpha(0);

    return u80;
end;

function u73.Tween(p86: table, p87: string, p88: userdata, p89: table, p90: boolean) -- Line: 557
    -- upvalues: TweenService (copy)
    local v91 = TweenService:Create(p86[p87], p88, p89);

    if not p90 then
        v91:Play();
    end;

    return v91;
end;

function u73.TweenDecal(p92: table, p93: userdata, p94: table, p95: boolean) -- Line: 565
    return p92:Tween("Decal", p93, p94, p95);
end;

function u73.TweenPart(p96: table, p97: userdata, p98: table, p99: boolean) -- Line: 569
    return p96:Tween("Part", p97, p98, p99);
end;

function u73.TweenMesh(p100: table, p101: userdata, p102: table, p103: boolean) -- Line: 573
    return p100:Tween("Mesh", p101, p102, p103);
end;

function u73.TweenTransparency(p104: table, p105: number, p106: userdata, p107: boolean) -- Line: 577
    return p104:TweenDecal(p106, {
        Transparency = p105
    }, p107);
end;

function u73.TweenCFrame(p108: table, p109, p110: userdata, p111: boolean) -- Line: 581
    return p108:Tween("CFValue", p110, {
        Value = p108:ConvertCFrame(p109)
    }, p111);
end;

function u73.SetTransparency(p112: table, p113: number) -- Line: 586
    p112.Decal.Transparency = p113;
end;

function u73.SetCFrame(p114: table, p115) -- Line: 590
    local v116 = p114:ConvertCFrame(p115);
    p114.CFValue.Value = v116;
end;

function u73.ConvertCFrame(p117: table, p118) -- Line: 595
    if p117.WeldPart then
        return p117.WeldPartStartCF:ToObjectSpace(p118);
    end;

    return p118;
end;

function u73.TweenSize(p119: table, p120: vector, p121: userdata, p122: boolean) -- Line: 606
    return p119:TweenMesh(p121, {
        Scale = p120
    }, p122);
end;

function u73.Play(u123: table, p124: number, p125: any, p126: boolean, p127: table?) -- Line: 610
    u123.WeldPartStartCF = u123.WeldPart and u123.WeldPart.CFrame;
    u123.Flipbook:Play(u123.Textures or p127, p124, p125, true);

    if not p126 then
        task.delay(p124, function() -- Line: 614
            -- upvalues: u123 (copy)
            u123:Destroy();
        end);
    end;
end;

function u73.SetTextureFromAlpha(p128, p129) -- Line: 620
    p128.Flipbook:SetTextureFromAlpha(p128.Textures, p129);
end;

function u73.Destroy(p130) -- Line: 624
    p130.CFValue:Destroy();
    p130.Part:Destroy();

    if p130.WeldUpdate then
        p130.WeldUpdate:Disconnect();
    end;

    for i, _ in p130 do
        p130[i] = nil;
    end;
end;

function u73.LoadSphereFlipbook(...) -- Line: 636
    -- upvalues: u73 (copy)
    return u73.LoadFlipbook("Sphere", ...);
end;

function u73.CreateWind0Flipbook(...) -- Line: 640
    -- upvalues: u73 (copy)
    return u73.new("Cone", u73.Wind0, ...);
end;

function u73.CreateWind1Flipbook(...) -- Line: 644
    -- upvalues: u73 (copy)
    return u73.new("Sphere", u73.Wind1, ...);
end;

function u73.CreateWind2Flipbook(...) -- Line: 648
    -- upvalues: u73 (copy)
    return u73.new("Sphere", u73.Wind2, ...);
end;

function u73.CreateWind3Flipbook(...) -- Line: 652
    -- upvalues: u73 (copy)
    return u73.new("Sphere", u73.Wind3, ...);
end;

function u73.CreateDiceyWindFlipbook(...) -- Line: 657
    -- upvalues: u73 (copy)
    return u73.new("Sphere", u73.DiceyWind0, ...);
end;

function u73.CreateSlashWind0Flippbok(...) -- Line: 661
    -- upvalues: u73 (copy)
    return u73.new("Sphere", u73.SlashWind0, ...);
end;

function u73.CreateAnimatedWind(p131, p132: vector, p133: number, p134: number, p135: number, p136: any, p137: number?) -- Line: 665
    -- upvalues: u29 (copy), u73 (copy)
    local v138 = p131 * CFrame.Angles(0, u29.RandomRotation(), 0) * CFrame.new(0, p133, 0);
    local v139 = (p136 or u73.CreateWind2Flipbook)(nil, v138, Vector3.new(0, p132.Y, 0), Color3.new(1, 1, 1));
    v139:Play(p135);
    v139:TweenSize(p132, TweenInfo.new(p135, Enum.EasingStyle.Cubic));
    v139:SetTransparency(p137 or 0.95);
    v139:TweenCFrame(v138 * CFrame.Angles(0, 1.5707963267948966 * u29.RandomReverseMutlipler(), 0) * CFrame.new(0, p134, 0), TweenInfo.new(p135));

    return v139;
end;

return u73;