#!/bin/sh
if [ "$1" = "build" ];then
    mkdir /home/changsheng/project/project22433/project
    cp -a /home/changsheng/project/project22433/server/. /home/changsheng/project/project22433/project/
    cd /home/changsheng/project/project22433/project
    rm -rf /home/changsheng/project/project22433/server
    echo "执行成功"
fi
