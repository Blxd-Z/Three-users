#!/bin/bash

grupo="developers"
comprobar_grupo=$(getent group $grupo)

if [ -z $comprobar_grupo ]; then
        sudo groupadd $grupo
else
        echo "El grupo $grupo existe"
fi

start=101
end=303
step=101

for i in $(seq $start $step $end)
do
        sudo useradd -g $grupo user$i
        cat /etc/passwd |grep user$i >> /var/tmp/user_creation.log
done
