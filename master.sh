#!/bin/bash
sudo docker swarm init --advertise-addr=10.10.10.100
sudo docker swarm join-token worker | grep docker > /vagrant/worker.sh
sleep 15
docker service create --name web --replicas 3 -p 80:80 nginx