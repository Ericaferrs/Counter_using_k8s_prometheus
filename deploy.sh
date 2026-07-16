#!/bin/bash

echo "========================================="
echo "🚀 MEU APP NO KUBERNETES"
echo "========================================="
echo ""
echo "O que você quer fazer?"
echo "  1 - Deploy"
echo "  2 - Limpar tudo"
echo ""
read -p "Digite 1 ou 2: " opcao

if [ "$opcao" == "1" ]; then
    echo ""
    echo "▶️  Iniciando deploy..."
    
    # Remove antigo
    kubectl delete namespace meu-app --ignore-not-found=true
    
    # Build
    cd app && docker build -t meu-app:local . && cd ..
    
    # Carrega no Kind
    kind load docker-image meu-app:local --name kind
    
    # Aplica
    kubectl apply -f k8s/namespace.yaml
    kubectl apply -f k8s/deployment.yaml
    kubectl apply -f k8s/service.yaml
    kubectl apply -f monitoring/prometheus-config.yaml
    kubectl apply -f monitoring/prometheus-deployment.yaml
    
    # Verifica
    sleep 5
    kubectl get pods -n meu-app
    
    echo ""
    echo "✅ Deploy finalizado!"
    echo ""
    echo "Acesse: kubectl port-forward -n meu-app service/meu-app-service 8080:80"

elif [ "$opcao" == "2" ]; then
    echo ""
    echo "▶️  Iniciando limpeza..."
    
    # Remove
    kubectl delete namespace meu-app --ignore-not-found=true
    docker rmi meu-app:local 2>/dev/null
    docker exec -it kind-control-plane crictl rmi meu-app:local 2>/dev/null
    
    echo ""
    echo "✅ Limpeza finalizada!"

else
    echo "Opção inválida! Digite 1 ou 2."
    exit 1
fi
