; =============================================================================
;  Alt + HJKL 方向键映射(+ 选中版本)
; -----------------------------------------------------------------------------
;  ! = Alt    + = Shift
;
;  Alt + h/l/k/j  = 左 / 右 / 上 / 下
;  Alt + i/o      = Home / End
;  再加 Shift     = 按住 Shift 移动(选中 / 扩展选区)
; =============================================================================

; Alt + F4
$!q:: Send("!{f4}")

; 鼠标侧键
; XButton1:: Send("#{Tab}")
; XButton2:: Send("#{Tab}")

; --- Alt + 字母 = 移动 -------------------------------------------------------
!h:: Send("{Left}")
!l:: Send("{Right}")
!k:: Send("{Up}")
!j:: Send("{Down}")
!i:: Send("{Home}")
!o:: Send("{End}")

; --- Alt + Shift + 字母 = 选中 / 扩展选区 ------------------------------------
; 必须先 Shift down 再发方向键,最后 Shift up;顺序写反会退化成一次
; "什么都不选"的 Shift 点按。
!+h:: Send("{Shift down}{Left}{Shift up}")
!+l:: Send("{Shift down}{Right}{Shift up}")
!+k:: Send("{Shift down}{Up}{Shift up}")
!+j:: Send("{Shift down}{Down}{Shift up}")
!+i:: Send("{Shift down}{Home}{Shift up}")
!+o:: Send("{Shift down}{End}{Shift up}")


; 只在编程软件 / Windows Terminal 里生效:Esc 顺带把输入法切回英文
isCoding() {
  return WinActive("ahk_exe code.exe")
      || WinActive("ahk_exe cursor.exe")
      || WinActive("ahk_exe WindowsTerminal.exe")
}

#HotIf isCoding()
~Esc:: {
  RunImSelect()
  Send("{Esc}")
}
#HotIf
