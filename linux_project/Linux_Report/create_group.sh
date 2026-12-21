#!/bin/bash

groups=("developers" "testers" "devops" "support" "hr" "finance" "sales" "marketing" "designers" "analysts")

for group in "${groups[@]}"
do
    if getent group "$group" > /dev/null
    then
        echo "$group already exists"
    else
        sudo groupadd "$group"
        echo "$group created successfully"
    fi
done

