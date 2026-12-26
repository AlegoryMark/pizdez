-- ModuleScript: Client
-- Path: ReplicatedStorage/Resources/DeadlySliceVfx/StickmanFlipbook/Client

-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");
local MRcoolThingsStickman = workspace.SkillsJanuary_2025.MRcoolThingsStickman;
Random.new(3.141592653589793);
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map };
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;

return {
    Fire = function(u1, p2) -- Line: 12
        -- upvalues: MRcoolThingsStickman (copy)
        local Position = p2.Position;
        local _ = p2.GroundPosition;

        if Position then
            task.spawn(function() -- Line: 24
                -- upvalues: MRcoolThingsStickman (ref), Position (copy), u1 (copy)
                math.random(-180, 180);
                local v3 = MRcoolThingsStickman.StickmanFlipbook:Clone();
                v3:PivotTo(Position);
                v3.Parent = workspace.Thrown;
                game.Debris:AddItem(v3, 3);
                local big = v3.big;
                local small = v3.small;
                task.delay(0.01, function() -- Line: 37
                    -- upvalues: u1 (ref), big (copy)
                    u1.Auxillary:MeshFlipbook(big, "StickmanMeshFlipbookThing2Alteredbig", nil, 0.01);
                end);
                u1.Auxillary:MeshFlipbook(small, "StickmanMeshFlipbookThingSmall1", nil, 0.01);
                task.delay(0.15, function() -- Line: 43
                    -- upvalues: small (copy), big (copy)
                    small.Decal.Transparency = 1;
                    big.Decal.Transparency = 1;
                end);
            end);
        end;
    end
};