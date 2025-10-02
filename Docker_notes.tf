#Docker Notes
/*
Docker ps command used to list all running containers
docker ps -a  #used to list all containers including stopped ones
docker ps -q  #used to list only container IDs
docker ps -l  #used to list only the last created container
docker ps -n 3  #used to list the last 3 created containers

docker stop <container_id>  #used to stop a running container
docker start <container_id>  #used to start a stopped container
docker restart <container_id>  #used to restart a running container
docker rm <container_id>  #used to remove a stopped container
docker rm -f <container_id>  #used to forcefully remove a running container
docker rm $(docker ps -a -q)  #used to remove all stopped containers
docker rm -f $(docker ps -a -q)  #used to forcefully remove all containers
docker logs <container_id>  #used to view the logs of a container

docker images  #used to list all images
docker rmi <image_id>  #used to remove an image
docker rmi -f <image_id>  #used to forcefully remove an image
docker rmi $(docker images -q)  #used to remove all images
docker rmi -f $(docker images -q)  #used to forcefully remove all images
docker pull <image_name>  #used to pull an image from a registry

docker run -it <image_name>  #used to run a container in interactive mode
Example:
docker run -it ubuntu  #used to run an ubuntu container in interactive mode

docker run -d <image_name>  #used to run a container in detached mode
Example:
docker run -d nginx  #used to run a nginx container in detached mode
docker run -p <host_port>:<container_port> <image_name>  #used to run a container with port mapping
Example:
docker run -d -p 8080:80 nginx  #used to run a nginx container in detached mode with port mapping
docker run --name <container_name> <image_name>  #used to run a container with a specific name
Example:
docker run --name mynginx -d -p 8080:80 nginx  #used to run a nginx container in detached mode with port mapping and a specific name
docker run -v <host_directory>:<container_directory> <image_name>  #used to run a container with a volume
Example:
docker run -v /host/data:/container/data mynginx  #used to run a mynginx container with a volume
docker exec -it <container_id> <command>  #used to execute a command in a running container
Example:
docker exec -it mynginx /bin/bash  #used to open a bash shell in the mynginx container
docker inspect <container_id>  #used to view detailed information about a container
docker inspect <image_id>  #used to view detailed information about an image
docker network ls  #used to list all networks
docker network create <network_name>  #used to create a new network
docker network rm <network_name>  #used to remove a network
docker network inspect <network_name>  #used to view detailed information about a network

docker inspect <container_id>  #used to view detailed information about a container like IP address, mounts, etc.
docker inspect <image_id>  #used to view detailed information about an image
docker network ls  #used to list all networks
docker network create <network_name>  #used to create a new network
docker network rm <network_name>  #used to remove a network
docker network inspect <network_name>  #used to view detailed information about a network