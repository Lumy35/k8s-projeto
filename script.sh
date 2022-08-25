#!/bin/bash

echo "Criando as imagens do projeto..."

docker build -t projeto1-backend:latest backend/ .
docker build -t projeto1-database:latest database/ .

echo "Realizando o push das imagens para o Docker Hub..."

docker push projeto1-backend:latest
docker push projeto1-database:latest

echo "Criando serviços no Cluster Kubernetes..."

kubectl apply -f ./services.yml

echo "Criando os deployments no Cluster Kubernetes..."

kubectl apply -f ./deployments.yml