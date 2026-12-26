-- ModuleScript: Index
-- Path: ReplicatedStorage/Emotes/Index

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local _ = p1.script;

    return {
        main = {
            Idle = {
                Animation = 124561476583592,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Abyssal = {
                Animation = 74656479777829,
                Looped = false,
                Stun = "Slowed",
                StunAttribute = 2,
                HideWeapon = true
            },
            Blammed = {
                HideWeapon = true,
                Tag = "fnfblammed",
                Animation = 89086711725068,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Freeze = false,
                    AllowDead = false
                }
            },
            ["M.O.M"] = {
                HideWeapon = true,
                Tag = "fnfblammed",
                Animation = 89086711725068,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Freeze = false
                }
            },
            South = {
                HideWeapon = true,
                Tag = "fnfblammed",
                Animation = 89086711725068,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Freeze = false
                }
            },
            Buggy = {
                Animation = 80930817870522,
                WalkAnimation = 105079804573611,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 2,
                HideWeapon = true
            },
            Chess = {
                Animation = 135754435081750,
                AnimationTwo = 139680616346308,
                AcceptedAnimation = 139951007438463,
                AcceptedLoopAnimation = 125307855047831,
                PartnerLoopAnimation = 123285459964664,
                Looped = true,
                Stun = "Freeze",
                NoRotate = true,
                HideWeapon = true,
                Infinite = true,
                Tag = "BatchPair_Chess",
                Dual = {
                    Freeze = false,
                    DoBoth = false,
                    AllowDead = false,
                    IntroToLoop = true,
                    NoRotate = (1 / 0),
                    SyncWhenTagged = true
                }
            },
            Disrespect = {
                Animation = 88460073019323,
                AnimationTwo = 137069903418296,
                AcceptedAnimation = 89265556316943,
                AcceptedLoopAnimation = 126020667461813,
                PartnerLoopAnimation = 106434847110237,
                Looped = true,
                Stun = "Freeze",
                NoRotate = true,
                HideWeapon = true,
                Infinite = true,
                Tag = "BatchPair_Disrespect",
                Dual = {
                    Freeze = false,
                    DoBoth = false,
                    AllowDead = false,
                    IntroToLoop = true,
                    NoRotate = (1 / 0),
                    SyncWhenTagged = true
                }
            },
            ["Freshen up"] = {
                Animation = 81123370089573,
                Looped = false,
                Stun = "Freeze",
                HideWeapon = true
            },
            Headbop = {
                Animation = 114106233620129,
                Looped = true,
                Ease = 0,
                Stun = "Freeze",
                NoRotate = false,
                HideWeapon = true
            },
            ["Hot Tub"] = {
                Animation = 80453384493222,
                AnimationTwo = 85953358025556,
                WaitingIdleAnimation = 108295922904243,
                AcceptedAnimation = 95084304602153,
                PartnerIdleAnimation = 74522846708057,
                Looped = true,
                Stun = "Freeze",
                NoRotate = true,
                HideWeapon = true,
                Infinite = true,
                Tag = "HotTubPair",
                Dual = {
                    Freeze = false,
                    DoBoth = false,
                    AllowDead = false,
                    IntroToLoop = true,
                    NoRotate = (1 / 0)
                }
            },
            ["Ice Cream Truck"] = {
                Animation = 120579466191979,
                IdleAnimation = 132393651535261,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 3,
                NoRotate = false,
                HideWeapon = true
            },
            ["Run ones"] = {
                Animation = 79391670994007,
                AnimationTwo = 126820549633840,
                WaitingIdleAnimation = 128199245408753,
                AcceptedAnimation = 132326552898458,
                AcceptedIdleAnimation = 126696188522500,
                PartnerIdleAnimation = 123103959729000,
                Looped = true,
                Stun = "Freeze",
                HideWeapon = true,
                Infinite = true,
                Tag = "RunOnesPair",
                Dual = {
                    Freeze = false,
                    DoBoth = false,
                    AllowDead = false,
                    IntroToLoop = true,
                    NoRotate = (1 / 0)
                }
            },
            Sneaky = {
                Animation = 74577180389811,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 3,
                HideWeapon = true
            },
            ["Stick Poke"] = {
                Animation = 114449648048489,
                AnimationTwo = 107359467955510,
                Looped = true,
                Stun = "Freeze",
                HideWeapon = true,
                Infinite = true,
                Tag = "StickPokePair",
                Dual = {
                    DoBoth = false,
                    AllowDead = false,
                    SeparateAnimations = true,
                    NoRotate = (1 / 0)
                }
            },
            ["Surprise!"] = {
                Animation = 131183346035063,
                AnimationTwo = 108025697005754,
                Looped = true,
                Stun = "Freeze",
                NoRotate = true,
                HideWeapon = true,
                Infinite = true,
                Tag = "BatchPair_Surprise!",
                Dual = {
                    Freeze = false,
                    DoBoth = false,
                    AllowDead = false,
                    IntroToLoop = true,
                    NoRotate = (1 / 0),
                    SyncWhenTagged = true
                }
            },
            ["True Kung Fu"] = {
                Animation = 96495335054210,
                Looped = false,
                Stun = "Freeze",
                HideWeapon = true
            },
            Vacuum = {
                Animation = 94748623142602,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 3,
                HideWeapon = true
            },
            ["Web-Slinger"] = {
                Animation = 117471282943265,
                Idle = 133915139105956,
                IdleLooped = true,
                IdleEase = 0.05,
                Looped = false,
                Stun = "Freeze",
                HideWeapon = true
            },
            Brandish = {
                Animation = 118348576994412,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            Diagnosis = {
                Animation = 71824142168944,
                VictimAnimation = 71554918780560,
                Looped = false,
                Ease = 0,
                Stun = "Freeze",
                NoRotate = true,
                HideWeapon = true,
                KillEmote = true
            },
            ["Heart breaker"] = {
                Animation = 98409296625553,
                VictimAnimation = 97313969438542,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            ["Mighty Throw"] = {
                Animation = 126306581116785,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            ["Oof Note"] = {
                Animation = 99079524123987,
                CameraAnimation = 128510051061131,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            Portal = {
                Animation = 75433136544663,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            ["Virtual clones"] = {
                Animation = 95226476459582,
                VictimAnimation = 109756152908215,
                Looped = false,
                Ease = 0,
                Stun = "Freeze",
                NoRotate = true,
                HideWeapon = true,
                KillEmote = true,
                DecoyAnimations = { 89941049860878, 118835402901627, 139466136908237 }
            },
            ["24 Hour"] = {
                Animation = 83006780506419,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Astro Slide"] = {
                Animation = 112267441509977,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Aura Jumps"] = {
                Animation = 103731709066627,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 3,
                HideWeapon = true
            },
            Chad = {
                Animation = 87209322800989,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Coin Flip"] = {
                Animation = 89312876105689,
                Idle = 80515929528922,
                HideWeapon = true,
                Stun = "Slowed",
                IdleSound = {
                    SoundId = "rbxassetid://88208386008544",
                    Volume = 1,
                    Looped = true
                }
            },
            Competent = {
                Animation = 101727909023263,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Dreaming Angel"] = {
                Animation = 138470058967222,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Drop It"] = {
                Animation = 109470279593816,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 3,
                HideWeapon = true
            },
            ["Fake Run"] = {
                Animation = 103789557337126,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 3,
                HideWeapon = true
            },
            Fish = {
                Animation = 133621184333036,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            Headlocked = {
                Animation = 88412899233562,
                LeftRigAnimation = 86607460737014,
                RightRigAnimation = 130714911900187,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["I Know You"] = {
                Animation = 130215313877032,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Jamal Dance"] = {
                Animation = 100349367006447,
                Idle = 112067566956505,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Job Dance"] = {
                Animation = 94662280440157,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Let em in"] = {
                Animation = 120285123160348,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed",
                StunAttribute = 3
            },
            ONIONNN = {
                Animation = 78602309686777,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Pickle Dance"] = {
                Animation = 92250364101676,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            Viral = {
                Animation = 90172574606408,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Power Walk"] = {
                Animation = 84421890631508,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            Resuscitate = {
                Animation = 111063340335508,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Watch me"] = {
                Animation = 110841020255286,
                Looped = true,
                Stun = "Freeze",
                HideWeapon = true
            },
            Scenario = {
                Animation = 104121029532502,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Scuba = {
                Animation = 96830883551783,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Skipping = {
                Animation = 100038979421721,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1.5,
                HideWeapon = true
            },
            ["Shady Bandit"] = {
                Animation = 106419732572285,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Style dance"] = {
                Animation = 120434648175798,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed",
                StunAttribute = 3
            },
            ["The Ronald"] = {
                Animation = 106759676077727,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Top Rock"] = {
                Animation = 110469202115747,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Who is you"] = {
                Animation = 83965437059145,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Blink = {
                Animation = 0,
                Idle = 0,
                HideWeapon = true,
                Stun = "Slowed",
                Looped = true,
                StunAttribute = 0.65
            },
            ["Aka Stance"] = {
                Idle = 118383042869348,
                Animation = 131177495882827,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Waiting Game"] = {
                Animation = 92923174594620,
                Idle = 83076312996826,
                Stun = "Freeze",
                HideWeapon = true
            },
            ["Ao Stance"] = {
                Idle = 113201609340793,
                Animation = 104243341468337,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Amplify = {
                Animation = 106778226674700,
                HideWeapon = true,
                Stun = "Freeze",
                MeleeEffects = true
            },
            ["Celestial Banisher"] = {
                Animation = 77002367518293,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Lethal Beam"] = {
                Animation = 116931318187769,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Beneath Me"] = {
                Animation = 134934729128196,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["STILL FUNNY?"] = {
                Animation = 77586961719115,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Time Shift"] = {
                Animation = 114451374603244,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Energy Release"] = {
                Animation = 120953105100764,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Boxed Up"] = {
                Animation = 111810635064735,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            Ruthless = {
                Animation = 129295156336675,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Explosive Stomps"] = {
                Animation = 83249039916902,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            Weak = {
                Animation = 93125757361125,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Energy Barrage"] = {
                Animation = 101680746241828,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            Insect = {
                Animation = 139229122563753,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Dragon Combo"] = {
                Animation = 136363608783208,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Heart Strike"] = {
                Animation = 77053316619185,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            Wipe = {
                Animation = 101859186770986,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            Telekinesis = {
                Animation = 109608173870373,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Fly High"] = {
                Animation = 80293430011221,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Flower Bomb"] = {
                Animation = 77962117984938,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Sure Hit"] = {
                Animation = 140145728452253,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            Embers = {
                Animation = 83905432418191,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Ban Hammer"] = {
                Animation = 71063727733290,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            Death = {
                Animation = 74441004296237,
                HideWeapon = true,
                Stun = "Slowed",
                Looped = true,
                Infinite = true,
                DontDisconnectMarkers = true
            },
            ["Blades Of Jade"] = {
                Animation = 121440687354239,
                HideWeapon = true,
                Stun = "Slowed",
                Looped = true,
                Infinite = true,
                DontDisconnectMarkers = true
            },
            ["Cymbal Walk"] = {
                Animation = 81416134930511,
                HideWeapon = true,
                Stun = "Slowed",
                Looped = true
            },
            Cymbals = {
                Animation = 95156811398036,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Send Backup"] = {
                Animation = 102938209711074,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Chalice Play"] = {
                Idle = 108719443641457,
                Animation = 102159604911972,
                HideWeapon = true,
                Stun = "Freeze",
                Looped = true
            },
            ["By My Sword"] = {
                Idle = 102174454129081,
                Animation = 110359958284400,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Begone!"] = {
                Animation = 134823032473116,
                Stun = "Slowed",
                HideWeapon = true
            },
            Flight = {
                Animation = 78547941116306,
                Stun = "Slowed",
                StunAttribute = 0.7,
                HideWeapon = true,
                Looped = true
            },
            ["Doodle Dance"] = {
                Animation = 133225663180459,
                Stun = "Slowed",
                StunAttribute = 1,
                HideWeapon = true,
                Looped = true
            },
            ["Foul Smell"] = {
                Animation = 139039401196042,
                Stun = "Slowed",
                StunAttribute = 1,
                HideWeapon = true
            },
            ["Be Quiet"] = {
                Animation = 104651529417410,
                Stun = "Freeze",
                HideWeapon = true
            },
            ["Not Human"] = {
                Animation = 102201408849991,
                Stun = "Freeze",
                HideWeapon = true
            },
            Torch = {
                Animation = 94311488918867,
                HideWeapon = true,
                Stun = "Slowed",
                StunAttribute = 1.5,
                Looped = true
            },
            ["Pitchfork Protest!"] = {
                Animation = 84608123283347,
                HideWeapon = true,
                Stun = "Slowed",
                Looped = true
            },
            Broomstick = {
                Animation = 84303828924826,
                HideWeapon = true,
                Stun = "Slowed",
                Looped = true,
                StunAttribute = 0.9
            },
            ["We want KJ!"] = {
                Animation = 131920426725963,
                HideWeapon = true,
                Stun = "Slowed",
                Looped = true
            },
            Disguise = {
                Animation = 96185673945954,
                HideWeapon = true,
                Stun = "Freeze",
                Looped = true
            },
            ["Fly Pose"] = {
                Animation = 121381453450722,
                Stun = "Slowed",
                HideWeapon = true,
                StunAttribute = 1.5,
                Looped = true
            },
            Sleigh = {
                Animation = 104031205817566,
                Idle = 119811670686735,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Hunter Pose"] = {
                Animation = 78615192673057,
                Idle = 123794818363362,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true
            },
            ["No Food"] = {
                Animation = 78471208835198,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Vibin\'"] = {
                Looped = true,
                Animation = 93316268189441,
                Stun = "Freeze"
            },
            ["Pro Artist"] = {
                Animation = 108591985511918,
                Idle = 135563445002852,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Locked In"] = {
                Animation = 132769857103497,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Perfect Concentration"] = {
                Animation = 120577018823573,
                Idle = 102959457211902,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["In Charge"] = {
                StunAttribute = 1.5,
                Animation = 132132848099103,
                HideWeapon = true,
                Looped = true,
                Stun = "Slowed"
            },
            Overtime = {
                Animation = 74861323886379,
                HideWeapon = true,
                Looped = true,
                Stun = "Freeze"
            },
            Lumberjack = {
                Animation = 94964377173355,
                HideWeapon = true,
                Looped = true,
                Stun = "Freeze"
            },
            ["Butterfly Tricks"] = {
                Animation = 117808978646423,
                Idle = 127088655247683,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["OUT!"] = {
                Animation = 72015241487310,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["OBJECTION!"] = {
                Animation = 91110779676867,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Borgir = {
                Animation = 127304623515480,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Dance Party"] = {
                Animation = 101501716447658,
                HideWeapon = true,
                Looped = true,
                Stun = "Freeze"
            },
            ["Odd Apple"] = {
                Animation = 137363237552306,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Assault = {
                Infinite = true,
                Animation = 88354179157575,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1.5,
                HideWeapon = true,
                DontDisconnectMarkers = true
            },
            Speciality = {
                Animation = 90760942344050,
                Idle = 124162115547826,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Fine Drink"] = {
                Animation = 92219871615475,
                Idle = 114499085231058,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Magical Sword"] = {
                Animation = 94975523583657,
                HideWeapon = true,
                Looped = true,
                Stun = "Slowed"
            },
            EZ = {
                Animation = 92883107669654,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Maniac = {
                Looped = true,
                Animation = 124337193780872,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["League Oath"] = {
                Animation = 78851551917642,
                Idle = 71163641460855,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Mid = {
                Animation = 84359348423275,
                Stun = "Slowed",
                StunAttribute = 1,
                HideWeapon = true
            },
            Calculating = {
                Animation = 104956990421479,
                Stun = "Freeze",
                HideWeapon = true
            },
            ["All Me"] = {
                Animation = 110694817344709,
                Stun = "Slowed",
                StunAttribute = 1,
                HideWeapon = true
            },
            ["Clean Fight"] = {
                Animation = 133121061492478,
                Stun = "Freeze",
                HideWeapon = true
            },
            Yapper = {
                Animation = 85271812976018,
                Stun = "Slowed",
                StunAttribute = 1,
                HideWeapon = true
            },
            ["Self Hate"] = {
                Animation = 98491634200850,
                Stun = "Slowed",
                StunAttribute = 1
            },
            ["War Cry"] = {
                Animation = 127113883473285,
                Stun = "Freeze"
            },
            ["Fire In Me"] = {
                Animation = 92116312846822,
                Looped = true,
                Stun = "Freeze"
            },
            Delight = {
                Animation = 134228716476620,
                Looped = true,
                Stun = "Freeze"
            },
            ["Triumphant Delight"] = {
                Animation = 124645358602106,
                Stun = "Freeze"
            },
            ["Curl Up"] = {
                Animation = 134273575464340,
                Idle = 85758455402628,
                Stun = "Freeze"
            },
            Crashout = {
                Animation = 106400765698758,
                Idle = 103362214977039,
                Stun = "Freeze"
            },
            ["The Shadow"] = {
                Animation = 100667788888119,
                Idle = 84711944358577,
                Stun = "Freeze"
            },
            ["Take Me On"] = {
                Animation = 106128760138039,
                Idle = 128334295101396,
                Stun = "Freeze"
            },
            Backwards = {
                HideWeapon = true,
                Animation = 17863082627,
                Looped = true,
                Stun = "Slowed"
            },
            ["Side To Side"] = {
                HideWeapon = true,
                Animation = 17861884104,
                Looped = true,
                Stun = "Freeze"
            },
            Celebration = {
                HideWeapon = true,
                Animation = 17863041811,
                Looped = true,
                Stun = "Freeze"
            },
            ["Hitting It"] = {
                Animation = 124040557048936,
                Looped = true,
                Stun = "Freeze"
            },
            ["Ohio Dance"] = {
                HideWeapon = true,
                Animation = 17861841334,
                Looped = true,
                Stun = "Freeze"
            },
            Laughable = {
                Infinite = true,
                HideWeapon = true,
                Animation = 18897661505,
                Stun = "Slowed",
                StunAttribute = 1.5,
                Keyframes = {}
            },
            ["You Hear This?"] = {
                Infinite = true,
                HideWeapon = true,
                Animation = 18897631758,
                Stun = "Slowed",
                StunAttribute = 1.5,
                Keyframes = {}
            },
            ["Dramatic Kick"] = {
                Animation = 18897648446,
                Stun = "Freeze",
                Keyframes = {}
            },
            Leg = {
                Looped = true,
                Animation = 18897664299,
                Stun = "Slowed",
                StunAttribute = 1.75,
                Keyframes = {}
            },
            Dodge = {
                Animation = 18897560632,
                Stun = "Freeze",
                Keyframes = {}
            },
            Emote = {
                HideWeapon = true,
                Animation = 18897531388,
                Stun = "Slowed",
                StunAttribute = 1.5,
                Keyframes = {}
            },
            ["Exercise 2"] = {
                HideWeapon = true,
                Animation = 18897643802,
                Looped = true,
                Stun = "Slowed",
                Keyframes = {}
            },
            Burpee = {
                HideWeapon = true,
                Animation = 18897501714,
                Looped = true,
                Stun = "Freeze",
                Keyframes = {}
            },
            Forever = {
                HideWeapon = true,
                Animation = 18897617695,
                Idle = 18897615186,
                Stun = "Freeze",
                Keyframes = {}
            },
            Unimpressed = {
                Infinite = true,
                HideWeapon = true,
                Animation = 18897731065,
                Looped = true,
                Stun = "Slowed",
                Keyframes = {}
            },
            Headbanger = {
                HideWeapon = true,
                Animation = 18897492506,
                Looped = true,
                Stun = "Freeze",
                Keyframes = {}
            },
            Daydream = {
                Infinite = true,
                HideWeapon = true,
                Animation = 18897563773,
                Looped = true,
                Stun = "Freeze",
                Keyframes = {}
            },
            ["Clear My Head"] = {
                HideWeapon = true,
                Animation = 18897628831,
                Looped = false,
                Stun = "Freeze",
                Keyframes = {}
            },
            Forwards = {
                Infinite = true,
                HideWeapon = true,
                Animation = 17862100862,
                Looped = true,
                Stun = "Slowed"
            },
            Kicks = {
                HideWeapon = true,
                Animation = 17861870996,
                Looped = true,
                Stun = "Slowed"
            },
            ["Stepping Shuffle"] = {
                HideWeapon = true,
                Animation = 17861898789,
                Looped = true,
                Stun = "Freeze"
            },
            ["Speedy Legs"] = {
                HideWeapon = true,
                Animation = 17863047324,
                Looped = true,
                Stun = "Slowed"
            },
            ["Excited Shuffle"] = {
                HideWeapon = true,
                Animation = 17863091228,
                Looped = true,
                Stun = "Slowed"
            },
            ["Arm Sway"] = {
                HideWeapon = true,
                Animation = 17861898147,
                Looped = true,
                Stun = "Freeze"
            },
            ["Low Snaps"] = {
                Animation = 17861881962,
                Looped = true,
                Stun = "Freeze"
            },
            ["Blood Swipe"] = {
                Animation = 122647124825700,
                Stun = "Slowed"
            },
            ["Great Escape"] = {
                Infinite = true,
                Animation = 17861862787,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1.5
            },
            Beatdown = {
                Infinite = true,
                HideWeapon = true,
                Animation = 18897695481,
                Looped = true,
                Stun = "Slowed"
            },
            Run = {
                Infinite = true,
                Animation = 18897700236,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 0.825
            },
            Watch = {
                Animation = 18897733312,
                Looped = true,
                Stun = "Freeze",
                Keyframes = {}
            },
            DJ = {
                Animation = 18897558226,
                Idle = 18897555962,
                Stun = "Slowed",
                StunAttribute = 1.25,
                Keyframes = {}
            },
            Horn = {
                Animation = 18897636555,
                Stun = "Slowed",
                StunAttribute = 1.5,
                Keyframes = {}
            },
            ["Big Shoe"] = {
                Animation = 18897707539,
                Looped = true,
                Stun = "Freeze",
                Keyframes = {}
            },
            Bhop = {
                Fix = true,
                HideWeapon = true,
                Looped = true,
                Animation = 18897499721,
                Stun = "Slowed",
                StunAttribute = 1,
                Keyframes = {}
            },
            Lollipop = {
                HideWeapon = true,
                Animation = 18897505064,
                Idle = 18897508344,
                Stun = "Slowed",
                StunAttribute = 1.5,
                Keyframes = {}
            },
            Treadmill = {
                IdleKeyframes = true,
                Infinite = true,
                HideWeapon = true,
                Animation = 18897726542,
                Idle = 18897724289,
                Stun = "Freeze"
            },
            Bear = {
                Infinite = true,
                HideWeapon = true,
                Fix = true,
                Animation = 18897495704,
                Looped = true,
                Stun = "Slowed"
            },
            Cooked = {
                HideWeapon = true,
                Animation = 18897548874,
                Looped = true,
                Stun = "Freeze",
                Keyframes = {}
            },
            ["English or Spanish"] = {
                HideWeapon = true,
                Animation = 18897604359,
                Idle = 18897610765,
                Stun = "Freeze",
                Keyframes = {}
            },
            ["Mad Skills"] = {
                HideWeapon = true,
                Animation = 18897639790,
                Looped = true,
                Stun = "Freeze",
                Keyframes = {}
            },
            ["Around My Way"] = {
                HideWeapon = true,
                Idle = 18897673759,
                Animation = 18897679922,
                Looped = false,
                Stun = "Freeze",
                Keyframes = {}
            },
            Bindle = {
                HideWeapon = true,
                Animation = 17861837529,
                Looped = true,
                Infinite = true,
                Stun = "Slowed"
            },
            Demon = {
                Animation = 17861844708,
                Stun = "Freeze",
                HideWeapon = true
            },
            ["Sacred Summoning"] = {
                Idle = 17862993552,
                Animation = 17862992081,
                Stun = "Freeze",
                HideWeapon = true,
                IdleSound = {
                    SoundId = "rbxassetid://17842803226",
                    Volume = 1,
                    Looped = true
                }
            },
            Frisbee = {
                HideWeapon = true,
                Animation = 17862066234,
                Looped = false,
                Stun = "Slowed"
            },
            ["Controller Rage"] = {
                HideWeapon = true,
                Animation = 17861843594,
                Looped = false,
                Stun = "Freeze"
            },
            ["Spare Change"] = {
                HideWeapon = true,
                Animation = 17861773600,
                Looped = true,
                Stun = "Freeze"
            },
            ["Boo! Tomato"] = {
                HideWeapon = true,
                Animation = 17863116997,
                Looped = false,
                Stun = "Freeze"
            },
            ["Bottle Flip"] = {
                HideWeapon = true,
                Animation = 17863045150,
                Looped = false,
                Stun = "Freeze"
            },
            Golfing = {
                HideWeapon = true,
                Animation = 17863077772,
                Looped = false,
                Stun = "Freeze"
            },
            ["Random Dance"] = {
                HideWeapon = true,
                Animation = 17861893708,
                Looped = true,
                Stun = "Freeze"
            },
            ["Left n\' Right"] = {
                HideWeapon = true,
                Animation = 17861844224,
                Looped = true,
                Stun = "Freeze"
            },
            ["I WILL FEINT"] = {
                Animation = 17861869602,
                HideWeapon = true,
                Looped = false,
                Stun = "Freeze",
                Fix = true
            },
            ["Cat Dancey"] = {
                HideWeapon = true,
                Animation = 17861842039,
                Looped = true,
                Stun = "Slowed"
            },
            Fresh = {
                HideWeapon = true,
                Animation = 17863085690,
                Looped = true,
                Stun = "Freeze"
            },
            ["Cute Spin"] = {
                HideWeapon = true,
                Animation = 17861849696,
                Looped = true,
                Stun = "Freeze"
            },
            ["Leapin\'"] = {
                HideWeapon = true,
                Animation = 17863299880,
                Looped = true,
                Stun = "Slowed"
            },
            ["Clubbin\'"] = {
                HideWeapon = true,
                Animation = 17861870429,
                Looped = true,
                Stun = "Freeze"
            },
            Puzzled = {
                HideWeapon = true,
                Animation = 17862419034,
                Looped = false,
                Stun = "Slowed"
            },
            ["Hair Dryer"] = {
                HideWeapon = true,
                Animation = 17862799431,
                Looped = false,
                Stun = "Slowed"
            },
            ["Club Dance"] = {
                HideWeapon = true,
                Animation = 17861842605,
                Stun = "Freeze",
                Looped = true
            },
            ["Signature Shuffle"] = {
                HideWeapon = true,
                Looped = true,
                Animation = 17877281437,
                Stun = "Slowed"
            },
            ["Shoo!"] = {
                HideWeapon = true,
                Animation = 120410055632356,
                Stun = "Slowed",
                StunAttribute = 1,
                Looped = true
            },
            ["Sharp Shooter"] = {
                HideWeapon = true,
                Animation = 17861840167,
                Stun = "Freeze"
            },
            Tornado = {
                Animation = 18459285150,
                Stun = "Slowed",
                Looped = true
            },
            Weakling = {
                Animation = 18459317750,
                Stun = "Freeze",
                Looped = true
            },
            Kitchen = {
                Idle = 18459220516,
                Animation = 18459215845,
                Stun = "Slowed",
                HideWeapon = true,
                IdleSound = {
                    SoundId = "rbxassetid://18459227438",
                    Volume = 0.5,
                    Looped = true
                }
            },
            Shadow = {
                Idle = 18897705219,
                Animation = 18897703230,
                Stun = "Slowed",
                HideWeapon = true
            },
            Luck = {
                Idle = 18897669629,
                Animation = 18897667042,
                Stun = "Slowed",
                HideWeapon = true
            },
            Void = {
                Idle = 18459183268,
                Animation = 18459178353,
                Stun = "Slowed",
                HideWeapon = true,
                IdleSound = {
                    SoundId = "rbxassetid://18459159579",
                    Volume = 0.5,
                    Looped = true
                }
            },
            Four = {
                Animation = 18897621181,
                Stun = "Slowed",
                StunAttribute = 1.5,
                HideWeapon = true
            },
            ["Heart Hands"] = {
                Animation = 18897634229,
                Stun = "Freeze",
                HideWeapon = true
            },
            Cheese = {
                Animation = 18897523693,
                Stun = "Freeze",
                HideWeapon = true
            },
            ["I love TSB"] = {
                Animation = 18450373829,
                Stun = "Slowed",
                HideWeapon = true
            },
            Thinking = {
                Animation = 17862470017,
                Looped = true,
                Stun = "Slowed",
                HideWeapon = true
            },
            Stroll = {
                Animation = 18459518606,
                Stun = "Slowed",
                HideWeapon = true,
                Looped = true
            },
            Guided = {
                Looped = true,
                Animation = 18459646696,
                Stun = "Slowed",
                HideWeapon = true
            },
            Jello = {
                Animation = 18459402335,
                Stun = "Slowed",
                HideWeapon = true
            },
            ["Knife Trick"] = {
                Animation = 17862340094,
                Looped = true,
                Stun = "Slowed",
                HideWeapon = true
            },
            Awe = {
                Animation = 17863040703,
                Looped = false,
                Stun = "Slowed",
                HideWeapon = true
            },
            ["Rough Snack"] = {
                Animation = 17862170658,
                Looped = true,
                Stun = "Slowed",
                HideWeapon = true
            },
            ["Eureka!"] = {
                HideWeapon = true,
                Animation = 17861846501,
                Looped = false,
                Stun = "Freeze"
            },
            ["Road Trip"] = {
                Idle = 17863104140,
                Animation = 17861887753,
                Stun = "Slowed",
                StunAttribute = 1,
                HideWeapon = true,
                IdleSound = {
                    SoundId = "rbxassetid://17862032072",
                    Volume = 0.35,
                    Looped = true
                }
            },
            ["Point Shuffle"] = {
                HideWeapon = true,
                Animation = 17861883497,
                Looped = true,
                Stun = "Freeze"
            },
            ["Watermelon Spin"] = {
                Animation = 17863063827,
                Stun = "Slowed",
                Looped = true,
                HideWeapon = true
            },
            Livin = {
                Animation = 17861873461,
                Stun = "Freeze",
                Looped = true,
                HideWeapon = true
            },
            Sassy = {
                Animation = 17861893094,
                Looped = true,
                Stun = "Slowed",
                HideWeapon = true
            },
            ["Drum Major"] = {
                Animation = 18418313278,
                Stun = "Slowed",
                HideWeapon = true,
                Looped = true
            },
            Helicopter = {
                Idle = 17862998594,
                Animation = 17862997402,
                Stun = "Slowed",
                HideWeapon = true,
                IdleSound = {
                    SoundId = "rbxassetid://9100684862",
                    Volume = 0.25,
                    Looped = true
                }
            },
            ["Club Shuffle"] = {
                Animation = 17861834531,
                Looped = true,
                Stun = "Slowed",
                HideWeapon = true
            },
            ["Head Tap"] = {
                Animation = 17863050431,
                Looped = true,
                Stun = "Freeze",
                HideWeapon = true
            },
            Listen = {
                Looped = true,
                Animation = 17861894459,
                Stun = "Slowed",
                HideWeapon = true
            },
            ["Can\'t See Me"] = {
                HideWeapon = true,
                Animation = 17862366649,
                Stun = "Slowed"
            },
            Rest = {
                Idle = 15443688094,
                Animation = 15443682006,
                Stun = "Freeze"
            },
            ["Show \'Em"] = {
                Looped = true,
                Animation = 137797933797894,
                Stun = "Slowed"
            },
            Groove = {
                Looped = true,
                Animation = 16525536622,
                Stun = "Slowed"
            },
            ["Party Lover"] = {
                Looped = true,
                Animation = 16528092313,
                Stun = "Freeze"
            },
            Giant = {
                Infinite = true,
                Looped = true,
                Animation = 16526624122,
                Stun = "Slowed"
            },
            Phonk = {
                Infinite = true,
                Looped = true,
                Animation = 16526164064,
                Stun = "Freeze"
            },
            Angel = {
                Animation = 136571320124330,
                Looped = true,
                Infinite = true,
                Stun = "Slowed",
                StunAttribute = 1
            },
            Soccer = {
                Animation = 16592100518,
                Looped = true,
                Stun = "Slowed"
            },
            ["Red Card"] = {
                Animation = 16591707771,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Your Grave"] = {
                Looped = true,
                Animation = 16598916589,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Slingshot = {
                Animation = 16598695404,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Paddleball = {
                Idle = 16523084292,
                Animation = 16523080348,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Show Me"] = {
                Fix = true,
                Animation = 16039093008,
                Stun = "Freeze"
            },
            Sneak = {
                Looped = true,
                Animation = 16746892678,
                Stun = "Slowed"
            },
            ["What\'d You Say"] = {
                Looped = true,
                Animation = 17266193826,
                Stun = "Freeze"
            },
            Robot = {
                Looped = true,
                Animation = 17086754292,
                Stun = "Slowed"
            },
            ["Bye Bye"] = {
                HideWeapon = true,
                Animation = 16047480326,
                Stun = "Slowed"
            },
            Fidget = {
                Looped = true,
                HideWeapon = true,
                Animation = 16524848169,
                Stun = "Slowed"
            },
            ["Thumbs Up"] = {
                HideWeapon = true,
                Animation = 16524522673,
                Stun = "Freeze"
            },
            ["Nah, I\'d win."] = {
                Animation = 16746843881,
                Stun = "Freeze"
            },
            Bang = {
                HideWeapon = true,
                Animation = 16746824621,
                Stun = "Slowed"
            },
            ["Thumbs Down"] = {
                HideWeapon = true,
                Animation = 16524478599,
                Stun = "Freeze"
            },
            ["Nuh uh"] = {
                Animation = 16054192884,
                Stun = "Slowed"
            },
            ["Found You"] = {
                HideWeapon = true,
                Idle = 124365816989281,
                Animation = 136211118072154,
                Stun = "Freeze"
            },
            ["I\'ll Win"] = {
                HideWeapon = true,
                Animation = 16039070113,
                Stun = "Freeze"
            },
            ["Am Dead"] = {
                HideWeapon = true,
                Idle = 16002449836,
                Animation = 16002448046,
                FixRotation = true,
                Stun = "Freeze"
            },
            Footwork = {
                Idle = 16599253604,
                Animation = 16599248351,
                Stun = "Slowed",
                StunAttribute = 2
            },
            Footrest = {
                Idle = 15968655778,
                Animation = 15968649951,
                FixRotation = true,
                Stun = "Freeze"
            },
            ["Sit 4"] = {
                Idle = 17121883892,
                Animation = 17121881258,
                FixRotation = true,
                Stun = "Freeze"
            },
            ["Sit 3"] = {
                Idle = 15443956544,
                Animation = 15443954093,
                FixRotation = true,
                Stun = "Freeze"
            },
            Chosen = {
                Idle = 18897538537,
                Animation = 18897534746,
                Fix = true,
                Stun = "Slowed",
                FixAnimations = { 18897538537, 18897534746, 18897540724 }
            },
            Attack = {
                Idle = 18897713456,
                Animation = 18897711135,
                Stun = "Freeze"
            },
            Honored = {
                Idle = 15503060948,
                Animation = 15503060232,
                Fix = true,
                Stun = "Slowed"
            },
            Disgraced = {
                Idle = 15507138928,
                Animation = 15507137974,
                Fix = true,
                Stun = "Slowed"
            },
            ["360"] = {
                HideWeapon = true,
                Animation = 16002726844,
                Looped = false,
                Stun = "Freeze"
            },
            ["Jumping Jacks"] = {
                HideWeapon = true,
                Animation = 16002745906,
                Looped = true,
                Stun = "Freeze",
                Infinite = true
            },
            Calculated = {
                HideWeapon = true,
                Animation = 16002681909,
                Looped = false,
                Stun = "Freeze"
            },
            ["Huh?"] = {
                HideWeapon = true,
                Animation = 16523856701,
                Looped = false,
                Stun = "Slowed"
            },
            ["8 Bit"] = {
                HideWeapon = true,
                Animation = 15684759074,
                Looped = false,
                Stun = "Freeze"
            },
            Car = {
                Animation = 15684890301,
                Idle = 15684902941,
                Stun = "Slowed",
                IdleSound = {
                    SoundId = "rbxassetid://15684953841",
                    Volume = 1,
                    Looped = true
                }
            },
            March = {
                Infinite = true,
                Animation = 15962443652,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 2
            },
            Hunter = {
                Infinite = true,
                Animation = 15962326593,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 2
            },
            Hunted = {
                Animation = 15958281277,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 2
            },
            Cmere = {
                Animation = 16746746641,
                Looped = false,
                Stun = "Slowed"
            },
            Come = {
                Animation = 15958227342,
                Looped = false,
                Stun = "Freeze"
            },
            Fall = {
                HideWeapon = true,
                Animation = 17107937300,
                Stun = "Freeze"
            },
            Surge = {
                Animation = 17120750680,
                Stun = "Freeze"
            },
            Celebrate = {
                Animation = 17122171961,
                Stun = "Freeze"
            },
            Joy = {
                Animation = 17120709682,
                Stun = "Freeze"
            },
            Dab = {
                Animation = 17121243447,
                Stun = "Freeze"
            },
            ["Infinite Dabs"] = {
                Animation = 17121290432,
                Looped = true,
                Stun = "Freeze"
            },
            Spin = {
                Animation = 17120734491,
                Stun = "Freeze"
            },
            ["Rock n\' Roll"] = {
                Animation = 15992808444,
                Looped = true,
                Stun = "Freeze"
            },
            ["Party Is Life"] = {
                Animation = 17121045260,
                Looped = true,
                Stun = "Freeze"
            },
            ["Moon Dance"] = {
                Animation = 86991820101391,
                Looped = true,
                Stun = "Slowed",
                Fix = true
            },
            ["Domino Dance"] = {
                Animation = 81390187491088,
                Looped = true,
                Stun = "Slowed"
            },
            ["Kawaii Dance"] = {
                Animation = 72269473928027,
                Looped = true,
                Stun = "Slowed"
            },
            ["Cat Dance"] = {
                Animation = 17121145590,
                Looped = true,
                Stun = "Freeze"
            },
            ["Hood Jam"] = {
                Animation = 17096456977,
                Looped = true,
                Stun = "Slowed"
            },
            Wave = {
                Animation = 15684011459,
                Looped = true,
                Stun = "Freeze"
            },
            ["Gun Shot"] = {
                Infinite = true,
                Animation = 15956876217,
                Looped = true,
                Stun = "Slowed"
            },
            Flex = {
                Animation = 15673779407,
                Stun = "Freeze"
            },
            Robotic = {
                Looped = true,
                Animation = 17097794422,
                Stun = "Freeze"
            },
            Hurricane = {
                Infinite = true,
                Looped = true,
                Animation = 17097909230,
                Stun = "Slowed"
            },
            ["All Around"] = {
                Looped = true,
                HideWeapon = true,
                Animation = 17097820306,
                Stun = "Freeze"
            },
            ["Snow Angel"] = {
                Looped = true,
                HideWeapon = true,
                Animation = 91705970671914,
                Stun = "Freeze"
            },
            ["Go Go Go"] = {
                Looped = true,
                HideWeapon = true,
                Animation = 118364371117769,
                Stun = "Freeze"
            },
            ["Think!"] = {
                Animation = 17097712387,
                Stun = "Freeze"
            },
            ["Knocked Out"] = {
                Animation = 17097745294,
                Stun = "Freeze"
            },
            Respect = {
                HideWeapon = true,
                Animation = 17106858586,
                Stun = "Freeze"
            },
            ["Hunter Salute"] = {
                Animation = 15673641958,
                Stun = "Freeze"
            },
            ["Bow of Respect"] = {
                Animation = 15673683215,
                Stun = "Freeze"
            },
            Yay = {
                Animation = 15673595096,
                Stun = "Freeze"
            },
            Expendable = {
                Animation = 15488510937,
                Looped = true,
                Stun = "Freeze"
            },
            Griddy = {
                Animation = 13715326691,
                Looped = true,
                Stun = "Slowed"
            },
            Levitate = {
                Fix = true,
                Animation = 15099756132,
                Looped = true,
                Stun = "Slowed"
            },
            ["Stay Down"] = {
                Animation = 15290114868,
                Looped = false,
                Stun = "Freeze"
            },
            Energized = {
                Animation = 15099686953,
                Looped = true,
                Stun = "Slowed"
            },
            Warmup = {
                Animation = 14611879113,
                Looped = false,
                Stun = "Freeze"
            },
            Gravity = {
                Animation = 17106169665,
                Stun = "Freeze"
            },
            ["Groovy Swing"] = {
                Animation = 17096779665,
                Looped = true,
                Stun = "Slowed"
            },
            Crawl = {
                Animation = 17106188784,
                Looped = true,
                Stun = "Slowed"
            },
            ["Get Down"] = {
                Animation = 17266358630,
                Looped = true,
                Stun = "Slowed"
            },
            Tweak = {
                Animation = 17266410350,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1
            },
            ["Eyes On Me"] = {
                Animation = 17266385960,
                Looped = true,
                Stun = "Slowed"
            },
            ["Sigh."] = {
                Animation = 17266265770,
                Looped = true,
                Stun = "Freeze"
            },
            ["Get It"] = {
                Animation = 17266330796,
                Looped = true,
                Stun = "Freeze"
            },
            Sway = {
                Animation = 17268390209,
                Looped = true,
                Stun = "Slowed"
            },
            Wild = {
                Animation = 17266311371,
                Looped = true,
                Stun = "Slowed"
            },
            ["Cross Step"] = {
                Animation = 17096590136,
                Looped = true,
                Stun = "Slowed"
            },
            ["One Hand Pushup"] = {
                Animation = 17086698204,
                Looped = true,
                Stun = "Freeze"
            },
            ["Two Hand Pushup"] = {
                Animation = 17086696468,
                Looped = true,
                Stun = "Freeze"
            },
            Brush = {
                Animation = 14611931363,
                Looped = false,
                Stun = "Freeze"
            },
            Mad = {
                Animation = 17086333563,
                Stun = "Freeze"
            },
            Jumpscared = {
                Animation = 17086298638,
                Stun = "Freeze"
            },
            Disconnect = {
                Animation = 17086423985,
                Stun = "Freeze"
            },
            Snap = {
                Animation = 17097068597,
                Stun = "Slowed"
            },
            Freaky = {
                Animation = 17086544068,
                Stun = "Freeze"
            },
            Shrug = {
                Animation = 17108883110,
                Stun = "Slowed"
            },
            ["Gun Flex"] = {
                Animation = 17108683768,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Point Forward"] = {
                Animation = 17097146599,
                Stun = "Freeze"
            },
            Shiver = {
                Animation = 17097114800,
                Stun = "Freeze"
            },
            ["Shuffle Steps"] = {
                Infinite = true,
                Looped = true,
                Animation = 17086507535,
                Stun = "Slowed"
            },
            ["Smooth Vibe"] = {
                Looped = true,
                Animation = 17097177356,
                Stun = "Freeze"
            },
            ["Ohio Walk"] = {
                Looped = true,
                Animation = 128926901747116,
                Stun = "Slowed",
                StunAttribute = 2
            },
            ["Ohio Run"] = {
                Looped = true,
                Animation = 123412880883396,
                Stun = "Slowed",
                StunAttribute = 2
            },
            ["TSB Board"] = {
                Animation = 97128919301050,
                Idle = 82033098803825,
                Stun = "Freeze"
            },
            ["Cute Dance"] = {
                Looped = true,
                Animation = 123420436612768,
                Stun = "Slowed"
            },
            ["Soft Moves"] = {
                Looped = true,
                Animation = 77366695973257,
                Stun = "Slowed"
            },
            Dawg = {
                Looped = true,
                Animation = 123881279991554,
                Stun = "Slowed"
            },
            ["Tuff Dance"] = {
                Looped = true,
                Animation = 114527440152087,
                Stun = "Slowed"
            },
            ["Trap Dance"] = {
                Looped = true,
                Animation = 17097225104,
                Stun = "Slowed"
            },
            Breakdown = {
                HideWeapon = true,
                Looped = true,
                Animation = 17097275344,
                Stun = "Slowed"
            },
            Worm = {
                Looped = true,
                Animation = 17097313490,
                Stun = "Slowed"
            },
            Frenzy = {
                Infinite = true,
                Looped = true,
                Animation = 17097370518,
                Stun = "Slowed"
            },
            ["Down Low"] = {
                Looped = true,
                Animation = 17096931722,
                Stun = "Freeze"
            },
            ["Shake A Leg"] = {
                Looped = true,
                Animation = 17106937938,
                Stun = "Slowed"
            },
            Crouch = {
                Looped = true,
                Animation = 17097035602,
                Stun = "Slowed"
            },
            Idk = {
                Looped = true,
                Animation = 17086440627,
                Stun = "Slowed"
            },
            Vibe = {
                Looped = true,
                Animation = 17086321064,
                Stun = "Freeze"
            },
            Happy = {
                Animation = 14496508275,
                Looped = true,
                Stun = "Slowed"
            },
            Cheery = {
                Animation = 17097940507,
                Looped = true,
                Stun = "Slowed"
            },
            ["Victory Dance"] = {
                Fix = true,
                Animation = 15089788940,
                Looped = true,
                Stun = "Freeze"
            },
            Backflip = {
                HideWeapon = true,
                Fix = true,
                Animation = 15089520783,
                Looped = false,
                Stun = "Freeze"
            },
            Boxing = {
                HideWeapon = true,
                Animation = 15090141089,
                Looped = true,
                Stun = "Slowed"
            },
            Comical = {
                Animation = 15090301130,
                Looped = true,
                Stun = "Slowed"
            },
            Jiggy = {
                Animation = 18450480375,
                Looped = true,
                Stun = "Slowed"
            },
            [":D"] = {
                Animation = 18450597765,
                Looped = true,
                Stun = "Slowed"
            },
            ["Free Flow"] = {
                Animation = 18450531343,
                Looped = true,
                Stun = "Slowed"
            },
            ["Let\'s Go"] = {
                Infinite = true,
                Animation = 18450770138,
                Looped = true,
                Stun = "Slowed"
            },
            ["Silly Dance"] = {
                Animation = 18450448457,
                Looped = true,
                Stun = "Slowed"
            },
            Throne = {
                HideWeapon = true,
                Fix = true,
                Idle = 18450698238,
                Animation = 18450697195,
                Stun = "Freeze",
                Keyframes = {}
            },
            WHAT = {
                Animation = 18450685221,
                Stun = "Freeze"
            },
            ["Stay Back"] = {
                Animation = 18897715873,
                Stun = "Slowed"
            },
            ["All Yours"] = {
                Animation = 18450406917,
                Stun = "Freeze"
            },
            ["Do A Flip"] = {
                Fix = true,
                FixRotation = true,
                Animation = 17292855624,
                Stun = "Freeze"
            },
            ["Slick Back"] = {
                Animation = 16746808371,
                Stun = "Slowed"
            },
            ["Power Up"] = {
                CanColor = true,
                Animation = 17292505729,
                Stun = "Freeze"
            },
            Flop = {
                FixRotation = true,
                Animation = 16522110024,
                Stun = "Freeze"
            },
            Shy = {
                Animation = 83257080238678,
                Stun = "Freeze",
                Looped = true
            },
            ["Scary Crawl"] = {
                Animation = 129232331588541,
                Stun = "Slowed",
                Looped = true,
                StunAttribute = 2
            },
            Relaxed = {
                Animation = 15684849948,
                Stun = "Slowed",
                StunAttribute = 1.5
            },
            Salute = {
                Animation = 15674141176,
                Stun = "Freeze"
            },
            ["Angel Sit"] = {
                FixRotation = true,
                Animation = 99277885325374,
                Looped = true,
                Stun = "Freeze"
            },
            Pie = {
                Animation = 100120756694061,
                Stun = "Slowed"
            },
            ROFL = {
                Animation = 92009592408067,
                Stun = "Freeze"
            },
            Eggceleration = {
                Animation = 136339706043215,
                Stun = "Slowed",
                StunAttribute = 1
            },
            ["Far Lands"] = {
                Animation = 95188093937721,
                Idle = 123472525620412,
                Stun = "Freeze"
            },
            ["Brick Wall"] = {
                HideWeapon = true,
                Looped = true,
                Animation = 82845057792209,
                Stun = "Freeze"
            },
            Poet = {
                Animation = 91228869240203,
                Idle = 83196818755529,
                Stun = "Freeze"
            },
            ["Virtual Reality"] = {
                Animation = 84734676175472,
                Looped = false,
                Stun = "Slowed"
            },
            Candy = {
                Animation = 136634205715198,
                Looped = true,
                Stun = "Freeze"
            },
            ["Kicking My Feet"] = {
                Animation = 122143558846408,
                Idle = 135379415562839,
                Looped = false,
                FixRotation = true,
                Stun = "Freeze"
            },
            ["Dancey Dance"] = {
                Animation = 126505536768184,
                HideWeapon = true,
                Looped = true,
                Stun = "Slowed"
            },
            Transform = {
                Cooldown = 5,
                Animation = 95977571599797,
                HideWeapon = true,
                Stun = "Slowed",
                StunAttribute = 1.25
            },
            Hypnotize = {
                Animation = 83122498060756,
                Looped = true,
                HideWeapon = true,
                Fix = true,
                Stun = "Slowed",
                StunAttribute = 1.25
            },
            Anteater = {
                Animation = 126729542613743,
                Looped = false,
                Stun = "Slowed",
                StunAttribute = 1
            },
            ["Dolphin Laugh"] = {
                Animation = 90429111193022,
                Looped = false,
                Stun = "Slowed",
                StunAttribute = 1
            },
            ["Tactical Roll"] = {
                Infinite = true,
                Animation = 95582164547526,
                Idle = 129959128025296,
                Looped = false,
                Stun = "Slowed",
                StunAttribute = 1,
                Keyframes = {}
            },
            Snowball = {
                Infinite = true,
                Animation = 93094222682042,
                Idle = 108144977825967,
                Looped = false,
                Stun = "Slowed",
                StunAttribute = 1,
                Keyframes = {}
            },
            ["Pull Ups"] = {
                Infinite = true,
                Animation = 75393073390365,
                Looped = true,
                Stun = "Freeze"
            },
            ["Come At Me"] = {
                Animation = 74414832949656,
                Looped = false,
                Stun = "Freeze"
            },
            ["Crush His Skull"] = {
                Animation = 78773506399466,
                Looped = false,
                Stun = "Slowed"
            },
            ["Tear To My Eye"] = {
                Animation = 134468557091532,
                Looped = false,
                Stun = "Slowed"
            },
            ["Iconic Salute"] = {
                Animation = 80518687127249,
                Looped = false,
                Stun = "Slowed",
                StunAttribute = 1
            },
            ["Happy Run"] = {
                Animation = 137202650654919,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1.25
            },
            ["I HATE THIS"] = {
                Animation = 112380819900693,
                Stun = "Freeze"
            },
            ["Closer Look"] = {
                Animation = 110165153895915,
                Stun = "Slowed"
            },
            ["Wait what?"] = {
                HideWeapon = true,
                Animation = 118344836569256,
                Stun = "Slowed"
            },
            Spider = {
                HideWeapon = true,
                Animation = 84352551694194,
                Idle = 116556793266735,
                Stun = "Slowed",
                StunAttribute = 1
            },
            ["Gun Safety"] = {
                HideWeapon = true,
                Animation = 129722512665420,
                Stun = "Freeze"
            },
            ["Our Hill"] = {
                HideWeapon = true,
                Animation = 73523771913372,
                Stun = "Freeze"
            },
            ["Cleaning The Dirt"] = {
                Animation = 115179620616154,
                Looped = true,
                Stun = "Freeze"
            },
            Greed = {
                Animation = 122887697782216,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1.6
            },
            Map = {
                Animation = 107071225742389,
                Stun = "Slowed"
            },
            Compass = {
                Animation = 80768814436661,
                Stun = "Freeze"
            },
            Gamer = {
                Animation = 135067453512312,
                Stun = "Slowed",
                Looped = true
            },
            ["Fancy Spin"] = {
                FixRotation = true,
                Animation = 80454258581844,
                Idle = 75040627398852,
                Stun = "Slowed"
            },
            ["Those Who Know"] = {
                FixRotation = true,
                Animation = 78259177692699,
                Idle = 120789866363939,
                Looped = false,
                Stun = "Freeze"
            },
            Sit = {
                FixRotation = true,
                Animation = 15090101157,
                Looped = false,
                Stun = "Freeze"
            },
            ["WHY?"] = {
                Fix = true,
                Animation = 15285521399,
                Looped = false,
                Stun = "Freeze"
            },
            ["Sit 2"] = {
                Animation = 15099893403,
                Looped = false,
                Stun = "Freeze"
            },
            T = {
                Animation = 15503004900,
                Looped = false,
                Stun = "Slowed"
            },
            ["Point Down"] = {
                Animation = 15446959450,
                Looped = false,
                Stun = "Freeze"
            },
            ["Head Spin"] = {
                Animation = 15090032390,
                Looped = false,
                Stun = "Freeze"
            },
            Hologram = {
                Animation = 15090734317,
                Looped = true,
                Stun = "Slowed"
            },
            Ramen = {
                HideWeapon = true,
                Infinite = true,
                IdleKeyframes = true,
                Idle = 15503362953,
                Animation = 15503201875,
                Looped = false,
                Stun = "Freeze"
            },
            ["Wallet Check"] = {
                HideWeapon = true,
                Animation = 16592787958,
                Stun = "Slowed"
            },
            ["Nerf This"] = {
                HideWeapon = true,
                Idle = 15502977193,
                Animation = 15502978256,
                Looped = false,
                Stun = "Slowed"
            },
            ["Party Blower"] = {
                IdleKeyframes = true,
                Infinite = true,
                Idle = 16599398107,
                Animation = 16599412902,
                Stun = "Slowed",
                StunAttribute = 1
            },
            ["Eye Pop"] = {
                HideWeapon = true,
                Fix = true,
                Animation = 17097409396,
                Stun = "Freeze"
            },
            Brooming = {
                HideWeapon = true,
                Infinite = true,
                Animation = 15297647499,
                Looped = true,
                Stun = "Slowed"
            },
            ["Kitty Cat"] = {
                HideWeapon = true,
                Infinite = true,
                Animation = 15099900787,
                Looped = true,
                Stun = "Slowed"
            },
            ["The Strongest Rocks"] = {
                HideWeapon = true,
                Infinite = true,
                Animation = 15438891684,
                Looped = false,
                Stun = "Freeze"
            },
            Party = {
                Animation = 15100081900,
                Looped = false,
                Stun = "Slowed"
            },
            Skull = {
                Animation = 15271569844,
                Looped = false,
                Stun = "Freeze"
            },
            Cross = {
                HideWeapon = true,
                Idle = 16524243757,
                Animation = 16524237104,
                Looped = false,
                Stun = "Freeze"
            },
            ["Cross 2"] = {
                HideWeapon = true,
                Idle = 18897553669,
                Animation = 18897551628,
                Looped = false,
                Stun = "Freeze"
            },
            Situp = {
                HideWeapon = true,
                Infinite = true,
                Idle = 15674164857,
                Animation = 15674077481,
                Looped = false,
                Stun = "Freeze",
                IdleSound = {
                    SoundId = "rbxassetid://15674129833",
                    Volume = 1,
                    Looped = true
                }
            },
            Superhero = {
                HideWeapon = true,
                Idle = 17109012516,
                Animation = 17109009771,
                Looped = false,
                Stun = "Freeze",
                IdleSound = {
                    SoundId = "rbxassetid://9114663740",
                    Volume = 0.25,
                    Looped = true
                }
            },
            Sleep = {
                HideWeapon = true,
                FixRotation = true,
                Idle = 17108973561,
                Animation = 17108971736,
                Looped = false,
                Stun = "Freeze",
                IdleSound = {
                    SoundId = "rbxassetid://9114663740",
                    Volume = 0.25,
                    Looped = true
                }
            },
            ["Stylish Flip"] = {
                HideWeapon = true,
                Idle = 17086601693,
                Animation = 17086569715,
                Looped = false,
                Stun = "Freeze"
            },
            ["Sincere Apology"] = {
                HideWeapon = true,
                Idle = 131394881582474,
                Animation = 118382652729061,
                Stun = "Freeze"
            },
            Pushup = {
                HideWeapon = true,
                Infinite = true,
                Idle = 15673865087,
                Animation = 15673860575,
                Looped = false,
                Stun = "Freeze",
                IdleSound = {
                    SoundId = "rbxassetid://15673857667",
                    Volume = 1,
                    Looped = true
                }
            },
            Gang = {
                Cooldown = 5,
                HideWeapon = true,
                Infinite = true,
                Idle = 112138009997034,
                Animation = 119293848229043,
                Looped = false,
                Stun = "Freeze"
            },
            ["Best Friends"] = {
                Cooldown = 5,
                HideWeapon = true,
                Infinite = true,
                Animation = 105494624349321,
                Looped = true,
                Stun = "Slowed"
            },
            ["First Rule"] = {
                HideWeapon = true,
                Infinite = true,
                Idle = 15503546989,
                IdleKeyframes = true,
                Animation = 15503532950,
                Looped = false,
                Stun = "Freeze"
            },
            Countdown = {
                Animation = 15284324734,
                Looped = false,
                Stun = "Slowed"
            },
            ["New Sheriff"] = {
                HideWeapon = true,
                Animation = 15310973900,
                Looped = false,
                Stun = "Freeze"
            },
            Fool = {
                HideWeapon = true,
                Animation = 15283197429,
                Looped = false,
                Stun = "Freeze"
            },
            Snake = {
                Animation = 15271677861,
                Looped = false,
                Stun = "Slowed",
                HideWeapon = true
            },
            ["Lean Back"] = {
                Fix = true,
                Animation = 17106924052,
                Stun = "Freeze"
            },
            ["Taco Time"] = {
                Looped = true,
                HideWeapon = true,
                Animation = 17107076756,
                Stun = "Freeze"
            },
            Card = {
                HideWeapon = true,
                Animation = 17120966975,
                Stun = "Freeze"
            },
            Plank = {
                Idle = 17107199838,
                HideWeapon = true,
                Animation = 17107197570,
                Stun = "Slowed",
                IdleSound = {
                    SoundId = "rbxassetid://17107178615",
                    Volume = 1,
                    Looped = true
                }
            },
            Cola = {
                HideWeapon = true,
                Animation = 17120842242,
                Stun = "Slowed"
            },
            Bread = {
                HideWeapon = true,
                Animation = 17121769642,
                Stun = "Slowed"
            },
            Flashlight = {
                HideWeapon = true,
                Idle = 17120870445,
                Animation = 17120866178,
                Stun = "Slowed"
            },
            Rainy = {
                Looped = true,
                HideWeapon = true,
                Animation = 17121695329,
                Stun = "Freeze"
            },
            Box = {
                HideWeapon = true,
                Idle = 17122254184,
                Animation = 17122214043,
                Stun = "Slowed"
            },
            ["Air Horn"] = {
                HideWeapon = true,
                Animation = 17292579443,
                Stun = "Slowed"
            },
            Owl = {
                HideWeapon = true,
                Animation = 17292549897,
                Stun = "Freeze"
            },
            ["Mic Drop"] = {
                HideWeapon = true,
                Animation = 17106365733,
                Stun = "Freeze"
            },
            ["Luv This Game"] = {
                HideWeapon = true,
                Animation = 17269134625,
                Stun = "Slowed"
            },
            Mango = {
                HideWeapon = true,
                Animation = 17269079177,
                Stun = "Slowed"
            },
            Action = {
                HideWeapon = true,
                Animation = 17268549637,
                Stun = "Slowed"
            },
            ["Sad Times"] = {
                HideWeapon = true,
                Animation = 17268991944,
                Idle = 17269023470,
                IdleKeyframes = true,
                Stun = "Slowed"
            },
            ["Me Reading The Book That"] = {
                Fix = true,
                HideWeapon = true,
                Looped = true,
                Animation = 17268619636,
                Stun = "Freeze"
            },
            UFO = {
                HideWeapon = true,
                Looped = true,
                Animation = 17268633540,
                Stun = "Slowed",
                StunAttribute = 1
            },
            ["Pizza Delivery"] = {
                HideWeapon = true,
                Looped = true,
                Animation = 17268742277,
                Stun = "Slowed",
                StunAttribute = 1
            },
            ["Angry Riff"] = {
                HideWeapon = true,
                Looped = true,
                Animation = 17268926242,
                Stun = "Slowed"
            },
            Flute = {
                HideWeapon = true,
                Looped = true,
                Animation = 17268859608,
                Stun = "Slowed"
            },
            ["Magic Carpet"] = {
                HideWeapon = true,
                Looped = true,
                Animation = 17268716692,
                Stun = "Slowed",
                StunAttribute = 1
            },
            Dribble = {
                HideWeapon = true,
                Looped = true,
                Infinite = true,
                Animation = 17268369862,
                Stun = "Slowed",
                StunAttribute = 1
            },
            ["Yummy Watermelon"] = {
                HideWeapon = true,
                Looped = true,
                Infinite = true,
                Animation = 17268468485,
                Stun = "Freeze"
            },
            ["Dry Lips"] = {
                Animation = 104081288316829,
                StunAttribute = 1.5,
                Stun = "Slowed"
            },
            Surrender = {
                HideWeapon = true,
                Animation = 17107015056,
                Idle = 17107016598,
                Stun = "Slowed",
                IdleSound = {
                    SoundId = "rbxassetid://17106985885",
                    Volume = 0.35,
                    Looped = true
                }
            },
            Watermelon = {
                HideWeapon = true,
                Animation = 17105983229,
                Looped = true,
                Stun = "Slowed"
            },
            ["WATERMELON "] = {
                Animation = 17137575195,
                Looped = true,
                Stun = "Slowed"
            },
            Log = {
                Infinite = true,
                Animation = 15090459593,
                Looped = true,
                Stun = "Slowed"
            },
            Rolling = {
                HideWeapon = true,
                Infinite = true,
                Animation = 15310866392,
                Looped = true,
                Stun = "Slowed"
            },
            Cook = {
                Infinite = true,
                Animation = 15283329867,
                Looped = true,
                Stun = "Slowed"
            },
            Coffee = {
                Infinite = true,
                Animation = 15487200157,
                Looped = true,
                Stun = "Slowed"
            },
            Scooter = {
                Infinite = true,
                Animation = 17292934579,
                Looped = true,
                Stun = "Slowed"
            },
            Skateboard = {
                Infinite = true,
                Animation = 15090273850,
                Looped = true,
                Stun = "Slowed"
            },
            Pls = {
                Infinite = true,
                Animation = 15092699174,
                Looped = true,
                Stun = "Slowed"
            },
            ["Square Up"] = {
                Fix = true,
                HideWeapon = true,
                Animation = 95561134536060,
                Stun = "Slowed"
            },
            ["Heartful Salute"] = {
                HideWeapon = true,
                Animation = 17097486020,
                Stun = "Freeze"
            },
            Juggler = {
                Animation = 119367166308066,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1
            },
            Thinker = {
                Animation = 15089930092,
                Looped = true,
                Stun = "Freeze"
            },
            ["Look!"] = {
                Infinite = true,
                Animation = 17086291067,
                Looped = true,
                Stun = "Freeze"
            },
            Munch = {
                Animation = 15018688063,
                Looped = false,
                Stun = "Slowed"
            },
            Salt = {
                HideWeapon = true,
                Animation = 17086225519,
                Looped = false,
                Stun = "Freeze"
            },
            Smile = {
                HideWeapon = true,
                Animation = 15310466614,
                Looped = false,
                Stun = "Slowed"
            },
            Score = {
                Animation = 14678167232,
                Looped = false,
                Stun = "Slowed"
            },
            Crowbar = {
                Animation = 14697228259,
                Looped = true,
                Stun = "Freeze"
            },
            Popcorn = {
                HideWeapon = true,
                Animation = 15018466007,
                Looped = true,
                Stun = "Slowed"
            },
            Mop = {
                HideWeapon = true,
                Animation = 14520410356,
                Looped = true,
                Stun = "Slowed"
            },
            Bouncy = {
                Fix = true,
                Animation = 14659143045,
                Looped = true,
                Stun = "Slowed"
            },
            Wiggle = {
                Animation = 14495337027,
                Looped = true,
                Stun = "Slowed"
            },
            ["Gleeful Jumping"] = {
                Animation = 136460538117500,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1.15
            },
            Crazy = {
                Animation = 14494902453,
                Looped = false,
                Stun = "Slowed"
            },
            ["Traditional Duel"] = {
                HideWeapon = true,
                FixRotation = true,
                Fix = true,
                Tag = "duelgun",
                Animation = 15502751480,
                Looped = false,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Dist = 16,
                    NoRotate = 10.3
                }
            },
            ["Clap Clap"] = {
                HideWeapon = true,
                Infinite = true,
                Tag = "ptycake",
                Animation = 16038562573,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Dist = 3.5
                }
            },
            ["Rock Paper Scissor"] = {
                Tag = "rps",
                Animation = 14519894954,
                Looped = false,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Dist = 7.2
                }
            },
            Steel = {
                Fix = true,
                HideWeapon = true,
                Tag = "steel",
                Animation = 15963602367,
                AnimationTwo = 15963617746,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Dist = 8,
                    NoRotate = 18.3
                }
            },
            ["Friendly Hug"] = {
                HideWeapon = true,
                Fix = true,
                Looped = true,
                Tag = "hug1",
                Animation = 17097627771,
                AnimationTwo = 17097651485,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    NoRotate = 0,
                    Freeze = false,
                    Attach = true,
                    RotateCheck = true
                }
            },
            ["Fresh Cut"] = {
                HideWeapon = true,
                Fix = true,
                Looped = true,
                Tag = "barber1",
                Animation = 17106466215,
                AnimationTwo = 17106475377,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    NoRotate = 0,
                    Freeze = false,
                    Attach = true,
                    RotateCheck = true
                }
            },
            ["Ping Pong"] = {
                HideWeapon = true,
                Fix = true,
                Looped = true,
                Tag = "pingpong1",
                Animation = 17108345170,
                AnimationTwo = 17108399691,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    NoRotate = 0,
                    Attach = true,
                    RotateCheck = true
                }
            },
            ["Duel Request"] = {
                HideWeapon = true,
                Fix = true,
                Looped = true,
                Tag = "duelreq",
                Animation = 17464923657,
                AnimationTwo = 17465871318,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    NoRotate = 0,
                    Freeze = false,
                    Attach = true,
                    CallOnAccept = true,
                    RotateCheck = true
                }
            },
            Swerve = {
                HideWeapon = true,
                Fix = true,
                Looped = true,
                Tag = "swerveee",
                Animation = 83001379083977,
                AnimationTwo = 17096829509,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    NoRotate = 0,
                    Freeze = false,
                    Attach = true,
                    Distance = 3,
                    RotateCheck = true
                }
            },
            ["Bizarre Duo"] = {
                HideWeapon = true,
                Fix = true,
                Looped = true,
                Tag = "bizarreduo1",
                Animation = 109864108341281,
                AnimationTwo = 1,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    NoRotate = 0,
                    Freeze = false,
                    NoLook = true,
                    Attach = true,
                    RotateCheck = true,
                    Dist = CFrame.new(3.75712967, 0, 0.85508728)
                }
            },
            Dance = {
                HideWeapon = true,
                Fix = true,
                Looped = true,
                Tag = "dance1",
                Animation = 17096821069,
                AnimationTwo = 17096829509,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    NoRotate = 0,
                    Freeze = false,
                    Attach = true,
                    RotateCheck = true
                }
            },
            Drag = {
                HideWeapon = true,
                Fix = true,
                Tag = "drag1",
                Animation = 17120635926,
                AnimationTwo = 17120643504,
                Infinite = true,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1.5,
                Dual = {
                    DoBoth = false,
                    NoRotate = 0,
                    CanRotate = 0,
                    Attach = true,
                    Dead = true,
                    RotateCheck = true
                }
            },
            Carry = {
                HideWeapon = true,
                Fix = true,
                Tag = "carry1",
                Animation = 17096486393,
                AnimationTwo = 17096487990,
                Infinite = true,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1.5,
                Dual = {
                    DoBoth = false,
                    NoRotate = 0,
                    CanRotate = 0,
                    Attach = true,
                    Dead = true,
                    RotateCheck = true
                },
                Keyframes = {}
            },
            ["Cart Ride"] = {
                HideWeapon = true,
                Tag = "cartride",
                Animation = 15685170827,
                AnimationTwo = 15685307415,
                Infinite = true,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    NoRotate = 0,
                    Freeze = false,
                    Attach = true,
                    RotateCheck = true
                }
            },
            ["Pretty Please"] = {
                Animation = 16584277208,
                Looped = true,
                Stun = "Slowed"
            },
            ["Face Grab"] = {
                Tag = "grabface",
                HideWeapon = true,
                Animation = 18897624255,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Dist = 1.85,
                    Attach = true,
                    NoRotate = (1 / 0),
                    RotateCheck = true
                },
                AnimationFixes = { 18897624255, 18897625847 }
            },
            Picnic = {
                Tag = "paint",
                HideWeapon = true,
                Fix = true,
                Animation = 140367976090553,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Attach = true,
                    Freeze = false,
                    NoRotate = (1 / 0),
                    RotateCheck = true,
                    Dist = CFrame.new(0, 0, -5)
                },
                AnimationFixes = { 18897684855, 18897682478, 18897686619 }
            },
            Masterpiece = {
                Tag = "masterpiece1",
                HideWeapon = true,
                Fix = true,
                Animation = 18897684855,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    NoLook = true,
                    Attach = true,
                    Freeze = false,
                    NoRotate = (1 / 0),
                    RotateCheck = true,
                    Dist = CFrame.new(4, 0, 0)
                },
                AnimationFixes = { 18897684855, 18897682478, 18897686619 }
            },
            ["Think!!!"] = {
                Tag = "thnk",
                Animation = 18897718868,
                Fix = true,
                Looped = false,
                Stun = "Freeze",
                Keyframes = {},
                Dual = {
                    DoBoth = false,
                    Dist = -0.01,
                    Attach = true,
                    NoRotate = 3.417
                },
                AnimationFixes = { 18897718868, 18897721681 }
            },
            ["Carry 2"] = {
                Tag = "backcarry",
                Animation = 18897896476,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1,
                Keyframes = {},
                Dual = {
                    DoBoth = false,
                    Dist = 3.179,
                    Attach = true,
                    CanRotate = true,
                    RotateCheck = true
                },
                AnimationFixes = { 18897896476, 18897899497, 18897893429, 18897885015 }
            },
            Piggyback = {
                Tag = "piggyback",
                Animation = 18897692607,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1,
                Keyframes = {},
                Dual = {
                    DoBoth = false,
                    Dist = -0.01,
                    Freeze = false,
                    Attach = true,
                    CanRotate = true,
                    RotateCheck = true
                },
                AnimationFixes = { 18897692607, 18897690248 }
            },
            Lalala = {
                Tag = "lalala",
                Animation = 18897655615,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Dist = 3.8,
                    Freeze = false,
                    Attach = true,
                    NoRotate = (1 / 0),
                    RotateCheck = true
                },
                AnimationFixes = { 18897652035, 18897657904 }
            },
            ["Moonlight Blade"] = {
                StunAttribute = 1.5,
                Animation = 128517914413709,
                Looped = false,
                Stun = "Slowed"
            },
            ["Respectful Bow"] = {
                Tag = "respbow",
                Animation = 16584194737,
                Looped = false,
                Stun = "Freeze",
                Keyframes = {},
                Dual = {
                    DoBoth = false,
                    Dist = 7,
                    NoRotate = 1.45
                }
            },
            ["Body Swap"] = {
                Looped = true,
                Tag = "bodyswap",
                Animation = 85371585232532,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Freeze = false,
                    RotateCheck = true,
                    Dist = 5,
                    NoRotate = 5
                }
            },
            Cheers = {
                HideWeapon = true,
                Tag = "chers",
                Animation = 15486180872,
                Looped = false,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Dist = 3.5,
                    NoRotate = 3.15
                }
            },
            ["Bizarre Handshake"] = {
                Tag = "bizzarehandshake",
                Animation = 15018853350,
                Looped = false,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Dist = 3.5,
                    NoRotate = 8.3
                }
            },
            Highfive = {
                Tag = "highfive",
                Animation = 15223422794,
                Looped = false,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Dist = 3.5,
                    NoRotate = 3
                }
            },
            ["Fist Bump"] = {
                HideWeapon = true,
                Tag = "fistbupm",
                Animation = 15290322193,
                Looped = false,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Dist = 4.8
                }
            },
            ["Dap Me Up"] = {
                Tag = "dap",
                Animation = 15007878015,
                Looped = false,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Dist = 3.5
                }
            },
            Bully = {
                Infinite = true,
                Animation = 14014580605,
                Looped = true,
                Stun = "Freeze"
            },
            Exercise = {
                Infinite = true,
                Animation = 15017946867,
                Looped = true,
                Stun = "Slowed"
            },
            Chrono = {
                Animation = 13935172019,
                Looped = true,
                Stun = "Freeze"
            },
            Moves = {
                Animation = 13874517117,
                Looped = true,
                Stun = "Freeze"
            },
            ["You Hear That?"] = {
                HideWeapon = true,
                Animation = 15018219692,
                Looped = false,
                Stun = "Freeze"
            },
            Boogie = {
                Animation = 15017959263,
                Looped = true,
                Stun = "Freeze"
            },
            Shuffle = {
                Animation = 13874572427,
                Looped = true,
                Stun = "Slowed"
            },
            ["Salt Shaker"] = {
                Infinite = true,
                Animation = 15453855128,
                Looped = true,
                Stun = "Freeze"
            },
            ["You Alright?"] = {
                HideWeapon = true,
                Animation = 14612894074,
                Looped = false,
                Stun = "Freeze"
            },
            Guilty = {
                Animation = 15092657164,
                Looped = false,
                Stun = "Freeze"
            },
            ["Table Flip"] = {
                Animation = 15438946008,
                Looped = false,
                Stun = "Freeze"
            },
            Ls = {
                Infinite = true,
                Animation = 15453677841,
                Looped = true,
                Stun = "Slowed"
            },
            ["And One"] = {
                HideWeapon = true,
                Animation = 14616272668,
                Fix = true,
                Looped = false,
                Stun = "Freeze"
            },
            Millionare = {
                HideWeapon = true,
                Animation = 14613239786,
                Looped = false,
                Stun = "Slowed"
            },
            RAHHH = {
                HideWeapon = true,
                Fix = true,
                Animation = 14403375793,
                Looped = false,
                Stun = "Freeze"
            },
            ["Pipe Down"] = {
                HideWeapon = true,
                Animation = 14406991505,
                Looped = false,
                Stun = "Freeze"
            },
            Weight = {
                HideWeapon = true,
                Animation = 15674270929,
                Looped = false,
                Stun = "Freeze"
            },
            ["Take My Money"] = {
                Animation = 16593648830,
                Looped = false,
                Stun = "Freeze"
            },
            Garbage = {
                Animation = 14498295360,
                Looped = false,
                Stun = "Freeze"
            },
            Silence = {
                Animation = 14498033288,
                Looped = false,
                Stun = "Slowed"
            },
            ["Fresh Fries"] = {
                HideWeapon = true,
                Animation = 14406679583,
                Looped = false,
                Stun = "Freeze"
            },
            Spread = {
                HideWeapon = true,
                Animation = 14056341330,
                Looped = false,
                Stun = "Slowed"
            },
            ["Keyboard Warrior"] = {
                Animation = 14357783332,
                Looped = true,
                Stun = "Slowed"
            },
            Rage = {
                Animation = 15290188901,
                Looped = false,
                Stun = "Slowed"
            },
            Chair = {
                Animation = 14056032417,
                Looped = false,
                Stun = "Freeze"
            },
            RIP = {
                HideWeapon = true,
                Fix = true,
                Animation = 14399170033,
                Looped = false,
                Stun = "Freeze"
            },
            ["RK Coin Trick"] = {
                HideWeapon = true,
                Animation = 14055990256,
                Looped = false,
                Stun = "Slowed"
            },
            Think = {
                Infinite = true,
                Animation = 13801090462,
                Looped = true,
                Stun = "Freeze"
            },
            ["No Limit"] = {
                Animation = 13777338337,
                Looped = true,
                Stun = "Slowed"
            },
            Soul = {
                Animation = 13777407704,
                Looped = true,
                Stun = "Slowed"
            },
            Chill = {
                Animation = 13736115009,
                Looped = true,
                Stun = "Freeze"
            },
            Penguin = {
                Animation = 13735821189,
                Looped = true,
                Stun = "Slowed"
            },
            Laugh = {
                Animation = 8887084105,
                Stun = "Slowed"
            },
            Sturdy = {
                Animation = 13720956493,
                Looped = true,
                Stun = "Slowed"
            },
            Sleek = {
                Infinite = true,
                Animation = 129164425146782,
                Looped = true,
                Stun = "Slowed"
            },
            ["Backflip Burpee"] = {
                Animation = 71807960635362,
                Looped = true,
                Stun = "Slowed"
            },
            Stepper = {
                Infinite = true,
                Animation = 97890323260663,
                Looped = true,
                Stun = "Slowed"
            },
            ["Internet Angel"] = {
                Infinite = true,
                Animation = 95846384467857,
                Looped = true,
                Stun = "Slowed"
            },
            ["True Love"] = {
                Infinite = true,
                Animation = 76028780100288,
                Looped = true,
                Stun = "Slowed"
            },
            ["Unmatched Flow"] = {
                Infinite = true,
                Animation = 108400543598907,
                Looped = true,
                Stun = "Slowed"
            },
            [":3"] = {
                Infinite = true,
                Animation = 75129111723915,
                Looped = true,
                Stun = "Slowed"
            },
            Kawaii = {
                Infinite = true,
                Animation = 84955596359069,
                Looped = true,
                Stun = "Slowed"
            },
            ["Happy Hour"] = {
                Infinite = true,
                Animation = 134748346257293,
                Idle = 119965736870157,
                Looped = true,
                Stun = "Slowed"
            },
            ["Smooth Moves"] = {
                Infinite = true,
                Animation = 113810252754559,
                Looped = true,
                Stun = "Slowed"
            },
            ["Jolly Jumps"] = {
                Infinite = true,
                Animation = 100696757841526,
                Looped = true,
                Stun = "Slowed"
            },
            Specialist = {
                Infinite = true,
                Animation = 90012230573313,
                Looped = true,
                Stun = "Slowed"
            },
            Mesmerizer = {
                Infinite = true,
                Animation = 91526812005666,
                Looped = true,
                Stun = "Slowed"
            },
            ["Happy Time"] = {
                Infinite = true,
                Animation = 102484010197347,
                Looped = true,
                Stun = "Slowed"
            },
            Tweaker = {
                Infinite = true,
                Animation = 132607058366525,
                Looped = true,
                Stun = "Slowed"
            },
            ["Ding Ding"] = {
                Infinite = true,
                Animation = 89336760165611,
                Looped = true,
                Stun = "Slowed"
            },
            Down = {
                Infinite = true,
                Animation = 115011464525848,
                Looped = true,
                Stun = "Slowed"
            },
            Goodbye = {
                Infinite = true,
                Animation = 80024118486867,
                Looped = true,
                Stun = "Slowed"
            },
            Boppin = {
                Infinite = true,
                Animation = 13796404333,
                Looped = true,
                Stun = "Slowed"
            },
            Untouchable = {
                Animation = 15020965094,
                Looped = false,
                Stun = "Freeze"
            },
            Sweat = {
                HideWeapon = true,
                Animation = 15488553333,
                Looped = false,
                Stun = "Freeze"
            },
            Cry = {
                HideWeapon = true,
                Animation = 13874287198,
                Looped = true,
                Stun = "Freeze"
            },
            ["We Ball"] = {
                HideWeapon = true,
                Animation = 13874117043,
                Looped = false,
                Stun = "Freeze"
            },
            ["Bring It"] = {
                Animation = 13801083337,
                Looped = false,
                Stun = "Freeze"
            },
            Applause = {
                Infinite = true,
                Animation = 14056379526,
                Looped = true,
                Stun = "Slowed"
            },
            Heh = {
                Animation = 13773978314,
                Looped = false,
                Stun = "Freeze"
            },
            Facepalm = {
                Animation = 14056367009,
                Looped = false,
                Stun = "Slowed"
            },
            Crack = {
                HideWeapon = true,
                Animation = 14056370647,
                Looped = false,
                Stun = "Slowed"
            },
            ["Fancy Reading"] = {
                HideWeapon = true,
                Animation = 16583901798,
                Idle = 16583918087,
                Looped = false,
                Stun = "Slowed"
            },
            ["Rocket Ride"] = {
                HideWeapon = true,
                Animation = 16584466961,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 1
            },
            Read = {
                Animation = 13735596559,
                Looped = false,
                Stun = "Freeze"
            },
            ["4K"] = {
                Animation = 13735352472,
                Looped = false,
                Stun = "Freeze"
            },
            ["Hold On"] = {
                Animation = 16522919821,
                Stun = "Freeze"
            },
            ["On That Day"] = {
                HideWeapon = true,
                Animation = 84515101199811,
                Looped = false,
                Stun = "Freeze"
            },
            ["Selfie In Style"] = {
                Fix = true,
                Animation = 15091452031,
                Looped = false,
                Stun = "Freeze"
            },
            Selfie = {
                Animation = 13727204855,
                Looped = false,
                Stun = "Freeze"
            },
            Fork = {
                Stun = "Slowed",
                Looped = true,
                Animation = 13727117367
            },
            OK = {
                Animation = 0
            },
            Sheathe = {
                Cooldown = 7.5,
                Animation = 0
            },
            L = {
                Animation = 18231574269,
                Looped = true,
                Stun = "Slowed"
            },
            Umbrella = {
                HideWeapon = true,
                Animation = 14056388573,
                Looped = false,
                Stun = "Slowed"
            },
            Relax = {
                Animation = 13736196609,
                Stun = "Freeze"
            },
            Sleepy = {
                Looped = false,
                Animation = 14348083862,
                Stun = "Freeze"
            },
            Steps = {
                Infinite = true,
                Looped = true,
                Animation = 14351868272,
                Stun = "Slowed"
            },
            Saunter = {
                HideWeapon = true,
                Infinite = true,
                Looped = true,
                Animation = 17086054994,
                Stun = "Slowed",
                StunAttribute = 1.5
            },
            ["Silly Walk"] = {
                Infinite = true,
                Looped = true,
                Animation = 16585974532,
                Stun = "Slowed",
                StunAttribute = 2
            },
            Skewed = {
                Infinite = true,
                Looped = true,
                Animation = 14405440932,
                Stun = "Slowed"
            },
            Groceries = {
                Infinite = true,
                Looped = true,
                Animation = 15237948811,
                Stun = "Slowed"
            },
            ["Happy Steps"] = {
                Infinite = true,
                Looped = true,
                Animation = 16021093085,
                Stun = "Slowed",
                StunAttribute = 1.75
            },
            Soda = {
                Infinite = true,
                Looped = true,
                Animation = 14352383313,
                Stun = "Slowed"
            },
            ["Anything To Look Cool"] = {
                Animation = 82694531595019,
                Stun = "Freeze",
                Keyframes = {}
            },
            ["K.O"] = {
                Animation = 113991685821848,
                Stun = "Freeze",
                Keyframes = {}
            },
            Train = {
                Animation = 87360104656237,
                Stun = "Freeze",
                Keyframes = {}
            },
            Behold = {
                Animation = 119727504197041,
                Idle = 121985820220625,
                Stun = "Freeze",
                Keyframes = {}
            },
            Bow = {
                Animation = 13773998974,
                Stun = "Freeze"
            },
            Kneel = {
                Animation = 13721154327,
                Stun = "Freeze"
            },
            Confused = {
                Animation = 13735938143,
                Stun = "Freeze",
                Looped = false
            },
            Crush = {
                Animation = 13716964686,
                Looped = false,
                Stun = "Freeze"
            },
            ["Great Sun"] = {
                Animation = 136339287971184,
                Idle = 88169856864853,
                Looped = false,
                Stun = "Freeze"
            },
            Jersey = {
                Looped = true,
                Animation = 122201836324869,
                Stun = "Slowed",
                StunAttribute = 3,
                HideWeapon = true
            },
            Tbot = {
                Looped = true,
                Animation = 140261722754960,
                Stun = "Slowed",
                StunAttribute = 2,
                HideWeapon = true
            },
            ["Pie time"] = {
                Animation = 132006804168468,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Kiwi Flip"] = {
                Animation = 128694616116434,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            Otsukare = {
                Animation = 125116345433978,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Just A Loser"] = {
                Animation = 72440607155292,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Demacom = {
                Animation = 84871434999477,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["67"] = {
                Animation = 70762141169866,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["The Default"] = {
                Animation = 109881874239659,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Boogie up"] = {
                Animation = 110445714578917,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed",
                StunAttribute = 3
            },
            Mysterious = {
                Animation = 139753654740231,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed",
                StunAttribute = 3
            },
            ["Polka dance"] = {
                Animation = 72097526435820,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed",
                StunAttribute = 3
            },
            Jenny = {
                Animation = 115877022321474,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Nekorei dance"] = {
                Animation = 93123946488819,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Cutesy dance"] = {
                Animation = 73174657281936,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Skeleton dance"] = {
                Animation = 87710766362276,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            }
        },
        special = {
            ["Sleigh Ride"] = {
                Animation = 116246873411249,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed",
                Multi = {
                    Range = 110
                }
            },
            ["Nut Cracker"] = {
                Animation = 138374908560419,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Dance of Night"] = {
                Animation = 129648288454985,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Jay Walking"] = {
                Animation = 85345480406801,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            Doom = {
                Animation = 94841075205052,
                Idle = 114807192089839,
                IdleLooped = true,
                IdleEase = 0.1,
                Looped = false,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Praise the Lord"] = {
                Animation = 89096697519150,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Wobbly Hero"] = {
                Animation = 134112558418963,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Prince of Roblox"] = {
                Animation = 87377680406106,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Aura Monster"] = {
                Animation = 135223134384699,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            RAHHHH = {
                Animation = 137655181402985,
                Looped = false,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Release the Ghouls"] = {
                Animation = 124213753551836,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Hei Party"] = {
                Animation = 82776956030104,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            Headlock = {
                Animation = 83717256285799,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["In My Head"] = {
                Animation = 119296879534565,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Jubi Slide"] = {
                Animation = 96973821413894,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Sturdy Dance"] = {
                Animation = 78003691959582,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Smile Dance"] = {
                Animation = 91031118741215,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["Rat Dance"] = {
                Animation = 93798891868225,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            ["I am L"] = {
                Animation = 81529876579804,
                Idle = 125758472898282,
                IdleLooped = true,
                Looped = false,
                HideWeapon = true,
                Stun = "Slowed"
            },
            Snowmei = {
                Animation = 0,
                Looped = false,
                HideWeapon = true,
                Stun = "Slowed"
            },
            Gingerbread = {
                Animation = 86045983379695,
                Looped = false,
                HideWeapon = true,
                Stun = "Slowed",
                CanWalk = true
            },
            ["Immortal Weapon"] = {
                Animation = 84562417816497,
                Looped = false,
                Limited = true,
                Preview = 99461872177041,
                AuraEffect = true,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true
            },
            ["King of Curses"] = {
                Animation = 122324275546649,
                Looped = false,
                Limited = true,
                Preview = 97065440747453,
                AuraEffect = true,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true
            },
            ["Frame Shatter"] = {
                Animation = 87740299127931,
                VictimAnimation = 137824304281659,
                CameraAnimation = 126295529528425,
                Looped = false,
                Ease = 0,
                Limited = true,
                Preview = 72732646157299,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            Pico = {
                HideWeapon = true,
                Tag = "fnfblammed",
                Animation = 89086711725068,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Freeze = false
                }
            },
            ["Philly Nice"] = {
                HideWeapon = true,
                Tag = "fnfblammed",
                Animation = 89086711725068,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Freeze = false
                }
            },
            ["Gang Fight"] = {
                Animation = 119755692278921,
                MainAnimation = 76906284826219,
                FriendOneAnimation = 79094209641978,
                FriendTwoAnimation = 72400302751012,
                Looped = true,
                Ease = 0,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Demon King"] = {
                Animation = 104148487735403,
                CameraAnimation = 106395142029223,
                Looped = false,
                Limited = true,
                AuraEffect = true,
                Preview = 135684914079277,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true
            },
            ["Super Emeralds"] = {
                Animation = 132765117991771,
                CameraAnimation = 135111153564781,
                Looped = false,
                Limited = true,
                AuraEffect = true,
                Preview = 86679531331460,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true
            },
            ["Over Heaven"] = {
                Animation = 125313364273402,
                Looped = false,
                Limited = true,
                AuraEffect = true,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true
            },
            ["Stone Slayer"] = {
                Animation = 75268200346625,
                Stun = "Freeze",
                KillEmote = true,
                Limited = true,
                HideWeapon = true,
                Cooldown = 11
            },
            ["Demon Soul"] = {
                Animation = 70763061281627,
                Looped = false,
                Limited = true,
                AuraEffect = true,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true
            },
            ["Legendary Rage"] = {
                Animation = 71981732471365,
                CameraAnimation = 125611138121307,
                Looped = false,
                Limited = true,
                AuraEffect = true,
                Preview = 76345738491725,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true
            },
            Discipline = {
                Animation = 109058295774964,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true
            },
            Paw = {
                Animation = 129382978553796,
                CameraAnimation = 109868705538947,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            ["Chika dance"] = {
                Animation = 130025051176905,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Jumpstyle = {
                Animation = 71134656113164,
                Looped = true,
                Stun = "Slowed",
                StunAttribute = 3,
                HideWeapon = true
            },
            ["KJ Walk"] = {
                Animation = 92537491135043,
                Looped = true,
                Stun = "Freeze",
                HideWeapon = true
            },
            Headbutt = {
                Animation = 89918558235666,
                VictimAnimation = 78714855766821,
                Looped = false,
                Ease = 0,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            ["Folk Band"] = {
                HideWeapon = true,
                Animation = 131512449351432,
                Looped = true,
                Stun = "Slowed",
                Multi = {
                    Range = 30,
                    Roles = { {
                            Name = "Concertina",
                            Animation = 131512449351432,
                            Music = { "rbxassetid://132354881276036", "rbxassetid://131989956443645" }
                        }, {
                            Name = "Banjo",
                            Animation = 92562795582030,
                            Music = { "rbxassetid://77659351863389", "rbxassetid://115799470765817" }
                        }, {
                            Name = "Flute",
                            Animation = 116499811875649,
                            Music = { "rbxassetid://98534787482282", "rbxassetid://136257198824843" }
                        }, {
                            Name = "Drums",
                            Animation = 106982216195503,
                            Music = { "rbxassetid://79872608820524", "rbxassetid://75926844336021" }
                        } }
                }
            },
            ["Absolute cinema"] = {
                Animation = 126284382237574,
                Looped = false,
                Ease = 0,
                Stun = "Freeze",
                NoRotate = true,
                HideWeapon = true
            },
            ["Mirage Clone"] = {
                Animation = 137071393625012,
                VictimAnimation = 79052559735620,
                DecoyAnimation = 111106912059276,
                CameraAnimation = 107094220773983,
                Looped = false,
                Ease = 0,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            ["Jujutsu Walk"] = {
                Animation = 74063579300430,
                Idle = 135796074930122,
                WalkAnimation = 100655233810199,
                Looped = false,
                Stun = "Slowed",
                StunAttribute = 2,
                HideWeapon = true
            },
            ["Power Surge"] = {
                Animation = 93918455870304,
                CameraAnimation = 112661989862180,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            ["Sword Clash"] = {
                Animation = 129009132726275,
                AnimationTwo = 102784712867179,
                AcceptedAnimation = 100016449493566,
                Looped = true,
                Stun = "Freeze",
                HideWeapon = true,
                Infinite = true,
                Tag = "SwordClashPair",
                Dual = {
                    DoBoth = false,
                    AllowDead = false,
                    IntroToLoop = true,
                    NoRotate = (1 / 0)
                }
            },
            ["Knight hood"] = {
                Animation = 124844965997897,
                AnimationTwo = 123701523247892,
                AcceptedAnimation = 134731885185900,
                Looped = true,
                Stun = "Freeze",
                HideWeapon = true,
                Infinite = true,
                Tag = "KnightHoodPair",
                Dual = {
                    DoBoth = false,
                    AllowDead = false,
                    IntroToLoop = true,
                    NoRotate = (1 / 0)
                }
            },
            ["King Kong"] = {
                Animation = 109129653590092,
                VictimAnimation = 131638912776492,
                CameraAnimation = 89916106049702,
                Looped = false,
                Ease = 0,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            Master = {
                Animation = 132577092037960,
                AnimationTwo = 91067475098157,
                AcceptedAnimation = 74660142412227,
                Looped = true,
                Stun = "Freeze",
                HideWeapon = true,
                Infinite = true,
                Tag = "MasterPair",
                Dual = {
                    DoBoth = false,
                    AllowDead = false,
                    IntroToLoop = true,
                    NoRotate = (1 / 0)
                }
            },
            ["Sky High Kick"] = {
                Animation = 110543157269679,
                VictimAnimation = 87707022370230,
                CameraAnimation = 129776919721591,
                Looped = false,
                Ease = 0,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            Pillow = {
                HideWeapon = true,
                Tag = "fnfblammed",
                Animation = 89086711725068,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Freeze = false
                }
            },
            Low = {
                HideWeapon = true,
                Tag = "fnfblammed",
                Animation = 89086711725068,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Freeze = false
                }
            },
            ["Blammed GF"] = {
                HideWeapon = true,
                Animation = 88367884740694,
                Looped = true,
                Stun = "Freeze"
            },
            BigSlash = {
                Animation = 120001337057214,
                Stun = "Freeze"
            },
            ["slice combo"] = {
                Animation = 95171537920426,
                HideWeapon = true,
                CanRotate = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["My Brother"] = {
                Preview = 139398292577347,
                Cooldown = 10,
                MeleeEffects = true,
                Limited = true,
                Idle = 118178916008905,
                HideWeapon = true,
                Animation = 123464270068243,
                Stun = "Freeze"
            },
            ["The Strongest"] = {
                Idle = 122796282584425,
                Preview = 122083813038650,
                Animation = 86505219150915,
                HideWeapon = true,
                Stun = "Freeze",
                Limited = true,
                MeleeEffects = true
            },
            ["The Fallen"] = {
                MeleeEffects = true,
                Idle = 120130979195929,
                Animation = 133818134745501,
                Preview = 117269959657192,
                HideWeapon = true,
                Stun = "Freeze",
                Limited = true
            },
            Nightchild = {
                Animation = 73949048256257,
                HideWeapon = true,
                Stun = "Slowed",
                StunAttribute = 1.5,
                Looped = true,
                Infinite = true,
                DontDisconnectMarkers = true
            },
            ["Eternal Seal"] = {
                Preview = 88190176825744,
                Animation = 100255267749203,
                HideWeapon = true,
                Limited = true,
                Stun = "Freeze",
                KillEmote = true
            },
            ["Final Stand"] = {
                Cooldown = 20,
                Limited = true,
                AuraEffect = true,
                Preview = 109527502104358,
                Animation = 113876851900426,
                Stun = "Freeze"
            },
            Emerge = {
                Preview = 116657827922671,
                Animation = 76857454472003,
                HideWeapon = true,
                Stun = "Freeze",
                Cooldown = 10,
                KillEmote = true,
                Limited = true
            },
            ["Inner Rage"] = {
                Cooldown = 10,
                CanRotate = true,
                AuraEffect = true,
                Animation = 96993907314948,
                Preview = 104557346054564,
                Idle = 127234845846317,
                Limited = true,
                HideWeapon = true,
                CanColor = true,
                Stun = "Freeze"
            },
            ["Shadow Eruption"] = {
                CanRotate = true,
                AuraEffect = true,
                Preview = 104041899061636,
                Animation = 121032789756540,
                Limited = true,
                Cooldown = 20,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Divine Form"] = {
                AuraEffect = true,
                Limited = true,
                NoHeadLerp = true,
                Preview = 110962684776643,
                Cooldown = 20,
                HideWeapon = true,
                Animation = 116187503451999,
                Stun = "Freeze"
            },
            ["Final Spark"] = {
                Animation = 129361308786827,
                Preview = 123088732998622,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true,
                Limited = true
            },
            ["Wombo Combo"] = {
                Animation = 89772127095146,
                HideWeapon = true,
                Stun = "Freeze",
                KillEmote = true,
                Limited = true
            },
            ["Pocket Dimension"] = {
                Animation = 103086076309134,
                HideWeapon = true,
                Preview = 126033249793452,
                Stun = "Freeze",
                KillEmote = true,
                Limited = true
            },
            Lifeform = {
                Animation = 71308731679724,
                Stun = "Freeze",
                Limited = true,
                AuraEffect = true,
                Preview = 76084431152851
            },
            Speedster = {
                AuraEffect = true,
                Limited = true,
                Preview = 82535683894728,
                Cooldown = 20,
                HideWeapon = true,
                Animation = 116013799321855,
                Stun = "Freeze"
            },
            ["Lifetime Barrage"] = {
                Animation = 94105258532295,
                Stun = "Freeze",
                KillEmote = true,
                Limited = true,
                Cooldown = 8,
                Preview = 97332443582360
            },
            ["Nuclear Impact"] = {
                Animation = 81764031798103,
                DelayTime = 40,
                Stun = "Freeze",
                KillEmote = true,
                Limited = true,
                AuraEffect = true,
                MeleeEffects = true,
                Preview = 80527003220550,
                Cooldown = 11
            },
            ["Final Bomb"] = {
                Animation = 86437995118613,
                Stun = "Freeze",
                KillEmote = true,
                Limited = true,
                Cooldown = 11,
                Preview = 132667596929569
            },
            ["Last Will"] = {
                Animation = 113450724032380,
                HideWeapon = true,
                Preview = 100033514259680,
                Stun = "Freeze",
                KillEmote = true,
                Limited = true
            },
            ["True Aura"] = {
                Limited = true,
                Preview = 72889503319833,
                Cooldown = 20,
                Idle = 104862750267967,
                HideWeapon = true,
                Animation = 103668868712897,
                Stun = "Freeze"
            },
            ["Beast Form"] = {
                Preview = 72385565295818,
                Cooldown = 15,
                Animation = 129750616972225,
                Stun = "Freeze",
                Limited = true,
                AuraEffect = true,
                extraoptions = {
                    Tail = {
                        defaultenabled = true
                    }
                }
            },
            ["Lightning Blitz"] = {
                Animation = 101532381158436,
                HideWeapon = true,
                Preview = 97599293604082,
                Stun = "Freeze",
                KillEmote = true,
                Limited = true
            },
            ["Boundless Rage"] = {
                AuraEffect = true,
                Limited = true,
                Cooldown = 20,
                Preview = 80531366520745,
                Animation = 107649573628906,
                Stun = "Freeze"
            },
            ["The Hunt"] = {
                Animation = 16719053698,
                HideWeapon = true,
                Stun = "Freeze",
                Ease = 0,
                CantCancel = true,
                Key = true,
                NoRotate = true,
                Keyframes = {}
            },
            ["Monster Mash Potion"] = {
                HideWeapon = true,
                Looped = true,
                Animation = 35654637,
                Stun = "Slowed"
            },
            ["Mike Walk"] = {
                Animation = 103529875006652,
                Idle = 100277041199531,
                IdleLooped = true,
                IdleEase = 0.1,
                IdleSoundFadeIn = 1,
                Looped = false,
                Ease = 0.1,
                HideWeapon = true,
                Stun = "Freeze",
                IdleSound = {
                    SoundId = "rbxassetid://84795780629855",
                    Volume = 1,
                    Looped = true
                }
            },
            ["Master Of All"] = {
                Animation = 93867582329446,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            Cauldron = {
                Animation = 79538016030016,
                Idle = 86817912352723,
                IdleLooped = true,
                IdleEase = 0.05,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Puppeteer = {
                AuraEffect = true,
                Animation = 140409327160261,
                Idle = 93567750175564,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Bones = {
                Animation = 0,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Fancy = {
                Animation = 81906086985094,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Candy Bowl"] = {
                Animation = 76122647507041,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Ego = {
                Animation = 0,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Wazaaapp = {
                Animation = 129838948969365,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true
            },
            Deltoids = {
                Animation = 122454605975506,
                Idle = 92869214169590,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Headless head"] = {
                Animation = 80816724464994,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Legless leg"] = {
                Animation = 127738540348674,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Flying Broom"] = {
                Animation = 78909551958410,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed",
                CanWalk = true
            },
            Pillow = {
                HideWeapon = true,
                Tag = "fnfblammed",
                Animation = 89086711725068,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Freeze = false
                }
            },
            Low = {
                HideWeapon = true,
                Tag = "fnfblammed",
                Animation = 89086711725068,
                Looped = true,
                Stun = "Freeze",
                Dual = {
                    DoBoth = false,
                    Freeze = false
                }
            },
            Suits = {
                Animation = 74681673715198,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Down The Hill"] = {
                Animation = 100459024647291,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed",
                CanWalk = true
            },
            ["Metro Swing"] = {
                Animation = 134004002885961,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed"
            },
            Jackpot = {
                Animation = 74650565166855,
                FriendAnimation = 82130069088342,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            BeatBox = {
                Animation = 74256903296530,
                GemAnimation = 75510437017795,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Sisyphus = {
                Animation = 76086606688128,
                WalkAnimation = 84982482448452,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed",
                StunAttribute = 2
            },
            ["Lets Larp"] = {
                Animation = 130934682369015,
                Idle = 100672462739237,
                IdleLooped = true,
                IdleEase = 0.05,
                Looped = false,
                Ease = 0,
                HideWeapon = true,
                Stun = "Freeze"
            },
            Photographer = {
                Animation = 94025448952126,
                SwitchAnimation = 114608837451938,
                StandAnimation = 77277141020547,
                Looped = true,
                Ease = 0,
                HideWeapon = true,
                Stun = "Slowed",
                StunAttribute = 1.3
            },
            Scales = {
                Animation = 114313087795748,
                VictimAnimation = 89416035080589,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                KillEmote = true
            },
            Pressure = {
                Animation = 136034068847720,
                CutsceneAnimation = 140349692975109,
                FriendOneAnimation = 121567428127113,
                FriendTwoAnimation = 113888479936095,
                FriendThreeAnimation = 120566661623713,
                FriendFourAnimation = 87003271587953,
                CameraAnimation = 78841508653890,
                Looped = true,
                Ease = 0,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true
            },
            ["Shadow box"] = {
                Animation = 122770541695138,
                PointUpAnimation = 140707450778810,
                PointDownAnimation = 90038626407184,
                PointLeftAnimation = 92833033109011,
                PointRightAnimation = 83348006502477,
                LookUpAnimation = 102561541149032,
                LookDownAnimation = 117964608116755,
                LookLeftAnimation = 113497264155507,
                LookRightAnimation = 120686352297992,
                Looped = true,
                Ease = 0,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true,
                Infinite = true,
                Tag = "ShadowBox",
                Dual = {
                    Freeze = false,
                    DoBoth = false,
                    AllowDead = false,
                    NoRotate = (1 / 0),
                    Dist = 8
                }
            },
            Broccoli = {
                Animation = 132521031647759,
                Looped = false,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["Hotdog Stand"] = {
                Animation = 127491311986354,
                AnimationTwo = 122439220841093,
                IdleTwo = 87082258085666,
                CarryAnimation = 87082258085666,
                EatAnimation = 135583970979327,
                Idle1Animation = 77904453684035,
                Give1Animation = 83209245088977,
                Idle2Animation = 72482156179197,
                Give2Animation = 112296387350139,
                Idle3Animation = 100789845448389,
                Give3Animation = 109437123513059,
                Idle4Animation = 85593956684917,
                Give4Animation = 71720939570173,
                Idle5Animation = 119246778972187,
                Give5Animation = 110651121680984,
                Idle6Animation = 117600678433586,
                Give6Animation = 72814779665955,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze",
                Tag = "HotdogStand",
                Dual = {
                    Freeze = true,
                    DoBoth = false,
                    AllowDead = false,
                    IntroToLoop = true,
                    NoLook = true,
                    NoRotate = 2.3
                }
            },
            ["Flames Of Atar"] = {
                Animation = 113953144229428,
                CameraAnimation = 126936033216517,
                Looped = false,
                Limited = true,
                AuraEffect = true,
                HideWeapon = true,
                Stun = "Freeze",
                NoRotate = true
            },
            Alone = {
                Animation = 85378832344461,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed",
                StunAttribute = 3
            },
            ["Amazing Four"] = {
                Animation = 136132223249840,
                GhostAnimation = 103792953089149,
                FireAnimation = 115612514134428,
                RockAnimation = 115588033032808,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            },
            ["The Fastest"] = {
                Animation = 127846052734832,
                Looped = true,
                HideWeapon = true,
                Stun = "Slowed",
                StunAttribute = 3
            },
            ["Let Us Groove"] = {
                Animation = 133713541804504,
                FriendAnimation = 126612074630921,
                Looped = true,
                HideWeapon = true,
                Stun = "Freeze"
            }
        },
        names = {
            [":D"] = "_D",
            ["WATERMELON "] = "WATERMELON",
            [":3"] = "_3"
        }
    };
end;