# IIQ 8.5 Kubernetes Lab (Local)

This repo spins up a repeatable local K8s lab for SailPoint IdentityIQ (IIQ) 8.5 with:
- MySQL 8 DB (StatefulSet + PVC)
- Separate IIQ UI and Task Deployments
- 2 UI pods + 2 Task pods
- iiq.properties per role (UI vs Task) via ConfigMap
- DB password via Secret

## Prereqs
- Kubernetes locally: Docker Desktop K8s OR kind OR minikube
- kubectl
- docker
- (if using kind) kind

## Provide vendor assets (NOT committed)
Place these files:
- `docker/assets/identityiq.war`
- `docker/assets/mysql-connector-j-8.0.xx.jar`

## Bring up
```bash
./scripts/up.sh
```
## Access UI

kubectl -n iiq port-forward svc/iiq-ui 8080:8080
# open http://localhost:8080/identityiq

## Tear down
```bash
./scripts/down.sh
```
## Tail Logs
```bash
./scripts/logs.sh ui
./scripts/logs.sh task
./scripts/logs.sh mysql
```

