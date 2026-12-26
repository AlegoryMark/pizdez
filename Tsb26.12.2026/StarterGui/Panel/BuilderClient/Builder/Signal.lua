-- ModuleScript: Signal
-- Path: StarterGui/Panel/BuilderClient/Builder/Signal

-- Decompiled with Potassium's decompiler.

return function() -- Line: 2
    local BindableEvent = Instance.new("BindableEvent");
    local v5 = {
        Connect = function(p1, p2) -- Line: 5, Name: Connect
            -- upvalues: BindableEvent (copy)
            BindableEvent.Event:Connect(p2);
        end,

        Fire = function(p3, ...) -- Line: 8, Name: Fire
            -- upvalues: BindableEvent (copy)
            BindableEvent:Fire(...);
        end,

        Wait = function(p4, ...) -- Line: 11, Name: Wait
            -- upvalues: BindableEvent (copy)
            return BindableEvent.Event:Wait();
        end,

        Object = BindableEvent
    };
    local Fire = v5.Fire;
    local Wait = v5.Wait;
    v5.connect = v5.Connect;
    v5.fire = Fire;
    v5.wait = Wait;

    return v5;
end;