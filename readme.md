================================================================================
🚀 MEU APP NO KUBERNETES COM MONITORAMENTO
================================================================================

Projeto simples para demonstrar habilidades com Docker, Kubernetes, Prometheus e
Git. Uma aplicação web containerizada, deployada em um cluster Kubernetes com
monitoramento básico.

================================================================================
📋 ÍNDICE
================================================================================

1. Sobre o Projeto
2. Tecnologias
3. Pré-requisitos
4. Como Executar
5. Estrutura do Projeto
6. Monitoramento
7. Próximos Passos
8. Autora

================================================================================
📖 SOBRE O PROJETO
================================================================================

Aplicação web simples (página HTML com contador de cliques) que é:
- Containerizada com Docker
- Orquestrada no Kubernetes (Kind)
- Monitorada com Prometheus
- Versionada com Git

O que o projeto demonstra:
- Criação de imagens Docker
- Deploy no Kubernetes (Deployment, Service, Namespace)
- Escalabilidade (2 replicas)
- Monitoramento com Prometheus
- Documentação clara e organizada

================================================================================
🛠️ TECNOLOGIAS
================================================================================

Docker        -> Containerização da aplicação
Kubernetes    -> Orquestração dos containers
Kind          -> Cluster Kubernetes local
Prometheus    -> Coleta de métricas
Git           -> Versionamento

================================================================================
📋 PRÉ-REQUISITOS
================================================================================

Antes de executar, certifique-se de ter instalado:
- Docker
- Kind
- kubectl
- Git

================================================================================
🚀 COMO EXECUTAR
================================================================================

1. Clone o repositório:
   git clone https://github.com/Ericaferrs/meu-app-k8s.git
   cd meu-app-k8s

2. Crie o cluster Kind:
   kind create cluster --name kind

3. Execute o deploy:
   chmod +x deploy.sh
   ./deploy.sh

   O script irá:
   - Remover recursos antigos (se existirem)
   - Buildar a imagem Docker
   - Carregar a imagem no Kind
   - Aplicar os manifests Kubernetes
   - Mostrar o status dos pods

4. Acesse a aplicação:
   POD_NAME=$(kubectl get pods -n meu-app -l app=meu-app -o jsonpath='{.items[0].metadata.name}')
   kubectl port-forward -n meu-app pod/$POD_NAME --address 0.0.0.0 8080:80

   Abra no navegador: http://localhost:8080

5. Acesse o Prometheus:
   kubectl port-forward -n meu-app service/prometheus-service --address 0.0.0.0 9090:9090

   Abra no navegador: http://localhost:9090

================================================================================
📊 MONITORAMENTO
================================================================================

O Prometheus está configurado para coletar métricas da aplicação automaticamente.

Métricas disponíveis:
- Status dos pods
- Uso de CPU e memória
- Métricas personalizadas da aplicação

Visualização:
Acesse o Prometheus via port-forward e explore as métricas no console.

================================================================================
📝 SOBRE O CONTADOR
================================================================================

O contador de visitas atualmente é stateless (sem estado):
- Cada pod tem sua própria memória
- O contador zera ao recarregar a página
- Cada usuário tem seu próprio contador

PRÓXIMOS PASSOS:
- [ ] Implementar Redis para contador compartilhado
- [ ] Usar Persistent Volume para persistência
- [ ] Criar dashboard no Grafana
- [ ] Configurar alerts no Prometheus
- [ ] CI/CD com GitHub Actions

================================================================================
Feito por Érica Ferreira
================================================================================