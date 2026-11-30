### docker run -d -p 8080:80 --name welcome docker/welcome-to-docker

- This command create a new and run the container and you can go to localhost://8080 to see the result.

### docker ps

- This command tell how many container are running in which port and their name, id, status and other things.

### docker logs welcome

- This command logs the package data like which node version used and which OS used.

### docker stop welcome

- Stop the welcome container from running.

### docker ps -a

- Give you all the history of the container running and ran in the past.

### docker start welcome

- Start the welcome container from running.

### docker rm welcome, docker rm -f welcome

- remove the container.

### docker images

- give the result of how many images are created
