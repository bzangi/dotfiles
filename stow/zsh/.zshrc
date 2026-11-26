# Homebrew — deve vir antes de /usr/bin (brew doctor)
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
    git
    zsh-completions
    zsh-autosuggestions
    zsh-syntax-highlighting
    aws
    )

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
eval "$(starship init zsh)"
export PATH="$HOME/.local/bin:$PATH"

# Fallback do AWS_PROFILE: se nenhuma ferramenta (aws-vault, aws-sso) tiver
# setado o env var, assume "staging" (perfil real, não-prod) — daí o segmento AWS do prompt mostra
# algo sempre. Usa o idioma `${VAR:=val}` que só atribui se VAR estiver vazio.
: "${AWS_PROFILE:=staging}"
export AWS_PROFILE

# ============================================================================
# Light/Dark theme toggle (prompt + syntax highlighting)
# Uso: `theme light`, `theme dark`, ou `theme` pra ver o atual.
# ============================================================================

# Paleta light (códigos xterm-256, mapeiam aos hex do starship-light.toml):
#   28 = #008700 verde escuro     124 = #af0000 vermelho terra
#   94 = #875f00 mostarda escura   60 = #5f5f87 cinza-azulado
#   24 = #005f87 azul-petróleo
_bz_highlight_light() {
  ZSH_HIGHLIGHT_STYLES[command]='fg=28'
  ZSH_HIGHLIGHT_STYLES[builtin]='fg=28'
  ZSH_HIGHLIGHT_STYLES[function]='fg=28'
  ZSH_HIGHLIGHT_STYLES[alias]='fg=28'
  ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=124,bold'
  ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=94'
  ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=94'
  ZSH_HIGHLIGHT_STYLES[comment]='fg=60'
  ZSH_HIGHLIGHT_STYLES[path]='fg=24,underline'
}

# Paleta dark (espelho do starship-dark.toml):
#  114 = #87d787 verde claro      210 = #ff8787 coral
#  222 = #ffd787 amarelo claro    103 = #8787af lavanda
#   75 = #5fafd7 azul claro
_bz_highlight_dark() {
  ZSH_HIGHLIGHT_STYLES[command]='fg=114'
  ZSH_HIGHLIGHT_STYLES[builtin]='fg=114'
  ZSH_HIGHLIGHT_STYLES[function]='fg=114'
  ZSH_HIGHLIGHT_STYLES[alias]='fg=114'
  ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=210,bold'
  ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=222'
  ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=222'
  ZSH_HIGHLIGHT_STYLES[comment]='fg=103'
  ZSH_HIGHLIGHT_STYLES[path]='fg=75,underline'
}

# LS_COLORS — usado pelo zsh tab-completion (e por GNU ls).
# Formato: type=ansi-code, separado por `:`. Tipos relevantes:
#   di=dir, ln=symlink, ex=executável, pi=pipe, so=socket,
#   bd=block-dev, cd=char-dev, su=setuid, sg=setgid,
#   tw=dir sticky+writable, ow=dir other-writable
# Após mudar LS_COLORS preciso re-rodar a zstyle, senão o cache fica velho.
_bz_lscolors_light() {
  # Prefixo `1;` em cada par = bold (SGR 1) antes da cor 256-color
  export LS_COLORS='di=1;38;5;24:ln=1;38;5;90:ex=1;38;5;28:pi=1;38;5;60:so=1;38;5;60:bd=1;38;5;60:cd=1;38;5;60:su=1;38;5;124:sg=1;38;5;124:tw=1;38;5;24:ow=1;38;5;24'
  zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
}

_bz_lscolors_dark() {
  export LS_COLORS='di=1;38;5;75:ln=1;38;5;139:ex=1;38;5;114:pi=1;38;5;103:so=1;38;5;103:bd=1;38;5;103:cd=1;38;5;103:su=1;38;5;210:sg=1;38;5;210:tw=1;38;5;75:ow=1;38;5;75'
  zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
}

# Dirige o appearance do macOS (System Events) — fonte ÚNICA do tema do terminal.
# O Ghostty tem `theme = light:gojo-limitless-light,dark:gojo-limitless-dark`
# (stow/ghostty), então bg/fg/cursor/seleção/ANSI seguem o modo do macOS sozinhos.
# Idempotente: só dispara osascript se o modo difere — assim o auto-detect do startup
# (que LÊ o modo e chama theme) não re-dispara à toa nem entra em loop.
# Sem guard de TERM_PROGRAM: é system-wide, vale em qualquer terminal no macOS.
_bz_macos_appearance() {
  [[ "$OSTYPE" == darwin* ]] || return 0
  local want=$1 cur=light
  defaults read -g AppleInterfaceStyle 2>/dev/null | grep -qi dark && cur=dark
  [[ "$cur" == "$want" ]] && return 0
  local to=false; [[ "$want" == dark ]] && to=true
  osascript -e "tell application \"System Events\" to tell appearance preferences to set dark mode to $to" 2>/dev/null
}

theme() {
  case "$1" in
    light)
      export STARSHIP_CONFIG="$HOME/.config/starship-light.toml"
      _bz_highlight_light
      _bz_lscolors_light
      _bz_git_colors_light
      _bz_macos_appearance light
      ;;
    dark)
      export STARSHIP_CONFIG="$HOME/.config/starship-dark.toml"
      _bz_highlight_dark
      _bz_lscolors_dark
      _bz_git_colors_dark
      _bz_macos_appearance dark
      ;;
    gojo|purple-void)
      # Tema do modo dark (o light é sempre gojo). Mesmo slug no Ghostty e no
      # Claude Code. Fica em ~/.config/ghostty/theme.local (fora do repo), que o
      # config do Ghostty inclui e o wrapper claude() lê.
      local slug=$1; [[ $slug == gojo ]] && slug=gojo-limitless-dark
      print "theme = light:gojo-limitless-light,dark:$slug" > ~/.config/ghostty/theme.local
      osascript -e 'tell application "Ghostty" to perform action "reload_config" on focused terminal of selected tab of front window' >/dev/null 2>&1 \
        || echo "recarregue o Ghostty (cmd+shift+,)"
      theme dark
      ;;
    "")
      local current=light
      [[ $STARSHIP_CONFIG == *dark* ]] && current=dark
      echo "tema atual: $current (dark = $(_bz_dark_theme)) — uso: theme light|dark|gojo|purple-void"
      ;;
    *)
      echo "uso: theme light|dark|gojo|purple-void"
      return 1
      ;;
  esac
}

# Slug do tema dark escolhido por `theme gojo|purple-void` (default: gojo).
_bz_dark_theme() {
  local s=$(sed -n 's/.*dark:\([^,]*\).*/\1/p' ~/.config/ghostty/theme.local 2>/dev/null)
  print ${s:-gojo-limitless-dark}
}

# Claude Code: tema custom (~/.claude/themes) tem base fixa e não segue o modo do
# macOS como "auto". Escolhe o tema pelo modo atual a cada launch (dark =
# _bz_dark_theme). Não troca ao vivo: sessão aberta antes mantém o tema antigo.
claude() {
  local t=gojo-limitless-light
  defaults read -g AppleInterfaceStyle 2>/dev/null | grep -qi dark && t=$(_bz_dark_theme)
  command claude --settings "{\"theme\":\"custom:$t\"}" "$@"
}


# Usa GNU ls (gls do coreutils) em vez do BSD ls do macOS — para que respeite
# o LS_COLORS calibrado (BSD ls ignora LS_COLORS, usa só o LSCOLORS limitado a 8 cores).
alias ls='gls --color=auto --group-directories-first'

# Cores do `git log --decorate` (HEAD, branches, remotes, tags, stash) e do diff.
# Escreve em ~/.gitconfig.theme (include gitignored no $HOME, NÃO o ~/.gitconfig
# do stow) pra o flip light<->dark não sujar o .gitconfig versionado. O
# ~/.gitconfig puxa esse arquivo via [include]; git ignora include ausente.
# Códigos = 256-color (compatível com git antigo).
# Gera o arquivo inteiro e troca com `mv` (atômico): N shells abrindo juntos
# (restore de sessão do Ghostty) não disputam o .lock do `git config`, que
# estourava "could not lock config file ... File exists".
_bz_git_colors_write() {
  local tmp="$HOME/.gitconfig.theme.$$"
  cat > "$tmp" && mv -f "$tmp" "$HOME/.gitconfig.theme"
}

_bz_git_colors_light() {
  _bz_git_colors_write <<'EOF'
[color "decorate"]
	HEAD = bold 124
	branch = bold 28
	remoteBranch = bold 94
	tag = bold 60
	stash = bold 124
[color "diff"]
	commit = bold 94
	meta = 60
	frag = bold 94
	func = 60
	old = 124
	new = 28
	whitespace = reverse 124
EOF
}

_bz_git_colors_dark() {
  _bz_git_colors_write <<'EOF'
[color "decorate"]
	HEAD = bold 210
	branch = bold 114
	remoteBranch = bold 215
	tag = bold 146
	stash = bold 210
[color "diff"]
	commit = bold 215
	meta = 103
	frag = bold 215
	func = 103
	old = 210
	new = 114
	whitespace = reverse 210
EOF
}
# Auto-detect no boot do shell baseado no modo do macOS
if defaults read -g AppleInterfaceStyle 2>/dev/null | grep -qi dark; then
  theme dark
else
  theme light
fi

# Título da tab com ícone Nerd Font do comando rodando (tipo o ícone de job do
# iTerm). Ghostty não tem ícone por tab, então vai como texto via OSC 2. Exige no
# Ghostty: `window-title-font-family` = uma Nerd Font (o macOS não faz fallback de
# PUA na tab) e `shell-integration-features = no-title` (o _ghostty_preexec é
# registrado depois do .zshrc, no deferred init, e sobrescreveria este título).
# Glifos como escapes: tooling de agente pode estripar PUA cru (ver CLAUDE.md).
# Idle: mesmo formato de cwd que a integração do Ghostty usava (OMZ escreve).
ZSH_THEME_TERM_TITLE_IDLE="%(4~|…/%3~|%~)"
typeset -gA _bz_tab_icons=(
  claude $'\uec82'  # cod-claude
  brew   $'\ue7fd'  # dev-homebrew
  ruby   $'\ue739'  # dev-ruby
  node   $'\ue718'  # dev-nodejs_small
  npm    $'\ue71e'  npx $'\ue71e'  # dev-npm
  pnpm   $'\ue865'  # dev-pnpm
  yarn   $'\ue6a7'  # seti-yarn
  bun    $'\ue76f'  # dev-bun
  python $'\ue73c'  python3 $'\ue73c'  uv $'\ue73c'  # dev-python
  git    $'\ue702'  # dev-git
  docker $'\ue7b0'  # dev-docker
  ssh    $'\uf023'  # fa-lock
  vim    $'\ue7c5'  nvim $'\ue7c5'  # dev-vim
  make   $'\uf013'  # fa-gear
  cargo  $'\ue7a8'  # dev-rust
)
_bz_tab_title_preexec() {
  # $2 = linha com aliases expandidos (gst → git), $1 = o que foi digitado.
  # ponytail: só a 1ª palavra; `sudo x` / `FOO=1 x` caem no ícone padrão
  # (A): com uma palavra só, (z) vira escalar e [1] pegaria o 1º caractere
  local cmd=${${(Az)2}[1]:t} icon=$'\uf120'  # fa-terminal
  (( ${+_bz_tab_icons[$cmd]} )) && icon=$_bz_tab_icons[$cmd]
  printf '\e]2;%s %s\a' "$icon" "${1//[[:cntrl:]]}"
}
add-zsh-hook preexec _bz_tab_title_preexec

# Source per-machine overrides (gitignored). Coloca env vars privadas,
# aliases de trabalho, AWS_PROFILE alternativo aqui.
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
