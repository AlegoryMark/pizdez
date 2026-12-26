-- ModuleScript: Markers
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/LegendaryRage/Markers

-- Decompiled with Potassium's decompiler.

return {
    {
        frame = 27,

        run = function(p1) -- Line: 4, Name: run
            p1.emit(p1.scene("xdfolol12", "Head", "Eyes"));
            p1.emit(p1.scene("VFX", "Lightning"));
        end
    },
    {
        frame = 85,

        run = function(p2) -- Line: 11, Name: run
            p2.emit(p2.scene("xdfolol12", "OutlineRim"));
        end
    },
    {
        frame = 91,

        run = function(p3) -- Line: 17, Name: run
            p3.emit(p3.scene("AROUND2"));
        end
    },
    {
        frame = 137,

        run = function(p4) -- Line: 23, Name: run
            p4.emit(p4.scene("AuraFx"));
        end
    },
    {
        frame = 151,

        run = function(p5) -- Line: 29, Name: run
            p5.emit(p5.scene("xdfolol12", "Left Arm", "Grow"), p5.scene("xdfolol12", "Right Arm", "Grow"), p5.scene("xdfolol12", "Left Leg", "Grow"), p5.scene("xdfolol12", "Right Leg", "Grow"), p5.scene("xdfolol12", "Torso", "Grow"), p5.scene("xdfolol12", "Head", "Grow"));
        end
    },
    {
        frame = 218,

        run = function(p6) -- Line: 42, Name: run
            p6.emit(p6.scene("xdfolol12", "OutlineRim2"));
        end
    },
    {
        frame = 223,

        run = function(p7) -- Line: 48, Name: run
            p7.emit(p7.scene("CamRigWithLetterBox", "camera", "CamFX1"));
            p7.emit(p7.scene("VFX", "Scream1"));
        end
    },
    {
        frame = 224,

        run = function(p8) -- Line: 55, Name: run
            p8.scatter({
                host = "Hitbox",
                template = "Rock",
                count = 35,
                interval = 0.06
            });
        end
    },
    {
        frame = 429,

        run = function(p9) -- Line: 61, Name: run
            p9.scatter({
                host = "Hitbox2",
                template = "Rock2",
                count = 400,
                interval = 0.03
            });
        end
    },
    {
        frame = 463,

        run = function(p10) -- Line: 67, Name: run
            p10.emit(p10.scene("VFX", "Scream2"));
        end
    },
    {
        frame = 475,

        run = function(p11) -- Line: 73, Name: run
            p11.emit(p11.scene("VFX", "Lightning2"));
        end
    },
    {
        frame = 517,

        run = function(p12) -- Line: 79, Name: run
            p12.emit(p12.scene("VFX", "Scream3"));
            p12.emit(p12.scene("VFX", "Cloud1Fx"));
        end
    },
    {
        frame = 541,

        run = function(p13) -- Line: 86, Name: run
            p13.emit(p13.scene("VFX", "MainBeam"));
            p13.emit(p13.scene("xdfolol12", "OutlineRi3"));
            p13.emit(p13.scene("VFX", "Scream4"));
            p13.emit(p13.scene("CamRigWithLetterBox", "camera", "E1"));
            p13.emit(p13.scene("CamRigWithLetterBox", "camera", "CamFX2"));
            p13.emit(p13.scene("CamRigWithLetterBox", "camera", "CamFX2"));
        end
    },
    {
        frame = 554,

        run = function(p14) -- Line: 97, Name: run
            p14.scatter({
                host = "Hitbox3",
                template = "trail5",
                count = 100,
                interval = 0.13
            });
            p14.scatter({
                host = "Hitbox3",
                template = "trail4",
                count = 100,
                interval = 0.13
            });
        end
    },
    {
        frame = 571,

        run = function(p15) -- Line: 104, Name: run
            p15.emit(p15.scene("xdfolol12", "Head", "Eyes2"));
            p15.emit(p15.scene("CamRigWithLetterBox", "camera", "CamFX3"));
        end
    },
    {
        frame = 585,

        run = function(p16) -- Line: 111, Name: run
            p16.emit(p16.scene("Back"));
        end
    },
    {
        frame = 792,

        run = function(p17) -- Line: 117, Name: run
            p17.emit(p17.scene("VFX", "Lightning3"));
        end
    },
    {
        frame = 1050,

        run = function(p18) -- Line: 123, Name: run
            p18.emit(p18.scene("VFX", "BallVFX1"));
        end
    },
    {
        frame = 1091,

        run = function(p19) -- Line: 129, Name: run
            p19.emit(p19.scene("VFX", "Lightning5"));
        end
    },
    {
        frame = 1195,

        run = function(p20) -- Line: 135, Name: run
            p20.emit(p20.scene("CamRigWithLetterBox", "camera", "CamFX4"));
            p20.emit(p20.scene("VFX", "GoingDown"));
        end
    },
    {
        frame = 1211,

        run = function(p21) -- Line: 142, Name: run
            p21.emit(p21.scene("VFX", "LandingMehs1"), p21.scene("VFX", "LandingVFX"));
        end
    },
    {
        frame = 1249,

        run = function(p22) -- Line: 148, Name: run
            p22.emit(p22.scene("VFX", "Charge"));
        end
    },
    {
        frame = 1293,

        run = function(p23) -- Line: 154, Name: run
            p23.emit(p23.scene("VFX", "Lightning6"));
            p23.emit(p23.scene("CamRigWithLetterBox", "camera", "CamFX5"));
            p23.emit(p23.scene("VFX", "ScreamRelease"));
        end
    }
};