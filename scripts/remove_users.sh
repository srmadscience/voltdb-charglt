#!/bin/sh

#
#  Copyright (C) 2025 Volt Active Data Inc.
# 
#  Use of this source code is governed by an MIT
#  license that can be found in the LICENSE file or at
#  https://opensource.org/licenses/MIT.
# 

. $HOME/.profile

# .vdbhostnames may list hosts one per line or comma separated: turn either into a comma separated list
HOSTS=`tr -s '\n' ',' < $HOME/.vdbhostnames | sed 's/^,//;s/,$//'`

TPS=200

cd
mkdir logs 2> /dev/null

cd voltdb-charglt
cd jars
echo `date` java  ${JVMOPTS}  -jar DeleteChargingDemoData.jar  ${HOSTS}  $TPS >> $HOME/logs/activity.log
java  ${JVMOPTS}  -jar DeleteChargingDemoData.jar  ${HOSTS}  $TPS
