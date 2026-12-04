1. Start your stopped pg container
   Docker start pg

2. Open psql inside it
   I don't know this is a long command docker exec -it pg psql -U postgres, But what it do?

3. List running containers, then also the stopped ones
   docker ps

4. Read a container's logs
   docker logs pg

5. Stop, start and remove a container
   docker start pg
   docker stop pg
   docker rm pg and what -v flag or and what -f flag for.

6. Run Postgres 18 with a named volume and a port
   don't know.

7. List volumes
   docker volumes ls
