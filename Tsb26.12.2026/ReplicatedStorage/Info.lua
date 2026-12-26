-- ModuleScript: Info
-- Path: ReplicatedStorage/Info

-- Decompiled with Potassium's decompiler.

local u1 = {};
local PSPlus = require(game.ReplicatedStorage:WaitForChild("PSPlus"));

local function u5(p2, p3) -- Line: 5
    -- upvalues: PSPlus (copy)
    if not p3 then
        return { p2 };
    end;

    local v4 = {};

    for _, v in pairs(PSPlus.targets(p3, p2)) do
        if v.Character and (v.Character.PrimaryPart and #v4 < 10) then
            table.insert(v4, v.Character);
        end;
    end;

    return v4;
end;

if not game.Players.LocalPlayer then
    game:GetService("DataStoreService"):GetDataStore("build_savesA");
end;

local u6 = { Vector3.new(32.069, 20, 2.727), Vector3.new(32.069, 5, 2.727), Vector3.new(5, 5, 5) };

local function _(p7) -- Line: 28
    local u8;

    if p7.CFrame then
        u8 = Instance.new("Attachment");
        u8.Parent = workspace.Terrain;
        u8.WorldCFrame = p7.CFrame;
        p7.CFrame = nil;
    else
        u8 = nil;
    end;

    local Sound = Instance.new("Sound");
    Sound.SoundGroup = game:GetService("SoundService").Sounds;
    Sound.Played:connect(function() -- Line: 40
        -- upvalues: Sound (copy), u8 (ref)
        Sound.Ended:connect(function() -- Line: 41
            -- upvalues: Sound (ref), u8 (ref)
            game:GetService("Debris"):AddItem(Sound, 0);
            game:GetService("Debris"):AddItem(u8, 0);
        end);
    end);

    if not p7.RollOffMaxDistance then
        p7.RollOffMaxDistance = 100;
    end;

    for i, v in pairs(p7) do
        Sound[i] = v;
    end;

    if u8 then
        Sound.Parent = u8;
    end;

    return Sound;
end;

local function parse_visible(p9) -- Line: 62
    if p9:sub(1, 7) ~= "visible" then
        return nil;
    end;

    local v10 = {};

    for i in p9:sub(9):gmatch("[^.]+") do
        table.insert(v10, i);
    end;

    return v10;
end;

local u11 = nil;
u11 = {
    VCserver = 131048399685555,
    KJserver = 0,
    EarlyAccess = "Zombie",
    UFWrequirement = 750,
    BuildModeStorage = 33,
    DodgeAnimations = { 133094662049155, 134711731729986, 76963965406296, 92546791251633, 128188725134114, 109088632860488, 78339272602733, 127015697036075 },
    GUIStackables = {
        ["Cape Customization"] = "delete",
        ["Kill Sound"] = "delete",
        ["Awakening Outfit"] = "delete",
        Emotes = "visible",
        Gifting = "visible",
        Cosmetics = "visible.GUI",
        ExtraSettings = "visible.real",
        GlobalCatalogueGui = "visible.MainPanel",
        Ranked = "visible.Container.RankedOther",
        serverlist = "visible.Serverlist",
        charcreator = "visible.MainPanel",
        CharacterData = "visible.Character Data",
        BattlePass = "visible.GUI",
        PS = "visible.Main"
    },

    hideGUI = function(p12) -- Line: 102, Name: hideGUI
        -- upvalues: u11 (ref), parse_visible (copy)
        local LocalPlayer = game.Players.LocalPlayer;
        local Children = LocalPlayer.PlayerGui:GetChildren();
        LocalPlayer.Character.Communicate:FireServer({
            Goal = "Delete Guis",
            guis = Children,
            caller = p12
        });

        for _, v in pairs(Children) do
            local v13 = u11.GUIStackables[v.Name];

            if v13 then
                local v14 = parse_visible(v13);

                if v13 == "delete" then
                    game:GetService("Debris"):AddItem(v, 0);
                elseif v14 and v ~= p12 then
                    if #v14 == 0 then
                        local v15 = v:FindFirstChild("ImageLabel") or v:FindFirstChild("Frame");

                        if v15 then
                            v15.Visible = false;
                        end;
                    elseif v14[1] == "GUI" then
                        v.Enabled = false;
                    else
                        local v16 = v;

                        for _, v2 in pairs(v14) do
                            v16 = v16:FindFirstChild(v2);
                        end;

                        if v16 then
                            v16.Visible = false;
                        end;
                    end;
                end;
            end;
        end;
    end,

    section = function(p17) -- Line: 138, Name: section
        -- upvalues: u11 (ref)
        local u18 = #p17;

        local function _(p19) -- Line: 145
            -- upvalues: u18 (copy)
            return math.clamp(p19, 0, u18);
        end;

        local v20 = 0;
        local v21 = {};

        for i = 1, rawget(u11, "BuildModeStorage") do
            local v22 = u18 <= v20 + 1 and 1 or 3000000;
            local math_clamp_ret = math.clamp(v20 + 1, 0, u18);
            local math_clamp_ret2 = math.clamp(v20 + v22, 0, u18);
            local string_sub_ret = string.sub(p17, math_clamp_ret, math_clamp_ret2);
            v20 = math.clamp(v20 + v22, 0, u18);
            v21[i] = string_sub_ret;

            if #p17 <= v20 then
                break;
            end;

            local _ = i;
        end;

        return v21;
    end,

    formatNumber = function(p23) -- Line: 168, Name: formatNumber
        local v24 = tostring(p23);

        repeat
            local v25;
            v24, v25 = v24:gsub("^(-?%d+)(%d%d%d)", "%1,%2");
            k = v25;
        until k == 0;

        return v24;
    end,

    getSI = function(p26) -- Line: 179, Name: getSI
        local v27 = { "B", "KB", "MB", "GB", "TB", "PB", "EB" };
        local v28 = 1;

        while p26 >= 1000 and v28 < #v27 do
            p26 = p26 / 1000;
            v28 = v28 + 1;
        end;

        return string.format("%.2f %s", p26, v27[v28]);
    end,

    Badges = {
        [1] = 3057416426456972,
        [10] = 3114670201603542,
        [100] = 3006399776257311,
        [1000] = 268490457371003,
        [10000] = 341084106898320,
        [100000] = 2724124286915993,
        [1000000] = 1257999597959356
    },
    KeyOffsets = {
        CFrame.new(
            0.0000667572021484375,
            2.384185791015625e-7,
            -3.6912670135498047,
            -0.965471088886261,
            -8.742277657347586e-8,
            0.26051023602485657,
            0.26051023602485657,
            -4.371138828673793e-8,
            0.965471088886261,
            -7.301689919358978e-8,
            1,
            6.497661075854921e-8
        ),
        CFrame.new(
            0.0000667572021484375,
            1.2685961723327637,
            -3.01324462890625,
            1,
            0,
            0,
            0,
            -4.371138828673793e-8,
            1,
            0,
            -1,
            -4.371138828673793e-8
        ),
        CFrame.new(0.120067596, 0.759999752, -2.7800312, 1, 0, 0, 0, -4.37113883e-8, 1, 0, -1, -4.37113883e-8),
        CFrame.new(
            0.0000667572021484375,
            0,
            -2.071981430053711,
            1,
            0,
            0,
            0,
            -4.371138828673793e-8,
            1,
            0,
            -1,
            -4.371138828673793e-8
        ),
        CFrame.new(0.0000667572021, 0.271313667, -2.80003071, 1, 0, 0, 0, -4.37113883e-8, 1, 0, -1, -4.37113883e-8),
        CFrame.new(
            0.0000667572021,
            0.589999676,
            -2.11003113,
            0.979179561,
            -0.150505424,
            0.136218935,
            -0.134637803,
            0.0206945483,
            0.990678728,
            -0.151921526,
            -0.988392532,
            -4.33039418e-8
        ),
        CFrame.new(
            0.0000667572021484375,
            -0.3000001907348633,
            -3.000030517578125,
            1,
            0,
            0,
            0,
            -4.371138828673793e-8,
            1,
            0,
            -1,
            -4.371138828673793e-8
        ),
        CFrame.new(
            6.7572022999229375e-6,
            -1.5006359815597534,
            -2.6260547637939453,
            1,
            0,
            0,
            0,
            -4.371138828673793e-8,
            1,
            0,
            -1,
            -4.371138828673793e-8
        ),
        CFrame.new(
            0.0000667572021484375,
            0.09999966621398926,
            -2.9592037200927734,
            1,
            0,
            0,
            0,
            -4.371138828673793e-8,
            1,
            0,
            -1,
            -4.371138828673793e-8
        ),
        CFrame.new(
            0.0000667572021,
            -0.839160442,
            -2.38934708,
            -1,
            -8.74227766e-8,
            8.74227695e-8,
            8.74227766e-8,
            -4.37113883e-8,
            1,
            -8.74227695e-8,
            1,
            4.37113954e-8
        )
    },
    DonationProducts = {
        ["1"] = 1774570749,
        ["10"] = 1774570799,
        ["100"] = 1774570910,
        ["1,000"] = 1774570961,
        ["10,000"] = 1774571012,
        ["100,000"] = 1774571302,
        ["1,000,000"] = 1774571398
    },

    GetSerial = function(p29) -- Line: 222, Name: GetSerial
        local v30 = Random.new():NextInteger(-10000000000, 10000000000);
        local v31 = math.floor(p29.Position.X) + math.floor(p29.Position.Y) + math.floor(p29.Position.Z);
        local math_random_ret = math.random(-100, 100);
        local v32 = "";

        for i = 1, Random.new():NextNumber(1, 5) do
            local string_char_ret = string.char(math.random(97, 122));

            if math.random(1, 2) == 1 then
                string_char_ret = string_char_ret:upper();
            end;

            v32 = v32 .. string_char_ret;
            local _ = i;
        end;

        if math.random(1, 2) == 1 then
            return tostring(v30 + v31 + math_random_ret) .. v32;
        end;

        return v32 .. tostring(v30 + v31 + math_random_ret);
    end,

    ValidKeys = {
        Enum.KeyCode.Q,
        Enum.KeyCode.B,
        Enum.KeyCode.ButtonX,
        Enum.KeyCode.ButtonY,
        Enum.KeyCode.ButtonB,
        Enum.KeyCode.ButtonA,
        Enum.KeyCode.DPadUp,
        Enum.KeyCode.Space,
        Enum.KeyCode.W,
        Enum.KeyCode.A,
        Enum.KeyCode.S,
        Enum.KeyCode.D,
        Enum.KeyCode.F,
        Enum.KeyCode.G,
        Enum.KeyCode.V
    },
    ValidProperties = { "Text", "MeshID", "MeshScale", "MeshTextureID", "TextSize", "TextFont", "TextColor", "TextTransparency", "TextOutline", "EmitLight", "Range", "Brightness", "Anchored", "Collision", "Deadly", "Destructible", "Fragile", "Transparency", "CurrentMoves", "CurrentGears", "Bouncy", "Heals", "ResetsCooldowns", "GivesAwakening", "Shape", "Checkpoint", "Shadow", "NoAttack" },
    ValidClasses = { "SpawnLocation", "Part" },
    LimitedDays = 7,
    Limited = {
        {
            ID = 2461465333,
            Name = "Final Stand"
        },
        {
            ID = 2461465736,
            Name = "Boundless Rage"
        },
        {
            ID = 2662391516,
            Name = "Eternal Seal"
        },
        {
            ID = 3234349672,
            Name = "The Strongest"
        },
        {
            ID = 3234351421,
            Name = "The Fallen"
        },
        {
            ID = 3234350785,
            Name = "Divine Form"
        },
        {
            ID = 3234352091,
            Name = "My Brother"
        },
        {
            ID = 3234382059,
            Name = "Inner Rage"
        },
        {
            ID = 3290611874,
            Name = "Emerge"
        },
        {
            ID = 3290612178,
            Name = "Final Spark"
        },
        {
            ID = 3290612035,
            Name = "True Aura"
        },
        {
            ID = 3291156759,
            Name = "Last Will"
        },
        {
            ID = 3290611947,
            Name = "Shadow Eruption"
        },
        {
            ID = 3296113569,
            Name = "Wombo Combo"
        },
        {
            ID = 3593568642,
            Name = "Lifeform"
        },
        {
            ID = 3593568382,
            Name = "Pocket Dimension"
        },
        {
            ID = 3606576943,
            Name = "Speedster"
        },
        {
            ID = 3606577024,
            Name = "Beast Form"
        },
        {
            ID = 3606576903,
            Name = "Lifetime Barrage"
        },
        {
            ID = 3710452900,
            Name = "Nuclear Impact"
        },
        {
            ID = 3710453083,
            Name = "Final Bomb"
        },
        {
            ID = 3606576857,
            Name = "Lightning Blitz"
        },
        {
            ID = 3719210567,
            Name = "Demon King"
        },
        {
            ID = 3719211290,
            Name = "Super Emeralds",
            Image = 121100405567415
        },
        {
            ID = 3719349411,
            Name = "Legendary Rage",
            Image = 108313220296121
        },
        {
            ID = 3749142921,
            Name = "Over Heaven"
        },
        {
            ID = 3749134635,
            Name = "Stone Slayer",
            Image = 74498119206808
        },
        {
            ID = 3750679173,
            Name = "King of Curses",
            Image = 79687886278957,
            Pinned = 1
        },
        {
            ID = 3750679467,
            Name = "Frame Shatter",
            Image = 131343797574600,
            Pinned = 2
        },
        {
            ID = 3750679945,
            Name = "Immortal Weapon",
            Image = 127667077616464,
            Pinned = 3
        }
    },
    TitleDescriptions = {
        ["Rank Title"] = "A symbol of your standing, determining your rank from C-Class to the elite S-Class.",
        ["Duel Title"] = "Are you a mere champion or an entire legend? Find out in duels!",
        ["Character Title"] = "Only the top 3 players of a character wear this. Hold your spot on the Character Champions board.",
        ["[The Red Monarch]"] = "Ruler of all things crimson, probably has a throne made of pure vibes.",
        ["[The Clown]"] = "Master of chaos and bad jokes—step into their circus at your own risk.",
        ["[oatmeal 🐐]"] = "The undisputed oatmeal champion, the GOAT of breakfast and beyond.",
        ["awesome programmer"] = "Probably spends more time coding than sleeping—respect!",
        ["ohio animator"] = "Bringing animations straight outta ohio.",
        Archangel = "Might smite you or bless you—depends on their mood.",
        ["Top G"] = "Certified alpha energy, no debate.",
        GOOBER = "The biggest goober around, but in the best way possible.",
        ANIMATOR = "A title for the one who makes limbs move beautifully.",
        ["[Dragon Sin🐉]"] = "A true beast, but probably still sleeps like a lazy lizard.",
        brah = "brah...",
        ["🐟"] = "Just keep swimming, just keep swimming...",
        ["🐧"] = "Waddles into battle like an absolute legend.",
        ["The Strongest Penguin"] = "If there was a penguin fight club, this one would run it.",
        ["The Holy One"] = "Radiates divine energy... or just really likes medieval titles.",
        ["[The White Heart]"] = "A heart so pure, even snow is jealous.",
        ["[Moonlights Illumination]"] = "Shining bright in the night, but probably sleeps all day.",
        ["GOLDEN ARROW"] = "Shoots for the stars—probably never misses.",
        ["News Caster"] = "Breaking news: This person is awesome.",
        ["The Shadow Monarch"] = "Commanding an army of shadows, but still afraid of the dark.",
        thug = "A true gangster... but only in video games.",
        ["🐒"] = "Monkey.",
        ["[The Perfect Lifeform]"] = "Too perfect for this world—probably an alien.",
        ["🧟"] = "Might be undead, but still cooler than most people.",
        ["funny guy"] = "Certified comedian or just someone who laughs at their own jokes.",
        ["Restless Gambler"] = "Always rolling the dice, even when they shouldn’t.",
        ["3 - 0"] = "Losing so hard, it had to be their title.",
        ["[ANIMATOR]"] = "Another animator? Y’all are multiplying.",
        ["Guy with Cool Shades"] = "Probably owns at least five pairs of sunglasses.",
        ["[THE SCULPTOR]"] = "Chiseling masterpieces or just sculpting chaos—who knows?",
        ["[BEST VFX ARTIST]"] = "If your screen is exploding, blame this one.",
        OWNER = "The one and only...🍟",
        ["Court of the Crimson King"] = "Majestic and probably listens to way too much prog rock.",
        ["[TESTER]"] = "Breaking things so you don’t have to.",
        ["[Yao Ming]"] = "Towering over the competition, probably dunks on noobs for fun.",
        ["[🎸]"] = "Strumming through life, one epic riff at a time.",
        ["[🦋]"] = "Flutters into chaos with grace—don’t underestimate the wings.",
        ["[Strongest Sorcerer Available]"] = "Casting spells so strong, even the game lags.",
        ["[🥀]"] = "Beautifully tragic, like a rose that stabs back.",
        ["[NERF BOI ✅]"] = "Got nerfed but still flexing that checkmark like a champ.",
        ["♦️"] = "A rare gem, sparkling under pressure.",
        ["Reaper of the Arcane Moon"] = "Sounds mysterious, probably just likes edgy names.",
        ["[CONTRIBUTOR]"] = "They did something cool, and now they have a title to flex.",
        ["[SFX DEVELOPER]"] = "If it makes a noise in-game, blame this genius.",
        ["[😎CABEZÓN😎]"] = "Big brain or big head? Only one way to find out.",
        ["Warrior In White"] = "Fights with style and probably never stains their clothes.",
        ["The Strongest"] = "Not just strong, but <b>the</b> strongest—don’t test it.",
        ["Maestro del Caos"] = "Chaos follows them like a loyal pet.",
        ["woodstock 🙏🙏"] = "A hippie at heart, spreading peace and good vibes.",
        ["[SFX DESIGNER]"] = "Crafting booms and zaps that make your ears fall in love.",
        ["[ANIMATOR 👽]"] = "An animator from another planet—Earth isn’t ready.",
        ["[DEVELOPER ⚒️]"] = "The ones who keep the game up and running.",
        ["[THE ILLUSTRATOR]"] = "If they can see it, they can draw it—probably.",
        fooly = "Not a fool, just fooly—big difference.",
        ["[MODELLER]"] = "Making 3D magic happen, one polygon at a time.",
        ["[BUILDER]"] = "They build, they conquer, they probably have 100+ projects unfinished.",
        ["[EL NIÑO MAS FUERTE]"] = "The strongest kid, but also the most humble (probably).",
        ["🌟"] = "A star handpicked from the very night sky just for people who have earned it.",
        ["✨"] = "A star handpicked from the very night sky just for people who have earned it.",
        ["⭐"] = "A star handpicked from the very night sky just for people who have earned it.",
        ["💫"] = "A star handpicked from the very night sky just for people who have earned it.",
        ["[BEST SCRIPTER OAT]"] = "A decent tiny small contribution that partially improved tsbs camera system, arigato."
    },
    RigHelper = {
        ["Machine Gun Blows"] = "Cyborg",
        ["Ignition Burst"] = "Cyborg",
        ["Blitz Shot"] = "Cyborg",
        ["Jet Dive"] = "Cyborg",
        ["Thunder Kick"] = "Cyborg",
        ["Speedblitz Dropkick"] = "Cyborg",
        ["Flamewave Cannon"] = "Cyborg",
        Incinerate = "Cyborg",
        ["Flash Strike"] = "Ninja",
        ["Whirlwind Kick"] = "Ninja",
        Scatter = "Ninja",
        ["Explosive Shuriken"] = "Ninja",
        ["Twinblade Rush"] = "Ninja",
        ["Straight On"] = "Ninja",
        Carnage = "Ninja",
        ["Fourfold Flashstrike"] = "Ninja",
        Homerun = "Batter",
        Beatdown = "Batter",
        ["Grand Slam"] = "Batter",
        ["Foul Ball"] = "Batter",
        ["Foul Play"] = "Batter",
        Thrashing = "Batter",
        ["Line Drive"] = "Batter",
        Tornado = "Batter",
        ["Savage Tornado"] = "Batter",
        ["Brutal Beatdown"] = "Batter",
        ["Strength Difference"] = "Batter",
        ["Death Blow"] = "Batter",
        ["Quick Slice"] = "Blade",
        ["Atmos Cleave"] = "Blade",
        ["Pinpoint Cut"] = "Blade",
        ["Split Second Counter"] = "Blade",
        Sunset = "Blade",
        ["Solar Cleave"] = "Blade",
        Sunrise = "Blade",
        ["Atomic Slash"] = "Blade"
    },
    PrefabAnimations = {
        72451715583225,
        93546004428904,
        129945907044125,
        132259592388175,
        95575238948327,
        106755459092436,
        102814369422840,
        75502010126640,
        85813428590588,
        95000469063288,
        100558589307006,
        137561511768861,
        100558589307006,
        112620365240235,
        108974035701442,
        111487401271653,
        88023704984538,
        99451623559327,
        110898544937927,
        75547590335774,
        77727115892579,
        77727115892579,
        72568536674783,
        127774996303290,
        132024680948340,
        137624104134020,
        76530443909428,
        88677394781901,
        105811521074269,
        120992533725535,
        96865367566704,
        73060755698819,
        79761806706382,
        79761806706382,
        140164642047188,
        71377448806509,
        90072892650917,
        74844382738532,
        136370737633649,
        113166426814229,
        105405781808472,
        98542310119798,
        77509627104305,
        114586157428274,
        108041907008692,
        75318228407422,
        110655522279647,
        87635036278859,
        107265753683839,
        137356827034236,
        88314459925577,
        85669941767645,
        116753755471636,
        116153572280464,
        114095570398448,
        138443750790136,
        94395585475029,
        86490931396573,
        77727115892579,
        113625763890269,
        70512853043908,
        116005409979614,
        81827172076105,
        111448301389216,
        85551337049240,
        115069536837221,
        95063930300078,
        135277252555463,
        70497007064436,
        88314459925577,
        85669941767645,
        137356827034236,
        110655522279647,
        87635036278859,
        107265753683839,
        75318228407422,
        108041907008692,
        114586157428274,
        94722254043682,
        77509627104305,
        92964863598742,
        123218368431425,
        90802412666561,
        128934660661875,
        18182456608,
        18182425133,
        18897115785,
        18897116845,
        18897118507,
        18897119503,
        18897120868,
        18897121931,
        18170032354,
        18896229321,
        18896222853,
        18464351556,
        18464353914,
        18464356233,
        18464358704,
        18464372850,
        17857880283,
        17799224866,
        17838619895,
        17838006839,
        17464644182,
        17466449380,
        18440398084,
        18440406788,
        17889458563,
        17889461810,
        17889471098,
        17889290569,
        17278415853,
        17275798442,
        17275150809,
        17275795209,
        17857788598,
        17889083042,
        17858878027,
        17858878027,
        17859015788,
        17859055671,
        17363256069,
        16571461202,
        16572107136,
        16737255386,
        16571909908,
        15124858806,
        15123665491,
        15123914491,
        15129887320,
        16708190748,
        16699717165,
        14900168720,
        16734584478,
        15391323441,
        15487418517,
        16515503507,
        16515520431,
        16515448089,
        16552234590,
        15436465829,
        16062712948,
        15676072469,
        14920779925,
        16139708727,
        16139000053,
        16139002631,
        16139402582,
        16139108718,
        17824510628,
        17824512914,
        17824514728,
        17824518620,
        14901894832,
        15436218047,
        15436668469,
        16057411888,
        16082123712,
        15271263467,
        15145462680,
        15510840258,
        15520132233,
        15290930205,
        14004222985,
        13997092940,
        15279910941,
        15334974550,
        14001963401,
        15295895753,
        15295336270,
        15259161390,
        15240216931,
        15240176873,
        15162694192,
        14136436157,
        14003607057,
        14798721934,
        14798608838,
        14705929107,
        13380255751,
        14875667895,
        14048285180,
        14048349132,
        14712547902,
        14048336539,
        14719290328,
        14701242661,
        14809854900,
        14809836765,
        12983333733,
        14351441234,
        13556985475,
        14374357351,
        13927612951,
        13643152947,
        13634395775,
        14542032218,
        13639700348,
        14057231976,
        14046756619,
        14004235777,
        14527225892,
        14733282425,
        14351441234,
        14348269600,
        14347157007,
        14967219354,
        14348708797,
        14349470649,
        14299135500,
        14346824304,
        13876406148,
        13814873045,
        13813450889,
        125863680384625,
        13813448561,
        13814919604,
        13813955149,
        13632347366,
        13632671563,
        13875769358,
        13881335713,
        13875169992,
        13633468484,
        13037862984,
        13560306510,
        13146710762,
        13309500827,
        13377153603,
        13497875049,
        13630786846,
        13631554970,
        13499771836,
        13370310513,
        13390230973,
        13378751717,
        13378708199,
        13501296372,
        13379003796,
        13362587853,
        13376962659,
        13309500827,
        13376869471,
        13362587853,
        13365849295,
        13083332742,
        13491635433,
        13296577783,
        13295919399,
        13295936866,
        13532562418,
        13532600125,
        13532604085,
        13294471966,
        13294790250,
        123005629431309,
        100059874351664,
        104895379416342,
        134775406437626,
        12510170988,
        10468665991,
        10479335397,
        10466974800,
        10471478869,
        12772543293,
        12684390285,
        12296882427,
        12272894215,
        12342141464,
        10471336737,
        10470104242,
        10503381238,
        11365563255,
        10469493270,
        10469630950,
        10469639222,
        10469643643,
        10480796021,
        10480793962,
        10491993682,
        11343318134,
        13785666020,
        12832023590,
        12832505612,
        12830917034,
        12296882427,
        12296113986,
        12307656616,
        12309835105,
        12447247483,
        13784794366,
        13813099821,
        12273188754,
        12272894215,
        12618271998,
        12463072679,
        12467789963,
        12460977270,
        13603396939,
        12461540679,
        71060716968719,
        114763770211803,
        105811521074269,
        88677394781901,
        12502664044,
        12509505723,
        12534735382,
        12971270638
    },
    Vaulted = { "Freezing Path", "Frost Forge", "Multi Ice Slash", "Permafrost", "Judgement Chain", "Double Trouble", "Snowball", "Flame M1", "Downslam Finisher", "Forward Dash Attack", "Trashcan", "Seismic Fist", "Rising Fist", "Ice Hammer", "Last BreathOld", "Ice HammerOld", "Pinpoint Cut Air Variation Finisher" },
    Skillsets = {
        Pirate = {
            Order = 1,
            ID = 134261571085995,
            Name = "The Strongest Pirate",
            UltimateName = "YOU\'RE ALL DOOMED!",
            Hero = true,
            Base = { "Sweep", "Shatter", "Blast Clutch", "Tremmor", "Spine Splitter" },
            Ultimate = {},
            Glow = Color3.new(0.0745098, 0.521569, 1)
        },
        KJ = {
            Order = 1,
            ID = 17140853847,
            Name = "KJ",
            UltimateName = "20 SERIES",
            Hero = true,
            Base = { "Ravage", "Swift Sweep", "Collateral Ruin", "Spiraling Storm" },
            Ultimate = { "Stoic Bomb", "20-20-20 Dropkick", "Five Seasons", "Unlimited Flex Works" },
            Glow = Color3.new(1, 0.4, 0.411765)
        },
        Royale = {
            UltimateName = "CLASSLESS",
            Exclude = true,
            Base = {},
            Ultimate = {},
            Indicator = {
                Sound = "rbxassetid://14405177812",
                Volume = 1
            }
        },
        Bald = {
            SpecialDuring = "Death Counter",
            Order = 1,
            ID = 15114667107,
            UltimateTime = nil,
            UltimateName = "SERIOUS MODE",
            Name = "The Strongest Hero",
            Hero = true,
            Base = { "Normal Punch", "Consecutive Punches", "Shove", "Uppercut" },
            Ultimate = { "Death Counter", "Table Flip", "Serious Punch", "Omni Directional Punch" },
            Indicator = {
                Sound = "rbxassetid://14405177812",
                Volume = 1
            },
            Glow = Color3.new(1, 0.52549, 0.533333)
        },
        Hunter = {
            SpecialDuring = "Flowing Water",
            Order = 2,
            ID = 15124465439,
            UltimateTime = 42.5,
            UltimateName = "RAMPAGE",
            Name = "Hero Hunter",
            Hero = false,
            Base = { "Flowing Water", "Lethal Whirlwind Stream", "Hunter\'s Grasp", "Prey\'s Peril" },
            Ultimate = { "Water Stream Cutting Fist", "The Final Hunt", "Rock Splitting Fist", "Crushed Rock" },
            Indicator = {
                Sound = "rbxassetid://14405177437",
                Volume = 0.75
            },
            Mastery = { "Monster" },
            Glow = Color3.new(0.364706, 0.745098, 1)
        },
        Monster = {
            IsMastery = true,
            Order = 15,
            ID = 92669838586269,
            UltimateTime = 42.5,
            UltimateName = "LIMIT BREAKER",
            Name = "Monster Form",
            Hero = false,
            Base = { "Doom Dive", "Crowd Buster", "Hammer Heel", "Binding Cloth" },
            Ultimate = { "Hunter\'s Mark", "Great Fajin", "God Slayer", "Sky Ripping Fist" },
            CosmicUltimate = { "Nuclear Fission", "Singularity", "Gamma Ray Burst", "Great Fajin" },
            Indicator = {
                Sound = "rbxassetid://114127200721118",
                Volume = 0.75
            },
            Glow = Color3.new(1, 0.0823529, 0.219608)
        },
        Virus = {
            Special = "Corrupted Spikes",
            Order = 17,
            ID = 112428361954295,
            UltimateTime = 68,
            UltimateName = "FATAL CORRUPTION",
            Name = "Virus Overlord",
            Hero = true,
            Base = { "Searing Shot", "Blazing Downfall", "Laser Rush", "Twinblade Step" },
            Ultimate = { "Cryptic Rushdown", "Viral Cut", "Infernal Blades", "Kernel Panic" },
            Indicator = {
                Sound = "rbxassetid://99775904353595",
                Volume = 1
            },
            Glow = Color3.new(1, 0.078431, 0.078431)
        },
        Shinji = {
            Order = 18,
            ID = 137804723833957,
            UltimateTime = 75,
            UltimateName = "WARRIOR\'S GRIEF",
            Name = "Shinji",
            Hero = true,
            Base = { "Nunchuck Flurry", "Body Flicker", "Lightning Flash", "Flashstep Fury" },
            Ultimate = { "Iron Onslaught", "Lightning Rampage", "Draco Meteor", "Volt Drive" },
            Indicator = {
                Sound = "rbxassetid://99775904353595",
                Volume = 1
            },
            Glow = Color3.new(0, 0.917647, 1)
        },
        Zombie = {
            SpecialDuring = "Sky High",
            Order = 16,
            ID = 105242594360882,
            UltimateTime = 42.5,
            UltimateName = "UNKILLABLE",
            Name = "Undying Hero",
            Hero = true,
            Base = { "Grave Maker", "Blast Breaker", "Point Blank", "Crossfire", "Sky High", "Cut Through", "Machete Barrage", "Combo", "Six Feet Under", "Air Support", "Strafing Run" },
            Ultimate = { "Arsenal", "Sky High", "Stay Put", "Devastation", "Phantom Frenzy", "High Caliber", "Six Feet Under", "Intervention", "Strafing Run", "Air Support" },
            Indicator = {
                Sound = "rbxassetid://108596529967175",
                Volume = 1
            },
            Glow = Color3.new(0.75, 0.05, 0.08)
        },
        Purple = {
            Order = 8,
            ID = 18434673438,
            UltimateTime = 42.5,
            UltimateName = "DRAGON \'S DESCENT",
            Name = "Martial Artist",
            Hero = true,
            Base = { "Bullet Barrage", "Vanishing Kick", "Whirlwind Drop", "Head First" },
            Ultimate = { "Grand Fissure", "Twin Fangs", "Earth Splitting Strike", "Last Breath" },
            Indicator = {
                Sound = "rbxassetid://18435612327",
                Volume = 0.75
            },
            Glow = Color3.new(0.6, 0.564706, 1)
        },
        Cyborg = {
            Order = 3,
            ID = 15143528856,
            UltimateTime = 43,
            UltimateName = "MAXIMUM ENERGY OUTPUT",
            Name = "Destructive Cyborg",
            Hero = true,
            Base = { "Machine Gun Blows", "Ignition Burst", "Blitz Shot", "Jet Dive", "Speedblitz Dropkick" },
            Ultimate = { "Thunder Kick", "Speedblitz Dropkick", "Flamewave Cannon", "Incinerate" },
            Indicator = {
                Sound = "rbxassetid://14405177937",
                Volume = 0.75
            },
            Glow = Color3.new(1, 0.4, 0.411765)
        },
        Ninja = {
            SpecialDuring = "Explosive Shuriken",
            Order = 4,
            ID = 15114672498,
            UltimateTime = 43,
            UltimateName = "CAN YOU EVEN SEE ME?",
            Name = "Deadly Ninja",
            Hero = false,
            Base = { "Flash Strike", "Whirlwind Kick", "Scatter", "Explosive Shuriken" },
            Ultimate = { "Twinblade Rush", "Straight On", "Carnage", "Fourfold Flashstrike" },
            Indicator = {
                Sound = "rbxassetid://14405177701",
                Volume = 0.75
            },
            Glow = Color3.new(0.6, 0.564706, 1)
        },
        Batter = {
            Special = "Head Bash",
            Order = 5,
            ID = 15143529209,
            UltimateTime = 43,
            UltimateName = "PUMPED UP",
            Name = "Brutal Demon",
            Hero = true,
            Base = { "Homerun", "Beatdown", "Grand Slam", "Foul Ball", "Death Blow" },
            Ultimate = { "Savage Tornado", "Brutal Beatdown", "Strength Difference", "Death Blow" },
            Indicator = {
                Sound = "rbxassetid://14405177575",
                Volume = 1
            },
            Glow = Color3.new(1, 1, 1)
        },
        Blade = {
            SpecialDuring = "Quick Slice",
            Order = 6,
            ID = 15143528539,
            UltimateTime = 43,
            UltimateName = "SCORCHING BLADE",
            Name = "Blade Master",
            Hero = true,
            Base = { "Quick Slice", "Atmos Cleave", "Pinpoint Cut", "Split Second Counter", "Sunset" },
            Ultimate = { "Sunset", "Solar Cleave", "Sunrise", "Atomic Slash" },
            Indicator = {
                Sound = "rbxassetid://15398355537",
                Volume = 1
            },
            Glow = Color3.new(1, 0.235294, 0)
        },
        Esper = {
            SpecialDuring = "Crushing Pull",
            SpecialHidden = "Focus",
            Order = 7,
            ID = 16136325038,
            UltimateTime = 43,
            UltimateName = "BERSERK",
            Name = "Wild Psychic",
            Hero = true,
            Base = { "Crushing Pull", "Windstorm Fury", "Stone Coffin", "Expulsive Push", "Terrible Tornado" },
            Ultimate = { "Cosmic Strike", "Psychic Ricochet", "Terrible Tornado", "Sky Snatcher" },
            Indicator = {
                Sound = "rbxassetid://16136683894",
                Volume = 1
            },
            Glow = Color3.new(0.490196, 1, 0.52549)
        },
        Tech = {
            Special = "Trinity Tear Variant",
            Order = 8,
            ID = 113596928331434,
            UltimateTime = 43,
            UltimateName = "IRON GIANT",
            Name = "Tech Prodigy",
            Hero = true,
            Base = { "Weboom", "Plasma Cannon", "Trinity Tear", "Twin Burst", "Heads or Tails" },
            Ultimate = { "Photon Edge", "Photon Dive", "Conquest", "Missiles" },
            Indicator = {
                Sound = "rbxassetid://16136683894",
                Volume = 1
            },
            Glow = Color3.new(1, 0.65098, 0.666667)
        },
        ["Crab Boss"] = {
            Order = 9,
            ID = 18906334004,
            Name = "Crab Boss",
            UltimateName = "?",
            Hero = true,
            Base = {},
            Ultimate = {},
            Glow = Color3.new(1, 0.52549, 0.533333)
        },
        Sorcerer = {
            Order = 10,
            ID = 15143528348,
            Name = "Sorcerer",
            UltimateName = "SORCERER",
            Hero = true,
            Base = { "Infinity", "Repulse", "Erase", "Attract" },
            Ultimate = {},
            Glow = Color3.new(0.364706, 0.745098, 1)
        }
    },
    BaseM1 = {
        Fist = { 10469493270, 10469630950, 10469639222, 10469643643 },
        Bat = { 14004222985, 13997092940, 14001963401, 14136436157 },
        Ninjato = { 13370310513, 13390230973, 13378751717, 13378708199 },
        Katana = { 15259161390, 15240216931, 15240176873, 15162694192 },
        LightningFist = { 89044067797964, 74334194837918, 94353845974131, 80601239139774 },
        HunterFist = { 13532562418, 13532600125, 13532604085, 13294471966 },
        ZombieFist = {
            Axe = { 125361499827663, 105701432344953, 104293439261333, 114460992057353 },
            Deagles = { 111644455066361, 112778933066374, 80488470577181, 117726521294150 },
            Machete = { 99794540823097, 121075559977752, 109310151167375, 101609009957943 },
            Shotgun = { 97702234977209, 136834606687014, 137556620675474, 115406134600395 }
        },
        CyborgFist = { 13491635433, 13296577783, 13295919399, 13295936866 },
        EsperFist = { 16515503507, 16515520431, 16515448089, 16552234590 },
        KJFist = { 17325510002, 17325513870, 17325522388, 17325537719 },
        PurpleFist = { 17889458563, 17889461810, 17889471098, 17889290569 },
        Uppercut = { 13379003796, 10503381238 },
        Downslam = { 10470104242 },
        Tech = { 123005629431309, 100059874351664, 104895379416342, 134775406437626 },
        Virus = { 136030088213826, 78579132819150, 77920158141984, 128726843380705 },
        Shinji = { 121400280274237, 72089308175703, 81334391993595, 78007866623460 },
        Monster = { 122482492364036, 125882667406347, 134822631853770, 76602138940033 }
    },
    PirateWhitelist = { 747447782, 3350014406, 1001242712 },
    ConceptWhitelist = { 747447782, 3350014406 },
    AllAccessOwners = { 1643869473 },
    AllAccessExcept = {
        "Discipline",
        "Suits",
        "Mike Walk",
        "Cauldron",
        "Vampire Aura",
        "Crow Aura",
        "Graveyard Aura",
        "Puppeteer",
        "Bones",
        "Fancy",
        "Candy Bowl",
        "Ego",
        "Wazaaapp",
        "Deltoids",
        "Headless head",
        "Legless leg",
        "Flying Broom",
        "Bones Aura",
        "Bat Aura",
        "Spectral Aura",
        "Evil Aura",
        "Chain Aura",
        "Skulls Aura",
        "Pumpkin Aura",
        "Spirit Aura",
        "Pink Souls Aura",
        "Green Slime Aura",
        "Purple Smoke Aura",
        "Horns",
        "Ghost Horn",
        "Elbow Horn",
        "Shoulder Horn",
        "Mask Horn",
        "Halo",
        "Double Horn",
        "Mask",
        "All Knowing",
        "Lightning Wings",
        "Wrists Of Ruin",
        "Spikes",
        "Kaminari",
        "Pillow",
        "Low",
        "The Hunt",
        "Flames Of Atar",
        "Hotdog Stand",
        "Gang Fight",
        "Pico",
        "Philly Nice",
        "Master Of All",
        "Snowmei",
        "Gingerbread",
        "Hei Party",
        "Praise the Lord",
        "Doom",
        "Sleigh Ride",
        "Nut Cracker",
        "Dance of Night",
        "Jay Walking",
        "Wobbly Hero",
        "Prince of Roblox",
        "Aura Monster",
        "RAHHHH",
        "Release the Ghouls",
        "Headlock",
        "In My Head",
        "Jubi Slide",
        "Sturdy Dance",
        "Smile Dance",
        "Rat Dance",
        "I am L",
        "Angel Wings",
        "Shadow Cloak",
        "Soul Cloak",
        "White Cap",
        "Straw Hat",
        "Krampus Horns",
        "Turtle Shell",
        "Ice Crown",
        "Cozy Scarf",
        "Red Scarf",
        "Frostbitten",
        "Holly Leaves",
        "Reindeer Bell",
        "Bell Gauntlets",
        "Candy Horns",
        "Frozen Crest",
        "Festive Lights",
        "Arm Ribbon",
        "Candy Claws",
        "Santa Hat",
        "Angels Halo",
        "Minty Horns",
        "Candy Cane Aura",
        "Presents Aura",
        "Flow Aura",
        "Tendril Aura",
        "Code Aura",
        "Holy Aura",
        "Esper Aura",
        "Sparks Aura",
        "Demon Soul"
    },
    Admins = { 0, 8874560414, 4041635170, 1241352401, 3350014406, 3891230967, 681405668, 7832903582, 1001242712, 138249029, 3414432341, 339633571, 1059541187, 1148708686, 33963357, 58214194, 747447782, 2039323684, 430966809, 202693941, 3673381374 },
    Intros = {
        Ninja = {
            id = 15957361339,
            sound = { "rbxassetid://15956555583", 1 }
        },
        Monster = {
            id = 71448437747168,
            sound = { "rbxassetid://122693032940811", 1 }
        },
        Purple = {
            id = 18435303746,
            sound = { "rbxassetid://18435468901", 1 }
        },
        KJ = {
            id = 17325160621,
            sound = { "rbxassetid://17325174223", 1 }
        },
        Batter = {
            id = 15957371124,
            sound = { "rbxassetid://15956568211", 1 }
        },
        Hunter = {
            id = 15957376722,
            sound = { "rbxassetid://15956575080", 0.75 }
        },
        Cyborg = {
            id = 15957374019,
            sound = { "rbxassetid://15958081297", 2 }
        },
        Bald = {
            id = 15957366251,
            sound = { "rbxassetid://15956666275", 3 }
        },
        Blade = {
            id = 15983615423,
            sound = { "rbxassetid://15983408349", 1 }
        },
        Esper = {
            id = 16136144568,
            sound = { "rbxassetid://16136569377", 2 }
        },
        Tech = {
            id = 119169968232874,
            sound = { "rbxassetid://89798295291739", 3 }
        }
    },
    Special = {
        [138249029] = "CursedArmParticle",
        [747447782] = "SpecOutline",
        [3350014406] = "SpecOutline",
        [994994173] = "CursedArmParticle",
        [1001242712] = "SpecOutline",
        [2039323684] = "BlackWhiteAura"
    },
    Cosmetics = {
        { "Special Stuff", 10000000000, "rbxassetid://17140774329", "aura" },
        { "Custom Cape", 2000000000, "rbxassetid://17140755709", "cosmetic" },
        { "Guild Cape", 1000000, "rbxassetid://17139038442", "cosmetic" },
        { "Void Aura", 35700, "rbxassetid://90444878605558", "aura" },
        { "Frozen Aura", 33500, "rbxassetid://91279017187121", "aura" },
        { "Love Aura", 32750, "rbxassetid://137099752355413", "aura" },
        { "Flower Aura", 31500, "rbxassetid://107246440880503", "aura" },
        { "Shadow Aura", 20000, "rbxassetid://17855955602", "aura" },
        { "Gold Aura", 30000, "rbxassetid://83245974392432", "aura" },
        { "Midnight Aura", 25000, "rbxassetid://75022935096767", "aura" },
        { "Burning Aura", 10000, "rbxassetid://17855957730", "aura" },
        { "Crimson Aura", 9500, "rbxassetid://115711460384947", "aura" },
        { "Graceful Aura", 9000, "rbxassetid://17855866639", "aura" },
        { "Glitch Aura", 8250, "rbxassetid://88754428841002", "aura" },
        { "Colorful Aura", 7500, "rbxassetid://116175503488055", "aura" },
        { "Error Aura", 6700, "rbxassetid://102105195737574", "aura" },
        { "Stench Aura", 5900, "rbxassetid://17855866449", "aura" },
        {
            "Sparkle Crown",
            100000000,
            "rbxassetid://109265681498827",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    {
                        "Beams",
                        "Hue",
                        Color3.fromRGB(4, 85, 215),
                        Parts = { "Attachment", "Dots", "Specs", "SpecsBall2" }
                    },
                    {
                        "Middle",
                        "Flat",
                        Color3.fromRGB(96, 18, 145),
                        Parts = { "Core", "CoreGlow", "Light" }
                    }
                }
            }
        },
        { "Cursed Aura", 10000, "rbxassetid://80133605138848", "aura" },
        {
            "Eternal Flame Aura",
            100000000,
            "rbxassetid://98235331892902",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Main", "Breathe", Color3.fromRGB(57, 70, 255) },
                    { "Breath", "Breathe", Color3.fromRGB(140, 70, 255) }
                },
                Options = { {
                        "Breathing",
                        "Still",
                        Invert = true
                    }, {
                        "Ash",
                        "NoAsh",
                        Invert = true
                    } }
            }
        },
        { "Snow Aura", 30000, "rbxassetid://114597060242717", "aura" },
        {
            "Beast Aura",
            100000000,
            "rbxassetid://133004640256742",
            "aura",
            Exclusive = true
        },
        {
            "Chained Aura",
            100000000,
            "rbxassetid://106964873989140",
            "aura",
            Exclusive = true
        },
        {
            "Spring Aura",
            100000000,
            "rbxassetid://119925353663862",
            "aura",
            Exclusive = true
        },
        {
            "Iridescent Aura",
            100000000,
            "rbxassetid://121226701075862",
            "aura",
            Exclusive = true
        },
        {
            "System Aura",
            100000000,
            "rbxassetid://81871433894719",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(52, 82, 255) }
                }
            }
        },
        {
            "Bones Aura",
            100000000,
            "rbxassetid://119599676028706",
            "aura",
            Exclusive = true,
            Halloween = true,
            Packages = {
                [82907945] = "Boy",
                [82987757] = "Girl"
            },
            Edit = {
                Paint = {
                    { "Bones", "GrayFx", Color3.fromRGB(255, 255, 255) }
                },
                Options = { {
                        "Bones",
                        "NoBeams",
                        Invert = true
                    }, {
                        "Aura",
                        "NoParticles",
                        Invert = true
                    } }
            }
        },
        {
            "Bat Aura",
            100000000,
            "rbxassetid://111572362766398",
            "aura",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Paint = {
                    { "Glow", "ColoredFx", Color3.fromRGB(126, 8, 14) }
                }
            }
        },
        {
            "Spectral Aura",
            100000000,
            "rbxassetid://80775210424848",
            "aura",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(42, 255, 188) }
                }
            }
        },
        {
            "Evil Aura",
            100000000,
            "rbxassetid://82914338556316",
            "aura",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(255, 42, 53) }
                }
            }
        },
        {
            "Chain Aura",
            100000000,
            "rbxassetid://82883945442674",
            "aura",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(0, 89, 255) }
                }
            }
        },
        {
            "Vampire Aura",
            100000000,
            "rbxassetid://114296687007588",
            "aura",
            Exclusive = true,
            Halloween = true
        },
        {
            "Crow Aura",
            100000000,
            "rbxassetid://105030758479873",
            "aura",
            Exclusive = true,
            Halloween = true
        },
        {
            "Graveyard Aura",
            100000000,
            "rbxassetid://82980702007824",
            "aura",
            Exclusive = true,
            Halloween = true
        },
        {
            "Skulls Aura",
            100000000,
            "rbxassetid://128687692028848",
            "aura",
            Exclusive = true,
            Halloween = true,
            Display = "Undead Aura"
        },
        {
            "Pumpkin Aura",
            100000000,
            "rbxassetid://82441264687214",
            "aura",
            Exclusive = true,
            Halloween = true,
            Display = "Harvest Aura"
        },
        {
            "Spirit Aura",
            100000000,
            "rbxassetid://90888163145664",
            "aura",
            Exclusive = true,
            Halloween = true,
            Display = "Wraith Aura"
        },
        {
            "Pink Souls Aura",
            100000000,
            "rbxassetid://85148571237355",
            "aura",
            Exclusive = true,
            Halloween = true,
            Display = "Hex Aura"
        },
        {
            "Green Slime Aura",
            100000000,
            "rbxassetid://123551222614438",
            "aura",
            Exclusive = true,
            Halloween = true,
            Display = "Plague Aura"
        },
        {
            "Purple Smoke Aura",
            100000000,
            "rbxassetid://122034998621191",
            "aura",
            Exclusive = true,
            Halloween = true,
            Display = "Abyss Aura"
        },
        { "Slinky", 20000, "rbxassetid://18183755570", "cosmetic" },
        { "Ruler Cape", 17500, "rbxassetid://70455910113728", "cosmetic" },
        { "Webbed Cape", 15000, "rbxassetid://82572097923242", "cosmetic" },
        {
            "Warden Cape",
            12500,
            "rbxassetid://100803534854178",
            "cosmetic",
            Edit = {
                Paint = {
                    { "Cape", "Set", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Desert Cape",
            10500,
            "rbxassetid://18182263066",
            "cosmetic",
            Edit = {
                Paint = {
                    { "Cape", "Tint", Color3.fromRGB(255, 194, 112) }
                }
            }
        },
        { "Divine Wheel", 10000, "rbxassetid://17824308335", "cosmetic" },
        {
            "Spiky Cape",
            9500,
            "rbxassetid://18182263573",
            "cosmetic",
            Edit = {
                Paint = {
                    { "Cape", "Set", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Fur Cape",
            9000,
            "rbxassetid://18182263767",
            "cosmetic",
            Edit = {
                Paint = {
                    { "Cape", "Tint", Color3.fromRGB(10, 10, 10) }
                }
            }
        },
        { "Blood Scarf", 8500, "rbxassetid://18182262939", "cosmetic" },
        {
            "Torn Headband",
            8000,
            "rbxassetid://18182263365",
            "cosmetic",
            Edit = {
                Move = Vector3.new(0, 0.35, 0),
                Turn = Vector3.new(20, 20, 20),
                Paint = {
                    { "Band", "Set", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Headband",
            7500,
            "rbxassetid://18182263961",
            "cosmetic",
            Edit = {
                Move = Vector3.new(0, 0.35, 0),
                Turn = Vector3.new(20, 20, 20),
                Paint = {
                    { "Band", "Tint", Color3.fromRGB(71, 71, 71) }
                }
            }
        },
        {
            "Invisible Providence",
            7500,
            "rbxassetid://102239096995858",
            "cosmetic",
            Display = "Phantom Grasp"
        },
        { "Bandage Wrap", 7000, "rbxassetid://17824222445", "cosmetic" },
        {
            "Waist Sash",
            6600,
            "rbxassetid://17838057309",
            "cosmetic",
            Edit = {
                Paint = {
                    { "Sash", "Set", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        { "Leg Iron", 6200, "rbxassetid://17846070680", "cosmetic" },
        {
            "White Scarf",
            900,
            "rbxassetid://17856005701",
            "cosmetic",
            Edit = {
                Move = Vector3.new(0, 0.7, 0),
                MoveMin = Vector3.new(0, 0, 0),
                Paint = {
                    { "Scarf", "Set", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Rudos Gloves",
            25000,
            "rbxassetid://105247575378413",
            "cosmetic",
            Display = "Scrapfists"
        },
        { "Gauntlets", 27500, "rbxassetid://123412717164429", "cosmetic" },
        {
            "Hunters Cape",
            100000000,
            "rbxassetid://89462767438235",
            "cosmetic",
            Exclusive = true,
            Display = "Hunter\'s Cape",
            Edit = {
                Paint = {
                    { "Cape", "Tint", Color3.fromRGB(146, 109, 86) }
                }
            }
        },
        {
            "Cowboy Hat",
            100000000,
            "rbxassetid://77522298298453",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Paint = {
                    { "Hat", "Tint", Color3.fromRGB(218, 174, 137) },
                    { "Goggles", "Under", Color3.fromRGB(215, 190, 190) }
                }
            }
        },
        {
            "NPC Gem",
            100000000,
            "rbxassetid://91761745357269",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Gem", "Set", Color3.fromRGB(91, 255, 21) }
                }
            }
        },
        {
            "Red Shades",
            100000000,
            "rbxassetid://137991578675980",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.33, -0.55),
                Paint = {
                    { "Shades", "All", Color3.fromRGB(255, 23, 23) }
                }
            }
        },
        {
            "Gleam Eye",
            30000,
            "rbxassetid://124798978822545",
            "cosmetic",
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Color = true,
                Options = { { "Swap Eye", "Mirror" }, { "Both Eyes", "Pair" } }
            }
        },
        {
            "Rigel Gloves",
            100000000,
            "rbxassetid://107130142289910",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Base", "Tint", Color3.fromRGB(147, 11, 23) },
                    { "Gem", "Glow", Color3.fromRGB(17, 46, 255) }
                }
            }
        },
        {
            "Monkey King",
            100000000,
            "rbxassetid://124244587261866",
            "cosmetic",
            Exclusive = true
        },
        {
            "Shermy",
            22500,
            "rbxassetid://103112833258672",
            "cosmetic",
            Display = "Wanderer\'s Cap",
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(15, 15, 15)
            }
        },
        {
            "Drums",
            100000000,
            "rbxassetid://133749456979091",
            "cosmetic",
            Exclusive = true
        },
        {
            "All Knowing",
            100000000,
            "rbxassetid://115315154073070",
            "cosmetic",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Paint = {
                    { "Ball", "Set", Color3.fromRGB(255, 222, 90) }
                },
                Options = { {
                        "Bounce",
                        "Hover",
                        Invert = true
                    } }
            }
        },
        {
            "Horns",
            100000000,
            "rbxassetid://91426847963073",
            "cosmetic",
            Display = "Void Horns",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.82, -0.34),
                Paint = {
                    { "Horns", "All", Color3.fromRGB(148, 60, 255) }
                }
            }
        },
        {
            "Ghost Horn",
            100000000,
            "rbxassetid://124814442473493",
            "cosmetic",
            Display = "Spectral Horns",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0.26, 0.87, -0.64),
                Paint = {
                    { "Horns", "All", Color3.fromRGB(255, 224, 130) }
                }
            }
        },
        {
            "Elbow Horn",
            100000000,
            "rbxassetid://138676832296126",
            "cosmetic",
            Display = "Spectral Ornaments",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Limb = "Left Arm",
                Pivot = Vector3.new(-0.21, -0.02, 0),
                Limbs = { "Right Arm" },
                MirrorLimbs = { "Right Arm" },
                Paint = {
                    { "Horns", "All", Color3.fromRGB(255, 224, 130) }
                }
            }
        },
        {
            "Shoulder Horn",
            100000000,
            "rbxassetid://111539591120403",
            "cosmetic",
            Display = "Demonic Armament",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Limb = "Left Arm",
                Pivot = Vector3.new(-0.28, 1.45, 0),
                Limbs = { "Right Arm" },
                MirrorLimbs = { "Right Arm" },
                Paint = {
                    { "Horns", "All", Color3.fromRGB(255, 30, 30) }
                }
            }
        },
        {
            "Mask Horn",
            100000000,
            "rbxassetid://97701843658003",
            "cosmetic",
            Display = "Ono Horns",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.27, -0.39),
                Paint = {
                    { "Mask", "All", Color3.fromRGB(255, 0, 4) }
                }
            }
        },
        {
            "Halo",
            100000000,
            "rbxassetid://101721620273534",
            "cosmetic",
            Display = "Demonic Halo",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.72, -0.04),
                Paint = {
                    { "Halo", "All", Color3.fromRGB(255, 76, 76) }
                }
            }
        },
        {
            "Double Horn",
            100000000,
            "rbxassetid://97327550056883",
            "cosmetic",
            Display = "Demonic Horns",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.68, -0.05),
                Paint = {
                    { "Horns", "All", Color3.fromRGB(138, 20, 20) }
                },
                Options = { { "Hover", "Float" } }
            }
        },
        {
            "Mask",
            100000000,
            "rbxassetid://113334611865236",
            "cosmetic",
            Display = "Moon Mask",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.08, -0.37),
                Paint = {
                    { "Glow", "All", Color3.fromRGB(73, 137, 255) },
                    { "Mask", "SetSA", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Lightning Wings",
            100000000,
            "rbxassetid://104606056287676",
            "cosmetic",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Limb = "Torso",
                Pivot = Vector3.new(0, 0.84, 0.78),
                Paint = {
                    { "Wings", "All", Color3.fromRGB(255, 166, 42) }
                },
                Options = { {
                        "Lightning",
                        "NoFx:Lightning",
                        Invert = true
                    } }
            }
        },
        {
            "Wrists Of Ruin",
            100000000,
            "rbxassetid://112858198644327",
            "cosmetic",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Limb = "Left Arm",
                Pivot = Vector3.new(-0.39, -0.12, 0),
                Limbs = { "Right Arm" },
                MirrorLimbs = { "Right Arm" },
                Paint = {
                    { "Glow", "All", Color3.fromRGB(255, 76, 76) },
                    { "Cuffs", "SetSA", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Spikes",
            100000000,
            "rbxassetid://75483211529558",
            "cosmetic",
            Display = "Cursed Thorns",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Limb = "Torso",
                Pivot = Vector3.new(0, 0.47, 0.85),
                Paint = {
                    { "Spikes", "All", Color3.fromRGB(226, 69, 205) }
                }
            }
        },
        {
            "Kaminari",
            100000000,
            "rbxassetid://102922618446264",
            "cosmetic",
            Exclusive = true,
            Halloween = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Limb = "Torso",
                Pivot = Vector3.new(0, 0.24, 1.27),
                Paint = {
                    { "Wings", "All", Color3.fromRGB(49, 114, 255) }
                }
            }
        },
        {
            "Winter Nevermore",
            100000000,
            "rbxassetid://91195450679056",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.1, -0.5),
                Paint = {
                    { "Mask", "All", Color3.fromRGB(120, 248, 255) },
                    {
                        "Effects",
                        "Fx",
                        Color3.fromRGB(59, 182, 249),
                        Follow = "Mask"
                    }
                },
                Options = { {
                        "Sync FX",
                        "Split:Effects",
                        Invert = true
                    } }
            }
        },
        {
            "Winter Antlers",
            100000000,
            "rbxassetid://125884997930096",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.55, 0.05),
                Paint = {
                    { "Antlers", "All", Color3.fromRGB(120, 248, 255) },
                    {
                        "Effects",
                        "Fx",
                        Color3.fromRGB(37, 171, 255),
                        Follow = "Antlers"
                    }
                },
                Options = { {
                        "Sync FX",
                        "Split:Effects",
                        Invert = true
                    } }
            }
        },
        {
            "Owl Visor",
            100000000,
            "rbxassetid://96502989499369",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.07, -0.5),
                Paint = {
                    {
                        "Mask",
                        "Part",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "OwlMask" }
                    },
                    {
                        "Markings",
                        "All",
                        Color3.fromRGB(211, 53, 22),
                        Parts = { "Pattern" }
                    },
                    {
                        "Eyes",
                        "All",
                        Color3.fromRGB(211, 53, 22),
                        Parts = { "Eyes", "Main" }
                    }
                }
            }
        },
        {
            "Hollow Fur",
            100000000,
            "rbxassetid://108124587666207",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Fur", "All", Color3.fromRGB(48, 165, 255) }
                }
            }
        },
        {
            "Frozen Halo",
            100000000,
            "rbxassetid://73777270489294",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 1, 0.35),
                MoveMin = Vector3.new(-0.35, -0.35, -0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.26, 0.05),
                Paint = {
                    { "Halo", "All", Color3.fromRGB(71, 160, 255) },
                    {
                        "Effects",
                        "Fx",
                        Color3.fromRGB(46, 184, 255),
                        Follow = "Halo"
                    }
                },
                Options = { {
                        "Sync FX",
                        "Split:Effects",
                        Invert = true
                    } }
            }
        },
        {
            "Frozen Crown",
            100000000,
            "rbxassetid://77863663200019",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Crown", "All", Color3.fromRGB(55, 145, 255) },
                    {
                        "Effects",
                        "Fx",
                        Color3.fromRGB(146, 206, 255),
                        Follow = "Crown"
                    }
                },
                Options = { {
                        "Sync FX",
                        "Split:Effects",
                        Invert = true
                    } }
            }
        },
        {
            "Angel Wings",
            100000000,
            "rbxassetid://101490559635710",
            "cosmetic",
            Exclusive = true
        },
        {
            "Shadow Cloak",
            100000000,
            "rbxassetid://128648433609727",
            "cosmetic",
            Exclusive = true
        },
        {
            "Soul Cloak",
            100000000,
            "rbxassetid://77708468422135",
            "cosmetic",
            Exclusive = true
        },
        {
            "White Cap",
            100000000,
            "rbxassetid://111632905594905",
            "cosmetic",
            Exclusive = true
        },
        {
            "Straw Hat",
            100000000,
            "rbxassetid://116538130943726",
            "cosmetic",
            Exclusive = true
        },
        {
            "Gubby",
            100000000,
            "rbxassetid://83672124064748",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Gubby", "SetSA", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Frost Wings",
            100000000,
            "rbxassetid://86216567472102",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    {
                        "Wings",
                        "All",
                        Color3.fromRGB(165, 216, 255),
                        Parts = { "Plane.003", "M", "FrostWingsRoot" }
                    },
                    {
                        "Tail",
                        "All",
                        Color3.fromRGB(165, 216, 255),
                        Parts = { "Plane.005", "T1" },
                        Follow = "Wings"
                    },
                    {
                        "Effects",
                        "Fx",
                        Color3.fromRGB(146, 206, 255),
                        Follow = "Wings"
                    }
                },
                Options = { {
                        "Wings",
                        "Hide:Wings",
                        Invert = true
                    }, {
                        "Tail",
                        "Hide:Tail",
                        Invert = true
                    }, {
                        "Sync Tail",
                        "Split:Tail",
                        Invert = true
                    }, {
                        "Sync FX",
                        "Split:Effects",
                        Invert = true
                    } }
            }
        },
        {
            "Dragon Gauntlets",
            100000000,
            "rbxassetid://74208525106527",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Glow", "All", Color3.fromRGB(91, 59, 248) },
                    { "Gauntlets", "SetSA", Color3.fromRGB(136, 136, 136) }
                }
            }
        },
        {
            "Clown Mask",
            100000000,
            "rbxassetid://95269520841707",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0, -0.5),
                Paint = {
                    {
                        "Paint",
                        "SA",
                        Color3.fromRGB(254, 79, 155),
                        Parts = { "ClownMaskShell" }
                    },
                    {
                        "Face",
                        "Part",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "ClownMaskShell" }
                    },
                    {
                        "Eyes",
                        "All",
                        Color3.fromRGB(255, 60, 25),
                        Parts = { "R", "L", "Eyes", "Glow3" }
                    }
                }
            }
        },
        {
            "Astral Wings",
            100000000,
            "rbxassetid://77880591896877",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Wings", "All", Color3.fromRGB(112, 156, 198) }
                }
            }
        },
        {
            "Angelic Greaves",
            100000000,
            "rbxassetid://74343040293685",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Greaves", "Set", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Angelic Armaments",
            100000000,
            "rbxassetid://131458918355926",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Armaments", "Set", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Nebula Aura",
            100000000,
            "rbxassetid://105784998845568",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "All", Color3.fromRGB(106, 47, 255) }
                }
            }
        },
        {
            "Blizzard Aura",
            100000000,
            "rbxassetid://121186716956458",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "GrayFx", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Glacial Aura",
            100000000,
            "rbxassetid://97269587457845",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(124, 227, 255) }
                }
            }
        },
        {
            "Kaiju Gauntlets",
            100000000,
            "rbxassetid://124261628012869",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    {
                        "Glow",
                        "All",
                        Color3.fromRGB(170, 221, 255),
                        Label = "Gauntlets"
                    },
                    {
                        "Gauntlets",
                        "SetSA",
                        Color3.fromRGB(255, 255, 255),
                        Label = "Outline"
                    }
                }
            }
        },
        {
            "Corrupted Gauntlets",
            100000000,
            "rbxassetid://82592744772810",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    {
                        "Primary",
                        "All",
                        Color3.fromRGB(255, 5, 188),
                        Parts = { "CorruptRightA", "CorruptLeftA", "GlitchA" }
                    },
                    {
                        "Secondary",
                        "All",
                        Color3.fromRGB(0, 221, 255),
                        Parts = { "CorruptRightB", "CorruptLeftB", "GlitchB", "Glow3" }
                    }
                },
                Options = { {
                        "Particles",
                        "NoParticles",
                        Invert = true
                    } }
            }
        },
        {
            "Oni Gauntlets",
            100000000,
            "rbxassetid://85604440455637",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    {
                        "Glow",
                        "All",
                        Color3.fromRGB(255, 35, 39),
                        Label = "Gauntlets"
                    },
                    {
                        "Gauntlets",
                        "SetSA",
                        Color3.fromRGB(255, 255, 255),
                        Label = "Outline"
                    }
                }
            }
        },
        {
            "Dragons Mantle",
            100000000,
            "rbxassetid://109165335295681",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.15, -0.35),
                Paint = {
                    { "Glow", "All", Color3.fromRGB(114, 20, 255) },
                    {
                        "Mask",
                        "SA",
                        Color3.fromRGB(136, 136, 136),
                        Parts = { "MantleMask" }
                    },
                    {
                        "Band",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "MantleBand" }
                    }
                }
            }
        },
        {
            "Iron Talons",
            100000000,
            "rbxassetid://118098188534295",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Limb = "Left Arm",
                Pivot = Vector3.new(-0.62, -0.85, 0),
                Limbs = { "Right Arm" },
                MirrorLimbs = { "Right Arm" },
                Paint = {
                    { "Claws", "Set", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Energy Pauldrons",
            100000000,
            "rbxassetid://111150843863896",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Limb = "Left Arm",
                Pivot = Vector3.new(-0.4, 1.3, 0),
                Limbs = { "Right Arm" },
                MirrorLimbs = { "Right Arm" },
                Paint = {
                    {
                        "Spikes",
                        "All",
                        Color3.fromRGB(255, 205, 124),
                        Parts = { "LeftSpikeBolts", "RightSpikeBolts", "Specs", "SpecsBall2", "Glow3" }
                    },
                    {
                        "Armor",
                        "SA",
                        Color3.fromRGB(121, 151, 156),
                        Parts = { "LeftSpikePlate", "RightSpikePlate" }
                    }
                }
            }
        },
        {
            "Festive Cloak",
            100000000,
            "rbxassetid://120391240875703",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    {
                        "Cloak",
                        "Part",
                        Color3.fromRGB(27, 125, 68),
                        Parts = { "FestiveCape", "FestiveLeftPad", "FestiveRightPad" }
                    },
                    {
                        "Trim",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "FestiveCape", "FestiveLeftPad", "FestiveRightPad" }
                    },
                    { "Sparkles", "Fx", Color3.fromRGB(255, 166, 64) }
                }
            }
        },
        {
            "Pearl Aegis",
            100000000,
            "rbxassetid://78026086211294",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Limb = "Left Arm",
                Pivot = Vector3.new(-0.5, 1.25, 0),
                Limbs = { "Right Arm" },
                MirrorLimbs = { "Right Arm" },
                Paint = {
                    {
                        "Plates",
                        "All",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "AegisLeftPlate", "AegisRightPlate" }
                    },
                    {
                        "Drapes",
                        "All",
                        Color3.fromRGB(226, 226, 226),
                        Parts = { "AegisLeftDrape", "AegisRightDrape" }
                    }
                }
            }
        },
        {
            "Fractured Aura",
            100000000,
            "rbxassetid://87637164747514",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(170, 221, 255) }
                }
            }
        },
        {
            "Thunder Aura",
            100000000,
            "rbxassetid://79474164775414",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(241, 144, 80) }
                }
            }
        },
        {
            "Cryo Aura",
            100000000,
            "rbxassetid://134564022879136",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(46, 184, 255) }
                }
            }
        },
        {
            "Krampus Horns",
            100000000,
            "rbxassetid://128654747621449",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.71, -0.18),
                Paint = {
                    { "Horns", "SetSA", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Turtle Shell",
            100000000,
            "rbxassetid://121545745629927",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    {
                        "Shell",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "TurtleShellMesh" }
                    },
                    {
                        "Cloth",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "TurtleShellDrape" }
                    }
                }
            }
        },
        {
            "Ice Crown",
            100000000,
            "rbxassetid://74398291292490",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 1.04, 0),
                Paint = {
                    { "Crown", "All", Color3.fromRGB(51, 71, 255) },
                    { "Effects", "Fx", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Cozy Scarf",
            100000000,
            "rbxassetid://77291913242692",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Scarf", "SetSA", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Red Scarf",
            100000000,
            "rbxassetid://90463268005037",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Scarf", "SetSA", Color3.fromRGB(255, 0, 0) }
                }
            }
        },
        {
            "Frostbitten",
            100000000,
            "rbxassetid://88530555742494",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0.38, 0.02, -0.27),
                Paint = {
                    { "Shard", "All", Color3.fromRGB(155, 225, 255) },
                    { "Effects", "Fx", Color3.fromRGB(83, 153, 206) }
                }
            }
        },
        {
            "Holly Leaves",
            100000000,
            "rbxassetid://134537312718791",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0.49, 0.44, -0.37),
                Paint = {
                    {
                        "Leaves",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "HollyLeaves" }
                    },
                    {
                        "Berries",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "HollyBerries" }
                    }
                }
            }
        },
        {
            "Reindeer Bell",
            100000000,
            "rbxassetid://132100851603695",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    {
                        "Bell",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "ReindeerBellRinger" }
                    },
                    {
                        "Collar",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "ReindeerBellCollar" }
                    },
                    { "Sparkles", "Fx", Color3.fromRGB(249, 194, 105) }
                }
            }
        },
        {
            "Bell Gauntlets",
            100000000,
            "rbxassetid://114734779809065",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    {
                        "Gauntlets",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "BellGauntletLeft", "BellGauntletRight" }
                    },
                    {
                        "Bells",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "BellGauntletLeftBell", "BellGauntletRightBell" }
                    },
                    { "Sparkles", "Fx", Color3.fromRGB(249, 194, 105) }
                }
            }
        },
        {
            "Candy Horns",
            100000000,
            "rbxassetid://76497123096978",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.78, -0.04),
                Paint = {
                    {
                        "Horns",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "CandyCaneHornsMesh" }
                    },
                    {
                        "Candy Cane",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "CandyCaneMouth" }
                    }
                },
                Options = { {
                        "Candy Cane",
                        "Hide:Candy Cane",
                        Invert = true
                    } }
            }
        },
        {
            "Frozen Crest",
            100000000,
            "rbxassetid://115178963263986",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.82, 0),
                Paint = {
                    { "Crown", "All", Color3.fromRGB(120, 138, 255) },
                    { "Effects", "Fx", Color3.fromRGB(41, 144, 255) }
                }
            }
        },
        {
            "Festive Lights",
            100000000,
            "rbxassetid://71450666494845",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Lights", "SetSA", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Arm Ribbon",
            100000000,
            "rbxassetid://137727517366197",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Ribbon", "SetSA", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Candy Claws",
            100000000,
            "rbxassetid://90121171136638",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Limb = "Left Arm",
                Pivot = Vector3.new(-0.62, -0.95, 0),
                Limbs = { "Right Arm" },
                MirrorLimbs = { "Right Arm" },
                Paint = {
                    { "Claws", "SetSA", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Santa Hat",
            100000000,
            "rbxassetid://79598745620500",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.5, 0.03),
                Paint = {
                    {
                        "Hat",
                        "Part",
                        Color3.fromRGB(255, 67, 67),
                        Parts = { "SantaHatCloth" }
                    },
                    {
                        "Trim",
                        "SA",
                        Color3.fromRGB(255, 255, 255),
                        Parts = { "SantaHatTrim", "SantaHatBall" }
                    },
                    { "Sparkles", "Fx", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Angels Halo",
            100000000,
            "rbxassetid://105574014202555",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 1.54, 0.52),
                Paint = {
                    { "Halo", "SetSA", Color3.fromRGB(255, 186, 66) },
                    { "Sparkles", "Fx", Color3.fromRGB(255, 196, 79) }
                }
            }
        },
        {
            "Minty Horns",
            100000000,
            "rbxassetid://119462213817532",
            "cosmetic",
            Exclusive = true,
            Edit = {
                Move = Vector3.new(0.35, 0.35, 0.35),
                Turn = Vector3.new(20, 20, 20),
                Pivot = Vector3.new(0, 0.52, 0.13),
                Paint = {
                    { "Horns", "SetSA", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "Candy Cane Aura",
            100000000,
            "rbxassetid://82009740131717",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Glow", "ColoredFx", Color3.fromRGB(255, 42, 42) }
                }
            }
        },
        {
            "Presents Aura",
            100000000,
            "rbxassetid://104254736493426",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(255, 42, 42) }
                }
            }
        },
        {
            "Flow Aura",
            100000000,
            "rbxassetid://126344011033357",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(88, 197, 255) }
                }
            }
        },
        {
            "Tendril Aura",
            100000000,
            "rbxassetid://75465025685322",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(87, 24, 41) }
                }
            }
        },
        {
            "Code Aura",
            100000000,
            "rbxassetid://106130820556092",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(47, 255, 48) }
                }
            }
        },
        {
            "Holy Aura",
            100000000,
            "rbxassetid://114257669112740",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(255, 207, 125) }
                }
            }
        },
        {
            "Esper Aura",
            100000000,
            "rbxassetid://118930714732276",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(56, 190, 130) }
                }
            }
        },
        {
            "Sparks Aura",
            100000000,
            "rbxassetid://117304145927589",
            "aura",
            Exclusive = true,
            Edit = {
                Paint = {
                    { "Aura", "ColoredFx", Color3.fromRGB(255, 26, 26) }
                }
            }
        },
        { "Spiral Cloth", 0, "rbxassetid://82034185336002", "cosmetic" },
        { "Ki Aura", 4000, "rbxassetid://17140585525", "aura", true },
        { "Dark Aura", 5600, "rbxassetid://17140578572", "aura", true },
        { "Lightning Aura", 4600, "rbxassetid://17140620713", "aura", true },
        { "Worn Cape", 5200, "rbxassetid://17139121832", "cosmetic", true },
        { "Tattered Cape", 4300, "rbxassetid://17138954104", "cosmetic", true },
        {
            "Torn Cape",
            3600,
            "rbxassetid://17138960792",
            "cosmetic",
            true,
            Edit = {
                Paint = {
                    { "Cape", "Set", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        {
            "White Cape",
            3200,
            "rbxassetid://17138990307",
            "cosmetic",
            true,
            Edit = {
                Paint = {
                    { "Cape", "Set", Color3.fromRGB(255, 255, 255) }
                }
            }
        },
        { "Conqueror Cape", 2800, "rbxassetid://17138970538", "cosmetic", true },
        { "Jagged Cape", 2000, "rbxassetid://17139003111", "cosmetic", true },
        { "Royal Cape", 1200, "rbxassetid://17139029983", "cosmetic", true },
        { "Purple Scarf", 600, "rbxassetid://17139021808", "cosmetic", true },
        {
            "Bandages",
            300,
            "rbxassetid://17139537917",
            "cosmetic",
            true,
            Edit = {
                Paint = {
                    { "Wraps", "Set", Color3.fromRGB(237, 234, 234) }
                }
            }
        },
        { "Long Sash", 150, "rbxassetid://17139017721", "cosmetic", true },
        { "Short Sash", 75, "rbxassetid://17139012868", "cosmetic", true },
        {
            "Red Gloves",
            25,
            "rbxassetid://17138543887",
            "cosmetic",
            true,
            Edit = {
                Paint = {
                    { "Gloves", "Set", Color3.fromRGB(163, 70, 72) }
                }
            }
        },
        { "Blocky Body", -1, "rbxassetid://17140578733", "cosmetic" },
        {
            "Golden Bat",
            5000,
            "rbxassetid://140717693870268",
            "cosmetic",
            nil,
            Display = "Gold",
            Character = "Batter",
            CharacterKills = 5000,
            Weapon = "Golden Bat"
        },
        {
            "Golden Cyborg Arms",
            5000,
            "rbxassetid://140717693870268",
            "cosmetic",
            nil,
            Display = "Gold",
            Character = "Cyborg",
            CharacterKills = 5000,
            Weapon = "Golden Cyborg Arms"
        },
        {
            "Golden Katana",
            5000,
            "rbxassetid://140717693870268",
            "cosmetic",
            nil,
            Display = "Gold",
            Character = "Ninja",
            CharacterKills = 5000,
            Weapon = "Golden Katana"
        },
        {
            "Golden Atomic",
            5000,
            "rbxassetid://140717693870268",
            "cosmetic",
            nil,
            Display = "Gold",
            Character = "Blade",
            CharacterKills = 5000,
            Weapon = "Golden Atomic"
        }
    },
    EmoteProducts = { {
            id = 1556594193,
            count = 1
        }, {
            id = 1816926141,
            count = 5
        }, {
            id = 1816926292,
            count = 10
        }, {
            id = 1816928543,
            count = 50
        } },
    CosmeticProducts = { {
            id = 1849123672,
            count = 1
        }, {
            id = 1849161369,
            count = 3
        }, {
            id = 1849161479,
            count = 5
        } },
    TierProducts = { {
            id = 3748917987,
            count = 1,
            price = 59
        }, {
            id = 3748918354,
            count = 5,
            price = 295
        }, {
            id = 3748918502,
            count = 10,
            price = 590
        } },
    QuestResets = { {
            id = 3748931869,
            quests = "daily",
            cap = 3
        }, {
            id = 3748932238,
            quests = "weekly",
            cap = 1
        } },
    GiftableGamepasses = {
        [128278127] = { 1615573088, 1 },
        [229966673] = { 1615575224, 10 },
        [136459121] = { 1615574560, 2 },
        [267162259] = { 1661543978, 3 },
        [267169928] = { 1661547676, 9 },
        [793925178] = { 1816898588, 8 },
        [810906533] = { 1827272891, 6 },
        [1556594193] = { 1669040587, 7, true },
        [1816926141] = { 2023218528, 4, true },
        [1816926292] = { 2023240526, 5, true },
        [1816928543] = { 2675879684, 11, true }
    },
    VIPServerButtons = { "Command Target", "Respawn", "Bring", "Heal", "Spawn Dummy", "Spawn Low Dummy", "Spawn Attacking Dummy", "Spawn Blocking Dummy", "Spawn Advanced Dummy", "Spawn Intelligent Dummy", "Spawn Outsider", "Spawn Crab", "Spawn Meteor", "Clear Entities", "Build Mode", "Skill Builder", "Start Round", "End Round", "Round Teams", "Round Type", "Give Awakening", "Remove Awakening", "Activate Awakening", "Gravity Multiplier", "Damage Multiplier", "Health Multiplier", "Regen Multiplier", "Speed Multiplier", "Storm Speed Multiplier", "Storm Damage Multiplier", "Reset Storm", "Remove Leaderboards", "Shutdown Server", "Refresh Server" },
    Order = {
        "-- PRIVATE SERVER+ --",
        "Users",
        "Command Targets",
        "Effects Apply To",
        "-- GENERAL --",
        "Godmode",
        "Heal",
        "Respawn",
        "Bring",
        "-- DUMMIES --",
        "Spawn Attacking Dummy",
        "Spawn Blocking Dummy",
        "Spawn Advanced Dummy",
        "Spawn Intelligent Dummy",
        "Spawn Dummy",
        "Spawn Low Dummy",
        "Spawn Outsider",
        "Spawn Crab",
        "Spawn Meteor",
        "Clear Entities",
        "-- TOGGLES --",
        "Teleport Dash",
        "No Respawn",
        "No Dash Cooldown",
        "No Movement",
        "No Cooldown",
        "No Ragdoll",
        "No Fatigue",
        "No Attack",
        "No Stun",
        "No Block",
        "No Reset",
        "-- AWAKENING --",
        "Give Awakening",
        "Remove Awakening",
        "Activate Awakening",
        "Infinite Awakening",
        "Instant Awakening",
        "No Awakening",
        "-- MULTIPLIERS --",
        "Attack Speed Multiplier",
        "Health Multiplier",
        "Damage Multiplier",
        "Regen Multiplier",
        "Speed Multiplier",
        "Gravity Multiplier",
        "-- MOVESET --",
        "Random Moveset",
        "Dual Moveset",
        "Finishers Only",
        "-- MAP --",
        "Build Mode",
        "Skill Builder",
        "Hide Map",
        "-- GAMEMODE --",
        "Round Type",
        "Round Teams",
        "Start Round",
        "End Round",
        "-- MISC --",
        "Storm Active",
        "Raining",
        "Reset Storm",
        "Storm Speed Multiplier",
        "Storm Damage Multiplier",
        "-- SERVER --",
        "Lock Server",
        "Kick On Death",
        "Shutdown Server",
        "Refresh Server"
    },
    VIPServerPowers = {
        ["Build Mode"] = function(p33, p34) -- Line: 2149
            local CollectionService = game:GetService("CollectionService");
            local PlayerFromCharacter = game.Players:GetPlayerFromCharacter(p34);

            if p34:FindFirstChild("buildingg") then
                for _, v in pairs(CollectionService:GetTagged("VisibleFF" .. PlayerFromCharacter.Name)) do
                    v:Destroy();
                end;

                game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter, {
                    Effect = "Fly End",
                    buildend = true
                });

                return;
            end;

            local ForceField = Instance.new("ForceField");
            ForceField:SetAttribute("Infinity", true);
            local ForceField2 = Instance.new("ForceField");
            ForceField2.Name = "AbsoluteImmortal";
            ForceField2.Visible = false;
            ForceField2:SetAttribute("Infinity", true);
            ForceField.Name = "VisibleFFfluy";
            ForceField.Visible = false;
            CollectionService:AddTag(ForceField, "VisibleFF" .. PlayerFromCharacter.Name);
            ForceField.Parent = PlayerFromCharacter.Character;
            ForceField2.Parent = PlayerFromCharacter.Character;
            shared.bindDeletion(ForceField2, ForceField);
            local Folder = Instance.new("Folder");
            Folder.Name = "buildingg";
            Folder.Parent = PlayerFromCharacter.Character;
            CollectionService:AddTag(Folder, "VisibleFF" .. PlayerFromCharacter.Name);
            local Highlight = Instance.new("Highlight");
            Highlight.Name = "flyhighlight";
            Highlight.FillColor = Color3.fromRGB(1, 175, 255);
            Highlight.FillTransparency = 0.8;
            Highlight.OutlineTransparency = 1;
            CollectionService:AddTag(Highlight, "VisibleFF" .. PlayerFromCharacter.Name);
            Highlight.Parent = PlayerFromCharacter.Character;
            PlayerFromCharacter:SetAttribute("oppedbefore", true);
            game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter, {
                Effect = "Fly Start",
                build = true
            });
        end,

        ["Skill Builder"] = function(p35, p36) -- Line: 2193
            if workspace:GetAttribute("CustomMovesEnabled") ~= true then
                return;
            end;

            local PlayerFromCharacter = game.Players:GetPlayerFromCharacter(p36);
            local Craft = PlayerFromCharacter.PlayerGui:FindFirstChild("Craft");

            if Craft then
                Craft:Destroy();

                return;
            end;

            game.ServerStorage.Craft:Clone().Parent = PlayerFromCharacter.PlayerGui;
        end,

        ["Start Round"] = function(p37) -- Line: 2204
            workspace:SetAttribute("RoundOngoing", true);
        end,

        ["End Round"] = function(p38) -- Line: 2208
            workspace:SetAttribute("RoundOngoing", false);
        end,

        ["Storm Speed Multiplier"] = function(p39) -- Line: 2212
            workspace:SetAttribute("StormSpeedMultiplier", p39);
        end,

        ["Reset Storm"] = function(p40) -- Line: 2216
            shared.stormreset();
        end,

        ["Storm Damage Multiplier"] = function(p41) -- Line: 2220
            workspace:SetAttribute("StormDamageMultiplier", p41);
        end,

        Raining = function(p42) -- Line: 2224
            workspace:SetAttribute("RainClear", nil);
            workspace:SetAttribute("Raining", p42 == true and true or nil);
        end,

        ["Storm Active"] = function(p43) -- Line: 2229
            workspace:SetAttribute("StormActive", p43);
        end,

        ["Refresh Server"] = function(p44, p45) -- Line: 2233
            local v46 = game:GetService("TeleportService"):ReserveServer(game.PlaceId);
            game:GetService("TeleportService"):TeleportToPrivateServer(game.PlaceId, v46, game:GetService("Players"):GetPlayers(), nil, { "newps " .. os.time() .. " " .. (game:GetAttribute("VIPServer") or 3350014406) });
        end,

        ["Hide Map"] = function(p47, p48) -- Line: 2241
            local v49 = false;

            for _, v in pairs({ "Map", "Summermap" }) do
                local v50 = workspace:FindFirstChild(v);

                if v50 then
                    local v51 = v;
                    local v52 = nil;

                    for _, child in ipairs(game.Lighting:GetChildren()) do
                        if child.Name == v51 and not (child:GetAttribute("HiddenMapStub") or v52 and #child:GetChildren() <= #v52:GetChildren()) then
                            v52 = child;
                        end;
                    end;

                    if v50:GetAttribute("HiddenMapStub") or v52 and #v50:GetChildren() == 0 then
                        if v52 then
                            for _, child in ipairs(v50:GetChildren()) do
                                child.Parent = v52;
                            end;

                            v50:Destroy();
                            v52.Parent = workspace;
                        else
                            v49 = true;
                        end;
                    else
                        v50.Parent = game.Lighting;
                        local Folder = Instance.new("Folder");
                        Folder.Name = v51;
                        Folder:SetAttribute("HiddenMapStub", true);
                        Folder.Parent = workspace;
                        v49 = true;
                    end;
                end;
            end;

            workspace:SetAttribute("HideMap", v49);
        end,

        ["Give Awakening"] = function(p53, p54, p55) -- Line: 2300
            -- upvalues: PSPlus (copy)
            for _, v in pairs(PSPlus.targets(p55, p54)) do
                v:SetAttribute("DamageNeed", 1000);
                v:SetAttribute("Ultimate", 100);
            end;
        end,

        Heal = function(p56, p57, p58) -- Line: 2308
            -- upvalues: PSPlus (copy)
            for _, v in pairs(PSPlus.targets(p58, p57, true)) do
                local v59 = v:FindFirstChildOfClass("Humanoid");

                if v59 then
                    v59.Health = 2000000000;
                end;
            end;
        end,

        ["Remove Awakening"] = function(p60, p61, p62) -- Line: 2317
            -- upvalues: PSPlus (copy)
            for _, v in pairs(PSPlus.targets(p62, p61)) do
                v:SetAttribute("Ultimate", 0);
            end;
        end,

        ["Activate Awakening"] = function(p63, p64, p65) -- Line: 2323
            -- upvalues: PSPlus (copy)
            for _, v in pairs(PSPlus.targets(p65, p64)) do
                if v.Character then
                    shared.cfolder({
                        Name = "ULTNOW",
                        Parent = v.Character
                    });
                end;
            end;
        end,

        Respawn = function(p66, p67, p68) -- Line: 2334
            -- upvalues: PSPlus (copy)
            if tick() - (game:GetAttribute("RACD") or 0) < 0.5 then
                return;
            end;

            game:SetAttribute("RACD", tick());

            for _, v in pairs(PSPlus.targets(p68, p67)) do
                v:LoadCharacter();
            end;
        end,

        Bring = function(p69, p70, p71) -- Line: 2344
            -- upvalues: PSPlus (copy)
            for _, v in pairs(PSPlus.targets(p71, p70, true)) do
                if v ~= p70 and (v.PrimaryPart and v:FindFirstChildOfClass("Humanoid")) then
                    v:SetPrimaryPartCFrame(p70.PrimaryPart.CFrame);
                end;
            end;
        end,

        ["Shutdown Server"] = function(p72, p73) -- Line: 2352
            for _, v in pairs(game.Players:players()) do
                v:Kick("server shut down by the private server owner");
            end;
        end,

        ["Teleport Dash"] = function(p74, p75, p76) -- Line: 2358
            -- upvalues: PSPlus (copy)
            PSPlus.set("TeleportDash", p76, p74);
        end,

        ["Random Moveset"] = function(p77, p78, p79) -- Line: 2362
            -- upvalues: PSPlus (copy)
            PSPlus.set("RandomMoveset", p79, p77);
        end,

        ["Dual Moveset"] = function(p80, p81, p82) -- Line: 2366
            -- upvalues: PSPlus (copy)
            PSPlus.set("DualMoveset", p82, p80);
        end,

        ["Kick On Death"] = function(p83, p84, p85) -- Line: 2370
            -- upvalues: PSPlus (copy)
            PSPlus.set("KickOnDeath", p85, p83);
        end,

        ["Attack Speed Multiplier"] = function(p86, p87, p88) -- Line: 2374
            -- upvalues: PSPlus (copy)
            PSPlus.set("AttackSpeedMultiplier", p88, p86);
        end,

        ["Gravity Multiplier"] = function(p89) -- Line: 2378
            workspace.Gravity = 196.1999969482422 * p89;
        end,

        ["Health Multiplier"] = function(p90, p91, p92) -- Line: 2382
            -- upvalues: PSPlus (copy)
            PSPlus.set("HealthMultiplier", p92, p90);
        end,

        ["Damage Multiplier"] = function(p93, p94, p95) -- Line: 2386
            -- upvalues: PSPlus (copy)
            PSPlus.set("DamageMultiplier", p95, p93);
        end,

        ["Regen Multiplier"] = function(p96, p97, p98) -- Line: 2390
            -- upvalues: PSPlus (copy)
            PSPlus.set("RegenMultiplier", p98, p96);
        end,

        ["Speed Multiplier"] = function(p99, p100, p101) -- Line: 2394
            -- upvalues: PSPlus (copy)
            PSPlus.set("SpeedMultiplier", p101, p99);
        end,

        ["Infinite Awakening"] = function(p102, p103, p104) -- Line: 2398
            -- upvalues: PSPlus (copy)
            PSPlus.set("InfiniteAwakening", p104, p102);
        end,

        ["Finishers Only"] = function(p105, p106, p107) -- Line: 2402
            -- upvalues: PSPlus (copy)
            PSPlus.set("FinishersOnly", p107, p105);

            for _, child in pairs(workspace.Live:GetChildren()) do
                local v108 = child:FindFirstChildOfClass("Humanoid");
                local v109 = PSPlus.on("FinishersOnly", child);

                if v108 and (v109 and v108.MaxHealth ~= 7) then
                    v108.MaxHealth = 7;
                    v108.Health = v108.MaxHealth;
                elseif v108 and (not v109 and v108.MaxHealth == 7) then
                    v108.MaxHealth = 100;
                    v108.Health = v108.MaxHealth;
                end;
            end;
        end,

        ["Instant Awakening"] = function(p110, p111, p112) -- Line: 2417
            -- upvalues: PSPlus (copy)
            PSPlus.set("InstantAwakening", p112, p110);
        end,

        ["No Dash Cooldown"] = function(p113, p114, p115) -- Line: 2421
            -- upvalues: PSPlus (copy)
            PSPlus.set("NoDashCooldown", p115, p113);
        end,

        ["No Movement"] = function(p116, p117, p118) -- Line: 2425
            -- upvalues: PSPlus (copy)
            PSPlus.set("NoMovement", p118, p116);

            for _, child in pairs(workspace.Live:GetChildren()) do
                if child:FindFirstChildOfClass("Humanoid") and PSPlus.on("NoMovement", child) then
                    shared.cfolder({
                        Name = "Freeze",
                        Parent = child
                    }, 0.5);
                end;

                child:SetAttribute("_upd", math.random(1, 2000000000));
            end;
        end,

        ["No Respawn"] = function(p119, p120, p121) -- Line: 2439
            -- upvalues: PSPlus (copy)
            PSPlus.set("NoRespawn", p121, p119);
            game.Players.CharacterAutoLoads = not workspace:GetAttribute("NoRespawn");
        end,

        ["No Cooldown"] = function(p122, p123, p124) -- Line: 2443
            -- upvalues: PSPlus (copy)
            PSPlus.set("NoCooldown", p124, p122);

            for _, v in pairs(game.Players:GetPlayers()) do
                if PSPlus.on("NoCooldown", v) then
                    if not skills then
                        skills = require(game.ServerStorage.Skills);
                    end;

                    skills:ResetCooldowns(v, true);
                end;
            end;
        end,

        ["No Fatigue"] = function(p125, p126, p127) -- Line: 2455
            -- upvalues: PSPlus (copy)
            PSPlus.set("NoFatigue", p127, p125);
        end,

        ["No Awakening"] = function(p128, p129, p130) -- Line: 2459
            -- upvalues: PSPlus (copy)
            PSPlus.set("NoAwakening", p130, p128);
        end,

        ["No Ragdoll"] = function(p131, p132, p133) -- Line: 2463
            -- upvalues: PSPlus (copy)
            PSPlus.set("NoRagdoll", p133, p131);
        end,

        ["No Attack"] = function(p134, p135, p136) -- Line: 2467
            -- upvalues: PSPlus (copy)
            PSPlus.set("NoAttack", p136, p134);
        end,

        ["No Reset"] = function(p137, p138, p139) -- Line: 2471
            -- upvalues: PSPlus (copy)
            PSPlus.set("NoReset", p139, p137);
        end,

        ["No Stun"] = function(p140, p141, p142) -- Line: 2475
            -- upvalues: PSPlus (copy)
            PSPlus.set("NoStun", p142, p140);
        end,

        ["No Block"] = function(p143, p144, p145) -- Line: 2479
            -- upvalues: PSPlus (copy)
            PSPlus.set("NoBlock", p145, p143);

            if p143 then
                task.wait();

                for _, child in pairs(workspace.Live:GetChildren()) do
                    if PSPlus.on("NoBlock", child) then
                        shared.cfolder({
                            Name = "a",
                            Parent = child
                        }, 0.2);
                    end;
                end;
            end;
        end,

        ["Lock Server"] = function(p146) -- Line: 2494
            workspace:SetAttribute("LockServer", p146);
        end,

        Godmode = function(p147, p148, p149) -- Line: 2498
            -- upvalues: PSPlus (copy)
            PSPlus.set("Godmode", p149, p147);

            for _, child in pairs(workspace.Live:GetChildren()) do
                PSPlus.godmode(child, PSPlus.on("Godmode", child));
            end;
        end,

        ["Spawn Attacking Dummy"] = function(p150, p151, p152) -- Line: 2505
            -- upvalues: u5 (copy)
            for _, v in pairs((u5(p151, p152))) do
                local v153 = shared.DummyClone:Clone();
                v153:SetAttribute("DontClone", true);
                local v154 = script.Attack:Clone();
                v154.Parent = v153;
                v153.Parent = workspace.Live;
                v153:SetPrimaryPartCFrame(v.PrimaryPart.CFrame);
                v154.Enabled = true;
            end;
        end,

        ["Spawn Blocking Dummy"] = function(p155, p156, p157) -- Line: 2517
            -- upvalues: u5 (copy)
            for _, v in pairs((u5(p156, p157))) do
                local v158 = shared.DummyClone:Clone();
                v158:SetAttribute("DontClone", true);
                local v159 = script.Blocking:Clone();
                v159.Parent = v158;
                v158.Parent = workspace.Live;
                v158:SetPrimaryPartCFrame(v.PrimaryPart.CFrame);
                v159.Enabled = true;
            end;
        end,

        ["Spawn Advanced Dummy"] = function(p160, u161, p162) -- Line: 2530
            -- upvalues: u5 (copy)
            for _, v in pairs((u5(u161, p162))) do
                local u163 = shared.DummyClone:Clone();
                u163:SetAttribute("DontClone", true);
                local u164 = script.Disguise:Clone();
                u164.Parent = u163;
                u163.Parent = workspace.Live;
                u163:SetPrimaryPartCFrame(v.PrimaryPart.CFrame);
                u164.Enabled = true;
                task.delay(0.1, function() -- Line: 2541
                    -- upvalues: u164 (copy), u161 (copy), u163 (copy)
                    local BillboardGui = u164:FindFirstChild("BillboardGui");
                    local PlayerFromCharacter = game.Players:GetPlayerFromCharacter(u161);

                    if BillboardGui and PlayerFromCharacter then
                        BillboardGui.Parent = PlayerFromCharacter.PlayerGui;
                        BillboardGui.Adornee = u163.HumanoidRootPart;
                    end;
                end);
            end;
        end,

        ["Spawn Dummy"] = function(p165, p166, p167) -- Line: 2552
            -- upvalues: u5 (copy)
            for _, v in pairs((u5(p166, p167))) do
                local v168 = shared.DummyClone:Clone();
                v168.Parent = workspace.Live;
                v168:SetPrimaryPartCFrame(v.PrimaryPart.CFrame);
            end;
        end,

        ["Spawn Low Dummy"] = function(p169, p170, p171) -- Line: 2560
            -- upvalues: u5 (copy)
            for _, v in pairs((u5(p170, p171))) do
                local v172 = shared.DummyClone:Clone();
                v172:SetAttribute("DontClone", true);
                v172.Parent = workspace.Live;
                v172:SetPrimaryPartCFrame(v.PrimaryPart.CFrame);
                v172.Humanoid.Health = 5;
            end;
        end,

        ["Spawn Low Dummy"] = function(p173, p174) -- Line: 2570
            local v175 = shared.DummyClone:Clone();
            v175:SetAttribute("DontClone", true);
            v175.Parent = workspace.Live;
            v175:SetPrimaryPartCFrame(p174.PrimaryPart.CFrame);
            v175.Humanoid.Health = 5;
        end,

        ["Spawn Meteor"] = function() -- Line: 2578
            shared.SpawnIce();
        end,

        ["Spawn Crab"] = function() -- Line: 2582
            local v176 = { Vector3.new(377.20624, 438.16537, -64.807), Vector3.new(370.0957, 438.61694, 149.87962), Vector3.new(212.38956, 438.61652, -236.30598), Vector3.new(-37.52899, 438.12604, -115.18038), Vector3.new(-69.72504, 438.65683, 88.80044), Vector3.new(90.86868, 438.12604, 270.82904), Vector3.new(226.17392, 438.105, -3.2757206), Vector3.new(69.11408, 438.105, 61.779724) };

            for i = 1, 1 do
                local v177 = game.ServerStorage["Crab Boss"]:Clone();
                v177:PivotTo(CFrame.new(v176[math.random(#v176)]));
                v177.Parent = workspace.Live;
                local _ = i;
            end;
        end,

        ["Spawn Outsider"] = function(p178, p179) -- Line: 2601
            local v180 = { Vector3.new(156.678, 440.756, 24.687), Vector3.new(400.24, 440.506, 155.093), Vector3.new(169.397, 440.506, 283.151), Vector3.new(-62.474, 440.506, 195.781), Vector3.new(-107.589, 440.506, -91.591), Vector3.new(181.218, 440.506, -169.909) };
            shared.SpawnOutsider(v180[math.random(#v180)]);
        end,

        ["Clear Entities"] = function(p181, p182) -- Line: 2613
            for _, child in pairs(workspace.Live:GetChildren()) do
                if child.Name == "Weakest Dummy" or child:GetAttribute("OmniImmunity") and not (child:GetAttribute("IceBoss") or child:HasTag("ShinjiBoss")) then
                    child:Destroy();
                end;
            end;
        end
    },
    spawnables = {
        Trashcan = { function(p183, p184, p185) -- Line: 2625
                -- upvalues: u1 (copy)
                local v186 = shared.trashcan:Clone();
                v186:SetAttribute("Name", "Trashcan");
                v186.PrimaryPart = v186.Trashcan;
                v186.Parent = workspace.Map:FindFirstChild("Trash") or workspace.Map;
                game:GetService("CollectionService"):AddTag(v186, "ps_spawned");
                table.insert(u1, v186);
                v186.Trashcan.CFrame = p185 or p184.PrimaryPart.CFrame * CFrame.new(0, -0.925, 0);
                game:GetService("CollectionService"):AddTag(v186.Trashcan, "Interactable");
                shared.interactables.FilterDescendantsInstances = game:GetService("CollectionService"):GetTagged("Interactable");
            end, 5 },
        Brick = { function(p187, p188, p189, p190) -- Line: 2638
                -- upvalues: u6 (copy), u1 (copy)
                if not p190 then
                    local v191 = u6[workspace:GetAttribute("SpawnShape") or 1];
                    p190 = { v191.X, v191.Y, v191.Z };
                end;

                local v192 = game.ServerStorage.FROMRELPICATEDSTORAGE.Info.Block:Clone();
                v192:SetAttribute("Name", "Brick");
                v192.Size = Vector3.new(unpack(p190));
                v192.Parent = workspace;
                table.insert(u1, v192);
                game:GetService("CollectionService"):AddTag(v192, "ps_spawned");
                v192.CFrame = p189 or p188.PrimaryPart.CFrame * CFrame.new(0, v192.Size.Y / 2 - 3, -10);
            end, 1 },
        ["Fragile Brick"] = { function(p193, p194, p195, p196) -- Line: 2652
                -- upvalues: u6 (copy), u1 (copy)
                if not p196 then
                    local v197 = u6[workspace:GetAttribute("SpawnShape") or 1];
                    p196 = { v197.X, v197.Y, v197.Z };
                end;

                local v198 = game.ServerStorage.FROMRELPICATEDSTORAGE.Info.Block:Clone();
                game:GetService("CollectionService"):AddTag(v198, "fragilebrick");
                game:GetService("CollectionService"):AddTag(v198, "ps_spawned");
                v198:SetAttribute("Name", "Fragile Brick");
                v198.Size = Vector3.new(unpack(p196));
                v198.Parent = workspace;
                table.insert(u1, v198);
                v198.CFrame = p195 or p194.PrimaryPart.CFrame * CFrame.new(0, v198.Size.Y / 2 - 3, -10);
            end, 2 },
        Steel = { function(p199, p200, p201, p202) -- Line: 2667
                -- upvalues: u6 (copy), u1 (copy)
                if not p202 then
                    local v203 = u6[workspace:GetAttribute("SpawnShape") or 1];
                    p202 = { v203.X, v203.Y, v203.Z };
                end;

                local v204 = game.ServerStorage.FROMRELPICATEDSTORAGE.Info.Block:Clone();
                v204.Material = Enum.Material.DiamondPlate;
                v204:SetAttribute("Breakable", false);
                v204.Color = Color3.fromRGB(112, 107, 111);
                v204:SetAttribute("Name", "Steel");
                v204.Size = Vector3.new(unpack(p202));
                v204.Parent = workspace;
                table.insert(u1, v204);
                game:GetService("CollectionService"):AddTag(v204, "ps_spawned");
                v204.CFrame = p201 or p200.PrimaryPart.CFrame * CFrame.new(0, v204.Size.Y / 2 - 3, -10);
            end, 3 },
        ["Kill Block"] = { function(p205, p206, p207, p208) -- Line: 2684
                -- upvalues: u6 (copy), u1 (copy)
                if not p208 then
                    local v209 = u6[workspace:GetAttribute("SpawnShape") or 1];
                    p208 = { v209.X, v209.Y, v209.Z };
                end;

                local v210 = game.ServerStorage.FROMRELPICATEDSTORAGE.Info.Block:Clone();
                v210:SetAttribute("Breakable", false);
                v210:SetAttribute("Name", "Kill Block");
                v210.Material = Enum.Material.SmoothPlastic;
                v210.Size = Vector3.new(unpack(p208));
                v210.Transparency = 0.5;
                v210.BrickColor = BrickColor.new("Really red");
                v210.CanCollide = false;
                v210.Parent = workspace;
                table.insert(u1, v210);
                game:GetService("CollectionService"):AddTag(v210, "ps_spawned");
                game:GetService("CollectionService"):AddTag(v210, "killbrick");
                v210.CFrame = p207 or p206.PrimaryPart.CFrame * CFrame.new(0, v210.Size.Y / 2 - 3, -10);
            end, 4 }
    },
    Wip = {
        Moves = { "Sorcerer Domain", "Strafing Run", "Grave Maker Finisher" },
        OwnerOnly = { "Quick Kicks", "Blitz Move", "Elegant Thrust", "Last Move", "Blitz Move (No Clones)" },
        BaseOnly = {
            Zombie = { "Sky High", "Cut Through", "Machete Barrage", "Combo", "Six Feet Under", "Air Support", "Strafing Run" },
            Flash = { "Blitz Move (No Clones)" },
            Cyborg = { "Speedblitz Dropkick" },
            Batter = { "Death Blow" },
            Blade = { "Sunset" },
            Esper = { "Terrible Tornado" },
            Tech = { "Heads or Tails" }
        },
        Weapons = {},
        Vaulted = {}
    }
};

function u11.WipLocked(p211, p212, p213) -- Line: 2722
    -- upvalues: u11 (ref)
    if p213 ~= nil and (table.find(u11.Wip.OwnerOnly, p213) and (typeof(p212) == "Instance" and (p212:IsA("Player") and p212.UserId ~= 747447782))) then
        return true;
    end;

    if typeof(p212) == "Instance" and (p212:IsA("Player") and (p212:GetAttribute("WipAccess") ~= true and workspace:GetAttribute("WipAccessAll") ~= true)) then
        return (p213 == nil or table.find(u11.Wip.Moves, p213) ~= nil) and true or table.find(u11.Wip.Weapons, p213) ~= nil;
    end;

    return false;
end;

function u11.HasCharacter(p214, p215, p216) -- Line: 2732
    local v217;

    if p215.UserId == 747447782 or p215:GetAttribute("Granted" .. p216) == true then
        v217 = true;
    elseif p216 == "Virus" then
        v217 = string.find(workspace:GetAttribute("VirusDonors") or "", "," .. p215.UserId .. ",", 1, true) ~= nil;
    else
        v217 = false;
    end;

    return v217;
end;

function u11.WipSkillset(p218, p219, p220) -- Line: 2736
    -- upvalues: u11 (ref)
    if type(p219) ~= "table" then
        return p219;
    end;

    local v221 = u11.Wip.BaseOnly[p220] or {};
    local table_clone_ret = table.clone(p219);

    for _, v in ipairs({ "Base", "Ultimate" }) do
        if type(p219[v]) == "table" then
            table_clone_ret[v] = {};
            local v222 = v;

            for _, v2 in ipairs(p219[v]) do
                if not (table.find(u11.Wip.Moves, v2) or v222 == "Base" and table.find(v221, v2)) then
                    table.insert(table_clone_ret[v222], v2);
                end;
            end;
        end;
    end;

    return table_clone_ret;
end;

function u11.IsCosmeticProduct(p223, p224) -- Line: 2755
    -- upvalues: u11 (ref)
    local v225 = tonumber(p224);

    for _, v in pairs(u11.CosmeticProducts) do
        if tonumber(v.id) == v225 then
            return v.count;
        end;
    end;
end;

function u11.IsTierProduct(p226, p227) -- Line: 2764
    -- upvalues: u11 (ref)
    local v228 = tonumber(p227);

    for _, v in pairs(u11.TierProducts) do
        if tonumber(v.id) == v228 then
            return v.count;
        end;
    end;
end;

function u11.IsQuestReset(p229, p230) -- Line: 2773
    -- upvalues: u11 (ref)
    local v231 = tonumber(p230);

    for _, v in pairs(u11.QuestResets) do
        if tonumber(v.id) == v231 then
            return v;
        end;
    end;
end;

function u11.IsEmoteProduct(p232, p233) -- Line: 2782
    -- upvalues: u11 (ref)
    local v234 = tonumber(p233);

    for _, v in pairs(u11.EmoteProducts) do
        if tonumber(v.id) == v234 then
            return v.count;
        end;
    end;
end;

function u11.CanGiveMoveset(p235, p236, p237) -- Line: 2791
    -- upvalues: u11 (ref)
    if p236 == "Sorcerer" then
        p237 = false;
    elseif p236 ~= u11.EarlyAccess or p237 then
        if p236 == "KJ" or (p236 == "Pirate" or (p236 == "Crab Boss" or p236 == "Virus")) then
            p237 = false;
        else
            p237 = p236 ~= "Shinji";
        end;
    end;

    return p237;
end;

for _, v in pairs(u11.Order) do
    if string.sub(v, 0, 3) == "-- " then
        u11.VIPServerPowers[v] = function() -- Line: 2797
        end;

        table.insert(u11.VIPServerButtons, v);
    end;
end;

table.sort(u11.Cosmetics, function(p238, p239) -- Line: 2801
    return p238[2] > p239[2];
end);
u11.UpdateLog = "## ✶ **<font color=\"#E81E2C\">Undying Hero</font>** 🧨\n* **Machetes** - added new weapon to arsenal\n\t* **Straight Through** - new machete move\n\t* **Slice and Dice** - new machete move\n\t* **Massacre** - new machete move\n* **Deagles**\n\t* **Six Feet Under** - new deagles move\n* **Sniper**\n\t* **Air Support** - new sniper move\n* **Axe**\n\t* **Sky High** - new special variant\n-# Added awakening music\n-# Added awakening aura\n\n## ✶ **Specials** 💫\n* You can now press **R** on desktop, **Down** on the D-pad on console, or a new button on mobile to trigger a special for certain characters and moves\n\n## ✶ **Brutal Demon**\n* **Passive Rework**\n\t* **Rage** - hold your special to activate or gain rage mode (at the cost of your HP)\n\t* Using your special in rage mode reduces your cooldowns instead of filling your rage meter (takes less HP)\n\t* Pressing special in rage mode swaps back to your base moves\n* **Thrashing** - new rage mode move (with finisher)\n* **Twister** - new rage mode move\n* **Foul Play** - new rage mode move (with finisher)\n* **Homerun** - new charged variant\n* **Death Blow** - new ranged counter variant (can also be triggered by using your special)\n\n## ✶ **Wild Psychic**\n* **Crushing Pull** - added new special variant\n* **Stone Coffin** - added new special variant\n* **Terrible Tornado** - added new air variant\n\n## ✶ **Strongest Hero**\n* **Death Counter Rework** - includes another variant if you use your special before or during the first scene\n\n## ✶ **Deadly Ninja**\n* **Explosive Shuriken** - added new special variant (consumes Flash Strike)\n\n## ✶ **Tech Prodigy**\n* **Trinity Tear** - added new special variant\n* **Special** - added new move triggered by pressing special while Trinity Tear is not on cooldown\n\n## ✶ **Blade Master**\n* **Quick Slice** - added new special variant\n* **Sunset** - added new special variant\n\n## ✶ **Hero Hunter**\n* **Flowing Water** - added new special variant\n\n## ✶ **Destructive Cyborg**\n* **Speedblitz Dropkick** - new visuals\n\n## ✶ **New Season Pass** ✨\n* 30 more unique accessories, auras, and emotes to claim\n\n## ✶ **Map Destruction** 💥\n* Certain moves can now destroy the walls on the map\n* The destruction in build mode has been overhauled to support the new system as well\n\n## ✶ **Weather** 🌧️\n* Rain will now randomly spawn on the map\n* Certain moves can now interact with the weather\n\n## ✶ **Legacy**\n* Added legacy finisher for **Shove**\n* Added legacy finisher for **Consecutive Punches**\n\n## ✶ **Misc**\n* New ranked map\n* New intro for ranked game mode\n* Some characters now have a unique idle after standing still for a while\n\t* Can also be triggered with the new **Idle** emote, given to everyone for free\n\t* More coming soon in future updates\n* Blood has returned (can be toggled off at the top of settings)\n";
u11.BattlePass = {
    season = 2,
    final = 30,
    milestone = 5,
    combohits = 8,
    treecap = 200,
    propcap = 100,
    combocap = 300,
    squadbonus = 0.1,
    loginbonus = 0.05,
    loginmax = 5,
    tiers = {
        [1] = {
            name = "Down The Hill",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [2] = {
            name = "Cryo Aura",
            type = "Aura",
            icon = 134564022879136,
            extra = {}
        },
        [3] = {
            name = "Metro Swing",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [4] = {
            name = "Iron Talons",
            type = "Accessory",
            icon = 118098188534295,
            extra = {}
        },
        [5] = {
            name = "Jackpot",
            type = "KillEmote",
            icon = 15079675105,
            extra = {}
        },
        [6] = {
            name = "Owl Visor",
            type = "Accessory",
            icon = 96502989499369,
            extra = {}
        },
        [7] = {
            name = "BeatBox",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [8] = {
            name = "Thunder Aura",
            type = "Aura",
            icon = 79474164775414,
            extra = {}
        },
        [9] = {
            name = "Sisyphus",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [10] = {
            name = "Kaiju Gauntlets",
            type = "Accessory",
            icon = 124261628012869,
            extra = {}
        },
        [11] = {
            name = "Lets Larp",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [12] = {
            name = "Hollow Fur",
            type = "Accessory",
            icon = 108124587666207,
            extra = {}
        },
        [13] = {
            name = "Photographer",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [14] = {
            name = "Glacial Aura",
            type = "Aura",
            icon = 97269587457845,
            extra = {}
        },
        [15] = {
            name = "Scales",
            type = "KillEmote",
            icon = 15079675105,
            extra = {}
        },
        [16] = {
            name = "Angelic Greaves",
            type = "Accessory",
            icon = 74343040293685,
            extra = {}
        },
        [17] = {
            name = "Dragons Mantle",
            type = "Accessory",
            icon = 109165335295681,
            extra = {}
        },
        [18] = {
            name = "Fractured Aura",
            type = "Aura",
            icon = 87637164747514,
            extra = {}
        },
        [19] = {
            name = "Let Us Groove",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [20] = {
            name = "Pressure",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [21] = {
            name = "Broccoli",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [22] = {
            name = "Angelic Armaments",
            type = "Accessory",
            icon = 131458918355926,
            extra = {}
        },
        [23] = {
            name = "Alone",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [24] = {
            name = "Nebula Aura",
            type = "Aura",
            icon = 105784998845568,
            extra = {}
        },
        [25] = {
            name = "Amazing Four",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [26] = {
            name = "Astral Wings",
            type = "Accessory",
            icon = 77880591896877,
            extra = {}
        },
        [27] = {
            name = "The Fastest",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [28] = {
            name = "Corrupted Gauntlets",
            type = "Accessory",
            icon = 82592744772810,
            extra = {}
        },
        [29] = {
            name = "Shadow box",
            type = "Emote",
            icon = 15079675105,
            extra = {}
        },
        [30] = {
            name = "Suits",
            type = "Emote",
            icon = 108025156148018,
            extra = {}
        },
        [35] = {
            name = "Emote Spin",
            type = "Spin",
            icon = 15079675105,
            extra = {
                amount = 1
            }
        },
        [40] = {
            name = "Cosmetic Spin",
            type = "Roll",
            icon = 17139121832,
            extra = {
                amount = 1
            }
        },
        [45] = {
            name = "Emote Spin",
            type = "Spin",
            icon = 15079675105,
            extra = {
                amount = 1
            }
        },
        [50] = {
            name = "Cosmetic Spin",
            type = "Roll",
            icon = 17139121832,
            extra = {
                amount = 1
            }
        },
        [55] = {
            name = "Emote Spin",
            type = "Spin",
            icon = 15079675105,
            extra = {
                amount = 1
            }
        },
        [60] = {
            name = "Cosmetic Spin",
            type = "Roll",
            icon = 17139121832,
            extra = {
                amount = 1
            }
        },
        [65] = {
            name = "Emote Spin",
            type = "Spin",
            icon = 15079675105,
            extra = {
                amount = 1
            }
        },
        [70] = {
            name = "Cosmetic Spin",
            type = "Roll",
            icon = 17139121832,
            extra = {
                amount = 1
            }
        },
        [75] = {
            name = "Emote Spin",
            type = "Spin",
            icon = 15079675105,
            extra = {
                amount = 1
            }
        },
        [80] = {
            name = "Cosmetic Spin",
            type = "Roll",
            icon = 17139121832,
            extra = {
                amount = 1
            }
        },
        [85] = {
            name = "Emote Spin",
            type = "Spin",
            icon = 15079675105,
            extra = {
                amount = 1
            }
        },
        [90] = {
            name = "Cosmetic Spin",
            type = "Roll",
            icon = 17139121832,
            extra = {
                amount = 1
            }
        },
        [95] = {
            name = "Emote Spin",
            type = "Spin",
            icon = 15079675105,
            extra = {
                amount = 1
            }
        },
        [100] = {
            name = "Title Credit",
            type = "Credit",
            icon = "",
            color = Color3.fromRGB(190, 140, 255),
            extra = {}
        }
    },
    archive = {
        {
            [1] = {
                name = "Chika dance",
                type = "Emote",
                icon = 15079675105,
                extra = {}
            },
            [2] = {
                name = "Monkey King",
                type = "Accessory",
                icon = 124244587261866,
                extra = {}
            },
            [3] = {
                name = "Jumpstyle",
                type = "Emote",
                icon = 15079675105,
                extra = {}
            },
            [4] = {
                name = "Iridescent Aura",
                type = "Aura",
                icon = 121226701075862,
                extra = {}
            },
            [5] = {
                name = "Paw",
                type = "KillEmote",
                icon = 15079675105,
                extra = {}
            },
            [6] = {
                name = "Red Shades",
                type = "Accessory",
                icon = 137991578675980,
                extra = {}
            },
            [7] = {
                name = "KJ Walk",
                type = "Emote",
                icon = 15079675105,
                extra = {}
            },
            [8] = {
                name = "Cowboy Hat",
                type = "Accessory",
                icon = 77522298298453,
                extra = {}
            },
            [9] = {
                name = "Headbutt",
                type = "KillEmote",
                icon = 15079675105,
                extra = {}
            },
            [10] = {
                name = "Spring Aura",
                type = "Aura",
                icon = 119925353663862,
                extra = {}
            },
            [11] = {
                name = "Folk Band",
                type = "Emote",
                icon = 15079675105,
                extra = {}
            },
            [12] = {
                name = "NPC Gem",
                type = "Accessory",
                icon = 91761745357269,
                extra = {}
            },
            [13] = {
                name = "Absolute cinema",
                type = "Emote",
                icon = 15079675105,
                extra = {}
            },
            [14] = {
                name = "Beast Aura",
                type = "Aura",
                icon = 133004640256742,
                extra = {}
            },
            [15] = {
                name = "Mirage Clone",
                type = "KillEmote",
                icon = 15079675105,
                extra = {}
            },
            [16] = {
                name = "Hunter\'s Cape",
                type = "Accessory",
                icon = 89462767438235,
                extra = {}
            },
            [17] = {
                name = "Jujutsu Walk",
                type = "Emote",
                icon = 15079675105,
                extra = {}
            },
            [18] = {
                name = "Sparkle Crown",
                type = "Accessory",
                icon = 109265681498827,
                extra = {}
            },
            [19] = {
                name = "Power Surge",
                type = "KillEmote",
                icon = 15079675105,
                extra = {}
            },
            [20] = {
                name = "System Aura",
                type = "Aura",
                icon = 81871433894719,
                extra = {}
            },
            [21] = {
                name = "Sword Clash",
                type = "Emote",
                icon = 15079675105,
                extra = {}
            },
            [22] = {
                name = "Drums",
                type = "Accessory",
                icon = 133749456979091,
                extra = {}
            },
            [23] = {
                name = "Knight hood",
                type = "Emote",
                icon = 15079675105,
                extra = {}
            },
            [24] = {
                name = "Chained Aura",
                type = "Aura",
                icon = 106964873989140,
                extra = {}
            },
            [25] = {
                name = "King Kong",
                type = "KillEmote",
                icon = 15079675105,
                extra = {}
            },
            [26] = {
                name = "Eternal Flame Aura",
                type = "Aura",
                icon = 98235331892902,
                extra = {}
            },
            [27] = {
                name = "Master",
                type = "Emote",
                icon = 15079675105,
                extra = {}
            },
            [28] = {
                name = "Rigel Gloves",
                type = "Accessory",
                icon = 107130142289910,
                extra = {}
            },
            [29] = {
                name = "Sky High Kick",
                type = "KillEmote",
                icon = 15079675105,
                extra = {}
            },
            [30] = {
                name = "Discipline",
                type = "KillEmote",
                icon = 111815295616064,
                extra = {}
            },
            [35] = {
                name = "Emote Spin",
                type = "Spin",
                icon = 15079675105,
                extra = {
                    amount = 1
                }
            },
            [40] = {
                name = "Cosmetic Spin",
                type = "Roll",
                icon = 17139121832,
                extra = {
                    amount = 1
                }
            },
            [45] = {
                name = "Emote Spin",
                type = "Spin",
                icon = 15079675105,
                extra = {
                    amount = 1
                }
            },
            [50] = {
                name = "Cosmetic Spin",
                type = "Roll",
                icon = 17139121832,
                extra = {
                    amount = 1
                }
            },
            [55] = {
                name = "Emote Spin",
                type = "Spin",
                icon = 15079675105,
                extra = {
                    amount = 1
                }
            },
            [60] = {
                name = "Cosmetic Spin",
                type = "Roll",
                icon = 17139121832,
                extra = {
                    amount = 1
                }
            },
            [65] = {
                name = "Emote Spin",
                type = "Spin",
                icon = 15079675105,
                extra = {
                    amount = 1
                }
            },
            [70] = {
                name = "Cosmetic Spin",
                type = "Roll",
                icon = 17139121832,
                extra = {
                    amount = 1
                }
            },
            [75] = {
                name = "Emote Spin",
                type = "Spin",
                icon = 15079675105,
                extra = {
                    amount = 1
                }
            },
            [80] = {
                name = "Cosmetic Spin",
                type = "Roll",
                icon = 17139121832,
                extra = {
                    amount = 1
                }
            },
            [85] = {
                name = "Emote Spin",
                type = "Spin",
                icon = 15079675105,
                extra = {
                    amount = 1
                }
            },
            [90] = {
                name = "Cosmetic Spin",
                type = "Roll",
                icon = 17139121832,
                extra = {
                    amount = 1
                }
            },
            [95] = {
                name = "Emote Spin",
                type = "Spin",
                icon = 15079675105,
                extra = {
                    amount = 1
                }
            },
            [100] = {
                name = "Title Credit",
                type = "Credit",
                icon = "",
                color = Color3.fromRGB(190, 140, 255),
                extra = {}
            }
        }
    },
    labels = {
        Title = "TITLE",
        Emote = "EMOTE",
        Spin = "SPIN",
        Banner = "BANNER",
        Cape = "CAPE",
        HitFX = "HIT FX",
        Trail = "TRAIL",
        SquadRing = "SQUAD RING",
        TreeFX = "TREE FX",
        KillEmote = "KILL EMOTE",
        KillFeed = "KILL FEED",
        Aura = "AURA",
        KillFX = "KILL FX",
        Eclipse = "AURA + TITLE",
        Roll = "ROLL",
        Chance = "50 / 50",
        Credit = "CREDIT"
    },
    exp = {},
    titles = { "Eternal", "Unbroken", "Sovereign" },
    xp = {
        kill = 40,
        rankedwin = 150,
        rankedloss = 50,
        duelwin = 75,
        duelloss = 25,
        tree = 5,
        prop = 5,
        combo = 15,
        streaks = {
            [3] = 30,
            [5] = 60,
            [10] = 120,
            [20] = 250,
            [30] = 400,
            [40] = 600
        }
    },
    daily = {
        count = 4,
        pool = {
            {
                id = "d_trees",
                text = "BREAK 20 TREES",
                goal = 20,
                xp = 300
            },
            {
                id = "d_kills",
                text = "15 KILLS",
                goal = 15,
                xp = 300
            },
            {
                id = "d_ranked",
                text = "WIN 2 RANKED",
                goal = 2,
                xp = 400
            },
            {
                id = "d_duels",
                text = "WIN 3 RANKED GAMES",
                goal = 3,
                xp = 350
            },
            {
                id = "d_combos",
                text = "5 BIG COMBOS",
                goal = 5,
                xp = 300
            },
            {
                id = "d_emote",
                text = "EMOTE ON 3 KILLS",
                goal = 3,
                xp = 250
            },
            {
                id = "d_friend",
                text = "5 KILLS WITH FRIEND",
                goal = 5,
                xp = 300
            },
            {
                id = "d_matches",
                text = "PLAY 3 RANKED",
                goal = 3,
                xp = 300
            },
            {
                id = "d_dummy",
                text = "KILL DUMMY 5X",
                goal = 5,
                xp = 200
            },
            {
                id = "d_emotetime",
                text = "EMOTE 5 MINS",
                goal = 5,
                xp = 250
            },
            {
                id = "d_playtime",
                text = "PLAY 30 MINS",
                goal = 30,
                xp = 300
            },
            {
                id = "d_damage",
                text = "1,500 DAMAGE",
                goal = 1500,
                xp = 300
            },
            {
                id = "d_hits",
                text = "200 HITS",
                goal = 200,
                xp = 250
            },
            {
                id = "d_finishers",
                text = "3 FINISHERS",
                goal = 3,
                xp = 300
            },
            {
                id = "d_streak3",
                text = "3 KILL STREAK",
                goal = 1,
                xp = 300
            },
            {
                id = "d_props",
                text = "BREAK 10 THINGS",
                goal = 10,
                xp = 200
            },
            {
                id = "d_finrow",
                text = "3 FINISHERS IN A ROW",
                goal = 1,
                xp = 400
            },
            {
                id = "d_doublekill",
                text = "DOUBLE KILL",
                goal = 1,
                xp = 300
            },
            {
                id = "d_shutdown",
                text = "END A 5+ STREAK",
                goal = 1,
                xp = 350
            },
            {
                id = "d_revenge",
                text = "REVENGE KILL",
                goal = 1,
                xp = 250
            },
            {
                id = "d_unique",
                text = "5 UNIQUE KILLS",
                goal = 5,
                xp = 300
            },
            {
                id = "d_emotes",
                text = "25 EMOTES",
                goal = 25,
                xp = 200
            },
            {
                id = "d_survive",
                text = "SURVIVE 5 MINS",
                goal = 1,
                xp = 300
            },
            {
                id = "d_chars",
                text = "PLAY 3 CHARACTERS",
                goal = 3,
                xp = 250
            }
        }
    },
    weekly = {
        count = 10,
        pool = {
            {
                id = "w_ranked",
                text = "WIN 8 RANKED",
                goal = 8,
                xp = 1500
            },
            {
                id = "w_kills",
                text = "120 KILLS",
                goal = 120,
                xp = 1200
            },
            {
                id = "w_trees",
                text = "BREAK 150 TREES",
                goal = 150,
                xp = 900
            },
            {
                id = "w_combos",
                text = "25 BIG COMBOS",
                goal = 25,
                xp = 1000
            },
            {
                id = "w_duels",
                text = "WIN 10 RANKED GAMES",
                goal = 10,
                xp = 1000
            },
            {
                id = "w_streak",
                text = "5 KILL STREAK 3X",
                goal = 3,
                xp = 900
            },
            {
                id = "w_emote",
                text = "EMOTE ON 10 KILLS",
                goal = 10,
                xp = 800
            },
            {
                id = "w_friend",
                text = "30 KILLS WITH FRIEND",
                goal = 30,
                xp = 800
            },
            {
                id = "w_dummy",
                text = "KILL DUMMY 30X",
                goal = 30,
                xp = 700
            },
            {
                id = "w_playtime",
                text = "PLAY 4 HOURS",
                goal = 240,
                xp = 1500
            },
            {
                id = "w_damage",
                text = "12,000 DAMAGE",
                goal = 12000,
                xp = 1200
            },
            {
                id = "w_hits",
                text = "1,500 HITS",
                goal = 1500,
                xp = 1000
            },
            {
                id = "w_finishers",
                text = "20 FINISHERS",
                goal = 20,
                xp = 1000
            },
            {
                id = "w_props",
                text = "BREAK 60 THINGS",
                goal = 60,
                xp = 700
            },
            {
                id = "w_finrow",
                text = "3 FINISHERS IN A ROW 5X",
                goal = 5,
                xp = 1200
            },
            {
                id = "w_streak10",
                text = "10 KILL STREAK",
                goal = 1,
                xp = 1000
            },
            {
                id = "w_streak20",
                text = "20 KILL STREAK",
                goal = 1,
                xp = 2000
            },
            {
                id = "w_doublekill",
                text = "10 DOUBLE KILLS",
                goal = 10,
                xp = 1000
            },
            {
                id = "w_shutdown",
                text = "END 5 STREAKS OF 5+",
                goal = 5,
                xp = 1000
            },
            {
                id = "w_revenge",
                text = "10 REVENGE KILLS",
                goal = 10,
                xp = 800
            },
            {
                id = "w_survive",
                text = "SURVIVE 15 MINS",
                goal = 1,
                xp = 900
            }
        }
    }
};
local BattlePass = u11.BattlePass;

for i = 1, 100 do
    local v240;

    if i == 1 then
        BattlePass.exp[i] = 100;
        v240 = i;
    elseif i <= 5 then
        BattlePass.exp[i] = 600;
        v240 = i;
    elseif i <= 15 then
        BattlePass.exp[i] = 1600;
        v240 = i;
    elseif i <= 25 then
        BattlePass.exp[i] = 2200;
        v240 = i;
    elseif i <= 30 then
        BattlePass.exp[i] = 2800;
        v240 = i;
    elseif i <= 50 then
        BattlePass.exp[i] = 3000 + (i - 31) * 50;
        v240 = i;
    else
        BattlePass.exp[i] = 4000 + (i - 51) * 100;
        v240 = i;
    end;
end;

BattlePass.maxtier = #BattlePass.exp;

for _, v in pairs({ "Bald", "Hunter", "Cyborg", "Ninja", "Batter", "Blade", "Esper", "Tech", "Purple" }) do
    local v241 = u11.Skillsets and u11.Skillsets[v];

    if v241 and v241.Name then
        local pool = BattlePass.weekly.pool;
        local v242 = {
            goal = 5,
            xp = 900,
            id = "w_fin_" .. v,
            text = "5 FINISHERS AS " .. string.upper(v241.Name)
        };
        table.insert(pool, v242);
    end;
end;

local u243 = { 0 };

for i, v in ipairs(BattlePass.exp) do
    u243[i] = u243[i - 1] + v;
end;

function BattlePass.xpfortier(p244) -- Line: 3119
    -- upvalues: u243 (copy), BattlePass (copy)
    local math_floor_ret = math.floor(p244);

    return u243[math.clamp(math_floor_ret, 0, BattlePass.maxtier)];
end;

function BattlePass.buycap(p245) -- Line: 3123
    -- upvalues: BattlePass (copy)
    return p245 and (p245:GetAttribute("CanBuyRandom") == true and BattlePass.maxtier) or BattlePass.final;
end;

function BattlePass.tierfromxp(p246) -- Line: 3127
    -- upvalues: BattlePass (copy), u243 (copy)
    for i = 1, BattlePass.maxtier do
        if p246 < u243[i] then
            return i - 1, p246 - u243[i - 1], BattlePass.exp[i];
        end;

        local _ = i;
    end;

    return BattlePass.maxtier, 0, 0;
end;

function BattlePass.slot(p247) -- Line: 3136
    -- upvalues: BattlePass (copy)
    if p247 <= BattlePass.final then
        return p247;
    end;

    return BattlePass.final + (p247 - BattlePass.final) / 5;
end;

function BattlePass.day(p248) -- Line: 3143
    return p248 // 86400;
end;

function BattlePass.week(p249) -- Line: 3147
    return (p249 - 345600) // 604800;
end;

function BattlePass.nextday(p250) -- Line: 3151
    -- upvalues: BattlePass (copy)
    return (BattlePass.day(p250) + 1) * 86400;
end;

function BattlePass.nextweek(p251) -- Line: 3155
    -- upvalues: BattlePass (copy)
    return (BattlePass.week(p251) + 1) * 604800 + 345600;
end;

u11.psplus = PSPlus;
u11.PSPanel = false;
u11.DonationStand = false;

return u11;