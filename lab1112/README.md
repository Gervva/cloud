# lab11

```
helm pull oci://cr.yandex/yc-marketplace/yandex-cloud/ingress-nginx/chart/ingress-nginx \
  --version 4.13.0 --untar

helm install \
  --namespace ingress-nginx --create-namespace \
  ingress-nginx ./ingress-nginx/
```

```
kubectl apply -f manifests/
```

# lab12

```
kubectl delete ingress -n default main-ingress
kubectl delete svc -n default frontend-service backend-service
kubectl delete deploy -n default frontend backend
```

```
cd ./helm-charts/
helm install my-release ./my-web-app -n production --create-namespace
```

## Test

```
kubectl get ingress -n production

curl -i http://<EXTERNAL_IP>/
curl -i http://<EXTERNAL_IP>/api
```
