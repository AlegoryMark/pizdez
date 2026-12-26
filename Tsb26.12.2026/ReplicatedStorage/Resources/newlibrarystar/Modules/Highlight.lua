-- ModuleScript: Highlight
-- Path: ReplicatedStorage/Resources/newlibrarystar/Modules/Highlight

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");

return {
    tween = function(p1: userdata, p2, p3, p4: number?, p5: any, p6: string?, p7: number?) -- Line: 7, Name: tween
        -- upvalues: TweenService (copy), Debris (copy)
        local v8 = p4 or 1;
        local Highlight = Instance.new("Highlight");
        Highlight.Adornee = p1;
        Highlight.DepthMode = p5 or Enum.HighlightDepthMode.Occluded;
        Highlight.FillColor = p2 or Color3.new(1, 1, 1);
        Highlight.OutlineColor = p3 or Color3.new(1, 1, 1);
        Highlight.OutlineTransparency = 0;
        local v9, v10;

        if p6 == "Out" then
            v9 = 1;
            v10 = 0;
        else
            v9 = p7 or 0;
            v10 = 1;
        end;

        Highlight.FillTransparency = v9;
        Highlight.OutlineTransparency = v9;
        Highlight.Parent = p1;
        TweenService:Create(Highlight, TweenInfo.new(v8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            FillTransparency = v10,
            OutlineTransparency = v10
        }):Play();
        Debris:AddItem(Highlight, v8);

        return Highlight;
    end,

    pulse = function(p11: userdata, p12, p13, p14: number?, p15: any, p16: number?, p17: number?, p18: number?) -- Line: 23, Name: pulse
        -- upvalues: TweenService (copy), Debris (copy)
        local Highlight = Instance.new("Highlight");
        Highlight.Adornee = p11;
        Highlight.DepthMode = p15 or Enum.HighlightDepthMode.Occluded;
        Highlight.FillColor = p12 or Color3.new(1, 1, 1);
        Highlight.OutlineColor = p13 or Color3.new(1, 1, 1);
        local u19 = p14 or 0.5;
        local u20 = p17 or 0;
        local u21 = p18 or 1;
        Highlight.FillTransparency = u20;
        Highlight.OutlineTransparency = u20;
        Highlight.Parent = p11;
        local TweenInfo_new_ret = TweenInfo.new(u19, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local TweenInfo_new_ret2 = TweenInfo.new(u19, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
        local u22 = 0;
        local u23 = p16 or 0;

        local function pulseOnce() -- Line: 34
            -- upvalues: TweenService (ref), Highlight (copy), TweenInfo_new_ret (copy), u21 (copy), u19 (copy), TweenInfo_new_ret2 (copy), u20 (copy), u22 (ref), u23 (copy), pulseOnce (copy), Debris (ref)
            TweenService:Create(Highlight, TweenInfo_new_ret, {
                FillTransparency = u21,
                OutlineTransparency = u21
            }):Play();
            task.wait(u19);
            TweenService:Create(Highlight, TweenInfo_new_ret2, {
                FillTransparency = u20,
                OutlineTransparency = u20
            }):Play();
            task.wait(u19);
            u22 = u22 + 1;

            if u23 == 0 or u22 < u23 then
                task.spawn(pulseOnce);

                return;
            end;

            Debris:AddItem(Highlight, 0.1);
        end;

        task.spawn(pulseOnce);

        return Highlight;
    end,

    flash = function(p24: userdata, p25, p26, p27: number?, p28: number?, p29: any, p30: number?) -- Line: 44, Name: flash
        -- upvalues: Debris (copy), TweenService (copy)
        local Highlight = Instance.new("Highlight");
        Highlight.Adornee = p24;
        Highlight.DepthMode = p29 or Enum.HighlightDepthMode.Occluded;
        Highlight.FillColor = p25 or Color3.new(1, 1, 1);
        Highlight.OutlineColor = p26 or Color3.new(1, 1, 1);
        Highlight.FillTransparency = p30 or 0;
        Highlight.OutlineTransparency = p30 or 0;
        Highlight.Parent = p24;
        local u31 = (p28 or 0.1) / 2;
        local u32 = p27 or 1;
        local TweenInfo_new_ret = TweenInfo.new(u31, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local TweenInfo_new_ret2 = TweenInfo.new(u31, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        local os_clock_ret = os.clock();

        local function loop() -- Line: 55
            -- upvalues: os_clock_ret (copy), u32 (copy), Debris (ref), Highlight (copy), TweenService (ref), TweenInfo_new_ret (copy), u31 (copy), TweenInfo_new_ret2 (copy), loop (copy)
            if u32 <= os.clock() - os_clock_ret then
                Debris:AddItem(Highlight, 0.1);

                return;
            end;

            TweenService:Create(Highlight, TweenInfo_new_ret, {
                FillTransparency = Highlight.FillTransparency,
                OutlineTransparency = Highlight.OutlineTransparency
            }):Play();
            task.wait(u31);
            TweenService:Create(Highlight, TweenInfo_new_ret2, {
                FillTransparency = 1,
                OutlineTransparency = 1
            }):Play();
            task.wait(u31);
            task.spawn(loop);
        end;

        task.spawn(loop);
        Debris:AddItem(Highlight, u32 + 0.5);

        return Highlight;
    end
};