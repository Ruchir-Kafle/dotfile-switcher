USER_DIR="/home/$1"

switch_configs() {
    echo "switch configs"
    
    CONFIG_BACKUP_DIR="$USER_DIR/.config-backups"
    mkdir -p $CONFIG_BACKUP_DIR
    
    for FILE in $USER_DIR/.*; do
        if [ -d "$FILE" ]; then
            if [[ "$FILE" == *.config* && "$FILE" != "$CONFIG_BACKUP_DIR" ]]; then
                COUNT=$(ls -1a $CONFIG_BACKUP_DIR | wc -l)
                COUNT=$((COUNT-2+1))
                BACKUP="-backup"
                NEW_FILE_NAME="$FILE$BACKUP-$COUNT"

                echo $COUNT
                mv $FILE $NEW_FILE_NAME
                CONFIG_IN_BACKUP="$CONFIG_BACKUP_DIR/.config$BACKUP-$COUNT"
                if [[ -d "$CONFIG_IN_BACKUP" ]]; then
                    rm -rf "$CONFIG_IN_BACKUP"
                fi
                mv $NEW_FILE_NAME $CONFIG_BACKUP_DIR
            fi
        fi
    done
    
    if [[ "$1" == *sway* ]]; then
	    DISPLAY_MANAGER="sway"
    elif [[ "$1" == *hypr* || "$1" == *hyprland* ]]; then
	    DISPLAY_MANAGER="hypr"
    else
	    echo "$1 is not a recognized display manager"
    fi

    cp -r "./.config-$DISPLAY_MANAGER" $USER_DIR
    rm -rf "$USER_DIR/.config"
    mv "$USER_DIR/.config-$DISPLAY_MANAGER" $USER_DIR/.config
}


if [ -e "$USER_DIR" ]; then
    switch_configs $2
else
    echo "not a user dir"
fi


