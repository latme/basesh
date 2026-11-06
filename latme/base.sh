#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Ian Xu <https://github.com/ianxu4>
# SPDX-License-Identifier: BSD-3-Clause

CRST='\e[0m'
CBLA='\e[30m'
CRED='\e[31m'
CGRN='\e[32m'
CYEL='\e[33m'
CBLU='\e[34m'
CMAG='\e[35m'
CCYA='\e[36m'
CWHI='\e[37m'


run() { echo -e "$CYEL$@$CRST" && eval $@;}

