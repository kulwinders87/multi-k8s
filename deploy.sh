docker build -t kulwinders/multi-client:latest -t kulwinders/multi-client:$SHA -f ./client/Dockerfile ./client
docker build -t kulwinders/multi-server:latest -t kulwinders/multi-server:$SHA -f ./server/Dockerfile ./server
docker build -t kulwinders/multi-worker:latest -t kulwinders/multi-worker:$SHA -f ./worker/Dockerfile ./worker
docker push kulwinders/multi-client:latest
docker push kulwinders/multi-server:latest
docker push kulwinders/multi-worker:latest

docker push kulwinders/multi-client:$SHA
docker push kulwinders/multi-server:$SHA
docker push kulwinders/multi-worker:$SHA

kubectl apply -f k8s
kubectl set image deployment/server-deployment server=kulwinders/multi-server:$SHA
kubectl set image deployment/client-deployment server=kulwinders/multi-client:$SHA
kubectl set image deployment/worker-deployment server=kulwinders/multi-worker:$SHA