all: run

run:
	uv run ansible-playbook site.yml -K

clean:
	uv clean
	sudo rm -vf /root/.my.cnf
	sudo DEBIAN_FRONTEND=noninteractive apt-get purge --auto-remove --purge -y mariadb-server apache2 php8.2-fpm php8.2-mysql < /dev/null
	sudo rm -rfv /var/lib/mysql
	sudo rm -rfv /var/www/html/*
	sudo rm -rfv /etc/php/8.2
	uv venv --clear
