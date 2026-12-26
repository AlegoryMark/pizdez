-- ModuleScript: TextEffects
-- Path: ReplicatedStorage/Resources/DomainExpansionV2/Modules/TextEffects

-- Decompiled with Potassium's decompiler.

game:GetService("CollectionService");
local RunService = game:GetService("RunService");
local u1 = {
    Effects = {},
    Running = {},

    Wiggle = function() -- Line: 32, Name: Wiggle
    end
};

function u1.animateTexts(p2: number) -- Line: 36
    -- upvalues: u1 (copy), RunService (copy)
    if #u1.Running <= 0 then
        if u1.Connection then
            u1.Connection = nil;
            RunService:UnbindFromRenderStep("ANIMATE_TEXTS");
        end;
    else
        for i = #u1.Running, 1, -1 do
            local v3 = u1.Running[i];
            local v4;

            if v3 then
                v4 = v3.Data.AnimationData.Name;
            else
                v4 = v3;
            end;

            if not (v4 and u1.Effects[v4]) then
                u1.Running[i] = nil;

                return;
            end;

            local v5;

            if v4 and u1.Effects[v4] then
                local v6 = (os.clock() - v3.Data.StartTime) / (v3.Data.AnimationData.Duration or 0.5);
                local math_min_ret = math.min(v6, 1);
                u1.Effects[v4](v3.Instance, math_min_ret, v3.Data.AnimationData, v3.Data);

                if math_min_ret >= 1 then
                    table.remove(u1.Running, i);
                    v5 = i;
                else
                    v5 = i;
                end;
            else
                v5 = i;
            end;
        end;
    end;
end;

function u1.animateText(p7: userdata?, p8: table) -- Line: 67
    -- upvalues: u1 (copy), RunService (copy)
    if not p7:IsA("TextLabel") then
        return;
    end;

    if not u1.Connection then
        u1.Connection = true;
        RunService:BindToRenderStep("ANIMATE_TEXTS", Enum.RenderPriority.Last.Value, u1.animateTexts);
    end;

    local Running = u1.Running;
    local v9 = {
        Enabled = true,
        Instance = p7,
        Data = {
            AnimationData = p8,
            StartTime = os.clock(),
            StartPos = p7.Position,
            StartSize = p7.Size
        }
    };
    table.insert(Running, v9);
end;

function u1.clearTextAnimations(p10: userdata?) -- Line: 94
    -- upvalues: u1 (copy)
    if not p10:IsA("TextLabel") then
        return;
    end;

    for i, v in u1.Running do
        if v.Instance == p10 then
            table.clear(v[i]);
            v[i] = nil;
        end;
    end;
end;

for _, child in script:GetChildren() do
    if child:IsA("ModuleScript") then
        u1.Effects[child.Name] = require(child);
    end;
end;

return u1;