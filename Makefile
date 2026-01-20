all: addhost
	mkdir -p /home/lmaume/data/database
	mkdir -p /home/lmaume/data/website
	mkdir -p /home/lmaume/data/logs
	sudo docker compose -f srcs/docker-compose.yml up --build

stop:
	sudo docker compose -f srcs/docker-compose.yml down

clean_data:
	sudo rm -rf /home/lmaume/data/database/*
	sudo rm -rf /home/lmaume/data/website/*
	sudo rm -rf /home/lmaume/data/logs/*

addhost:
	sudo chmod 777 /etc/hosts
	sudo echo "127.0.0.1 lmaume.42.fr" >> /etc/hosts
	sudo echo "127.0.0.1 www.lmaume.42.fr" >> /etc/hosts

re: stop all

.PHONY: all stop clean_data addhost
