-- ModuleScript: FrameEvents
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Atomic/FrameEvents

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");

local function asset_ids(p1: table) -- Line: 3
    local table_create_ret = table.create(#p1);

    for i, v in ipairs(p1) do
        table_create_ret[i] = "rbxassetid://" .. tostring(v);
    end;

    return table_create_ret;
end;

local v2 = { 103047555457598, 96383636824429, 77154417364449, 133137576766442, 115318972904606, 137255364874840, 132472016893093, 99729851054227, 96717741781345, 110693788205976, 93843483677541, 127407922526291, 129076977690639, 92067785586199, 119743349944939, 136972809799069, 91478903475190, 136133984243170, 72219640454898, 88163481619715, 94423331326642, 117808038842761, 95419784206252, 114444333531335, 120540136534309, 94585248946723, 95567875281911, 90619039074767, 117869206659466, 119670663200915, 87096459538150, 130854059267265, 75228717668228, 92103682167129, 130546540410960, 98185997045696, 138476886648889, 74909781813809, 126807255979917, 98628873444459, 116584945169227, 83530610844882 };
local table_create_ret = table.create(#v2);
local v3 = {
    target = "main",
    start_frame = 554,
    duration = 1.65,
    z_index = 2
};
local u4 = {};

for i, v in ipairs(v2) do
    table_create_ret[i] = "rbxassetid://" .. tostring(v);
end;

v3.ids = table_create_ret;
v3.scale_type = Enum.ScaleType.Crop;
v3.image_color3 = Color3.new(1, 1, 1);
local v5 = {
    112935479431445,
    109057892990795,
    80726326993602,
    95083496696831,
    106045215236859,
    72910716127515,
    128815416024421,
    110294769222556,
    72921199799538,
    99193415742123,
    123777366622874,
    99543022782379,
    123416291429460,
    96946451555973,
    106183222583762,
    133533006660600,
    133527147823594,
    129390033312584,
    136324469364756,
    135209310289053,
    85493274636136,
    97220968970686,
    75649894688030,
    74948873957450,
    129741735417695,
    75423009674842,
    132019872203441,
    79232739913482,
    125685905853346,
    72568535254127,
    93480281793377,
    113606005628857,
    78698946227147,
    114641769777520,
    101145477574325,
    83115291430091,
    108404275737897,
    99510811488568,
    109173473585804,
    89894805895626,
    118400402616215,
    117442957516300,
    91401933430707,
    98875771872423,
    135276894380550,
    100641936925699,
    139767415298468,
    88353469755732,
    129831965954149,
    85196987606319,
    122843149902415,
    106596604200513,
    88970899370211,
    126028519637442,
    119069001591182,
    111910432655186,
    114929774933935,
    91676958326954,
    106039012935007,
    136993658860159,
    140712521168633,
    130312605035524,
    126328211226133,
    124267309471147,
    135484398513460,
    115504991410931,
    130812830344978,
    77645752640301,
    102109169848082,
    95624955160362,
    120632571988890,
    78869819770526,
    112024989660677,
    90264923764455,
    71459138053541,
    123785970392757,
    76238458813551,
    102334801760740,
    120378638290222,
    121870493097160,
    104661541562507,
    136364407574573,
    120228400341944,
    108893026128680,
    103072952765465,
    96770990272485,
    119185884999922,
    71817231585674,
    107512974259402,
    86343768085819,
    94877623784783,
    93684661229297,
    121583562209098,
    98278707047265,
    125183294346296,
    132197544347139,
    106896480748251,
    116023514604477,
    125391113932346,
    79505231926933,
    101215936550061,
    100395028559922,
    124975425602392,
    124857321076040,
    133896950541521,
    126347865364388,
    123080916162831,
    120764618473307,
    79003798762756,
    75891252311319,
    73662139605552,
    125194891971847,
    126756917999610,
    72354844613627,
    107890413827350,
    138397478274389,
    89993597393376,
    109550334771256,
    123975030043039,
    101997762931144,
    107625080073466,
    71215303570729,
    113812740535467,
    80051110272072,
    116560141754234,
    136738962929514,
    97110883119333,
    115822830368847,
    72653064433446,
    93573850531655,
    139044780026230,
    130285879532856,
    116785715949691,
    95998482401559,
    88087180420696,
    98720636527903,
    77256957092336,
    75045104571646,
    134678040850990,
    89596617175959,
    89951409630975,
    137650791208715,
    94419022560557,
    100738919125117,
    117743502243665,
    84174991989599,
    112888435155766,
    110211539569844,
    71760604279595,
    128983987630696,
    73272051065006,
    119909858440198,
    109546700477931,
    111039029408686,
    86576894891327,
    91749502211810,
    122000021115910,
    129640085935721,
    103226107788343,
    70732253395890,
    123306860979875,
    82339075595489,
    72320610478619,
    121232101517515,
    85067506945227,
    125595717730970,
    138249178857832,
    105174119000428,
    76155764122140,
    93418635292993,
    140650201318564,
    77732726167318,
    130033461472955,
    120819719275059,
    123558797616669,
    71565309949035,
    94055179432438,
    140596082911032,
    78474800150399,
    118532284528456,
    110567949080762,
    133261250162658,
    124866405439344,
    71416717246610,
    132658582232309,
    106309760404639,
    73497430260508,
    105829101242951,
    102461852763084,
    123094725332977,
    129546817481585,
    131989521340752,
    132903339128932,
    134538792168152,
    74179161538050,
    78604559489608,
    83622243584550,
    74613475245856,
    74616227310577,
    110034995706513,
    126829686095823,
    76293272205966,
    71333983800138,
    105250955386914,
    118881709763798,
    136235666168018,
    90495718264405,
    91202588119729,
    72983542996634,
    117807855231928,
    127342595955806,
    129926615903202,
    128497872227390,
    103423796207741,
    129128302877792,
    123102719717931,
    92197022678481,
    134015379929461
};
local table_create_ret2 = table.create(#v5);
local v6 = {
    target = "main",
    start_frame = 633,
    duration = 6.6,
    z_index = 2
};

for i, v in ipairs(v5) do
    table_create_ret2[i] = "rbxassetid://" .. tostring(v);
end;

v6.ids = table_create_ret2;
v6.scale_type = Enum.ScaleType.Crop;
v6.image_color3 = Color3.new(1, 1, 1);
local v7 = { 84107340390206, 103921258771546, 80904490788451, 126519495604534, 134194831707856, 120822127673061, 74110713294389, 115168868752710, 113777708939146, 139318248467613, 86989570513210, 139558334853383, 71990925454521, 73722656857987, 136316349869421, 88602316276600, 122132265155342, 96003895986874, 108930200457623, 105935920897578 };
local table_create_ret3 = table.create(#v7);
local v8 = {
    target = "impact",
    start_frame = 1030,
    duration = 0.85,
    z_index = 15
};

for i, v in ipairs(v7) do
    table_create_ret3[i] = "rbxassetid://" .. tostring(v);
end;

v8.ids = table_create_ret3;
v8.scale_type = Enum.ScaleType.Crop;
v8.image_color3 = Color3.new(0, 0, 0);
u4[1], u4[2], u4[3] = v3, v6, v8;
local v9 = { 106813751880872, 82189465621073, 112578709531548, 74121234747178, 89461472662226, 85453514547211, 120271502062756, 136296950757997, 77593375661797, 107478314590891, 114855552540899, 110695709153013, 112628322685955, 74751472235235, 100572364600299, 79188209227345, 119378504291000, 108617202324518, 92095749014021, 129320324451802, 79370086700194, 129401750390356, 124843171126659, 117621337427933 };
local table_create_ret4 = table.create(#v9);
local v10 = {};
local u11 = {};

for i, v in ipairs(v9) do
    table_create_ret4[i] = "rbxassetid://" .. tostring(v);
end;

v10.assetids1 = table_create_ret4;
local v12 = {
    132116169898954,
    74340613478069,
    123596432170532,
    128289947742381,
    139393201713791,
    120415723058067,
    114764461921205,
    79607838103641,
    93577246948532,
    121251176648758,
    138014516845652,
    93455996108260,
    70951886834878,
    122695876026937,
    83024271728045,
    86821784707153,
    91650154541648,
    88764848502424,
    100840343749074,
    86052582465782,
    96229516091769,
    93595891156113,
    85776782921713,
    121766889517779,
    113384947078207,
    103877181369181,
    101813319674031,
    134396514967520,
    105105298336556,
    110226855342839,
    101844059497356,
    118510359748448,
    99559136086020,
    128479562678335,
    77540612657770,
    121895148742828,
    127704329042881,
    122084713657789,
    96474897959195,
    135497192263580,
    114747252293142,
    71148484766025,
    84632087399105,
    98083356291547,
    86117192104594,
    86350743823511,
    120220760670806,
    133497920657798,
    138907318131817,
    128838343818968,
    113467931555756,
    75925363257239,
    77220009742015,
    117965030785876,
    82456220024534,
    80786907097362,
    127165993392493,
    92260601978728,
    76906915517479,
    131652213581219,
    131647700662791,
    133662531572567,
    75749289193152,
    75200239510292,
    122143588829697,
    91648864068745,
    119963452585947,
    129994197905307,
    114674390937674,
    77601037408781,
    85190530765607,
    119351900219509,
    84114122343609,
    119540987191252,
    129987826972483,
    135045643181809,
    139133188739652,
    107238281869738,
    102858346574553,
    140042260855340,
    72251035588830,
    101283411894079,
    105420045398610,
    108480342603156,
    87535497845777,
    139891091529065,
    73106326402087,
    122572039873808,
    126847730352073,
    110758952410293,
    89000912738846,
    80463682505143,
    137213011743248,
    105495432666390,
    134069446127433,
    75992237473823,
    124014579847049,
    115416557532205,
    101159582285502,
    75546308552164
};
local table_create_ret5 = table.create(#v12);

for i, v in ipairs(v12) do
    table_create_ret5[i] = "rbxassetid://" .. tostring(v);
end;

v10.linesassetids = table_create_ret5;
local v13 = {
    84953323457789,
    112632531138201,
    136711237178374,
    116986463231440,
    74072539123371,
    73765513496962,
    82864485098244,
    131385159488889,
    87652804799816,
    116688883990899,
    117384003912484,
    139587187277507,
    109696181449236,
    129009438323401,
    139860883456103,
    127643618308992,
    97023629456021,
    138850017174036,
    134557366317952,
    77676971521208,
    71170816976789,
    140036620543106,
    89420929491589,
    73075172602612,
    127571239586665,
    112892222298663,
    123729537664950,
    126892259535247,
    118397579788713,
    94106961436936,
    122910673866157,
    120712627770965,
    87062605911882,
    87978019398021,
    138184526662491,
    119049813074345,
    78444516545777,
    135407132510535,
    109517047176533,
    111928154015348,
    119295697081092,
    121652757234586,
    129028209464936,
    100334079969519,
    95596487585787,
    130404225063406,
    113507615867572,
    114199698082272,
    88202133237485,
    134331870956094,
    114290915804638,
    118384021114780,
    100236020607230,
    107859936395739,
    105559739940225,
    73419515283572,
    76031212272582,
    79694917666786,
    133455551220681,
    124445177288274,
    100678652585256,
    88023351824366,
    123510658128173,
    76557343274821,
    102540976497663,
    111483215880611,
    120178867116503,
    113763456474319,
    109853902573814,
    80219809013737,
    76673025160756,
    114187749257280,
    123288839249583,
    94293136400001,
    129090027990800,
    72775633912444,
    89618462513761,
    136605979146295,
    72447087341247,
    75275036150958,
    88595367955564,
    103682663063903,
    102601868015623,
    128423924688152,
    116598678677170,
    113832803444790,
    115022307778538,
    81980344045484,
    89054597919994,
    91116561627114,
    110913834681471,
    87280344269771,
    126571576317306,
    72708081397549,
    88469412166440,
    83761652504213
};
local table_create_ret6 = table.create(#v13);

for i, v in ipairs(v13) do
    table_create_ret6[i] = "rbxassetid://" .. tostring(v);
end;

v10.shockwaveassetids = table_create_ret6;
u11.assets = v10;
u11.loops = {
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Main", "Waveloop0", "Decal" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Main", "Waveloop1", "Overlay" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Main", "Waveloop2", "Overlay" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Main", "Waveloop3", "Overlay" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Main", "Waveloop4", "Overlay" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "SwordMesh", "Decal1" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "HeadF", "Wave" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Left ArmF", "Wave1" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Left ArmF", "Wave2" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Left ArmF", "Wave3" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Left ArmF", "Wave4" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Left LegF", "Wave1" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Left LegF", "Wave2" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Left LegF", "Wave3" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Left LegF", "Wave4" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Right ArmF", "Wave1" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Right ArmF", "Wave2" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Right ArmF", "Wave3" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Right ArmF", "Wave4" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Right LegF", "Wave1" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Right LegF", "Wave2" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Right LegF", "Wave3" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "Right LegF", "Wave4" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "TorsoF", "Wave1" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "TorsoF", "Wave2" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "TorsoF", "Wave3" }
    },
    {
        assets = "assetids1",
        duration = 1,
        path = { "Mesh", "Char", "TorsoF", "Wave4" }
    },
    {
        assets = "shockwaveassetids",
        duration = 1,
        path = { "Mesh", "Pilar", "Wind", "Decal1" }
    },
    {
        assets = "shockwaveassetids",
        duration = 1,
        path = { "Mesh", "Pilar", "Wind1", "Decal1" }
    },
    {
        assets = "shockwaveassetids",
        duration = 1,
        path = { "Mesh", "Pilar", "Wind2", "Decal1" }
    },
    {
        assets = "shockwaveassetids",
        duration = 1,
        path = { "Mesh", "Pilar", "WindD", "Decal1" }
    },
    {
        assets = "linesassetids",
        duration = 1,
        path = { "Mesh", "Pilar", "WindL", "Decal1" }
    },
    {
        assets = "linesassetids",
        duration = 1,
        path = { "Mesh", "Pilar", "WindL1", "Decal1" }
    }
};
local v14 = {
    {
        name = "game.Workspace.CurrentCamera.FieldOfView",
        property = "FieldOfView",
        value_type = "number",
        target = {
            root = "camera",
            path = {}
        },
        eases = {
            ["1325"] = {
                Direction = "Out",
                Type = "Expo"
            },
            ["1719"] = {
                Direction = "InOut",
                Type = "Expo"
            },
            ["296"] = {
                Direction = "Out",
                Type = "Sine"
            },
            ["370"] = {
                Direction = "Out",
                Type = "Sine"
            },
            ["371"] = {
                Direction = "Out",
                Type = "Back"
            }
        },
        values = {
            [0] = 45,
            [53] = 30,
            [74] = 36,
            [85] = 44,
            [88] = 30,
            [97] = 19,
            [270] = 19,
            [291] = 24,
            [295] = 24,
            [296] = 32,
            [370] = 20,
            [371] = 20,
            [424] = 23.205,
            [1027] = 23.20547866821289,
            [1056] = 19,
            [1075] = 14.681818181818182,
            [1081] = 14.219178063528878,
            [1102] = 18,
            [1189] = 10,
            [1204] = 23.20547866821289,
            [1205] = 4,
            [1220] = 23,
            [1258] = 37,
            [1265] = 33,
            [1305] = 33,
            [1307] = 3,
            [1325] = 60,
            [1356] = 80,
            [1718] = 80,
            [1719] = 15,
            [1901] = 13
        }
    },
    {
        name = "game.Lighting.ClockTime",
        property = "ClockTime",
        value_type = "number",
        target = {
            root = "lighting",
            path = {}
        },
        values = {
            [0] = 3,
            [1417] = 4.5,
            [1458] = 4.5
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Main.Waveloop0.Decal.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Main", "Waveloop0", "Decal" }
        },
        values = {
            [0] = 1,
            [91] = 1,
            [104] = 0,
            [1263] = 0,
            [1265] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Main.Waveloop1.Overlay.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Main", "Waveloop1", "Overlay" }
        },
        values = {
            [0] = 1,
            [91] = 1,
            [104] = 0,
            [1263] = 0,
            [1265] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Main.Waveloop2.Overlay.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Main", "Waveloop2", "Overlay" }
        },
        values = {
            [0] = 1,
            [91] = 1,
            [104] = 0,
            [1263] = 0,
            [1265] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Main.Waveloop3.Overlay.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Main", "Waveloop3", "Overlay" }
        },
        values = {
            [0] = 1,
            [91] = 1,
            [104] = 0,
            [1263] = 0,
            [1265] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Main.Waveloop4.Overlay.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Main", "Waveloop4", "Overlay" }
        },
        values = {
            [0] = 1,
            [91] = 1,
            [104] = 0,
            [1263] = 0,
            [1265] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.HeadF.Wave.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "HeadF", "Wave" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Left ArmF.Wave1.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Left ArmF", "Wave1" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Left ArmF.Wave2.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Left ArmF", "Wave2" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Left ArmF.Wave3.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Left ArmF", "Wave3" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Left ArmF.Wave4.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Left ArmF", "Wave4" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Left LegF.Wave1.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Left LegF", "Wave1" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Left LegF.Wave2.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Left LegF", "Wave2" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Left LegF.Wave3.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Left LegF", "Wave3" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Left LegF.Wave4.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Left LegF", "Wave4" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Right ArmF.Wave1.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Right ArmF", "Wave1" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Right ArmF.Wave2.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Right ArmF", "Wave2" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Right ArmF.Wave3.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Right ArmF", "Wave3" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Right ArmF.Wave4.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Right ArmF", "Wave4" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Right LegF.Wave1.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Right LegF", "Wave1" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Right LegF.Wave2.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Right LegF", "Wave2" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Right LegF.Wave3.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Right LegF", "Wave3" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.Right LegF.Wave4.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "Right LegF", "Wave4" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.TorsoF.Wave1.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "TorsoF", "Wave1" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.TorsoF.Wave2.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "TorsoF", "Wave2" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.TorsoF.Wave3.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "TorsoF", "Wave3" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.TorsoF.Wave4.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "TorsoF", "Wave4" }
        },
        values = {
            [0] = 1,
            [94] = 1,
            [101] = 0,
            [1264] = 0,
            [1267] = 1
        }
    },
    {
        name = "game.Lighting.DepthOfField.FarIntensity",
        property = "FarIntensity",
        value_type = "number",
        target = {
            root = "lighting",
            path = { "DepthOfField" }
        },
        values = {
            [0] = 0,
            [11] = 1,
            [44] = 1,
            [89] = 1,
            [101] = 1,
            [119] = 1,
            [126] = 1,
            [150] = 1,
            [162] = 1,
            [166] = 1,
            [173] = 1,
            [177] = 1,
            [187] = 1,
            [194] = 1,
            [278] = 1,
            [303] = 1,
            [347] = 1,
            [734] = 1,
            [864] = 1,
            [1016] = 1,
            [1034] = 1,
            [1180] = 1,
            [1237] = 1,
            [1299] = 1
        }
    },
    {
        name = "game.Lighting.DepthOfField.FocusDistance",
        property = "FocusDistance",
        value_type = "number",
        target = {
            root = "lighting",
            path = { "DepthOfField" }
        },
        values = {
            [0] = 0,
            [11] = 0,
            [44] = 4.840000152587891,
            [89] = 4.840000152587891,
            [101] = 4.840000152587891,
            [119] = 0,
            [126] = 9.699999809265137,
            [150] = 12.119999885559082,
            [162] = 12.119999885559082,
            [166] = 0,
            [173] = 0,
            [177] = 5,
            [187] = 0.6000000238418579,
            [194] = 5,
            [278] = 5,
            [303] = 16.959999084472656,
            [347] = 5,
            [734] = 5,
            [864] = 8.5,
            [1016] = 8.5,
            [1034] = 2.5,
            [1180] = 2.5,
            [1237] = 31.520000457763672,
            [1299] = 10.899999618530273
        }
    },
    {
        name = "game.Lighting.DepthOfField.InFocusRadius",
        property = "InFocusRadius",
        value_type = "number",
        target = {
            root = "lighting",
            path = { "DepthOfField" }
        },
        values = {
            [0] = 0,
            [11] = 0,
            [44] = 0,
            [89] = 0,
            [101] = 0,
            [119] = 6,
            [126] = 6,
            [150] = 6,
            [162] = 6,
            [166] = 0,
            [173] = 0,
            [177] = 0,
            [187] = 0,
            [194] = 0,
            [278] = 0,
            [303] = 0,
            [347] = 0,
            [734] = 0,
            [864] = 0,
            [1016] = 0,
            [1034] = 0,
            [1180] = 0,
            [1237] = 0,
            [1299] = 17.274999618530273
        }
    },
    {
        name = "game.Lighting.DepthOfField.NearIntensity",
        property = "NearIntensity",
        value_type = "number",
        target = {
            root = "lighting",
            path = { "DepthOfField" }
        },
        values = {
            [0] = 0,
            [11] = 1,
            [44] = 1,
            [89] = 1,
            [101] = 1,
            [119] = 1,
            [126] = 1,
            [150] = 1,
            [162] = 1,
            [166] = 1,
            [173] = 1,
            [177] = 1,
            [187] = 1,
            [194] = 1,
            [278] = 1,
            [303] = 1,
            [347] = 1,
            [734] = 1,
            [864] = 1,
            [1016] = 1,
            [1034] = 1,
            [1180] = 1,
            [1237] = 1,
            [1299] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Char.SwordMesh.Decal1.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Char", "SwordMesh", "Decal1" }
        },
        values = {
            [0] = 1,
            [565] = 1,
            [625] = 0,
            [1231] = 0,
            [1271] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Main.Waveloop0.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Main", "Waveloop0" }
        },
        values = {
            [0] = 1,
            [79] = 1,
            [114] = 0.550000011920929,
            [1231] = 0.550000011920929,
            [1296] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Main.Waveloop3.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Main", "Waveloop3" }
        },
        values = {
            [0] = 1,
            [79] = 1,
            [114] = 0.550000011920929,
            [1231] = 0.550000011920929,
            [1296] = 1
        }
    },
    {
        name = "game.Workspace.Fx.AuraChargeFx.ChargeFx.P.PointLight.Brightness",
        property = "Brightness",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "AuraChargeFx", "ChargeFx", "P", "PointLight" }
        },
        values = {
            [0] = 0,
            [87] = 0,
            [95] = 15,
            [113] = 3,
            [294] = 3,
            [296] = 0,
            [659] = 0,
            [661] = 3,
            [1255] = 3
        }
    },
    {
        name = "game.Workspace.Fx.AuraChargeFx.ChargeFx.P.PointLight.Range",
        property = "Range",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "AuraChargeFx", "ChargeFx", "P", "PointLight" }
        },
        eases = {
            ["1255"] = {
                Direction = "Out",
                Type = "Expo"
            }
        },
        values = {
            [0] = 72,
            [1255] = 72,
            [1285] = 0
        }
    },
    {
        name = "game.Workspace.CameraRig1.CFrame",
        property = "CFrame",
        value_type = "CFrame",
        relative_to_origin = true,
        target = {
            root = "camera_rig1",
            relative_to_origin = true,
            path = {}
        },
        values = {
            [0] = CFrame.new(0, 3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [296] = CFrame.new(0, -50, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [307] = CFrame.new(0, -50, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
        }
    },
    {
        name = "game.Workspace.Fx.bomb.CFrame",
        property = "CFrame",
        value_type = "CFrame",
        relative_to_origin = true,
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "bomb" }
        },
        values = {
            [0] = CFrame.new(
                0,
                -35.23577117919922,
                -17.019174575805664,
                1,
                0,
                0,
                0,
                0.8930652141571045,
                0.4499269723892212,
                0,
                -0.4499269723892212,
                0.8930652141571045
            ),
            [296] = CFrame.new(
                0,
                -35.23577117919922,
                -17.019174575805664,
                1,
                0,
                0,
                0,
                0.893065333366394,
                0.4499269723892212,
                0,
                -0.4499269723892212,
                0.893065333366394
            ),
            [370] = CFrame.new(
                0,
                -35.23577117919922,
                -17.019174575805664,
                -0.9987570643424988,
                1.5080811976986297e-7,
                0.04984339699149132,
                -0.022425753995776176,
                0.893065333366394,
                -0.4493677020072937,
                -0.04451347514986992,
                -0.4499269425868988,
                -0.8919553160667419
            ),
            [371] = CFrame.new(
                0,
                -48.66279983520508,
                -1.6672559976577759,
                0.9987570643424988,
                0,
                0.04984339699149132,
                -0.02242589183151722,
                0.893065333366394,
                0.44936779141426086,
                -0.044513408094644547,
                -0.44992703199386597,
                0.8919553160667419
            ),
            [493] = CFrame.new(
                0,
                -48.66279983520508,
                -1.6672561168670654,
                -0.8556556105613708,
                0,
                0.5175455808639526,
                -0.23285777866840363,
                0.893065333366394,
                -0.38498249650001526,
                -0.4622020721435547,
                -0.4499269723892212,
                -0.7641562223434448
            ),
            [494] = CFrame.new(
                0,
                -89.92562103271484,
                -1.6672561168670654,
                1,
                0,
                0,
                0,
                0.8930652141571045,
                0.4499269723892212,
                0,
                -0.4499269723892212,
                0.8930652141571045
            )
        }
    },
    {
        name = "game.Workspace.Fx.bomb.Size",
        property = "Size",
        value_type = "Vector3",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "bomb" }
        },
        values = { Vector3.new(0.42331308, 0.90359914, 0.42331308) }
    },
    {
        name = "game.Lighting.ColorSkills.Brightness",
        property = "Brightness",
        value_type = "number",
        target = {
            root = "lighting",
            path = { "ColorSkills" }
        },
        eases = {
            ["1406"] = {
                Direction = "Out",
                Type = "Sine"
            }
        },
        values = {
            [0] = 0,
            [284] = 0,
            [291] = -1,
            [292] = -1,
            [298] = -0.8,
            [307] = -0.19999999999999996,
            [313] = -0.10000000149011612,
            [336] = 0,
            [349] = 0,
            [370] = 0,
            [371] = -0.04999999701976776,
            [493] = -0.04999999701976776,
            [494] = 0,
            [498] = 0,
            [513] = 0,
            [528] = 0.15,
            [552] = 0.7,
            [580] = 15,
            [660] = 5,
            [662] = 0,
            [1061] = 0,
            [1062] = -15,
            [1074] = 0,
            [1270] = 0,
            [1279] = 0.15,
            [1298] = 0.10000000149011612,
            [1308] = 0.10000000149011612,
            [1312] = 0.20000000298023224,
            [1342] = 0.20000000298023224,
            [1406] = 0.20000000298023224,
            [1420] = 1.25,
            [1710] = 1.25,
            [1749] = 0
        }
    },
    {
        name = "game.Lighting.ColorSkills.Contrast",
        property = "Contrast",
        value_type = "number",
        target = {
            root = "lighting",
            path = { "ColorSkills" }
        },
        values = {
            [0] = 0,
            [284] = 0,
            [313] = 0,
            [333] = 0.25,
            [349] = 0.05000000074505806,
            [370] = 0.05000000074505806,
            [371] = 0.5,
            [493] = 0.5,
            [494] = 0,
            [498] = 0,
            [513] = 0,
            [528] = -0.19999999999999998,
            [552] = -0.3,
            [580] = -55,
            [660] = -55,
            [662] = 0,
            [1061] = 0,
            [1062] = -66,
            [1074] = 0,
            [1270] = 0,
            [1279] = 0.20000000298023224,
            [1298] = 0.30000001192092896,
            [1308] = 0.30000001192092896,
            [1312] = 0.6000000238418579,
            [1342] = 0.85,
            [1398] = 0.85,
            [1427] = 0.6000000238418579,
            [1441] = 0
        }
    },
    {
        name = "game.Lighting.ColorSkills.Saturation",
        property = "Saturation",
        value_type = "number",
        target = {
            root = "lighting",
            path = { "ColorSkills" }
        },
        values = {
            [0] = 0,
            [284] = 0,
            [313] = 0,
            [349] = 0.20000000298023224,
            [370] = 0.20000000298023224,
            [371] = 0.20000000298023224,
            [493] = 0.20000000298023224,
            [494] = 0,
            [498] = 0,
            [513] = 0,
            [580] = -1,
            [660] = -1,
            [662] = 0,
            [1061] = 0,
            [1062] = -1,
            [1071] = -1,
            [1077] = -0.7999999999999999,
            [1085] = -0.5,
            [1115] = 0,
            [1270] = 0,
            [1279] = 0.30000001192092896,
            [1298] = -0.6000000238418579,
            [1308] = -0.6000000238418579,
            [1312] = 0,
            [1342] = 0.30000001192092896,
            [1427] = 0.30000001192092896,
            [1441] = 0
        }
    },
    {
        name = "game.Lighting.ColorSkills.TintColor",
        property = "TintColor",
        value_type = "Color3",
        target = {
            root = "lighting",
            path = { "ColorSkills" }
        },
        values = {
            [0] = Color3.new(1, 1, 1),
            [284] = Color3.new(1, 1, 1),
            [313] = Color3.new(1, 1, 1),
            [349] = Color3.new(1, 1, 1),
            [370] = Color3.new(1, 1, 1),
            [371] = Color3.new(1, 1, 1),
            [493] = Color3.new(1, 1, 1),
            [494] = Color3.new(1, 1, 1),
            [498] = Color3.new(1, 1, 1),
            [513] = Color3.new(1, 1, 1),
            [528] = Color3.new(1, 0.8581243753433228, 0.7333333492279053),
            [580] = Color3.new(1, 1, 1),
            [660] = Color3.new(1, 1, 1),
            [662] = Color3.new(1, 1, 1),
            [1061] = Color3.new(1, 1, 1),
            [1062] = Color3.new(1, 1, 1),
            [1074] = Color3.new(1, 1, 1),
            [1270] = Color3.new(1, 1, 1),
            [1279] = Color3.new(1, 1, 1),
            [1288] = Color3.new(1, 1, 1),
            [1298] = Color3.new(0.7960785031318665, 0.615686297416687, 1),
            [1308] = Color3.new(0.7960785031318665, 0.615686297416687, 1),
            [1312] = Color3.new(0.988235354423523, 0.6823529601097107, 1),
            [1342] = Color3.new(1, 1, 1),
            [1427] = Color3.new(1, 1, 1),
            [1441] = Color3.new(1, 1, 1)
        }
    },
    {
        name = "game.Workspace.Fx.NuclearFx.Fx2.Part.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "NuclearFx", "Fx2", "Part" }
        },
        values = {
            [0] = 1,
            [369] = 1,
            [371] = 0
        }
    },
    {
        name = "game.Workspace.Fx.NuclearFx.Fx2.PointLight.Brightness",
        property = "Brightness",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "NuclearFx", "Fx2", "PointLight" }
        },
        eases = {
            ["584"] = {
                Direction = "Out",
                Type = "Expo"
            }
        },
        values = {
            [0] = 0,
            [493] = 0,
            [494] = 2,
            [498] = 2,
            [553] = 5,
            [584] = 125,
            [660] = 0
        }
    },
    {
        name = "game.Workspace.CameraRig1.CamPart.Beams.M3.A.Beams.Color",
        property = "Color",
        value_type = "Color3",
        property_type = "ColorSequence",
        target = {
            root = "camera_rig1",
            relative_to_origin = true,
            path = { "CamPart", "Beams", "M3", "A", "Beams" }
        },
        values = {
            [0] = Color3.new(0, 0, 0),
            [493] = Color3.new(0, 0, 0),
            [494] = Color3.new(1, 0.5921568870544434, 0.25882354378700256),
            [500] = Color3.new(0.3019607961177826, 0.1791478991508484, 0.078154556453228),
            [509] = Color3.new(1, 0.5932819843292236, 0.2588235139846802),
            [519] = Color3.new(0, 0, 0),
            [526] = Color3.new(1, 0.5932819843292236, 0.2588235139846802),
            [534] = Color3.new(0, 0, 0),
            [537] = Color3.new(1, 0.5932819843292236, 0.2588235139846802),
            [542] = Color3.new(0, 0, 0)
        }
    },
    {
        name = "game.Workspace.CameraRig1.CamPart.Beams.M3.A.Beams.TextureLength",
        property = "TextureLength",
        value_type = "number",
        target = {
            root = "camera_rig1",
            relative_to_origin = true,
            path = { "CamPart", "Beams", "M3", "A", "Beams" }
        },
        eases = {
            ["494"] = {
                Direction = "Out",
                Type = "Sine"
            }
        },
        values = {
            [0] = 1.375,
            [494] = 1.375,
            [558] = 0.5
        }
    },
    {
        name = "game.Workspace.Fx.bomb.Highlight.FillTransparency",
        property = "FillTransparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "bomb", "Highlight" }
        },
        values = {
            [0] = 1,
            [296] = 1,
            [298] = 0,
            [473] = 0,
            [475] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Pilar.PilarBeam.Cylinder.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Pilar", "PilarBeam", "Cylinder" }
        },
        values = {
            [0] = 1,
            [1311] = 1,
            [1320] = 0,
            [1416] = 0,
            [1424] = 1
        }
    },
    {
        name = "game.Lighting.Bloom.Intensity",
        property = "Intensity",
        value_type = "number",
        target = {
            root = "lighting",
            path = { "Bloom" }
        },
        values = {
            [0] = 1,
            [1258] = 1,
            [1266] = 2,
            [1330] = 2,
            [1352] = 1
        }
    },
    {
        name = "game.Lighting.Bloom.Size",
        property = "Size",
        value_type = "number",
        target = {
            root = "lighting",
            path = { "Bloom" }
        },
        values = {
            [0] = 24,
            [1258] = 24,
            [1266] = 56,
            [1330] = 56,
            [1352] = 24
        }
    },
    {
        name = "game.Lighting.Bloom.Threshold",
        property = "Threshold",
        value_type = "number",
        target = {
            root = "lighting",
            path = { "Bloom" }
        },
        values = {
            [0] = 2,
            [1258] = 2,
            [1266] = 1.25,
            [1330] = 1.25,
            [1352] = 2
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Pilar.Wind.Decal1.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Pilar", "Wind", "Decal1" }
        },
        values = {
            [0] = 1,
            [1309] = 1,
            [1320] = 0.5499999999999999,
            [1414] = 0.550000011920929,
            [1437] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Pilar.Wind1.Decal1.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Pilar", "Wind1", "Decal1" }
        },
        values = {
            [0] = 1,
            [1309] = 1,
            [1320] = 0.7,
            [1414] = 0.699999988079071,
            [1437] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Pilar.Wind2.Decal1.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Pilar", "Wind2", "Decal1" }
        },
        values = {
            [0] = 1,
            [1309] = 1,
            [1320] = 0.8999999999999999,
            [1414] = 0.8999999761581421,
            [1437] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Pilar.WindD.Decal1.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Pilar", "WindD", "Decal1" }
        },
        values = {
            [0] = 1,
            [1269] = 1,
            [1286] = 0.7,
            [1414] = 0.7,
            [1437] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Pilar.WindL.Decal1.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Pilar", "WindL", "Decal1" }
        },
        values = {
            [0] = 1,
            [1279] = 1,
            [1309] = 0,
            [1414] = 0,
            [1437] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Pilar.WindL1.Decal1.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Pilar", "WindL1", "Decal1" }
        },
        values = {
            [0] = 1,
            [1279] = 1,
            [1325] = 0,
            [1414] = 0,
            [1437] = 1
        }
    },
    {
        name = "game.Workspace.Fx.PilarFx.P.PointLight.Brightness",
        property = "Brightness",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "PilarFx", "P", "PointLight" }
        },
        values = {
            [0] = 0,
            [1304] = 0,
            [1336] = 0.5,
            [1414] = 0.5,
            [1436] = 0
        }
    },
    {
        name = "game.Workspace.Fx.PilarFx.P.Attachment.PointLight.Brightness",
        property = "Brightness",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "PilarFx", "P", "Attachment", "PointLight" }
        },
        values = {
            [0] = 0,
            [1268] = 0,
            [1300] = 5,
            [1414] = 5,
            [1436] = 0
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Pilar.FB.Wind1.CFrame",
        property = "CFrame",
        value_type = "CFrame",
        relative_to_origin = true,
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Pilar", "FB", "Wind1" }
        },
        values = {
            [0] = CFrame.new(4.631617546081543, 39.263671875, 0.7688655853271484, 0, 1, 0, 1, 0, 0, 0, 0, -1),
            [1301] = CFrame.new(4.631617546081543, 39.263671875, 0.7688655853271484, 0, 1, 0, 1, 0, 0, 0, 0, -1),
            [1332] = CFrame.new(
                4.631617546081543,
                39.263671875,
                0.7688655853271484,
                0,
                -0.027877099812030792,
                -0.9996113777160645,
                1,
                0,
                0,
                0,
                -0.9996113777160645,
                0.027877099812030792
            ),
            [1371] = CFrame.new(
                4.631617546081543,
                39.263671875,
                0.7688655853271484,
                0,
                -0.9520231485366821,
                0.3060262203216553,
                1,
                0,
                0,
                0,
                0.3060262203216553,
                0.9520231485366821
            ),
            [1407] = CFrame.new(
                4.631617546081543,
                39.263671875,
                0.7688655853271484,
                0,
                0.07152275741100311,
                0.9974390268325806,
                1,
                0,
                0,
                0,
                0.9974390268325806,
                -0.07152275741100311
            ),
            [1438] = CFrame.new(
                4.631617546081543,
                39.263671875,
                0.7688655853271484,
                0,
                0.9999970197677612,
                0.002469487488269806,
                1,
                0,
                0,
                0,
                0.002469487488269806,
                -0.9999970197677612
            )
        }
    },
    {
        name = "game.Workspace.Fx.Mesh.Pilar.FB.Wind2.CFrame",
        property = "CFrame",
        value_type = "CFrame",
        relative_to_origin = true,
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Mesh", "Pilar", "FB", "Wind2" }
        },
        values = {
            [0] = CFrame.new(0, 24.55573272705078, 0.7688654661178589, 0, 1, 0, 1, 0, 0, 0, 0, -1),
            [1301] = CFrame.new(0, 24.55573272705078, 0.7688654661178589, 0, 1, 0, 1, 0, 0, 0, 0, -1),
            [1332] = CFrame.new(
                0,
                24.55573272705078,
                0.7688654661178589,
                0,
                -0.027877099812030792,
                -0.9996113777160645,
                1,
                0,
                0,
                0,
                -0.9996113777160645,
                0.027877099812030792
            ),
            [1371] = CFrame.new(
                0,
                24.55573272705078,
                0.7688654661178589,
                0,
                -0.9520231485366821,
                0.3060262203216553,
                1,
                0,
                0,
                0,
                0.3060262203216553,
                0.9520231485366821
            ),
            [1407] = CFrame.new(
                0,
                24.55573272705078,
                0.7688654661178589,
                0,
                0.07152275741100311,
                0.9974390268325806,
                1,
                0,
                0,
                0,
                0.9974390268325806,
                -0.07152275741100311
            ),
            [1438] = CFrame.new(
                0,
                24.55573272705078,
                0.7688654661178589,
                0,
                0.9999970197677612,
                0.002469487488269806,
                1,
                0,
                0,
                0,
                0.002469487488269806,
                -0.9999970197677612
            )
        }
    },
    {
        name = "game.Workspace.RockBig.Transparency",
        property = "Transparency",
        value_type = "number",
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "RockBig" }
        },
        values = {
            [0] = 1,
            [1304] = 1,
            [1314] = 0
        }
    },
    {
        name = "game.CoreGui.ScreenEffects.Vignette.ImageTransparency",
        property = "ImageTransparency",
        value_type = "number",
        target = {
            root = "background_image",
            path = {}
        },
        values = {
            [0] = 1,
            [1297] = 1,
            [1315] = 0,
            [1335] = 0,
            [1420] = 1
        }
    },
    {
        name = "game.Workspace.Fx.Trails.CFrame",
        property = "CFrame",
        value_type = "CFrame",
        relative_to_origin = true,
        target = {
            root = "vfx",
            relative_to_origin = true,
            path = { "Trails" }
        },
        values = {
            [0] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [671] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [690] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.8588518500328064,
                0,
                0.512224018573761,
                0,
                1,
                0,
                -0.512224018573761,
                0,
                -0.8588518500328064
            ),
            [709] = CFrame.new(
                0,
                8.430742263793945,
                0,
                0.6223731637001038,
                0,
                -0.7827205061912537,
                0,
                0.9999999403953552,
                0,
                0.7827205061912537,
                0,
                0.6223731637001038
            ),
            [726] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.19746308028697968,
                0,
                0.980310320854187,
                0,
                0.9999999403953552,
                0,
                -0.980310320854187,
                0,
                -0.19746308028697968
            ),
            [742] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.37232762575149536,
                0,
                -0.9281013011932373,
                0,
                1,
                0,
                0.9281013011932373,
                0,
                -0.37232762575149536
            ),
            [758] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [774] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [793] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.8588518500328064,
                0,
                0.512224018573761,
                0,
                1,
                0,
                -0.512224018573761,
                0,
                -0.8588518500328064
            ),
            [812] = CFrame.new(
                0,
                8.430742263793945,
                0,
                0.6223731637001038,
                0,
                -0.7827205061912537,
                0,
                0.9999999403953552,
                0,
                0.7827205061912537,
                0,
                0.6223731637001038
            ),
            [829] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.19746308028697968,
                0,
                0.980310320854187,
                0,
                0.9999999403953552,
                0,
                -0.980310320854187,
                0,
                -0.19746308028697968
            ),
            [845] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.37232762575149536,
                0,
                -0.9281013011932373,
                0,
                1,
                0,
                0.9281013011932373,
                0,
                -0.37232762575149536
            ),
            [861] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [876] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [895] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.8588518500328064,
                0,
                0.512224018573761,
                0,
                1,
                0,
                -0.512224018573761,
                0,
                -0.8588518500328064
            ),
            [914] = CFrame.new(
                0,
                8.430742263793945,
                0,
                0.6223731637001038,
                0,
                -0.7827205061912537,
                0,
                0.9999999403953552,
                0,
                0.7827205061912537,
                0,
                0.6223731637001038
            ),
            [931] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.19746308028697968,
                0,
                0.980310320854187,
                0,
                0.9999999403953552,
                0,
                -0.980310320854187,
                0,
                -0.19746308028697968
            ),
            [947] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.37232762575149536,
                0,
                -0.9281013011932373,
                0,
                1,
                0,
                0.9281013011932373,
                0,
                -0.37232762575149536
            ),
            [963] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [978] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [997] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.8588518500328064,
                0,
                0.512224018573761,
                0,
                1,
                0,
                -0.512224018573761,
                0,
                -0.8588518500328064
            ),
            [1016] = CFrame.new(
                0,
                8.430742263793945,
                0,
                0.6223731637001038,
                0,
                -0.7827205061912537,
                0,
                0.9999999403953552,
                0,
                0.7827205061912537,
                0,
                0.6223731637001038
            ),
            [1033] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.19746308028697968,
                0,
                0.980310320854187,
                0,
                0.9999999403953552,
                0,
                -0.980310320854187,
                0,
                -0.19746308028697968
            ),
            [1049] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.37232762575149536,
                0,
                -0.9281013011932373,
                0,
                1,
                0,
                0.9281013011932373,
                0,
                -0.37232762575149536
            ),
            [1065] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [1081] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [1100] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.8588518500328064,
                0,
                0.512224018573761,
                0,
                1,
                0,
                -0.512224018573761,
                0,
                -0.8588518500328064
            ),
            [1119] = CFrame.new(
                0,
                8.430742263793945,
                0,
                0.6223731637001038,
                0,
                -0.7827205061912537,
                0,
                0.9999999403953552,
                0,
                0.7827205061912537,
                0,
                0.6223731637001038
            ),
            [1136] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.19746308028697968,
                0,
                0.980310320854187,
                0,
                0.9999999403953552,
                0,
                -0.980310320854187,
                0,
                -0.19746308028697968
            ),
            [1152] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.37232762575149536,
                0,
                -0.9281013011932373,
                0,
                1,
                0,
                0.9281013011932373,
                0,
                -0.37232762575149536
            ),
            [1168] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [1182] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [1201] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.8588518500328064,
                0,
                0.512224018573761,
                0,
                1,
                0,
                -0.512224018573761,
                0,
                -0.8588518500328064
            ),
            [1220] = CFrame.new(
                0,
                8.430742263793945,
                0,
                0.6223731637001038,
                0,
                -0.7827205061912537,
                0,
                0.9999999403953552,
                0,
                0.7827205061912537,
                0,
                0.6223731637001038
            ),
            [1237] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.19746308028697968,
                0,
                0.980310320854187,
                0,
                0.9999999403953552,
                0,
                -0.980310320854187,
                0,
                -0.19746308028697968
            ),
            [1253] = CFrame.new(
                0,
                8.430742263793945,
                0,
                -0.37232762575149536,
                0,
                -0.9281013011932373,
                0,
                1,
                0,
                0.9281013011932373,
                0,
                -0.37232762575149536
            ),
            [1269] = CFrame.new(0, 8.430742263793945, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            [1318] = CFrame.new(
                0,
                8.430742263793945,
                0,
                0.9285980463027954,
                0,
                0.3710872530937195,
                0,
                0.9999999403953552,
                0,
                -0.3710872530937195,
                0,
                0.9285980463027954
            )
        }
    }
};
local v15 = {
    length_frames = 2019,
    frame_events = {},
    preload_assets = {},
    camera_part_keyframes = {
        [0] = {
            object = "camera_rig",
            part = "CamPart"
        },
        [296] = {
            object = "camera_rig1",
            part = "CamPart"
        },
        [660] = {
            object = "camera_rig",
            part = "CamPart"
        },
        [1420] = false,
        [1719] = {
            object = "camera_rig",
            part = "CamPart"
        }
    },
    property_keyframes = v14
};

for _, v in ipairs(u4) do
    for _, v4 in ipairs(v.ids) do
        table.insert(v15.preload_assets, v4);
    end;
end;

for _, v in pairs(u11.assets) do
    for _, v4 in ipairs(v) do
        table.insert(v15.preload_assets, v4);
    end;
end;

local Misc = script.Parent:WaitForChild("Misc");
local Part_Icles = Misc:WaitForChild("Part_Icles");
local Vfxmodule = Misc:FindFirstChild("Vfxmodule");

local function _(p16: number, u17: userdata?) -- Line: 1270
    task.delay(p16, function() -- Line: 1271
        -- upvalues: u17 (copy)
        if u17 and u17.Parent then
            u17:Destroy();
        end;
    end);
end;

local function _(p18: number, u19: userdata?) -- Line: 1278
    task.delay(p18, function() -- Line: 1279
        -- upvalues: u19 (copy)
        if u19 and u19.Connected then
            u19:Disconnect();
        end;
    end);
end;

local function active(p20) -- Line: 1286
    if p20 then
        p20 = p20.run_context;
    end;

    return not p20 or p20.running == true;
end;

local function delay_if_active(u21: any, p22: number?, u23: function) -- Line: 1291
    task.delay(p22 or 0, function() -- Line: 1292
        -- upvalues: u21 (copy), u23 (copy)
        local v24 = u21;

        if v24 then
            v24 = v24.run_context;
        end;

        if not v24 or v24.running == true then
            u23();
        end;
    end);
end;

local function get_child(p25: userdata?, ...) -- Line: 1299
    for _, v in ipairs({ ... }) do
        if not p25 then
            return nil;
        end;

        p25 = p25:FindFirstChild(v);
    end;

    return p25;
end;

local function get_path(p26: userdata?, p27: table) -- Line: 1308
    for _, v in ipairs(p27) do
        if not p26 then
            return nil;
        end;

        p26 = p26:FindFirstChild(v);
    end;

    return p26;
end;

local function find_deep(p28: userdata?, p29: string) -- Line: 1317
    if p28 then
        return p28:FindFirstChild(p29) or p28:FindFirstChild(p29, true);
    end;

    return nil;
end;

local function camera_rig1(p30) -- Line: 1324
    return p30.camera_rig1 or p30.cameraRig1 or p30.misc_models and (p30.misc_models.camera_rig1 or (p30.misc_models.cameraRig1 or p30.misc_models.camera_rig_1));
end;

local function collect_enabled_targets(p31: userdata?, p32: table) -- Line: 1331
    if not p31 then
        return;
    end;

    if p31:IsA("ParticleEmitter") or (p31:IsA("Beam") or p31:IsA("Trail")) then
        table.insert(p32, p31);
    end;

    for _, descendant in ipairs(p31:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
            table.insert(p32, descendant);
        end;
    end;
end;

local function set_enabled(p33: userdata?, p34: boolean) -- Line: 1343
    -- upvalues: collect_enabled_targets (copy)
    local v35 = {};
    collect_enabled_targets(p33, v35);

    for _, v in ipairs(v35) do
        v.Enabled = p34;
    end;
end;

local function attr_number(p36: userdata, p37: string, p38: number) -- Line: 1351
    local Attribute = p36:GetAttribute(p37);

    if typeof(Attribute) == "number" then
        return Attribute;
    end;

    return p38;
end;

local function emit_scoped(u39: any, p40: userdata?) -- Line: 1356
    if not p40 then
        return;
    end;

    for _, descendant in ipairs(p40:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitDelay");
            local v41 = typeof(Attribute) ~= "number" and 0 or Attribute;

            local function u42() -- Line: 1361
                -- upvalues: descendant (copy)
                if descendant.Parent then
                    local Attribute2 = descendant:GetAttribute("EmitCount");
                    descendant:Emit(typeof(Attribute2) ~= "number" and 1 or Attribute2);
                end;
            end;

            task.delay(v41 or 0, function() -- Line: 1292
                -- upvalues: u39 (copy), u42 (copy)
                local v43 = u39;

                if v43 then
                    v43 = v43.run_context;
                end;

                if not v43 or v43.running == true then
                    u42();
                end;
            end);
        elseif descendant:IsA("Beam") or descendant:IsA("Trail") then
            local Attribute = descendant:GetAttribute("EmitDelay");
            local v44 = typeof(Attribute) ~= "number" and 0 or Attribute;

            local function u49() -- Line: 1368
                -- upvalues: descendant (copy), u39 (copy), descendant (copy)
                if descendant.Parent then
                    descendant.Enabled = true;
                    local u45 = u39;
                    local Attribute2 = descendant:GetAttribute("EmitDuration");
                    local v46 = typeof(Attribute2) ~= "number" and 0.2 or Attribute2;

                    local function u47() -- Line: 1371
                        -- upvalues: descendant (ref)
                        if descendant.Parent then
                            descendant.Enabled = false;
                        end;
                    end;

                    task.delay(v46 or 0, function() -- Line: 1292
                        -- upvalues: u45 (copy), u47 (copy)
                        local v48 = u45;

                        if v48 then
                            v48 = v48.run_context;
                        end;

                        if not v48 or v48.running == true then
                            u47();
                        end;
                    end);
                end;
            end;

            task.delay(v44 or 0, function() -- Line: 1292
                -- upvalues: u39 (copy), u49 (copy)
                local v50 = u39;

                if v50 then
                    v50 = v50.run_context;
                end;

                if not v50 or v50.running == true then
                    u49();
                end;
            end);
        end;
    end;
end;

local function emit_vfx(p51: any, p52: userdata?) -- Line: 1380
    -- upvalues: emit_scoped (copy)
    if not p52 then
        return;
    end;

    local shared_vfx = shared.vfx;

    if shared_vfx and type(shared_vfx.emit) == "function" then
        pcall(shared_vfx.emit, p52);

        return;
    end;

    emit_scoped(p51, p52);
end;

local function emit_part_icles(p53: any, u54: userdata?) -- Line: 1390
    -- upvalues: Part_Icles (copy)
    if u54 then
        if p53 then
            p53 = p53.run_context;
        end;

        if not p53 or p53.running == true then
            local success, result = pcall(require, Part_Icles);

            if success and (result and result.AbsoluteEmit) then
                pcall(function() -- Line: 1394
                    -- upvalues: result (copy), u54 (copy)
                    result:AbsoluteEmit(u54);
                end);
            end;
        end;
    end;
end;

local function clone_eyes_fx(p55) -- Line: 1400
    -- upvalues: Misc (copy)
    local character = p55.character;

    if not character then
        return;
    end;

    local Head = character:FindFirstChild("Head");

    if not Head or Head:FindFirstChild("EyesFx") then
        return;
    end;

    local EyesFx = Misc:FindFirstChild("EyesFx");

    if EyesFx then
        local v56 = EyesFx:Clone();
        v56.Name = "EyesFx";
        v56.Parent = Head;
        table.insert(p55.cleanup_objects, v56);
    end;
end;

CFrame.new(
    -0.00388050079,
    -1.00360608,
    -2.28502369,
    1,
    0,
    0,
    0,
    -0.0124384966,
    0.999922633,
    0,
    -0.999922633,
    -0.0124384966
);
CFrame.new(
    -0.00411248207,
    0.228573799,
    -0.00808262825,
    1,
    0,
    0,
    0,
    0.999922633,
    -0.0124384966,
    0,
    0.0124384966,
    0.999922633
);
CFrame.new(0, 0.0247864723, 0);
local u57 = { {
        f_part = "HeadF",
        limb_names = { "Head" }
    }, {
        f_part = "TorsoF",
        limb_names = { "Torso", "UpperTorso" }
    }, {
        f_part = "Left ArmF",
        limb_names = { "Left Arm", "LeftUpperArm" }
    }, {
        f_part = "Right ArmF",
        limb_names = { "Right Arm", "RightUpperArm" }
    }, {
        f_part = "Left LegF",
        limb_names = { "Left Leg", "LeftUpperLeg" }
    }, {
        f_part = "Right LegF",
        limb_names = { "Right Leg", "RightUpperLeg" }
    } };

local function prepare_overlay_part(p58: userdata) -- Line: 1442
    p58.Anchored = false;
    p58.CanCollide = false;
    p58.CanQuery = false;
    p58.Massless = true;
end;

local function wire_character_overlays(p59) -- Line: 1449
    -- upvalues: get_child (copy), u57 (copy)
    if p59.overlays_wired then
        return;
    end;

    p59.overlays_wired = true;
    local character = p59.character;
    local v60 = get_child(p59.vfx, "Mesh", "Char");

    if not (character and v60) then
        return;
    end;

    for _, v in ipairs(u57) do
        local v61 = v60:FindFirstChild(v.f_part);
        local v62 = v;
        local v63 = nil;

        for _, v4 in ipairs(v.limb_names) do
            v63 = character:FindFirstChild(v4);

            if v63 then
                break;
            end;
        end;

        if v61 and (v61:IsA("BasePart") and (v63 and v63:IsA("BasePart"))) then
            v61.Anchored = false;
            v61.CanCollide = false;
            v61.CanQuery = false;
            v61.Massless = true;
            v61.CFrame = v63.CFrame;
            local Motor6D = Instance.new("Motor6D");
            Motor6D.Name = v62.f_part;
            Motor6D.Part0 = v63;
            Motor6D.Part1 = v61;
            Motor6D.Parent = v63;
            table.insert(p59.cleanup_objects, Motor6D);
        end;
    end;
end;

local function clone_shadow_sword(p64) -- Line: 1476
end;

local function shadow_sword(p65) -- Line: 1531
    return p65.shadow_sword or nil;
end;

local u66 = {
    Shirt = true,
    Pants = true,
    ShirtGraphic = true,
    BodyColors = true,
    CharacterMesh = true
};

local function weld_cloned_accessory(p67: userdata, p68: userdata) -- Line: 1545
    local Handle = p68:FindFirstChild("Handle");

    if not (Handle and Handle:IsA("BasePart")) then
        p68:Destroy();

        return;
    end;

    for _, child in ipairs(Handle:GetChildren()) do
        if child:IsA("Weld") or (child:IsA("Motor6D") or child:IsA("WeldConstraint")) then
            child:Destroy();
        end;
    end;

    Handle.Anchored = false;
    Handle.CanCollide = false;
    Handle.Massless = true;
    local v69 = Handle:FindFirstChildOfClass("Attachment");
    local v70 = nil;
    local v71 = nil;

    if v69 then
        for _, child in ipairs(p67:GetChildren()) do
            if child:IsA("BasePart") then
                local v72 = child:FindFirstChild(v69.Name);

                if v72 and v72:IsA("Attachment") then
                    v71 = v72;
                    v70 = child;
                    break;
                end;
            end;
        end;
    end;

    if not v70 then
        v70 = p67:FindFirstChild("Head");

        if not (v70 and v70:IsA("BasePart")) then
            v70 = nil;
        end;
    end;

    if not v70 then
        p68:Destroy();

        return;
    end;

    local Weld = Instance.new("Weld");
    Weld.Name = "AccessoryWeld";
    Weld.Part0 = Handle;
    Weld.Part1 = v70;

    if v69 and v71 then
        Weld.C0 = v69.CFrame;
        Weld.C1 = v71.CFrame;
    end;

    Weld.Parent = Handle;
    p68.Parent = p67;
end;

local function apply_victim_appearance(p73) -- Line: 1596
    -- upvalues: u66 (copy), weld_cloned_accessory (copy)
    local v74 = p73.user1 or p73.User1;
    local v75 = p73.victim or p73.Victim;

    if not (v74 and (v74:IsA("Model") and (v75 and v75:IsA("Model")))) then
        return;
    end;

    if v74:GetAttribute("VictimAppearanceApplied") then
        return;
    end;

    v74:SetAttribute("VictimAppearanceApplied", true);

    for _, child in ipairs(v74:GetChildren()) do
        if child:IsA("Accessory") or (child:IsA("Hat") or u66[child.ClassName]) then
            child:Destroy();
        end;
    end;

    for _, child in ipairs(v75:GetChildren()) do
        if u66[child.ClassName] then
            child:Clone().Parent = v74;
        end;
    end;

    for _, child in ipairs(v75:GetChildren()) do
        if child:IsA("BasePart") and child.Name ~= "HumanoidRootPart" then
            local v76 = v74:FindFirstChild(child.Name);

            if v76 and v76:IsA("BasePart") then
                v76.Color = child.Color;
                v76.Material = child.Material;
                v76.Reflectance = child.Reflectance;
                v76.Transparency = child.Transparency;
                local v77 = child:FindFirstChildOfClass("SpecialMesh");

                if v77 then
                    local v78 = v76:FindFirstChildOfClass("SpecialMesh");

                    if v78 then
                        v78:Destroy();
                    end;

                    v77:Clone().Parent = v76;
                end;

                for _, child2 in ipairs(v76:GetChildren()) do
                    if child2:IsA("Decal") then
                        child2:Destroy();
                    end;
                end;

                for _, child2 in ipairs(child:GetChildren()) do
                    if child2:IsA("Decal") then
                        child2:Clone().Parent = v76;
                    end;
                end;
            end;
        end;
    end;

    for _, child in ipairs(v75:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Hat") then
            weld_cloned_accessory(v74, child:Clone());
        end;
    end;
end;

local function setup_actor_vfx(p79) -- Line: 1652
    -- upvalues: clone_eyes_fx (copy), wire_character_overlays (copy), collect_enabled_targets (copy)
    clone_eyes_fx(p79);
    wire_character_overlays(p79);
    local v80 = {};
    collect_enabled_targets(nil, v80);

    for _, v in ipairs(v80) do
        v.Enabled = false;
    end;
end;

local function start_texture_loops(u81) -- Line: 1659
    -- upvalues: Vfxmodule (copy), u11 (copy), get_path (copy), RunService (copy)
    if u81.texture_loops_started then
        return;
    end;

    u81.texture_loops_started = true;

    if not Vfxmodule then
        return;
    end;

    local success, result = pcall(require, Vfxmodule);

    if not success or type(result) ~= "table" then
        return;
    end;

    if type(result.textureflipbookLoop) ~= "function" then
        return;
    end;

    local u82 = {};
    u81.texture_loop_controllers = u82;

    for _, v in ipairs(u11.loops or {}) do
        local v83 = get_path(u81.vfx, v.path);
        local v84 = u11.assets and u11.assets[v.assets];

        if v83 and v84 then
            local success2, result2 = pcall(result.textureflipbookLoop, v83, v84, v.duration or 1);

            if success2 and (type(result2) == "table" and type(result2.Stop) == "function") then
                table.insert(u82, result2);
            end;
        end;
    end;

    local function stop_controllers() -- Line: 1680
        -- upvalues: u82 (copy)
        for _, v in ipairs(u82) do
            v:Stop();
        end;
    end;

    if u81.cleanup_callbacks then
        table.insert(u81.cleanup_callbacks, stop_controllers);
    end;

    local u85 = nil;
    u85 = RunService.Heartbeat:Connect(function() -- Line: 1690
        -- upvalues: u81 (copy), u82 (copy), u85 (ref)
        local v86 = u81;

        if v86 then
            v86 = v86.run_context;
        end;

        if not v86 or v86.running == true then
            return;
        end;

        for _, v in ipairs(u82) do
            v:Stop();
        end;

        if u85 then
            u85:Disconnect();
        end;
    end);
    u81.cleanup_connections.texture_loops = u85;
end;

local function sequence_parent(p87, p88) -- Line: 1698
    local target = p88.target;

    if target == "impact" or target == "overlay" then
        return p87.impact_image or p87.impactImage or (p87.impact_ui or p87.impactUI) or (p87.overlay_ui or p87.overlayUI or (p87.background_ui or p87.backgroundUI));
    end;

    return p87.screen_image or p87.screenImage or (p87.screen_ui or p87.screenUI) or (p87.background_ui or p87.backgroundUI or (p87.background_image or p87.backgroundImage));
end;

local function warm_sequence_label(p89: userdata?) -- Line: 1718
    if p89 and p89.Parent then
        p89.ImageTransparency = 0.997;
        p89.Size = UDim2.fromScale(1, 1);
    end;
end;

local function prepare_image_sequence(p90, p91) -- Line: 1725
    -- upvalues: sequence_parent (copy)
    local v92 = sequence_parent(p90, p91);
    local v93 = p91.ids or {};

    if not v92 or #v93 == 0 then
        return nil;
    end;

    p90.image_sequence_labels = p90.image_sequence_labels or {};
    local v94 = p90.image_sequence_labels[p91];

    if v94 then
        return v94;
    end;

    local v95 = {};

    for i, v in ipairs(v93) do
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "SequenceFrame_" .. i;
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.BorderSizePixel = 0;
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Size = UDim2.fromOffset(1, 1);
        ImageLabel.Image = v;
        ImageLabel.ScaleType = p91.scale_type or Enum.ScaleType.Crop;
        ImageLabel.ZIndex = p91.z_index or 2;
        ImageLabel.ImageColor3 = p91.image_color3 or Color3.fromRGB(255, 255, 255);
        ImageLabel.Parent = v92;
        v95[i] = ImageLabel;
        table.insert(p90.cleanup_objects, ImageLabel);
    end;

    local v96 = v95[1];

    if v96 and v96.Parent then
        v96.ImageTransparency = 0.997;
        v96.Size = UDim2.fromScale(1, 1);
    end;

    p90.image_sequence_labels[p91] = v95;

    return v95;
end;

local function play_image_sequence(u97, u98) -- Line: 1760
    -- upvalues: prepare_image_sequence (copy)
    local u99 = prepare_image_sequence(u97, u98);

    if not u99 or #u99 == 0 then
        return;
    end;

    local u100 = #u99;
    local v101 = tonumber(u98.duration) or 0;
    local u102 = v101 <= 0 and 0 or v101 / u100;

    if u102 > 0 then
        u102 = math.ceil(u102 * 60 - 0.0001) / 60;
    end;

    task.spawn(function() -- Line: 1776
        -- upvalues: u97 (copy), u98 (copy), u102 (ref), u100 (copy), u99 (copy)
        local os_clock_ret = os.clock();

        if u97.timeline_start and u98.start_frame then
            os_clock_ret = u97.timeline_start + u98.start_frame / 60;
        end;

        local v103 = 0;

        while true do
            local v104 = u97;

            if v104 then
                v104 = v104.run_context;
            end;

            if v104 and v104.running ~= true then
                break;
            end;

            local v105;

            if u102 > 0 then
                local v106 = (os.clock() - os_clock_ret) / u102;
                local v107 = math.floor(v106) + 1;
                v105 = math.min(u100, v107);
            else
                v105 = u100;
            end;

            if v103 < v105 then
                for i = math.max(v103, 1), v105 - 1 do
                    local v108 = u99[i];
                    local v109;

                    if v108 and v108.Parent then
                        v108:Destroy();
                        v109 = i;
                    else
                        v109 = i;
                    end;
                end;

                local v110 = u99[v105];

                if not (v110 and v110.Parent) then
                    return;
                end;

                v110.Size = UDim2.fromScale(1, 1);
                v110.ImageTransparency = 0;
                local v111 = u99[v105 + 1];

                if v111 and v111.Parent then
                    v111.ImageTransparency = 0.997;
                    v111.Size = UDim2.fromScale(1, 1);
                end;
            else
                v105 = v103;
            end;

            if u100 <= v105 then
                break;
            end;

            local task_wait = task.wait;
            local v112 = os_clock_ret + v105 * u102 - os.clock();
            task_wait((math.max(0, v112)));
            v103 = v105;
        end;

        local v113 = u97;

        if v113 then
            v113 = v113.run_context;
        end;

        if v113 and v113.running ~= true then
            return;
        end;

        local v114 = os_clock_ret + u102 * u100 - os.clock();

        if v114 > 0 then
            task.wait(v114);
        end;

        local v115 = u99[u100];

        if v115 and v115.Parent then
            v115:Destroy();
        end;
    end);
end;

v15.frame_events = {
    [0] = function(p116) -- Line: 1816
        -- upvalues: clone_eyes_fx (copy), wire_character_overlays (copy), collect_enabled_targets (copy), apply_victim_appearance (copy), start_texture_loops (copy), prepare_image_sequence (copy), u4 (copy), get_child (copy)
        clone_eyes_fx(p116);
        wire_character_overlays(p116);
        local v117 = {};
        collect_enabled_targets(nil, v117);

        for _, v in ipairs(v117) do
            v.Enabled = false;
        end;

        apply_victim_appearance(p116);
        start_texture_loops(p116);
        prepare_image_sequence(p116, u4[1]);
        prepare_image_sequence(p116, u4[2]);
        prepare_image_sequence(p116, u4[3]);
        local v118 = {};
        collect_enabled_targets(get_child(p116.camera_rig, "CamPart", "Beams", "M1"), v118);

        for _, v in ipairs(v118) do
            v.Enabled = false;
        end;

        local v119 = get_child(p116.camera_rig1 or p116.cameraRig1 or p116.misc_models and (p116.misc_models.camera_rig1 or (p116.misc_models.cameraRig1 or p116.misc_models.camera_rig_1)), "CamPart", "Beams", "M3");
        local v120 = {};
        collect_enabled_targets(v119, v120);

        for _, v in ipairs(v120) do
            v.Enabled = false;
        end;

        local v121 = {};
        collect_enabled_targets(get_child(p116.vfx, "NuclearFx", "Fx1"), v121);

        for _, v in ipairs(v121) do
            v.Enabled = false;
        end;

        local v122 = {};
        collect_enabled_targets(get_child(p116.vfx, "NuclearFx", "Fx2"), v122);

        for _, v in ipairs(v122) do
            v.Enabled = false;
        end;

        local v123 = {};
        collect_enabled_targets(get_child(p116.vfx, "AuraChargeFx"), v123);

        for _, v in ipairs(v123) do
            v.Enabled = false;
        end;

        local v124 = {};
        collect_enabled_targets(get_child(p116.vfx, "Mesh", "Pilar"), v124);

        for _, v in ipairs(v124) do
            v.Enabled = false;
        end;

        local v125 = {};
        collect_enabled_targets(get_child(p116.vfx, "PilarFx"), v125);

        for _, v in ipairs(v125) do
            v.Enabled = false;
        end;
    end,

    [95] = function(p126) -- Line: 1834
        -- upvalues: get_child (copy), collect_enabled_targets (copy)
        local v127 = {};
        collect_enabled_targets(get_child(p126.camera_rig, "CamPart", "Beams", "M1"), v127);

        for _, v in ipairs(v127) do
            v.Enabled = true;
        end;
    end,

    [295] = function(p128) -- Line: 1838
        -- upvalues: get_child (copy), collect_enabled_targets (copy)
        local v129 = {};
        collect_enabled_targets(get_child(p128.camera_rig, "CamPart", "Beams", "M1"), v129);

        for _, v in ipairs(v129) do
            v.Enabled = false;
        end;

        local v130 = {};
        collect_enabled_targets(get_child(p128.vfx, "NuclearFx", "Fx1"), v130);

        for _, v in ipairs(v130) do
            v.Enabled = true;
        end;
    end,

    [366] = function(p131) -- Line: 1843
        -- upvalues: get_child (copy), collect_enabled_targets (copy)
        local v132 = {};
        collect_enabled_targets(get_child(p131.vfx, "NuclearFx", "Fx2"), v132);

        for _, v in ipairs(v132) do
            v.Enabled = true;
        end;
    end,

    [371] = function(p133) -- Line: 1847
        -- upvalues: get_child (copy), collect_enabled_targets (copy)
        local v134 = {};
        collect_enabled_targets(get_child(p133.vfx, "NuclearFx", "Fx1"), v134);

        for _, v in ipairs(v134) do
            v.Enabled = false;
        end;
    end,

    [475] = function(p135) -- Line: 1851
        -- upvalues: emit_scoped (copy), get_child (copy)
        emit_scoped(p135, get_child(p135.camera_rig1 or p135.cameraRig1 or p135.misc_models and (p135.misc_models.camera_rig1 or (p135.misc_models.cameraRig1 or p135.misc_models.camera_rig_1)), "CamPart", "Fx", "Emit1"));
    end,

    [493] = function(p136) -- Line: 1855
        -- upvalues: get_child (copy), collect_enabled_targets (copy)
        local v137 = {};
        collect_enabled_targets(get_child(p136.vfx, "NuclearFx", "Fx2"), v137);

        for _, v in ipairs(v137) do
            v.Enabled = false;
        end;

        local v138 = get_child(p136.camera_rig1 or p136.cameraRig1 or p136.misc_models and (p136.misc_models.camera_rig1 or (p136.misc_models.cameraRig1 or p136.misc_models.camera_rig_1)), "CamPart", "Beams", "M3");
        local v139 = {};
        collect_enabled_targets(v138, v139);

        for _, v in ipairs(v139) do
            v.Enabled = true;
        end;
    end,

    [548] = function(p140) -- Line: 1860
        -- upvalues: collect_enabled_targets (copy), get_child (copy)
        local v141 = {};
        collect_enabled_targets(p140.shadow_sword or nil, v141);

        for _, v in ipairs(v141) do
            v.Enabled = true;
        end;

        local v142 = get_child(p140.camera_rig1 or p140.cameraRig1 or p140.misc_models and (p140.misc_models.camera_rig1 or (p140.misc_models.cameraRig1 or p140.misc_models.camera_rig_1)), "CamPart", "Beams", "M3");
        local v143 = {};
        collect_enabled_targets(v142, v143);

        for _, v in ipairs(v143) do
            v.Enabled = false;
        end;
    end,

    [554] = function(p144) -- Line: 1865
        -- upvalues: play_image_sequence (copy), u4 (copy)
        play_image_sequence(p144, u4[1]);
    end,

    [621] = function(p145) -- Line: 1869
        -- upvalues: get_child (copy), collect_enabled_targets (copy)
        local v146 = {};
        collect_enabled_targets(get_child(p145.vfx, "AuraChargeFx"), v146);

        for _, v in ipairs(v146) do
            v.Enabled = true;
        end;
    end,

    [633] = function(p147) -- Line: 1873
        -- upvalues: play_image_sequence (copy), u4 (copy)
        play_image_sequence(p147, u4[2]);
    end,

    [660] = function(p148) -- Line: 1877
        -- upvalues: get_child (copy), collect_enabled_targets (copy), emit_scoped (copy)
        local v149 = {};
        collect_enabled_targets(get_child(p148.camera_rig, "CamPart", "Beams", "M1"), v149);

        for _, v in ipairs(v149) do
            v.Enabled = true;
        end;

        local v150 = get_child(p148.vfx, "Trails", "SharedEndBezier");

        if not v150 then
            return;
        end;

        local shared_vfx = shared.vfx;

        if shared_vfx and type(shared_vfx.emit) == "function" then
            pcall(shared_vfx.emit, v150);

            return;
        end;

        emit_scoped(p148, v150);
    end,

    [1030] = function(p151) -- Line: 1882
        -- upvalues: play_image_sequence (copy), u4 (copy)
        play_image_sequence(p151, u4[3]);
    end,

    [1045] = function(p152) -- Line: 1886
        -- upvalues: collect_enabled_targets (copy)
        local v153 = {};
        collect_enabled_targets(p152.shadow_sword or nil, v153);

        for _, v in ipairs(v153) do
            v.Enabled = false;
        end;
    end,

    [1079] = function(p154) -- Line: 1890
        -- upvalues: get_child (copy), emit_scoped (copy)
        local v155 = get_child(p154.character, "Head", "EyesFx");

        if not v155 then
            return;
        end;

        local shared_vfx = shared.vfx;

        if shared_vfx and type(shared_vfx.emit) == "function" then
            pcall(shared_vfx.emit, v155);

            return;
        end;

        emit_scoped(p154, v155);
    end,

    [1204] = function(p156) -- Line: 1894
        -- upvalues: get_child (copy), collect_enabled_targets (copy)
        local v157 = {};
        collect_enabled_targets(get_child(p156.vfx, "AuraChargeFx"), v157);

        for _, v in ipairs(v157) do
            v.Enabled = false;
        end;
    end,

    [1249] = function(p158) -- Line: 1898
        -- upvalues: emit_scoped (copy), get_child (copy)
        emit_scoped(p158, get_child(p158.camera_rig, "CamPart", "Fx", "Emit"));
    end,

    [1301] = function(p159) -- Line: 1902
        -- upvalues: get_child (copy), collect_enabled_targets (copy), emit_scoped (copy), emit_part_icles (copy)
        local v160 = {};
        collect_enabled_targets(get_child(p159.vfx, "Mesh", "Pilar"), v160);

        for _, v in ipairs(v160) do
            v.Enabled = true;
        end;

        local v161 = {};
        collect_enabled_targets(get_child(p159.vfx, "PilarFx"), v161);

        for _, v in ipairs(v161) do
            v.Enabled = true;
        end;

        local v162 = {};
        collect_enabled_targets(get_child(p159.camera_rig, "CamPart", "Beams", "M1"), v162);

        for _, v in ipairs(v162) do
            v.Enabled = false;
        end;

        local v163 = get_child(p159.vfx, "Mesh", "Pilar", "N");

        if v163 then
            local shared_vfx = shared.vfx;

            if shared_vfx and type(shared_vfx.emit) == "function" then
                pcall(shared_vfx.emit, v163);
            else
                emit_scoped(p159, v163);
            end;
        end;

        emit_part_icles(p159, get_child(p159.vfx, "Mesh", "Pilar", "FB"));
    end,

    [1421] = function(p164) -- Line: 1910
        -- upvalues: get_child (copy), collect_enabled_targets (copy)
        local v165 = {};
        collect_enabled_targets(get_child(p164.vfx, "Mesh", "Pilar"), v165);

        for _, v in ipairs(v165) do
            v.Enabled = false;
        end;

        local v166 = {};
        collect_enabled_targets(get_child(p164.vfx, "PilarFx"), v166);

        for _, v in ipairs(v166) do
            v.Enabled = false;
        end;
    end
};

return v15;