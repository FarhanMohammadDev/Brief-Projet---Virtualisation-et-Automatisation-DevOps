# #!/usr/bin/env bash
# set -e

# # تحديث النظام
# apt-get update -y
# apt-get upgrade -y

# # تثبيت Nginx وأدوات أساسية
# apt-get install -y nginx git rsync curl vim

# # تحضير مجلد الويب
# mkdir -p /var/www/html
# if [ -d /vagrant/website ] && [ "$(ls -A /vagrant/website)" ]; then
#   rsync -a --delete /vagrant/website/ /var/www/html/
# else
#   echo "<h1>Welcome to web-server (Vagrant)</h1>" > /var/www/html/index.html
# fi

# chown -R www-data:www-data /var/www/html
# systemctl enable --now nginx

# # تثبيت SSH للتأكد من إمكانية الدخول
# apt-get install -y openssh-server
# systemctl enable --now ssh

#!/usr/bin/env bash
set -e

# تحديث النظام
apt-get update -y
apt-get upgrade -y

# تثبيت Nginx وأدوات أساسية
apt-get install -y nginx git rsync curl vim

# تثبيت MySQL Client للاتصال بسيرفر قاعدة البيانات
apt-get install -y mysql-client-core-8.0

# تحضير مجلد الويب
mkdir -p /var/www/html
if [ -d /vagrant/website ] && [ "$(ls -A /vagrant/website)" ]; then
  rsync -a --delete /vagrant/website/ /var/www/html/
else
  echo "<h1>Welcome to web-server (Vagrant)</h1>" > /var/www/html/index.html
fi

chown -R www-data:www-data /var/www/html
systemctl enable --now nginx

# تثبيت SSH للتأكد من إمكانية الدخول
apt-get install -y openssh-server
systemctl enable --now ssh
