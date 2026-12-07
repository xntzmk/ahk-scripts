; * 只需主模块声明 —— 改完脚本记得托盘图标右键 Reload Script 才生效
#SingleInstance Force
SendMode("Input")
SetWorkingDir(A_ScriptDir)

; * 不提权:浏览器 / VS Code / 终端场景用不到管理员权限,提权没必要。
;   另外提权后普通权限的进程读不到本脚本,反而妨碍排查。

#Include "./module/im-select.ahk"
#Include "./module/shortcuts.ahk"
