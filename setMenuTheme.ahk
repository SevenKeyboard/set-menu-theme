#Requires AutoHotkey v1.1.17+
;==============================================================
; setMenuTheme — Sets the preferred app mode and refreshes menu theme styling
;
; GitHub: https://github.com/SevenKeyboard/set-menu-theme
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;
; Documentation / References:
;   Win10 dark theme - how to use in WINAPI?
;     https://stackoverflow.com/questions/53501268/win10-dark-theme-how-to-use-in-winapi
;   rounk-ctrl/Dark.md
;     https://gist.github.com/rounk-ctrl/b04e5622e30e0d62956870d5c22b7017
;   AutoHotkey - Change Context Menus to Dark Mode (Works In GUIs or System!)
;     https://www.youtube.com/watch?v=6yIZboOrNdA
;==============================================================
class VersionManager_setMenuTheme
{
    static _ := VersionManager_setMenuTheme._init()
    _init()    {
        global
        SETMENUTHEME_VERSION := "1.0.0"
    }
}
setMenuTheme(appMode:=0)    {
    static preferredAppMode:={Default:0, AllowDark:1, ForceDark:2, ForceLight:3, Max:4}
        ,uxtheme                := dllCall("Kernel32.dll\GetModuleHandle", "Str","uxtheme", "Ptr")
        ,fnSetPreferredAppMode  := (uxtheme?dllCall("Kernel32.dll\GetProcAddress", "Ptr",uxtheme, "Ptr",135, "Ptr"):0)
        ,fnFlushMenuThemes      := (uxtheme?dllCall("Kernel32.dll\GetProcAddress", "Ptr",uxtheme, "Ptr",136, "Ptr"):0)
    if (preferredAppMode.hasKey(appMode))
        appMode:=preferredAppMode[appMode]
    return (fnSetPreferredAppMode && fnFlushMenuThemes)
        ?format("{1}",dllCall(fnSetPreferredAppMode, "Int",appMode),dllCall(fnFlushMenuThemes)) ;  prev
        :-1
}