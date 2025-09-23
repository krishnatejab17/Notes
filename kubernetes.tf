#This is complete Kubernetes notes file

/*
Pod - A pod is the smallest deployable unit in Kubernetes. It represents a single instance of a running process in your cluster. A pod can contain one or more containers that share the same network namespace and storage.
A pod is ephemeral, meaning it can be created, destroyed, and recreated as needed. Pods are typically used to run a single application or service, and they can be scaled up or down based on demand.
*/
/*
Service - A service is an abstraction that defines a logical set of pods and a policy by which to access them. Services provide a stable IP address and DNS name for a set of pods, allowing other components in the cluster to communicate with them. Services can be used to load balance traffic across multiple pods, and they can also be used to expose
pods to the outside world.
*/
/*
Deployment - A deployment is a higher-level abstraction that manages a set of replicas of a pod. Deployments provide declarative updates to pods and replica sets, allowing you to easily scale up or down the number of replicas, roll out new versions of your application, and roll back to previous versions if needed. Deployments also provide features like health checks and automatic rollouts, making it easier to manage the lifecycle of your application.
*/
/*
ConfigMap - A ConfigMap is a Kubernetes object that allows you to store configuration data as key-value pairs. ConfigMaps can be used to store configuration data for your applications, such as database connection strings, API keys, or other settings. ConfigMaps can be mounted as files or environment variables in your pods, making it easy to manage configuration data separately from your application code.
*/
/*
Secret - A Secret is a Kubernetes object that allows you to store sensitive information, such as passwords, API keys, or certificates. Secrets are similar to ConfigMaps, but they are designed to be more secure and are typically used for storing sensitive data that should not be exposed in plain text. Secrets can be mounted as files or environment variables in your pods, and they can also be used to authenticate with external services.
*/
/*Namespace - A namespace is a logical partition of a Kubernetes cluster that allows you to group related resources together. Namespaces provide a way to isolate resources and manage access control within a cluster. Each namespace has its own set of resources, including pods, services, deployments, and other objects. Namespaces can be used to separate different environments (e.g., development, staging, production) or to group resources
by team or project.
*/
/*
Ingress - An Ingress is a Kubernetes object that provides a way to expose HTTP and HTTPS services to the outside world. Ingresses allow you to define rules for routing traffic to different services based on the hostname or path of the request. Ingresses can also provide features like SSL termination, load balancing, and URL rewriting. Ingresses are typically used in conjunction with a load balancer or reverse proxy to provide external access to your services.
*/
/*StatefulSet - A StatefulSet is a Kubernetes object that manages the deployment and scaling of stateful
applications. StatefulSets provide features like stable network identities, persistent storage, and ordered deployment and scaling. StatefulSets are typically used for applications that require stable network identities, such as databases or message queues. Each pod in a StatefulSet has a unique identity and can be addressed by its hostname, making it easier to manage stateful applications in a Kubernetes cluster.
*/
/*DaemonSet - A DaemonSet is a Kubernetes object that ensures that a copy of a pod is running on all or a subset of nodes in a cluster. DaemonSets are typically used for deploying
system-level services, such as logging agents, monitoring agents, or network proxies. DaemonSets ensure that the specified pod is running on each node, and they automatically add or remove pods as nodes are added or removed from the cluster.
*/
/*Helm - Helm is a package manager for Kubernetes that allows you to easily deploy and manage applications in a Kubernetes cluster. Helm uses charts, which are pre-configured packages of Kubernetes resources, to simplify the deployment process. Helm charts can include everything needed to run an application, including deployments, services, ConfigMaps, and other resources. Helm also provides features like versioning, dependency management, and rollbacks, making it easier to manage complex applications in a Kubernetes cluster.
*/
/*Pod ecxample file
apiVersion: v1
kind: Pod   
metadata:
  name: my-pod
  labels:
    app: my-app
spec:
    containers:
    - name: my-container
        image: nginx:latest
        ports:
        - containerPort: 80
    */

/*Service example file
apiVersion: v1
kind: Service
metadata:
  name: my-service
spec:
  selector:
    app: my-app # This should match the label of the pod you want to expose
    ports:
    - protocol: TCP
      port: 80 # The port that the service will listen on
      targetPort: 80 # The port that the pod is listening on
    type: LoadBalancer # This will create an external load balancer to expose the service
*/
/*Deployment example file
apiVersion: apps/v1
kind: Deployment
metadata:
  name: my-deployment
spec:
  replicas: 3 # Number of pod replicas to create
    selector:
        matchLabels:
        app: my-app # This should match the label of the pod you want to manage
    template:
        metadata:
        labels:
            app: my-app
        spec:
            containers:
            - name: my-container
                image: nginx:latest
                ports:
                - containerPort: 80
*/
/*ConfigMap example file
apiVersion: v1
kind: ConfigMap
metadata:
  name: my-config
data:
  my-key: my-value
*/
/*Secret example file
apiVersion: v1
kind: Secret
metadata:
  name: my-secret
type: Opaque
data:
  my-key: bXktc2VjcmV0LXZhbHVl
*/
/*Namespace example file
apiVersion: v1
kind: Namespace
metadata:
  name: my-namespace
*/
/*Ingress example file
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: my-ingress
spec:
  rules:
  - host: my-app.example.com
    http:
      paths:
      - path: /
        pathType: Prefix
        backend:
          service:
            name: my-service
            port:
              number: 80        
*/
/*StatefulSet example file
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: my-statefulset
spec:
  serviceName: "my-service"
    replicas: 3
    selector:
        matchLabels:
        app: my-app
    template:

        metadata:
        labels:
            app: my-app
        spec:
            containers:
            - name: my-container
                image: nginx:latest
                ports:
                - containerPort: 80
                volumeMounts:
                - name: my-storage
                    mountPath: /usr/share/nginx/html
    volumeClaimTemplates:
    - metadata:
        name: my-storage
        spec:
            accessModes: [ "ReadWriteOnce" ]
            resources:
                requests:
                storage: 1Gi
*/
/*DaemonSet example file
apiVersion: apps/v1 
kind: DaemonSet
metadata:
    name: my-daemonset  
spec:
    selector:
        matchLabels:
        app: my-app
    template:
        metadata:
        labels:
            app: my-app
        spec:
            containers:
            - name: my-container
                image: nginx:latest
                ports:
                - containerPort: 80
*/  
/*Helm - Helm uses charts, which are pre-configured packages of Kubernetes resources, to simplify the deployment process. Helm charts can include everything needed to run an application, including deployments, services, ConfigMaps, and other resources. Helm also provides features like versioning, dependency management, and rollbacks, making it easier to manage complex applications in a Kubernetes cluster.
To install Helm, you can follow the instructions on the official Helm website: https://helm.sh/docs/intro/install/
Once you have Helm installed, you can use it to deploy applications to your Kubernetes cluster. Here are some basic Helm commands:
- helm repo add <repo-name> <repo-url>: Add a Helm chart repository
- helm search repo <chart-name>: Search for a Helm chart in the added repositories
- helm install <release-name> <chart-name>: Install a Helm chart
- helm upgrade <release-name> <chart-name>: Upgrade an existing Helm release
- helm rollback <release-name> <revision>: Rollback to a previous revision of a Helm release
- helm uninstall <release-name>: Uninstall a Helm release

Helm chart example file
apiVersion: v2
name: my-chart
description: A Helm chart for Kubernetes
type: application
version: 0.1.0
appVersion: "1.16.0"
dependencies:
- name: nginx
  version: 1.0.0
  repository: https://charts.bitnami.com/bitnami
*/