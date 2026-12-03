-- WINDOW RULES

-- USER APPS
hl.window_rule({ match = { class = "^(helium)$" },                                 float = true })
hl.window_rule({ match = { class = "^(helium)$" },                                 size = { "(monitor_w*0.9)", "(monitor_h*0.85)" } })

hl.window_rule({ match = { class = "^(firefox)$" },                                float = true })
hl.window_rule({ match = { class = "^(firefox)$" },                                size = { "(monitor_w*0.9)", "(monitor_h*0.85)" } })

hl.window_rule({ match = { class = "^(librewolf)$" },                              float = true })
hl.window_rule({ match = { class = "^(librewolf)$" },                              size = { "(monitor_w*0.9)", "(monitor_h*0.85)" } })

hl.window_rule({ match = { title = "^(Gapless)$" },                                float = true })
hl.window_rule({ match = { title = "^(Gapless)$" },                                size = { "(monitor_w*0.25)", "(monitor_h*0.85)" } })

hl.window_rule({ match = { class = "^(nwg-look)$" },                               float = true })
hl.window_rule({ match = { class = "^(nwg-look)$" },                               size = { "(monitor_w*0.55)", "(monitor_h*0.65)" } })

hl.window_rule({ match = { class = "^(qt6ct)$" },                                  float = true })
hl.window_rule({ match = { class = "^(qt6ct)$" },                                  size = { "(monitor_w*0.5)", "(monitor_h*0.6)" } })

hl.window_rule({ match = { class = "^(qt5ct)$" },                                  float = true })
hl.window_rule({ match = { class = "^(qt5ct)$" },                                  size = { "(monitor_w*0.5)", "(monitor_h*0.6)" } })

hl.window_rule({ match = { class = "^(blueman-manager)$" },                        float = true })
hl.window_rule({ match = { class = "^(blueman-manager)$" },                        size = { "(monitor_w*0.5)", "(monitor_h*0.6)" } })

hl.window_rule({ match = { class = "^(gnome-disks)$" },                            float = true })
hl.window_rule({ match = { class = "^(gnome-disks)$" },                            size = { "(monitor_w*0.5)", "(monitor_h*0.6)" } })

-- BLUR
hl.window_rule({ match = { class = "^()$", title = "^()$" },                      no_blur = true })
hl.window_rule({ match = { class = ".*" },                                         no_blur = true })

-- FLOATING
hl.window_rule({ match = { title = "^(Open File)(.*)$" },                         center = true })
hl.window_rule({ match = { title = "^(Open File)(.*)$" },                         float = true })
hl.window_rule({ match = { title = "^(Select a File)(.*)$" },                     center = true })
hl.window_rule({ match = { title = "^(Select a File)(.*)$" },                     float = true })
hl.window_rule({ match = { title = "^(Choose wallpaper)(.*)$" },                  center = true })
hl.window_rule({ match = { title = "^(Choose wallpaper)(.*)$" },                  float = true })
hl.window_rule({ match = { title = "^(Choose wallpaper)(.*)$" },                  size = { "(monitor_w*0.60)", "(monitor_h*0.65)" } })
hl.window_rule({ match = { title = "^(Open Folder)(.*)$" },                       center = true })
hl.window_rule({ match = { title = "^(Open Folder)(.*)$" },                       float = true })
hl.window_rule({ match = { title = "^(Select the mod file to import)(.*)$" },     center = true })
hl.window_rule({ match = { title = "^(Select the mod file to import)(.*)$" },     float = true })
hl.window_rule({ match = { title = "^(Save As)(.*)$" },                           center = true })
hl.window_rule({ match = { title = "^(Save As)(.*)$" },                           float = true })
hl.window_rule({ match = { title = "^(Library)(.*)$" },                           center = true })
hl.window_rule({ match = { title = "^(Library)(.*)$" },                           float = true })
hl.window_rule({ match = { title = "^(File Upload)(.*)$" },                       center = true })
hl.window_rule({ match = { title = "^(File Upload)(.*)$" },                       float = true })
hl.window_rule({ match = { title = "^(.*)(wants to save)$" },                     center = true })
hl.window_rule({ match = { title = "^(.*)(wants to save)$" },                     float = true })
hl.window_rule({ match = { title = "^(.*)(wants to open)$" },                     center = true })
hl.window_rule({ match = { title = "^(.*)(wants to open)$" },                     float = true })
hl.window_rule({ match = { class = "^(blueberry\\.py)$" },                        float = true })
hl.window_rule({ match = { class = "^(guifetch)$" },                              float = true })
hl.window_rule({ match = { class = "^(pavucontrol-qt)$" },                        float = true })
hl.window_rule({ match = { class = "^(pavucontrol-qt)$" },                        size = { "(monitor_w*0.45)", "(monitor_h*0.45)" } })
hl.window_rule({ match = { class = "^(pavucontrol-qt)$" },                        center = true })
hl.window_rule({ match = { class = "^(org.pulseaudio.pavucontrol-qt)$" },         float = true })
hl.window_rule({ match = { class = "^(org.pulseaudio.pavucontrol-qt)$" },         size = { "(monitor_w*0.45)", "(monitor_h*0.45)" } })
hl.window_rule({ match = { class = "^(org.pulseaudio.pavucontrol-qt)$" },         center = true })
hl.window_rule({ match = { class = "^(nm-connection-editor)$" },                  float = true })
hl.window_rule({ match = { class = "^(nm-connection-editor)$" },                  size = { "(monitor_w*0.45)", "(monitor_h*0.45)" } })
hl.window_rule({ match = { class = "^(nm-connection-editor)$" },                  center = true })
hl.window_rule({ match = { class = ".*plasmawindowed.*" },                        float = true })
hl.window_rule({ match = { class = "kcm_.*" },                                     float = true })
hl.window_rule({ match = { class = ".*bluedevilwizard" },                         float = true })
hl.window_rule({ match = { title = ".*Welcome" },                                 float = true })
hl.window_rule({ match = { title = ".*Shell conflicts.*" },                       float = true })
hl.window_rule({ match = { class = "org.freedesktop.impl.portal.desktop.kde" },    float = true })
hl.window_rule({ match = { class = "org.freedesktop.impl.portal.desktop.kde" },    size = { "(monitor_w*0.60)", "(monitor_h*0.65)" } })
hl.window_rule({ match = { class = "^(Zotero)$" },                                float = true })
hl.window_rule({ match = { class = "^(Zotero)$" },                                size = { "(monitor_w*0.45)", "(monitor_h*0.45)" } })

-- MOVE
hl.window_rule({ match = { title = "^(Copying — Dolphin)$" },                     move = { 40, 80 } })

-- TILING
hl.window_rule({ match = { class = ".*" },                                        suppress_event = "maximize" })
hl.window_rule({ match = { class = "^dev\\.warp\\.Warp$" },                       tile = true })

-- PIP
hl.window_rule({ match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" }, float = true })
hl.window_rule({ match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" }, keep_aspect_ratio = true })
hl.window_rule({ match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" }, move = { "(monitor_w*0.73)", "(monitor_h*0.72)" } })
hl.window_rule({ match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" }, size = { "(monitor_w*0.25)", "(monitor_h*0.25)" } })
hl.window_rule({ match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" }, pin = true })

-- SCREEN SHARING
hl.window_rule({ match = { title = ".*is sharing (a window|your screen).*" },     float = true })
hl.window_rule({ match = { title = ".*is sharing (a window|your screen).*" },     pin = true })
hl.window_rule({ match = { title = ".*is sharing (a window|your screen).*" },     move = { "(monitor_w*.5-window_w*.5)", "(monitor_h-window_h-12)" } })

-- TEARING
hl.window_rule({ match = { title = ".*\\.exe" },                                  immediate = true })
hl.window_rule({ match = { title = ".*minecraft.*" },                             immediate = true })
hl.window_rule({ match = { class = "^(steam_app).*" },                            immediate = true })

-- SHADOW
hl.window_rule({ match = { float = 0 },                                           no_shadow = true })

-- WORKSPACE RULES
hl.workspace_rule({ workspace = "special:special", gaps_out = 30 })

-- LAYER RULES
hl.layer_rule({ match = { namespace = ".*" },                                     xray = true })
hl.layer_rule({ match = { namespace = "walker" },                                 no_anim = true })
hl.layer_rule({ match = { namespace = "selection" },                              no_anim = true })
hl.layer_rule({ match = { namespace = "overview" },                               no_anim = true })
hl.layer_rule({ match = { namespace = "anyrun" },                                 no_anim = true })
hl.layer_rule({ match = { namespace = "indicator.*" },                             no_anim = true })
hl.layer_rule({ match = { namespace = "osk" },                                    no_anim = true })
hl.layer_rule({ match = { namespace = "hyprpicker" },                             no_anim = true })
hl.layer_rule({ match = { namespace = "noanim" },                                 no_anim = true })
hl.layer_rule({ match = { namespace = "gtk-layer-shell" },                        blur = true })
hl.layer_rule({ match = { namespace = "gtk-layer-shell" },                        ignore_alpha = 0 })
hl.layer_rule({ match = { namespace = "launcher" },                               blur = true })
hl.layer_rule({ match = { namespace = "launcher" },                               ignore_alpha = 0.5 })
hl.layer_rule({ match = { namespace = "notifications" },                          blur = true })
hl.layer_rule({ match = { namespace = "notifications" },                          ignore_alpha = 0.69 })
hl.layer_rule({ match = { namespace = "logout_dialog" },                          blur = true })
hl.layer_rule({ match = { namespace = "gtk4-layer-shell" },                       no_anim = true })

-- PERSISTENT WORKSPACES
hl.workspace_rule({ workspace = "1", persistent = true })
hl.workspace_rule({ workspace = "2", persistent = true })
hl.workspace_rule({ workspace = "3", persistent = true })
hl.workspace_rule({ workspace = "4", persistent = true })
hl.workspace_rule({ workspace = "5", persistent = true })
