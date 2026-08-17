# Simulado 05 - Resumo de Serviços AWS

## Computação

1. **Amazon EC2 Spot Instances (reforço)** — capacidade ociosa com desconto de até 90%; ideal para cargas stateless, tolerantes a interrupção (batch, jogos de ingestão, contêineres). Tema recorrente neste simulado: aparece em pelo menos 5 questões diferentes como resposta correta para otimização de custo.
2. **AWS Global Accelerator (reforço)** — roteia tráfego pela backbone global da AWS via IPs estáticos anycast; usado com NLB para UDP/baixa latência e com múltiplos endpoints (NLB, ALB, CloudFront) para otimização multi-região.
3. **AWS Fargate / Amazon ECS (reforço)** — execução de contêineres sem gerenciar servidores; padrão de resposta para "migrar com mínimo esforço" e "reduzir sobrecarga de gerenciamento de infraestrutura".
4. **Cluster Placement Group** — agrupamento físico de instâncias EC2 na mesma AZ para minimizar latência de rede e maximizar throughput; usado em cargas HPC fortemente acopladas.
5. **Compute Savings Plans vs EC2 Instance Savings Plans** — Compute Savings Plans são mais flexíveis, aplicando-se a EC2, Fargate e Lambda simultaneamente; preferíveis quando a carga é distribuída entre múltiplos serviços de computação.

## Armazenamento

6. **Amazon S3 Object Lock — Compliance Mode vs Governance Mode (reforço)** — Compliance Mode é imutável mesmo para a conta raiz durante o período de retenção; Governance Mode permite exceções com permissões especiais. Compliance é sempre a resposta quando o enunciado exige imutabilidade absoluta.
7. **S3 Object Lock — Legal Hold** — trava sem data de expiração definida, usada quando a decisão de liberação é futura/indefinida (ex.: processos judiciais), diferente de um período de retenção fixo.
8. **S3 Storage Lens** — ferramenta de visibilidade e métricas de uso do S3 em escala de conta/organização, incluindo relatórios de uploads multipartes incompletos; não confundir com AWS Config (compliance de configuração) ou SCP (apenas restrição).
9. **S3 Lifecycle Policies (reforço)** — automação de transição entre classes de armazenamento (Standard → Glacier Deep Archive); padrão recorrente para retenção de longo prazo com custo mínimo.
10. **AWS Snowball** — dispositivo físico de transferência de dados em massa offline; usado quando o volume de dados excede a capacidade prática de um link de rede dentro do prazo exigido (regra prática: se a transferência pela rede levaria mais de ~1 semana, considerar Snowball).
11. **AWS DataSync + DataSync Agent** — automação de transferência de dados de fontes on-premises (NFS/SFTP) para serviços AWS (EFS, S3); exige um agente instalado localmente que se conecta à "location" de origem.
12. **Hierarquia de armazenamento por camada de desempenho** — EBS (alto desempenho, anexado a instância) → S3 (durável, acesso frequente) → S3 Glacier (frio, raramente acessado). Padrão de resposta em cenários de "10TB hot / 300TB warm / 900TB cold".

## Banco de Dados

13. **Amazon Aurora Auto Scaling com Aurora Replicas (reforço)** — escala automaticamente réplicas de leitura conforme demanda, mantendo HA multi-AZ; resposta padrão para cargas de leitura imprevisíveis com necessidade de alta disponibilidade.
14. **RDS Multi-AZ (reforço)** — réplica síncrona em standby com failover automático; sempre a resposta para eliminar ponto único de falha em cenários de perda de dados por falha de infraestrutura.
15. **RDS Storage Autoscaling** — expande automaticamente o armazenamento alocado sem downtime quando o espaço livre cai abaixo de um limite; resposta padrão para "disco quase cheio" com mínimo esforço operacional.
16. **RDS Custom** — variante do RDS que permite acesso ao sistema operacional subjacente para customizações específicas de banco (ex.: Oracle), mantendo parte da automação gerenciada; diferente do RDS padrão (sem acesso ao SO) e do EC2 puro (sem automação).
17. **AWS DMS com replicação contínua (CDC) (reforço)** — Change Data Capture mantém o banco de origem online e sincronizado durante toda a migração, sem downtime significativo; sempre combinado com um servidor de replicação DMS.
18. **DynamoDB PITR + Streams (reforço)** — Point-in-Time Recovery garante RPO de segundos; Streams captura mudanças para auditoria. Combinação padrão para requisitos de baixo RPO e trilha de auditoria em NoSQL.

## Rede

19. **NLB (Network Load Balancer) (reforço)** — camada 4, único balanceador entre os listados que suporta tráfego UDP; sempre a resposta para jogos/streaming UDP.
20. **NAT Gateway por AZ (reforço)** — um NAT Gateway por Zona de Disponibilidade evita ponto único de falha e mantém tráfego de saída dentro da mesma AZ (reduzindo custo de transferência cross-AZ).
21. **VPC Gateway Endpoint para S3 (reforço)** — permite tráfego totalmente privado entre a VPC e o S3, sem passar pela internet pública e sem custo adicional de NAT; diferente do NAT Gateway, que ainda depende de um caminho de rede externo.
22. **CloudFront Multi-Origin** — uma única distribuição pode combinar S3 (estático) e ALB (dinâmico) como origens diferentes, com cache behaviors distintos por path, permitindo acelerar conteúdo misto sob um único domínio.
23. **Egress-only Internet Gateway** — usado exclusivamente para tráfego IPv6 de saída; não serve para cenários IPv4 (pegadinha comum).

## Segurança

24. **AWS WAF vs Shield vs Shield Advanced (reforço)** — WAF protege contra injeção de SQL/XSS (camada 7); Shield Advanced protege contra DDoS em grande escala com resposta especializada (DRT); Firewall Manager gerencia WAF centralizadamente entre contas.
25. **AWS KMS (reforço)** — serviço central para criação/gerenciamento de chaves de criptografia; sempre a resposta para "infraestrutura escalável de gerenciamento de chaves", nunca ACM (certificados TLS) ou MFA (autenticação).
26. **SSE-KMS com CMK e rotação automática (reforço)** — permite auditoria via CloudTrail e rotação automática anual; sempre superior a SSE-S3 (sem controle de chave) e SSE-C (chave gerenciada externamente) quando há exigência de auditoria/rotação.
27. **AWS Secrets Manager (reforço)** — rotação automática nativa de credenciais de banco de dados (RDS/Aurora), incluindo replicação multi-região de segredos; sempre preferível ao Parameter Store quando é exigida rotação automática.
28. **Origin Access Identity (OAI) (reforço)** — mecanismo para restringir acesso a um bucket S3 exclusivamente via CloudFront, bloqueando acesso direto por URL do S3.
29. **AWS Organizations SCPs + AWS Config (combinação para compliance regional)** — SCPs previnem ações (criação de IGW, uso de regiões não permitidas) e AWS Config detecta e alerta sobre recursos não conformes; usados em conjunto para cenários de residência de dados (data residency).
30. **Contatos alternativos da conta AWS + listas de distribuição para e-mail raiz** — prática recomendada para garantir que notificações críticas da conta raiz cheguem a múltiplos administradores sem expor a caixa de entrada raiz a todos os usuários da organização.
31. **CloudWatch Cross-Account Observability** — permite que uma conta de monitoramento centralizada visualize métricas/logs de múltiplas contas-membro via CloudFormation template padronizado, sem necessidade de usuários IAM por conta.
32. **Presigned URL (S3) (reforço)** — URL temporária que concede acesso direto e limitado a um objeto/ação no S3, eliminando a necessidade de um servidor intermediário no fluxo de upload/download.
33. **IAM Resource-Based Policy — princípio do menor privilégio** — para permitir que um serviço (ex.: EventBridge) invoque uma função Lambda, a policy deve especificar a ação exata (lambda:InvokeFunction) e o principal exato (events.amazonaws.com), nunca "*" ou ações amplas (lambda:*).

## Integração / Mensageria

34. **SQS FIFO (reforço)** — garante ordem estrita e deduplicação; resposta padrão sempre que o enunciado exigir "ordem exata" ou "prevenção de duplicação" (pedidos, pagamentos, eventos financeiros).
35. **Padrão Fan-out SNS → múltiplas filas SQS (reforço)** — um único evento SNS distribuído para múltiplas filas SQS processadas de forma independente e resiliente; padrão para atualizar vários sistemas de destino a partir de um único evento.
36. **SNS com destino de fallback SQS** — configurar uma fila SQS como destino de fallback do SNS garante retenção de mensagens não entregues por falhas transitórias, eliminando necessidade de reprocessamento manual.
37. **Amazon MQ ativo/standby (reforço)** — substitui brokers self-managed (RabbitMQ/ActiveMQ em EC2) por um serviço gerenciado com failover automático entre duas AZs; combinado com RDS Multi-AZ é o padrão de menor esforço para redesenho de arquiteturas de mensageria com alta disponibilidade.
38. **EventBridge com múltiplos destinos** — permite rotear um único evento para múltiplos serviços (ex.: Lambda e SageMaker Pipelines) simultaneamente, superando as notificações de evento S3 tradicionais em flexibilidade de destinos.

## Big Data / Analytics

39. **AWS Glue Job Bookmarks (reforço)** — rastreia dados já processados entre execuções, evitando reprocessamento em ETLs incrementais diários.
40. **CloudWatch Logs Subscription Filter → Kinesis Data Firehose → OpenSearch (reforço)** — padrão para ingestão de logs quase em tempo real no OpenSearch, sem necessidade de código customizado (Lambda) ou agentes adicionais.
41. **Amazon Athena (reforço)** — consulta SQL serverless diretamente sobre dados no S3; preferível a provisionar um banco RDS quando a arquitetura deve ser serverless e o volume de consulta é esporádico.

## Governança / Custos

42. **Mix Reserved + Spot (reforço)** — carga-base previsível cobre com Reserved Instances; picos variáveis e tolerantes a interrupção cobrem com Spot; padrão de menor custo para cargas com componente fixo + variável.
43. **Target Tracking Scaling Policy (reforço)** — ajusta a capacidade automaticamente para manter uma métrica-alvo constante (ex.: CPU 40%); mais simples e direto que simple scaling policies baseadas em alarmes manuais.
44. **CloudWatch Composite Alarms** — combina múltiplas condições (ex.: CPU E IOPS) em uma única regra lógica para reduzir falsos alarmes causados por picos isolados de métricas individuais.

### Padrões recorrentes do simulado

- **Spot Instances como resposta padrão de custo**: sempre que o enunciado descrever uma carga "stateless" e "tolerante a interrupção", a resposta de menor custo é Spot — independente da plataforma de orquestração (EC2 ASG, ECS ou EKS), escolhida conforme o contexto já existente no enunciado.
- **Compliance Mode vs Governance Mode do S3 Object Lock**: "imutável mesmo para administradores/conta raiz" = Compliance; "pode ter exceções com permissão especial" = Governance; "sem prazo definido, decisão futura" = Legal Hold.
- **VPC Endpoint vs NAT Gateway para acesso privado ao S3**: quando o requisito é "nunca passar pela internet pública", a resposta é sempre VPC Gateway Endpoint, nunca NAT Gateway (que ainda depende de um caminho de rede externo, mesmo que controlado).
- **Secrets Manager vs Parameter Store**: rotação automática nativa de credenciais de banco de dados é sempre Secrets Manager; Parameter Store não tem rotação automática nativa e exige solução customizada.
- **NLB para UDP, sempre**: qualquer menção a tráfego UDP (jogos, streaming) elimina automaticamente ALB e API Gateway como opções, restando NLB (com ou sem Global Accelerator).
- **Global Accelerator + NLB/ALB para otimização multi-região**: quando há necessidade de reduzir latência entre múltiplas regiões usando a rede da AWS (em vez da internet pública) com IPs estáticos, a resposta é Global Accelerator.
- **SQS FIFO para prevenção de duplicação e ordem**: qualquer menção a "processamento exatamente uma vez", "sem duplicação" ou "ordem exata de eventos" aponta para SQS FIFO.
- **Migração para serviços gerenciados como redesenho de HA**: ao redesenhar uma arquitetura self-managed em EC2 (filas, bancos de dados) para maior disponibilidade com menor esforço operacional, a resposta é sempre substituir por equivalentes gerenciados (Amazon MQ, RDS Multi-AZ, Aurora) em vez de recriar HA manualmente com múltiplos ASGs.
- **Storage Lens para relatórios agregados multi-conta/região**: métricas de uso do S3 (como uploads multipartes incompletos) agregadas em escala de organização são sempre resolvidas com S3 Storage Lens, não AWS Config nem SCPs.
