-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- Quick terminal: kitty flutuante em workspace especial, alternada com SUPER + ALT + T.
-- A tag floating-window dá float + centro + 875x600 (padrão do Omarchy);
-- a tag terminal dá transparência e copiar/colar universais (SUPER+C/V).
local QUICKTERM = "special:quickterm"

o.window("quickterm", { tag = "+floating-window" })
o.window("quickterm", { tag = "+terminal" })

hl.on("workspace.created", function(ws)
  if ws and ws.name == QUICKTERM and ws.is_empty then
    hl.exec_cmd("uwsm-app -- kitty --class=quickterm", { workspace = QUICKTERM .. " silent" })
  end
end)

-- Obsidian scratchpad: workspace especial, alternado com SUPER + ALT + O
-- (e SUPER + SHIFT + O). A janela é criada sob demanda no primeiro toggle e
-- toda janela do Obsidian fica presa nesse workspace; o bind está em
-- bindings.lua.
local OBSIDIAN = "special:obsidian"

o.window("md\\.obsidian\\.Obsidian", { workspace = OBSIDIAN .. " silent" })

hl.on("workspace.created", function(ws)
  if ws and ws.name == OBSIDIAN and ws.is_empty then
    hl.exec_cmd("uwsm-app -- obsidian --force_low_power_gpu", { workspace = OBSIDIAN .. " silent" })
  end
end)
