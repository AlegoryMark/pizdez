-- ModuleScript: Vegetable
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Vegetable

-- Decompiled with Potassium's decompiler.

local v1 = {};
local FrameEvents = require(script:WaitForChild("FrameEvents"));
local u2 = {
    "rbxassetid://109864734911977",
    "rbxassetid://124727084384458",
    "rbxassetid://89816406381822",
    "rbxassetid://74395996158931",
    "rbxassetid://115702968828899",
    "rbxassetid://127146903568307",
    "rbxassetid://119919524242824",
    "rbxassetid://73690770726283",
    "rbxassetid://78974993585214",
    "rbxassetid://126938410083101",
    "rbxassetid://110566680648524",
    "rbxassetid://125244650114181",
    "rbxassetid://80184096084026",
    "rbxassetid://110482133640628",
    "rbxassetid://135298667765528",
    "rbxassetid://121200758580460",
    "rbxassetid://97905557359930",
    "rbxassetid://128956078489253",
    "rbxassetid://117290263381911",
    "rbxassetid://130247408401328",
    "rbxassetid://133546280141794",
    "rbxassetid://94663664993051",
    "rbxassetid://83848809972667",
    "rbxassetid://105094006404030",
    "rbxassetid://88282692477101",
    "rbxassetid://74796221604925",
    "rbxassetid://83993539991638",
    "rbxassetid://139775866167445",
    "rbxassetid://99111943881456",
    "rbxassetid://120773267927323",
    "rbxassetid://84184357093707",
    "rbxassetid://74925112216778",
    "rbxassetid://76636153984904",
    "rbxassetid://131820344423838",
    "rbxassetid://135961035340134",
    "rbxassetid://71480139578911",
    "rbxassetid://112916078391254",
    "rbxassetid://128779309229180",
    "rbxassetid://121123277261456",
    "rbxassetid://96659090387017",
    "rbxassetid://96799653787301",
    "rbxassetid://87246942777140",
    "rbxassetid://137735532081175",
    "rbxassetid://115452438476656",
    "rbxassetid://95093812873647",
    "rbxassetid://118601976248145",
    "rbxassetid://71085568705005",
    "rbxassetid://136647790294058",
    "rbxassetid://119637689320918",
    "rbxassetid://137674478896606",
    "rbxassetid://82026318328941",
    "rbxassetid://94695694283974",
    "rbxassetid://86746377593441",
    "rbxassetid://70402594215399",
    "rbxassetid://107860650193011",
    "rbxassetid://76277324646757",
    "rbxassetid://96683995042790",
    "rbxassetid://78264906361451",
    "rbxassetid://82879156315310",
    "rbxassetid://130560628725204",
    "rbxassetid://103575104844608",
    "rbxassetid://90746327536985",
    "rbxassetid://121656538288308",
    "rbxassetid://83033212760754"
};
local u3 = {
    "rbxassetid://136976081943686",
    "rbxassetid://79750611285099",
    "rbxassetid://94007844178765",
    "rbxassetid://82818775308252",
    "rbxassetid://113328188333004",
    "rbxassetid://102632723592422",
    "rbxassetid://121592073667163",
    "rbxassetid://102059349765447",
    "rbxassetid://89604972819422",
    "rbxassetid://110073167072996",
    "rbxassetid://118501133525500",
    "rbxassetid://108646782835627",
    "rbxassetid://127773363097561",
    "rbxassetid://76215132941403",
    "rbxassetid://72380474894107",
    "rbxassetid://105611645096990",
    "rbxassetid://128283441075409",
    "rbxassetid://72155868658581",
    "rbxassetid://93370482039398",
    "rbxassetid://86122904141101",
    "rbxassetid://106480433983068",
    "rbxassetid://111625460373734",
    "rbxassetid://131428438573438",
    "rbxassetid://93696813018838",
    "rbxassetid://98190234959738",
    "rbxassetid://111162522097140",
    "rbxassetid://72940021357242",
    "rbxassetid://83935778339215",
    "rbxassetid://116331589905536",
    "rbxassetid://71988553650126",
    "rbxassetid://126027177634617",
    "rbxassetid://133398215094561",
    "rbxassetid://110583613778466",
    "rbxassetid://101142119538794",
    "rbxassetid://114372833851336",
    "rbxassetid://99584924141546",
    "rbxassetid://98560637345223",
    "rbxassetid://104896899784429",
    "rbxassetid://70562873191209",
    "rbxassetid://78467256303805",
    "rbxassetid://74719095910261",
    "rbxassetid://130808770971995",
    "rbxassetid://119427936764620",
    "rbxassetid://122703211768877",
    "rbxassetid://127590737119330",
    "rbxassetid://119930135574772",
    "rbxassetid://73345049597133",
    "rbxassetid://107842084973512",
    "rbxassetid://101340346081957",
    "rbxassetid://139277056466942",
    "rbxassetid://82144467650864",
    "rbxassetid://71653869869027",
    "rbxassetid://79294524716821",
    "rbxassetid://85086868344688",
    "rbxassetid://90196266831837",
    "rbxassetid://128106546385734",
    "rbxassetid://104460516028973",
    "rbxassetid://101850555405765",
    "rbxassetid://86279769339930",
    "rbxassetid://75672300742157",
    "rbxassetid://72131060141548",
    "rbxassetid://105983241063125",
    "rbxassetid://132075887004080",
    "rbxassetid://89890277378896"
};
local u4 = {
    "rbxassetid://137845122945295",
    "rbxassetid://96827562782119",
    "rbxassetid://110273357275148",
    "rbxassetid://117952210620055",
    "rbxassetid://133850809434525",
    "rbxassetid://100453312408700",
    "rbxassetid://139924139994253",
    "rbxassetid://109703529128596",
    "rbxassetid://85973813750614",
    "rbxassetid://121397508670901",
    "rbxassetid://135408882875459",
    "rbxassetid://83319944835657",
    "rbxassetid://112830884197840",
    "rbxassetid://122188365536732",
    "rbxassetid://124771277655038",
    "rbxassetid://111151859201461",
    "rbxassetid://102236759932200",
    "rbxassetid://77691707331867",
    "rbxassetid://81359459231116",
    "rbxassetid://114827856703921",
    "rbxassetid://126084717603304",
    "rbxassetid://123746967118576",
    "rbxassetid://90892767454009",
    "rbxassetid://73669078829927",
    "rbxassetid://133791745031378",
    "rbxassetid://92193421236279",
    "rbxassetid://97791125612968",
    "rbxassetid://89980220988727",
    "rbxassetid://85661042686116",
    "rbxassetid://82686748401047",
    "rbxassetid://98236408579057",
    "rbxassetid://127957671090758",
    "rbxassetid://137608199099935",
    "rbxassetid://115577834873712",
    "rbxassetid://81083992996682",
    "rbxassetid://103573389445868",
    "rbxassetid://129545907748715",
    "rbxassetid://125739963260726",
    "rbxassetid://86316807088303",
    "rbxassetid://116142475949735",
    "rbxassetid://138058356902750",
    "rbxassetid://95015301309035",
    "rbxassetid://108136106965912",
    "rbxassetid://88116208059050",
    "rbxassetid://106836482150936",
    "rbxassetid://139381365742542",
    "rbxassetid://115353486155504",
    "rbxassetid://115666342917452",
    "rbxassetid://71441344004402",
    "rbxassetid://111136000691156",
    "rbxassetid://117205121552087",
    "rbxassetid://110027743359769",
    "rbxassetid://131051054072510",
    "rbxassetid://87781047801530",
    "rbxassetid://107069331898888",
    "rbxassetid://72049761543518",
    "rbxassetid://128442812958355",
    "rbxassetid://134960662028068",
    "rbxassetid://91745861280969",
    "rbxassetid://136185406239198",
    "rbxassetid://119149628705700",
    "rbxassetid://124740405230928",
    "rbxassetid://130871756727799",
    "rbxassetid://77369050579986"
};
local u5 = {
    {
        part = "lmloop",
        child = "Decal",
        duration = 1,
        ids = u3
    },
    {
        part = "backgroundloop",
        child = "Overlay",
        duration = 1,
        ids = u4
    },
    {
        part = "Explosionloop",
        child = "Overlay",
        duration = 1,
        ids = u2
    },
    {
        part = "Explosionloop1",
        child = "Overlay",
        duration = 1,
        ids = u2
    }
};
local u6 = false;

local function preload_flipbook_textures() -- Line: 39
    -- upvalues: u6 (ref), u2 (copy), u3 (copy), u4 (copy)
    if u6 then
        return;
    end;

    u6 = true;
    task.spawn(function() -- Line: 42
        -- upvalues: u2 (ref), u3 (ref), u4 (ref)
        local ContentProvider = game:GetService("ContentProvider");
        local u7 = {};

        local function addList(p8: table) -- Line: 45
            -- upvalues: u7 (copy)
            for _, v in ipairs(p8) do
                local Decal = Instance.new("Decal");
                Decal.Texture = v;
                table.insert(u7, Decal);
            end;
        end;

        addList(u2);
        addList(u3);
        addList(u4);
        pcall(ContentProvider.PreloadAsync, ContentProvider, u7);

        for _, v in ipairs(u7) do
            v:Destroy();
        end;
    end);
end;

local u9 = {
    Back = Enum.EasingStyle.Back,
    Bounce = Enum.EasingStyle.Bounce,
    Circular = Enum.EasingStyle.Circular,
    Circ = Enum.EasingStyle.Circular,
    Cubic = Enum.EasingStyle.Cubic,
    Elastic = Enum.EasingStyle.Elastic,
    Exponential = Enum.EasingStyle.Exponential,
    Expo = Enum.EasingStyle.Exponential,
    Quad = Enum.EasingStyle.Quad,
    Quart = Enum.EasingStyle.Quart,
    Quint = Enum.EasingStyle.Quint,
    Sine = Enum.EasingStyle.Sine
};
local u10 = {
    In = Enum.EasingDirection.In,
    Out = Enum.EasingDirection.Out,
    InOut = Enum.EasingDirection.InOut
};

local function getPath(p11, p12) -- Line: 86
    if not p11 then
        return nil;
    end;

    if type(p12) ~= "table" then
        return p11;
    end;

    for _, v in ipairs(p12) do
        if type(v) ~= "string" or not p11 then
            return nil;
        end;

        p11 = p11:FindFirstChild(v);
    end;

    return p11;
end;

local function applyEasing(p13, p14) -- Line: 103
    -- upvalues: u9 (copy), u10 (copy)
    if type(p14) ~= "table" then
        return p13;
    end;

    local v15 = p14.Type or (p14.type or p14.Style or (p14.style or "Linear"));

    if v15 == "Constant" then
        return p13 >= 1 and 1 or 0;
    end;

    if v15 == "Linear" then
        return p13;
    end;

    if v15 == "Smoother" then
        return p13 * p13 * p13 * (p13 * (p13 * 6 - 15) + 10);
    end;

    local v16 = u9[v15];
    local v17 = u10[p14.Direction or (p14.direction or "Out")];

    if v16 and v17 then
        return game:GetService("TweenService"):GetValue(p13, v16, v17);
    end;

    return p13;
end;

local function interpolateValue(p18, p19, p20, p21) -- Line: 124
    -- upvalues: applyEasing (copy)
    if type(p18) ~= "table" or not next(p18) then
        return nil;
    end;

    local v22 = nil;
    local v23 = nil;
    local v24 = nil;
    local v25 = nil;

    for i, v in pairs(p18) do
        local v26 = tonumber(i);

        if v26 then
            if v26 <= p19 and (not v22 or v22 < v26) then
                v24 = v;
                v22 = v26;
            end;

            if p19 <= v26 and (not v23 or v26 < v23) then
                v25 = v;
                v23 = v26;
            end;
        end;
    end;

    if v22 == v23 or not (v22 and v23) then
        return v24 or v25;
    end;

    if p21 then
        p21 = p21[v22];
    end;

    local v27 = applyEasing((p19 - v22) / (v23 - v22), p21);

    if p20 == "Color3" then
        return v24:lerp(v25, v27);
    end;

    if p20 == "Vector3" then
        return v24:Lerp(v25, v27);
    end;

    if p20 == "CFrame" then
        return v24:Lerp(v25, v27);
    end;

    if p20 == "number" then
        return v24 + (v25 - v24) * v27;
    end;

    if p20 == "boolean" then
        if v27 >= 1 then
            v24 = v25 or v24;
        end;

        return v24;
    end;

    if v27 >= 1 then
        v24 = v25 or v24;
    end;

    return v24;
end;

function v1.FirstEvent(p28) -- Line: 163
    -- upvalues: getPath (copy), FrameEvents (copy), interpolateValue (copy), u6 (ref), u2 (copy), u3 (copy), u4 (copy), u5 (copy)
    local Char = p28.Char;
    local u29 = p28.targChar or p28.Victim;
    local u30 = p28.CleanupTable or p28.cleanup;
    local RealAnim = p28.RealAnim;
    local Bind = p28.Bind;
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local Workspace = game:GetService("Workspace");
    local Lighting = game:GetService("Lighting");
    local TweenService = game:GetService("TweenService");
    game:GetService("ContentProvider");
    local LocalPlayer = Players.LocalPlayer;
    local CurrentCamera = Workspace.CurrentCamera;

    if not (LocalPlayer and LocalPlayer:GetAttribute("S_FOV")) then
        local _ = CurrentCamera and CurrentCamera.FieldOfView;
    end;

    local _ = {
        Brightness = Lighting.Brightness,
        Ambient = Lighting.Ambient,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        ColorShift_Top = Lighting.ColorShift_Top,
        ColorShift_Bottom = Lighting.ColorShift_Bottom,
        ClockTime = Lighting.ClockTime,
        ExposureCompensation = Lighting.ExposureCompensation,
        EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale
    };
    local u31;

    if LocalPlayer then
        u31 = Char == LocalPlayer.Character and true or u29 == LocalPlayer.Character;
    else
        u31 = LocalPlayer;
    end;

    local u32 = false;

    if not u31 then
        require(script.Parent.VegetableOutside).FirstEvent(p28);

        return;
    end;

    local Part = Instance.new("Part");
    table.insert(u30, Part);
    Part.Size = Vector3.new(50, 50, 50);
    Part.Anchored = true;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CanCollide = false;
    Part.CFrame = Char.PrimaryPart.CFrame;
    Part.Parent = workspace.Thrown;
    Part.Transparency = 1;
    Part.CastShadow = false;
    game.Debris:AddItem(Part, 5);
    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Live };
    local PartsInPart = workspace:GetPartsInPart(Part, OverlapParams_new_ret);

    local function u34(p33) -- Line: 225
        -- upvalues: u32 (ref), PartsInPart (copy)
        if p33 ~= 0 or u32 then
            for _, v in pairs(PartsInPart) do
                if v:IsA("BasePart") then
                    v.LocalTransparencyModifier = p33;
                end;
            end;

            return;
        end;

        u32 = true;

        for _, v in pairs(PartsInPart) do
            if v:IsA("BasePart") then
                v.LocalTransparencyModifier = 0;
            end;
        end;
    end;

    local u35 = {
        connections = {},
        objects = {},
        tweens = {},
        particles = {},
        beams = {},
        trails = {},
        lights = {},
        tasks = {},
        controllers = {},
        restores = {}
    };
    local u36 = {
        running = true
    };
    local u37 = nil;
    local u38 = false;
    local u39 = false;
    local u40 = false;
    local u41 = -1;
    local u42 = nil;
    local u43 = false;
    local u44 = nil;
    local u45 = false;
    local u46 = {};

    local function vegPath(p47) -- Line: 272
        return p47 and p47:GetFullName() or "nil";
    end;

    local function vegLog(...) -- Line: 276
    end;

    vegLog("FirstEvent", "char", Char and (Char:GetFullName() or "nil") or "nil", "victim", u29 and (u29:GetFullName() or "nil") or "nil", "isme", tostring(u31), "realanim", tostring(RealAnim), "bind", Bind and (Bind:GetFullName() or "nil") or "nil");

    local function cancontinue() -- Line: 282
        -- upvalues: u38 (ref), RealAnim (copy), Bind (copy)
        return not u38 and RealAnim and (RealAnim.IsPlaying and Bind) and Bind.Parent;
    end;

    local function mark(u48) -- Line: 286
        if u48 then
            pcall(function() -- Line: 288
                -- upvalues: u48 (copy)
                u48:SetAttribute("EmoteEffect", true);
            end);
        end;
    end;

    local function markTree(u49) -- Line: 294
        if u49 then
            pcall(function() -- Line: 288
                -- upvalues: u49 (copy)
                u49:SetAttribute("EmoteEffect", true);
            end);
        end;

        for _, descendant in pairs(u49:GetDescendants()) do
            if descendant then
                pcall(function() -- Line: 288
                    -- upvalues: descendant (copy)
                    descendant:SetAttribute("EmoteEffect", true);
                end);
            end;
        end;
    end;

    local function addTask(p50) -- Line: 301
        -- upvalues: u35 (copy), u30 (copy)
        if p50 then
            table.insert(u35.tasks, p50);

            if u30 then
                table.insert(u30, p50);
            end;
        end;

        return p50;
    end;

    local function stopControllers() -- Line: 311
        -- upvalues: u35 (copy)
        for _, v in pairs(u35.controllers) do
            if v and v.Stop then
                pcall(function() -- Line: 314
                    -- upvalues: v (copy)
                    v:Stop();
                end);
            end;
        end;

        table.clear(u35.controllers);
    end;

    local function destroyLater(u51) -- Line: 322
        -- upvalues: stopControllers (copy), u35 (copy), u30 (copy)
        local u52 = nil;
        u52 = task.delay(15, function() -- Line: 324
            -- upvalues: stopControllers (ref), u51 (copy), u35 (ref), u52 (ref)
            stopControllers();

            if u51 then
                pcall(function() -- Line: 327
                    -- upvalues: u51 (ref)
                    u51:Destroy();
                end);
            end;

            local table_find_ret = table.find(u35.tasks, u52);

            if table_find_ret then
                table.remove(u35.tasks, table_find_ret);
            end;
        end);
        local v53 = u52;

        if v53 then
            table.insert(u35.tasks, v53);

            if u30 then
                table.insert(u30, v53);
            end;
        end;
    end;

    local function trackParticleEffect(p54) -- Line: 339
        -- upvalues: u35 (copy)
        if p54:IsA("ParticleEmitter") then
            table.insert(u35.particles, p54);

            return;
        end;

        if p54:IsA("Beam") then
            table.insert(u35.beams, p54);

            return;
        end;

        if p54:IsA("Trail") then
            table.insert(u35.trails, p54);

            return;
        end;

        if p54:IsA("PointLight") then
            table.insert(u35.lights, p54);
        end;
    end;

    local function trackTreeEffects(p55) -- Line: 351
        -- upvalues: trackParticleEffect (copy)
        trackParticleEffect(p55);

        for _, descendant in pairs(p55:GetDescendants()) do
            trackParticleEffect(descendant);
        end;
    end;

    local function trackInstance(u56, p57, p58) -- Line: 358
        -- upvalues: u35 (copy), u30 (copy), stopControllers (copy)
        if not u56 then
            return u56;
        end;

        if u56 then
            pcall(function() -- Line: 288
                -- upvalues: u56 (copy)
                u56:SetAttribute("EmoteEffect", true);
            end);
        end;

        for _, descendant in pairs(u56:GetDescendants()) do
            if descendant then
                pcall(function() -- Line: 288
                    -- upvalues: descendant (copy)
                    descendant:SetAttribute("EmoteEffect", true);
                end);
            end;
        end;

        table.insert(u35.objects, u56);

        if u30 and not p58 then
            table.insert(u30, u56);
        end;

        if not p57 then
            local u59 = nil;
            u59 = task.delay(15, function() -- Line: 324
                -- upvalues: stopControllers (ref), u56 (copy), u35 (ref), u59 (ref)
                stopControllers();

                if u56 then
                    pcall(function() -- Line: 327
                        -- upvalues: u56 (ref)
                        u56:Destroy();
                    end);
                end;

                local table_find_ret = table.find(u35.tasks, u59);

                if table_find_ret then
                    table.remove(u35.tasks, table_find_ret);
                end;
            end);
            local v60 = u59;

            if v60 then
                table.insert(u35.tasks, v60);

                if u30 then
                    table.insert(u30, v60);
                end;
            end;
        end;

        return u56;
    end;

    local function rememberProperty(u61, u62) -- Line: 373
        -- upvalues: CurrentCamera (copy), Lighting (copy), u35 (copy)
        if not u61 then
            return;
        end;

        if u61 == CurrentCamera or (u61 == Lighting or u61:IsDescendantOf(Lighting)) then
            return;
        end;

        for _, v in ipairs(u35.restores) do
            if v.object == u61 and v.property == u62 then
                return;
            end;
        end;

        local success, result = pcall(function() -- Line: 385
            -- upvalues: u61 (copy), u62 (copy)
            return u61[u62];
        end);

        if success then
            table.insert(u35.restores, {
                object = u61,
                property = u62,
                value = result
            });
        end;
    end;

    local function canTweenValue(p63) -- Line: 397
        local v64 = typeof(p63);

        return (v64 == "number" or (v64 == "Color3" or (v64 == "Vector3" or (v64 == "CFrame" or (v64 == "UDim" or v64 == "UDim2"))))) and true or v64 == "Rect";
    end;

    local function isExternalRestoreObject(p65) -- Line: 402
        -- upvalues: u31 (copy), CurrentCamera (copy), Lighting (copy), Workspace (copy)
        if not (u31 and (p65 and p65.Parent)) then
            return false;
        end;

        if p65:GetAttribute("EmoteEffect") then
            return false;
        end;

        return (p65 == CurrentCamera or p65 == Lighting) and true or (p65:IsDescendantOf(Lighting) or p65:IsDescendantOf(Workspace));
    end;

    local function setPropertyNow(u66, u67, u68) -- Line: 412
        if u66 and u66.Parent then
            pcall(function() -- Line: 414
                -- upvalues: u66 (copy), u67 (copy), u68 (copy)
                u66[u67] = u68;
            end);
        end;
    end;

    local function tweenPropertyBack(u69, u70, u71, p72) -- Line: 420
        -- upvalues: isExternalRestoreObject (copy), TweenService (copy), u35 (copy)
        if isExternalRestoreObject(u69) then
            local v73 = typeof(u71);

            if (v73 == "number" or (v73 == "Color3" or (v73 == "Vector3" or (v73 == "CFrame" or (v73 == "UDim" or v73 == "UDim2"))))) and true or v73 == "Rect" then
                local u74 = nil;

                if pcall(function() -- Line: 426
                    -- upvalues: u74 (ref), TweenService (ref), u69 (copy), u70 (copy), u71 (copy)
                    u74 = TweenService:Create(u69, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        [u70] = u71
                    });
                end) and u74 then
                    table.insert(u35.tweens, u74);
                    table.insert(p72, {
                        object = u69,
                        property = u70,
                        value = u71
                    });
                    u74:Play();
                elseif u69 and u69.Parent then
                    pcall(function() -- Line: 414
                        -- upvalues: u69 (copy), u70 (copy), u71 (copy)
                        u69[u70] = u71;
                    end);
                end;

                return;
            end;
        end;

        if u69 and u69.Parent then
            pcall(function() -- Line: 414
                -- upvalues: u69 (copy), u70 (copy), u71 (copy)
                u69[u70] = u71;
            end);
        end;
    end;

    local function restoreProperties(p75) -- Line: 444
        -- upvalues: u35 (copy), tweenPropertyBack (copy)
        local u76 = {};

        for _, v in ipairs(u35.restores) do
            if p75 then
                tweenPropertyBack(v.object, v.property, v.value, u76);
            else
                local object = v.object;
                local property = v.property;
                local value = v.value;

                if object and object.Parent then
                    pcall(function() -- Line: 414
                        -- upvalues: object (copy), property (copy), value (copy)
                        object[property] = value;
                    end);
                end;
            end;
        end;

        table.clear(u35.restores);

        if #u76 > 0 then
            task.delay(0.6000000000000001, function() -- Line: 455
                -- upvalues: u76 (copy)
                for _, v in ipairs(u76) do
                    local object = v.object;
                    local property = v.property;
                    local value = v.value;

                    if object and object.Parent then
                        pcall(function() -- Line: 414
                            -- upvalues: object (copy), property (copy), value (copy)
                            object[property] = value;
                        end);
                    end;
                end;
            end);
        end;
    end;

    local function setModelTransparency(p77, p78) -- Line: 463
        -- upvalues: rememberProperty (copy)
        if not p77 then
            return;
        end;

        if p77:IsA("BasePart") or (p77:IsA("Decal") or p77:IsA("Texture")) then
            rememberProperty(p77, "Transparency");
            p77.Transparency = p78;
        end;

        for _, descendant in ipairs(p77:GetDescendants()) do
            if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
                rememberProperty(descendant, "Transparency");
                descendant.Transparency = p78;
            end;
        end;
    end;

    local function resolvePropertyRoot(p79, p80) -- Line: 479
        -- upvalues: CurrentCamera (copy), Lighting (copy), Char (copy), u29 (copy), Workspace (copy)
        if p80 == "camera" then
            return CurrentCamera;
        end;

        if p80 == "lighting" then
            return Lighting;
        end;

        if p80 == "vfx" then
            return p79.vfx;
        end;

        if p80 == "character" then
            return Char;
        end;

        if p80 == "victim" or p80 == "Victim" then
            return u29;
        end;

        if p80 == "camera_rig" or p80 == "cameraRig" then
            return p79.camera_rig or p79.cameraRig;
        end;

        if p80 == "workspace" then
            return Workspace;
        end;

        return p79[p80];
    end;

    local function resolvePropertyTarget(p81, p82) -- Line: 490
        -- upvalues: getPath (ref), CurrentCamera (copy), Lighting (copy), Char (copy), u29 (copy), Workspace (copy)
        if typeof(p82) == "Instance" then
            return p82;
        end;

        if type(p82) ~= "table" then
            return nil;
        end;

        local v83 = p82.root or p82.Root;

        if type(v83) ~= "string" then
            return nil;
        end;

        local v84;

        if v83 == "camera" then
            v84 = CurrentCamera;
        elseif v83 == "lighting" then
            v84 = Lighting;
        elseif v83 == "vfx" then
            v84 = p81.vfx;
        elseif v83 == "character" then
            v84 = Char;
        elseif v83 == "victim" or v83 == "Victim" then
            v84 = u29;
        elseif v83 == "camera_rig" or v83 == "cameraRig" then
            v84 = p81.camera_rig or p81.cameraRig;
        elseif v83 == "workspace" then
            v84 = Workspace;
        else
            v84 = p81[v83];
        end;

        return getPath(v84, p82.path or p82.Path);
    end;

    local function shouldApplyTrack(p85) -- Line: 504
        -- upvalues: u31 (copy)
        local v86 = p85.target or p85.Target;
        local v87;

        if type(v86) == "table" then
            v87 = v86.root or v86.Root;
        else
            v87 = false;
        end;

        return v87 ~= "camera" and (v87 ~= "lighting" and v87 ~= "workspace") and true or u31;
    end;

    local function setPropertyValue(p88, u89, u90, p91, p92) -- Line: 513
        -- upvalues: rememberProperty (copy), setModelTransparency (copy)
        local v93 = p92.value_type or p92.valueType;
        local v94 = p92.property_type or p92.propertyType;
        local u95 = p91;
        local v96;

        if p92.relative_to_origin == true then
            v96 = true;
        elseif type(p92.target) == "table" then
            v96 = p92.target.relative_to_origin == true;
        else
            v96 = false;
        end;

        if v93 == "CFrame" and (v96 and p88.cutscene_origin) then
            local v97 = p88.authored_origin or CFrame.new();
            u95 = p88.cutscene_origin * v97:ToObjectSpace(p91);
        end;

        if v94 == "ColorSequence" and typeof(u95) == "Color3" then
            u95 = ColorSequence.new(u95);
        end;

        if u90 == "CFrame" and (u89:IsA("Model") and typeof(u95) == "CFrame") then
            rememberProperty(u89, "WorldPivot");
            u89:PivotTo(u95);

            return;
        end;

        if u90 == "Transparency" and (typeof(u95) == "number" and not (u89:IsA("BasePart") or (u89:IsA("Decal") or u89:IsA("Texture")))) then
            setModelTransparency(u89, u95);

            return;
        end;

        rememberProperty(u89, u90);
        pcall(function() -- Line: 535
            -- upvalues: u89 (copy), u90 (copy), u95 (ref)
            u89[u90] = u95;
        end);
    end;

    local function updatePropertyKeyframes(p98, p99) -- Line: 540
        -- upvalues: FrameEvents (ref), u31 (copy), getPath (ref), CurrentCamera (copy), Lighting (copy), Char (copy), u29 (copy), Workspace (copy), u46 (copy), vegLog (copy), interpolateValue (ref), setPropertyValue (copy)
        local v100 = FrameEvents.property_keyframes or FrameEvents.propertyKeyframes;

        if type(v100) ~= "table" then
            return;
        end;

        for i, v in ipairs(v100) do
            local v101 = v.target or v.Target;
            local v102;

            if type(v101) == "table" then
                v102 = v101.root or v101.Root;
            else
                v102 = false;
            end;

            if v102 ~= "camera" and (v102 ~= "lighting" and v102 ~= "workspace") and true or u31 then
                local v103 = v.target or v.Target;
                local v104;

                if typeof(v103) == "Instance" then
                    v104 = v103;
                elseif type(v103) == "table" then
                    local v105 = v103.root or v103.Root;

                    if type(v105) == "string" then
                        local v106;

                        if v105 == "camera" then
                            v106 = CurrentCamera;
                        elseif v105 == "lighting" then
                            v106 = Lighting;
                        elseif v105 == "vfx" then
                            v106 = p98.vfx;
                        elseif v105 == "character" then
                            v106 = Char;
                        elseif v105 == "victim" or v105 == "Victim" then
                            v106 = u29;
                        elseif v105 == "camera_rig" or v105 == "cameraRig" then
                            v106 = p98.camera_rig or p98.cameraRig;
                        elseif v105 == "workspace" then
                            v106 = Workspace;
                        else
                            v106 = p98[v105];
                        end;

                        v104 = getPath(v106, v103.path or v103.Path);
                    else
                        v104 = nil;
                    end;
                else
                    v104 = nil;
                end;

                local v107 = v.property or v.Property;
                local v108 = v.values or v.Values;
                local v109 = v.value_type or (v.valueType or "number");
                local v110;

                if type(v103) == "table" then
                    v110 = v103.root or (v103.Root or nil);
                else
                    v110 = nil;
                end;

                local v111 = v.name or (v.Name or "track_" .. tostring(i));

                if not (v110 ~= "backgroundUI" and (v110 ~= "background_ui" and (v110 ~= "backgroundImage" and (v110 ~= "background_image" and (v110 ~= "impactUI" and (v110 ~= "impact_ui" and (v110 ~= "impactImage" and v110 ~= "impact_image")))))) or u46[v111]) then
                    u46[v111] = true;
                    vegLog("property track", v111, "root", tostring(v110), "property", tostring(v107), "target", v104 and (v104:GetFullName() or "nil") or "nil", "values", (type(v108)));
                end;

                if v104 and (type(v107) == "string" and type(v108) == "table") then
                    local v112 = interpolateValue(v108, p99, v109, v.eases or v.Eases);

                    if v112 ~= nil then
                        setPropertyValue(p98, v104, v107, v112, v);
                    end;
                end;
            end;
        end;
    end;

    local function executeFrameEvents(p113, u114) -- Line: 568
        -- upvalues: FrameEvents (ref), u41 (ref), vegLog (copy), u38 (ref), u35 (copy), u30 (copy)
        local v115 = FrameEvents.frame_events or FrameEvents.frameEvents;

        if not v115 then
            return;
        end;

        local math_floor_ret = math.floor(p113 + 0.5);

        if math_floor_ret <= u41 then
            return;
        end;

        for i = math.max(0, u41 + 1), math_floor_ret do
            local u116 = v115[i];
            local v117;

            if u116 then
                local backgroundUI = u114.backgroundUI;
                local v118 = backgroundUI and backgroundUI:GetFullName() or "nil";
                local backgroundImage = u114.backgroundImage;
                local v119 = backgroundImage and backgroundImage:GetFullName() or "nil";
                local camera_rig = u114.camera_rig;
                local v120 = camera_rig and camera_rig:GetFullName() or "nil";
                local vfx = u114.vfx;
                vegLog("frame event", i, "backgroundUI", v118, "backgroundImage", v119, "cameraRig", v120, "vfx", vfx and vfx:GetFullName() or "nil");
                local u121 = nil;
                u121 = task.spawn(function() -- Line: 583
                    -- upvalues: u116 (copy), u114 (copy), u38 (ref), i (copy), u35 (ref), u121 (ref)
                    local success, result = pcall(u116, u114);

                    if not (success or u38) then
                        warn("Vegetable frame event error:", i, result);
                    end;

                    local table_find_ret = table.find(u35.tasks, u121);

                    if table_find_ret then
                        table.remove(u35.tasks, table_find_ret);
                    end;
                end);
                local v122 = u121;

                if v122 then
                    table.insert(u35.tasks, v122);

                    if u30 then
                        table.insert(u30, v122);
                    end;
                end;

                v117 = i;
            else
                v117 = i;
            end;
        end;

        u41 = math_floor_ret;
    end;

    local function trackGeneratedPartIcles() -- Line: 599
        -- upvalues: Workspace (copy), u35 (copy), u36 (copy), u38 (ref), u30 (copy), stopControllers (copy), trackParticleEffect (copy)
        local v123 = Workspace:FindFirstChildOfClass("Terrain");

        if not v123 then
            return;
        end;

        local EmittedPartsUsingPart_icle = v123:FindFirstChild("EmittedPartsUsingPart_icle");

        if not EmittedPartsUsingPart_icle then
            EmittedPartsUsingPart_icle = Instance.new("Folder");
            EmittedPartsUsingPart_icle.Name = "EmittedPartsUsingPart_icle";
            EmittedPartsUsingPart_icle.Parent = v123;
        end;

        u35.connections.partIclesGenerated = EmittedPartsUsingPart_icle.ChildAdded:Connect(function(u124) -- Line: 610
            -- upvalues: u36 (ref), u38 (ref), u35 (ref), u30 (ref), stopControllers (ref), trackParticleEffect (ref)
            if u36.running and not u38 then
                if u124 then
                    if u124 then
                        pcall(function() -- Line: 288
                            -- upvalues: u124 (copy)
                            u124:SetAttribute("EmoteEffect", true);
                        end);
                    end;

                    for _, descendant in pairs(u124:GetDescendants()) do
                        if descendant then
                            pcall(function() -- Line: 288
                                -- upvalues: descendant (copy)
                                descendant:SetAttribute("EmoteEffect", true);
                            end);
                        end;
                    end;

                    table.insert(u35.objects, u124);

                    if u30 then
                        table.insert(u30, u124);
                    end;

                    local u125 = nil;
                    u125 = task.delay(15, function() -- Line: 324
                        -- upvalues: stopControllers (ref), u124 (copy), u35 (ref), u125 (ref)
                        stopControllers();

                        if u124 then
                            pcall(function() -- Line: 327
                                -- upvalues: u124 (ref)
                                u124:Destroy();
                            end);
                        end;

                        local table_find_ret = table.find(u35.tasks, u125);

                        if table_find_ret then
                            table.remove(u35.tasks, table_find_ret);
                        end;
                    end);
                    local v126 = u125;

                    if v126 then
                        table.insert(u35.tasks, v126);

                        if u30 then
                            table.insert(u30, v126);
                        end;
                    end;
                end;

                trackParticleEffect(u124);

                for _, descendant in pairs(u124:GetDescendants()) do
                    trackParticleEffect(descendant);
                end;
            end;
        end);
    end;

    local function setupColorSkill() -- Line: 618
        -- upvalues: u31 (copy), Lighting (copy), vegLog (copy), u43 (ref), u42 (ref), u44 (ref), rememberProperty (copy)
        if not u31 then
            return nil;
        end;

        local ColorSkill = Lighting:FindFirstChild("ColorSkill");

        if ColorSkill and not ColorSkill:IsA("ColorCorrectionEffect") then
            vegLog("ColorSkill invalid", ColorSkill and (ColorSkill:GetFullName() or "nil") or "nil", ColorSkill.ClassName);

            return nil;
        end;

        if ColorSkill then
            u43 = ColorSkill:GetAttribute("VegetableColorSkill") == true;
        else
            ColorSkill = Instance.new("ColorCorrectionEffect");
            ColorSkill.Name = "ColorSkill";
            ColorSkill.TintColor = Color3.new(1, 1, 1);
            ColorSkill.Brightness = 0;
            ColorSkill.Saturation = 0;
            ColorSkill.Contrast = 0;
            ColorSkill.Enabled = true;
            ColorSkill:SetAttribute("VegetableColorSkill", true);
            ColorSkill.Parent = Lighting;
            u43 = true;
        end;

        ColorSkill:SetAttribute("VegetableColorSkillActive", true);
        u42 = ColorSkill;
        u44 = {
            TintColor = ColorSkill.TintColor,
            Brightness = ColorSkill.Brightness,
            Saturation = ColorSkill.Saturation,
            Contrast = ColorSkill.Contrast,
            Enabled = ColorSkill.Enabled
        };
        rememberProperty(ColorSkill, "Enabled");
        ColorSkill.Enabled = true;
        vegLog("ColorSkill ready", ColorSkill and (ColorSkill:GetFullName() or "nil") or "nil", "created", tostring(u43), "brightness", ColorSkill.Brightness, "saturation", ColorSkill.Saturation, "contrast", ColorSkill.Contrast);

        return ColorSkill;
    end;

    local function fadeColorSkillOut() -- Line: 657
        -- upvalues: u42 (ref), u44 (ref), TweenService (copy), vegLog (copy), u43 (ref)
        local u127 = u42;

        if not (u127 and u127.Parent) then
            return;
        end;

        local u128 = u127:GetAttribute("VegetableColorSkill") == true;
        local u129;

        if u128 then
            u129 = {
                Brightness = 0,
                Saturation = 0,
                Contrast = 0,
                TintColor = Color3.new(1, 1, 1)
            };
        else
            u129 = u44;
        end;

        if not u129 then
            return;
        end;

        u127:SetAttribute("VegetableColorSkillActive", false);
        local success, result = pcall(function() -- Line: 673
            -- upvalues: TweenService (ref), u127 (copy), u129 (copy)
            return TweenService:Create(u127, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                TintColor = u129.TintColor,
                Brightness = u129.Brightness,
                Saturation = u129.Saturation,
                Contrast = u129.Contrast
            });
        end);

        if success and result then
            result:Play();
            vegLog("ColorSkill fade out", u127 and (u127:GetFullName() or "nil") or "nil", "vegetableOwned", tostring(u128), "destroyAfter", (tostring(u43)));
        else
            u127.TintColor = u129.TintColor;
            u127.Brightness = u129.Brightness;
            u127.Saturation = u129.Saturation;
            u127.Contrast = u129.Contrast;
        end;

        task.delay(0.6000000000000001, function() -- Line: 690
            -- upvalues: u127 (copy), u129 (copy), u128 (copy), u44 (ref), vegLog (ref)
            if not (u127 and u127.Parent) then
                return;
            end;

            u127.TintColor = u129.TintColor;
            u127.Brightness = u129.Brightness;
            u127.Saturation = u129.Saturation;
            u127.Contrast = u129.Contrast;

            if not u128 and u44 then
                u127.Enabled = u44.Enabled;
            end;

            if u128 and u127:GetAttribute("VegetableColorSkillActive") ~= true then
                local v130 = u127;
                local v131 = v130 and v130:GetFullName() or "nil";
                u127:Destroy();
                vegLog("ColorSkill destroyed", v131);
            end;
        end);
    end;

    local function restoreVegetableLighting() -- Line: 709
        -- upvalues: u45 (ref), u31 (copy), fadeColorSkillOut (copy)
        if u45 or not u31 then
            return;
        end;

        u45 = true;
        fadeColorSkillOut();
    end;

    local function u132() -- Line: 717
        -- upvalues: u39 (ref), u40 (ref), u36 (copy), u35 (copy), stopControllers (copy), restoreProperties (copy), u45 (ref), u31 (copy), fadeColorSkillOut (copy)
        if u39 then
            return;
        end;

        u39 = true;
        u40 = false;
        u36.running = false;

        for _, v in pairs(u35.connections) do
            if v then
                pcall(function() -- Line: 727
                    -- upvalues: v (copy)
                    v:Disconnect();
                end);
            end;
        end;

        local coroutine_running_ret = coroutine.running();

        for _, v in pairs(u35.tasks) do
            if v and v ~= coroutine_running_ret then
                pcall(function() -- Line: 735
                    -- upvalues: v (copy)
                    task.cancel(v);
                end);
            end;
        end;

        for _, v in pairs(u35.tweens) do
            if v then
                pcall(function() -- Line: 742
                    -- upvalues: v (copy)
                    v:Cancel();
                end);
            end;
        end;

        stopControllers();

        for _, v in pairs(u35.particles) do
            if v then
                pcall(function() -- Line: 750
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        for _, v in pairs(u35.beams) do
            if v then
                pcall(function() -- Line: 757
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        for _, v in pairs(u35.trails) do
            if v then
                pcall(function() -- Line: 764
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        for _, v in pairs(u35.lights) do
            if v then
                pcall(function() -- Line: 771
                    -- upvalues: v (copy)
                    v.Enabled = false;
                end);
            end;
        end;

        restoreProperties(true);

        if not u45 and u31 then
            u45 = true;
            fadeColorSkillOut();
        end;

        for _, v in pairs(u35.objects) do
            if v then
                pcall(function() -- Line: 781
                    -- upvalues: v (copy)
                    v:Destroy();
                end);
            end;
        end;

        table.clear(u35.connections);
        table.clear(u35.objects);
        table.clear(u35.tweens);
        table.clear(u35.particles);
        table.clear(u35.beams);
        table.clear(u35.trails);
        table.clear(u35.lights);
        table.clear(u35.tasks);
        table.clear(u35.restores);
    end;

    local function Clean() -- Line: 797
        -- upvalues: u38 (ref), u34 (ref), u42 (ref), u37 (ref), u132 (ref), u31 (copy)
        if u38 then
            return;
        end;

        if u34 then
            u34(0);
        end;

        if u42 and u42.Parent then
            game.Debris:AddItem(u42, 0.5);
            game:GetService("TweenService"):Create(u42, TweenInfo.new(0.5), {
                Contrast = 0,
                Saturation = 0,
                Brightness = 0,
                TintColor = Color3.fromRGB(255, 255, 255)
            }):Play();
        end;

        u38 = true;

        if u37 then
            u37:Disconnect();
            u37 = nil;
        end;

        if u132 then
            u132();
        end;

        if u31 and shared.originallighting then
            pcall(shared.originallighting);
        end;
    end;

    if Bind then
        u37 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 831
            -- upvalues: Bind (copy), Clean (copy)
            if not (Bind and Bind.Parent) then
                Clean();
            end;
        end);
    end;

    local task_delay_ret = task.delay(15, function() -- Line: 837
        -- upvalues: Clean (copy)
        Clean();
    end);

    if task_delay_ret then
        table.insert(u35.tasks, task_delay_ret);

        if u30 then
            table.insert(u30, task_delay_ret);
        end;
    end;

    local v133 = not u38 and (RealAnim and RealAnim.IsPlaying);

    if v133 then
        if Bind then
            v133 = Bind.Parent;
        else
            v133 = Bind;
        end;
    end;

    if not v133 then
        Clean();

        return;
    end;

    local function runCutscene() -- Line: 846
        -- upvalues: u40 (ref), Char (copy), vegLog (copy), Workspace (copy), u31 (copy), Char (copy), u35 (copy), u30 (copy), stopControllers (copy), trackParticleEffect (copy), trackGeneratedPartIcles (copy), u38 (ref), RealAnim (copy), Bind (copy), u34 (ref), setupColorSkill (copy), LocalPlayer (copy), RunService (copy), u6 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref), u29 (copy), CurrentCamera (copy), Lighting (copy), u36 (copy), FrameEvents (ref), u42 (ref), u39 (ref), Clean (copy), updatePropertyKeyframes (copy), executeFrameEvents (copy)
        if u40 then
            return;
        end;

        local v134 = Char and Char:FindFirstChild("HumanoidRootPart");

        if not v134 then
            return;
        end;

        local Misc = script:FindFirstChild("Misc");
        local VFX = script:FindFirstChild("VFX");
        local v135 = v134 and (v134:GetFullName() or "nil") or "nil";
        local v136 = Misc and (Misc:GetFullName() or "nil") or "nil";
        local v137;

        if Misc then
            v137 = Misc:FindFirstChild("BackgroundUI") ~= nil;
        else
            v137 = Misc;
        end;

        vegLog("runCutscene", "root", v135, "misc", v136, "hasBackgroundUI", tostring(v137), "vfxTemplate", VFX and (VFX:GetFullName() or "nil") or "nil");

        if not VFX then
            vegLog("abort", "missing VFX template");

            return;
        end;

        local v138 = Workspace:FindFirstChild("Thrown") or Workspace;
        local CFrame2 = v134.CFrame;
        local v139;

        if u31 then
            local ScreenLines = Char:FindFirstChild("CameraRigVegetable").ScreenLines;
            v139 = Char:FindFirstChild("CameraRigVegetable");
            task.spawn(function() -- Line: 869
                -- upvalues: ScreenLines (copy)
                local v140 = tick();

                while tick() - v140 < 20 and ScreenLines.Parent do
                    ScreenLines:PivotTo(game.Workspace.CurrentCamera.CFrame * CFrame.new(0, 0, 0));
                    game:GetService("RunService").Heartbeat:Wait();
                end;
            end);
            table.insert(u35.objects, ScreenLines);
        else
            v139 = nil;
        end;

        local u141, v142, v143 = VFX:Clone();

        if u141 then
            if u141 then
                pcall(function() -- Line: 288
                    -- upvalues: u141 (copy)
                    u141:SetAttribute("EmoteEffect", true);
                end);
            end;

            for _, descendant in pairs(u141:GetDescendants()) do
                if descendant then
                    pcall(function() -- Line: 288
                        -- upvalues: descendant (copy)
                        descendant:SetAttribute("EmoteEffect", true);
                    end);
                end;
            end;

            table.insert(u35.objects, u141);

            if u30 and not v143 then
                table.insert(u30, u141);
            end;

            if not v142 then
                local u144 = nil;
                u144 = task.delay(15, function() -- Line: 324
                    -- upvalues: stopControllers (ref), u141 (copy), u35 (ref), u144 (ref)
                    stopControllers();

                    if u141 then
                        pcall(function() -- Line: 327
                            -- upvalues: u141 (ref)
                            u141:Destroy();
                        end);
                    end;

                    local table_find_ret = table.find(u35.tasks, u144);

                    if table_find_ret then
                        table.remove(u35.tasks, table_find_ret);
                    end;
                end);
                local v145 = u144;

                if v145 then
                    table.insert(u35.tasks, v145);

                    if u30 then
                        table.insert(u30, v145);
                    end;
                end;
            end;
        end;

        u141.Name = "VegetableVFX";
        u141:PivotTo(CFrame2);
        trackParticleEffect(u141);

        for _, descendant in pairs(u141:GetDescendants()) do
            trackParticleEffect(descendant);
        end;

        u141.Parent = v138;
        trackGeneratedPartIcles();
        task.delay(1, function() -- Line: 886
            -- upvalues: u38 (ref), RealAnim (ref), Bind (ref), u34 (ref)
            if not u38 and RealAnim and (RealAnim.IsPlaying and Bind) and Bind.Parent and u34 then
                u34(1);
            end;
        end);
        local v146 = setupColorSkill();
        local u147 = nil;
        local v148 = nil;

        if u31 and (Misc and (Misc:FindFirstChild("BackgroundUI") and LocalPlayer)) then
            local v149 = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui");

            for _, child in ipairs(v149:GetChildren()) do
                if child:GetAttribute("VegetableBackgroundUI") == true then
                    vegLog("background old clone removed", child and (child:GetFullName() or "nil") or "nil");
                    child:Destroy();
                end;
            end;

            u147 = Misc.BackgroundUI:Clone();
            u147:SetAttribute("VegetableBackgroundUI", true);
            local v150;

            if u147 then
                if u147 then
                    pcall(function() -- Line: 288
                        -- upvalues: u147 (copy)
                        u147:SetAttribute("EmoteEffect", true);
                    end);
                end;

                for _, descendant in pairs(u147:GetDescendants()) do
                    if descendant then
                        pcall(function() -- Line: 288
                            -- upvalues: descendant (copy)
                            descendant:SetAttribute("EmoteEffect", true);
                        end);
                    end;
                end;

                table.insert(u35.objects, u147);

                if u30 then
                    table.insert(u30, u147);
                end;

                local u151 = nil;
                u151 = task.delay(15, function() -- Line: 324
                    -- upvalues: stopControllers (ref), u147 (copy), u35 (ref), u151 (ref)
                    stopControllers();

                    if u147 then
                        pcall(function() -- Line: 327
                            -- upvalues: u147 (ref)
                            u147:Destroy();
                        end);
                    end;

                    local table_find_ret = table.find(u35.tasks, u151);

                    if table_find_ret then
                        table.remove(u35.tasks, table_find_ret);
                    end;
                end);
                local v152 = u151;

                if v152 then
                    table.insert(u35.tasks, v152);

                    if u30 then
                        table.insert(u30, v152);
                        v150 = u147;
                    else
                        v150 = u147;
                    end;
                else
                    v150 = u147;
                end;
            else
                v150 = u147;
            end;

            u147.Parent = v149;
            v148 = u147:FindFirstChild("ImageLabel", true);
            local BackgroundUI = Misc.BackgroundUI;
            vegLog("background screenGui parented", "source", BackgroundUI and BackgroundUI:GetFullName() or "nil", "backgroundUI", u147 and (u147:GetFullName() or "nil") or "nil", "class", u147.ClassName, "children", #u147:GetChildren(), "backgroundImage", v148 and (v148:GetFullName() or "nil") or "nil", "displayOrder", u147.DisplayOrder, "enabled", (tostring(u147.Enabled)));
            game.Debris:AddItem(v150, 25);
        else
            local v153 = tostring(u31);
            local v154 = Misc and (Misc:GetFullName() or "nil") or "nil";

            if Misc then
                Misc = Misc:FindFirstChild("BackgroundUI") ~= nil;
            end;

            vegLog("background skipped", "isme", v153, "misc", v154, "hasBackgroundUI", tostring(Misc), "player", (tostring(LocalPlayer)));
        end;

        local function start_flipbook(u155: userdata, u156: table, p157: number, p158: string) -- Line: 919
            -- upvalues: u35 (ref), RunService (ref)
            if not (u155 and (#u156 ~= 0 and p157 > 0)) then
                return;
            end;

            local u159 = #u156;
            local u160 = u159 / p157;
            local u161 = 0;
            local u162 = 1;
            u155.Texture = u156[1];
            u35.connections["flipbook_" .. p158] = RunService.Heartbeat:Connect(function(p163) -- Line: 926
                -- upvalues: u155 (copy), u161 (ref), u160 (copy), u162 (ref), u159 (copy), u156 (copy)
                if not u155.Parent then
                    return;
                end;

                u161 = u161 + p163;
                local math_floor_ret = math.floor(u161 * u160);

                if math_floor_ret > 0 then
                    u162 = u162 + math_floor_ret;
                    u161 = u161 - math_floor_ret / u160;

                    if u159 < u162 then
                        u162 = (u162 - 1) % u159 + 1;
                    end;

                    u155.Texture = u156[u162];
                end;
            end);
        end;

        (function(p164) -- Line: 939, Name: start_flipbook_loops
            -- upvalues: u6 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref), start_flipbook (copy)
            if not u6 then
                u6 = true;
                task.spawn(function() -- Line: 42
                    -- upvalues: u2 (ref), u3 (ref), u4 (ref)
                    local ContentProvider = game:GetService("ContentProvider");
                    local u165 = {};

                    local function v167(p166: table) -- Line: 45
                        -- upvalues: u165 (copy)
                        for _, v in ipairs(p166) do
                            local Decal = Instance.new("Decal");
                            Decal.Texture = v;
                            table.insert(u165, Decal);
                        end;
                    end;

                    v167(u2);
                    v167(u3);
                    v167(u4);
                    pcall(ContentProvider.PreloadAsync, ContentProvider, u165);

                    for _, v in ipairs(u165) do
                        v:Destroy();
                    end;
                end);
            end;

            for _, v in ipairs(u5) do
                local v168 = p164:FindFirstChild(v.part);

                if v168 then
                    v168 = v168:FindFirstChild(v.child);
                end;

                if v168 and v168:IsA("Decal") then
                    start_flipbook(v168, v.ids, v.duration, v.part);
                end;
            end;
        end)(u141);
        local u169 = {
            character = Char,
            victim = u29,
            Victim = u29,
            camera = CurrentCamera,
            lighting = Lighting,
            cameraRig = v139,
            camera_rig = v139,
            vfx = u141,
            backgroundUI = u147,
            background_ui = u147,
            backgroundImage = v148,
            background_image = v148,
            colorSkill = v146,
            ColorSkill = v146,
            cutscene_origin = CFrame2,
            authored_origin = authoredOrigin,
            run_context = u36,
            cleanup_objects = u35.objects,
            cleanup_connections = u35.connections,
            cleanup_tasks = u35.tasks,
            cleanup_main = u30,
            isme = u31
        };
        local v170 = FrameEvents.property_keyframes or (FrameEvents.propertyKeyframes or {});
        local v171 = FrameEvents.frame_events or (FrameEvents.frameEvents or {});
        local v172 = 0;
        local v173 = 0;
        local v174 = 0;

        for _, v in ipairs(v170) do
            v172 = v172 + 1;
            local v175 = v.target or v.Target;
            local v176;

            if type(v175) == "table" then
                v176 = v175.root or (v175.Root or nil);
            else
                v176 = nil;
            end;

            local v177;

            if type(v175) == "table" then
                v177 = v175.path or (v175.Path or nil);
            else
                v177 = nil;
            end;

            if v176 == "backgroundUI" or (v176 == "background_ui" or (v176 == "backgroundImage" or (v176 == "background_image" or (v176 == "impactUI" or (v176 == "impact_ui" or (v176 == "impactImage" or v176 == "impact_image")))))) then
                v173 = v173 + 1;
            elseif v176 == "lighting" and (type(v177) == "table" and v177[1] == "ColorSkill") then
                v174 = v174 + 1;
            end;
        end;

        local v178 = 0;

        for _ in pairs(v171) do
            v178 = v178 + 1;
        end;

        local backgroundUI = u169.backgroundUI;
        local v179 = backgroundUI and backgroundUI:GetFullName() or "nil";
        local backgroundImage = u169.backgroundImage;
        vegLog("objects ready", "backgroundUI", v179, "backgroundImage", backgroundImage and backgroundImage:GetFullName() or "nil", "colorSkill", v146 and v146:GetFullName() or "nil", "propertyTracks", v172, "backgroundTracks", v173, "colorSkillTracks", v174, "frameEvents", v178);

        if v173 == 0 then
            vegLog("warning", "FrameEvents has no background UI/image property tracks");
        end;

        u40 = true;
        task.delay(5, function() -- Line: 1002
            -- upvalues: u38 (ref), RealAnim (ref), Bind (ref), u34 (ref)
            if not u38 and RealAnim and (RealAnim.IsPlaying and Bind) and Bind.Parent and u34 then
                u34(0);
            end;
        end);
        task.delay(10.5, function() -- Line: 1008
            -- upvalues: u38 (ref), RealAnim (ref), Bind (ref), u42 (ref), Char (ref)
            if not (not u38 and RealAnim and (RealAnim.IsPlaying and Bind) and Bind.Parent) then
                return;
            end;

            if u42 and u42.Parent then
                game.Debris:AddItem(u42, 0.5);
                game:GetService("TweenService"):Create(u42, TweenInfo.new(0.5), {
                    Contrast = 0,
                    Saturation = 0,
                    Brightness = 0,
                    TintColor = Color3.fromRGB(255, 255, 255)
                }):Play();
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "RootAnchor";
            Accessory.Parent = Char;
            game.Debris:AddItem(Accessory, 0.5);
            local Frame = Instance.new("Frame");
            Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
            Frame.Parent = game.Players.LocalPlayer.PlayerGui.MobileJunk;
            Frame.Size = UDim2.new(1, 0, 1, 0);
            game.Debris:AddItem(Frame, 2);
            task.delay(0.225, function() -- Line: 1033
                -- upvalues: Frame (copy)
                game:GetService("TweenService"):Create(Frame, TweenInfo.new(1.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 1
                }):Play();
            end);
            shared.smoothout(workspace.CurrentCamera.CFrame);
            task.delay(0.2, function() -- Line: 1040
                -- upvalues: RealAnim (ref)
                RealAnim:Stop(0.5);
            end);
        end);
        u35.connections.renderStepped = RunService.RenderStepped:Connect(function() -- Line: 1045
            -- upvalues: u39 (ref), u38 (ref), RealAnim (ref), Bind (ref), Clean (ref), FrameEvents (ref), updatePropertyKeyframes (ref), u169 (copy), executeFrameEvents (ref)
            if u39 then
                return;
            end;

            if not (not u38 and RealAnim and (RealAnim.IsPlaying and Bind) and Bind.Parent) then
                Clean();

                return;
            end;

            local v180 = RealAnim.TimePosition * 60;
            local v181 = FrameEvents.length_frames or FrameEvents.lengthFrames;

            if typeof(v181) == "number" then
                v180 = math.min(v180, v181);
            end;

            updatePropertyKeyframes(u169, v180);
            executeFrameEvents(v180, u169);
        end);
    end;

    u35.connections.playerRemoving = Players.PlayerRemoving:Connect(function(p182) -- Line: 1063
        -- upvalues: LocalPlayer (copy), Clean (copy)
        if p182 == LocalPlayer then
            Clean();
        end;
    end);
    local success, result = pcall(runCutscene);

    if not success then
        warn("Vegetable cutscene error:", result);
        Clean();
    end;

    print("RUNNING CUTSCENE");
end;

return v1;