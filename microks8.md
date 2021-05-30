# MicroK8s

More about setting the channel

Check the status
```bash
kubectl get nodes
```

Access Kubernetes
```bash
microk8s start
```

microk8s kubectl get nodes
```bash
kubectl get nodes
```

microk8s kubectl get services
```bash
kubectl get services
```

microk8s kubectl create deployment nginx --image=nginx
```bash
kubectl create deployment nginx --image=nginx
```

microk8s kubectl see more about a deployment
```bash
kubectl create deployment nginx --image=nginx
```

microk8s kubectl get pods
```bash
microk8s kubectl get pods
```

microk8s stop
```bash
microk8s stop
```

microk8s start
```bash
microk8s start
```

microk8s kubectl create services
```bash
kubectl create service nodeport nginx --tcp=80:80
```

## Useful commands for PostgreSQL database containers
`microk8s kubectl exec -it <db-pod_name>  -- psql -U <username>`
```
microk8s kubectl exec -it group-service-database  -- psql -U group-service
```

`microk8s kubectl exec -it <db-pod_name> bash`
```
microk8s kubectl exec -it group-service-database bash
```
This command above might be used to check if the `.sql` files are copied in the docker entry point of a database.
