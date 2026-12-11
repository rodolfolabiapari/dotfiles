-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false


-- ═══════════════════════════════════════════════════════════════════════════════
-- HJKL Vim-style navigation (keyboard has no arrow keys)
-- Unbind defaults that conflict, move them to SUPER + CTRL + <letter>
-- ═══════════════════════════════════════════════════════════════════════════════

-- ORIGINAL: SUPER + J was "Toggle window split"
hl.unbind("SUPER + J")
-- ORIGINAL: SUPER + K was "Keybindings menu"
hl.unbind("SUPER + K")
-- ORIGINAL: SUPER + L was "Toggle workspace layout"
hl.unbind("SUPER + L")
-- ORIGINAL: SUPER + CTRL + K was "Herdr keybindings"
-- (movido para SUPER + ALT + H, liberando SUPER + CTRL + K para o menu de
-- keybindings; o Herdr nao e usado, mas o menu padrao continuava nessa tecla)
hl.unbind("SUPER + CTRL + K")
o.bind("SUPER + ALT + H", "Herdr keybindings", "omarchy-menu-herdr-keybindings")
-- ORIGINAL: SUPER + CTRL + L was "Lock system"
-- (movido para SUPER + CTRL + SHIFT + L, liberando SUPER + CTRL + L para
-- alternar o layout do workspace)
hl.unbind("SUPER + CTRL + L")
o.bind("SUPER + CTRL + SHIFT + L", "Lock system", "omarchy-system-lock")

-- Remapped (CTRL + same letter preserves mnemonic)
o.bind("SUPER + CTRL + J", "Toggle window split", hl.dsp.layout("togglesplit"))
o.rebind("SUPER + CTRL + K", "Keybindings", "omarchy-menu-keybindings")
o.rebind("SUPER + CTRL + L", "Toggle workspace layout", "omarchy-hyprland-workspace-layout-toggle")

-- Focus movement (HJKL)
o.bind("SUPER + H", "Focus left", hl.dsp.focus({ direction = "l" }))
o.bind("SUPER + J", "Focus down", hl.dsp.focus({ direction = "d" }))
o.bind("SUPER + K", "Focus up",   hl.dsp.focus({ direction = "u" }))
o.bind("SUPER + L", "Focus right", hl.dsp.focus({ direction = "r" }))

-- Swap windows (SHIFT + HJKL)
o.bind("SUPER + SHIFT + H", "Swap left",  hl.dsp.window.swap({ direction = "l" }))
o.bind("SUPER + SHIFT + J", "Swap down",  hl.dsp.window.swap({ direction = "d" }))
o.bind("SUPER + SHIFT + K", "Swap up",    hl.dsp.window.swap({ direction = "u" }))
o.bind("SUPER + SHIFT + L", "Swap right", hl.dsp.window.swap({ direction = "r" }))

-- Move window to monitor (CTRL + ALT + HJKL), follows the window
-- ORIGINAL: SUPER + SHIFT + CTRL + <arrow keys>, which needs FN on this board.
o.bind("SUPER + CTRL + ALT + H", "Move window to left monitor",  o.workspaces.move_window_to_monitor("l"))
o.bind("SUPER + CTRL + ALT + J", "Move window to down monitor",  o.workspaces.move_window_to_monitor("d"))
o.bind("SUPER + CTRL + ALT + K", "Move window to up monitor",    o.workspaces.move_window_to_monitor("u"))
o.bind("SUPER + CTRL + ALT + L", "Move window to right monitor", o.workspaces.move_window_to_monitor("r"))


-- ═══════════════════════════════════════════════════════════════════════════════
-- Flameshot (replaces default Omarchy screenshot on PRINT key)
-- ORIGINAL: PRINT was "Screenshot (omarchy-capture-screenshot)"
-- ═══════════════════════════════════════════════════════════════════════════════

hl.unbind("PRINT")
o.bind("PRINT", "Screenshot (Flameshot)", "flameshot screen -e -n $(hyprctl monitors -j | jq 'map(select(.focused == true)) | .[0].id')")
-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end
