Resumo direto dos serviços AWS cobrados no Simulado 01 (SAA-C03), extraído das perguntas e das explicações. Cada item traz a definição objetiva e, quando relevante, a pegadinha associada no simulado.

## Computação

1. **Amazon EC2** — instâncias de máquina virtual redimensionáveis. Modelos de compra: **On-Demand** (produção crítica 24/7), **Spot** (até 90% de desconto, mas pode ser interrompida — nunca usar em produção crítica), **Reservada** (desconto por compromisso 1-3 anos, ideal para carga previsível contínua).
2. **AMI (Amazon Machine Image)** — template para lançar instâncias EC2. Compartilhar uma AMI criptografada entre contas exige ajustar `launchPermission` da AMI **e** a política da chave KMS do snapshot — nunca tornar pública.
3. **AWS Lambda** — computação serverless orientada a eventos. Armazenamento local (`/tmp`) é efêmero, não serve para persistência. Invocação por outro serviço deve usar política baseada em recurso com o `Service principal` correto (ex.: `events.amazonaws.com`).
4. **Auto Scaling Group** — ajusta automaticamente o nº de instâncias EC2. Escalar consumidores de fila pelo nº de mensagens na fila é mais preciso que por CPU/rede.
5. **AWS Elastic Beanstalk** — PaaS que orquestra EC2 + Auto Scaling + ELB. Costuma ser a opção descartada quando existe alternativa serverless (S3 + Lambda) mais simples.
6. **Amazon ECS + AWS Fargate** — orquestração de contêineres; Fargate elimina o gerenciamento de servidores/cluster. Bom para migrar apps conteinerizadas com o mínimo de mudança.
7. **AWS ParallelCluster** — clusters de computação de alto desempenho (HPC). Não serve para apps web conteinerizadas comuns.

## Armazenamento

8. **Amazon S3** — armazenamento de objetos, 11 noves de durabilidade, escala automática, baixo custo. Base de quase toda arquitetura serverless.
9. **Classes de armazenamento S3** — Standard (acesso frequente); **Standard-IA** (acesso pouco frequente mas imediato, mesma resiliência do Standard); **One Zone-IA** (mais barata, mas única AZ — não usar para dados críticos); **Glacier** (arquivamento longo prazo, recuperação em minutos/horas — não serve se precisa de acesso imediato); **Intelligent-Tiering** (move automaticamente entre camadas, não resolve custo de transferência entre contas/regiões).
10. **S3 Object Lock** — torna objetos imutáveis (WORM), exige versionamento. Modo **Governance** (permissão especial pode sobrepor) vs **Compliance** (nem admin altera). É a resposta padrão para exigência regulatória de imutabilidade — versionamento + ACL sozinhos não garantem isso.
11. **S3 Versioning + MFA Delete** — protege contra exclusão acidental (não é solução para retenção regulatória, isso é Object Lock).
12. **S3 Requester Pays** — quem solicita o objeto paga a transferência, não o dono do bucket.
13. **S3 Cross-Region Replication (CRR)** — replica objetos entre buckets de regiões diferentes; gera custo extra de transferência, não é solução de redução de custo.
14. **S3 Event Notifications** — dispara SQS/SNS/Lambda em eventos do bucket (ex.: PUT). Padrão para pipelines de processamento assíncrono de upload.
15. **URL pré-assinada (pre-signed URL)** — permite upload direto do navegador do usuário para o S3, sem passar pelo servidor web (reduz acoplamento/gargalo).
16. **S3 File Gateway** — expõe um bucket S3 como compartilhamento de arquivos (NFS/SMB) on-premises. Não suporta ACLs/Active Directory nativos — para isso, use FSx File Gateway.
17. **Amazon EBS** — armazenamento em bloco preso a uma única instância EC2 dentro de uma AZ. Não escala para grandes volumes compartilhados.
18. **Amazon EFS** — sistema de arquivos NFS gerenciado, elástico, compartilhado entre instâncias/AZs (é regional, não precisa estar na mesma AZ da instância). Não suporta SMB/Active Directory nem protocolo Lustre.
19. **Amazon FSx for Windows File Server** — sistema de arquivos gerenciado com SMB nativo e integração com Active Directory. Substitui servidores de arquivo Windows on-premises.
20. **Amazon FSx for Lustre** — sistema de arquivos de alta performance com protocolo Lustre nativo. Usado em HPC, renderização, simulações científicas.
21. **FSx File Gateway** — gateway on-premises com acesso local de baixa latência a um FSx for Windows na nuvem, preservando ACLs e AD (diferencial frente ao S3 File Gateway).
22. **AWS Storage Gateway** — família de gateways híbridos (File, Volume, Tape) conectando on-premises à AWS.
23. **AWS Backup** — backup centralizado gerenciado com políticas de retenção, integrado a DynamoDB/RDS/EFS/EBS. Resposta padrão para retenção de longo prazo (ex.: 7 anos) — não confundir com PITR do DynamoDB, que só cobre 35 dias.

## Banco de Dados

24. **Amazon RDS** — banco relacional gerenciado (MySQL, PostgreSQL, SQL Server etc.).
25. **RDS Multi-AZ** — réplica síncrona standby em outra AZ, só para failover/disponibilidade — **não** pode ser usada para leitura nem como staging.
26. **RDS Read Replica** — réplica assíncrona para descarregar tráfego de leitura; deve ter recursos equivalentes à origem. **Multi-AZ ≠ Read Replica** é a confusão proposital mais recorrente do simulado.
27. **Amazon RDS Proxy** — agrupa/compartilha conexões de banco, evita esgotamento de conexões em picos e failovers. Não resolve indisponibilidade total durante updates.
28. **Amazon Aurora (MySQL/PostgreSQL compatible)** — banco relacional gerenciado de alta performance. **Database Cloning** cria cópias consistentes em minutos compartilhando armazenamento — ideal para staging sob demanda, sem `mysqldump`.
29. **Amazon DynamoDB** — banco NoSQL serverless com escala automática. **Sob demanda** escala instantaneamente para tráfego imprevisível; **provisionada + auto scaling** exige estimativa e reage mais devagar a picos; **Tabelas globais** são para DR multi-região, não para picos locais; **PITR** cobre só 35 dias; **GSI** melhora consultas, não resolve custo/tráfego. Não é indicado para armazenar arquivos binários grandes — isso é para o S3.
30. **Amazon ElastiCache** — cache gerenciado em memória (Redis/Memcached). Pode entregar dados desatualizados; se o dado precisa estar sempre atual, prefira Read Replica.

## Rede e Entrega de Conteúdo

31. **VPC Gateway Endpoint (S3/DynamoDB)** — rota privada entre a VPC e S3/DynamoDB sem passar por Internet/NAT Gateway. Resposta padrão sempre que o requisito é "tráfego não pode passar pela internet" — NAT Gateway **não** resolve isso, pois ainda envolve rota pública.
32. **NAT Gateway** — permite que instâncias privadas iniciem conexões de saída à internet. Um por AZ (não compartilhado entre AZs).
33. **Internet Gateway** — comunicação entre VPC e internet, exclusivo de sub-redes públicas.
34. **Security Groups** — firewall stateful por instância, allow-list, sem regra de "deny" explícita.
35. **Bastion Host** — ponto único de acesso administrativo em sub-rede pública; instâncias privadas devem aceitar SSH apenas do IP **privado** do bastion.
36. **Amazon Route 53** — DNS gerenciado com roteamento por geolocalização, latência ou geoproximidade + health checks. Sozinho não reduz latência de conteúdo dinâmico não cacheado.
37. **Amazon CloudFront** — CDN global. Suporta origem personalizada (custom origin) apontando para servidor on-premises — útil para acelerar sites sem migrar o backend. Também absorve picos/DDoS antes da origem.
38. **AWS Global Accelerator** — usa IPs anycast e a rede backbone da AWS para rotear tráfego TCP/UDP ao endpoint mais próximo e saudável, com failover automático. Ideal para apps multi-região não-HTTP (CloudFront é o certo para conteúdo HTTP cacheável).
39. **Application Load Balancer (ALB)** — LB camada 7 (HTTP/HTTPS), com health checks de conteúdo real da aplicação.
40. **Network Load Balancer (NLB)** — LB camada 4 (TCP/UDP), IP estático, altíssima performance. **Não** faz health check HTTP — para detectar falha de aplicação, é preciso ALB.
41. **AWS Direct Connect** — conexão privada dedicada on-premises ↔ AWS, baixa latência previsível. Estratégia recomendada: Direct Connect como principal + VPN site-to-site como backup (duplicar Direct Connect é caro).
42. **AWS VPN Site-to-Site** — túnel IPsec sobre a internet pública; usado como backup barato do Direct Connect.

## Segurança e Identidade

43. **AWS IAM** — usuários, grupos, roles, políticas. Menor privilégio: conceder só a ação/principal necessário. Usar role de instância EC2 é a prática recomendada (nunca credenciais copiadas).
44. **AWS KMS** — gerenciamento de chaves. **SSE-KMS** permite rotação automática anual + auditoria via CloudTrail; **SSE-S3** não dá controle de rotação; **SSE-C** exige que o cliente gerencie tudo.
45. **AWS Secrets Manager** — armazena, criptografa e **rotaciona automaticamente** segredos (credenciais de BD). Resposta padrão para "rotação automática de credenciais".
46. **AWS Systems Manager Parameter Store** — armazenamento de parâmetros/configurações criptografados, mas **sem rotação automática nativa** (diferença chave frente ao Secrets Manager).
47. **AWS Systems Manager OpsCenter** — gestão de itens operacionais/incidentes; **não** serve para armazenar/rotacionar credenciais (nome parecido, função diferente do Secrets Manager).
48. **AWS CloudTrail** — registra todas as chamadas de API (quem, quando, o quê). Só monitora/audita — não impede nem reverte ações.
49. **AWS WAF** — firewall de aplicação contra SQL Injection e XSS. Não fornece HTTPS (isso é ACM/CloudFront).
50. **AWS Firewall Manager** — gerenciamento centralizado de regras WAF em múltiplas contas/regiões.
51. **AWS Shield / Shield Advanced** — proteção DDoS. Shield Standard **não** protege contra SQLi/XSS (isso é WAF); Shield Advanced é necessário para mitigação avançada em grande escala.
52. **AWS Certificate Manager (ACM)** — provisiona/gerencia certificados SSL/TLS. Renovação automática gerenciada só funciona para certificados **emitidos pelo próprio ACM** — certificados **importados** exigem rotação manual. **ACM Private CA** emite de uma CA privada gerenciada pela AWS.
53. **Amazon GuardDuty** — detecção de ameaças via análise de logs (VPC Flow Logs, CloudTrail, DNS). Gera alertas, **não bloqueia** IPs automaticamente.
54. **AWS Config** — avalia continuamente conformidade de recursos. Usado para monitorar certificados ACM próximos da expiração e notificar via EventBridge + SNS.
55. **AWS Trusted Advisor** — recomendações de custo/segurança/performance; não monitora expiração de certificados ACM.

## Integração e Mensageria

56. **Amazon SQS** — fila de mensagens gerenciada para desacoplamento assíncrono. **Standard** (alta taxa, pode duplicar/desordenar) vs **FIFO** (ordem garantida + deduplicação via Message Deduplication ID). **Visibility Timeout** deve ser maior que o tempo de processamento, senão causa reprocessamento/duplicidade. **Long Polling** reduz custo, não elimina duplicidade.
57. **Amazon SNS** — pub/sub para notificações e fan-out (útil para distribuir para múltiplas filas SQS). Não garante armazenamento durável de mensagens não entregues como o SQS.
58. **Amazon EventBridge** (antigo CloudWatch Events) — barramento de eventos serverless para regras baseadas em evento ou cron. Não tem integração nativa para "ouvir" mudanças em tabela RDS nem expiração de certificado ACM — precisa de intermediário (DMS/CDC, AWS Config).
59. **Amazon API Gateway** — cria/publica/protege APIs REST/HTTP/WebSocket, tipicamente na frente de Lambda. Menor esforço operacional que hospedar API em EC2.
60. **Amazon MQ** — broker de mensagens gerenciado compatível com ActiveMQ/RabbitMQ. Substitui broker autogerenciado em EC2 por versão gerenciada ativo/standby multi-AZ.

## Migração de Dados

61. **AWS DataSync** — transferência automatizada e otimizada de grandes volumes entre on-premises e AWS (ou entre serviços AWS), com compressão e verificação de integridade. Exige agente instalado on-premises; depende de largura de banda — se a rede não aguenta, usar Snowball.
62. **AWS Database Migration Service (DMS)** — migração/replicação contínua de bancos de dados, com **CDC** (Change Data Capture) para alterações incrementais quase em tempo real. Não serve para mover grandes volumes de arquivos (isso é DataSync).
63. **AWS Snowball Edge** — dispositivo físico para transferência offline de grandes volumes sem largura de banda suficiente. **Storage Optimized** foca em armazenamento (processar depois com Glue); versão **com computação** permite rodar apps no próprio dispositivo.
64. **AWS Snowcone** — Snowball menor/portátil (~8 TB), inadequado para grandes volumes (ex.: 50 TB).

## Análise / Big Data

65. **AWS Glue** — ETL serverless gerenciado. **Job Bookmarks** rastreiam execuções anteriores para processar só dados novos (evita reprocessamento); **FindMatches** é ML para identificar duplicados, não controla o que já foi processado. Não é ideal para tempo real (para isso, Kinesis + Lambda).
66. **Amazon Kinesis Data Streams** — ingestão/processamento de streams em tempo real com escala automática. Bom para dados de sensores IoT antes de persistir no S3.
67. **Amazon Kinesis Data Firehose** — entrega gerenciada de streams a S3/OpenSearch/Redshift, com transformação via Lambda embutida. Resposta padrão para levar logs do CloudWatch ao OpenSearch quase em tempo real sem gerenciar agentes.
68. **Amazon Kinesis Data Analytics** — processa/analisa streams continuamente (ex.: SQL). Não expõe dados via API REST sob demanda (isso é API Gateway + Lambda).
69. **Kinesis Agent** — agente instalável em servidores para enviar dados a streams; mais esforço operacional que uma assinatura de logs via Firehose.
70. **Amazon OpenSearch Service** (antigo Elasticsearch Service) — busca e análise gerenciada com dashboards. CloudWatch Logs não entrega direto para ele — precisa de Firehose no meio.
71. **Amazon EMR** — processamento de big data em larga escala (Hadoop/Spark). Excessivo para processar poucos arquivos pequenos rapidamente.
72. **Amazon Redshift** — data warehouse gerenciado para OLAP. Não serve para ingestão contínua de IoT nem para servir dados via API de baixa latência.
73. **Amazon Athena** — consultas SQL serverless ad hoc direto sobre dados no S3. Para análise histórica/batch, não tempo real via API.
74. **Amazon QuickSight** — BI/visualização de dados; não serve para servir dados em tempo real via API.

## Machine Learning

75. **Amazon Textract** — extrai texto e dados estruturados de documentos (PDF, imagem escaneada). Não confundir com Rekognition (que é análise de imagem/vídeo, não OCR de documentos).
76. **Amazon Comprehend Medical** — NLP pré-treinado para identificar entidades médicas e PHI em texto, sem precisar treinar modelo próprio.
77. **Amazon Rekognition** — análise de imagem/vídeo (objetos, rostos, cenas); não serve para extração de texto de documentos.
78. **Amazon SageMaker** — plataforma completa para treinar/implantar modelos customizados; usar para algo já resolvido por um serviço pré-treinado (ex.: Comprehend Medical) é esforço desnecessário.

## Gerenciamento / Governança / Monitoramento

79. **Amazon CloudWatch** — monitoramento (métricas, logs, alarmes). **Logs** pode ter assinaturas para encaminhar dados, mas não entrega direto ao OpenSearch sem intermediário. **Alarms** disparam ações (Auto Scaling, SNS), mas alarmes de métrica do NLB não detectam falha HTTP da aplicação.

---

### Padrões recorrentes do simulado

- **Serverless > gerenciar servidor**: quando a questão pede "menor esforço operacional", a resposta quase sempre combina S3 + Lambda + SQS/EventBridge/API Gateway, e não EC2/EBS/EFS com Auto Scaling manual.
- **VPC Gateway Endpoint** é a resposta padrão para "tráfego não pode passar pela internet" ao acessar S3/DynamoDB. NAT Gateway é o distrator clássico.
- **S3 Object Lock** é a resposta padrão para imutabilidade regulatória — versionamento, ACL ou ciclo de vida sozinhos nunca bastam.
- **AWS Secrets Manager** é a resposta padrão para rotação automática de credenciais de banco — Parameter Store, S3 e metadados de instância são distratores.
- **RDS Multi-AZ ≠ Read Replica**: Multi-AZ é disponibilidade/failover; Read Replica é performance de leitura. Confusão proposital recorrente.
- **DMS/CDC + SNS/Kinesis**: padrão para capturar mudanças de um banco relacional e distribuir para múltiplos sistemas de destino de forma desacoplada.
