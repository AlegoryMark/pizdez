-- ModuleScript: ArchQuake
-- Path: ReplicatedStorage/RaceGame/KartShared/ArchQuake

-- Decompiled with Potassium's decompiler.

local u1 = workspace:FindFirstChild("RaceWorld") or (game:GetService("ReplicatedStorage"):FindFirstChild("RaceWorld") or workspace:WaitForChild("RaceWorld"));
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local Course = require(script.Parent:WaitForChild("Course"));
local u2 = {};
local u3 = { "Stage", "Rock", "Snow", "Deep snow" };
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = (-1 / 0);

function u2.places() -- Line: 16
    -- upvalues: u7 (ref), u6 (ref), u5 (ref), u1 (copy), Course (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret - u7 < 2 then
        return u6;
    end;

    u7 = os_clock_ret;

    if not (u5 and u5:IsDescendantOf(workspace)) then
        u5 = u1:FindFirstChild("Arch quake", true);
    end;

    u6 = nil;
    local v8 = u5 and u5:FindFirstChild("Start");
    local v9 = u5 and u5:FindFirstChild("LookAt");
    local v10 = u5 and u5:FindFirstChild("RocksFrom");
    local v11 = u5 and u5:FindFirstChild("RocksTo");

    if not (v8 and (v9 and (v10 and (v11 and Course.length() > 0)))) then
        return nil;
    end;

    local function foot(p12) -- Line: 32
        return p12.Position - Vector3.new(0, p12.Size.Y / 2, 0);
    end;

    u6 = {
        start = Course.locate(v8.Position - Vector3.new(0, v8.Size.Y / 2, 0)),
        from = Course.locate(v10.Position - Vector3.new(0, v10.Size.Y / 2, 0)),
        to = Course.locate(v11.Position - Vector3.new(0, v11.Size.Y / 2, 0)),
        lookAt = v9.Position,
        height = (v10.Size.Y + v11.Size.Y) / 2,
        middle = (v10.Position + v11.Position) / 2,
        model = u5
    };

    return u6;
end;

function u2.fall(p13, p14, p15) -- Line: 47
    -- upvalues: KartConfig (copy)
    local math_max_ret = math.max(p13.Y - p14.Y - p15 * 0.2, 1);

    return math_max_ret, math.sqrt(math_max_ret * 2 / KartConfig.RockGravity);
end;

function u2.groundParams() -- Line: 52
    -- upvalues: u2 (copy), u4 (ref), u3 (copy)
    local v16 = u2.places();

    if not u4 and v16 then
        local v17 = {};

        for _, v in u3 do
            table.insert(v17, v16.model.Parent:FindFirstChild(v));
        end;

        u4 = RaycastParams.new();
        u4.FilterType = Enum.RaycastFilterType.Include;
        u4.FilterDescendantsInstances = #v17 <= 0 and { v16.model.Parent } or v17;
    end;

    return u4;
end;

return u2;