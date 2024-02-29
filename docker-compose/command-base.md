- docker compose est un orchestrateur docker
- docker has :
	- docker engine
	- docker compose
	- docker machine
	- docker swarm (mode swarm)

- docker-compose build : build images refrenced as docker file in docker compose file
- docker-compose up : build and run
- docker-compose up -d : detached mode
- docker-compose ps : check services state
- docker-compose start : start services container
- docker-compose stop : stop  services container
- docker-compose rm : remove services container
- docker-compose down : stop and remove services container
- docker-compose scale [SERVICE]=[int] : scale container isntances of service
- docker-compose pull : update images
- docker-compose logs : show logs of lunched services
- package nmap to scan netwok (to discover)
- docker-compose up --build : rebuild images 
- conteneur tarekik : 
  - reverse proxy docker-compose sur les service au lieu d'un reverse proxy standard sur les compsants (IP fixe)
  - redirige une url vers les IP des container qui peuvent étre flottente.
  - peux faire un load balencer
- can use to map volums:
 volumes:
  dbdata: 
    driver: local
    driver_opts:
      type: 'none'
      o: 'bind'
      device: '${PWD}\mongo-data'