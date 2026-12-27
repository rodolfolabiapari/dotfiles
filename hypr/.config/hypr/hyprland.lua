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
