-- ModuleScript: BeastForm
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/BeastForm

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local _ = library.PlayAttachment;
local _ = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local _ = library.dtwait;
local _ = library.EFP;
local _ = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local _ = library.Able;
local _ = library.LifeScale;
local _ = library.QuickFX;
local _ = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local script_FrameEvents = require(script.FrameEvents);
local v2 = {};
v2.__index = v2;
Random.new();
game:GetService("TweenService");
game:GetService("PhysicsService");
local u3 = {
    Seq_45 = {
        "rbxassetid://108285947966603",
        "rbxassetid://138775004464946",
        "rbxassetid://73736852422883",
        "rbxassetid://81444189681810",
        "rbxassetid://106648011511243",
        "rbxassetid://103360239940705",
        "rbxassetid://92184651511149",
        "rbxassetid://133698056948393",
        "rbxassetid://74955605635815",
        "rbxassetid://121108118549772",
        "rbxassetid://84789007345423",
        "rbxassetid://111633158446520",
        "rbxassetid://74144921042348",
        "rbxassetid://132180670086164",
        "rbxassetid://102497194311640",
        "rbxassetid://103103526051490",
        "rbxassetid://120252015591777",
        "rbxassetid://136586054743554",
        "rbxassetid://129577343204910",
        "rbxassetid://134313791654887",
        "rbxassetid://96309819053698",
        "rbxassetid://97220452391835",
        "rbxassetid://96693309257286",
        "rbxassetid://127806398454535",
        "rbxassetid://87052266888745",
        "rbxassetid://103312242996355",
        "rbxassetid://104863832529981",
        "rbxassetid://113801843914333",
        "rbxassetid://73924285036954",
        "rbxassetid://136502046207469",
        "rbxassetid://99629312435998",
        "rbxassetid://77070622688208",
        "rbxassetid://96181548360674",
        "rbxassetid://130554620867202",
        "rbxassetid://114454206288356",
        "rbxassetid://125350671592776",
        "rbxassetid://136905364337445",
        "rbxassetid://81114596119798",
        "rbxassetid://96250067577462",
        "rbxassetid://72997196277188",
        "rbxassetid://90885352062147",
        "rbxassetid://83404165743171",
        "rbxassetid://101562784382829",
        "rbxassetid://71508583145880",
        "rbxassetid://139039239492215",
        "rbxassetid://140280486852692",
        "rbxassetid://87898583191372",
        "rbxassetid://111684683928405",
        "rbxassetid://127446600464924",
        "rbxassetid://132944272929894",
        "rbxassetid://126335230164846",
        "rbxassetid://97505641909626",
        "rbxassetid://110485310699190",
        "rbxassetid://111834686060875",
        "rbxassetid://87359294690453",
        "rbxassetid://76903358866613",
        "rbxassetid://137668899182098",
        "rbxassetid://84300253190926",
        "rbxassetid://101309727529461",
        "rbxassetid://75594854637611",
        "rbxassetid://96100330853041",
        "rbxassetid://72215966979260",
        "rbxassetid://77141242413517",
        "rbxassetid://79189522142687",
        "rbxassetid://109641905496454",
        "rbxassetid://76659116724046",
        "rbxassetid://114367455419385",
        "rbxassetid://99333597342253",
        "rbxassetid://129479539698707",
        "rbxassetid://98651541235920",
        "rbxassetid://112726897332094",
        "rbxassetid://105269002654991",
        "rbxassetid://117447714689581",
        "rbxassetid://99075874441768",
        "rbxassetid://126189377895157",
        "rbxassetid://125712571799543",
        "rbxassetid://73192377637766",
        "rbxassetid://89681390875154",
        "rbxassetid://99940737119536",
        "rbxassetid://114001076181895",
        "rbxassetid://97452710936930",
        "rbxassetid://83194176349286",
        "rbxassetid://86054561316837",
        "rbxassetid://123327441595511",
        "rbxassetid://74001102789537",
        "rbxassetid://118368976381705",
        "rbxassetid://97692051630969",
        "rbxassetid://111269363497059",
        "rbxassetid://102984138707789",
        "rbxassetid://110505298457708",
        "rbxassetid://109429707892239",
        "rbxassetid://124308872287408",
        "rbxassetid://75422008633447",
        "rbxassetid://116799369400804",
        "rbxassetid://93053895597889",
        "rbxassetid://137893741095668",
        "rbxassetid://77243401788539",
        "rbxassetid://121339401917700",
        "rbxassetid://129260671373927",
        "rbxassetid://78239330255845",
        "rbxassetid://106686900482318",
        "rbxassetid://117541964459028",
        "rbxassetid://121244402203708",
        "rbxassetid://96785676049227",
        "rbxassetid://72161306836623",
        "rbxassetid://139656007186356",
        "rbxassetid://103342256278575",
        "rbxassetid://90279460809318"
    },
    Seq_60_1 = {
        "rbxassetid://116670628992318",
        "rbxassetid://83720885827014",
        "rbxassetid://131743511063804",
        "rbxassetid://137367139749520",
        "rbxassetid://130327046069332",
        "rbxassetid://107569586631027",
        "rbxassetid://133708846577761",
        "rbxassetid://81642104265803",
        "rbxassetid://106379579808980",
        "rbxassetid://101407813936503",
        "rbxassetid://116578034932621",
        "rbxassetid://86993758818358",
        "rbxassetid://117364252087440",
        "rbxassetid://86541785714463",
        "rbxassetid://96784307534003",
        "rbxassetid://90842001788076",
        "rbxassetid://100756812879925",
        "rbxassetid://85017014292797",
        "rbxassetid://136112336713740",
        "rbxassetid://99637909703369",
        "rbxassetid://113056711018479",
        "rbxassetid://133586872249697",
        "rbxassetid://116484176849731",
        "rbxassetid://131143345443696",
        "rbxassetid://102803401347680",
        "rbxassetid://88468225882369",
        "rbxassetid://93291400281497",
        "rbxassetid://107228408581928",
        "rbxassetid://103492395055179",
        "rbxassetid://136393488499486",
        "rbxassetid://121961104568201",
        "rbxassetid://85920400986950",
        "rbxassetid://89537588678835",
        "rbxassetid://137199270800619",
        "rbxassetid://124806613553064",
        "rbxassetid://111863263955436",
        "rbxassetid://90025975588114",
        "rbxassetid://72470253318441",
        "rbxassetid://136411585245520",
        "rbxassetid://78482619120365",
        "rbxassetid://129571516425846",
        "rbxassetid://87715500819032",
        "rbxassetid://106682509536151",
        "rbxassetid://109244865328268",
        "rbxassetid://79615421415179",
        "rbxassetid://136561265645909",
        "rbxassetid://71868845668648",
        "rbxassetid://88420554749858",
        "rbxassetid://84900033655805",
        "rbxassetid://77909429862375",
        "rbxassetid://121396255383851",
        "rbxassetid://99695409592740",
        "rbxassetid://127296667094466",
        "rbxassetid://121467344603700",
        "rbxassetid://109483938339067",
        "rbxassetid://73296255181155",
        "rbxassetid://80935616543983",
        "rbxassetid://133953568904828",
        "rbxassetid://105676298892428",
        "rbxassetid://127129168794218",
        "rbxassetid://105896293486264",
        "rbxassetid://124197072352796",
        "rbxassetid://103491694123134",
        "rbxassetid://105054339422738",
        "rbxassetid://85128442056695",
        "rbxassetid://109763658316017",
        "rbxassetid://117300026615754",
        "rbxassetid://137384915425210",
        "rbxassetid://72960180494621",
        "rbxassetid://140723514802539",
        "rbxassetid://106663516224865",
        "rbxassetid://140622225852531",
        "rbxassetid://90850650804590",
        "rbxassetid://89798870211786",
        "rbxassetid://93386305682641",
        "rbxassetid://95018990892922",
        "rbxassetid://84626947411701",
        "rbxassetid://70607195460989",
        "rbxassetid://95998082868243",
        "rbxassetid://71877437043387",
        "rbxassetid://137192544507394",
        "rbxassetid://133460116471119",
        "rbxassetid://71945220281135",
        "rbxassetid://134860979593290",
        "rbxassetid://137273290244081",
        "rbxassetid://74687836793665",
        "rbxassetid://116460858542350",
        "rbxassetid://124176897190345",
        "rbxassetid://129977328184442",
        "rbxassetid://110372128375742",
        "rbxassetid://90489148367811",
        "rbxassetid://123805870822714",
        "rbxassetid://79644942659199",
        "rbxassetid://91055688694398",
        "rbxassetid://114055543670965",
        "rbxassetid://83941831211371",
        "rbxassetid://101560554613810",
        "rbxassetid://78553830073535",
        "rbxassetid://117241732589707",
        "rbxassetid://98532452118492",
        "rbxassetid://83243039547820",
        "rbxassetid://83378153529377",
        "rbxassetid://83842428894614",
        "rbxassetid://139165656596261",
        "rbxassetid://108016527802287",
        "rbxassetid://87980721871838",
        "rbxassetid://111274023534634",
        "rbxassetid://89860837263265"
    },
    Seq_60_2 = {
        "rbxassetid://90558300672641",
        "rbxassetid://117220805157599",
        "rbxassetid://119756750502635",
        "rbxassetid://100737996520940",
        "rbxassetid://72507982221638",
        "rbxassetid://122355882467381",
        "rbxassetid://118178727367578",
        "rbxassetid://115891359771453",
        "rbxassetid://93919060609302",
        "rbxassetid://81222428658515",
        "rbxassetid://119787946634448",
        "rbxassetid://134005453256275",
        "rbxassetid://83651238206764",
        "rbxassetid://95652310359192",
        "rbxassetid://107954384829716",
        "rbxassetid://106321563006772",
        "rbxassetid://84398124537779",
        "rbxassetid://115938068153334",
        "rbxassetid://121005354791943",
        "rbxassetid://80859140831009",
        "rbxassetid://128914276388715",
        "rbxassetid://125286132445091",
        "rbxassetid://106714150153302",
        "rbxassetid://108258976187166",
        "rbxassetid://140498487553550",
        "rbxassetid://104694272944006",
        "rbxassetid://80050707568149",
        "rbxassetid://121145962034572",
        "rbxassetid://77787226936188",
        "rbxassetid://127056841422188",
        "rbxassetid://82249253273797",
        "rbxassetid://97907410486356",
        "rbxassetid://128595762574962",
        "rbxassetid://82149703473008",
        "rbxassetid://76193570282710",
        "rbxassetid://105873332045927",
        "rbxassetid://110333031577535",
        "rbxassetid://110540769321408",
        "rbxassetid://127035220213198",
        "rbxassetid://116806609967320",
        "rbxassetid://97312673431502",
        "rbxassetid://127564379931374",
        "rbxassetid://88371881304727",
        "rbxassetid://88799776935900",
        "rbxassetid://108186328459042",
        "rbxassetid://110976313543249",
        "rbxassetid://109934919488768",
        "rbxassetid://94318532123466",
        "rbxassetid://128259240300048",
        "rbxassetid://100643642461319",
        "rbxassetid://136455636585632",
        "rbxassetid://72719019716334",
        "rbxassetid://102570699931819",
        "rbxassetid://94840127619230",
        "rbxassetid://84298844854548",
        "rbxassetid://107830765115391",
        "rbxassetid://135159376188726",
        "rbxassetid://83111665077924",
        "rbxassetid://93666819534623",
        "rbxassetid://96945976624145",
        "rbxassetid://110143132274198",
        "rbxassetid://74352046399316",
        "rbxassetid://113948519801480",
        "rbxassetid://79781975365147",
        "rbxassetid://124485959628696",
        "rbxassetid://106517031980992",
        "rbxassetid://117736729247305",
        "rbxassetid://109170175071724",
        "rbxassetid://130545380652055",
        "rbxassetid://129069242488739",
        "rbxassetid://99087383424877",
        "rbxassetid://118700637128409",
        "rbxassetid://84998575641541",
        "rbxassetid://89765152982044",
        "rbxassetid://113687400989286",
        "rbxassetid://135987856012873",
        "rbxassetid://117134033033306",
        "rbxassetid://98726968278055",
        "rbxassetid://88599987740726",
        "rbxassetid://94169226223978",
        "rbxassetid://80451468992697",
        "rbxassetid://90105014683760",
        "rbxassetid://135784946390369",
        "rbxassetid://124376370498165",
        "rbxassetid://122497409109460",
        "rbxassetid://108551394523494",
        "rbxassetid://105548808666391",
        "rbxassetid://128391272366756",
        "rbxassetid://139290512919054",
        "rbxassetid://71967661606849",
        "rbxassetid://98302888231205",
        "rbxassetid://83698394723913",
        "rbxassetid://138864222718059",
        "rbxassetid://131833777148379",
        "rbxassetid://78443281024277",
        "rbxassetid://133882150290535",
        "rbxassetid://110013324861031",
        "rbxassetid://124704527929112",
        "rbxassetid://76162277894676",
        "rbxassetid://115836623512589",
        "rbxassetid://91719802532928",
        "rbxassetid://88427372687838",
        "rbxassetid://115478359540824",
        "rbxassetid://78840750654050",
        "rbxassetid://79845520805983",
        "rbxassetid://85118795373274",
        "rbxassetid://73208204227798",
        "rbxassetid://126450773239339"
    },
    Seq_372 = {
        "rbxassetid://128554687417867",
        "rbxassetid://104928075900591",
        "rbxassetid://133847901887141",
        "rbxassetid://111974130655268",
        "rbxassetid://84398671256061",
        "rbxassetid://95055711164604",
        "rbxassetid://94849061716533",
        "rbxassetid://81975338214051",
        "rbxassetid://106329346403629",
        "rbxassetid://134829122181149",
        "rbxassetid://137738293486628",
        "rbxassetid://91825765985451",
        "rbxassetid://117135422202840",
        "rbxassetid://99955236294611",
        "rbxassetid://73774542585681",
        "rbxassetid://76612218582724",
        "rbxassetid://91973147901337",
        "rbxassetid://101004128405791",
        "rbxassetid://89245487594421",
        "rbxassetid://136895745991815",
        "rbxassetid://95630416871255",
        "rbxassetid://124922551188061",
        "rbxassetid://120339769876791",
        "rbxassetid://100045208872720",
        "rbxassetid://82456689924026",
        "rbxassetid://79049379876529",
        "rbxassetid://120464871813363",
        "rbxassetid://124051597694314",
        "rbxassetid://93550354178294",
        "rbxassetid://77694597458568",
        "rbxassetid://120550304706787",
        "rbxassetid://79724512955023",
        "rbxassetid://126597398998342",
        "rbxassetid://86592163366625",
        "rbxassetid://109091184626714",
        "rbxassetid://71160277307993",
        "rbxassetid://101907082392130",
        "rbxassetid://71010705000100",
        "rbxassetid://83113444838899",
        "rbxassetid://82226168281449",
        "rbxassetid://94205449263792",
        "rbxassetid://73692191314245",
        "rbxassetid://89131889068753",
        "rbxassetid://106044773175523",
        "rbxassetid://92766673448350",
        "rbxassetid://99035738263930",
        "rbxassetid://90375437821315",
        "rbxassetid://78164568823781"
    },
    Seq_490 = {
        "rbxassetid://117005728578806",
        "rbxassetid://130294676452476",
        "rbxassetid://91326643479183",
        "rbxassetid://89750057630696",
        "rbxassetid://116831143232273",
        "rbxassetid://135435525279572",
        "rbxassetid://113192759106525",
        "rbxassetid://103056455013432",
        "rbxassetid://82343454269861",
        "rbxassetid://91636603804088",
        "rbxassetid://104344395256059",
        "rbxassetid://119947909952978",
        "rbxassetid://104964945138787",
        "rbxassetid://110441739976182",
        "rbxassetid://90944055091504",
        "rbxassetid://125617240940801",
        "rbxassetid://93096440354654",
        "rbxassetid://104763113774794",
        "rbxassetid://83999489992125",
        "rbxassetid://108023658164857",
        "rbxassetid://132414163602268",
        "rbxassetid://102072257799131",
        "rbxassetid://129952781950426",
        "rbxassetid://106244327826380",
        "rbxassetid://86160250724689",
        "rbxassetid://110634017183467",
        "rbxassetid://84727656841919",
        "rbxassetid://109591065006295",
        "rbxassetid://113103271373320",
        "rbxassetid://104052470360636",
        "rbxassetid://115737310960709",
        "rbxassetid://102659465142895",
        "rbxassetid://103368799708060",
        "rbxassetid://111408053639423",
        "rbxassetid://107453526427966",
        "rbxassetid://77073896278400",
        "rbxassetid://92069475350947",
        "rbxassetid://72705448072099",
        "rbxassetid://96818371808271",
        "rbxassetid://83565093453199",
        "rbxassetid://123190225097314",
        "rbxassetid://92431991941655",
        "rbxassetid://111489231510562",
        "rbxassetid://81930756798026",
        "rbxassetid://104955932892539",
        "rbxassetid://110747090630504"
    }
};

function v1.FirstEvent(u4) -- Line: 54
    -- upvalues: script_FrameEvents (copy), u3 (copy)
    local Char = u4.Char;
    local _ = Char == game.Players.LocalPlayer.Character;
    local _ = u4.CleanupTable;
    local RealAnim = u4.RealAnim;
    local Bind = u4.Bind;

    local function cancontinue() -- Line: 66
        -- upvalues: RealAnim (copy), Bind (copy)
        return RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent)) and true or false;
    end;

    local u5 = nil;
    local u6 = false;
    local u7 = nil;
    local u8 = nil;

    local function Clean() -- Line: 80
        -- upvalues: u6 (ref), u8 (ref), u5 (ref), u7 (ref)
        if not u6 then
            u6 = true;

            if u8 then
                u8:Destroy("");
            end;

            if u5 then
                u5:Disconnect();
            end;

            if u7 then
                u7();
            end;
        end;
    end;

    u5 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 98
        -- upvalues: Bind (copy), u6 (ref), u8 (ref), u5 (ref), u7 (ref)
        if not (Bind and Bind.Parent) then
            if not u6 then
                u6 = true;

                if u8 then
                    u8:Destroy("");
                end;

                if u5 then
                    u5:Disconnect();
                end;

                if u7 then
                    u7();
                end;
            end;

            return u5:Disconnect();
        end;
    end);
    task.delay(20, function() -- Line: 105
        -- upvalues: u6 (ref), u8 (ref), u5 (ref), u7 (ref)
        if not u6 then
            u6 = true;

            if u8 then
                u8:Destroy("");
            end;

            if u5 then
                u5:Disconnect();
            end;

            if u7 then
                u7();
            end;
        end;
    end);

    if not (RealAnim and (RealAnim.IsPlaying and (Bind and Bind.Parent))) then
        return;
    end;

    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local Workspace = game:GetService("Workspace");
    local Lighting = game:GetService("Lighting");
    local LocalPlayer = Players.LocalPlayer;
    local CurrentCamera = Workspace.CurrentCamera;
    local u9 = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
    local u10 = Char == LocalPlayer.Character;
    local u11 = {
        connections = {},
        animations = {},
        objects = {},
        tweens = {},
        particles = {},
        beams = {},
        trails = {},
        lights = {}
    };
    local u12 = false;
    local u13 = 0;
    local u14 = -1;
    local u15 = false;
    local u16 = nil;

    local function trackParticleEffect(p17) -- Line: 142
        -- upvalues: u11 (copy)
        if p17:IsA("ParticleEmitter") then
            table.insert(u11.particles, p17);

            return;
        end;

        if p17:IsA("Beam") then
            table.insert(u11.beams, p17);

            return;
        end;

        if p17:IsA("Trail") then
            table.insert(u11.trails, p17);

            return;
        end;

        if p17:IsA("PointLight") then
            table.insert(u11.lights, p17);
        end;
    end;

    local function executeFrameEvents(p18, u19) -- Line: 154
        -- upvalues: u14 (ref), script_FrameEvents (ref)
        local math_floor_ret = math.floor(p18 + 0.5);

        if u14 < 0 then
            u14 = math_floor_ret - 1;
        end;

        local v20 = u14 + 1;

        if u14 < math_floor_ret then
            u14 = math_floor_ret;
        end;

        for i = v20, math_floor_ret do
            local v21;

            if script_FrameEvents.frameEvents[i] then
                task.spawn(function() -- Line: 168
                    -- upvalues: script_FrameEvents (ref), i (copy), u19 (copy)
                    local success, result = pcall(script_FrameEvents.frameEvents[i], u19);

                    if not success then
                        warn("Frame event error at frame", i, ":", result);
                    end;
                end);
                v21 = i;
            else
                v21 = i;
            end;
        end;
    end;

    local function getCurrentFrame(p22) -- Line: 178
        return p22 * 60;
    end;

    local function interpolateValue(p23, p24, p25) -- Line: 182
        if not (p23 and next(p23)) then
            return nil;
        end;

        local v26 = nil;
        local v27 = nil;
        local v28 = nil;
        local v29 = nil;

        for i, v in pairs(p23) do
            if i <= p24 and (not v26 or v26 < i) then
                v28 = v;
                v26 = i;
            end;

            if p24 <= i and (not v27 or i < v27) then
                v29 = v;
                v27 = i;
            end;
        end;

        if v26 == v27 or not (v26 and v27) then
            return v28 or v29;
        end;

        local v30 = (p24 - v26) / (v27 - v26);

        if p25 == "Color3" then
            return v28:lerp(v29, v30);
        end;

        if p25 == "number" then
            return v28 + (v29 - v28) * v30;
        end;

        if p25 == "boolean" then
            return v29;
        end;

        return v29;
    end;

    local function updateBrightness(p31) -- Line: 220
        -- upvalues: script_FrameEvents (ref), interpolateValue (copy), Lighting (copy)
        if not script_FrameEvents.brightnessKeyframes then
            return;
        end;

        local v32 = interpolateValue(script_FrameEvents.brightnessKeyframes, p31, "number");

        if v32 then
            Lighting.Brightness = v32;
        end;
    end;

    local function updateColorCorrection(p33) -- Line: 229
        -- upvalues: script_FrameEvents (ref), u16 (ref), Lighting (copy), u11 (copy), interpolateValue (copy)
        if not script_FrameEvents.colorCorrectionKeyframes then
            return;
        end;

        if not u16 then
            u16 = Instance.new("ColorCorrectionEffect");
            u16.Name = "CutsceneColorCorrection";
            u16.Parent = Lighting;
            u11.objects[#u11.objects + 1] = u16;
        end;

        local colorCorrectionKeyframes = script_FrameEvents.colorCorrectionKeyframes;
        local v34 = colorCorrectionKeyframes.Brightness and interpolateValue(colorCorrectionKeyframes.Brightness, p33, "number");

        if v34 then
            u16.Brightness = v34;
        end;

        local v35 = colorCorrectionKeyframes.Contrast and interpolateValue(colorCorrectionKeyframes.Contrast, p33, "number");

        if v35 then
            u16.Contrast = v35;
        end;

        local v36 = colorCorrectionKeyframes.Saturation and interpolateValue(colorCorrectionKeyframes.Saturation, p33, "number");

        if v36 then
            u16.Saturation = v36;
        end;

        local v37 = colorCorrectionKeyframes.TintColor and interpolateValue(colorCorrectionKeyframes.TintColor, p33, "Color3");

        if v37 then
            u16.TintColor = v37;
        end;
    end;

    local function updateAmbient(p38) -- Line: 262
        -- upvalues: script_FrameEvents (ref), interpolateValue (copy), Lighting (copy)
        if not script_FrameEvents.ambientKeyframes then
            return;
        end;

        local v39 = script_FrameEvents.ambientKeyframes.Ambient and interpolateValue(script_FrameEvents.ambientKeyframes.Ambient, p38, "Color3");

        if v39 then
            Lighting.Ambient = v39;
        end;

        local v40 = script_FrameEvents.ambientKeyframes.OutdoorAmbient and interpolateValue(script_FrameEvents.ambientKeyframes.OutdoorAmbient, p38, "Color3");

        if v40 then
            Lighting.OutdoorAmbient = v40;
        end;
    end;

    local function updateHighlights(p41, p42, p43) -- Line: 276
        -- upvalues: script_FrameEvents (ref), interpolateValue (copy)
        if not script_FrameEvents.highlightKeyframes then
            return;
        end;

        if p43 and script_FrameEvents.highlightKeyframes.user then
            local user = script_FrameEvents.highlightKeyframes.user;

            if user.Enabled then
                local v44 = interpolateValue(user.Enabled, p42, "boolean");

                if v44 ~= nil then
                    p43.Enabled = v44;
                end;
            end;

            local v45 = user.OutlineTransparency and interpolateValue(user.OutlineTransparency, p42, "number");

            if v45 then
                p43.OutlineTransparency = v45;
            end;

            local v46 = user.OutlineColor and interpolateValue(user.OutlineColor, p42, "Color3");

            if v46 then
                p43.OutlineColor = v46;
            end;

            local v47 = user.FillTransparency and interpolateValue(user.FillTransparency, p42, "number");

            if v47 then
                p43.FillTransparency = v47;
            end;

            local v48 = user.FillColor and interpolateValue(user.FillColor, p42, "Color3");

            if v48 then
                p43.FillColor = v48;
            end;
        end;
    end;

    local function updateImageLabel(p49, p50) -- Line: 309
        -- upvalues: script_FrameEvents (ref), interpolateValue (copy)
        if not (p49 and (script_FrameEvents.imageKeyframes and script_FrameEvents.imageKeyframes.imagelabel)) then
            return;
        end;

        local imagelabel = script_FrameEvents.imageKeyframes.imagelabel;
        local v51 = imagelabel.ImageColor3 and interpolateValue(imagelabel.ImageColor3, p50, "Color3");

        if v51 then
            p49.ImageColor3 = v51;
        end;

        local v52 = imagelabel.ImageTransparency and interpolateValue(imagelabel.ImageTransparency, p50, "number");

        if v52 then
            p49.ImageTransparency = v52;
        end;
    end;

    u7 = function() -- Line: 325
        -- upvalues: u12 (ref), u15 (ref), u11 (copy), u10 (ref), CurrentCamera (copy), u9 (copy), u16 (ref)
        if u12 then
            return;
        end;

        u12 = true;
        u15 = false;
        local _ = game.Players.LocalPlayer.Character;

        for _, v in pairs(u11.connections) do
            if v then
                v:Disconnect();
            end;
        end;

        for _, v in pairs(u11.animations) do
            if v then
                v:Stop();
                v:Destroy();
            end;
        end;

        for _, v in pairs(u11.objects) do
            if v and v.Parent then
                v:Destroy();
            end;
        end;

        for _, v in pairs(u11.tweens) do
            if v then
                v:Cancel();
            end;
        end;

        for _, v in pairs(u11.particles) do
            if v and v.Parent then
                v.Enabled = false;
            end;
        end;

        for _, v in pairs(u11.beams) do
            if v and v.Parent then
                v.Enabled = false;
            end;
        end;

        for _, v in pairs(u11.trails) do
            if v and v.Parent then
                v.Enabled = false;
            end;
        end;

        for _, v in pairs(u11.lights) do
            if v and v.Parent then
                v.Enabled = false;
            end;
        end;

        if u10 then
            CurrentCamera.FieldOfView = u9;
        end;

        if u16 and u16.Parent then
            u16:Destroy();
            u16 = nil;
        end;

        u11.connections = {};
        u11.animations = {};
        u11.objects = {};
        u11.tweens = {};
        u11.particles = {};
        u11.beams = {};
        u11.trails = {};
        u11.lights = {};
        u12 = false;
    end;

    local function runCutscene() -- Line: 416
        -- upvalues: u15 (ref), u4 (copy), u10 (ref), u11 (copy), u3 (ref), u8 (ref), Char (copy), LocalPlayer (copy), u6 (ref), RunService (copy), u12 (ref), u13 (ref), interpolateValue (copy), script_FrameEvents (ref), CurrentCamera (copy), updateColorCorrection (copy), updateHighlights (copy), updateImageLabel (copy), executeFrameEvents (copy)
        if u15 then
            return;
        end;

        local v53 = {};
        local MobileJunk = game.Players.LocalPlayer.PlayerGui:FindFirstChild("MobileJunk");
        local ScreenGui = Instance.new("ScreenGui");
        game.Debris:AddItem(ScreenGui, 15);
        table.insert(u4.CleanupTable, ScreenGui);

        if u10 then
            ScreenGui.Name = "PreloadedAssets_" .. tostring(tick());
            ScreenGui.Parent = MobileJunk;
            u11.objects[#u11.objects + 1] = ScreenGui;

            for i, v in pairs(u3) do
                local Folder = Instance.new("Folder");
                Folder.Name = i;
                Folder.Parent = ScreenGui;
                v53[i] = {};
                local v54 = i;

                for _, v3 in ipairs(v) do
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.Image = v3;
                    ImageLabel.Size = UDim2.new(0, 8, 0, 8);
                    ImageLabel.Position = UDim2.new(0, 0, 0, 0);
                    ImageLabel.Visible = true;
                    ImageLabel.Parent = ScreenGui;
                    table.insert(v53[v54], ImageLabel);
                end;
            end;

            task.wait();
        end;

        local Highlight = Instance.new("Highlight");
        table.insert(u4.CleanupTable, Highlight);
        u8 = Highlight;
        Highlight.OutlineTransparency = 1;
        Highlight.FillTransparency = 1;
        Highlight.Parent = Char;
        game.Debris:AddItem(Highlight, 15);
        u11.objects[#u11.objects + 1] = Highlight;
        local v55;

        if u4.Char == game.Players.LocalPlayer.Character then
            v55 = Char:WaitForChild("CameraRigBeast", 2);
        else
            v55 = nil;
        end;

        if v55 then
            u11.objects[#u11.objects + 1] = v55;
        end;

        local v56 = script.VFX:Clone();

        for _, descendant in pairs(v56:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Transparency = 1;
            end;
        end;

        v56.Name = "VFX";
        v56:PivotTo(Char.HumanoidRootPart.CFrame * CFrame.new(0, -3, 0));
        v56.Parent = workspace.Thrown;
        u11.objects[#u11.objects + 1] = v56;
        v56.HeadFx.CharWeld.Part0 = Char:WaitForChild("Head");
        v56.HeadFx.CharWeld.Part1 = v56.HeadFx;
        v56.HeadFx.Transparency = 1;
        local v57;

        if u10 then
            local v58 = script.Misc.BackgroundUI:Clone();
            v58.Parent = LocalPlayer.PlayerGui;
            u11.objects[#u11.objects + 1] = v58;
            v57 = v58:FindFirstChild("ImageLabel");
        else
            v57 = nil;
        end;

        if v55 then
            v55:WaitForChild("AnimationController");
        end;

        local u59 = {
            user = u4.RealAnim
        };
        local u60 = {
            character = Char,
            cameraRig = v55,
            vfx = v56,
            backgroundImage = v57,
            PreloadedImages = v53
        };

        for _, v in pairs(u59) do
            v:Play();
        end;

        u15 = true;

        if v55 then
            for _, v in pairs(v55.AnimationController:GetPlayingAnimationTracks()) do
                u59.cutscene = v;
            end;
        end;

        task.delay(6, function() -- Line: 532
            -- upvalues: u6 (ref), u10 (ref)
            if not u6 and u10 then
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = 5,
                    Last = 2
                });
            end;
        end);
        u11.connections.renderStepped = RunService.RenderStepped:Connect(function() -- Line: 542
            -- upvalues: u12 (ref), u59 (copy), u13 (ref), interpolateValue (ref), script_FrameEvents (ref), u10 (ref), CurrentCamera (ref), updateColorCorrection (ref), updateHighlights (ref), Char (ref), Highlight (copy), updateImageLabel (ref), u60 (copy), executeFrameEvents (ref)
            if u12 then
                return;
            end;

            u13 = u59.user.TimePosition * 60;
            local v61 = interpolateValue(script_FrameEvents.fovKeyframes, u13, "number");

            if v61 and u10 then
                CurrentCamera.FieldOfView = v61;
            end;

            if u10 then
                updateColorCorrection(u13);
            end;

            if u10 then
                updateHighlights(Char, u13, Highlight);
                updateImageLabel(u60.backgroundImage, u13);
            end;

            executeFrameEvents(u13, u60);
        end);
    end;

    u11.connections.playerRemoving = Players.PlayerRemoving:Connect(function(p62) -- Line: 567
        -- upvalues: LocalPlayer (copy), u7 (ref)
        if p62 == LocalPlayer then
            u7();
        end;
    end);
    runCutscene();
    wait(20);

    if not u6 then
        u6 = true;

        if u8 then
            u8:Destroy("");
        end;

        if u5 then
            u5:Disconnect();
        end;

        if u7 then
            u7();
        end;
    end;
end;

return v1;