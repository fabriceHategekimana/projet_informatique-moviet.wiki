# Kubernetes
C'est un orchestrateur de conteneur d'application. Il permet la gestion et la scalabilité facilités de nos projet.

![orchestre](https://external-content.duckduckgo.com/iu/?u=http%3A%2F%2Fchorus.e-monsite.com%2Fmedias%2Fimages%2Fdyn002-original-750-482-pjpeg-2625226-0ffe8448d293ae1865b8459ea6f2883e.jpg&f=1&nofb=1)
Kubernetes est le chef d'orchestre, les conteneurs sont les instruments et les différents composants sont comme les musiciens.

## Le cluster Kubernetes
Le cluster kubernetes est composé de noeuds (nods), on peut considérer chaque noeud comme un ordinateur (ou un cpu) qui travail (comme en parallélisme).
Chaque noeuds peut avoir plusieurs composants. On discutera surtout de ces composants:
- pods
- deployments
- services

Il y en a d'autres, mais ce sont les trois plus importants pour le developpement d'un projet.

### Les pods
Les pods sont la plus petite unité gérable dans kubernetes. Généralement, ils ne contiennent qu'un seul container. C'est pourquoi on préfère les considérer comme un seul container.  
Pour être plus correct, un pods est un container avec toutes les informations nécessaire pour que Kubernetes puisse le manipuler.


### Les deployments
Permettent de déployer des ensembles de pods/réplicats qui respectent certaines contraintes. Le but est de pouvoir faire des ajustement sur une configuaration de pods plutôt que de le faire sur chaque pod un par un. Kubernetes met automatiquement à jour un déploiment lorsqu'on fait une requête de modification.

### Les services
Permet de gérer la "connexion" entres les différents pods parmits les nodes du cluster et même à l'exterieur. En attribuant un services à un pod, on lui donne une adresse permanante. Si le pod meurt, kubernetes le remplace mais garde la même addresse grâce au service, comme ça on peut toujours assurer un même service même si la ressource change. Il y a différent type de services:
- type clusterIP: expose le service dans un IP interne (seulement accessible par les composants de kubernetes)
- type NodePort: rend le service accessible en dehors du cluster. On peut y accèder à l'addresse "ExternalIP:nodePort"
- type LoadBalancer: rend le service accessible et gère la redirection des requêtes selon la répartition de charge. Crée d'autre services si besoins.
- ExternalName: donne un port d'accès plus personnalisé. C'est généralement le nom de domaine.

# Installation
Pour ce projet microk8s est suffisant.
Les étapes d'installation s'inspirent de cette [source](https://microk8s.io/).
Sur linux (si vous disposer du gestionnaire de paque snap) suffit d'utiliser cette commande:
```bash
sudo snap install microk8s --classic
```

Si vous souhaitez utiliser directement la commande kubectl il faudra juste ajouter cette ligne dans votre fichier de configuration ~/.bashrc:
```bash
alias kubectl="microk8s kubectl"
```

À partir de là vous pouver start le serveur avec:
```bash
microk8s start
```

Nous avons donc maintenant ce qu'il nous faut pour le service.

# S'informer sur le cluster
On peut interroger le cluster à l'aide de la commande `kubectl get` et préciser les différents composants.

```bash
kubectl get nodes
```

```bash
kubectl get services
```

```bash
kubectl get deployments
```

```bash
kubectl get pods
```

```bash
kubectl get secrets
```

# Créer dans le cluster
On peut aussi créer différentes composants dans kubernetes. Il y a deux méthodes:

- En ligne de commande
- Avec des fichiers de configuration

Pour les personnes qui on un peut toucher à docker, la méthodologie cli ou fichier de configuration est à peu près pareil.

```bash
kubectl get 
```

## Créer en ligne de commande
Pour créer un composant avec la ligne de commande il suffit juste de faire un `kubctl create` accompagné du component désiré et des paramètres qu'il nous faut.

Par exemple pour lancer un container nginx:  
```bash
kubectl create deployment nginx --image=nginx
```

Pour spécifier d'autre informations, il suffit de les mettres en paramètre dans la commande. On ne va pas plonger en détail car c'est surtour pour faire des petits essaie. Pour plus d'information, vous pouvez aller consulter la documentation.


## Créer avec des fichiers de configuration
Les paramètres qu'on peut mettre dans la commande de création peuvent aussi être mis dans des fichiers de configuration. Comme l'exemple de tout à l'heure, on peut créer un fichier nginx qu'on va nommer `nginx.yaml`.  

```yaml
apiVersion: extensions/v1beta1
kind: Deployment
metadata:
  name: nginx-deployment
spec:
  replicas: 1
  template:
    metadata:
      labels:
        app: nginx
    spec:
      containers:
      - name: nginx
        image: nginx:latest
        ports:
        - containerPort: 80
```

```bash
kube create -f nginx.yaml
```

On a une introduction sur les premières lignes et chaque `spec` spécifie une entité/component.
Pour le reste vous pouvez voir plus de détail dans les fichiers des deploiement du projet.
