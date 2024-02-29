- docker run [image-name] : faire tourner une image en one shot
- docker run -di --name [container-name] [image-name] : detach interactive , fait tourner le container en le gardant up
- docker ps -a : list tous les container même arréter
- docker exec -ti [container-name] sh : interagir avec tty  en mode shell
- docker run -tid -p [port-host-machine]:[port-container] --name [container-name] [image-name]
- docker inspect [container-name] : acceder au infos du container
- docker rm -f [container-name] : supprimer le container même s'il trourne (force)
- docker start [container-name] : pour démarer un container
- docker stop [container-name] : pour arreter le container
- Add volums : ==> docker run -tid -p [port-host-machine]:[port-container] -v [host-dir]:[container-dir] --name [container-name] [image-name]
- powershell exemple:  docker run -tid -p 8080:80 -v ${PWD}:/usr/share/nginx/html/ --name nginx-amine nginx
- cmd exemple: docker run -tid -p 8080:80 -v %cd%:/usr/share/nginx/html/ --name nginx-amine nginx
- in windows git-sh : docker run -tid -p 8080:80 -v c:\\Users\\ouchi\\docker-volumes\\://usr//share//nginx//html// --name nginx-amine nginx
- in windows git-sh : MSYS_NO_PATHCONV=1 docker run -tid -p 8080:80 -v `pwd`:/usr/share/nginx/html/ --name nginx-amine nginx
- create volume : docker volume create test-volume
- use volume : docker run -tid -p 8080:80 -v source=test-volume,target=/usr/share/nginx/html --name nginx-amine nginx
- localisation : ~/AppData/Local/Docker/wsl/data
- windows with target volume : 
	- docker volume create --name my_test_volume --opt type=none --opt device=%cd% --opt o=bind
	- docker run -tid -p 8080:80 -v my_test_volume:/usr/share/nginx/html --name amine-nginx nginx
- add env var : 
	- direct : docker run -tid -p 8080:80 --env test=amine -v my_test_volume:/usr/share/nginx/html --name amine-nginx nginx
	- using file : docker run -tid -p 8080:80 --env-file test.lst -v my_test_volume:/usr/share/nginx/html --name amine-nginx nginx

- docker create image: 
	- docker ps : get id
	- docker commit -m "message" [container-id] [new-image-name]:version
- docker file key words :
	- RUN : send command
	- ENV : var env
	- EXPOSE: expose port
	- VOLUME : define volume
	- COPY : cp between host and conatianer
	- ENTRYPOINT : master process
- docker build image : 
	- docker build -t [image-name]:[version] [docker-file-dir]
- docker history [image-name]: show history of used ressources (couche)
- docker rmi [image-name]: delete image
- docker diff [container]: voire la diffirence entre le container (couche ecriture) et l'image de dépare (couche lecture seul)
- mircoservice:
	- SPOF : single point of failure
- docker build --no cache -t [image-name] [docker-file-dir] : build without cache
- on peux utiliser -no cache dans le docker file aussi exemple apt-get update --no-cache
- docker file : les partie les plus cariable en bas car docker a partir du moment ou il utilise pas le cache continue a ne pas l'utiliser
- ip a : list ip address 
- ping [ip-address] : ping machine with ip [ip-address]
- WSL ip commande : ip addr
- WSL host ip address : wsl hostname -i
- docker network :
	- create bridge network : docker network create -d bridge --subnet [ip-network-mask] [network-name]
	- docker network ls : list networks
	- docker inspect [element] : show detail setting
	- run container on network : docker run -tid --name [container-name] --network [network-name] [image-name]
	- exec commande on fly : docker exec -ti conteneur1 ip a
	- docker run -tid --name [container-name] --net none [image-name] : aucune ouverture reseau
	- docker run -tid --name [container-name] --net host [image-name] : ouverture reseau au host seulement
	- docker run -tid --name [container-name] --net [container-name] [image-name] :  ouverture reseau au container seulement
	- docker run -tid --name [container-name] --link [container-name] [image-name] :  ouverture reseau au container seulement en l'ajoutant dans /etc/hosts
	- --add-host [nom-host]:[ip] : add to /etc/hosts external machine ip => docker run -tid --name test-container--add-host test-hsot:122.0.25.3 alpine
	- --dns : add dns resolver (etc/resolve.conf)
- docker securité : chager les droit du process docker sur linux (root par defaut)
- docker tag :
	- docker tag [image-source]:[version] [image-dest]:[version]
	- avec un registry :
		* docker login registry.gitlab.com
		* docker tag myalpine:v1.0 registry.gitlab.com/ouchihaamine/test/myalpine:v1.0
		* docker push registry.gitlab.com/ouchihaamine/test/myalpine:v1.0
- docker image to tar :
	- docker save -o [tar-name].tar [image-name]:[version]
	- docker load -i [tar-name].tar

- docker run -d --name [container-name] [image-name] sleep 600 : container sleep for 600 sec.
- docker run -d --name [container-name] [image-name] [commande]
- docker rm -f $(docker ps -aq) : remove all container / work in bash
- docker images = docker image ls
- docker system prune : clean all container / volume / network / images / cache 
- docker run -rm : remove container after execution
- dump volume using intermediaire container :
	- docker run --rm -v [volume-to-dump]:[temp-src-dir] -v [tmp-dir]:[temps-dest-dir] -u root alpine tar -czvf [temps-dest]/[tar-name].tar.gz [temp-src-dir]

- pour créer une registry docker faire :(mettre des droit sur les directory créer)
	- créer un certificat : 
		* mkdir cert
		*opessl req -x509 -newkey rsa:4096 -nodes -keyout cert/myregistry.key -out certs/myregistry.cert -day 365  -subj /CN=myregistry.my
	- créer un user et un mdp de la registry :
		* mkdir passwd
		* docker run --entrypoint htpasswd registry:2 -Bbn xavki password > passwd/htpasswd-file
	- créer un docker compose : docker-compose-registry.yml

- docker build -t [image-tag] -f [docker-file-name] [docker-file-dir-path]
- utiliser ENTRYPOINT pour le processus principal et CMD pour les argument par default
	- exemple : 
		* CMD["--help"] ENTRYPOINT["ping"] 
		* ainsi on peux surcharger les parametre par defaut
- des Layer sont générer pour chaque commande run donc si :
	- RUN télécharger fichier volumineux
	- RUN utiliser 
	- RUN supprimer
	- cela implique que l'image trimbale le fichier comme layer 
	- donc faire RUN télécharger fichier volumineux & RUN utiliser & RUN supprimer
	- c'est le cas pour les secret aussi
- telecharger "DIVE" outils utilistaire pour nous guider dans l'optimisation des images docker
- format display ps : docker ps -a --format "table {{.ID}}\t{{.Mounts}}"



