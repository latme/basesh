#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Ian Xu <https://github.com/ianxu4>
# SPDX-License-Identifier: BSD-3-Clause
#
# see date --help for detail

timename()      { date "+%H%M%S";}
timenameM()     { date "+%H%M";}
timenameH()     { date "+%H";}
datename()      { date "+%Y%m%d";}
datenameM()     { date "+%Y%m";}
datenameY()     { date "+%Y";}
datetimename()  { date "+%Y%m%d_%H%M%S";}
datetimenameM() { date "+%Y%m%d_%H%M";}
datetimenameH() { date "+%Y%m%d_%H";}

timestr()       { date "+%H:%M:%S";}
timestrNs()     { date "+%H:%M:%S.%N";}
timestrUs()     { a=$(timestrNs);echo ${a:0:15};}
timestrMs()     { a=$(timestrNs);echo ${a:0:12};}
datestr()       { date "+%Y-%m-%d";}
datestr()       { date "+%Y-%m-%d";}
datetimestr()   { date "+%Y-%m-%d %H:%M:%S";}
datetimestrMs() { a=$(date "+%Y-%m-%d %H:%M:%S.%N");echo ${a:0:23};}

