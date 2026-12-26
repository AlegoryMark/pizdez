-- ModuleScript: CosmicLandbubble
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/CosmicLandbubble

-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local BoatTween = require(game.ReplicatedStorage.library.BoatTween);
local u1 = {
    textureSets = {
        {
            "rbxassetid://82272667989004",
            "rbxassetid://70751280480079",
            "rbxassetid://98190726362117",
            "rbxassetid://70801889174257",
            "rbxassetid://125120985216966",
            "rbxassetid://97680216999194",
            "rbxassetid://82267602166604",
            "rbxassetid://138822569973938",
            "rbxassetid://119986190388914",
            "rbxassetid://133975577661950",
            "rbxassetid://75604522934609",
            "rbxassetid://109650050879015",
            "rbxassetid://124216880588190",
            "rbxassetid://128518612594329",
            "rbxassetid://123339365239748",
            "rbxassetid://75354859065634",
            "rbxassetid://123310271014663",
            "rbxassetid://71081303352556",
            "rbxassetid://84526856791125",
            "rbxassetid://117494496026003",
            "rbxassetid://133062688236673",
            "rbxassetid://73291453821002",
            "rbxassetid://118560633423776",
            "rbxassetid://76796371988581",
            "rbxassetid://131112675589739",
            "rbxassetid://80149530690169",
            "rbxassetid://99342505689922",
            "rbxassetid://103616849087727",
            "rbxassetid://127618705687441",
            "rbxassetid://122039866245597",
            "rbxassetid://97219151743474",
            "rbxassetid://92867067341539",
            "rbxassetid://99371008011506",
            "rbxassetid://111104111500965",
            "rbxassetid://130231896034010",
            "rbxassetid://87944297255714",
            "rbxassetid://115774342322397",
            "rbxassetid://81062566914013",
            "rbxassetid://98235402921392",
            "rbxassetid://87938404258172",
            "rbxassetid://97218824270065",
            "rbxassetid://76807888197563",
            "rbxassetid://108137513655014",
            "rbxassetid://77316433262614",
            "rbxassetid://98517011694696",
            "rbxassetid://104410486891209",
            "rbxassetid://121186948377845",
            "rbxassetid://76203639876578",
            "rbxassetid://79391356991333",
            "rbxassetid://77080346867389",
            "rbxassetid://107165771283188",
            "rbxassetid://121975282057575",
            "rbxassetid://129708953229624",
            "rbxassetid://100368561553929",
            "rbxassetid://90131776294602",
            "rbxassetid://137639406436386",
            "rbxassetid://119052413696488",
            "rbxassetid://112629453305874",
            "rbxassetid://107697608303893",
            "rbxassetid://110786461548832",
            "rbxassetid://110493656431194",
            "rbxassetid://113053564509185",
            "rbxassetid://84551375738587",
            "rbxassetid://73482312343479",
            "rbxassetid://90943890963029",
            "rbxassetid://117176352518654",
            "rbxassetid://116152388559541",
            "rbxassetid://97141842759651",
            "rbxassetid://115023854343831",
            "rbxassetid://76835644096262",
            "rbxassetid://89152871346982",
            "rbxassetid://76987190108782",
            "rbxassetid://71599279944791",
            "rbxassetid://88040965822945",
            "rbxassetid://96246032251902",
            "rbxassetid://126257323669187",
            "rbxassetid://84383549195983",
            "rbxassetid://84384112242877",
            "rbxassetid://129451648067488",
            "rbxassetid://122750779072010",
            "rbxassetid://102341487321099",
            "rbxassetid://84136001049827",
            "rbxassetid://133014304160816",
            "rbxassetid://132194345888111",
            "rbxassetid://81172761083975",
            "rbxassetid://127391935368862",
            "rbxassetid://139630396889153",
            "rbxassetid://101727112338014",
            "rbxassetid://140607782241748",
            "rbxassetid://140358196795230",
            "rbxassetid://123980219190580",
            "rbxassetid://131718809243473",
            "rbxassetid://80658945062027",
            "rbxassetid://124754120633218",
            "rbxassetid://100010066839682",
            "rbxassetid://110242505367472",
            "rbxassetid://123122855707872",
            "rbxassetid://86097216761832",
            "rbxassetid://72214085343505",
            "rbxassetid://106866269613127",
            "rbxassetid://74483919748483",
            "rbxassetid://104826756654081",
            "rbxassetid://72235811434874",
            "rbxassetid://85960715185927",
            "rbxassetid://85528352932228",
            "rbxassetid://122457637986044",
            "rbxassetid://106459321794657",
            "rbxassetid://80411853401060",
            "rbxassetid://98434811421299",
            "rbxassetid://121294402576041",
            "rbxassetid://125487926616529",
            "rbxassetid://93597944058581",
            "rbxassetid://127644089831307",
            "rbxassetid://76100512301143",
            "rbxassetid://126583879335892",
            "rbxassetid://104869448144405",
            "rbxassetid://127159777122852",
            "rbxassetid://86699141536977",
            "rbxassetid://86977107727187",
            "rbxassetid://103473493492630",
            "rbxassetid://119034675670077",
            "rbxassetid://99821375564849",
            "rbxassetid://123158177628640",
            "rbxassetid://114442203225613",
            "rbxassetid://75570560804439",
            "rbxassetid://102787542792591",
            "rbxassetid://104711214174455",
            "rbxassetid://126320815559120",
            "rbxassetid://74797784405981",
            "rbxassetid://87091155490623",
            "rbxassetid://113433343442667",
            "rbxassetid://137027832060322",
            "rbxassetid://126062475867074",
            "rbxassetid://137099592361383",
            "rbxassetid://84231873602166",
            "rbxassetid://87154919066254",
            "rbxassetid://73069013722518",
            "rbxassetid://116502188059413",
            "rbxassetid://138540400953308",
            "rbxassetid://75254666779431",
            "rbxassetid://136984004862732",
            "rbxassetid://81687989734820",
            "rbxassetid://140227036838781",
            "rbxassetid://77745191253348",
            "rbxassetid://119687538317109",
            "rbxassetid://91347248770262",
            "rbxassetid://124325800167688",
            "rbxassetid://70908368046105",
            "rbxassetid://86559568709239",
            "rbxassetid://139659557957522",
            "rbxassetid://117674247050167"
        },
        {
            "rbxassetid://98344221603539",
            "rbxassetid://117360468982820",
            "rbxassetid://83574111170889",
            "rbxassetid://70412829081903",
            "rbxassetid://81108846322681",
            "rbxassetid://139847026847996",
            "rbxassetid://97233066288752",
            "rbxassetid://90493320682069",
            "rbxassetid://104494560375893",
            "rbxassetid://140552176976983",
            "rbxassetid://78739708752352",
            "rbxassetid://122187059241577",
            "rbxassetid://94051777957929",
            "rbxassetid://103274747729938",
            "rbxassetid://70506289981500",
            "rbxassetid://106157256939063",
            "rbxassetid://89719691518245",
            "rbxassetid://122764647679299",
            "rbxassetid://136838928264849",
            "rbxassetid://80979222433087",
            "rbxassetid://117800291364865",
            "rbxassetid://82113707865112",
            "rbxassetid://118628904936398",
            "rbxassetid://101779970990565",
            "rbxassetid://124341400560389",
            "rbxassetid://136381315911756",
            "rbxassetid://135539215134050",
            "rbxassetid://125783659086803",
            "rbxassetid://137650120887053",
            "rbxassetid://99731978503959",
            "rbxassetid://103509954144195",
            "rbxassetid://118675092715356",
            "rbxassetid://117478912904574",
            "rbxassetid://139726627840011",
            "rbxassetid://104638323311624",
            "rbxassetid://72010238133381",
            "rbxassetid://89918707327391",
            "rbxassetid://137387277798973",
            "rbxassetid://101834209281819",
            "rbxassetid://128700496689518",
            "rbxassetid://111079880419673",
            "rbxassetid://80976697273339",
            "rbxassetid://78486550049021",
            "rbxassetid://131155434846532",
            "rbxassetid://75085948730795",
            "rbxassetid://102615468735055",
            "rbxassetid://72222680811955",
            "rbxassetid://140496075846448",
            "rbxassetid://95935476053587",
            "rbxassetid://89338618139310",
            "rbxassetid://105236142439567",
            "rbxassetid://121934279559581",
            "rbxassetid://96599801566999",
            "rbxassetid://74438600949837",
            "rbxassetid://107622077253552",
            "rbxassetid://89238714392317",
            "rbxassetid://96081192137055",
            "rbxassetid://77353590875404",
            "rbxassetid://102730637322791",
            "rbxassetid://99720750241266"
        },
        {
            "rbxassetid://102076574687689",
            "rbxassetid://121411766794715",
            "rbxassetid://76458950657565",
            "rbxassetid://98850572867237",
            "rbxassetid://94170465167440",
            "rbxassetid://138231490490339",
            "rbxassetid://89297248564133",
            "rbxassetid://75480238946202",
            "rbxassetid://77687099857384",
            "rbxassetid://127846614266421",
            "rbxassetid://114535695567731",
            "rbxassetid://128002541378836",
            "rbxassetid://95663741556226",
            "rbxassetid://82027925130657",
            "rbxassetid://131980282136607",
            "rbxassetid://116516515139462",
            "rbxassetid://75880490383635",
            "rbxassetid://83996579499690",
            "rbxassetid://139797712291721",
            "rbxassetid://116337658793123",
            "rbxassetid://129098030477237",
            "rbxassetid://108402711692505",
            "rbxassetid://105320373847226",
            "rbxassetid://108212414284628",
            "rbxassetid://136532762206237",
            "rbxassetid://111349352089534",
            "rbxassetid://137578243296347",
            "rbxassetid://106830280405146",
            "rbxassetid://135948755541107",
            "rbxassetid://75987679596457",
            "rbxassetid://97383611307583",
            "rbxassetid://85564935150241",
            "rbxassetid://90831796549162",
            "rbxassetid://95542344648045",
            "rbxassetid://117322923422725",
            "rbxassetid://116200316086328",
            "rbxassetid://105899476015437",
            "rbxassetid://128543923520741",
            "rbxassetid://126945151100668",
            "rbxassetid://111556831256580",
            "rbxassetid://80252698920929",
            "rbxassetid://89316175268105",
            "rbxassetid://80411220501420",
            "rbxassetid://136095998482123",
            "rbxassetid://75389736700953",
            "rbxassetid://102407216069962",
            "rbxassetid://95088013122443",
            "rbxassetid://106484796252152",
            "rbxassetid://133895251984650",
            "rbxassetid://127681469276737",
            "rbxassetid://139748088019782",
            "rbxassetid://101523515591471",
            "rbxassetid://89581951981525",
            "rbxassetid://93409421484734",
            "rbxassetid://132943631977852",
            "rbxassetid://73646328402530",
            "rbxassetid://82904993308058",
            "rbxassetid://121051023210744",
            "rbxassetid://98156968647566",
            "rbxassetid://80056375657779",
            "rbxassetid://105340655307154",
            "rbxassetid://120004089261169",
            "rbxassetid://102291823268582",
            "rbxassetid://119747414536425",
            "rbxassetid://128677693552245",
            "rbxassetid://96212273722946",
            "rbxassetid://112009735605270",
            "rbxassetid://78674961583819",
            "rbxassetid://124936140945380",
            "rbxassetid://118401213663653",
            "rbxassetid://122202214568773",
            "rbxassetid://84864640169662",
            "rbxassetid://125819577617474",
            "rbxassetid://78735810170614",
            "rbxassetid://126202609755396",
            "rbxassetid://71265021987896",
            "rbxassetid://90432849704377",
            "rbxassetid://97651950845072",
            "rbxassetid://130887769974584",
            "rbxassetid://83386393236677",
            "rbxassetid://80041125401892",
            "rbxassetid://102731303116056",
            "rbxassetid://78324295701661",
            "rbxassetid://110766979661014",
            "rbxassetid://90180076523489",
            "rbxassetid://121049193337820",
            "rbxassetid://75626778259569",
            "rbxassetid://85608931762321",
            "rbxassetid://103981216541388",
            "rbxassetid://92246643978417",
            "rbxassetid://99596684225296",
            "rbxassetid://103240316472352",
            "rbxassetid://100612365520714",
            "rbxassetid://114470749478346",
            "rbxassetid://100144932036276",
            "rbxassetid://123763881133466",
            "rbxassetid://76419429210462",
            "rbxassetid://99611856244614",
            "rbxassetid://140489038785501",
            "rbxassetid://72328530068790",
            "rbxassetid://130024473148556",
            "rbxassetid://89375264459384",
            "rbxassetid://121359780083770",
            "rbxassetid://105672013194831",
            "rbxassetid://93321803925236",
            "rbxassetid://101880815281736",
            "rbxassetid://123396355332854",
            "rbxassetid://109445427326948",
            "rbxassetid://103899056324790",
            "rbxassetid://87903180013426",
            "rbxassetid://112043732056522",
            "rbxassetid://116053019649333",
            "rbxassetid://130608434488219",
            "rbxassetid://119683412734531",
            "rbxassetid://125810672741081",
            "rbxassetid://83261140210121",
            "rbxassetid://117699132434754",
            "rbxassetid://107921942830603",
            "rbxassetid://84501533631347",
            "rbxassetid://138192458622367",
            "rbxassetid://101162854809306",
            "rbxassetid://94431385064026",
            "rbxassetid://108518225337399",
            "rbxassetid://104432960859287",
            "rbxassetid://95179093478798",
            "rbxassetid://128000068336362",
            "rbxassetid://73870025230373",
            "rbxassetid://98012885405597",
            "rbxassetid://126955265446832",
            "rbxassetid://131156142738370",
            "rbxassetid://134512132542276",
            "rbxassetid://105154350756761",
            "rbxassetid://104443156403537",
            "rbxassetid://126048321732968",
            "rbxassetid://84951927016260",
            "rbxassetid://74344371976544",
            "rbxassetid://104192275107891",
            "rbxassetid://70940759070264",
            "rbxassetid://131018519847543",
            "rbxassetid://103750987339610",
            "rbxassetid://73271829274792",
            "rbxassetid://109729880111366",
            "rbxassetid://94826669111744",
            "rbxassetid://133986778148281",
            "rbxassetid://116115917669401",
            "rbxassetid://117240033880506",
            "rbxassetid://93113371760359",
            "rbxassetid://127406812020241",
            "rbxassetid://107623801094242",
            "rbxassetid://110361988931175",
            "rbxassetid://111894484959220"
        },
        {
            "rbxassetid://130571670328348",
            "rbxassetid://82431193240883",
            "rbxassetid://120493685313366",
            "rbxassetid://108904158749050",
            "rbxassetid://115389855661790",
            "rbxassetid://103471761818632",
            "rbxassetid://118585987578183",
            "rbxassetid://87565656002306",
            "rbxassetid://110475173116324",
            "rbxassetid://87023597396845",
            "rbxassetid://133633058632782",
            "rbxassetid://127734320808149",
            "rbxassetid://138023268019050",
            "rbxassetid://115782475043794",
            "rbxassetid://138859055487625",
            "rbxassetid://121014665969002",
            "rbxassetid://95433412764784",
            "rbxassetid://115715928553804",
            "rbxassetid://87201852536103",
            "rbxassetid://100849599969557",
            "rbxassetid://132872090224859",
            "rbxassetid://80587187928469",
            "rbxassetid://95637318496023",
            "rbxassetid://98845976577389",
            "rbxassetid://90485629195830",
            "rbxassetid://107990394647156",
            "rbxassetid://111844273321207",
            "rbxassetid://80795715218615",
            "rbxassetid://78998239565387",
            "rbxassetid://98547274492547",
            "rbxassetid://128677620373885",
            "rbxassetid://73192235252859",
            "rbxassetid://133251656753280",
            "rbxassetid://83415779146247",
            "rbxassetid://100539007634924",
            "rbxassetid://85614010253977",
            "rbxassetid://87149751629334",
            "rbxassetid://75789723962539",
            "rbxassetid://127898070394335",
            "rbxassetid://100671655614724",
            "rbxassetid://103587503450964",
            "rbxassetid://135154291068647",
            "rbxassetid://91619354454641",
            "rbxassetid://125073997294499",
            "rbxassetid://117740829148861",
            "rbxassetid://123641701895217",
            "rbxassetid://71074061769622",
            "rbxassetid://108598267649560",
            "rbxassetid://116625367176295",
            "rbxassetid://116635186000887",
            "rbxassetid://102303255629024",
            "rbxassetid://81295886732549",
            "rbxassetid://123984034595294",
            "rbxassetid://70769516093108",
            "rbxassetid://124493177049969",
            "rbxassetid://129378066205338",
            "rbxassetid://134678617852265",
            "rbxassetid://135888252038461",
            "rbxassetid://92192953743814",
            "rbxassetid://133441718034156",
            "rbxassetid://96678240824161",
            "rbxassetid://95174586385763",
            "rbxassetid://80394846235321",
            "rbxassetid://132314741340223",
            "rbxassetid://92413818570176",
            "rbxassetid://76751560279209",
            "rbxassetid://77134604617869",
            "rbxassetid://77518753114525",
            "rbxassetid://96479013684458",
            "rbxassetid://98310258167331",
            "rbxassetid://129141941352655",
            "rbxassetid://132039610083873",
            "rbxassetid://86820858510538",
            "rbxassetid://130232748136898",
            "rbxassetid://125996697345867",
            "rbxassetid://133884834159448",
            "rbxassetid://140244923777152",
            "rbxassetid://111996368441268",
            "rbxassetid://73826548415977",
            "rbxassetid://137330965940882",
            "rbxassetid://126592845034493",
            "rbxassetid://122467841180239",
            "rbxassetid://120696812545347",
            "rbxassetid://72690830178017",
            "rbxassetid://101846237207926",
            "rbxassetid://135744822328992",
            "rbxassetid://121490221814482",
            "rbxassetid://137421525085602",
            "rbxassetid://101792705550693",
            "rbxassetid://136455919414392",
            "rbxassetid://126729447360394",
            "rbxassetid://76583777450894",
            "rbxassetid://107521826381871",
            "rbxassetid://135419009553654",
            "rbxassetid://117449871038794",
            "rbxassetid://121892796259360",
            "rbxassetid://118097100090830",
            "rbxassetid://108700646351309",
            "rbxassetid://86087228295138",
            "rbxassetid://115839356817166",
            "rbxassetid://129743724953076",
            "rbxassetid://86916522354021",
            "rbxassetid://139617450234492",
            "rbxassetid://87247454210534",
            "rbxassetid://126538621007130",
            "rbxassetid://73540594774380",
            "rbxassetid://73232095614354",
            "rbxassetid://129632108757715",
            "rbxassetid://104908440955508",
            "rbxassetid://104588750813790",
            "rbxassetid://115654312748692",
            "rbxassetid://81439294127341",
            "rbxassetid://108533951217909",
            "rbxassetid://95731025189118",
            "rbxassetid://122509996865935",
            "rbxassetid://101596475479573",
            "rbxassetid://72220085203351",
            "rbxassetid://127282232782090",
            "rbxassetid://91035050289054",
            "rbxassetid://82230011608687",
            "rbxassetid://97658401997509",
            "rbxassetid://109187201705410",
            "rbxassetid://126597687114480",
            "rbxassetid://113126198035709",
            "rbxassetid://128255069978083",
            "rbxassetid://79731005775208",
            "rbxassetid://92256041173259",
            "rbxassetid://131881835894162",
            "rbxassetid://128850129357671",
            "rbxassetid://131185534791960",
            "rbxassetid://101579875056526",
            "rbxassetid://80610285221941",
            "rbxassetid://96189658286056",
            "rbxassetid://119947659381754",
            "rbxassetid://131996659269732",
            "rbxassetid://119189697383897",
            "rbxassetid://97553921929851",
            "rbxassetid://78528457222218",
            "rbxassetid://80645283129127",
            "rbxassetid://128498407531366",
            "rbxassetid://100512192151991",
            "rbxassetid://102102346014756",
            "rbxassetid://97028428606415",
            "rbxassetid://89696972770312",
            "rbxassetid://119249861484289",
            "rbxassetid://137395043725679",
            "rbxassetid://125335481247388",
            "rbxassetid://75943120394588",
            "rbxassetid://131988216451979",
            "rbxassetid://103470333829332",
            "rbxassetid://127494730670021"
        },
        {
            "rbxassetid://74311875289837",
            "rbxassetid://103270366690984",
            "rbxassetid://135532526750661",
            "rbxassetid://122936765882650",
            "rbxassetid://82144204063811",
            "rbxassetid://86000243855827",
            "rbxassetid://125936949663322",
            "rbxassetid://131897550051798",
            "rbxassetid://134296386329413",
            "rbxassetid://103789444325858",
            "rbxassetid://129222002466708",
            "rbxassetid://84407039306891",
            "rbxassetid://104627170078801",
            "rbxassetid://129464255771660",
            "rbxassetid://120938215940935",
            "rbxassetid://118484709038436",
            "rbxassetid://107719102285894",
            "rbxassetid://92504059692391",
            "rbxassetid://138968778583825",
            "rbxassetid://79551798509941",
            "rbxassetid://99929723242872",
            "rbxassetid://137271991439759",
            "rbxassetid://73828730868791",
            "rbxassetid://119983165083566",
            "rbxassetid://90221452046279",
            "rbxassetid://116922072147805",
            "rbxassetid://95359569239738",
            "rbxassetid://91524383863476",
            "rbxassetid://99385677768462",
            "rbxassetid://125324378185803",
            "rbxassetid://107411486310646",
            "rbxassetid://114532421936162",
            "rbxassetid://105553051105774",
            "rbxassetid://119749508491420",
            "rbxassetid://135946457350348",
            "rbxassetid://77951597055511",
            "rbxassetid://103843727875301",
            "rbxassetid://76692424359485",
            "rbxassetid://98999607191311",
            "rbxassetid://95412118509448",
            "rbxassetid://110467039888047",
            "rbxassetid://98062222667113",
            "rbxassetid://112399865176375",
            "rbxassetid://99102123316793",
            "rbxassetid://125224706291889",
            "rbxassetid://119400245508690",
            "rbxassetid://101889554685063",
            "rbxassetid://83203877526503",
            "rbxassetid://103758223652123",
            "rbxassetid://76856688727947",
            "rbxassetid://70590789947731",
            "rbxassetid://72624739935191",
            "rbxassetid://126962292640294"
        },
        {
            "rbxassetid://86200710080637",
            "rbxassetid://122800575056613",
            "rbxassetid://89637095670307",
            "rbxassetid://135149930890388",
            "rbxassetid://127460183320825",
            "rbxassetid://98782995697818",
            "rbxassetid://133465350742248",
            "rbxassetid://108716631470405",
            "rbxassetid://74622240022421",
            "rbxassetid://84128503771992",
            "rbxassetid://110575459865442",
            "rbxassetid://84705226108696",
            "rbxassetid://77017196023501",
            "rbxassetid://130153185491916",
            "rbxassetid://82682438929227",
            "rbxassetid://77240507855766",
            "rbxassetid://124947534839906",
            "rbxassetid://79859018091735",
            "rbxassetid://99295815897903",
            "rbxassetid://139095782439349",
            "rbxassetid://139928796963384",
            "rbxassetid://102430847460960",
            "rbxassetid://118016270865486",
            "rbxassetid://134495945725888",
            "rbxassetid://134068263948155",
            "rbxassetid://96567667467556",
            "rbxassetid://97438361113114",
            "rbxassetid://98903802016034",
            "rbxassetid://80587180659752",
            "rbxassetid://114580634510315",
            "rbxassetid://74082020191830",
            "rbxassetid://92614960350321",
            "rbxassetid://71655521391322",
            "rbxassetid://138829803204159",
            "rbxassetid://99076883127418",
            "rbxassetid://76905605973580",
            "rbxassetid://98174934154355",
            "rbxassetid://113292927745038",
            "rbxassetid://90690579758380",
            "rbxassetid://104544771301340"
        }
    }
};
local ContentProvider = game:GetService("ContentProvider");

function u1.preload(p2, p3, p4) -- Line: 637
    -- upvalues: u1 (copy), ContentProvider (copy)
    local u5 = u1.textureSets[p2];

    if type(u5) ~= "table" or #u5 == 0 then
        return {};
    end;

    if p4 and p4[p2] then
        return u5;
    end;

    if p4 then
        p4[p2] = true;
    end;

    local u6 = nil;
    u6 = task.spawn(function() -- Line: 644
        -- upvalues: u5 (copy), ContentProvider (ref), u6 (ref)
        local table_create_ret = table.create(#u5);

        for i = 1, #u5 do
            local Decal = Instance.new("Decal");
            Decal.Texture = u5[i];
            table_create_ret[i] = Decal;
            local _ = i;
        end;

        pcall(ContentProvider.PreloadAsync, ContentProvider, table_create_ret);

        for i = 1, #table_create_ret do
            local v7;

            if table_create_ret[i] then
                table_create_ret[i]:Destroy();
                v7 = i;
            else
                v7 = i;
            end;
        end;

        u6 = nil;
    end);

    if p3 then
        p3:giveTask(function() -- Line: 659
            -- upvalues: u6 (ref)
            if u6 then
                pcall(task.cancel, u6);
            end;
        end);
    end;

    return u5;
end;

function u1.animate(u8, u9, p10, p11, u12, u13, p14, p15) -- Line: 667
    -- upvalues: u1 (copy), RunService (copy)
    local u16 = u1.preload(p11, p14, p15);
    local u17 = #u16;

    if u17 == 0 then
        return nil;
    end;

    local u18 = 1;
    local math_max_ret = math.max(1 / p10, 0.016666666666666666);
    local u19 = 0;
    local u20 = nil;
    u20 = RunService.Heartbeat:Connect(function(p21) -- Line: 677
        -- upvalues: u19 (ref), math_max_ret (copy), u13 (copy), u18 (ref), u17 (copy), u16 (copy), u20 (ref), u12 (copy), u8 (copy), u9 (copy)
        u19 = u19 + p21;

        if u19 < math_max_ret then
            return;
        end;

        u19 = u19 - math_max_ret;

        if u13 then
            u18 = math.random(1, u17);
        end;

        local v22 = u16[u18];

        if v22 == nil then
            u20:Disconnect();

            return;
        end;

        if u12 then
            u12.TextureId = v22;
        else
            u8.Texture = v22;
        end;

        if not u13 then
            if u9 then
                u18 = u18 % u17 + 1;

                return;
            end;

            u18 = u18 + 1;

            if u17 < u18 then
                u20:Disconnect();
            end;
        end;
    end);

    if p14 then
        p14:giveTask(u20);
    end;

    return u20;
end;

local Maid = require(game.ReplicatedStorage.library.Maid);
local Thrown = workspace:WaitForChild("Thrown");
local PlayTween = require(game.ReplicatedStorage.library).PlayTween;

local function emitEffects(p23, p24, p25) -- Line: 727
    -- upvalues: TweenService (copy), BoatTween (copy)
    local u26 = p24 or 1;

    for _, descendant in p23:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            task.spawn(function() -- Line: 733
                -- upvalues: descendant (copy), u26 (ref)
                local v27 = (descendant:GetAttribute("EmitDelay") or 0) * u26;
                local v28 = descendant:GetAttribute("EmitCount") or 0;
                local Attribute = descendant:GetAttribute("EmitDuration");

                if not Attribute or Attribute <= 0 then
                    task.wait(v27);
                    descendant:Emit(v28);

                    return;
                end;

                descendant.Enabled = true;
                task.wait(Attribute * u26);
                descendant.Enabled = false;
            end);
        elseif descendant:IsA("PointLight") and descendant.Name == "SpecialLight" then
            task.spawn(function() -- Line: 749
                -- upvalues: descendant (copy), u26 (ref), TweenService (ref)
                descendant.Enabled = true;
                local v29 = descendant:GetAttribute("Brightness") or descendant.Brightness;
                local v30 = descendant:GetAttribute("Range") or descendant.Range;
                local v31 = (descendant:GetAttribute("Tween") or 0.2) * u26;
                TweenService:Create(descendant, TweenInfo.new(v31, Enum.EasingStyle.Sine), {
                    Brightness = v29,
                    Range = v30
                }):Play();
            end);
        elseif descendant:IsA("Beam") then
            task.spawn(function() -- Line: 761
                -- upvalues: descendant (copy), u26 (ref), BoatTween (ref)
                local v32 = (descendant:GetAttribute("EmitDelay") or 0) * u26;
                local v33 = (descendant:GetAttribute("EmitDuration") or 0.5) * u26;
                local u34 = 0.25 * u26;
                local Transparency = descendant.Transparency;
                task.wait(v32);
                descendant.Transparency = NumberSequence.new(1);
                descendant.Enabled = true;
                local u35 = BoatTween:Create(descendant, {
                    EasingStyle = "Sine",
                    EasingDirection = "In",
                    Time = v33 / 2,
                    Goal = {
                        Transparency = Transparency
                    }
                });
                u35:Play();
                u35.Completed:Connect(function() -- Line: 778
                    -- upvalues: u35 (copy)
                    u35:Destroy();
                end);
                task.delay(v33 / 2, function() -- Line: 780
                    -- upvalues: BoatTween (ref), descendant (ref), u34 (copy)
                    local u36 = BoatTween:Create(descendant, {
                        EasingStyle = "Sine",
                        EasingDirection = "Out",
                        Time = u34,
                        Goal = {
                            Transparency = NumberSequence.new(1)
                        }
                    });
                    u36:Play();
                    u36.Completed:Connect(function() -- Line: 788
                        -- upvalues: u36 (copy)
                        u36:Destroy();
                    end);
                end);
            end);
        end;
    end;
end;

local function spawnRocks(p37, p38, u39, p40) -- Line: 799
    -- upvalues: Debris (copy), RunService (copy)
    local Children = script.Debris2:GetChildren();
    local table_create_ret = table.create(p38);

    for i = 1, p38 do
        local v41 = Children[math.random(#Children)]:Clone();
        v41.Parent = workspace;
        local math_random_ret = math.random(-360, 360);
        local math_random_ret2 = math.random(-360, 360);
        v41.Orientation = Vector3.new(math_random_ret, math_random_ret2, math.random(-360, 360));
        Debris:AddItem(v41, p40 + 1);
        table_create_ret[i] = {
            radius = 0,
            inst = v41,
            angle = math.rad(360 / p38 * i),
            finalRadius = math.random(10, 16),
            phase = math.random() * 2 * 3.141592653589793,
            rotSpeed = math.random(50, 150),
            baseY = math.random(1, 10)
        };
        local _ = i;
    end;

    p37:giveTask(RunService.RenderStepped:Connect(function(p42) -- Line: 833
        -- upvalues: table_create_ret (copy), u39 (copy)
        local v43 = tick();

        for i = 1, #table_create_ret do
            local v44 = table_create_ret[i];
            local inst = v44.inst;
            local v45;

            if inst.Parent then
                local v46 = v44.angle + -3 * p42;
                local math_min_ret = math.min(v44.radius + 1500 * p42, v44.finalRadius);
                v44.angle = v46;
                v44.radius = math_min_ret;
                local v47 = math.cos(v46) * math_min_ret;
                local v48 = math.sin(v43 * 2 + v44.phase) * v44.baseY;
                local v49 = math.sin(v46) * math_min_ret;
                inst.Position = u39 * Vector3.new(v47, v48, v49);
                inst.Orientation = inst.Orientation + Vector3.new(0, v44.rotSpeed * p42, 0);
                v45 = i;
            else
                v45 = i;
            end;
        end;
    end));
    p37:giveTask(function() -- Line: 861
        -- upvalues: table_create_ret (copy)
        for i = 1, #table_create_ret do
            local inst = table_create_ret[i].inst;
            local v50;

            if inst and inst.Parent then
                inst:Destroy();
                v50 = i;
            else
                v50 = i;
            end;
        end;
    end);
end;

local v51 = {};
v51.__index = v51;

function v51.Attack(p52, p53) -- Line: 877
    -- upvalues: Maid (copy), Thrown (copy), u1 (copy), TweenService (copy), RunService (copy), spawnRocks (copy), PlayTween (copy)
    local HumanoidRootPart = p53.HumanoidRootPart;
    local _ = p53.Humanoid.Animator;
    local CurrentCamera = game.Workspace.CurrentCamera;
    local u54 = Maid.new();
    local u55 = {};
    local u56 = u54:give(Instance.new("Folder"));
    u56.Name = "Cutscene";
    u56.Parent = Thrown;
    u54:giveTask(function() -- Line: 910
    end);
    u54:give(script.PointLight:Clone()).Parent = HumanoidRootPart;
    local u57 = u54:give(script.Domain:Clone());
    u57.Parent = u56;
    u57:PivotTo(HumanoidRootPart.CFrame);
    local u58 = u54:give(script.FractalDomain:Clone());
    u58.Parent = u56;
    u58:PivotTo(HumanoidRootPart.CFrame);
    local u59 = u54:give(script.Cameffects:Clone());
    u59.Parent = u56;
    local u60 = u1.animate(u57.Decal, true, 151, 1, nil, nil, u54, u55);
    local u61 = u1.animate(u58.Decal, true, 120, 2, nil, nil, u54, u55);
    u1.animate(u59.screenn.Decal, true, 151, 4, nil, nil, u54, u55);
    local u62 = u54:give(script.Specs:Clone());
    u62.Parent = u56;
    u62:PivotTo(HumanoidRootPart.CFrame * CFrame.Angles(0, 0, 1.5707963267948966));
    TweenService:Create(u62.rocks, TweenInfo.new(0.1), {
        TimeScale = 0
    }):Play();
    u54:giveTask(RunService.Heartbeat:Connect(function(p63) -- Line: 949
        -- upvalues: u62 (copy)
        if u62.Parent then
            local v64 = u62;
            v64.CFrame = v64.CFrame * CFrame.Angles(math.rad(90 * p63), 0, 0);
        end;
    end));
    spawnRocks(u54, 100, HumanoidRootPart.CFrame, 2.5);
    u54:giveTask(RunService.RenderStepped:Connect(function() -- Line: 963
        -- upvalues: u59 (copy), CurrentCamera (copy)
        u59.CFrame = CurrentCamera.CFrame;
    end));
    local u65 = true;
    task.delay(7, function() -- Line: 969
        -- upvalues: u65 (ref)
        u65 = false;
    end);
    task.spawn(function() -- Line: 974
        -- upvalues: u65 (ref), u54 (copy), u56 (copy), HumanoidRootPart (copy), u1 (ref), u55 (copy)
        while u65 == true do
            local v66 = u54:give(script.Tornado:Clone());
            v66.Parent = u56;
            local v67 = HumanoidRootPart.CFrame * CFrame.new(0, math.random(0, 25), 0);
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-180, 180);
            v66.CFrame = v67 * CFrame_Angles(3.141592653589793, math.rad(math_random_ret), 0);
            u1.animate(v66.Decal, false, 80, 5, nil, nil, u54, u55);
            task.wait(0.05);
        end;
    end);
    task.delay(4.7, function() -- Line: 989
        -- upvalues: u56 (copy), u60 (copy), u61 (copy), TweenService (ref), u59 (copy), u1 (ref), u58 (copy), u54 (copy), u55 (copy), u57 (copy), u65 (ref), u62 (copy), PlayTween (ref)
        if not u56.Parent then
            return;
        end;

        if u60 then
            u60:Disconnect();
        end;

        if u61 then
            u61:Disconnect();
        end;

        TweenService:Create(u59.screenn.Decal, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
            Transparency = 1
        }):Play();
        u1.animate(u58.Decal, nil, 60, 6, nil, nil, u54, u55);
        u1.animate(u57.Decal, nil, 60, 6, nil, nil, u54, u55);
        TweenService:Create(u57, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
            Transparency = 1
        }):Play();
        u65 = false;

        for _, descendant in pairs(u57:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;

        for _, descendant in pairs(u62:GetDescendants()) do
            if descendant:IsA("Beam") then
                PlayTween(descendant, {
                    Time = 1,
                    EasingStyle = "Sine",
                    Goal = {
                        Transparency = NumberSequence.new(1)
                    }
                });
                game.Debris:AddItem(descendant, 1);
            elseif descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;

        game.Lighting.ClockTime = 12.3;
        game.Lighting.EnvironmentDiffuseScale = 0;
        game.Lighting.EnvironmentSpecularScale = 0;
    end);
    task.delay(7, function() -- Line: 1022
        -- upvalues: u54 (copy)
        u54:doCleaning();
    end);
end;

setmetatable(v51, {
    __index = function(p68, p69) -- Line: 1029, Name: __index
        error(("%q is not a valid member of %q"):format(tostring(p69), script.Name), 2);
    end
});

return v51;