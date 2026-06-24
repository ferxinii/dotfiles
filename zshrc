# paths
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# Load local, private config
if [ -f "$HOME/.zshrc.local" ]; then
    source "$HOME/.zshrc.local"
fi

# ALIASES
alias ll='ls -ltrh'
alias vim='nvim'
alias vi='nvim'
alias ..='cd ..'
alias venv_create='python3 -m venv .venv'
alias activate='source .venv/bin/activate'
alias pdb='python -m pdb'
alias makee='cmake --build build -j5'
alias cmakee='rm -rf build && cmake -S . -B build && cmake --build build -j5' 
alias cmaked='rm -rf build && cmake -DCMAKE_BUILD_TYPE=Debug -DCMAKE_C_FLAGS_DEBUG="-g -O0" -DCMAKE_CXX_FLAGS_DEBUG="-g -O0" -DCMAKE_EXE_LINKER_FLAGS_DEBUG="-g" -DCMAKE_INTERPROCEDURAL_OPTIMIZATION=OFF -B build && cmake --build build -j5'
alias cmakefs='rm -rf build && cmake -DCMAKE_BUILD_TYPE=Debug -DCMAKE_C_FLAGS="-g -O0 -fsanitize=address -fno-omit-frame-pointer" -DCMAKE_EXE_LINKER_FLAGS="-g -O0 -fsanitize=address" -DCMAKE_INTERPROCEDURAL_OPTIMIZATION=OFF -B build && cmake --build build -j5'


# COLORS IN LS
export CLICOLOR=1
export LSCOLORS="ExEhChChbxfxfxbxbxExEx"


# COLORS IN MAN PAGE
export LESS_TERMCAP_mb=$(print -P "%F{cyan}") \
    LESS_TERMCAP_md=$(print -P "%B%F{red}") \
    LESS_TERMCAP_me=$(print -P "%f%b") \
    LESS_TERMCAP_so=$(print -P "%K{magenta}") \
    LESS_TERMCAP_se=$(print -P "%K{black}") \
    LESS_TERMCAP_us=$(print -P "%U%F{green}") \
    LESS_TERMCAP_ue=$(print -P "%f%u")


# CASE INSENSITIVE AUTOCOMPLETION AND COLORED
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' list-colors 'di=1;34:ln=1;34:so=1;36:pi=36:ex=1;31:bd=1;35:cd=1;35:su=1;31:sg=1;31:tw=1;34:ow=1;34'
autoload -Uz compinit
compinit


# EASIER WORD NAVIGATION
export WORDCHARS='*_-.[]~;!$%^(){}<>'
# autoload -Uz select-word-style  # These last two commands don't seem necessary?
# select-word-style normal


# ACTIVATE STARSHIP, PROMPT CUSTOMIZER
eval "$(starship init zsh)"

# CMAKE GENERATE COMPILE_COMMANDS.JSON BY DEFAULT
export CMAKE_EXPORT_COMPILE_COMMANDS=ON

