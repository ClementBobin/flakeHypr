{ lib, config }:

let
  cfg = config.desktops.hydenix;
  utilities = config.modules.hm.utilities;
in
{
  varsConfig = ''
    return {
        ------------------
        ---- HYPRLAND ----
        ------------------

        -- Apps
        terminal                   = "foot",
        browser                    = "firefox",
        editor                     = "codium",
        fileExplorer               = "thunar",
        audioSettings              = "pwvucontrol",

        -- Touchpad
        touchpadDisableTyping      = true,
        touchpadScrollFactor       = 0.3,
        gestureFingers             = 3,
        workspaceSwipeFingers      = 4,
        gestureFingersMore         = 4,

        -- Blur
        blurEnabled                = true,
        blurSpecialWs              = false,
        blurPopups                 = true,
        blurInputMethods           = true,
        blurSize                   = 8,
        blurPasses                 = 2,
        blurXray                   = false,

        -- Shadow
        shadowEnabled              = true,
        shadowRange                = 15,
        shadowRenderPower          = 4,
        shadowColour               = "rgba(" .. scheme.inversePrimary .. "10)",

        -- Gaps
        workspaceGaps              = 20,
        windowGapsIn               = 5,
        windowGapsOut              = 10,
        singleWindowGapsOut        = 20,

        -- Window styling
        windowOpacity              = 0.95,
        windowRounding             = 15,
        windowRoundingPower        = 2,
        windowBorderSize           = 1,
        activeWindowBorderColour   = "rgba(" .. scheme.primary .. "e6)",
        inactiveWindowBorderColour = "rgba(" .. scheme.onSurfaceVariant .. "11)",

        -- Misc
        volumeStep                 = 10,
        volumeMax                  = 100,
        cursorTheme                = "sweet-cursors",
        cursorSize                 = 24,
        sleepGestureCmd            = "systemctl suspend-then-hibernate",
        specialWsCloseAny          = true,

        ------------------
        ---- KEYBINDS ----
        ------------------

        -- Modifier only, the actual binds will be mod + 0-9. These should be strings and not arrays.
        -- HyDE: SUPER + N = go to workspace, SUPER + SHIFT + N = move window, SUPER + ALT + N = move window (silent)
        kbGoToWs                   = "SUPER",
        kbGoToWsGroup              = "CTRL + SUPER",
        kbMoveWinToWs              = "SUPER + SHIFT",
        kbMoveWinToWsSilent        = "SUPER + ALT",
        kbMoveWinToWsGroup         = "CTRL + SUPER + ALT",

        -- All the following binds can be either an array of binds to bind multiple keys, or a single string.

        -- Workspaces
        kbMoveWinToWsSpecial       = { "SUPER + SHIFT + S", "SUPER + ALT + S" },
        kbMoveWinFromWsSpecial     = "SUPER + ALT + SHIFT + S",
        kbMoveWinToWsNext          = "CTRL + SUPER + ALT + Right",
        kbMoveWinToWsPrev          = "CTRL + SUPER + ALT + Left",
        kbNextWs                   = { "SUPER + mouse_down", "CTRL + SUPER + Right" },
        kbPrevWs                   = { "SUPER + mouse_up", "CTRL + SUPER + Left" },
        kbNextWsGroup              = "CTRL + SUPER + mouse_down",
        kbPrevWsGroup              = "CTRL + SUPER + mouse_up",

        -- Window Group
        kbWindowCycleNext          = "ALT + TAB",
        kbWindowCyclePrev          = "SHIFT + ALT + TAB",
        kbWindowGroupCycleNext     = "CTRL + SUPER + L",
        kbWindowGroupCyclePrev     = "CTRL + SUPER + H",
        kbUngroup                  = "SUPER + U",
        kbToggleGroup              = "SUPER + G",
        kbGroupLockActive          = "SUPER + SHIFT + Comma",

        -- Window Actions
        kbWindowDecreaseWidth      = "SUPER + SHIFT + Left",
        kbWindowIncreaseWidth      = "SUPER + SHIFT + Right",
        kbWindowDecreaseHeight     = "SUPER + SHIFT + Up",
        kbWindowIncreaseHeight     = "SUPER + SHIFT + Down",

        kbMoveWindow               = "SUPER + Z",
        kbResizeWindow             = "SUPER + X",
        kbCenterWindow             = "CTRL + SUPER + Backslash",
        kbNormalizeWindow          = "CTRL + SUPER + ALT + Backslash",
        kbWindowPip                = "SUPER + ALT + Backslash",
        kbPinWindow                = "SUPER + SHIFT + F",
        kbWindowFullscreen         = "SHIFT + F11",
        kbWindowBorderedFullscreen = "SUPER + ALT + F",
        kbToggleWindowFloating     = "SUPER + W",
        kbCloseWindow              = { "SUPER + Q", "ALT + F4" },

        -- Special workspaces toggles
        kbSpecialWs                = "SUPER + S",
        kbSystemMonitorWs          = "CTRL + SHIFT + Escape",
        kbMusicWs                  = "SUPER + M",
        kbCommunicationWs          = "SUPER + D",
        kbTodoWs                   = "SUPER + R",

        -- Apps
        kbTerminal                 = "SUPER + T",
        kbBrowser                  = "SUPER + B",
        kbEditor                   = "SUPER + C",
        kbFileExplorer             = "SUPER + E",
        kbAudioSettings            = "CTRL + ALT + V",

        -- Utilities
        kbScreenshot               = "Print",
        kbScreenshotFreeze         = "SUPER + CTRL + P",
        kbScreenshotRegion         = "SUPER + P",
        kbRecord                   = "CTRL + ALT + R",
        kbRecordSound              = "SUPER + ALT + R",
        kbRecordRegion             = "SUPER + SHIFT + ALT + R",
        kbColorPicker              = "SUPER + SHIFT + P",

        -- Media
        kbMediaToggle              = "CTRL + SUPER + Space",
        kbMediaNext                = "CTRL + SUPER + Equal",
        kbMediaPrev                = "CTRL + SUPER + Minus",
        kbMediaStop                = "CTRL + SUPER + Backspace",
        kbVolumeMute               = "F10",

        -- Misc
        kbLauncher                 = "SUPER + A",
        kbSession                  = "ALT + CTRL + Delete",
        kbShowSidebar              = "SUPER + N",
        kbClearNotifs              = "CTRL + ALT + C",
        kbShowPanels               = "SUPER + ALT + K",
        kbLock                     = "SUPER + L",
        kbRestoreLock              = "SUPER + ALT + L",
        kbSleep                    = "SUPER + SHIFT + L",

        -- Clipboard and emoji picker
        kbClipboard                = "SUPER + V",
        kbClipboardDel             = "SUPER + ALT + V",
        kbClipboardPasteLatest     = "CTRL + SHIFT + ALT + V",
        kbEmoji                    = "SUPER + Comma",
    }
  '';
}