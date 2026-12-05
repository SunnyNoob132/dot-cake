# Load all configs in conf.d
for conf in "${${(%):-%x}:A:h}/conf.d/"*.zsh(N); do
    source "$conf"
done

unset conf
