-- ModuleScript: FrameEvents
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Vegetable/FrameEvents

-- Decompiled with Potassium's decompiler.

local Part_Icles = script.Parent:WaitForChild("Misc"):WaitForChild("Part_Icles");
local v1 = {
    length_frames = 725,
    frame_events = {},
    preload_assets = {},
    camera_part_keyframes = { {
            object = "camera_rig",
            part = "CamPart"
        } },
    property_keyframes = {
        {
            name = "4.FieldOfView",
            property = "FieldOfView",
            value_type = "number",
            target = {
                root = "camera"
            },
            values = {
                [0] = 70,
                [33] = 30,
                [57] = 35,
                [69] = 29,
                [73] = 22.714285714285715,
                [79] = 17.076923076923077,
                [86] = 14.923076923076923,
                [92] = 14.923076923076923,
                [147] = 13,
                [148] = 65,
                [160] = 74,
                [174] = 19,
                [186] = 21.666666666666664,
                [192] = 22.266666666666666,
                [198] = 21.4,
                [201] = 20.6,
                [207] = 19.65,
                [213] = 20,
                [237] = 24,
                [310] = 24,
                [316] = 25.6,
                [322] = 30.4,
                [325] = 33.599999999999994,
                [331] = 38.107317073170734,
                [334] = 38.46829268292683,
                [340] = 40.394177812745866,
                [365] = 53.43509047993706,
                [371] = 52.93333333333334,
                [413] = 24,
                [414] = 5,
                [493] = 90,
                [495] = 90,
                [496] = 7,
                [525] = 30,
                [531] = 56.666666666666664,
                [533] = 65.55555555555556,
                [539] = 100,
                [543] = 100,
                [546] = 99.42602040816327,
                [552] = 96.55612244897961,
                [555] = 94.26020408163266,
                [561] = 85.9375,
                [567] = 77.0408163265306,
                [592] = 65
            },
            eases = {
                [92] = {
                    Type = "Sine",
                    Direction = "Out"
                },
                [148] = {
                    Type = "Circ",
                    Direction = "Out"
                },
                [567] = {
                    Type = "Sine",
                    Direction = "Out"
                }
            }
        },
        {
            name = "5.Transparency",
            property = "Transparency",
            value_type = "number",
            target = {
                root = "workspace",
                path = { "Baseplate" }
            },
            values = {
                [0] = 0,
                [73] = 0,
                [77] = 1,
                [348] = 1,
                [349] = 0
            }
        },
        {
            name = "6.Transparency",
            property = "Transparency",
            value_type = "number",
            target = {
                root = "workspace",
                path = { "Baseplate", "Texture" }
            },
            values = {
                [0] = 0.800000011920929,
                [72] = 0.800000011920929,
                [73] = 0.800000011920929,
                [77] = 1,
                [348] = 1,
                [349] = 0.7999999999999999
            }
        },
        {
            name = "7.Color3",
            property = "Color3",
            value_type = "Color3",
            target = {
                root = "vfx",
                path = { "backgroundloop", "Base" }
            },
            values = {
                [0] = Color3.new(0.8901961445808411, 0.37254902720451355, 0),
                [73] = Color3.new(0.8901961445808411, 0.37254902720451355, 0),
                [74] = Color3.new(1, 0.29411765933036804, 0.13725490868091583),
                [147] = Color3.new(1, 0.29411765933036804, 0.13725490868091583),
                [150] = Color3.new(0.8901960849761963, 0.7237188816070557, 0.33164164423942566),
                [202] = Color3.new(0.8901960849761963, 0.7237188816070557, 0.33164164423942566),
                [273] = Color3.new(0.8901961445808411, 0.37254902720451355, 0),
                [385] = Color3.new(1.784313678741455, 13.945097923278809, 0.4901960790157318)
            }
        },
        {
            name = "8.CFrame",
            property = "CFrame",
            value_type = "CFrame",
            target = {
                root = "vfx",
                relative_to_origin = true,
                path = { "lmloop" }
            },
            values = {
                [0] = CFrame.new(79.93080139160156, -53.39942169189453, -150.55111694335938, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                [344] = CFrame.new(79.93080139160156, -53.39942169189453, -150.55111694335938, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                [345] = CFrame.new(79.93080139160156, -53.39942169189453, -150.55111694335938, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                [346] = CFrame.new(0, 2.3284339904785156, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                [497] = CFrame.new(0, 2.3284339904785156, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                [498] = CFrame.new(0, -190.7336883544922, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
            }
        },
        {
            name = "9.Scale",
            property = "Scale",
            value_type = "Vector3",
            target = {
                root = "vfx",
                path = { "lmloop", "Mesh" }
            },
            values = {
                [0] = Vector3.new(0.0004999174, 0.00049991737, 0.0004999174),
                [344] = Vector3.new(0.0004999174, 0.00049991737, 0.0004999174),
                [345] = Vector3.new(0.0004999174, 0.00049991737, 0.0004999174),
                [346] = Vector3.new(13, 13, 13),
                [446] = Vector3.new(13, 13, 13),
                [495] = Vector3.new(20, 20, 20),
                [496] = Vector3.new(0, 0, 0)
            }
        },
        {
            name = "10.CFrame",
            property = "CFrame",
            value_type = "CFrame",
            target = {
                root = "vfx",
                relative_to_origin = true,
                path = { "Explosionloop" }
            },
            values = {
                [0] = CFrame.new(59.31980514526367, -55.709781646728516, -166.57818603515625, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                [495] = CFrame.new(59.31980514526367, -55.709781646728516, -166.57818603515625, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                [496] = CFrame.new(59.31980514526367, -55.709781646728516, -166.57818603515625, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                [497] = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
            }
        },
        {
            name = "11.Scale",
            property = "Scale",
            value_type = "Vector3",
            target = {
                root = "vfx",
                path = { "Explosionloop", "Mesh" }
            },
            values = {
                [0] = Vector3.new(0.00050002337, 0.00050002337, 0.00050002337),
                [495] = Vector3.new(0.00050002337, 0.00050002337, 0.00050002337),
                [496] = Vector3.new(0.00050002337, 0.00050002337, 0.00050002337),
                [497] = Vector3.new(30, 30, 30),
                [531] = Vector3.new(35, 35, 35),
                [595] = Vector3.new(43, 43, 43)
            }
        },
        {
            name = "12.Color3",
            property = "Color3",
            value_type = "Color3",
            target = {
                root = "vfx",
                path = { "Explosionloop", "Overlay" }
            },
            values = {
                [0] = Color3.new(11.764705657958984, 4.705882549285889, 0.7843137383460999),
                [534] = Color3.new(11.764705657958984, 4.705882549285889, 0.7843137383460999),
                [535] = Color3.new(11.764705657958984, 4.705882549285889, 0.7843137383460999),
                [608] = Color3.new(17.86274528503418, 6.098039150238037, 2.1764705181121826)
            }
        },
        {
            name = "12.Transparency",
            property = "Transparency",
            value_type = "number",
            target = {
                root = "vfx",
                path = { "Explosionloop", "Overlay" }
            },
            values = {
                [0] = 0,
                [586] = 0,
                [587] = 0,
                [607] = 1
            }
        },
        {
            name = "13.Color",
            property = "Color",
            value_type = "Color3",
            target = {
                root = "vfx",
                path = { "backgroundloop", "Attachment", "PointLight" }
            },
            values = {
                [0] = Color3.new(1, 0.4862745404243469, 0.14509804546833038),
                [274] = Color3.new(1, 0.4862745404243469, 0.14509804546833038),
                [275] = Color3.new(1, 0.4862745404243469, 0.14509804546833038),
                [318] = Color3.new(1, 0.3035883903503418, 0.07058823108673096)
            }
        },
        {
            name = "13.Brightness",
            property = "Brightness",
            value_type = "number",
            target = {
                root = "vfx",
                path = { "backgroundloop", "Attachment", "PointLight" }
            },
            values = {
                [0] = 0,
                [71] = 0,
                [72] = 0,
                [78] = 5,
                [186] = 5,
                [262] = 9,
                [301] = 9,
                [337] = 10,
                [493] = 9,
                [507] = 0
            }
        },
        {
            name = "14.Scale",
            property = "Scale",
            value_type = "Vector3",
            target = {
                root = "vfx",
                path = { "backgroundloop", "Mesh" }
            },
            values = {
                [0] = Vector3.new(0, 0, 0),
                [75] = Vector3.new(2.1425421, 2.1425421, 2.1425421),
                [77] = Vector3.new(7, 7, 7),
                [147] = Vector3.new(8.089075, 8.089075, 8.089075),
                [148] = Vector3.new(12.741, 12.741, 12.741),
                [446] = Vector3.new(12.740983, 12.740983, 12.740983),
                [496] = Vector3.new(18, 18, 18),
                [497] = Vector3.new(0, 0, 0)
            }
        },
        {
            name = "15.TintColor",
            property = "TintColor",
            value_type = "Color3",
            target = {
                root = "lighting",
                path = { "ColorSkill" }
            },
            values = {
                [0] = Color3.new(1, 1, 1),
                [3] = Color3.new(1, 1, 1),
                [6] = Color3.new(1, 1, 1),
                [26] = Color3.new(1, 1, 1),
                [31] = Color3.new(1, 1, 1),
                [75] = Color3.new(1, 1, 1),
                [79] = Color3.new(1, 1, 1),
                [343] = Color3.new(1, 1, 1),
                [348] = Color3.new(1, 1, 1),
                [568] = Color3.new(1, 1, 1),
                [595] = Color3.new(1, 1, 1)
            }
        },
        {
            name = "15.Brightness",
            property = "Brightness",
            value_type = "number",
            target = {
                root = "lighting",
                path = { "ColorSkill" }
            },
            values = {
                [0] = 0,
                [3] = 0,
                [6] = -0.049999999999999996,
                [26] = -0.049999999999999996,
                [31] = 0.25,
                [34] = 0,
                [75] = 0,
                [79] = -0.049999999999999996,
                [343] = -0.05000000074505806,
                [348] = -0.20000000298023224,
                [568] = -0.20000000298023224,
                [595] = 1
            }
        },
        {
            name = "15.Saturation",
            property = "Saturation",
            value_type = "number",
            target = {
                root = "lighting",
                path = { "ColorSkill" }
            },
            values = {
                [0] = 0,
                [3] = 0,
                [6] = -0.75,
                [26] = -0.75,
                [31] = 0.44999999999999996,
                [75] = 0.44999998807907104,
                [79] = 0.25,
                [343] = 0.25,
                [348] = 0.25,
                [568] = 0.25,
                [595] = 0
            }
        },
        {
            name = "15.Contrast",
            property = "Contrast",
            value_type = "number",
            target = {
                root = "lighting",
                path = { "ColorSkill" }
            },
            values = {
                [0] = 0,
                [3] = 0,
                [6] = 0.39999999999999997,
                [26] = 0.39999999999999997,
                [31] = 0.35,
                [42] = 0.7,
                [75] = 0.3499999940395355,
                [79] = 0.15,
                [343] = 0.15000000596046448,
                [348] = 0.5,
                [568] = 0.5,
                [595] = 0
            }
        },
        {
            name = "16.Color",
            property = "Color",
            value_type = "Color3",
            target = {
                root = "vfx",
                path = { "Box" }
            },
            values = {
                [0] = Color3.new(0, 0, 0),
                [28] = Color3.new(0, 0, 0),
                [29] = Color3.new(0, 0, 0),
                [44] = Color3.new(1, 0.46115022897720337, 0.047058820724487305),
                [58] = Color3.new(0.800000011920929, 0.3686274588108063, 0.03529411926865578),
                [73] = Color3.new(0.772549033164978, 0.4630737006664276, 0.19086503982543945)
            }
        },
        {
            name = "16.Transparency",
            property = "Transparency",
            value_type = "number",
            target = {
                root = "vfx",
                path = { "Box" }
            },
            values = {
                [0] = 1,
                [6] = 1,
                [7] = 1,
                [10] = 0.7,
                [43] = 0.550000011920929,
                [77] = 0.550000011920929,
                [78] = 1
            }
        },
        {
            name = "17.CFrame",
            property = "CFrame",
            value_type = "CFrame",
            target = {
                root = "vfx",
                relative_to_origin = true,
                path = { "Explosionloop1" }
            },
            values = {
                [0] = CFrame.new(59.31980514526367, -55.70928192138672, -166.57818603515625, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                [495] = CFrame.new(59.31980514526367, -55.70928192138672, -166.57818603515625, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                [496] = CFrame.new(59.31980514526367, -55.70928192138672, -166.57818603515625, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                [497] = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)
            }
        },
        {
            name = "18.Scale",
            property = "Scale",
            value_type = "Vector3",
            target = {
                root = "vfx",
                path = { "Explosionloop1", "Mesh" }
            },
            values = {
                [0] = Vector3.new(0.00050002337, 0.00050002337, 0.00050002337),
                [494] = Vector3.new(0.00050002337, 0.00050002337, 0.00050002337),
                [495] = Vector3.new(0.00050002337, 0.00050002337, 0.00050002337),
                [497] = Vector3.new(29, 29, 29),
                [543] = Vector3.new(35, 35, 35)
            }
        },
        {
            name = "19.Transparency",
            property = "Transparency",
            value_type = "number",
            target = {
                root = "vfx",
                path = { "Explosionloop1", "Overlay" }
            },
            values = {
                [0] = 0,
                [586] = 0,
                [587] = 0,
                [599] = 1
            }
        },
        {
            name = "20.Range",
            property = "Range",
            value_type = "number",
            target = {
                root = "vfx",
                path = { "Explosionloop", "Attachment", "PointLight" }
            },
            values = {
                [0] = 54,
                [539] = 54,
                [540] = 54,
                [580] = 84
            }
        },
        {
            name = "20.Brightness",
            property = "Brightness",
            value_type = "number",
            target = {
                root = "vfx",
                path = { "Explosionloop", "Attachment", "PointLight" }
            },
            values = {
                [0] = 0,
                [496] = 0,
                [497] = 0,
                [498] = 15,
                [605] = 55,
                [606] = 15,
                [624] = 0
            }
        },
        {
            name = "21.ClockTime",
            property = "ClockTime",
            value_type = "number",
            target = {
                root = "lighting"
            },
            values = {
                [0] = 14.5,
                [344] = 14.5,
                [351] = 14.5,
                [385] = 14.5,
                [496] = 14.5,
                [499] = 18,
                [581] = 18,
                [590] = 18,
                [595] = 14.5,
                [597] = 18,
                [612] = 14.5
            }
        },
        {
            name = "21.ColorShift_Bottom",
            property = "ColorShift_Bottom",
            value_type = "Color3",
            target = {
                root = "lighting"
            },
            values = {
                [0] = Color3.new(0, 0, 0),
                [344] = Color3.new(0, 0, 0),
                [351] = Color3.new(1, 0.5411764979362488, 0.3137255012989044),
                [385] = Color3.new(1, 0.5411764979362488, 0.3137255012989044),
                [496] = Color3.new(1, 0.5411764979362488, 0.3137255012989044),
                [499] = Color3.new(1, 0.3686274588108063, 0.2549019753932953),
                [581] = Color3.new(1, 0.3686274588108063, 0.2549019753932953),
                [597] = Color3.new(1, 0.3686274588108063, 0.2549019753932953),
                [612] = Color3.new(0, 0, 0)
            }
        },
        {
            name = "21.EnvironmentDiffuseScale",
            property = "EnvironmentDiffuseScale",
            value_type = "number",
            target = {
                root = "lighting"
            },
            values = {
                [0] = 1,
                [344] = 1,
                [351] = 0.5,
                [385] = 0.5,
                [496] = 0.5,
                [499] = 0.4970000088214874,
                [581] = 0.4970000088214874,
                [597] = 0.4970000088214874,
                [612] = 1
            }
        },
        {
            name = "21.EnvironmentSpecularScale",
            property = "EnvironmentSpecularScale",
            value_type = "number",
            target = {
                root = "lighting"
            },
            values = {
                [0] = 1,
                [344] = 1,
                [351] = 0.30000001192092896,
                [385] = 0.30000001192092896,
                [496] = 0.30000001192092896,
                [499] = 0.5820000171661377,
                [581] = 0.5820000171661377,
                [597] = 0.5820000171661377,
                [612] = 1
            }
        },
        {
            name = "21.Ambient",
            property = "Ambient",
            value_type = "Color3",
            target = {
                root = "lighting"
            },
            values = {
                [0] = Color3.new(0.27450981736183167, 0.27450981736183167, 0.27450981736183167),
                [344] = Color3.new(0.27450981736183167, 0.27450981736183167, 0.27450981736183167),
                [351] = Color3.new(0.5960784554481506, 0.5490196347236633, 0.32156863808631897),
                [385] = Color3.new(0.5960784554481506, 0.5490196347236633, 0.32156863808631897),
                [496] = Color3.new(0.5960784554481506, 0.5490196347236633, 0.32156863808631897),
                [499] = Color3.new(0.6901960968971252, 0.29019609093666077, 0.09019608050584793),
                [581] = Color3.new(0.6901960968971252, 0.29019609093666077, 0.09019608050584793),
                [597] = Color3.new(0.6901960968971252, 0.29019609093666077, 0.09019608050584793),
                [612] = Color3.new(0.27450981736183167, 0.27450981736183167, 0.27450981736183167)
            }
        },
        {
            name = "21.OutdoorAmbient",
            property = "OutdoorAmbient",
            value_type = "Color3",
            target = {
                root = "lighting"
            },
            values = {
                [0] = Color3.new(0.27450981736183167, 0.27450981736183167, 0.27450981736183167),
                [344] = Color3.new(0.27450981736183167, 0.27450981736183167, 0.27450981736183167),
                [351] = Color3.new(0.27450981736183167, 0.27450981736183167, 0.27450981736183167),
                [385] = Color3.new(0.27450981736183167, 0.27450981736183167, 0.27450981736183167),
                [496] = Color3.new(0.27450981736183167, 0.27450981736183167, 0.27450981736183167),
                [499] = Color3.new(0, 0, 0),
                [581] = Color3.new(0, 0, 0),
                [597] = Color3.new(0, 0, 0),
                [612] = Color3.new(0.27450981736183167, 0.27450981736183167, 0.27450981736183167)
            }
        },
        {
            name = "21.Brightness",
            property = "Brightness",
            value_type = "number",
            target = {
                root = "lighting"
            },
            values = {
                [0] = 3,
                [344] = 3,
                [351] = 3,
                [385] = 3,
                [496] = 3,
                [499] = 15,
                [581] = 15,
                [597] = 15,
                [612] = 3
            }
        },
        {
            name = "21.ColorShift_Top",
            property = "ColorShift_Top",
            value_type = "Color3",
            target = {
                root = "lighting"
            },
            values = {
                [0] = Color3.new(0, 0, 0),
                [344] = Color3.new(0, 0, 0),
                [351] = Color3.new(0.5176470875740051, 0.4274510145187378, 0.20000001788139343),
                [385] = Color3.new(0.5176470875740051, 0.4274510145187378, 0.20000001788139343),
                [496] = Color3.new(0.5176470875740051, 0.4274510145187378, 0.20000001788139343),
                [499] = Color3.new(1, 0.8196079134941101, 0.2705882489681244),
                [581] = Color3.new(1, 0.8196079134941101, 0.2705882489681244),
                [597] = Color3.new(1, 0.8196079134941101, 0.2705882489681244),
                [612] = Color3.new(0, 0, 0)
            }
        },
        {
            name = "21.ExposureCompensation",
            property = "ExposureCompensation",
            value_type = "number",
            target = {
                root = "lighting"
            },
            values = {
                [0] = 0,
                [343] = 0,
                [344] = 0,
                [351] = 0,
                [385] = 0,
                [496] = 0,
                [503] = 0,
                [533] = 0,
                [542] = -1,
                [580] = -1,
                [605] = 0
            }
        },
        {
            name = "22.Threshold",
            property = "Threshold",
            value_type = "number",
            target = {
                root = "lighting",
                path = { "Bloom" }
            },
            values = {
                [0] = 2,
                [519] = 2,
                [520] = 2,
                [543] = 1,
                [613] = 1,
                [632] = 2
            }
        },
        {
            name = "22.Intensity",
            property = "Intensity",
            value_type = "number",
            target = {
                root = "lighting",
                path = { "Bloom" }
            },
            values = {
                [0] = 1,
                [519] = 1,
                [520] = 1,
                [543] = 1,
                [613] = 1,
                [632] = 1
            }
        },
        {
            name = "22.Size",
            property = "Size",
            value_type = "number",
            target = {
                root = "lighting",
                path = { "Bloom" }
            },
            values = {
                [0] = 24,
                [519] = 24,
                [520] = 24,
                [543] = 32,
                [613] = 32,
                [632] = 24
            }
        },
        {
            name = "23.InFocusRadius",
            property = "InFocusRadius",
            value_type = "number",
            target = {
                root = "lighting",
                path = { "DepthOfField" }
            },
            values = {
                [0] = 30.604999542236328,
                [7] = 30.604999542236328,
                [33] = 30.604999542236328,
                [82] = 0,
                [147] = 0,
                [351] = 0,
                [367] = 0,
                [441] = 0,
                [493] = 0
            }
        },
        {
            name = "23.FarIntensity",
            property = "FarIntensity",
            value_type = "number",
            target = {
                root = "lighting",
                path = { "DepthOfField" }
            },
            values = {
                [0] = 1,
                [7] = 1,
                [33] = 1,
                [82] = 0,
                [147] = 0,
                [351] = 0,
                [367] = 1,
                [441] = 1,
                [493] = 0
            }
        },
        {
            name = "23.FocusDistance",
            property = "FocusDistance",
            value_type = "number",
            target = {
                root = "lighting",
                path = { "DepthOfField" }
            },
            values = {
                [0] = 47.279998779296875,
                [7] = 47.279998779296875,
                [33] = 35.15999984741211,
                [82] = 0,
                [147] = 0,
                [351] = 0,
                [367] = 42.41999816894531,
                [441] = 42.41999816894531,
                [493] = 0
            }
        },
        {
            name = "23.NearIntensity",
            property = "NearIntensity",
            value_type = "number",
            target = {
                root = "lighting",
                path = { "DepthOfField" }
            },
            values = {
                [0] = 1,
                [7] = 1,
                [33] = 1,
                [82] = 0,
                [147] = 0,
                [351] = 0,
                [367] = 1,
                [441] = 1,
                [493] = 0
            }
        },
        {
            name = "24.Color",
            property = "Color",
            value_type = "Color3",
            property_type = "ColorSequence",
            target = {
                root = "camera_rig",
                path = { "CamPart", "Beams", "M3", "A", "Beams" }
            },
            values = {
                [0] = Color3.new(0, 0, 0),
                [529] = Color3.new(0, 0, 0),
                [530] = Color3.new(0, 0, 0),
                [541] = Color3.new(1, 0.42352941632270813, 0.09019608050584793),
                [547] = Color3.new(0.2823529541492462, 0.11992097645998001, 0.025467127561569214),
                [553] = Color3.new(0.37254902720451355, 0.1582290679216385, 0.033602457493543625),
                [555] = Color3.new(0.9333333373069763, 0.396405428647995, 0.08418300002813339),
                [559] = Color3.new(0.125490203499794, 0.053298212587833405, 0.011318723671138287),
                [566] = Color3.new(0.125490203499794, 0.053298212587833405, 0.011318723671138287),
                [582] = Color3.new(0.6823529601097107, 0.2898090183734894, 0.06154555827379227)
            }
        },
        {
            name = "25.Color",
            property = "Color",
            value_type = "Color3",
            property_type = "ColorSequence",
            target = {
                root = "camera_rig",
                path = { "CamPart", "Beams", "M3", "A1", "Beams" }
            },
            values = {
                [0] = Color3.new(0, 0, 0),
                [529] = Color3.new(0, 0, 0),
                [530] = Color3.new(0, 0, 0),
                [541] = Color3.new(0.0784313753247261, 0.0333113819360733, 0.007074201945215464),
                [547] = Color3.new(0.10196078568696976, 0.043304797261953354, 0.009196462109684944),
                [553] = Color3.new(0.03921568766236305, 0.01665569096803665, 0.003537100972607732),
                [555] = Color3.new(0.10980392247438431, 0.046635933220386505, 0.009903882630169392),
                [559] = Color3.new(0.125490203499794, 0.053298212587833405, 0.011318723671138287),
                [566] = Color3.new(0.125490203499794, 0.053298212587833405, 0.011318723671138287),
                [582] = Color3.new(0.06666667014360428, 0.028314676135778427, 0.00601307163015008)
            }
        }
    }
};

local function active(p2) -- Line: 718
    if p2 then
        p2 = p2.run_context;
    end;

    return not p2 or p2.running == true;
end;

local function delay_if_active(u3, p4, u5) -- Line: 723
    local u6 = nil;
    u6 = task.delay(tonumber(p4) or 0, function() -- Line: 725
        -- upvalues: u3 (copy), u6 (ref), u5 (copy)
        local v7 = u3 and (u3.cleanup_tasks or u3.cleanupTasks);
        local v8 = v7 and table.find(v7, u6);

        if v8 then
            table.remove(v7, v8);
        end;

        local v9 = u3;

        if v9 then
            v9 = v9.run_context;
        end;

        if not v9 or v9.running == true then
            u5();
        end;
    end);
    local v10;

    if u3 then
        v10 = u3.cleanup_tasks or u3.cleanupTasks;
    else
        v10 = u3;
    end;

    if v10 then
        table.insert(v10, u6);
    end;

    if u3 then
        u3 = u3.cleanup_main or u3.cleanupMain;
    end;

    if u3 then
        table.insert(u3, u6);
    end;

    return u6;
end;

local function get_child(p11, ...) -- Line: 748
    for _, v in ipairs({ ... }) do
        if not p11 then
            return nil;
        end;

        p11 = p11:FindFirstChild(v);
    end;

    return p11;
end;

local function attr_number(p12, p13, p14) -- Line: 757
    if p12 then
        p12 = p12:GetAttribute(p13);
    end;

    if typeof(p12) == "number" then
        return p12;
    end;

    return p14;
end;

local function for_each_effect(p15, p16) -- Line: 762
    if not p15 then
        return;
    end;

    if p15:IsA("ParticleEmitter") or (p15:IsA("Beam") or p15:IsA("Trail")) then
        p16(p15);
    end;

    for _, descendant in ipairs(p15:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
            p16(descendant);
        end;
    end;
end;

local function set_enabled(p17, u18) -- Line: 774
    -- upvalues: for_each_effect (copy)
    for_each_effect(p17, function(p19) -- Line: 775
        -- upvalues: u18 (copy)
        p19.Enabled = u18;
    end);
end;

local function emit_scoped(u20, p21) -- Line: 780
    -- upvalues: for_each_effect (copy), delay_if_active (copy)
    for_each_effect(p21, function(u22) -- Line: 781
        -- upvalues: delay_if_active (ref), u20 (copy)
        if u22:IsA("ParticleEmitter") then
            local v23;

            if u22 then
                v23 = u22:GetAttribute("EmitDelay");
            else
                v23 = u22;
            end;

            delay_if_active(u20, typeof(v23) ~= "number" and 0 or v23, function() -- Line: 784
                -- upvalues: u22 (copy)
                if u22.Parent then
                    local v24 = u22;

                    if v24 then
                        v24 = v24:GetAttribute("EmitCount");
                    end;

                    local v25 = typeof(v24) ~= "number" and 1 or v24;
                    u22:Emit((math.max(1, v25)));
                end;
            end);
            local Attribute = u22:GetAttribute("EmitDuration");

            if Attribute then
                u22.Enabled = true;
                task.delay(Attribute, function() -- Line: 792
                    -- upvalues: u22 (copy)
                    u22.Enabled = false;
                end);
            end;
        elseif u22:IsA("Beam") or u22:IsA("Trail") then
            local v26;

            if u22 then
                v26 = u22:GetAttribute("EmitDelay");
            else
                v26 = u22;
            end;

            delay_if_active(u20, typeof(v26) ~= "number" and 0 or v26, function() -- Line: 798
                -- upvalues: u22 (copy), delay_if_active (ref), u20 (ref), u22 (copy)
                if u22.Parent then
                    u22.Enabled = true;
                    local v27 = u22;

                    if v27 then
                        v27 = v27:GetAttribute("EmitDuration");
                    end;

                    delay_if_active(u20, typeof(v27) ~= "number" and 0.2 or v27, function() -- Line: 801
                        -- upvalues: u22 (ref)
                        if u22.Parent then
                            u22.Enabled = false;
                        end;
                    end);
                end;
            end);
        end;
    end);
end;

local function emit_part_icles(p28, u29) -- Line: 812
    -- upvalues: Part_Icles (copy)
    if u29 then
        if p28 then
            p28 = p28.run_context;
        end;

        if not p28 or p28.running == true then
            local success, result = pcall(require, Part_Icles);

            if success and (result and result.AbsoluteEmit) then
                pcall(function() -- Line: 816
                    -- upvalues: result (copy), u29 (copy)
                    result:AbsoluteEmit(u29);
                end);
            end;
        end;
    end;
end;

v1.frame_events = {
    [0] = function(p30) -- Line: 823
        -- upvalues: get_child (copy), for_each_effect (copy)
        local u31 = false;
        for_each_effect(get_child(p30.vfx, "AuraFx"), function(p32) -- Line: 775
            -- upvalues: u31 (copy)
            p32.Enabled = u31;
        end);
        local u33 = false;
        for_each_effect(get_child(p30.vfx, "StarFx"), function(p34) -- Line: 775
            -- upvalues: u33 (copy)
            p34.Enabled = u33;
        end);
        local u35 = false;
        for_each_effect(get_child(p30.vfx, "BGFX"), function(p36) -- Line: 775
            -- upvalues: u35 (copy)
            p36.Enabled = u35;
        end);
        local u37 = false;
        for_each_effect(get_child(p30.vfx, "MiniBombFx"), function(p38) -- Line: 775
            -- upvalues: u37 (copy)
            p38.Enabled = u37;
        end);
        local u39 = false;
        for_each_effect(get_child(p30.vfx, "DustFx"), function(p40) -- Line: 775
            -- upvalues: u39 (copy)
            p40.Enabled = u39;
        end);
        local u41 = false;
        for_each_effect(get_child(p30.vfx, "BombFx"), function(p42) -- Line: 775
            -- upvalues: u41 (copy)
            p42.Enabled = u41;
        end);
    end,

    [26] = function(p43) -- Line: 833
        -- upvalues: get_child (copy), for_each_effect (copy)
        local u44 = true;
        for_each_effect(get_child(p43.vfx, "AuraFx"), function(p45) -- Line: 775
            -- upvalues: u44 (copy)
            p45.Enabled = u44;
        end);
    end,

    [73] = function(p46) -- Line: 837
        -- upvalues: get_child (copy), for_each_effect (copy)
        local u47 = false;
        for_each_effect(get_child(p46.vfx, "AuraFx"), function(p48) -- Line: 775
            -- upvalues: u47 (copy)
            p48.Enabled = u47;
        end);
        local u49 = true;
        for_each_effect(get_child(p46.vfx, "StarFx"), function(p50) -- Line: 775
            -- upvalues: u49 (copy)
            p50.Enabled = u49;
        end);
    end,

    [144] = function(p51) -- Line: 842
        -- upvalues: get_child (copy), for_each_effect (copy)
        local u52 = false;
        for_each_effect(get_child(p51.vfx, "StarFx"), function(p53) -- Line: 775
            -- upvalues: u52 (copy)
            p53.Enabled = u52;
        end);
    end,

    [184] = function(p54) -- Line: 846
        -- upvalues: get_child (copy), for_each_effect (copy)
        local u55 = true;
        for_each_effect(get_child(p54.vfx, "BGFX"), function(p56) -- Line: 775
            -- upvalues: u55 (copy)
            p56.Enabled = u55;
        end);
    end,

    [320] = function(u57) -- Line: 850
        -- upvalues: get_child (copy), for_each_effect (copy), delay_if_active (copy)
        for_each_effect(get_child(u57.vfx, "TransitionFx1"), function(u58) -- Line: 781
            -- upvalues: delay_if_active (ref), u57 (copy)
            if u58:IsA("ParticleEmitter") then
                local v59;

                if u58 then
                    v59 = u58:GetAttribute("EmitDelay");
                else
                    v59 = u58;
                end;

                delay_if_active(u57, typeof(v59) ~= "number" and 0 or v59, function() -- Line: 784
                    -- upvalues: u58 (copy)
                    if u58.Parent then
                        local v60 = u58;

                        if v60 then
                            v60 = v60:GetAttribute("EmitCount");
                        end;

                        local v61 = typeof(v60) ~= "number" and 1 or v60;
                        u58:Emit((math.max(1, v61)));
                    end;
                end);
                local Attribute = u58:GetAttribute("EmitDuration");

                if Attribute then
                    u58.Enabled = true;
                    task.delay(Attribute, function() -- Line: 792
                        -- upvalues: u58 (copy)
                        u58.Enabled = false;
                    end);
                end;
            elseif u58:IsA("Beam") or u58:IsA("Trail") then
                local v62;

                if u58 then
                    v62 = u58:GetAttribute("EmitDelay");
                else
                    v62 = u58;
                end;

                delay_if_active(u57, typeof(v62) ~= "number" and 0 or v62, function() -- Line: 798
                    -- upvalues: u58 (copy), delay_if_active (ref), u57 (ref), u58 (copy)
                    if u58.Parent then
                        u58.Enabled = true;
                        local v63 = u58;

                        if v63 then
                            v63 = v63:GetAttribute("EmitDuration");
                        end;

                        delay_if_active(u57, typeof(v63) ~= "number" and 0.2 or v63, function() -- Line: 801
                            -- upvalues: u58 (ref)
                            if u58.Parent then
                                u58.Enabled = false;
                            end;
                        end);
                    end;
                end);
            end;
        end);
    end,

    [321] = function(p64) -- Line: 854
    end,

    [340] = function() -- Line: 859
        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
        ColorCorrectionEffect.Parent = game.Lighting;
        game.Debris:AddItem(ColorCorrectionEffect, 5);
        game:GetService("TweenService"):Create(ColorCorrectionEffect, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
            Brightness = 2,
            TintColor = Color3.fromRGB(255, 229, 164)
        }):Play();
        task.wait(0.2);
        game:GetService("TweenService"):Create(ColorCorrectionEffect, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
            Brightness = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        }):Play();
    end,

    [346] = function(p65) -- Line: 868
        -- upvalues: emit_part_icles (copy), get_child (copy), for_each_effect (copy)
        emit_part_icles(p65, get_child(p65.vfx, "Mesh", "Explosion"));
        local u66 = true;
        for_each_effect(get_child(p65.vfx, "MiniBombFx"), function(p67) -- Line: 775
            -- upvalues: u66 (copy)
            p67.Enabled = u66;
        end);
        local u68 = false;
        for_each_effect(get_child(p65.vfx, "BGFX"), function(p69) -- Line: 775
            -- upvalues: u68 (copy)
            p69.Enabled = u68;
        end);
    end,

    [488] = function(u70) -- Line: 880
        -- upvalues: get_child (copy), for_each_effect (copy), delay_if_active (copy)
        for_each_effect(get_child(u70.camera_rig, "CamPart", "Fx", "Emit1"), function(u71) -- Line: 781
            -- upvalues: delay_if_active (ref), u70 (copy)
            if u71:IsA("ParticleEmitter") then
                local v72;

                if u71 then
                    v72 = u71:GetAttribute("EmitDelay");
                else
                    v72 = u71;
                end;

                delay_if_active(u70, typeof(v72) ~= "number" and 0 or v72, function() -- Line: 784
                    -- upvalues: u71 (copy)
                    if u71.Parent then
                        local v73 = u71;

                        if v73 then
                            v73 = v73:GetAttribute("EmitCount");
                        end;

                        local v74 = typeof(v73) ~= "number" and 1 or v73;
                        u71:Emit((math.max(1, v74)));
                    end;
                end);
                local Attribute = u71:GetAttribute("EmitDuration");

                if Attribute then
                    u71.Enabled = true;
                    task.delay(Attribute, function() -- Line: 792
                        -- upvalues: u71 (copy)
                        u71.Enabled = false;
                    end);
                end;
            elseif u71:IsA("Beam") or u71:IsA("Trail") then
                local v75;

                if u71 then
                    v75 = u71:GetAttribute("EmitDelay");
                else
                    v75 = u71;
                end;

                delay_if_active(u70, typeof(v75) ~= "number" and 0 or v75, function() -- Line: 798
                    -- upvalues: u71 (copy), delay_if_active (ref), u70 (ref), u71 (copy)
                    if u71.Parent then
                        u71.Enabled = true;
                        local v76 = u71;

                        if v76 then
                            v76 = v76:GetAttribute("EmitDuration");
                        end;

                        delay_if_active(u70, typeof(v76) ~= "number" and 0.2 or v76, function() -- Line: 801
                            -- upvalues: u71 (ref)
                            if u71.Parent then
                                u71.Enabled = false;
                            end;
                        end);
                    end;
                end);
            end;
        end);
    end,

    [499] = function(p77) -- Line: 884
        -- upvalues: get_child (copy), for_each_effect (copy)
        local u78 = true;
        for_each_effect(get_child(p77.vfx, "DustFx"), function(p79) -- Line: 775
            -- upvalues: u78 (copy)
            p79.Enabled = u78;
        end);
        local u80 = false;
        for_each_effect(get_child(p77.vfx, "MiniBombFx"), function(p81) -- Line: 775
            -- upvalues: u80 (copy)
            p81.Enabled = u80;
        end);
    end,

    [521] = function(p82) -- Line: 889
        -- upvalues: emit_part_icles (copy), get_child (copy), for_each_effect (copy)
        emit_part_icles(p82, get_child(p82.vfx, "Mesh", "BigExplosion"));
        local u83 = true;
        for_each_effect(get_child(p82.camera_rig, "ScreenLines"), function(p84) -- Line: 775
            -- upvalues: u83 (copy)
            p84.Enabled = u83;
        end);
        local u85 = true;
        for_each_effect(get_child(p82.vfx, "BombFx"), function(p86) -- Line: 775
            -- upvalues: u85 (copy)
            p86.Enabled = u85;
        end);
    end,

    [533] = function(u87) -- Line: 895
        -- upvalues: get_child (copy), for_each_effect (copy), delay_if_active (copy)
        local v88 = get_child(u87.vfx, "DustFx");
        local u89 = false;
        for_each_effect(v88, function(p90) -- Line: 775
            -- upvalues: u89 (copy)
            p90.Enabled = u89;
        end);
        for_each_effect(v88, function(u91) -- Line: 781
            -- upvalues: delay_if_active (ref), u87 (copy)
            if u91:IsA("ParticleEmitter") then
                local v92;

                if u91 then
                    v92 = u91:GetAttribute("EmitDelay");
                else
                    v92 = u91;
                end;

                delay_if_active(u87, typeof(v92) ~= "number" and 0 or v92, function() -- Line: 784
                    -- upvalues: u91 (copy)
                    if u91.Parent then
                        local v93 = u91;

                        if v93 then
                            v93 = v93:GetAttribute("EmitCount");
                        end;

                        local v94 = typeof(v93) ~= "number" and 1 or v93;
                        u91:Emit((math.max(1, v94)));
                    end;
                end);
                local Attribute = u91:GetAttribute("EmitDuration");

                if Attribute then
                    u91.Enabled = true;
                    task.delay(Attribute, function() -- Line: 792
                        -- upvalues: u91 (copy)
                        u91.Enabled = false;
                    end);
                end;
            elseif u91:IsA("Beam") or u91:IsA("Trail") then
                local v95;

                if u91 then
                    v95 = u91:GetAttribute("EmitDelay");
                else
                    v95 = u91;
                end;

                delay_if_active(u87, typeof(v95) ~= "number" and 0 or v95, function() -- Line: 798
                    -- upvalues: u91 (copy), delay_if_active (ref), u87 (ref), u91 (copy)
                    if u91.Parent then
                        u91.Enabled = true;
                        local v96 = u91;

                        if v96 then
                            v96 = v96:GetAttribute("EmitDuration");
                        end;

                        delay_if_active(u87, typeof(v96) ~= "number" and 0.2 or v96, function() -- Line: 801
                            -- upvalues: u91 (ref)
                            if u91.Parent then
                                u91.Enabled = false;
                            end;
                        end);
                    end;
                end);
            end;
        end);
    end,

    [574] = function(u97) -- Line: 901
        -- upvalues: get_child (copy), for_each_effect (copy), delay_if_active (copy)
        for_each_effect(get_child(u97.vfx, "Transition"), function(u98) -- Line: 781
            -- upvalues: delay_if_active (ref), u97 (copy)
            if u98:IsA("ParticleEmitter") then
                local v99;

                if u98 then
                    v99 = u98:GetAttribute("EmitDelay");
                else
                    v99 = u98;
                end;

                delay_if_active(u97, typeof(v99) ~= "number" and 0 or v99, function() -- Line: 784
                    -- upvalues: u98 (copy)
                    if u98.Parent then
                        local v100 = u98;

                        if v100 then
                            v100 = v100:GetAttribute("EmitCount");
                        end;

                        local v101 = typeof(v100) ~= "number" and 1 or v100;
                        u98:Emit((math.max(1, v101)));
                    end;
                end);
                local Attribute = u98:GetAttribute("EmitDuration");

                if Attribute then
                    u98.Enabled = true;
                    task.delay(Attribute, function() -- Line: 792
                        -- upvalues: u98 (copy)
                        u98.Enabled = false;
                    end);
                end;
            elseif u98:IsA("Beam") or u98:IsA("Trail") then
                local v102;

                if u98 then
                    v102 = u98:GetAttribute("EmitDelay");
                else
                    v102 = u98;
                end;

                delay_if_active(u97, typeof(v102) ~= "number" and 0 or v102, function() -- Line: 798
                    -- upvalues: u98 (copy), delay_if_active (ref), u97 (ref), u98 (copy)
                    if u98.Parent then
                        u98.Enabled = true;
                        local v103 = u98;

                        if v103 then
                            v103 = v103:GetAttribute("EmitDuration");
                        end;

                        delay_if_active(u97, typeof(v103) ~= "number" and 0.2 or v103, function() -- Line: 801
                            -- upvalues: u98 (ref)
                            if u98.Parent then
                                u98.Enabled = false;
                            end;
                        end);
                    end;
                end);
            end;
        end);
    end,

    [586] = function(p104) -- Line: 905
        -- upvalues: get_child (copy), for_each_effect (copy)
        local u105 = false;
        for_each_effect(get_child(p104.vfx, "BombFx"), function(p106) -- Line: 775
            -- upvalues: u105 (copy)
            p106.Enabled = u105;
        end);
        local u107 = false;
        for_each_effect(get_child(p104.camera_rig, "ScreenLines"), function(p108) -- Line: 775
            -- upvalues: u107 (copy)
            p108.Enabled = u107;
        end);
    end
};

return v1;