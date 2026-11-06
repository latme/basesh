#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Ian Xu <https://github.com/ianxu4>
# SPDX-License-Identifier: BSD-3-Clause

# brief: show or set user info of the local git repository
# usage:
#   gituser             - show git user
#   gituser <userid>    - set git user name and email
function gituser() {
    if [ $# -eq 0 ]; then
        git config -l | grep user
        return 0
    fi

    id=$1
    case $id in
    ianxu)
        git config user.name 'Ian Xu'
        git config user.email ianxu4@outlook.com
        ;;
    *)
        echo "unknown id=$id"
        return 1
    esac
}
