#!/bin/zsh

_SSHFS_ZID="$ZID"
_SSHFS_CSE_MOUNT="$HOME/cse"

alias csemount="sshfs -o follow_symlinks,idmap=user -C ${_SSHFS_ZID}@login${_SSHFS_ZID: -1}.cse.unsw.edu.au: ${_SSHFS_CSE_MOUNT}"
alias cseunmount="umount ${_SSHFS_CSE_MOUNT}"

function ssh_cse() {
    local rel=${PWD##${_SSHFS_CSE_MOUNT}}

    if [ -z "$1" ]; then
        if [ "$PWD" = "$rel" ]; then
            ssh "${_SSHFS_ZID}@login${_SSHFS_ZID: -1}.cse.unsw.edu.au"
        else
            ssh "${_SSHFS_ZID}@login${_SSHFS_ZID: -1}.cse.unsw.edu.au" -t "cat /etc/motd 2>/dev/null; cd $(printf "%q" "./$rel"); exec \$SHELL -l"
        fi
    else
        if [ "$PWD" = "$rel" ]; then
            ssh -qt "${_SSHFS_ZID}@login${_SSHFS_ZID: -1}.cse.unsw.edu.au" "$@"
        else
            ssh "${_SSHFS_ZID}@login${_SSHFS_ZID: -1}.cse.unsw.edu.au" -qt "cd $(printf "%q" "./$rel") && $(printf "%q " "$@")"
        fi
    fi
}

if [[ $PWD =~ ^"$_SSHFS_CSE_MOUNT"(/.+)?$ ]]; then
    ssh_cse
fi
