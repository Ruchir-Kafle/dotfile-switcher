USER=ruchir
USER_DIR=/home/$USER

mkdir -p "$USER_DIR/.config-backups"

for file in $USER_DIR/.*; do
    if [ -d "$file" ]; then
        if [[ "$file" == *.config* && "$file" != *.config-backups* ]]; then
            BACKUP="-last-backup"
            mv $file "$file$BACKUP"
            mv "$file$BACKUP" "$USER_DIR/.config-backups/"
        fi
    fi
done

if [[ "$1" == *sway* ]]; then
	DISPLAY_MANAGER="sway"
elif [[ "$1" == *hypr* || "$1" == *hyprland* ]]; then
	DISPLAY_MANAGER="hypr"
fi

cp -r "./.config-$DISPLAY_MANAGER" $USER_DIR
mv "$USER_DIR/.config-$DISPLAY_MANAGER" $USER_DIR/.config
