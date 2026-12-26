-- ModuleScript: Spin
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Tweens/Spin

-- Decompiled with Potassium's decompiler.

local Shared = require(script.Parent.Parent:WaitForChild("Shared"));
local TimeUtils = Shared.TimeUtils;
local MoveBatch = Shared.MoveBatch;
local v1 = {};
local u2 = {};
local u3 = {};
local u4 = nil;

local function Step(p5: number) -- Line: 16
    -- upvalues: u2 (copy), u3 (copy), MoveBatch (copy), u4 (ref)
    for i, v in u2 do
        if i.Parent == nil then
            u2[i] = nil;
            u3[i] = nil;
        elseif u3[i] then
            i:PivotTo(i:GetPivot() * CFrame.Angles(0, math.rad(v * p5), 0));
        else
            MoveBatch.Push(i, i.CFrame * CFrame.Angles(0, math.rad(v * p5), 0));
        end;
    end;

    if next(u2) ~= nil then
        return nil;
    end;

    u4 = nil;

    return false;
end;

local function Remove(p6: userdata) -- Line: 36
    -- upvalues: u2 (copy), u3 (copy)
    u2[p6] = nil;
    u3[p6] = nil;
end;

function v1.Start(u7: userdata, p8: number) -- Line: 41
    -- upvalues: u3 (copy), u2 (copy), u4 (ref), TimeUtils (copy), Step (copy)
    u3[u7] = u7:IsA("Model");
    u2[u7] = p8;

    if not u4 then
        u4 = TimeUtils.Schedule(Step);
    end;

    local u9 = false;

    return {
        Destroy = function(p10) -- Line: 50, Name: Destroy
            -- upvalues: u9 (ref), u7 (copy), u2 (ref), u3 (ref)
            if u9 then
                return;
            end;

            u9 = true;
            local v11 = u7;
            u2[v11] = nil;
            u3[v11] = nil;
        end,

        IsAlive = function(p12) -- Line: 55, Name: IsAlive
            -- upvalues: u9 (ref), u2 (ref), u7 (copy)
            return not u9 and u2[u7] ~= nil;
        end
    };
end;

function v1.Stop(p13: userdata) -- Line: 61
    -- upvalues: u2 (copy), u3 (copy)
    u2[p13] = nil;
    u3[p13] = nil;
end;

function v1.StopAll() -- Line: 65
    -- upvalues: u2 (copy), u3 (copy)
    table.clear(u2);
    table.clear(u3);
end;

return v1;