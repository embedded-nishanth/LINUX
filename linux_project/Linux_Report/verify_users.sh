
#!/bin/bash

groups=("developers" "testers" "devops" "support" "hr" "finance" "sales" "marketing" "designers" "analysts")

prefixes=("dev" "test" "ops" "sup" "hr" "fin" "sales" "mkt" "des" "ana")

success=0
failed=0

for i in "${!groups[@]}"
do
    for n in $(seq -w 1 10)
    do
        username="${prefixes[$i]}${n}"
        group="${groups[$i]}"

        if id "$username" >/dev/null 2>&1 &&
           [ -d "/home/$username" ] &&
           [ "$(id -gn "$username")" = "$group" ] &&
           [ "$(getent passwd "$username" | cut -d: -f7)" = "/bin/bash" ]
        then
            echo "PASS: $username"
            ((success++))
        else
            echo "FAIL: $username"
            ((failed++))
        fi
    done
done

echo "-------------------------"
echo "Successful users: $success"
echo "Failed users: $failed"
echo "-------------------------"
