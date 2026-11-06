#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Ian Xu <https://github.com/ianxu4>
# SPDX-License-Identifier: BSD-3-Clause

# brief: add a new linux user with username and comment, and it has a initial password same as username.
# usage:
#   latuseradd <username> <comment>
function latuseradd()
{
    usr=$1
    comment=$2

    id $usr >/dev/null 2>&1 && return
    echo create user $usr  $comment

    useradd -mU -s /bin/bash -p $(openssl passwd $usr) -c "$comment" $usr
    echo ""
}
