-- ModuleScript: Markers
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Markers

-- Decompiled with Potassium's decompiler.

return {
    {
        frame = 0,

        run = function(p1) -- Line: 4, Name: run
            p1.emit(p1.scene("cam", "CamPart", "Fx1(FAST)"));
        end
    },
    {
        frame = 18,

        run = function(p2) -- Line: 10, Name: run
            p2.emit(p2.scene("cam", "CamPart", "Fx1(Beam)"));
            p2.emit(p2.scene("DioCut", "StartScenes", "Vfx"));
            p2.emit(p2.scene("cam", "CamPart", "Carry", "Bfx2"));
            p2.emit(p2.scene("cam", "CamPart", "FxFlarecool"));
        end
    },
    {
        frame = 94,

        run = function(p3) -- Line: 19, Name: run
            p3.trails(p3.scene("DioOH", "Bone"), true);
        end
    },
    {
        frame = 95,

        run = function(p4) -- Line: 25, Name: run
            p4.emit(p4.scene("cam", "CamPart", "Fx2"));
        end
    },
    {
        frame = 119,

        run = function(p5) -- Line: 31, Name: run
            p5.trails(p5.scene("DioOH", "Bone"), false);
        end
    },
    {
        frame = 120,

        run = function(p6) -- Line: 37, Name: run
            p6.emit(p6.scene("cam", "CamPart", "Carry", "Bfx1"));
        end
    },
    {
        frame = 121,

        run = function(p7) -- Line: 43, Name: run
            p7.emit(p7.scene("DioCut", "RaisingBone"));
            p7.emit(p7.scene("cam", "CamPart", "FxFlarecool3"));
        end
    },
    {
        frame = 189,

        run = function(p8) -- Line: 50, Name: run
            p8.emit(p8.scene("cam", "CamPart", "Carry", "Bfx3"));
        end
    },
    {
        frame = 203,

        run = function(p9) -- Line: 56, Name: run
            p9.emit(p9.scene("DioCut", "SuckingBonedown", "Model"));
            p9.emit(p9.scene("DioCut", "SuckingBonedown", "SpinModel"));
        end
    },
    {
        frame = 204,

        run = function(u10) -- Line: 63, Name: run
            u10.emit(u10.scene("DioCut", "SuckingBonedown", "Fx"));
            u10.emit(u10.scene("DioCut", "SuckingBonedown", "Mesh"));
            u10.after(0.36, function() -- Line: 66
                -- upvalues: u10 (copy)
                u10.emit(u10.scene("DioCut", "SuckingBonedown", "Mesh"));
            end);
            u10.after(0.72, function() -- Line: 69
                -- upvalues: u10 (copy)
                u10.emit(u10.scene("DioCut", "SuckingBonedown", "Mesh"));
            end);
        end
    },
    {
        frame = 211,

        run = function(p11) -- Line: 76, Name: run
            p11.emit(p11.scene("DioCut", "BrokenArm"));
        end
    },
    {
        frame = 262,

        run = function(p12) -- Line: 82, Name: run
            p12.emit(p12.scene("DioCut", "BrokenDwon"));
            p12.emit(p12.scene("cam", "CamPart", "Fx3"));
            p12.emit(p12.scene("cam", "CamPart", "FxFlarecool4"));
        end
    },
    {
        frame = 306,

        run = function(p13) -- Line: 90, Name: run
            p13.emit(p13.scene("DioCut", "Tweaking", "Stepone"));
        end
    },
    {
        frame = 334,

        run = function(p14) -- Line: 96, Name: run
            p14.emit(p14.scene("DioCut", "HurtLikeHELLL"));
            p14.emit(p14.scene("DioCut", "Tweaking", "StepTwo"));
        end
    },
    {
        frame = 337,

        run = function(p15) -- Line: 103, Name: run
            p15.emit(p15.scene("DioCut", "Tweaking", "StepTwo"));
            p15.emit(p15.scene("cam", "CamPart", "Fx3"));
        end
    },
    {
        frame = 353,

        run = function(p16) -- Line: 110, Name: run
            p16.emit(p16.scene("DioCut", "Tweaking", "StepThree"));
        end
    },
    {
        frame = 370,

        run = function(p17) -- Line: 116, Name: run
            p17.emit(p17.scene("DioCut", "Tweaking", "StepFour"));
        end
    },
    {
        frame = 397,

        run = function(p18) -- Line: 122, Name: run
            p18.emit(p18.scene("DioCut", "aboutToDIEEE"));
            p18.emit(p18.scene("cam", "CamPart", "FxFlarecool3iningbrain"));
            p18.emit(p18.scene("cam", "CamPart", "Carry", "Bfx4"));
        end
    },
    {
        frame = 424,

        run = function(p19) -- Line: 130, Name: run
            p19.emit(p19.scene("cam", "CamPart", "Fx4"));
        end
    },
    {
        frame = 607,

        run = function(p20) -- Line: 136, Name: run
            p20.emit(p20.scene("DioCut", "SupperBrokenArm"));
            p20.emit(p20.scene("cam", "CamPart", "Carry", "Bfx5"));
            p20.emit(p20.scene("DioCut", "OHLY"));
        end
    },
    {
        frame = 695,

        run = function(p21) -- Line: 144, Name: run
            p21.icles(p21.scene("DioCut", "GroundBreaker"));
        end
    },
    {
        frame = 699,

        run = function(p22) -- Line: 150, Name: run
            p22.emit(p22.scene("DioCut", "TapFloor"));
        end
    },
    {
        frame = 771,

        run = function(p23) -- Line: 156, Name: run
            p23.emit(p23.scene("DioCut", "Spinmoment"));
            p23.emit(p23.scene("DioCut", "Salmon"));
        end
    },
    {
        frame = 809,

        run = function(p24) -- Line: 163, Name: run
            p24.emit(p24.scene("DioCut", "HAHAHA"));
            p24.emit(p24.scene("cam", "CamPart", "FxFlarecool5"));
        end
    },
    {
        frame = 810,

        run = function(p25) -- Line: 170, Name: run
            p25.icles(p25.scene("DioCut", "Flip"));
        end
    },
    {
        frame = 889,

        run = function(p26) -- Line: 176, Name: run
            p26.emit(p26.scene("DioCut", "Spinmoment"));
            p26.emit(p26.scene("cam", "CamPart", "Carry", "Bfx6"));
        end
    },
    {
        frame = 924,

        run = function(p27) -- Line: 183, Name: run
            p27.icles(p27.scene("DioCut", "Flip2"));
        end
    },
    {
        frame = 925,

        run = function(p28) -- Line: 189, Name: run
            p28.emit(p28.scene("DioCut", "POSE"));
            p28.emit(p28.scene("cam", "CamPart", "Fx5"));
        end
    }
};