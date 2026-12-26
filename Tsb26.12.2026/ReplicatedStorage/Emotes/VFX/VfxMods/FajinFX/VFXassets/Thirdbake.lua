-- ModuleScript: Thirdbake
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/FajinFX/VFXassets/Thirdbake

-- Decompiled with Potassium's decompiler.

return function(p1, u2: userdata?) -- Line: 3
    if p1 then
        if typeof(p1) == "Vector3" then
            p1 = CFrame.new(p1);
        elseif typeof(p1) ~= "CFrame" then
            p1 = nil;
        end;
    end;

    if not u2 then
        u2 = workspace:FindFirstChild("MeshCache");

        if not u2 then
            u2 = Instance.new("Folder");
            u2.Name = "MeshCache";
            u2.Parent = workspace;
        end;
    end;

    local u3 = p1 or CFrame.new(0, 0, 0);
    local FajinFX = game.ReplicatedStorage.Emotes.VFX.VfxMods.FajinFX;
    local v4 = {
        ForwardWind1 = FajinFX.VFXassets.BeamFireMeshes.ForwardWind1,
        ForwardWind2 = FajinFX.VFXassets.BeamFireMeshes.ForwardWind2,
        Ringwind = FajinFX.VFXassets.BeamFireMeshes.Ringwind,
        Whitering = FajinFX.VFXassets.BeamFireMeshes.Whitering,
        ForwardSharp = FajinFX.VFXassets.BeamFireMeshes.ForwardSharp,
        SidesOutmulti = FajinFX.VFXassets.BeamFireMeshes.SidesOutmulti,
        ReverseBulletWind = FajinFX.VFXassets.BeamFireMeshes.ReverseBulletWind,
        cylwind = FajinFX.VFXassets.BeamFireMeshes.cylwind,
        ForwardWind3 = FajinFX.VFXassets.BeamFireMeshes.ForwardWind3,
        BlackLines = FajinFX.VFXassets.BeamFireMeshes.BlackLines,
        Darkthing = FajinFX.VFXassets.BeamFireMeshes.Darkthing,
        blackconewindforward = FajinFX.VFXassets.BeamFireMeshes.blackconewindforward,
        benwind = FajinFX.VFXassets.BeamFireMeshes.benwind
    };
    local v5 = {
        [v4.SidesOutmulti] = {
            General = {
                Tween_Duration = 0.3,
                Transparency = 0,
                Offset = CFrame.new(-0.0000615987447, -7.86534474e-6, 46.5763512, 1, 0, 0, 0, 0, 1, -0, -1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(0.001, 115, 0.001),
                    Transparency = 0,
                    CFrame = u3 * CFrame.new(-0.0000615987447, -7.86534474e-6, 1.50235808, 1, 0, 0, 0, 0, 1, -0, -1, 0),
                    Color = Color3.new(1, 0.494118, 0.494118)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        },
        [v4.ForwardSharp] = {
            General = {
                Tween_Duration = 0.3,
                Transparency = 0,
                Offset = CFrame.new(-0.0000615987447, -7.86534474e-6, 49.2581139, -1, 0, 0, 0, 0, 1, 0, 1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(0.001, 110, 0.001),
                    Transparency = 0,
                    CFrame = u3 * CFrame.new(-0.0000615987447, -7.86534474e-6, 6.37729025, -1, 0, 0, 0, 0, 1, 0, 1, 0),
                    Color = Color3.new(1, 0.486275, 0.45098)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Circular
                }
            }
        },
        [v4.ForwardWind3] = {
            General = {
                Tween_Duration = 2.5,
                Transparency = 0,
                Offset = CFrame.new(-0.0000522556111, 0.000152079534, 47.8238602, 1, -0, 0, 0, 0, -1, -0, 1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(46.05156, 117.20247, 23.02578),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(
                        -0.000113409449,
                        0.000151830609,
                        -12.3958445,
                        -0.998298287,
                        0,
                        0.0583154038,
                        0.0583154038,
                        0,
                        0.998298287,
                        0,
                        1,
                        -0
                    ),
                    Color = Color3.new(0.639216, 0.635294, 0.647059)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Circular
                }
            },
            Mesh = {
                Property = {
                    Offset = Vector3.new(0, 0, 0),
                    Scale = Vector3.new(11.512891, 117.20246, 11.512891),
                    VertexColor = Vector3.new(1, 1, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            },
            Decal = {
                Property = {
                    Transparency = 1,
                    Color3 = Color3.new(1.17647, 1.17647, 1.17647)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        },
        [v4.BlackLines] = {
            General = {
                Tween_Duration = 1,
                Transparency = 0,
                Offset = CFrame.new(-0.0000615987447, -7.86534474e-6, 42.9908867, -1, 0, 0, 0, 0, 1, 0, 1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(9.801126, 89.6492, 9.25),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(0, 0, -10.309124, 0.994982183, -0, -0.100052647, -0.100052647, 0, -0.994982183, 0, 1, 0),
                    Color = Color3.new(0, 0, 0)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        },
        [v4.ForwardWind1] = {
            General = {
                Tween_Duration = 0.3,
                Transparency = 0,
                Offset = CFrame.new(-0.0000615987447, -7.86534474e-6, 53.6304359, 1, -0, 0, 0, 0, -1, -0, 1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(15.574091, 55.700577, 15.574091),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(-0.0000615987447, -7.86534474e-6, -10.9642248, 1, -0, 0, 0, 0, -1, -0, 1, 0),
                    Color = Color3.new(0.862745, 0.862745, 0.862745)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        },
        [v4.ForwardWind2] = {
            General = {
                Tween_Duration = 1.2,
                Transparency = 0.5,
                Offset = CFrame.new(-0.0000522556111, 0.000152079534, 47.8238602, 1, -0, 0, 0, 0, -1, -0, 1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(37.475513, 98.0789, 18.737757),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(
                        -0.000113409449,
                        0.000151830609,
                        -2.83416128,
                        -0.998298287,
                        0,
                        0.0583154038,
                        0.0583154038,
                        0,
                        0.998298287,
                        0,
                        1,
                        -0
                    ),
                    Color = Color3.new(0.639216, 0.635294, 0.647059)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            },
            Mesh = {
                Property = {
                    Offset = Vector3.new(0, 0, 0),
                    Scale = Vector3.new(9.368878, 98.078896, 9.368878),
                    VertexColor = Vector3.new(1, 1, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            },
            Decal = {
                Property = {
                    Transparency = 1,
                    Color3 = Color3.new(1.96078, 1.96078, 1.96078)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        },
        [v4.ReverseBulletWind] = {
            General = {
                Tween_Duration = 3,
                Transparency = 0.5,
                Offset = CFrame.new(0.0000102329568, 0.000175177716, 54.8037262, -1, 0, 0, 0, 0, -1, 0, -1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(80.843216, 90.328926, 40.421608),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(
                        -0.000289529911,
                        0.000276754814,
                        9.79107857,
                        -0.998298287,
                        0,
                        -0.0583153144,
                        0.0583153144,
                        0,
                        -0.998298287,
                        0,
                        -1,
                        0
                    ),
                    Color = Color3.new(0.639216, 0.635294, 0.647059)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            },
            Mesh = {
                Property = {
                    Offset = Vector3.new(0, 0, 0),
                    Scale = Vector3.new(20.210804, 90.32891, 20.210804),
                    VertexColor = Vector3.new(1, 1, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            },
            Decal = {
                Property = {
                    Transparency = 1,
                    Color3 = Color3.new(1.96078, 1.96078, 1.96078)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        },
        [v4.cylwind] = {
            General = {
                Tween_Duration = 3,
                Transparency = 0.9,
                Offset = CFrame.new(0.0000100105008, 0.000171369509, 57.5400505, -1, 0, 0, 0, 0, -1, 0, -1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(74.62338, 29.593338, 37.31169),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(
                        0.0000709418819,
                        0.000167810213,
                        35.0434952,
                        0.923879564,
                        0,
                        -0.382683396,
                        0.382683426,
                        0,
                        0.923879564,
                        -0,
                        -1,
                        0
                    ),
                    Color = Color3.new(0.639216, 0.635294, 0.647059)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            },
            Mesh = {
                Property = {
                    Offset = Vector3.new(0, 0, 0),
                    Scale = Vector3.new(18.655846, 29.593338, 18.655846),
                    VertexColor = Vector3.new(1, 1, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            },
            Decal = {
                Property = {
                    Transparency = 1,
                    Color3 = Color3.new(2.7451, 2.7451, 2.7451)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        },
        [v4.benwind] = {
            General = {
                Tween_Duration = 2,
                Transparency = 0.8,
                Offset = CFrame.new(-0.0000615987447, -7.86534474e-6, 43.4373665, -1, 0, 0, 0, 0, 1, 0, 1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(33.193832, 20.746803, 31.054735),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(0, 0, -7.29210377, 0.994982183, -0, -0.100052647, -0.100052647, 0, -0.994982183, 0, 1, 0),
                    Color = Color3.new(0.666667, 0.666667, 0.666667)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        },
        [v4.Whitering] = {
            General = {
                Tween_Duration = 0.3,
                Transparency = 0,
                Offset = CFrame.new(-0.0000615987447, -7.86534474e-6, 51.8807373, 1, -0, 0, 0, 0, -1, -0, 1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(53.310646, 0.060653687, 53.310646),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(-0.0000615987447, -7.86534474e-6, -32.4943428, 1, -0, 0, 0, 0, -1, -0, 1, 0),
                    Color = Color3.new(0.862745, 0.862745, 0.862745)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        },
        [v4.blackconewindforward] = {
            General = {
                Tween_Duration = 1,
                Transparency = 0,
                Offset = CFrame.new(9.34313448e-6, 0.000159944873, 59.0614738, -1, 0, 0, 0, 0, -1, 0, -1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(55.299877, 61.788467, 27.649939),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(
                        -0.000291309552,
                        0.000246289128,
                        -4.47888422,
                        0.968822122,
                        0,
                        -0.247757688,
                        0.247757703,
                        0,
                        0.968822122,
                        -0,
                        -1,
                        0
                    ),
                    Color = Color3.new(0.639216, 0.635294, 0.647059)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Cubic
                }
            },
            Mesh = {
                Property = {
                    Offset = Vector3.new(0, 0, 0),
                    Scale = Vector3.new(13.824969, 61.78846, 13.824969),
                    VertexColor = Vector3.new(1, 1, 1)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Cubic
                }
            },
            Decal = {
                Property = {
                    Transparency = 1,
                    Color3 = Color3.new(0, 0, 0)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Cubic
                }
            }
        },
        [v4.Darkthing] = {
            General = {
                Tween_Duration = 1,
                Transparency = 0,
                Offset = CFrame.new(-0.0000613762895, -4.05713308e-6, 50.2335739, 1, -0, 0, 0, 0, -1, -0, 1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(7.382347, 88.02216, 7.23744),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(
                        -0.0000613762895,
                        -4.05713308e-6,
                        2.62205458,
                        -0.999110639,
                        0,
                        -0.0421653204,
                        -0.0421653241,
                        0,
                        0.999110639,
                        0,
                        1,
                        0
                    ),
                    Color = Color3.new(0, 0, 0)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Exponential
                }
            }
        },
        [v4.Ringwind] = {
            General = {
                Tween_Duration = 3,
                Transparency = 0.8,
                Offset = CFrame.new(-0.0000615987447, -7.86534474e-6, 50.2721329, 1, -0, 0, 0, 0, -1, -0, 1, 0)
            },
            BasePart = {
                Property = {
                    Size = Vector3.new(105.912964, 20.700195, 99.08765),
                    Transparency = 1,
                    CFrame = u3 * CFrame.new(
                        -4.44911166e-7,
                        -7.61642241e-6,
                        60.6463432,
                        -0.966957271,
                        0,
                        0.254938602,
                        0.254938602,
                        0,
                        0.966957271,
                        0,
                        1,
                        -0
                    ),
                    Color = Color3.new(0.862745, 0.862745, 0.862745)
                },
                Tween = {
                    Easing_Direction = Enum.EasingDirection.Out,
                    Easing_Style = Enum.EasingStyle.Quart
                }
            }
        }
    };

    for i, v in pairs(v5) do
        if i and i:FindFirstChild("Start") then
            task.spawn(function() -- Line: 450, Name: Emit
                -- upvalues: i (copy), v (copy), u3 (copy), u2 (ref)
                local u6 = i.Start:Clone();
                task.delay(10, function() -- Line: 452
                    -- upvalues: u6 (copy)
                    if u6 and u6.Parent then
                        u6:Destroy("");
                    end;
                end);
                u6.Name = i.Name;
                u6.Transparency = v.General.Transparency;

                if u6:FindFirstChildOfClass("Decal") then
                    u6:FindFirstChildOfClass("Decal").Transparency = v.General.Transparency;
                    u6.Transparency = 1;
                end;

                u6.Anchored = true;
                u6.CanCollide = false;
                u6.CanQuery = false;
                u6.CanTouch = false;
                u6.Locked = true;
                u6.CFrame = u3 * v.General.Offset;
                u6.Parent = u2;
                game:GetService("TweenService"):Create(u6, TweenInfo.new(v.General.Tween_Duration, v.BasePart.Tween.Easing_Style, v.BasePart.Tween.Easing_Direction), v.BasePart.Property):Play();

                if v.Decal then
                    game:GetService("TweenService"):Create(u6:FindFirstChildOfClass("Decal"), TweenInfo.new(v.General.Tween_Duration, v.Decal.Tween.Easing_Style, v.Decal.Tween.Easing_Direction), v.Decal.Property):Play();
                end;

                if v.Mesh then
                    game:GetService("TweenService"):Create(u6:FindFirstChildOfClass("SpecialMesh"), TweenInfo.new(v.General.Tween_Duration, v.Mesh.Tween.Easing_Style, v.Mesh.Tween.Easing_Direction), v.Mesh.Property):Play();
                end;

                task.delay(v.General.Tween_Duration, u6.Destroy, u6);
            end);
        end;
    end;
end;