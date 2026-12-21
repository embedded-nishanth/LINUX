
#!/bin/bash

create_users() {
    group=$1
    prefix=$2

    for n in $(seq -w 1 10)
    do
        username="${prefix}${n}"

        if id "$username" >/dev/null 2>&1
        then
            echo "$username already exists"
        else
            sudo useradd -m -s /bin/bash -g "$group" "$username"

            if [ $? -eq 0 ]
            then
                echo "$username created successfully"
            else
                echo "Failed to create $username"
            fi
        fi
    done
}

create_users developers dev
create_users testers test
create_users devops ops
create_users support sup
create_users hr hr
create_users finance fin
create_users sales sales
create_users marketing mkt
create_users designers des
create_users analysts ana
