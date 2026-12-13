# modules/msys2/alias.zsh — MSYS2 specific aliases

# alias open="explorer"
alias open="fp"
alias make="mingw32-make"
alias pdf="start sumatrapdf"
alias findpdf="fd -e pdf | fzf | xargs -r sumatrapdf"
alias fpdf='findpdf'
alias love='/e/dev/love2d/love.exe'

alias winhome="cd $WINHOME"
alias desktop="cd $WINHOME/Desktop"
alias code="$WINHOME/AppData/Local/Programs/Microsoft\ VS\ Code/bin/code"

alias gdb='gdb -q'
alias gdb-multiarch='gdb-multiarch -q'
alias debug='gdb-multiarch -q'
alias msys2conf='nvim ~/.dotfiles/.config/zsh/modules/msys2/'
alias msys2reload='source ~/.dotfiles/.config/zsh/loader.zsh'
alias ls=eza
alias jaistl='cd /e/apps/jai/modules/'
alias view='/e/apps/image-viewer/view.exe'

fp() {
    "C:/Users/user/AppData/Local/Voidstar/FilePilot/FPilot.exe" "$@" >/dev/null 2>&1 &!
}
