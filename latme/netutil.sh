#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Ian Xu <https://github.com/ianxu4>
# SPDX-License-Identifier: BSD-3-Clause


# usage: is_opened_tcp_port <host> <port>
is_opened_tcp_port()    { nc -z -w 3 $1 $2 >/dev/null 2>&1;}

# usage: is_listen_tcp_port <port>
is_listen_tcp_port()    { ss -tlnH | awk '{print $4}' | grep -E ":$1\$" >/dev/null;}
is_listen_udp_port()    { ss -ulnH | awk '{print $4}' | grep -E ":$1\$" >/dev/null;}
