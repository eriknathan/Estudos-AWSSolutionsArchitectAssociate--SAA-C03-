Resumo direto dos serviços AWS cobrados no Simulado 02 (SAA-C03), extraído das perguntas e explicações. Cada item traz a definição objetiva e, quando relevante, a pegadinha associada no simulado. Serviços já detalhados no resumo do Simulado 01 aparecem aqui de forma mais enxuta, com foco no que esse simulado acrescenta.

## Computação

1. **AWS Lambda** — computação serverless orientada a eventos. Acesso a outros serviços deve vir de uma IAM Role anexada à função (nunca credenciais estáticas no código). Pode ser configurada para consumir diretamente de uma fila SQS como fonte de invocação, excluindo a mensagem só após sucesso — padrão para pipelines resilientes e sem estado.
2. **Amazon EC2 — modelos de compra** — On-Demand (base estável/produção), Reserved (carga previsível e contínua), Spot (picos tolerantes a interrupção). Combinar Reserved (base) + Spot (picos) é o padrão de menor custo para filas com volume variável.
3. **Amazon ECS** — orquestração de contêineres. Permissões de acesso a outros serviços (ex.: S3) devem ser dadas via **IAM Role atribuída como `taskRoleArn`** na definição da tarefa — nunca via security group ou usuário IAM.
4. **AWS Fargate** — modo serverless de execução para ECS/EKS, elimina gerenciamento de servidores/cluster. Combinado com **Application Auto Scaling + target tracking** (baseado em métricas do CloudWatch), escala tarefas automaticamente para cima e para baixo — menor esforço operacional que EC2 launch type.
5. **Amazon EKS** — Kubernetes gerenciado; permite migrar clusters Kubernetes on-premises sem alterar manifests. Combinado com Fargate, elimina a gestão de nós.
6. **AWS Elastic Beanstalk** — PaaS gerenciada com suporte nativo a Java, PHP, .NET etc. Suporta múltiplos ambientes com **troca de URL** entre eles — útil para testes de novos recursos e para migrações "lift-and-shift otimizado" com Multi-AZ integrado, sem gerenciar EC2/ALB manualmente.

## Armazenamento

7. **Classes de armazenamento S3** — Standard (acesso frequente); **Standard-IA** (pouco acesso, mas imediato); **One Zone-IA** (mais barata, porém uma única AZ — não usar se precisa resiliência a perda de AZ); **Glacier** (arquivamento, recuperação em minutos/horas); **Glacier Deep Archive** (mais barata, recuperação pode levar 12h+); **Intelligent-Tiering** (padrão de acesso **imprevisível** — move automaticamente entre camadas mantendo resiliência multi-AZ). Quando o padrão de acesso é previsível (ex.: quente só no 1º mês), lifecycle policy direta para a classe certa é mais barata que Intelligent-Tiering.
8. **Amazon EFS** — sistema de arquivos NFS elástico, compartilhado entre instâncias/AZs. Suporte a SMB é limitado — para workloads Windows com ACLs/Active Directory, o FSx for Windows é a escolha correta.
9. **Amazon FSx for Windows File Server** — sistema de arquivos gerenciado com SMB nativo, permissões NTFS e integração com Active Directory; permite acesso simultâneo de múltiplas instâncias EC2 Windows em várias AZs.
10. **Amazon FSx for Lustre** — sistema de arquivos paralelo de altíssima performance para HPC, com acesso concorrente de múltiplas instâncias. Integra nativamente com o **S3** para persistência durável dos dados processados — combinação padrão para simulações científicas/financeiras.
11. **EBS Multi-Attach** — permite que um único volume EBS SSD com IOPS provisionado seja anexado simultaneamente a várias instâncias EC2. Combinado com **cluster placement group** (instâncias fisicamente próximas, menor latência de rede), é a arquitetura ideal para HPC que precisa de armazenamento de bloco compartilhado e baixa latência — EFS não entrega a mesma performance/latência consistente de bloco.
12. **AWS Snowball** — dispositivo físico para transferência offline de grandes volumes quando a largura de banda de rede é insuficiente para o prazo. Se a matemática (banda × tempo disponível) não fecha para mover os dados via rede, Snowball é a resposta, não DataSync/VPN/Transfer Acceleration.
13. **AWS Storage Gateway (modo volume)** — gateway híbrido que expõe um volume de bloco on-premises; não serve para compartilhamento simultâneo entre múltiplas instâncias EC2 (para isso, FSx for Windows).

## Banco de Dados

14. **Amazon RDS Multi-AZ** — replicação **síncrona** para uma standby em outra AZ, com failover automático; reduz downtime e perda de dados sem soluções customizadas. Não é multi-região por padrão — para RPO/RTO baixos entre regiões, use Aurora Global Database.
15. **Amazon RDS — réplicas de leitura** — descarregam tráfego de leitura da instância primária; resolvem gargalo de leitura, mas não gerenciam excesso de **conexões simultâneas** (para isso, RDS Proxy).
16. **Amazon RDS Proxy** — agrupa e reutiliza um pool de conexões entre o app (tipicamente Lambda) e o banco (RDS/Aurora). É a resposta padrão quando o sintoma é "tempos limite de conexão apesar de CPU/memória/disco do banco estarem baixos" — problema de gerenciamento de conexões, não de capacidade computacional.
17. **RDS Storage Auto Scaling** — expande automaticamente o armazenamento do RDS (inclusive for Oracle, que não migra facilmente para Aurora por depender de PL/SQL) conforme a demanda cresce, evitando falha por falta de espaço.
18. **Amazon Aurora** — banco relacional gerenciado de alta performance. **Aurora Global Database** replica quase em tempo real entre regiões com baixa latência — combinado com estratégia **pilot light** (infraestrutura mínima pronta), atinge RTO baixo com menor custo que warm standby ou ativo-ativo.
19. **Amazon DynamoDB** — NoSQL serverless. **TTL (Time-to-Live)** exclui automaticamente itens expirados via atributo de timestamp — solução nativa e gratuita para expurgo de dados antigos, sem Streams/Lambda/scripts. **DAX** é a resposta padrão para "reduzir latência de leitura sem alterar a aplicação nem gerenciar infraestrutura" (ao contrário do ElastiCache, que exige integração manual). Tabelas globais servem para DR multi-região, não para absorver picos de tráfego local.
20. **Amazon ElastiCache (Redis/Memcached)** — cache em memória gerenciado, mas requer integração explícita no código da aplicação — mais esforço operacional que o DAX (que é nativo do DynamoDB). Usado também para **gerenciamento distribuído de dados de sessão** entre instâncias EC2 atrás de um ALB, permitindo escalabilidade horizontal real sem *sticky sessions*.

## Rede e Entrega de Conteúdo

21. **AWS Transit Gateway** — hub central que conecta centenas de VPCs/contas via rotas estáticas a partir de uma conta de rede central. Resposta padrão para "conectar muitas VPCs de forma centralizada e escalável" — VPC Peering não escala (complexidade combinatória) e VPNs múltiplas são caras/complexas.
22. **AWS Direct Connect** — conexão privada dedicada; **uma única conexão compartilhada via Transit Gateway** entre várias VPCs é mais barata que múltiplas conexões Direct Connect dedicadas.
23. **VPC Gateway Endpoint (S3 e DynamoDB)** — rota 100% privada dentro da rede AWS. Resposta padrão sempre que o requisito é "nenhum tráfego pela internet pública" — NAT Gateway, Internet Gateway e instância NAT **não** eliminam a saída para a internet.
24. **VPC Interface Endpoint** — usado para serviços que não suportam Gateway Endpoint; S3 e DynamoDB usam especificamente o tipo **gateway**, não interface (pegadinha recorrente).
25. **Amazon CloudFront** — CDN global. Pode usar como origem tanto um **bucket S3** quanto um **Application Load Balancer** (para conteúdo dinâmico) — reduz latência global via cache nas edge locations sem precisar replicar toda a infraestrutura em múltiplas regiões. Cache pode ser personalizado por cabeçalho (ex.: `Accept-Language`) para conteúdo localizado.
26. **AWS Global Accelerator** — melhora latência/disponibilidade de tráfego TCP/UDP via rede backbone da AWS, mas **não faz cache de conteúdo** — não é a escolha certa para distribuição de mídia estática (isso é CloudFront).
27. **Network Load Balancer (NLB)** — camada 4 (TCP/UDP); não é compatível com AWS WAF (que só funciona com ALB, API Gateway e CloudFront).
28. **Application Load Balancer (ALB)** — camada 7 (HTTP/HTTPS); suporta AWS WAF diretamente e é a origem recomendada no CloudFront para sites dinâmicos.
29. **Gateway Load Balancer (GWLB)** — balanceador especializado para integrar appliances de segurança de terceiros (firewalls virtuais), combinando balanceamento com encapsulamento GENEVE. Resposta padrão para "inspecionar todo o tráfego antes de chegar aos servidores" com o menor esforço operacional — Transit Gateway, NLB e ALB não fazem essa função nativamente.

## Segurança e Identidade

30. **IAM Role (para EC2/Lambda/ECS)** — sempre a resposta certa para "acesso seguro e baseado em papéis" a outro serviço AWS: fornece credenciais temporárias renovadas automaticamente. Usuário IAM com credenciais estáticas, grupo IAM associado a instância, ou política anexada diretamente à instância **não são formas válidas/recomendadas** de conceder acesso.
31. **AWS KMS** — chave gerenciada pelo cliente (CMK) com **rotação automática anual** + **SSE-KMS** no bucket é a combinação de menor esforço operacional para criptografia com rotação obrigatória (rotação manual ou SSE-S3 não atendem).
32. **Bucket Policy — enforcement de criptografia** — negar `PutObject` sem o cabeçalho `x-amz-server-side-encryption` força que todo upload seja criptografado automaticamente; `x-amz-acl` e `aws:SecureTransport` resolvem controle de acesso e criptografia em trânsito, não criptografia em repouso.
33. **AWS Secrets Manager / Systems Manager Parameter Store** — Parameter Store armazena parâmetros criptografados (via KMS) mas **sem rotação automática nativa**; para acesso seguro, a instância precisa de uma IAM Role com permissão de leitura do parâmetro específico + `kms:Decrypt`.
34. **Amazon Cognito** — autenticação/autorização de usuários. Como **autorizador nativo do API Gateway** (user pool authorizer), valida tokens diretamente sem necessidade de uma função Lambda intermediária — menor overhead que Lambda authorizer customizado.
35. **AWS WAF** — firewall de aplicação (camada 7) contra SQL Injection/XSS; suporta regras de **geolocalização** para restringir acesso por país (Security Groups e Network ACLs não têm esse recurso). Funciona com ALB, API Gateway e CloudFront — não com NLB.
36. **AWS Shield Standard vs. Shield Advanced** — Standard é básico e gratuito; **Advanced** oferece mitigação automática de DDoS volumétrico, monitoramento contínuo e suporte 24x7 do DRT — resposta padrão quando o requisito é proteção robusta contra DDoS com mínimo impacto operacional.
37. **Amazon GuardDuty** — detecção de ameaças (analisa logs); **não mitiga DDoS nem bloqueia automaticamente**.
38. **Amazon Macie** — descoberta e proteção de dados sensíveis no S3; não relacionado a DDoS.
39. **AWS Organizations — Service Control Policy (SCP)** — aplicada na unidade organizacional raiz, define o teto de permissões para todas as contas-filhas automaticamente. Resposta padrão para "restringir serviços/ações em todas as contas de forma centralizada e escalável" — cross-account roles por conta, security groups e ACLs não servem para isso.
40. **AWS Lake Formation** — cria um data lake governado sobre fontes existentes (S3 + RDS via conexão JDBC do Glue), com permissões granulares centralizadas para múltiplas equipes, sem duplicar ou mover dados — menor overhead que copiar dados para Redshift/DynamoDB periodicamente via Lambda.
41. **Amazon CloudFront + Origin Access Identity (OAI) + WAF** — combinação padrão para servir um site estático do S3 com segurança: OAI restringe o bucket a ser acessado só pelo CloudFront, e o WAF na distribuição inspeciona todo o tráfego.
42. **URLs assinadas do CloudFront** — mais seguras/granulares que cookies assinados para restringir acesso a conteúdo sensível a aplicações específicas; combinadas com WAF (proteção ativa) e criptografia em repouso via KMS (confidencialidade armazenada) formam proteção em camadas completa.

## Integração e Mensageria

43. **Amazon SQS** — fila gerenciada para desacoplamento assíncrono. Usada como **buffer entre S3 e Lambda** (S3 envia notificação para a fila, Lambda consome e apaga a mensagem só após sucesso) para pipelines resilientes e sem estado; também como buffer entre uma API de alto tráfego e o DynamoDB para não perder gravações por limite de throughput.
44. **Amazon SQS + Dead-Letter Queue (DLQ)** — resposta padrão para "reter mensagens com falha sem impactar o processamento das demais" — Kinesis, SNS e Redis em EC2 não oferecem DLQ nativa nem a mesma simplicidade de retenção configurável (até 14 dias).
45. **Amazon SNS** — pub/sub para notificações; não garante persistência/reprocessamento de mensagens não entregues como o SQS — não deve ser usado como camada de comunicação garantida entre microsserviços.
46. **Amazon API Gateway** — cria/publica/protege APIs; integra nativamente com Cognito (autorização), Lambda (backend serverless) e WAF (proteção). Usage Plans + API Keys controlam quem consome a API — útil contra abuso, combinado com WAF para bloquear tráfego malicioso automaticamente.
47. **Amazon EventBridge** — barramento de eventos serverless; captura chamadas de API (via CloudTrail) em tempo real, como `CreateImage` do EC2, e aciona diretamente um tópico SNS — menor overhead que consultar CloudTrail manualmente via Lambda/Athena.

## Migração de Dados e Big Data

48. **AWS Glue (ETL)** — job agendado que processa e transforma dados (ex.: CSV → carregado no Redshift) sem gerenciar infraestrutura — menor overhead que EMR (mais voltado a big data complexo) ou scripts customizados em EC2/Lambda para esse tipo de integração pontual.
49. **Amazon Athena** — consultas SQL serverless direto sobre S3. Resposta padrão para "análises simples e sob demanda com o mínimo de sobrecarga operacional" sobre dados já armazenados no S3 (logs JSON, relatórios) — Redshift, EMR e CloudWatch Logs adicionam complexidade/custo desnecessários para esse caso.
50. **Apache Parquet + Particionamento no S3** — converter CSV para Parquet (formato colunar) e particionar por colunas de filtro comum (ex.: data, região) reduz o volume de dados escaneado pelo Athena, melhorando performance e confiabilidade das consultas — reduzir o tamanho dos arquivos ou usar objetos únicos muito grandes piora o desempenho.

## Machine Learning

51. **Amazon Transcribe** — converte áudio em texto com reconhecimento de múltiplos falantes (speaker diarization) — não confundir com Rekognition (imagem/vídeo) nem Translate (tradução de idiomas). Combinado com S3 (armazenamento/retenção) e Athena (consultas SQL), atende cenários de auditoria de centrais de atendimento.

## Governança / Alta Disponibilidade / DR

52. **Auto Scaling Group — distribuição em múltiplas AZs** — forma mais simples de alta disponibilidade dentro de uma região, sem alterar código da aplicação; o ALB redireciona automaticamente o tráfego em caso de falha de uma AZ.
53. **Estratégias de Disaster Recovery** — **Pilot Light** (infraestrutura mínima pronta, banco replicado continuamente) oferece o melhor equilíbrio de RTO baixo com custo controlado quando a região de DR não precisa processar carga em operação normal; **Warm Standby** mantém mais capacidade ativa (custo maior); ativo-ativo é desnecessário quando o requisito é só failover.
54. **Amazon CloudWatch — métricas integradas vs. agente customizado** — para monitoramento de memória/CPU em instâncias, as métricas nativas já bastam no planejamento de capacidade; implantar um agente para métricas customizadas só se justifica quando as nativas são insuficientes (evitar overhead desnecessário).

---

### Padrões recorrentes do simulado

- **IAM Role > qualquer forma de credencial estática**: sempre que a pergunta envolve EC2, Lambda ou ECS acessando outro serviço AWS "de forma segura", a resposta é uma IAM Role (instance role, function role ou `taskRoleArn`), nunca usuário IAM, grupo IAM ou chaves no código.
- **VPC Gateway Endpoint** continua sendo a resposta padrão para "tráfego não pode sair para a internet" ao acessar S3/DynamoDB — NAT Gateway, Internet Gateway e instância NAT são sempre distratores.
- **SQS como buffer/desacoplador**: aparece repetidamente como a peça que resolve perda de dados, picos de tráfego e necessidade de reprocessamento entre duas partes de um sistema (S3→Lambda, API→DynamoDB, microsserviços, sistemas de pedidos).
- **RDS Proxy** é a resposta padrão sempre que o sintoma é "erro de conexão/timeout com o banco, apesar de CPU/memória/disco baixos" — sinal de esgotamento do número de conexões simultâneas, não de capacidade computacional.
- **CloudFront resolve latência global sem replicar infraestrutura**: tanto para conteúdo estático (origem S3) quanto dinâmico (origem ALB) — replicar toda a arquitetura em múltiplas regiões é sempre a opção mais cara/complexa e geralmente descartada.
- **WAF (aplicação) vs. Shield (rede/DDoS)**: WAF trata ataques de camada 7 (SQLi, XSS, geolocalização); Shield Advanced trata DDoS volumétrico de rede. Um não substitui o outro, e cada um só se aplica a determinados recursos (WAF não funciona com NLB; Shield Standard não é suficiente para ataques grandes).
