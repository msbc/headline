TMOUT=30
TRAPALRM() { zle reset-prompt }
HL_PROMPT='%(#.#.%(!.!.>)) '
HL_SEP_MODE='off'
HL_LAYOUT_TEMPLATE=(
  _PRE    "${IS_SSH+ssh }" # shows "ssh " if this is an ssh session
  USER    '...'
  HOST    ' @ ...'
  VENV    ' (...)'
  PATH    ' in ...'
  _SPACER '' # special, only shows when compact, otherwise fill with space
  BRANCH  ' ...'
  STATUS  ' (...)'
  _POST   ''
)
HL_CONTENT_TEMPLATE=(
  USER   "%{$bold$red%} ..."
  HOST   "%{$bold$yellow%} ..."
  VENV   "%{$bold$green%} ..."
  PATH   "%{$bold$blue%} ..."
  BRANCH "%{$bold$cyan%} ..."
  STATUS "%{$bold$magenta%}..."
)
HL_GIT_SEP_SYMBOL=''
HL_GIT_STATUS_SYMBOLS[CONFLICTS]="%{$red%}✘"
HL_GIT_STATUS_SYMBOLS[CLEAN]="%{$green%}✔"
HL_BATTERY_SYMBOLS[CHARGING]="%{$green%}"$'\U000F0084' # 󰂄 nf-md-battery_charging
HL_BATTERY_SYMBOLS[HIGH]="%{$green%}"$'\U000F0079'      # 󰁹 nf-md-battery
HL_BATTERY_SYMBOLS[MID]="%{$yellow%}"$'\U000F007D'      # 󰁽 nf-md-battery_40
HL_BATTERY_SYMBOLS[LOW]="%{$red%}"$'\U000F0083'         # 󰂃 nf-md-battery_alert
HL_CLOCK_MODE='on'
HL_CLOCK_SOURCE='print -r " $(date "+%-l:%M %p") $(headline-battery)"'
HL_CLOCK_TEMPLATE="%{$faint%} ... %{$reset$HL_LAYOUT_STYLE%}"
HL_ERR_MODE='detail'