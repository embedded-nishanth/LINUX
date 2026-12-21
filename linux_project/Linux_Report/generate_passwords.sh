
#!/bin/bash

set -u

CRED_FILE="/root/day1_initial_credentials.txt"

# Create a protected credential file without overwriting it
touch "$CRED_FILE"
chmod 600 "$CRED_FILE"

groups=("developers" "testers" "devops" "support" "hr" "finance" "sales" "marketing" "designers" "analysts")

prefixes=("dev" "test" "ops" "sup" "hr" "fin" "sales" "mkt" "des" "ana")

for i in "${!groups[@]}"
do
    for n in $(seq -w 1 10)
    do
        username="${prefixes[$i]}${n}"

        if ! id "$username" >/dev/null 2>&1
        then
            echo "User $username does not exist"
            continue
        fi

        if grep -q "^${username}:" "$CRED_FILE"
        then
            echo "Password already generated for $username"
            continue
        fi

        password=$(openssl rand -hex 16)

        if printf '%s:%s\n' "$username" "$password" | chpasswd
        then
            printf '%s:%s\n' "$username" "$password" >> "$CRED_FILE"

            chage -d 0 "$username"

            echo "Password generated for $username"
        else
            echo "Password generation failed for $username"
        fi

        unset password
    done
done

chmod 600 "$CRED_FILE"

echo "Password generation completed."
