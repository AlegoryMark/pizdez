-- ModuleScript: CameraShakePresets
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Nuclear/Effectv2b2/Modules/CameraShaker/CameraShakePresets

-- Decompiled with Potassium's decompiler.

local CameraShakeInstance = require(script.Parent.CameraShakeInstance);
local u11 = {
    Bump = function() -- Line: 26, Name: Bump
        -- upvalues: CameraShakeInstance (copy)
        local v1 = CameraShakeInstance.new(2.5, 4, 0.1, 0.75);
        v1.PositionInfluence = Vector3.new(0.15, 0.15, 0.15);
        v1.RotationInfluence = Vector3.new(1, 1, 1);

        return v1;
    end,

    Explosion = function() -- Line: 36, Name: Explosion
        -- upvalues: CameraShakeInstance (copy)
        local v2 = CameraShakeInstance.new(5, 10, 0, 1);
        v2.PositionInfluence = Vector3.new(0.25, 0.25, 0.25);
        v2.RotationInfluence = Vector3.new(4, 1, 1);

        return v2;
    end,

    BigExplosion = function() -- Line: 43, Name: BigExplosion
        -- upvalues: CameraShakeInstance (copy)
        local v3 = CameraShakeInstance.new(15, 25, 0, 1);
        v3.PositionInfluence = Vector3.new(0.25, 0.25, 0.25);
        v3.RotationInfluence = Vector3.new(10, 1, 1);

        return v3;
    end,

    ExplosionFast = function() -- Line: 50, Name: ExplosionFast
        -- upvalues: CameraShakeInstance (copy)
        local v4 = CameraShakeInstance.new(10, 15, 0, 0.3);
        v4.PositionInfluence = Vector3.new(0.25, 0.25, 0.25);
        v4.RotationInfluence = Vector3.new(4, 1, 1);

        return v4;
    end,

    SmallFastExplosion = function() -- Line: 57, Name: SmallFastExplosion
        -- upvalues: CameraShakeInstance (copy)
        local v5 = CameraShakeInstance.new(5, 15, 0, 0.2);
        v5.PositionInfluence = Vector3.new(0.15, 0.15, 0.15);
        v5.RotationInfluence = Vector3.new(5, 1, 1);

        return v5;
    end,

    Earthquake = function() -- Line: 65, Name: Earthquake
        -- upvalues: CameraShakeInstance (copy)
        local v6 = CameraShakeInstance.new(0.6, 3.5, 2, 10);
        v6.PositionInfluence = Vector3.new(0.25, 0.25, 0.25);
        v6.RotationInfluence = Vector3.new(1, 1, 4);

        return v6;
    end,

    BadTrip = function() -- Line: 75, Name: BadTrip
        -- upvalues: CameraShakeInstance (copy)
        local v7 = CameraShakeInstance.new(10, 0.15, 5, 10);
        v7.PositionInfluence = Vector3.new(0, 0, 0.15);
        v7.RotationInfluence = Vector3.new(2, 1, 4);

        return v7;
    end,

    HandheldCamera = function() -- Line: 85, Name: HandheldCamera
        -- upvalues: CameraShakeInstance (copy)
        local v8 = CameraShakeInstance.new(1, 0.25, 5, 10);
        v8.PositionInfluence = Vector3.new(0, 0, 0);
        v8.RotationInfluence = Vector3.new(1, 0.5, 0.5);

        return v8;
    end,

    Vibration = function() -- Line: 95, Name: Vibration
        -- upvalues: CameraShakeInstance (copy)
        local v9 = CameraShakeInstance.new(1, 20, 1, 4);
        v9.PositionInfluence = Vector3.new(4, 2, 5);
        v9.RotationInfluence = Vector3.new(3, 2, 4);

        return v9;
    end,

    RoughDriving = function() -- Line: 105, Name: RoughDriving
        -- upvalues: CameraShakeInstance (copy)
        local v10 = CameraShakeInstance.new(1, 2, 1, 1);
        v10.PositionInfluence = Vector3.new(0, 0, 0);
        v10.RotationInfluence = Vector3.new(1, 1, 1);

        return v10;
    end
};

return setmetatable({}, {
    __index = function(p12, p13) -- Line: 117, Name: __index
        -- upvalues: u11 (copy)
        local v14 = u11[p13];

        if type(v14) == "function" then
            return v14();
        end;

        error("No preset found with index \"" .. p13 .. "\"");
    end
});