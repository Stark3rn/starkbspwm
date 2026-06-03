#!/bin/bash

cat <<'EOF' >> ~/.bashrc
set_prompt() {
  PS1="\[\e[36m\]❯ \u \[\e[35m\][\w] \[\e[33m\](\$(date +'%H:%M'))\[\e[32m\] $ \[\e[0m\]"
}
PROMPT_COMMAND=set_prompt
EOF
