export EDITOR="vim"

alias ..='cd ..'
alias v='vim'

DOTFILE_DIR=$(dirname $(realpath ${BASH_SOURCE[0]}))
export PATH="$DOTFILE_DIR/scripts:$PATH"

# Route gcc/clang through ccache (Debian's masquerade dir) if installed.
if [[ -d /usr/lib/ccache && ":$PATH:" != *":/usr/lib/ccache:"* ]]; then
	export PATH="/usr/lib/ccache:$PATH"
fi

# install btrfs snapshot commands
alias snph="sudo ${DOTFILE_DIR}/scripts/vs-snapshot home"
alias snpr="sudo ${DOTFILE_DIR}/scripts/vs-snapshot root"

source ${DOTFILE_DIR}/git_bash_aliases

alias cdot='cd ${DOTFILE_DIR}'
alias dh='vs-help'
alias cdk='cd $(git root)/tools/testing/selftests/kvm'
alias cdl='cd $(git root)/tools/testing/selftests/liveupdate'
alias cdv='cd $(git root)/tools/testing/selftests/vfio'
alias ek='echo KBUILD_OUTPUT=$KBUILD_OUTPUT'
alias lh='ls -lh'
alias lltr='ls -ltrF'
alias m='_km'
alias mc='make cscope'
alias mca='ALLSOURCE_ARCHS=all make cscope'
alias mcl='make clean'
alias mh='make help | less'
alias mj='_km -j$(nproc) -s'
alias mja='_km -j$(nproc) -s all'
alias mjb='_km -j$(nproc) -s bzImage'
alias mjm='_km -j$(nproc) -s modules'
alias mjv='_km -j$(nproc) -s vmlinux'
alias mm='_km menuconfig'
alias mo='_km -j$(nproc) olddefconfig'
alias n=neomutt
alias r='cd $(git root)'
alias v='vim'
alias quick="vim ~/.quick && unalias -a && source ~/.bashrc && source ~/.quick"

source ${DOTFILE_DIR}/bash_functions
