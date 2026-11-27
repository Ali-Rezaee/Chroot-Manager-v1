#!/bin/bash
read -p "enter username for make it: " user

useradd "$user"
passwd "$user"

read -p "Where do you want the user's chroot to begin: " chrootpath
mkdir "$chrootpath"/"$user"
root="$chrootpath"/"$user"
chmod 755 "$root"
chown root:root "$root"

mkdir -p "$root"/bin
cp /bin/bash "$root"/bin
mkdir -p "$root"/lib64

bashlib=($(ldd /bin/bash | awk '{print $3}' | grep '^/'))
interpreter=$(readelf -l /bin/bash | awk '/interpreter/ {gsub(/\[|\]/, "", $NF); print $NF}')
cp "$interpreter" "$root/lib64/"

for i in "${bashlib[@]}";do
cp "$i" "$root"/lib64
done

mkdir -p "$root"/dev
dev_device=($(ls -l /dev/{null,zero,random,tty,stdin,stdout,stderr} | \
    awk 'NR==1 || NR==2 || NR==6 || NR==7 {gsub(",", "", $5); print $5, $6}'))
num2=0
num3=0
device=(null random tty zero)

for i in "${!device[@]}";do
mknod -m 666 "$root"/dev/"${device[num2]}" c \
"${dev_device[num3]}" \
"${dev_device[num3+1]}"
((num2++))
((num3+=2))
done

mkdir -p "$root"/dev/pts
mount --bind /dev/pts "$root/dev/pts"
mkdir -p "$root"/home
chown  "$user":"$user" "$root/home"
chmod  777  "$root/home"
mkdir -p "$root"/home/"$user"
chmod -R 777 "$root"/home/"$user"
chown -R "$user":"$user" "$root"/home/"$user"

echo "Match User $user" >> /etc/ssh/sshd_config && \
echo "ChrootDirectory $root" >> /etc/ssh/sshd_config

systemctl restart sshd